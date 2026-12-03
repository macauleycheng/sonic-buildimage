SHELL = /bin/bash
.ONESHELL:
.SHELLFLAGS += -e


MAIN_TARGET = $(FLASHROM)

$(addprefix $(DEST)/, $(MAIN_TARGET)): $(DEST)/% :
	rm -rf ./flashrom-$(FLASHROM_VERSION_FULL)
	# Obtain flashrom
	for r in 1 2 3 4 5 6 7 8 9 10; do git clone https://gh-proxy.com/https://github.com/flashrom/flashrom.git flashrom-$(FLASHROM_VERSION_FULL) && break; sleep 5; done
	pushd ./flashrom-$(FLASHROM_VERSION_FULL)

	# Check out tag: tags/0.9.7
	git checkout -b flashrom-src tags/$(FLASHROM_VERSION_FULL)

	# Apply patch series
	stg init
	stg import -s ../patch/series

	# Build package
	dpkg-buildpackage -rfakeroot -b -us -uc -j$(SONIC_CONFIG_MAKE_JOBS)
	popd

	mv $* $(DEST)/
