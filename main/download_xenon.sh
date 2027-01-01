#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/xenon_2023 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2023/xenon23_$MAX --url https://ct.googleapis.com/logs/xenon2023 --from $MAX

#MAX=$(find /INET/certlog/work/xenon_2024 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2024/xenon24_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2024 --from $MAX

#MAX=$(find /INET/certlog/work/xenon_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2025h1/xenon25h1_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/xenon_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2025h2/xenon25h2_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2025h2 --from $MAX

#mkdir -p /INET/certlog/work/xenon_2026h1
#MAX=$(find /INET/certlog/work/xenon_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2026h1/xenon26h1_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2026h1 --from $MAX

#mkdir -p /INET/certlog/work/xenon_2026h2
#MAX=$(find /INET/certlog/work/xenon_2026h2  -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/xenon_2026h2/xenon26h2_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2026h2 --from $MAX

mkdir -p /INET/certlog/work/xenon_2027h1
MAX=$(find /INET/certlog/work/xenon_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/xenon_2027h1/xenon27h1_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2027h1 --from $MAX
