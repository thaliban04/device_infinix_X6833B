#!/usr/bin/env bash
set -o pipefail
cd ~/rr
exec > >(tee ~/rr/sync.log) 2>&1
echo "=== [RR-17.0 REPO INIT] $(date -u) ==="
repo init -u https://github.com/ResurrectedRemixOS/manifest -b rr-17.0 --git-lfs --depth=1
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "=== REPO INIT FAILED rc=$rc ==="
  echo "$rc" > ~/rr/.sync_rc
  exit "$rc"
fi
echo "=== [RR-17.0 REPO SYNC] $(date -u) ==="
repo sync -c -d --no-clone-bundle --no-tags --optimized-fetch --prune
rc=$?
echo "=== [RR-17.0 REPO SYNC END] rc=$rc $(date -u) ==="
echo "$rc" > ~/rr/.sync_rc
