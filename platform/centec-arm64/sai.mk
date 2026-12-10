# Centec SAI

# Directory with locally built Centec SAI debs (libsai, libsai-dev, centec-dal).
# Leave empty to download the published Centec SAI instead.
CENTEC_SAI_DEB_LOCAL_PATH ?= $(PLATFORM_PATH)/sai-debs

ifneq ($(CENTEC_SAI_DEB_LOCAL_PATH), )
# SAI 1.17.5-6.2 for TsingMa.GX (CTC8120), built with sai_sonic_deb_make.sh -c 8 -g
export CENTEC_SAI_VERSION = 1.17.5-6.2
else
export CENTEC_SAI_VERSION = 1.11.0-1
endif

export CENTEC_SAI = libsai_$(CENTEC_SAI_VERSION)_$(PLATFORM_ARCH).deb
export CENTEC_SAI_DEV = libsai-dev_$(CENTEC_SAI_VERSION)_$(PLATFORM_ARCH).deb

ifneq ($(CENTEC_SAI_DEB_LOCAL_PATH), )
$(CENTEC_SAI)_PATH = $(CENTEC_SAI_DEB_LOCAL_PATH)
$(CENTEC_SAI_DEV)_PATH = $(CENTEC_SAI_DEB_LOCAL_PATH)
SONIC_COPY_DEBS += $(CENTEC_SAI) $(CENTEC_SAI_DEV)

# DAL kernel module for the SONiC kernel; installed by the platform module, not syncd
export CENTEC_DAL = centec-dal_1.0+$(KVERSION_SHORT)_$(PLATFORM_ARCH).deb
$(CENTEC_DAL)_PATH = $(CENTEC_SAI_DEB_LOCAL_PATH)
$(CENTEC_DAL)_PLATFORM = arm64-embedway_bs8120-r0
SONIC_COPY_DEBS += $(CENTEC_DAL)
else
export CENTEC_SAI_URL_PREFIX = "https://github.com/CentecNetworks/sonic-binaries/raw/master/$(PLATFORM_ARCH)/sai"
$(CENTEC_SAI)_URL = $(CENTEC_SAI_URL_PREFIX)/$(CENTEC_SAI)
$(CENTEC_SAI_DEV)_URL = $(CENTEC_SAI_URL_PREFIX)/$(CENTEC_SAI_DEV)
SONIC_ONLINE_DEBS += $(CENTEC_SAI)
SONIC_ONLINE_DEBS += $(CENTEC_SAI_DEV)
endif

$(eval $(call add_conflict_package,$(CENTEC_SAI_DEV),$(LIBSAIVS_DEV)))
$(CENTEC_SAI_DEV)_DEPENDS += $(CENTEC_SAI)
