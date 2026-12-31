#!/usr/bin/env bash
set -o pipefail
cd ~/lunaris
exec > >(tee ~/lunaris/build_release.log) 2>&1

echo "=== [LUNARIS-AOSP 3.15 GMS USER RELEASE BUILD START] $(date -u) ==="
source build/envsetup.sh
if ! lunch lineage_X6833B-user; then
  lunch lineage_X6833B-bp4a-user || lunch lineage_X6833B-bp2a-user
fi
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "=== LUNCH FAILED rc=$rc ==="
  echo "$rc" > ~/lunaris/.build_release_rc
  exit "$rc"
fi

mka bacon
rc=$?
echo "=== RELEASE BUILD END rc=$rc $(date -u) ==="
echo "$rc" > ~/lunaris/.build_release_rc
if [ "$rc" -eq 0 ]; then
  ls -lh ~/lunaris/out/target/product/X6833B/Lunaris-AOSP-*.zip
fi
