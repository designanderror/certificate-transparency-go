#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/plumbersarms_2026h2
#MAX=$(find /INET/certlog/work/plumbersarms_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/plumbersarms_2026h2/plumbersarms26h2_$MAX --url https://storage.googleapis.com/plumbersarms2026h2.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAERcKG6mGyrCTtzkWBNT51LFFsM1lZ3ZPSIoXgVilDtnY0dyhwKSX7jomkXvdyqWr8DOP3HA6I6kzmREX5wpUvug== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/plumbersarms_2027h1
MAX=$(find /INET/certlog/work/plumbersarms_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/plumbersarms_2027h1/plumbersarms27h1_$MAX --url https://storage.googleapis.com/plumbersarms2027h1.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEAKYYdjIeQwDP0RIY9mhAVntX5s2ObMc2F6u8cELSbhvavljWD/OesJZHUtqQjBXE5Ekbpiq6nchmaVnEHHpJmw== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/plumbersarms_2027h2
MAX=$(find /INET/certlog/work/plumbersarms_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/plumbersarms_2027h2/plumbersarms27h2_$MAX --url https://storage.googleapis.com/plumbersarms2027h2.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEHCu5hooSXlk8FAiSkoWiZJ5G9GzCiJhj3eoJ9p3F3ZzV2QgcgxWWI9f75vnFgygju+baK11dsf3bXHAo/+TL/Q== --user_agent "$UA" --from $MAX
