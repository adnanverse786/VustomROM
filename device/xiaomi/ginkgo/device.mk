# DexOS minimal gaming-focused product additions for ginkgo

$(call inherit-product, vendor/dexos/gapps/core-gapps.mk)

PRODUCT_PACKAGES += \
    DexGameSpace \
    DexShutter

PRODUCT_COPY_FILES += \
    device/xiaomi/ginkgo/init/init.dexos.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.dexos.rc \
    vendor/dexos/etc/init/init.dexos.performance.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.dexos.performance.rc \
    vendor/dexos/prebuilt/dexos_gamed:$(TARGET_COPY_OUT_VENDOR)/bin/dexos_gamed \
    vendor/dexos/config/dexos_system.prop:$(TARGET_COPY_OUT_PRODUCT)/etc/dexos_system.prop \
    device/xiaomi/ginkgo/rootdir/etc/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom \
    device/xiaomi/ginkgo/permissions/privapp-permissions-dexos.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-dexos.xml \
    vendor/dexos/configs/gaming-whitelist.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/dexos/gaming-whitelist.txt \
    vendor/dexos/configs/packages-blocklist.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/dexos/packages-blocklist.txt

PRODUCT_VENDOR_PROPERTIES += \
    persist.dexos.gamespace.enable=1 \
    persist.dexos.shutter.quicklaunch=1

# Performance + RAM profile
PRODUCT_PRODUCT_PROPERTIES += \
    ro.dexos.performance_mode=gaming \
    ro.dexos.low_ram_profile=false \
    ro.config.low_ram=false \
    ro.launcher.blur.appLaunch=0 \
    persist.sys.dalvik.vm.lib.2=libart.so

# Keep UI simple and free from heavy visual effects
PRODUCT_PRODUCT_PROPERTIES += \
    persist.sys.sf.disable_blurs=1 \
    debug.hwui.renderer=skiagl \
    ro.surface_flinger.use_content_detection_for_refresh_rate=false
