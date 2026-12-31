#
# Copyright (C) 2026 Project CiRCLE
# Copyright (C) 2026 AxionAOSP
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/infinix/X6833B/device.mk)

# Inherit some common AxionOS / LineageOS stuff.
TARGET_DISABLE_EPPE := true
BYPASS_CHARGE_SUPPORTED := true
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# AxionOS Specific Flags
AXION_MAINTAINER := thaliban04
AXION_PROCESSOR := MediaTek_Helio_G99
AXION_CAMERA_REAR_INFO := 64,2
AXION_CAMERA_FRONT_INFO := 16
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

# Time
LINEAGE_VERSION_APPEND_TIME_OF_DAY := true

# Enable activity open override fix for low-end devices or devices affected by activity open/exit freezing issue
PERF_ANIM_OVERRIDE := false
