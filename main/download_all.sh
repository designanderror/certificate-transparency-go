#!/bin/bash
#
# Run every download_<log>.sh script in this directory in parallel.
#
# Meant to be run from cron, e.g. daily at 03:00:
#   0 3 * * * /INET/certlog/work/certificate-transparency-go/main/download_all.sh
#
# A lock (flock) on $LOCKFILE ensures only one instance runs at a time: if a
# previous run is still busy, this one exits immediately. The lock is released
# automatically when the run ends (or is killed), so there are no stale locks.
#
# Settings (environment variables):
#   LOGDIR    per-script log files  (default: /INET/certlog/work/download_logs)
#   LOCKFILE  lock file             (default: $LOGDIR/download_all.lock)

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOGDIR="${LOGDIR:-/INET/certlog/work/download_logs}"
LOCKFILE="${LOCKFILE:-$LOGDIR/download_all.lock}"

# cron runs with a minimal PATH; make sure the Go toolchain is found.
export PATH="$PATH:/usr/local/go/bin:/usr/local/bin:$HOME/go/bin"

mkdir -p "$(dirname "$LOCKFILE")" "$LOGDIR" || exit 1

# Take the lock, or quit if another instance holds it. The download scripts
# inherit fd 9, so the lock is held until the last of them has finished, even
# if this script itself gets killed.
exec 9>"$LOCKFILE"
if ! flock -n 9; then
    echo "$(date '+%F %T') another download_all.sh is still running (lock: $LOCKFILE), exiting." >&2
    exit 0
fi

STAMP="$(date '+%Y%m%d_%H%M%S')"

declare -A PIDS
for script in "$SCRIPT_DIR"/download_*.sh; do
    name="$(basename "$script" .sh)"
    [ "$name" = "download_all" ] && continue
    log="$LOGDIR/${name}_${STAMP}.log"
    bash "$script" >"$log" 2>&1 &
    PIDS[$name]=$!
    echo "$(date '+%F %T') started $name (pid $!, log $log)"
done

FAILED=0
for name in "${!PIDS[@]}"; do
    if wait "${PIDS[$name]}"; then
        echo "$(date '+%F %T') finished $name"
    else
        rc=$?
        echo "$(date '+%F %T') $name failed with exit code $rc (see $LOGDIR/${name}_${STAMP}.log)" >&2
        FAILED=1
    fi
done

exit $FAILED
