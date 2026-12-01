#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/yeti_2023 -name 'yeti23_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/yeti_2023/yeti23_$MAX --url https://yeti2023.ct.digicert.com/log --from $MAX

#MAX=$(find /INET/certlog/work/yeti_2024 -name 'yeti24_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/yeti_2024/yeti24_$MAX --url https://yeti2024.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/yeti_2025 -name 'yeti25_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/yeti_2025/yeti25_$MAX --url https://yeti2025.ct.digicert.com/log --from $MAX
