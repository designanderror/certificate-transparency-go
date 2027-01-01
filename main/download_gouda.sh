#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/gouda_2026h1
#MAX=$(find /INET/certlog/work/gouda_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/gouda_2026h1/gouda26h1_$MAX --url https://gouda2026h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAER6wvqVwhf5isuCtwSfNjTOrqwZg0vZuIMP7xk8fPmJfaFZCte1ptQiqNhRMCtqIgJvDcJyjkGVI8i44vxL877A== --user_agent "$UA" --from $MAX

#mkdir -p /INET/certlog/work/gouda_2026h2
#MAX=$(find /INET/certlog/work/gouda_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/gouda_2026h2/gouda26h2_$MAX --url https://gouda2026h2.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEjayczmhUMNftWy6VjvYXcTUEpvL8LIAKcYcxrxx5xxQGZEVvhnZeCnXVlsMWhq1h9J55eZfQWM/dqIr6GmoN9Q== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/gouda_2027h1
MAX=$(find /INET/certlog/work/gouda_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/gouda_2027h1/gouda27h1_$MAX --url https://gouda2027h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEOh11B2aRT9BiTqo+6kvQ7cSGf819Ait+jGc6AuHlGUXxWCX1YCQ9OFNnr6MUKStyw4sVin5FCvtbke1mctl3gQ== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/gouda_2027h2
MAX=$(find /INET/certlog/work/gouda_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/gouda_2027h2/gouda27h2_$MAX --url https://gouda2027h2.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEPuxPH20sSqUzHGllZceceFvyoSffwBWgX4LKd8wk3A3ayZuwwh2pDuEOsimMxLXFh0IUYz73a9I7kxkUqM+N8w== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/gouda_2028h1
MAX=$(find /INET/certlog/work/gouda_2028h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/gouda_2028h1/gouda28h1_$MAX --url https://gouda2028h1.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE5mgCmJbPo4B+gxJf8U94HykKo0cBsGsqnSu/ycQ61WGS6b/XL2StiN28YF8/8I4GmLQBDUkz1sTOG4syBcKYMw== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/gouda_2028h2
MAX=$(find /INET/certlog/work/gouda_2028h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/gouda_2028h2/gouda28h2_$MAX --url https://gouda2028h2.mon.ct.ipng.ch/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAENtjPyH/uZmZuu4RQSJU0p+unP9ZZKv/Z4MLpQhdbiFGgUBIgBr6urLPCIzSFZuM4HhgnnwiI4aS7Wpi0kMEoNw== --user_agent "$UA" --from $MAX
