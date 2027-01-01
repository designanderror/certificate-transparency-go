#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/elephant_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/elephant_2025h2/elephant25h2_$MAX --url https://elephant2025h2.ct.sectigo.com --parallelism 3 --from $MAX

#mkdir -p /INET/certlog/work/elephant_2026h1
#MAX=$(find /INET/certlog/work/elephant_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/elephant_2026h1/elephant26h1_$MAX --url https://elephant2026h1.ct.sectigo.com --parallelism 3 --from $MAX

#mkdir -p /INET/certlog/work/elephant_2026h2
#MAX=$(find /INET/certlog/work/elephant_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/elephant_2026h2/elephant26h2_$MAX --url https://elephant2026h2.ct.sectigo.com --parallelism 3 --from $MAX

mkdir -p /INET/certlog/work/elephant_2027h1
MAX=$(find /INET/certlog/work/elephant_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/elephant_2027h1/elephant27h1_$MAX --url https://elephant2027h1.ct.sectigo.com --parallelism 3 --from $MAX

mkdir -p /INET/certlog/work/elephant_2027h2
MAX=$(find /INET/certlog/work/elephant_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/elephant_2027h2/elephant27h2_$MAX --url https://elephant2027h2.ct.sectigo.com --parallelism 3 --from $MAX
