#!/usr/bin/env bash
set -o pipefail
cd ~/rr
exec > >(tee ~/rr/build.log) 2>&1

echo "=== [RR-17.0 USERDEBUG BUILD START] $(date -u) ==="
source build/envsetup.sh
lunch rr_X6833B-userdebug
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "=== LUNCH FAILED rc=$rc ==="
  echo "$rc" > ~/rr/.build_rc
  exit "$rc"
fi

mka bacon
rc=$?
echo "=== [RR-17.0 BUILD END] rc=$rc $(date -u) ==="
echo "$rc" > ~/rr/.build_rc
if [ "$rc" -eq 0 ]; then
  ls -lh ~/rr/out/target/product/X6833B/Resurrected*.zip ~/rr/out/target/product/X6833B/*.zip 2>/dev/null || true
fi
