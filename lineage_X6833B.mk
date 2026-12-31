#
# Copyright (C) 2026 Project CiRCLE
# Copyright (C) 2026 Lunaris-AOSP
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/infinix/X6833B/device.mk)

# Inherit common Lunaris-AOSP / LineageOS stuff.
WITH_GMS := true
LUNARIS_BUILD_TYPE := Community
TARGET_DISABLE_EPPE := true
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device properties
TARGET_SCREEN_HEIGHT := 2460
TARGET_SCREEN_WIDTH := 1080
BOARD_VENDOR := Infinix
PRODUCT_NAME := lineage_X6833B
PRODUCT_DEVICE := X6833B
PRODUCT_MANUFACTURER := INFINIX
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix X6833B

PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=X6833B \
    BuildFingerprint=Infinix/X6833B-GL/Infinix-X6833B:14/UP1A.231005.007/250217V908:user/release-keys

# Disable activity anim perf override so MD3 Spring & UI transitions stay smooth
PERF_ANIM_OVERRIDE := false

# Lighter blur algorithm for Helio G99 / Mali-G57 smoothness (Hybrid Rendering + Vulkan toggle untouched!)
TARGET_LOW_END_BLUR := true



# Maintainer credit
PRODUCT_SYSTEM_PROPERTIES += \
    ro.lunaris.maintainer=thaliban04
