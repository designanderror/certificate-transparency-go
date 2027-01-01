#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/mammoth_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/mammoth_2025h1/mammoth25h1_$MAX --url https://mammoth2025h1.ct.sectigo.com --from $MAX

#MAX=$(find /INET/certlog/work/mammoth_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/mammoth_2025h2/mammoth25h2_$MAX --url https://mammoth2025h2.ct.sectigo.com --parallelism 3 --from $MAX

#mkdir -p /INET/certlog/work/mammoth_2026h1
#MAX=$(find /INET/certlog/work/mammoth_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/mammoth_2026h1/mammoth26h1_$MAX --url https://mammoth2026h1.ct.sectigo.com --from $MAX

#mkdir -p /INET/certlog/work/mammoth_2026h2
#MAX=$(find /INET/certlog/work/mammoth_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/mammoth_2026h2/mammoth26h2_$MAX --url https://mammoth2026h2.ct.sectigo.com --from $MAX
