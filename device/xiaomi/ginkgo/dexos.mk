# DexOS product makefile (Android 11)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/xiaomi/ginkgo/device.mk)

PRODUCT_NAME := dexos_ginkgo
PRODUCT_DEVICE := ginkgo
PRODUCT_BRAND := DexOS
PRODUCT_MODEL := Redmi Note 8
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-dexos

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=ginkgo \
    BUILD_FINGERPRINT=xiaomi/ginkgo/ginkgo:11/RQ3A.210905.001/DEXOS:user/release-keys
