# Phytium-enabled Linux kernel for the Embedway BS8120 (Phytium E2000Q host).
#
# The kernel built from src/sonic-linux-kernel has no CONFIG_ARCH_PHYTIUM and none of the
# Phytium I2C/GPIO/SPI/eMMC drivers, so it cannot boot this board. The kernel debs delivered
# by Centec (same 5.10.140-1 / 5.10.0-18-2-arm64 version, Phytium patches applied) are used
# instead. They are also the kernel centec-dal.ko was built against.
#
# Put the three debs (image, headers-arm64, headers-common) in CENTEC_KERNEL_DEB_LOCAL_PATH.
# Build with CENTEC_KERNEL_DEB_LOCAL_PATH= (empty) to use the kernel built from source.

CENTEC_KERNEL_DEB_LOCAL_PATH ?= $(PLATFORM_PATH)/kernel-debs

ifneq ($(CENTEC_KERNEL_DEB_LOCAL_PATH), )
SONIC_MAKE_DEBS := $(filter-out $(LINUX_HEADERS_COMMON),$(SONIC_MAKE_DEBS))
$(LINUX_HEADERS_COMMON)_PATH = $(CENTEC_KERNEL_DEB_LOCAL_PATH)
$(LINUX_HEADERS)_PATH = $(CENTEC_KERNEL_DEB_LOCAL_PATH)
$(LINUX_KERNEL)_PATH = $(CENTEC_KERNEL_DEB_LOCAL_PATH)
SONIC_COPY_DEBS += $(LINUX_HEADERS_COMMON)
endif
