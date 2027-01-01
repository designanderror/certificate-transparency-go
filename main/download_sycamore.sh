#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/sycamore_2026h1
#MAX=$(find /INET/certlog/work/sycamore_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/sycamore_2026h1/sycamore26h1_$MAX --url https://mon.sycamore.ct.letsencrypt.org/2026h1/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEfEEe0JZknA91/c6eNl1aexgeKzuGQUMvRCXPXg9L227O5I4Pi++Abcpq6qxlVUKPYafAJelAnMfGzv3lHCc8gA== --user_agent "$UA" --from $MAX

#mkdir -p /INET/certlog/work/sycamore_2026h2
#MAX=$(find /INET/certlog/work/sycamore_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/sycamore_2026h2/sycamore26h2_$MAX --url https://mon.sycamore.ct.letsencrypt.org/2026h2/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEwR1FtiiMbpvxR+sIeiZ5JSCIDIdTAPh7OrpdchcrCcyNVDvNUq358pqJx2qdyrOI+EjGxZ7UiPcN3bL3Q99FqA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/sycamore_2027h1
MAX=$(find /INET/certlog/work/sycamore_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/sycamore_2027h1/sycamore27h1_$MAX --url https://mon.sycamore.ct.letsencrypt.org/2027h1/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEWrGdYyZYB7teCS4K/oKIsbV0yVBSgjlOwO22OOCoA6Y252QhFzC8Wg7oVXVKqfkWaSaM/n+3pfCBf4BAkpdx8g== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/sycamore_2027h2
MAX=$(find /INET/certlog/work/sycamore_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/sycamore_2027h2/sycamore27h2_$MAX --url https://mon.sycamore.ct.letsencrypt.org/2027h2/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEK+2zy2UWRMIyC2jU46+rj8UsyMjLsQIr1Y/6ClbdpWGthUb8y3Maf4zfAZTWW+AH9wAWPLRL5vmtz7Zkh2f2nA== --user_agent "$UA" --from $MAX
