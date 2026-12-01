#!/bin/bash

cd /INET/certlog/work/certificate-transparency-go

#MAX=$(find /INET/certlog/work/nessie_2023 -name 'nessie23_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nessie_2023/nessie23_$MAX --url https://nessie2023.ct.digicert.com/log --from $MAX

#MAX=$(find /INET/certlog/work/nessie_2024 -name 'nessie24_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nessie_2024/nessie24_$MAX --url https://nessie2024.ct.digicert.com/log --from $MAX

#MAX=$(find /INET/certlog/work/nessie_2025 -name 'nessie25_*' -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/nessie_2025/nessie25_$MAX --url https://nessie2025.ct.digicert.com/log --from $MAX
