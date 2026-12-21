.PHONY: readme firmware flash

UF2 := firmware/hkb.uf2
PICO_DRIVE := /Volumes/RPI-RP2

readme:
	bash smart_readme.sh

firmware:
	cd firmware && cargo make uf2 --release

flash: firmware
	@test -d $(PICO_DRIVE) || { echo "$(PICO_DRIVE) not mounted: hold Tab (or BOOTSEL) while plugging in the board"; exit 1; }
	cp $(UF2) $(PICO_DRIVE)/
