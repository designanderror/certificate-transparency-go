#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/trastevere_2026h2
#MAX=$(find /INET/certlog/work/trastevere_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/trastevere_2026h2/trastevere26h2_$MAX --url https://trastevere2026h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEEzFcfnR+P+xG2TA2LWjhkeMcQMTU62r6koepINb7hwcl/hitPLeUzD3vRDpNyvq+9Vrci1FEmctYDWH+iZ2hww== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/trastevere_2027h1
MAX=$(find /INET/certlog/work/trastevere_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/trastevere_2027h1/trastevere27h1_$MAX --url https://trastevere2027h1.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEcGYiRUG5f1qpqGWsFjfXZZT5NqkWVUJdtRSsWyhKOXXryyIIlfsUtKhmqJSPJhkxS9U1hgPQZ5dzXDA5x/5pYA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/trastevere_2027h2
MAX=$(find /INET/certlog/work/trastevere_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/trastevere_2027h2/trastevere27h2_$MAX --url https://trastevere2027h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEJPGejk3XdRtqgzqM5SJPvN9Y6CpSincXJAFPzR4+/hP6KuWhmeL1GVCnbYJ2hFS94pE8k7feYNGB6tuYkvXw2Q== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/trastevere_2028h1
MAX=$(find /INET/certlog/work/trastevere_2028h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/trastevere_2028h1/trastevere28h1_$MAX --url https://trastevere2028h1.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE05RdO9dxuePFpoo+c/h8Aj9iOsl3dRzRJarigJiLWXEtm9JV9n0rs9M/fDVSSwGEh2p9PUO8RR1+6Bt77v2iLQ== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/trastevere_2028h2
MAX=$(find /INET/certlog/work/trastevere_2028h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/trastevere_2028h2/trastevere28h2_$MAX --url https://trastevere2028h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEB4h5MMLSgZuO0R2uMCvA/5WYIvsiYMcYLviqSqL6RNnpOnXiGlz49iWeo7n0R+v9CUj0Clv2In5EwnHwGK2/Tw== --user_agent "$UA" --from $MAX
