PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0
ORION_VERSION = Superoxide
ORION_RELEASE_TYPE ?= Beta
ORION_MAINTAINER_LINK ?= https://www.orionos-project.com
ORION_MAINTAINER ?= Unknown

ifeq ($(LINEAGE_VERSION_APPEND_TIME_OF_DAY),true)
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

CURRENT_DEVICE := $(wordlist 2,3,$(subst _, ,$(TARGET_PRODUCT)))
ifneq ($(wildcard vendor/official_maintainer/orion.devices),)
    DEVICE_LIST := $(file < vendor/official_maintainer/orion.devices)
endif
ifneq ($(wildcard vendor/official_maintainer/orion.maintainers),)
    MAINTAINER_LIST := $(file < vendor/official_maintainer/orion.maintainers)
endif

ORION_BUILD_STATUS ?= Unofficial

ifneq ($(filter $(CURRENT_DEVICE),$(DEVICE_LIST)),)
    ifneq ($(ORION_MAINTAINER),)
        ifneq ($(filter $(ORION_MAINTAINER),$(MAINTAINER_LIST)),)
            ORION_BUILD_STATUS := Official
        endif
    endif
endif

ifeq ($(ORION_GAPPS),true)
    ORION_BUILD_VARIANT := GApps
else
    ORION_BUILD_VARIANT := Vanilla
endif

# Set LINEAGE_BUILDTYPE for LineageOS compatibility
LINEAGE_BUILDTYPE := $(if $(filter Official,$(ORION_BUILD_STATUS)),OFFICIAL,UNOFFICIAL)

# Internal version
LINEAGE_VERSION := OrionOS-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(ORION_VERSION)-$(LINEAGE_BUILD)-$(ORION_BUILD_STATUS)-$(ORION_BUILD_VARIANT)-$(LINEAGE_BUILD_DATE)

# Display version
LINEAGE_DISPLAY_VERSION := v$(ORION_VERSION)-$(LINEAGE_BUILD_DATE)

ORION_BUILD_INFO := $(LINEAGE_VERSION)

# OrionOS & LineageOS version properties
PRODUCT_SYSTEM_PROPERTIES += \
    ro.orion.build.version=$(LINEAGE_VERSION) \
    ro.orion.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.orion.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.orion.releasetype=$(ORION_RELEASE_TYPE) \
    ro.modversion=$(ORION_VERSION) \
    ro.orion.build.status=$(ORION_BUILD_STATUS) \
    ro.orion.maintainer=$(ORION_MAINTAINER) \
    ro.orion.maintainer_link=$(ORION_MAINTAINER_LINK) \
    ro.orion.build.variant=$(ORION_BUILD_VARIANT)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineage.version=$(LINEAGE_VERSION) \
    ro.lineage.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.lineage.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.lineage.releasetype=$(LINEAGE_BUILDTYPE)
