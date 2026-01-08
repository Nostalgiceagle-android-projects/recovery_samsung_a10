#
# Copyright (C) 2020 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Release name
PRODUCT_RELEASE_NAME := a10

# Inherit some common stuff.
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, device/samsung/a10/device.mk)

# Charger
PRODUCT_PACKAGES += \
    charger_res_images

## TWRP - Flags
TW_DEVICE_VERSION                := equinoX
TW_THEME                          := portrait_hdpi
TW_INCLUDE_PYTHON               := true
TW_NO_SCREEN_BLANK             := true
TW_FRAMERATE                     := 60
TARGET_RECOVERY_PIXEL_FORMAT := "ABGR_8888"
TW_BRIGHTNESS_PATH              := "/sys/class/backlight/panel/brightness"
TW_MAX_BRIGHTNESS               := 255
TW_DEFAULT_BRIGHTNESS           := 125
TW_SKIP_COMPATIBILITY_CHECK    := true
TW_Y_OFFSET                         := 60
TW_H_OFFSET                         := -60
TW_DEFAULT_LANGUAGE              := en
TW_EXTRA_LANGUAGES               := true
TW_EXCLUDE_APEX                   := true
TW_INCLUDE_RESETPROP             := true
TW_EXCLUDE_DEFAULT_USB_INIT     := true
TARGET_USE_CUSTOM_LUN_FILE_PATH := "/sys/kernel/config/usb_gadget/g1/functions/mass_storage.0/lun.%d/file"
TW_NO_REBOOT_BOOTLOADER         := true
TW_HAS_DOWNLOAD_MODE            := true
TW_INCLUDE_NTFS_3G                  := true
TW_USE_NEW_MINADBD                := true
TW_NO_LEGACY_PROPS                 := true
TW_USE_TOOLBOX                      := true
TW_INTERNAL_STORAGE_PATH         := "/data/media/0"
TW_INTERNAL_STORAGE_MOUNT_POINT := "data"
TW_EXTERNAL_STORAGE_PATH          := "/external_sd"
TW_EXTERNAL_STORAGE_MOUNT_POINT := "external_sd"
RECOVERY_SDCARD_ON_DATA            := true

## Device identifier. This must come after all inclusions
PRODUCT_NAME := twrp_a10
PRODUCT_DEVICE := a10
PRODUCT_MODEL := Galaxy_A10
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung
