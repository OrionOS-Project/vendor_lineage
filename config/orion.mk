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

# GApps (Evolution-X vendor_gms)
ifeq ($(ORION_GAPPS),true)
    # Don't dexpreopt prebuilts & relax library check for GMS
    DONT_DEXPREOPT_PREBUILTS := true
    RELAX_USES_LIBRARY_CHECK := true

    # Gboard & SetupWizard properties
    PRODUCT_PRODUCT_PROPERTIES += \
        ro.com.google.ime.bs_theme=true \
        ro.com.google.ime.system_lm_dir=/product/usr/share/ime/google/d3_lms \
        ro.setupwizard.esim_cid_ignore=00000001 \
        setupwizard.feature.baseline_setupwizard_enabled=true \
        setupwizard.feature.day_night_mode_enabled=true \
        setupwizard.feature.enable_gil=false \
        setupwizard.feature.enable_quick_start_flow=true \
        setupwizard.feature.enable_restore_anytime=true \
        setupwizard.feature.enable_wifi_tracker=true \
        setupwizard.feature.lifecycle_refactoring=true \
        setupwizard.feature.notification_refactoring=true \
        setupwizard.feature.portal_notification=true \
        setupwizard.feature.provisioning_profile_mode=true

    # Include Google Mobile Services
    ifeq ($(TARGET_USES_MINI_GAPPS),true)
        $(call inherit-product-if-exists, vendor/gms/gms_mini.mk)
    else ifeq ($(TARGET_USES_PICO_GAPPS),true)
        $(call inherit-product-if-exists, vendor/gms/gms_pico.mk)
    else
        $(call inherit-product-if-exists, vendor/gms/gms_full.mk)
    endif
endif
