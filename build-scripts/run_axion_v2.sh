#!/usr/bin/env bash
set -o pipefail
export ANDROID_KEY_PATH="vendor/lineage-priv/keys"
cd ~/axion
exec > >(tee ~/axion/build_v2.log) 2>&1

echo "=== [AXION-FIXED-V2 USER CORE BUILD START] $(date -u) ==="
source build/envsetup.sh
axion X6833B user core
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "=== AXION LUNCH FAILED rc=$rc ==="
  echo "$rc" > ~/axion/.build_v2_rc
  exit "$rc"
fi

mka bacon
rc=$?
echo "=== [AXION-FIXED-V2 BUILD END] rc=$rc $(date -u) ==="
echo "$rc" > ~/axion/.build_v2_rc
if [ "$rc" -eq 0 ]; then
  ls -lh ~/axion/out/target/product/X6833B/axion*.zip
fi
