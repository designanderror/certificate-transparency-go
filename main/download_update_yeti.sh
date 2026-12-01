#!/bin/bash

#MAX=$(find /INET/certlog/work/xenon -name 'xenon23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#go run main/main.go --out /INET/certlog/work/tmp/xenon23_$MAX --url https://ct.googleapis.com/logs/xenon2023 --from $MAX


#MAX=$(find /INET/certlog/work/xenon -name 'xenon24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#go run main/main.go --out /INET/certlog/work/tmp/xenon24_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2024 --from $MAX


#MAX=$(find /INET/certlog/work/xenon -name 'xenon25h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/xenon25h1_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2025h1 --from $MAX


#MAX=$(find /INET/certlog/work/xenon -name 'xenon25h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/xenon25h2_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2025h2 --from $MAX


#MAX=$(find /INET/certlog/work/xenon -name 'xenon26h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/xenon26h1_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2026h1 --from $MAX

#MAX=$(find /INET/certlog/work/xenon -name 'xenon26h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/xenon26h2_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2026h2 --from $MAX


#MAX=$(find /INET/certlog/work/nessie -name 'nessie23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/nessie23_$MAX --url https://nessie2023.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/nessie -name 'nessie24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/nessie24_$MAX --url https://nessie2024.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/nessie -name 'nessie25_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/nessie25_$MAX --url https://nessie2025.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/yeti -name 'yeti23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/yeti23_$MAX --url https://yeti2023.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/yeti -name 'yeti24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/yeti24_$MAX --url https://yeti2024.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/yeti -name 'yeti25_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp2/yeti25_$MAX --url https://yeti2025.ct.digicert.com/log --from $MAX


#MAX=$(find /INET/certlog/work/wyvern -name 'wyvern25h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/wyvern25h1_$MAX --url https://wyvern.ct.digicert.com/2025h1 --from $MAX


#MAX=$(find /INET/certlog/work/wyvern -name 'wyvern25h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/wyvern25h2_$MAX --url https://wyvern.ct.digicert.com/2025h2 --from $MAX


#MAX=$(find /INET/certlog/work/wyvern -name 'wyvern26h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/wyvern26h1_$MAX --url https://wyvern.ct.digicert.com/2026h1 --from $MAX


#MAX=${MAX:-0}
#MAX=$(find /INET/certlog/work/wyvern -name 'wyvern26h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#go run main/main.go --out /INET/zonefiles2/static00/tmp/wyvern26h2_$MAX --url https://wyvern.ct.digicert.com/2026h2 --from $MAX


#MAX=$(find /INET/certlog/work/sphinx -name 'sphinx25h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/sphinx25h1_$MAX --url https://sphinx.ct.digicert.com/2025h1 --from $MAX

#MAX=$(find /INET/certlog/work/sphinx -name 'sphinx25h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/sphinx25h2_$MAX --url https://sphinx.ct.digicert.com/2025h2 --from $MAX


#MAX=$(find /INET/certlog/work/sphinx -name 'sphinx26h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/sphinx26h1_$MAX --url https://sphinx.ct.digicert.com/2026h1 --from $MAX


#MAX=$(find /INET/certlog/work/sphinx -name 'sphinx26h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/sphinx26h2_$MAX --url https://sphinx.ct.digicert.com/2026h2 --from $MAX

#MAX=$(find /INET/certlog/work/nimbus -name 'nimbus23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/nimbus23_$MAX --url https://ct.cloudflare.com/logs/nimbus2023 --from $MAX


#MAX=$(find /INET/certlog/work/nimbus -name 'nimbus24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/certlog/work/tmp/nimbus24_$MAX --url https://ct.cloudflare.com/logs/nimbus2024 --from $MAX


#MAX=$(find /INET/certlog/work/nimbus -name 'nimbus25_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/nimbus25_$MAX --url https://ct.cloudflare.com/logs/nimbus2025 --from $MAX

#MAX=$(find /INET/certlog/work/nimbus -name 'nimbus26_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --out /INET/zonefiles2/static00/tmp/nimbus26_$MAX --url https://ct.cloudflare.com/logs/nimbus2026 --from $MAX
