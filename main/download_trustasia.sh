#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/trustasia -name 'ta23*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/ta23_$MAX --url https://ct.trustasia.com/log2023 --from $MAX

#MAX=$(find /INET/certlog/work/trustasia -name 'ta24*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/ta24_$MAX --url https://ct.trustasia.com/log2023 --from $MAX


#MAX=$(find /INET/certlog/work/trustasia_2025a -name 'ta25a*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/trustasia_2025a/ta25a_$MAX --url https://ct2025-a.trustasia.com/log2025a/ --from $MAX

#MAX=$(find /INET/certlog/work/trustasia_2025b -name 'ta25b*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/trustasia_2025b/ta25b_$MAX --url https://ct2025-b.trustasia.com/log2025b/ --from $MAX

#mkdir -p /INET/certlog/work/trustasia_2026a
#MAX=$(find /INET/certlog/work/trustasia_2026a -name 'ta26a*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/trustasia_2026a/ta26a_$MAX --url https://ct2026-a.trustasia.com/log2026a/ --from $MAX

#mkdir -p /INET/certlog/work/trustasia_2026b
#MAX=$(find /INET/certlog/work/trustasia_2026b -name 'ta26b*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/trustasia_2026b/ta26b_$MAX --url https://ct2026-b.trustasia.com/log2026b/ --from $MAX


mkdir -p /INET/certlog/work/trustasia_hetu2027
MAX=$(find /INET/certlog/work/trustasia_hetu2027 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/trustasia_hetu2027/hetu27_$MAX --url https://hetu2027.trustasia.com/hetu2027/ --from $MAX
