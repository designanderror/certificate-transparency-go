#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/willow_2026h1
#MAX=$(find /INET/certlog/work/willow_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/willow_2026h1/willow26h1_$MAX --url https://mon.willow.ct.letsencrypt.org/2026h1/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEtpFyulwgy1+u+wYQ37lbV+HsPFNYoi4sy6dZP662N/Z/usdNi4+Q3RLES1RY2PNk7zL/7VPSn3JERMPu/s4e4A== --user_agent "$UA" --from $MAX

#mkdir -p /INET/certlog/work/willow_2026h2
#MAX=$(find /INET/certlog/work/willow_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/willow_2026h2/willow26h2_$MAX --url https://mon.willow.ct.letsencrypt.org/2026h2/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEp8wH8R6zfM+UhsQq5un+lPdNTDkzcgkWLi1DwyqU6T00mtP5/CuGjvpw4mIz89I6KV5ZvhRHt5ZTF6qe24pqiA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/willow_2027h1
MAX=$(find /INET/certlog/work/willow_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/willow_2027h1/willow27h1_$MAX --url https://mon.willow.ct.letsencrypt.org/2027h1/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEzsMKtojO0BVB4t59lVyAhxtqObVA+wId5BpJGA8pZrw5GTjzuhpvLu/heQGi0hHCeislkDe34N/2D0SwEUBE0w== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/willow_2027h2
MAX=$(find /INET/certlog/work/willow_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/willow_2027h2/willow27h2_$MAX --url https://mon.willow.ct.letsencrypt.org/2027h2/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEYbMDg0qQEEYjsTttdDlouTKhg3fRiMJYNE+Epr/2bXyeQdQOHKQNKv5sbIKxjtE/5Vqo9YjQbnaOeH4Wm4PhdQ== --user_agent "$UA" --from $MAX
