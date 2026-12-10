# Build the Embedway BS8120-48Y8C board dtb (Phytium PE2204/E2000Q host).
# pe220x.dtsi/pe2204.dtsi come from the Phytium openEuler patch
# (arch/arm64/boot/dts/phytium); dt-bindings headers are from Linux 5.10.
DTB := pe2204-embedway-bs8120_48y8c_8096.dtb

all: $(DTB)

$(DTB): %.dtb: %.dts pe2204.dtsi pe220x.dtsi
	cpp -nostdinc -I. -undef -x assembler-with-cpp $< > $*.tmp.dts
	dtc -@ -I dts -O dtb -o $@ $*.tmp.dts
	rm -f $*.tmp.dts

clean:
	rm -f *.dtb *.tmp.dts

.PHONY: all clean
