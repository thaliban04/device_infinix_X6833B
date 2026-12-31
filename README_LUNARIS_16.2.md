# Lunaris-AOSP 3.15 GMS (Infinix Note 30 / X6833B)

Maintainer & Bug Fixes: **thaliban04** (`ro.lunaris.maintainer=thaliban04`)

## Fixes & Improvements Included
1. **Default Animation -> MD3 Spring (`4`)**:
   - `patches/01_frameworks_base_md3_spring_default.patch`
   - `patches/02_singularity_md3_spring_and_no_atmosphere.patch`
   - `PERF_ANIM_OVERRIDE := false`
2. **Wallpaper Picker Crash Fixed (`NOSAtmosphereEffect` removed)**:
   - `patches/02_singularity_md3_spring_and_no_atmosphere.patch`
   - `patches/03_launcher3_remove_atmosphere_shortcut.patch`
   - `patches/04_vendor_extras_remove_nos_atmosphere.patch`
3. **UI Smoothness (Helio G99 / Mali-G57)**:
   - `TARGET_LOW_END_BLUR := true` (`kawase_darkmoon`)
   - Removed `debug.sf.disable_client_composition_cache=1` and disabled `ro.sf.blurs_are_expensive=1`
   - Hybrid Rendering & `persist.sys.sf.force_vulkan` toggle preserved intact
4. **Multi-Vendor Fingerprint HAL Null-Safe Fix (`vendor_infinix_X6833B` `lunaris-16.2`)**:
   - ARM64 `cbz x0` null-check trampoline in `cancel()`, `enumerate()`, and `remove()`
   - Works normally on intact sensors; eliminates `SIGSEGV` crashes on broken/disconnected sensors
   - Binary SHA-256: `4756bec114d137da49bdbab7d6e67bf2417d37fe90a93e9044753da87e5b764e`
5. **About Phone Specs Override & Maintainer Credit**:
   - `overlay/SettingsResOverlayTarget/res/values/lunaris_strings.xml`
   - `Infinix Note 30` / `MediaTek Helio G99` / `5000 mAh` / `1080 x 2460, 120 Hz`
   - `ro.lunaris.maintainer=thaliban04`
6. **Kernel & Firmware**:
   - Plain `Chiro-kernelku 5.10.276` (`thaliban04/Chiro-kernelku` branch `chihiro-plain`, `7298/7298` KMI CRC, `gzip -n -9` header `1f8b0800000000000203`)
   - Firmware `250217V908` + Fenrir `lk.img` (`3597b86beeab515d04c912d4a8be87ead1ddb92e`)
7. **Release Security**:
   - `user` / `release-keys`, `ro.debuggable=0`, `ro.adb.secure=1`
   - Signed with private signing keys (stored privately in `thaliban04/axion-signing-keys`)

## How to Reproduce
```bash
repo init -u https://github.com/Lunaris-AOSP/android -b 16.2 --git-lfs
repo sync -c --force-sync --no-clone-bundle --no-tags
cp device/infinix/X6833B/local_manifests/lunaris_X6833B.xml .repo/local_manifests/
repo sync -c --force-sync --no-clone-bundle --no-tags
# Apply patches/01..04 to their respective repos:
git -C frameworks/base apply ../../device/infinix/X6833B/patches/01_frameworks_base_md3_spring_default.patch
git -C packages/apps/Singularity apply ../../../device/infinix/X6833B/patches/02_singularity_md3_spring_and_no_atmosphere.patch
git -C packages/apps/Launcher3 apply ../../../device/infinix/X6833B/patches/03_launcher3_remove_atmosphere_shortcut.patch
git -C vendor/extras apply ../../device/infinix/X6833B/patches/04_vendor_extras_remove_nos_atmosphere.patch
source build/envsetup.sh
lunch lineage_X6833B-user
mka bacon
```
