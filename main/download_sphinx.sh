#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/sphinx_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sphinx_2025h1/sphinx25h1_$MAX --url https://sphinx.ct.digicert.com/2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/sphinx_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sphinx_2025h2/sphinx25h2_$MAX --url https://sphinx.ct.digicert.com/2025h2 --from $MAX

#mkdir -p /INET/certlog/work/sphinx_2026h1
#MAX=$(find /INET/certlog/work/sphinx_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sphinx_2026h1/sphinx26h1_$MAX --url https://sphinx.ct.digicert.com/2026h1 --from $MAX

#mkdir -p /INET/certlog/work/sphinx_2026h2
#MAX=$(find /INET/certlog/work/sphinx_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sphinx_2026h2/sphinx26h2_$MAX --url https://sphinx.ct.digicert.com/2026h2 --from $MAX

mkdir -p /INET/certlog/work/sphinx_2027h1
MAX=$(find /INET/certlog/work/sphinx_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/sphinx_2027h1/sphinx27h1_$MAX --url https://sphinx.ct.digicert.com/2027h1 --from $MAX

mkdir -p /INET/certlog/work/sphinx_2027h2
MAX=$(find /INET/certlog/work/sphinx_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/sphinx_2027h2/sphinx27h2_$MAX --url https://sphinx.ct.digicert.com/2027h2 --from $MAX
