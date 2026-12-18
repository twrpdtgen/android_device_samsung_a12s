#
# Copyright (C) 2026 The OrangeFox Recovery Project
# Configuração de Produto OrangeFox R17.0 — samsung/a12s
# Derivado de https://github.com/SaneHyuke/android_device_samsung_a127x.git
#

# Herda configuração base
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/base.mk)

# Herda árvore do dispositivo gerada pelo twrpdtgen
$(call inherit-product, device/samsung/a12s/device.mk)

# Herda configurações comuns do OrangeFox / TWRP conforme disponibilidade no manifest
$(call inherit-product-if-exists, vendor/fox/config/common.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

# Identificação do Produto
PRODUCT_DEVICE := a12s
PRODUCT_NAME := fox_a12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A127F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Flags de compatibilidade OrangeFox R17.0
PRODUCT_PROPERTY_OVERRIDES += \
    ro.orangefox.version=R17.0 \
    ro.orangefox.maintainer=a12s-builder
