package main

import (
	"bufio"
	"context"
	stdx509 "crypto/x509"
	"encoding/base64"
	"flag"
	"fmt"
	"io"
	"log"
	"log/slog"
	"net/http"
	"os"
	"runtime"
	"sort"    //new import
	"strings" //new import
	"time"

	"filippo.io/sunlight"
	ct "github.com/google/certificate-transparency-go"
	"github.com/google/certificate-transparency-go/client"
	"github.com/google/certificate-transparency-go/jsonclient"
	"github.com/google/certificate-transparency-go/scanner"
	"github.com/google/certificate-transparency-go/x509"
	"github.com/klauspost/compress/zstd"
	"golang.org/x/sync/errgroup"
	"golang.org/x/text/unicode/norm"
)

var (
	out       = flag.String("out", "", "")
	from      = flag.Int64("from", 0, "last index already downloaded; the download starts at the entry after it (0: start at the beginning of the log)")
	to        = flag.Int64("to", 0, "")
	url       = flag.String("url", "", "")
	noPrecert = flag.Bool("no_precert", false, "")
	maxen     = flag.Int("maxen", 10000000, "")

	// Flags for tiled logs (c2sp.org/static-ct-api).
	tiled     = flag.Bool("tiled", false, "read a tiled (Static CT API) log; --url must be the log's monitoring_url")
	logKey    = flag.String("key", "", "tiled logs: the log's public key, base64 DER, as in the log list's \"key\" field")
	userAgent = flag.String("user_agent", "", "tiled logs: User-Agent, must contain an email address or +https:// URL so log operators can contact you")
	tiledConc = flag.Int("tiled_concurrency", 10, "tiled logs: maximum number of parallel tile requests")
)

func main() {
	runtime.GOMAXPROCS(20)
	flag.Parse()

	if out == nil || *out == "" {
		panic("Please provide 'out'")
	}
	if url == nil || *url == "" {
		panic("Please provide 'url'")
	}

	// The download scripts pass the highest index they already have, so start at
	// the one after it. They pass 0 when there is no data yet.
	if *from > 0 {
		*from++
	}

	fmt.Println("out: ", *out)
	fmt.Println("url: ", *url)

	hc := &http.Client{
		Timeout: 30 * time.Second,
		Transport: &http.Transport{
			TLSHandshakeTimeout:   30 * time.Second,
			ResponseHeaderTimeout: 30 * time.Second,
			MaxIdleConnsPerHost:   10,
			DisableKeepAlives:     false,
			MaxIdleConns:          100,
			IdleConnTimeout:       90 * time.Second,
			ExpectContinueTimeout: 1 * time.Second,
		},
	}

	c, err := client.New(*url, hc, jsonclient.Options{UserAgent: "ct-go-sctscan/1.0"})
	if err != nil {
		panic(err)
	}
	opts := *scanner.DefaultScannerOptions()
	opts.NumWorkers = 10
	opts.ParallelFetch = 10
	opts.EndIndex = *to
	opts.StartIndex = *from

	s := scanner.NewScanner(c, opts)

	ctx := context.Background()

	type resultEntry struct {
		index     int64
		cname     string
		name      string
		isPrecert int
		validFrom int64
		validTo   int64
		leafTime  int64
		ips       string
	}

	// Define a variable to keep track of the number of entries in the current output file
	entriesWritten := 0
	maxEntriesPerFile := *maxen

	nameChan := make(chan resultEntry, 1000)
	done := make(chan bool)

	// Define a function to create a new output file
	createNewOutputFile := func(fileNum int) (io.Writer, func() error, error) {
		filePath := fmt.Sprintf("%s_%d.csv.zst", *out, fileNum)
		return getFileWriter(filePath, zstd.SpeedBetterCompression)
	}

	go func() {
		// Files are only created once there is an entry to write, so a run that
		// finds nothing new leaves no file behind.
		var out io.Writer
		var closeFunc func() error
		fileNum := 0
		for entry := range nameChan {
			if out == nil || entriesWritten >= maxEntriesPerFile {
				// Close the current file, if any, and create a new one
				if closeFunc != nil {
					closeFunc()
				}
				fileNum++
				var err error
				out, closeFunc, err = createNewOutputFile(fileNum)
				if err != nil {
					panic(err)
				}
				entriesWritten = 0
			}

			if _, err := out.Write([]byte(fmt.Sprintf("%v,%v,%v,%v,%v,%v,%v,%v\n", entry.index, entry.cname, entry.name, entry.isPrecert, entry.validFrom, entry.validTo, entry.leafTime, entry.ips))); err != nil {
				panic(err)
			}
			entriesWritten++
		}

		// Close the last file
		if closeFunc != nil {
			closeFunc()
		}
		done <- true
	}()

	start := time.Now()

	// Tiled logs (c2sp.org/static-ct-api) are read with the sunlight client
	// instead of the RFC 6962 scanner. The checkpoint signature is verified
	// against --key, and every tile is checked against the checkpoint.
	if *tiled {
		if *logKey == "" || *userAgent == "" || strings.Contains(*userAgent, "CHANGE_ME") {
			panic("--tiled requires --key and --user_agent containing your email address or +https:// URL (set UA in tiled_config.sh)")
		}
		der, err := base64.StdEncoding.DecodeString(*logKey)
		if err != nil {
			panic(err)
		}
		pub, err := stdx509.ParsePKIXPublicKey(der)
		if err != nil {
			panic(err)
		}

		// Tiles are fetched in parallel, so allow enough idle connections per host.
		tr := hc.Transport.(*http.Transport).Clone()
		tr.MaxIdleConnsPerHost = *tiledConc
		// Without this, a cloned Transport offers HTTP/2 in TLS but cannot speak it.
		tr.ForceAttemptHTTP2 = true

		tc, err := sunlight.NewClient(&sunlight.ClientConfig{
			MonitoringPrefix: *url,
			PublicKey:        pub,
			HTTPClient:       &http.Client{Timeout: hc.Timeout, Transport: tr},
			UserAgent:        *userAgent,
			ConcurrencyLimit: *tiledConc,
			Logger:           slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: slog.LevelWarn})),
		})
		if err != nil {
			panic(err)
		}
		checkpoint, _, err := tc.Checkpoint(ctx)
		if err != nil {
			panic(err)
		}
		log.Printf("Got checkpoint: origin %q, tree size %d", checkpoint.Origin, checkpoint.N)
		if *from >= checkpoint.N {
			log.Printf("Nothing to download: next index %d, tree size %d", *from, checkpoint.N)
			return
		}

		g := errgroup.Group{}
		g.SetLimit(2000)

		// Entries stops before the final, partial data tile; those entries are
		// picked up by the next run.
		for index, e := range tc.Entries(ctx, checkpoint.Tree, *from) {
			if *to > 0 && index >= *to {
				break
			}
			if e.IsPrecert && *noPrecert {
				continue
			}
			g.Go(func() error {
				if index%10000 == 0 {
					log.Printf("At %v", index)
				}

				var cert *x509.Certificate
				var parsedEntry ct.LogEntry
				var err error
				if e.IsPrecert {
					// For precertificates, Certificate holds the TBSCertificate.
					cert, err = x509.ParseTBSCertificate(e.Certificate)
					parsedEntry.Precert = &ct.Precertificate{TBSCertificate: cert}
				} else {
					cert, err = x509.ParseCertificate(e.Certificate)
					parsedEntry.X509Cert = cert
				}
				if x509.IsFatal(err) || cert == nil {
					log.Printf("Process entry at index %d: <unparsed: %v>", index, err)
					return nil
				}
				isPrecert := 0
				if e.IsPrecert {
					isPrecert = 1
				}
				nameChan <- resultEntry{
					name:      strings.Join(getDomainNames(&parsedEntry), ";"),
					cname:     cert.Subject.CommonName,
					index:     index,
					isPrecert: isPrecert,
					validFrom: cert.NotBefore.Unix(),
					validTo:   cert.NotAfter.Unix(),
					leafTime:  e.Timestamp / 1000,
					ips:       strings.Join(getIPAddresses(&parsedEntry), ";"),
				}
				return nil
			})
		}

		log.Println("Took ", time.Since(start))

		g.Wait()
		close(nameChan)
		<-done
		if err := tc.Err(); err != nil {
			panic(err)
		}
		return
	}

	f := scanner.NewFetcher(c, &opts.FetcherOptions)
	sth, err := f.Prepare(ctx)
	if err != nil {
		panic(err)
	}
	log.Printf("Got STH: %v", sth)
	if *from >= int64(sth.TreeSize) {
		log.Printf("Nothing to download: next index %d, tree size %d", *from, sth.TreeSize)
		return
	}

	g := errgroup.Group{}
	g.SetLimit(2000)

	err = s.Scan(ctx, func(entry *ct.RawLogEntry) {
		g.Go(func() error {
			if entry.Index%10000 == 0 {
				log.Printf("At %v", entry.Index)
			}

			parsedEntry, err := entry.ToLogEntry()
			if x509.IsFatal(err) || parsedEntry.X509Cert == nil {
				log.Printf("Process cert at index %d: <unparsed: %v>", entry.Index, err)
				return nil
			}
			names := getDomainNames(parsedEntry)
			nameChan <- resultEntry{
				name:      strings.Join(names, ";"), // Join domain names with a comma
				cname:     parsedEntry.X509Cert.Subject.CommonName,
				index:     entry.Index,
				isPrecert: 0,
				validFrom: parsedEntry.X509Cert.NotBefore.Unix(),
				validTo:   parsedEntry.X509Cert.NotAfter.Unix(),
				leafTime:  int64(parsedEntry.Leaf.TimestampedEntry.Timestamp) / 1000,
				ips:       strings.Join(getIPAddresses(parsedEntry), ";"),
			}

			return nil
		})
	}, func(entry *ct.RawLogEntry) {
		g.Go(func() error {
			if entry.Index%10000 == 0 {
				log.Printf("At %v", entry.Index)
			}

			if *noPrecert {
				return nil
			}

			parsedEntry, err := entry.ToLogEntry()

			if x509.IsFatal(err) || parsedEntry.Precert == nil || parsedEntry.Precert.TBSCertificate == nil {
				log.Printf("Process precert at index %d: <unparsed: %v>", entry.Index, err)
				return nil
			}
			names := getDomainNames(parsedEntry)
			nameChan <- resultEntry{
				name:      strings.Join(names, ";"), // Join domain names with a comma
				cname:     parsedEntry.Precert.TBSCertificate.Subject.CommonName,
				index:     entry.Index,
				isPrecert: 1,
				validFrom: parsedEntry.Precert.TBSCertificate.NotBefore.Unix(),
				validTo:   parsedEntry.Precert.TBSCertificate.NotAfter.Unix(),
				leafTime:  int64(parsedEntry.Leaf.TimestampedEntry.Timestamp) / 1000,
				ips:       strings.Join(getIPAddresses(parsedEntry), ";"),
			}
			// Removed the filtering for unexpired certs

			return nil
		})
	})

	log.Println("Took ", time.Since(start))

	g.Wait()
	close(nameChan)
	<-done
	if err != nil {
		panic(err)
	}
}

// Prints out a short bit of info about |cert|, found at |index| in the
// specified log
// modified to include hashing, sorting and normalising domain names

func getDomainNames(entry *ct.LogEntry) (names []string) {
	nameMap := make(map[string]struct{})

	if entry.X509Cert != nil {
		for _, name := range entry.X509Cert.DNSNames {
			// Normalize the domain name using NFKC (Compatibility Composition)
			normalizedName := norm.NFKC.String(name)
			nameMap[normalizedName] = struct{}{}
		}
	}

	if entry.Precert != nil && entry.Precert.TBSCertificate != nil {
		for _, name := range entry.Precert.TBSCertificate.DNSNames {
			// Normalize the domain name using NFKC (Compatibility Composition)
			normalizedName := norm.NFKC.String(name)
			nameMap[normalizedName] = struct{}{}
		}
	}

	// Sort domain names alphabetically
	for name := range nameMap {
		names = append(names, name)
	}
	sort.Strings(names)

	return names
}

// getIPAddresses collects the unique IP addresses from the SAN field of the
// certificate or precertificate, sorted for a stable output order.
func getIPAddresses(entry *ct.LogEntry) (ips []string) {
	ipMap := make(map[string]struct{})

	if entry.X509Cert != nil {
		for _, ip := range entry.X509Cert.IPAddresses {
			ipMap[ip.String()] = struct{}{}
		}
	}

	if entry.Precert != nil && entry.Precert.TBSCertificate != nil {
		for _, ip := range entry.Precert.TBSCertificate.IPAddresses {
			ipMap[ip.String()] = struct{}{}
		}
	}

	for ip := range ipMap {
		ips = append(ips, ip)
	}
	sort.Strings(ips)

	return ips
}

func getFileWriter(path string, level zstd.EncoderLevel) (io.Writer, func() error, error) {
	outFile, err := os.Create(path)
	if err != nil {
		return nil, nil, err
	}

	bufWriter := bufio.NewWriter(outFile)

	zw, err := zstd.NewWriter(bufWriter, zstd.WithEncoderLevel(level))
	if err != nil {
		outFile.Close()
		return nil, nil, err
	}

	return zw, func() error {
		zw.Close()
		bufWriter.Flush()
		return outFile.Close()
	}, nil
}
