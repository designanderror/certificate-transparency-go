#!/bin/bash

# Tiled (Static CT API) logs: --url is the monitoring URL, --key the log key from the log list.
source "$(dirname "$0")/tiled_config.sh"

cd /INET/certlog/work/certificate-transparency-go

#mkdir -p /INET/certlog/work/tuscolo_2026h1
#MAX=$(find /INET/certlog/work/tuscolo_2026h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2026h1/tuscolo26h1_$MAX --url https://tuscolo2026h1.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEflxzMg2Ajjg7h1+ZIvQ9LV6yFvdj6uRi9YbvtRnSCgS2SamkH56WcPRaBTRYARPDIr5JwLqgJAVA/NvDxdJXOw== --user_agent "$UA" --from $MAX

#mkdir -p /INET/certlog/work/tuscolo_2026h2
#MAX=$(find /INET/certlog/work/tuscolo_2026h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
#MAX=${MAX:-0}
#go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2026h2/tuscolo26h2_$MAX --url https://tuscolo2026h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEaA6P0i7JTsd9XfzF1/76avRWA3XXI4NStsFO/aFtBp6SY7olDEMiPSFSxGzFQjKA1r9vgG/oFQwurlWMy9FQNw== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/tuscolo_2027h1
MAX=$(find /INET/certlog/work/tuscolo_2027h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2027h1/tuscolo27h1_$MAX --url https://tuscolo2027h1.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEOYwwGoaNpZ/SQW0VNGICP7wGRQsSeEowTRl4DPSdPjSkO/+ouvFH78I8sQTR3FWPZDScALbclBqnqL0ptY8beA== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/tuscolo_2027h2
MAX=$(find /INET/certlog/work/tuscolo_2027h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2027h2/tuscolo27h2_$MAX --url https://tuscolo2027h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEIAz2gOD7wIptaiLTnmR4k7AQwp5kFmqmGHY/8JmMJxaSHyAipoFA/YSBCTX7ZowxIkSKpZYGlqLtdLVcLWDS5w== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/tuscolo_2028h1
MAX=$(find /INET/certlog/work/tuscolo_2028h1 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2028h1/tuscolo28h1_$MAX --url https://tuscolo2028h1.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEoCrY9Jw/QWI36H+7Y8UlXfNOxk2Atg3H3nXSqLKz52sV4RV9ERRq/IjD4uSP/k5xCT+4nHCjAL8kRjGUeslejw== --user_agent "$UA" --from $MAX

mkdir -p /INET/certlog/work/tuscolo_2028h2
MAX=$(find /INET/certlog/work/tuscolo_2028h2 -type f -exec sh -c "zstdcat {} | tail -n 1000 | cut -d, -f1" \; | sort -n | tail -n 1)
MAX=${MAX:-0}
go run main/main.go --tiled --out /INET/certlog/work/tuscolo_2028h2/tuscolo28h2_$MAX --url https://tuscolo2028h2.skylight.geomys.org/ --key MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEFvXbrz+N3iRcf4pomNlyVokxas/fGQu1DqxIbZ9M34w9W98lDao2v6qV7mRDDDcoh2kSfyAe6GxLuBMrmRPEMg== --user_agent "$UA" --from $MAX
