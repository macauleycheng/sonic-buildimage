.ONESHELL:
SHELL = /bin/bash
.SHELLFLAGS += -e

MAIN_TARGET = audisp-tacplus_$(AUDISP_TACPLUS_VERSION)_$(CONFIGURED_ARCH).deb

$(addprefix $(DEST)/, $(MAIN_TARGET)): $(DEST)/% :
	# Obtain audisp-tacplus
	rm -rf ./audisp-tacplus

	for r in 1 2 3 4 5 6 7 8 9 10; do git clone https://gh-proxy.com/https://github.com/daveolson53/audisp-tacplus.git && break; sleep 5; done

	# checkout by sha1
	pushd ./audisp-tacplus
	git checkout 559c9f22edd4f2dea0ecedffb3ad9502b12a75b6

	# Apply patches
	cp -r ../patches patches
	quilt push -a

	# fix aclocal depency issue by run auto.sh
	./auto.sh

ifeq ($(CROSS_BUILD_ENVIRON), y)
	dpkg-buildpackage -rfakeroot -b -us -uc -a$(CONFIGURED_ARCH) -Pcross,nocheck -j$(SONIC_CONFIG_MAKE_JOBS) --admindir $(SONIC_DPKG_ADMINDIR)
else
	# build package
	dpkg-buildpackage -rfakeroot -b -us -uc -j$(SONIC_CONFIG_MAKE_JOBS) --admindir $(SONIC_DPKG_ADMINDIR)
endif
	popd

	mv $(DERIVED_TARGETS) $* $(DEST)/

$(addprefix $(DEST)/, $(DERIVED_TARGETS)): $(DEST)/% : $(DEST)/$(MAIN_TARGET)
