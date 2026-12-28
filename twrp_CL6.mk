#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/tecno/CL6

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from CL6 device
$(call inherit-product, device/tecno/CL6/device.mk)

# Inherit OrangeFox-specific settings
$(call inherit-product-if-exists, $(DEVICE_PATH)/fox_CL6.mk)

PRODUCT_DEVICE := CL6
PRODUCT_NAME := twrp_CL6
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := TECNO CL6
PRODUCT_MANUFACTURER := TECNO
PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="CL6-OP-user 16 BP2A.250605.031.A3 301400013 release-keys"

BUILD_FINGERPRINT := TECNO/CL6-OP/TECNO-CL6:16/BP2A.250605.031.A3/301400013:user/release-keys
