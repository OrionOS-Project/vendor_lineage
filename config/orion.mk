# OrionOS 17.0 (Superoxide) minimal bringup configuration

# Overlay & Addons
$(call inherit-product-if-exists, vendor/addons/config.mk)

# DRM Service
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    drm.service.enabled=true \
    media.mediadrmservice.enable=true

# Disable RescueParty due to high risk of data loss
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.disable_rescue=true

# Don't compile SystemUITests
EXCLUDE_SYSTEMUI_TESTS := true

# Blur
TARGET_ENABLE_BLUR ?= false

ifeq ($(TARGET_ENABLE_BLUR),true)
USES_BLUR := 1
else
USES_BLUR := 0
endif

PRODUCT_PRODUCT_PROPERTIES += \
    ro.sf.blurs_are_expensive=$(USES_BLUR) \
    ro.surface_flinger.supports_background_blur=$(USES_BLUR) \
    persist.sysui.disableBlur=$(shell echo $$((1 - $(USES_BLUR))))

# Enable dex2oat64 to do dexopt
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    dalvik.vm.dex2oat64.enabled=true

# GApps (PixelOS-AOSP vendor_pixel_gms-17)
ifeq ($(ORION_GAPPS),true)
    DONT_DEXPREOPT_PREBUILTS := true
    RELAX_USES_LIBRARY_CHECK := true

    $(call inherit-product-if-exists, vendor/pixel/gms/products/gms.mk)
endif
