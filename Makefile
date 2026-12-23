# The Oregon Trail (VT369) disassembly
#
#   make          build build/otrail.nes and compare it with the original
#   make extract  baserom.nes -> assets/ (done automatically the first time)
#   make dump     metasprites, animations and whole screens as PNG in dump/
#   make gba      build/otrail.gba for the Game Boy Advance, from build/otrail.nes
#   make engine   compile the GBA engine again (needs gcc-arm-none-eabi)
#   make slowcart the same for testing, always with the safe cartridge timing
#   make status   rebuild and update the progress numbers
#   make clean    remove build/ and dump/ (assets/ holds your edits and stays)
#
# Needs cc65, python3 and your own baserom.nes
# (sha1 257ebc03f333bebebd4bc6ac54f9a057eaa186cf with the NES 2.0 header).

PYTHON := python3
ROM    := build/otrail.nes
SHA1   := 257ebc03f333bebebd4bc6ac54f9a057eaa186cf
ASSETS  = $(shell find assets -type f 2>/dev/null)

.PHONY: all check extract dump gba engine slowcart status clean
all: check

assets/.extracted: | baserom.nes
	$(PYTHON) tools/assets.py extract baserom.nes assets

extract: | baserom.nes
	$(PYTHON) tools/assets.py extract baserom.nes assets

build/data/data1.bin: assets/.extracted $(ASSETS) tools/assets.py tools/layout.py
	$(PYTHON) tools/assets.py build assets build/data

build/main.o: $(wildcard src/*.s) $(wildcard include/*.inc) build/data/data1.bin
	ca65 -g -I include -I src -I build/data --bin-include-dir build/data -o $@ src/main.s

$(ROM): build/main.o otrail.cfg
	ld65 -C otrail.cfg -o $@ --dbgfile build/otrail.dbg -m build/otrail.map build/main.o

check: $(ROM)
	@echo "$(SHA1)  $(ROM)" | sha1sum -c - || \
	  echo "The ROM differs from the original (expected if you changed something)."

dump: | baserom.nes
	$(PYTHON) tools/assets.py dump baserom.nes dump

gba: $(ROM)
	$(PYTHON) tools/gba.py $(ROM) build/otrail.gba

ARM     := arm-none-eabi-
ENGINE  := $(addprefix port/gba/,crt0.s cart.c cpu.c main.c save.c sound.c)
ARMFLAGS := -mcpu=arm7tdmi -mthumb -mthumb-interwork -O2 -ffreestanding \
           -fno-strict-aliasing -Wall -Wextra -nostdlib

engine:
	mkdir -p build/gba
	$(ARM)gcc $(ARMFLAGS) -T port/gba/gba.ld -Wl,-Map,build/gba/engine.map \
	  -o build/gba/engine.elf $(ENGINE) -lgcc
	$(ARM)objcopy -O binary build/gba/engine.elf port/gba/engine.bin

# a build that always acts as a slow flash cartridge
slowcart: $(ROM)
	mkdir -p build/gba
	$(ARM)gcc $(ARMFLAGS) -DCART_TIMING_TEST_FAIL -T port/gba/gba.ld \
	  -o build/gba/slowcart.elf $(ENGINE) -lgcc
	$(ARM)objcopy -O binary build/gba/slowcart.elf build/gba/slowcart.bin
	$(PYTHON) tools/gba.py $(ROM) build/slowcart.gba --engine build/gba/slowcart.bin

status: $(ROM)
	$(PYTHON) tools/status.py

baserom.nes:
	@echo "Put your own ROM here as baserom.nes (sha1 $(SHA1))."; exit 1

clean:
	rm -rf build dump
