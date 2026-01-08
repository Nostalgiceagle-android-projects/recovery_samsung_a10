LOCAL_PATH := device/samsung/a10

# Fastbootd
PRODUCT_PACKAGES += \
	fastbootd \
	android.hardware.fastboot@1.0-impl-mock \
	android.hardware.fastboot@1.0-impl-mock.recovery

TARGET_RECOVERY_FSTAB := \
    $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab
    
PRODUCT_PRODUCT_PROPERTIES += \
	ro.fastbootd.available=true

TARGET_SYSTEM_PROP := \
    $(DEVICE_PATH)/system.prop

# Device shipped APIs
PRODUCT_SHIPPING_API_LEVEL  := 30
PRODUCT_TARGET_VNDK_VERSION := 30
BOARD_SHIPPING_API_LEVEL := 30
SHIPPING_API_LEVEL := 30

# Display Size & Density
TARGET_SCREEN_HEIGHT  := 1520
TARGET_SCREEN_DENSITY := 280
TARGET_SCREEN_WIDTH   := 720
