#
# Copyright (C) 2026 Project CiRCLE
# Copyright (C) 2026 Resurrected Remix OS
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/infinix/X6833B/device.mk)

# Resurrected Remix flags (must precede vendor/rr inherit)
RR_MAINTAINER := thaliban04
WITH_GMS := true

# Inherit some common Resurrected Remix stuff.
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

BOARD_VENDOR := Infinix
PRODUCT_NAME := rr_X6833B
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

# Disable activity open override for smoother animations
PERF_ANIM_OVERRIDE := false
