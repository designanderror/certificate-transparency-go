#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/halloumi_2026h1
#MAX=$(find /INET/certlog/work/halloumi_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/halloumi_2026h1/halloumi26h1_$MAX --url https://halloumi2026h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEzdcnGwRjm2ZoA68JFZKfoM4cOPPG2fr0iR72p3XanznOlw57HJ9RlYRNt75gIMIKgB1r0dxY5Jojq1m8uobYjg== --user_agent "$UA" --from $MAX

#mkdir -p /INET/certlog/work/halloumi_2026h2a
#MAX=$(find /INET/certlog/work/halloumi_2026h2a -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/halloumi_2026h2a/halloumi26h2a_$MAX --url https://halloumi2026h2a.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEiGh4zMsdukTgrdk9iPIwz9OfU9TQVi4Mxufpmnlrzv3ivJcxVhrST4XQSeQoF5LlFVIU6PL4IzrYl12BUWn9rQ== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/halloumi_2027h1
MAX=$(find /INET/certlog/work/halloumi_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/halloumi_2027h1/halloumi27h1_$MAX --url https://halloumi2027h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEw5SUl2yfd5TFSqUGv7A+I5+TpLe+zEccmtWVQakQQtOHYKqH8TbycalFx5xaqE5PU4NEwwnAJ9FWeT/6QaovZw== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/halloumi_2027h2
MAX=$(find /INET/certlog/work/halloumi_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/halloumi_2027h2/halloumi27h2_$MAX --url https://halloumi2027h2.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAErmKbFkPG7QfQUARhbIik8vVbIkXhK+YMB6TvLZkyhnzv7wedn+l7VChqovZHKOQXmZEd4B+3ljovIpQz2HmyHA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/halloumi_2028h1
MAX=$(find /INET/certlog/work/halloumi_2028h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/halloumi_2028h1/halloumi28h1_$MAX --url https://halloumi2028h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEQVDEFJcCWS8jtF8M3uMfghI3wMo6VwH2Cpf/9P1x9/sv7aV8WSnrw7pq0EW1njmLo/6FBoCWHLpqoGKmBZKDVg== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/halloumi_2028h2
MAX=$(find /INET/certlog/work/halloumi_2028h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/halloumi_2028h2/halloumi28h2_$MAX --url https://halloumi2028h2.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEEZvv84G/hcMbLeIokkLkT0JPzRkdV5VvAXpWGYJGwwETCO447iGSZScyW0ROuNbvsotXYjs02ADpW+6OTD0hXg== --user_agent "$UA" --from $MAX
