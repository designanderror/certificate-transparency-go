#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/oak_2023 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2023/oak23_$MAX --url https://oak.ct.letsencrypt.org/2023 --from $MAX

#MAX=$(find /INET/certlog/work/oak_2024h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2024h1/oak24h1_$MAX --url https://oak.ct.letsencrypt.org/2024h1 --from $MAX

#MAX=$(find /INET/certlog/work/oak_2024h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2024h2/oak24h2_$MAX --url https://oak.ct.letsencrypt.org/2024h2 --from $MAX

#MAX=$(find /INET/certlog/work/oak_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2025h1/oak25h1_$MAX --url https://oak.ct.letsencrypt.org/2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/oak_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2025h2/oak25h2_$MAX --url https://oak.ct.letsencrypt.org/2025h2 --from $MAX

#mkdir -p /INET/certlog/work/oak_2026h1
#MAX=$(find /INET/certlog/work/oak_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2026h1/oak26h1_$MAX --url https://oak.ct.letsencrypt.org/2026h1 --from $MAX

#mkdir -p /INET/certlog/work/oak_2026h2
#MAX=$(find /INET/certlog/work/oak_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/oak_2026h2/oak26h2_$MAX --url https://oak.ct.letsencrypt.org/2026h2 --from $MAX
