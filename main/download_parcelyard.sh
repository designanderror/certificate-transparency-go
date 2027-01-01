#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/parcelyard_2026h2
#MAX=$(find /INET/certlog/work/parcelyard_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/parcelyard_2026h2/parcelyard26h2_$MAX --url https://storage.googleapis.com/parcelyard2026h2.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEP2H56bHx6pPm5mCku6PFpeRuA5Ux0gs8iwXIVhvVdbojs0pPwZqLtlIEoJNbjxMEePTYo/qDW85AjhMJITlavA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/parcelyard_2027h1
MAX=$(find /INET/certlog/work/parcelyard_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/parcelyard_2027h1/parcelyard27h1_$MAX --url https://storage.googleapis.com/parcelyard2027h1.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEX7i7gYwmBxpiLXAlM/VLk4BFzspJRmZA86iReO7NVRlwGL1KWb/Dv5DRXJNBZd+9uREkNUTee5yBy2dRdRGa0w== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/parcelyard_2027h2
MAX=$(find /INET/certlog/work/parcelyard_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/parcelyard_2027h2/parcelyard27h2_$MAX --url https://storage.googleapis.com/parcelyard2027h2.prod.certificate.transparency.goog/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE+CTFsoroxXi53eLT+x2T4gsMKOcqzYEhqSLjyF6uVfdgF8yBeyA2cDWsu6nmhKGhqyoohwLh3PPgXdltfPP3BA== --user_agent "$UA" --from $MAX
