# DexOS (Android 11) for Redmi Note 8 (ginkgo)

DexOS is designed as a clean, lightweight ROM with gaming-first defaults:
- Simple UI with minimal rendering overhead.
- Efficient RAM tuning (balanced LMK + VM parameters).
- Core GApps only.
- Fast utilities: **Dex Shutter** and **Dex Game Space**.

## Core features implemented
1. Device tree product setup (`dexos_ginkgo`).
2. Game performance service (`dexos_gamed`) started by property trigger.
3. Lightweight game launcher app (`DexGameSpace`) with app shortcuts.
4. Quick camera launcher (`DexShutter`) for instant capture access.
5. Simple boot animation generator script and animation descriptor.
6. Priv-app permission declarations for bundled DexOS apps.
7. SEPolicy stubs for DexOS vendor daemon.
8. Overlay and system property tuning for stable UI performance.

## Critical ROM files/components to include

### Boot and verification images
- `boot.img`
- `recovery.img`
- `dtbo.img`
- `vbmeta.img`
- `vendor_boot.img` (if target uses split vendor ramdisk)

### Dynamic partition payload
- `system`
- `vendor`
- `product`
- `system_ext`
- `odm` (when present)

### Firmware chain (board dependent)
- `modem` / `NON-HLOS.bin`
- Bluetooth firmware
- DSP firmware
- `tz`, `xbl`, `abl`, `hyp` components

## DexOS file map in this repo
- `device/xiaomi/ginkgo/BoardConfig.mk`
- `device/xiaomi/ginkgo/device.mk`
- `device/xiaomi/ginkgo/dexos.mk`
- `device/xiaomi/ginkgo/AndroidProducts.mk`
- `device/xiaomi/ginkgo/vendorsetup.sh`
- `device/xiaomi/ginkgo/init/init.dexos.rc`
- `device/xiaomi/ginkgo/rootdir/etc/fstab.qcom`
- `device/xiaomi/ginkgo/system.prop`
- `device/xiaomi/ginkgo/configs/task_profiles.json`
- `device/xiaomi/ginkgo/configs/powerhint.json`
- `device/xiaomi/ginkgo/configs/media_profiles.xml`
- `device/xiaomi/ginkgo/kernel/vendor_ginkgo_gaming.fragment`
- `device/xiaomi/ginkgo/sepolicy/vendor/*`
- `device/xiaomi/ginkgo/permissions/privapp-permissions-dexos.xml`
- `vendor/dexos/config/dexos_system.prop`
- `vendor/dexos/etc/init/init.dexos.performance.rc`
- `vendor/dexos/prebuilt/dexos_gamed`
- `vendor/dexos/gapps/core-gapps.mk`
- `vendor/dexos/configs/gaming-whitelist.txt`
- `vendor/dexos/configs/packages-blocklist.txt`
- `packages/apps/DexShutter/*`
- `packages/apps/DexGameSpace/*`
- `vendor/dexos/bootanimation/*`

## Build notes
- Lunch target: `dexos_ginkgo-userdebug`
- Include proprietary vendor blobs from Android 11 MIUI base for camera, media, radio, and sensors.
- Keep background services limited to essentials for game stability and low heat.
