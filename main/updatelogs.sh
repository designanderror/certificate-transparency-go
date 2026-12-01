#!/bin/bash

MAX=$(find /INET/certlog/work/argon -name 'argon_2023_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/argon_2023_$MAX --url https://ct.googleapis.com/logs/argon2023 --from $MAX


MAX=$(find /INET/certlog/work/argon -name 'argon_2024_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/argon_2024_$MAX --url https://ct.googleapis.com/logs/argon2024 --from $MAX


MAX=$(find /INET/certlog/work/xenon -name 'xenon23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/xenon23_$MAX --url https://ct.googleapis.com/logs/xenon2023 --from $MAX


MAX=$(find /INET/certlog/work/xenon -name 'xenon24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/xenon24_$MAX --url https://ct.googleapis.com/logs/eu1/xenon2024 --from $MAX


MAX=$(find /INET/certlog/work/nessie -name 'nessie23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/nessie23_$MAX --url https://nessie2023.ct.digicert.com/log --from $MAX


MAX=$(find /INET/certlog/work/nessie -name 'nessie24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/nessie24_$MAX --url https://nessie2024.ct.digicert.com/log --from $MAX


MAX=$(find /INET/certlog/work/yeti -name 'yeti23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/yeti23_$MAX --url https://yeti2023.ct.digicert.com/log --from $MAX


MAX=$(find /INET/certlog/work/yeti -name 'yeti24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/yeti24_$MAX --url https://yeti2024.ct.digicert.com/log --from $MAX


MAX=$(find /INET/certlog/work/oak_letsencrypt -name 'oak23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/oak23_$MAX --url https://oak.ct.letsencrypt.org/2023 --from $MAX


MAX=$(find /INET/certlog/work/oak -name 'oak24h1_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/oak24h1_$MAX --url https://oak.ct.letsencrypt.org/2024h1 --from $MAX


MAX=$(find /INET/certlog/work/oak -name 'oak24h2_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/oak24h2_$MAX --url https://oak.ct.letsencrypt.org/2024h2 --from $MAX


MAX=$(find /INET/certlog/work/nimbus -name 'nimbus23_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/nimbus23_$MAX --url https://ct.cloudflare.com/logs/nimbus2023 --from $MAX


MAX=$(find /INET/certlog/work/nimbus -name 'nimbus24_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/nimbus24_$MAX --url https://ct.cloudflare.com/logs/nimbus2024 --from $MAX


MAX=$(find /INET/certlog/work/trustasia -name 'ta23*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/ta23_$MAX --url https://ct.trustasia.com/log2023 --from $MAX


MAX=$(find /INET/certlog/work/trustasia -name 'ta24*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
go run main/main.go --out /INET/certlog/work/tmp/ta24_$MAX --url https://ct.trustasia.com/log2023 --from $MAX


#MAX=$(find /INET/certlog/work/sanre -name 'comodo_*' -exec sh -c "zstdcat {} | tail -n 1 | cut -d, -f1" \; | sort -n | tail -n 1)
#go run main/main.go --out /INET/certlog/work/sanre/comodo_$MAX --url https://sabre.ct.comodo.com/ --from $MAX

