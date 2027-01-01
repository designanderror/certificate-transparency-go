#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/nimbus_2023 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nimbus_2023/nimbus23_$MAX --url https://ct.cloudflare.com/logs/nimbus2023 --from $MAX

#MAX=$(find /INET/certlog/work/nimbus_2024 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nimbus_2024/nimbus24_$MAX --url https://ct.cloudflare.com/logs/nimbus2024 --from $MAX

#MAX=$(find /INET/certlog/work/nimbus_2025 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nimbus_2025/nimbus25_$MAX --url https://ct.cloudflare.com/logs/nimbus2025 --from $MAX

#mkdir -p /INET/certlog/work/nimbus_2026
#MAX=$(find /INET/certlog/work/nimbus_2026 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nimbus_2026/nimbus26_$MAX --url https://ct.cloudflare.com/logs/nimbus2026 --from $MAX

mkdir -p /INET/certlog/work/nimbus_2027
MAX=$(find /INET/certlog/work/nimbus_2027 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --out /INET/certlog/work/nimbus_2027/nimbus27_$MAX --url https://ct.cloudflare.com/logs/nimbus2027 --from $MAX
