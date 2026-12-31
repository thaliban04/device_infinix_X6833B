# Resurrected Remix 17 (Android 17, SDK 37) — Infinix Note 30 4G (`X6833B`)

Maintainer: **thaliban04**  
Base device/vendor tree: **akifakif32 / Project CiRCLE**  
MTK HALs / IMS / Dolby: **MillenniumOSS** & **LineageOS**  
ROM Source: **ResurrectedRemixOS** (`rr-17.0`) + **osm1019** (`vendor_gms`)  
Kernel: **`KagamiChihiro 5.10.276`** (`chihiro-plain` / `chihiro-full-lto`, `7298/7298` KMI)

## Key Fixes & Tuning (`rr17-v2`)
- `rr_X6833B.mk` & `AndroidProducts.mk` bringup (`CP2A.260605.016`, `WITH_GMS=true`, `release-keys`).
- `patches/02_hardware_mediatek_mssi.patch`: Guard empty `BOARD_SHIPPING_API_LEVEL` in `mssi.mk`.
- `patches/03_vendor_X6833B_androidbp_hidls.patch`: Disable 4 overlapping prebuilt MTK HIDLs (`lbs@1.0`, `mtkradioex@2.0`, `mtkradioex@3.0`, `netdagent@1.0`) so Soong uses `hardware/mediatek/interfaces`.
- `sepolicy/vendor/`: Deduplicate `vendor_dynamic_sensor_prop`, 15 duplicate `genfscon` entries, and 2 duplicate `property_contexts` entries.
- `configs/properties/vendor.prop`: `debug.hwui.use_hint_manager=false` (removes `perf_hint` spam), LMKD tuned for 8 GB RAM (`thrashing_limit=40`, `swap_free_low_percentage=15`), deduplicated 8 duplicate keys.
- `configs/properties/product.prop`: Deduplicated `bluetooth.profile.sap.server.enabled`.
- `rootdir/etc/init/hw/init.mt6789.power.rc`: Fixed `system` cgroup stuck at `uclamp.min 100` after boot + fixed typo (`system` -> `system-background` `latency_sensitive 0`), tuned `swappiness 80` for `lz4` ZRAM.
- `patches/04_frameworks_av_cameraservice_ext_log.patch`: Quiet missing optional `libcsextimpl.so` log spam (`ALOGI`, log once).
- Verified live on `X6833B`: `0` tombstones, `0` ANR, `0` SELinux `avc: denied`, `SELinux Enforcing`, `verifiedbootstate=green`, Dual SIM LTE, 120 Hz, `RE GLES (Ganesh)`.

## Signing Keys
Private signing keys are stored separately in the **private** repository `thaliban04/axion-signing-keys` (never committed to public repos).
