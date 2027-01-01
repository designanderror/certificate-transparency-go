#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/tiger_2026h1
#MAX=$(find /INET/certlog/work/tiger_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tiger_2026h1/tiger26h1_$MAX --url https://tiger2026h1.ct.sectigo.com --parallelism 3 --from $MAX

#mkdir -p /INET/certlog/work/tiger_2026h2
#MAX=$(find /INET/certlog/work/tiger_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tiger_2026h2/tiger26h2_$MAX --url https://tiger2026h2.ct.sectigo.com --parallelism 3 --from $MAX

mkdir -p /INET/certlog/work/tiger_2027h1
MAX=$(find /INET/certlog/work/tiger_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/tiger_2027h1/tiger27h1_$MAX --url https://tiger2027h1.ct.sectigo.com --parallelism 3 --from $MAX

mkdir -p /INET/certlog/work/tiger_2027h2
MAX=$(find /INET/certlog/work/tiger_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/tiger_2027h2/tiger27h2_$MAX --url https://tiger2027h2.ct.sectigo.com --parallelism 3 --from $MAX
