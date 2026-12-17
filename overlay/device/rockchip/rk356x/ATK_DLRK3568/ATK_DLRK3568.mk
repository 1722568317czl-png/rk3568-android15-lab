#
# Copyright 2014 The Android Open-Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# First lunching is U, api_level is 34
PRODUCT_SHIPPING_API_LEVEL := 34
PRODUCT_DTBO_TEMPLATE := $(LOCAL_PATH)/dt-overlay.in
PRODUCT_SDMMC_DEVICE := fe2b0000.dwmmc

include device/rockchip/common/build/rockchip/DynamicPartitions.mk
include device/rockchip/rk356x/ATK_DLRK3568/BoardConfig.mk
include device/rockchip/common/BoardConfig.mk
$(call inherit-product, device/rockchip/rk356x/device.mk)
$(call inherit-product, device/rockchip/common/device.mk)
$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

#DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/../overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_NAME := ATK_DLRK3568
PRODUCT_DEVICE := ATK_DLRK3568
PRODUCT_BRAND := ALIENTEK
PRODUCT_MODEL := ATK_DLRK3568
PRODUCT_MANUFACTURER := ALIENTEK
PRODUCT_AAPT_PREF_CONFIG := xhdpi
#
## add Rockchip properties
#
PRODUCT_PROPERTY_OVERRIDES += ro.sf.lcd_density=320
PRODUCT_PROPERTY_OVERRIDES += ro.wifi.sleep.power.down=true
PRODUCT_PROPERTY_OVERRIDES += persist.wifi.sleep.delay.ms=0
PRODUCT_PROPERTY_OVERRIDES += persist.bt.power.down=true
PRODUCT_SYSTEM_PROPERTIES += persist.sys.locale=zh-Hans-CN
PRODUCT_SYSTEM_PROPERTIES += persist.sys.timezone=Asia/Shanghai
PRODUCT_SYSTEM_EXT_PROPERTIES += ro.lockscreen.disable.default=true

# exFat文件系统支持
PRODUCT_PACKAGES += \
	dump.exfat \
	tune.exfat \
	mkfs.exfat \
	fsck.exfat

# 添加CAN测试工具
PRODUCT_PACKAGES += \
	candump \
	cansend \
	cansequence \
	canbusload \
	canfdtest \
	cangen \
	cangw \
	canlogserver \
	canplayer \
	cansniffer


PRODUCT_PACKAGES += libstdc++_vendor32
