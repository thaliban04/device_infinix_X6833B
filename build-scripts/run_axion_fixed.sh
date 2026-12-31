#!/usr/bin/env bash
set -o pipefail
export ANDROID_KEY_PATH="vendor/lineage-priv/keys"
cd ~/axion
exec > >(tee ~/axion/build_fixed.log) 2>&1

echo "=== [AXION-FIXED 2.9 USER CORE BUILD START] $(date -u) ==="
source build/envsetup.sh
axion X6833B user core
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "=== AXION LUNCH FAILED rc=$rc ==="
  echo "$rc" > ~/axion/.build_fixed_rc
  exit "$rc"
fi

mka installclean
mka bacon
rc=$?
echo "=== AXION-FIXED BUILD END rc=$rc $(date -u) ==="
echo "$rc" > ~/axion/.build_fixed_rc
if [ "$rc" -eq 0 ]; then
  ls -lh ~/axion/out/target/product/X6833B/axion*.zip
fi
