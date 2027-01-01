#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/sabre -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sabre/comodo_$MAX --url https://sabre.ct.comodo.com --from $MAX

#MAX=$(find /INET/certlog/work/sabre_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sabre_2025h1/comodo25h1_$MAX --url https://sabre2025h1.ct.sectigo.com --from $MAX

#MAX=$(find /INET/certlog/work/sabre_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sabre_2025h2/comodo25h2_$MAX --url https://sabre2025h2.ct.sectigo.com --parallelism 3 --from $MAX

#mkdir -p /INET/certlog/work/sabre_2026h1
#MAX=$(find /INET/certlog/work/sabre_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sabre_2026h1/comodo26h1_$MAX --url https://sabre2026h1.ct.sectigo.com --from $MAX

#mkdir -p /INET/certlog/work/sabre_2026h2
#MAX=$(find /INET/certlog/work/sabre_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/sabre_2026h2/comodo26h2_$MAX --url https://sabre2026h2.ct.sectigo.com --from $MAX
