.ONESHELL:
SHELL = /bin/bash
.SHELLFLAGS += -e

MAIN_TARGET = debootstrap_$(DEBOOTSTRAP_VERSION)_all.deb

$(addprefix $(DEST)/, $(MAIN_TARGET)): $(DEST)/% :
	# Remove any stale files (keep dsc/tar.gz for offline reuse)
	rm -rf ./debootstrap-$(DEBOOTSTRAP_VERSION) ./debootstrap*.deb ./debootstrap*.udeb

	# Get source package (local files first, no network needed)
	test -f debootstrap_$(DEBOOTSTRAP_VERSION).dsc || wget -NO debootstrap_$(DEBOOTSTRAP_VERSION).dsc https://snapshot.debian.org/archive/debian/20220801T000000Z/pool/main/d/debootstrap/debootstrap_$(DEBOOTSTRAP_VERSION).dsc
	test -f debootstrap_$(DEBOOTSTRAP_VERSION).tar.gz || wget -NO debootstrap_$(DEBOOTSTRAP_VERSION).tar.gz https://snapshot.debian.org/archive/debian/20220801T000000Z/pool/main/d/debootstrap/debootstrap_$(DEBOOTSTRAP_VERSION).tar.gz
	tar -xzf debootstrap_$(DEBOOTSTRAP_VERSION).tar.gz
	rm -rf debootstrap-$(DEBOOTSTRAP_VERSION) && mv debootstrap debootstrap-$(DEBOOTSTRAP_VERSION)

	# Build source and Debian packages
	pushd debootstrap-$(DEBOOTSTRAP_VERSION)
	patch -p1 -i ../proc-mount.patch
	dpkg-buildpackage -rfakeroot -b -us -uc -j$(SONIC_CONFIG_MAKE_JOBS) --admindir $(SONIC_DPKG_ADMINDIR)
	popd

	# Move the newly-built .deb packages to the destination directory
	mv $(DERIVED_TARGETS) $* $(DEST)/

$(addprefix $(DEST)/, $(DERIVED_TARGETS)): $(DEST)/% : $(DEST)/$(MAIN_TARGET)

