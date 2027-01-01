#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/wyvern_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/wyvern_2025h1/wyvern25h1_$MAX --url https://wyvern.ct.digicert.com/2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/wyvern_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/wyvern_2025h2/wyvern25h2_$MAX --url https://wyvern.ct.digicert.com/2025h2 --from $MAX

#mkdir -p /INET/certlog/work/wyvern_2026h1
#MAX=$(find /INET/certlog/work/wyvern_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/wyvern_2026h1/wyvern26h1_$MAX --url https://wyvern.ct.digicert.com/2026h1 --from $MAX

#mkdir -p /INET/certlog/work/wyvern_2026h2
#MAX=$(find /INET/certlog/work/wyvern_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/wyvern_2026h2/wyvern26h2_$MAX --url https://wyvern.ct.digicert.com/2026h2 --from $MAX

mkdir -p /INET/certlog/work/wyvern_2027h1
MAX=$(find /INET/certlog/work/wyvern_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/wyvern_2027h1/wyvern27h1_$MAX --url https://wyvern.ct.digicert.com/2027h1 --from $MAX

mkdir -p /INET/certlog/work/wyvern_2027h2
MAX=$(find /INET/certlog/work/wyvern_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/wyvern_2027h2/wyvern27h2_$MAX --url https://wyvern.ct.digicert.com/2027h2 --from $MAX
