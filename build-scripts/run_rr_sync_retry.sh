#!/usr/bin/env bash
set -o pipefail
cd ~/rr
exec > >(tee -a ~/rr/sync.log) 2>&1
for attempt in 1 2 3 4; do
  echo "=== [RR-17.0 SYNC RETRY attempt=$attempt] $(date -u) ==="
  repo sync -c -d --no-clone-bundle --no-tags --optimized-fetch --prune
  rc=$?
  echo "=== [attempt=$attempt rc=$rc] $(date -u) ==="
  echo "$rc" > ~/rr/.sync_rc
  if [ "$rc" -eq 0 ]; then
    echo "=== [RR-17.0 SYNC COMPLETE OK!] ==="
    break
  fi
  echo "Sleeping 45s for HTTP 429 cooldown..."
  sleep 45
done
