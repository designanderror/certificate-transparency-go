#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/argon_2023 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2023/argon_2023_$MAX --url https://ct.googleapis.com/logs/argon2023 --from $MAX

#MAX=$(find /INET/certlog/work/argon_2024 -type f' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2024/argon_2024_$MAX --url https://ct.googleapis.com/logs/us1/argon2024 --from $MAX

#MAX=$(find /INET/certlog/work/argon_2025h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2025h1_/argon_2025h1_$MAX --url https://ct.googleapis.com/logs/us1/argon2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/argon_2025h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2025h2/argon_2025h2_$MAX --url https://ct.googleapis.com/logs/us1/argon2025h2 --from $MAX

#mkdir -p /INET/certlog/work/argon_2026h1
#MAX=$(find /INET/certlog/work/argon_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2026h1/argon_2026h1_$MAX --url https://ct.googleapis.com/logs/us1/argon2026h1 --from $MAX

#mkdir -p /INET/certlog/work/argon_2026h2
#MAX=$(find /INET/certlog/work/argon_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/argon_2026h2/argon_2026h2_$MAX --url https://ct.googleapis.com/logs/us1/argon2026h2 --from $MAX

mkdir -p /INET/certlog/work/argon_2027h1
MAX=$(find /INET/certlog/work/argon_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/argon_2027h1/argon_2027h1_$MAX --url https://ct.googleapis.com/logs/us1/argon2027h1 --from $MAX
