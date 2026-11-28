#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from lapis device
$(call inherit-product, device/xiaomi/lapis/device.mk)

PRODUCT_DEVICE := lapis
PRODUCT_NAME := twrp_lapis
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi Note 15 Pro 5G
PRODUCT_MANUFACTURER := xiaomi
PRODUCT_GMS_CLIENTID_BASE := android-alps

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="hal_lapis_mt6878_global-user 14 UP1A.231005.007 OS3.0.309.0.WPPMIXM release-keys"

BUILD_FINGERPRINT := alps/hal_lapis_mt6878_global/lapis:16/BP2A.250605.031.A3/OS3.0.309.0.WPPMIXM:user/release-keys

PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true
