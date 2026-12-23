# Hardware

What the game code shows about the machine. Facts from elsewhere are marked
with their source.

- **CPU**: VT369 "NES on a chip", a 6502 with a VT-series PPU. The code uses
  plain 6502 instructions; no scrambled opcodes and no second CPU program.
- **ROM**: 1 MiB SPI flash. MAME lists the set as `otrail` (Basic Fun, 2017);
  shops had it from early 2018. The `.nes` file is the flash image behind a
  NES 2.0 header with mapper 427.
- **Teardowns**: [Hackaday](https://hackaday.com/2018/03/14/teardown-the-oregon-trail-handheld)
  opened one up, and Ben Heck [moved the save EEPROMs](https://community.element14.com/challenges-projects/element14-presents/benheck/w/documents/3545/episode-337-oregon-trail-pocket-portable).

## Memory map

| CPU | Contents |
|---|---|
| `$0000-$0FFF` | RAM (`include/ram.inc`) |
| `$8000-$9FFF` | bank chosen by `$4107` (shadow `bank8000`): maps, text, metasprites |
| `$A000-$BFFF` | bank chosen by `$4108` (shadow `bankA000`): game code, or library bank $3B |
| `$C000-$FFFF` | banks $3E and $3F, always there |

Banks are 8 KiB. Game code calls the library through `thunk` (remembers its
own bank in `callerBank`) and a `Far_` trampoline in fixed memory.

Vectors: NMI `$E904`, RESET `$FB07`, IRQ `$EA8A` (raster interrupt, never switched on).

## Video

- 256x240 background, 8x8 tiles, 16 colours. A map cell has a 10-bit tile
  number: the usual NES attribute bits are used as tile bits 8-9, not as a
  palette. Tile base in 8 KiB units at `$2020/$2021`.
- Sprites are 16x16 with 16 colours; base at `$2022/$2023`.
- A raster interrupt can move the tile base part way down the screen, but no
  screen uses it (see [unused.md](unused.md)).
- Colours are 15 bit with **red in the high bits** (`rrrrrgggggbbbbb`).
- The NMI uploads whatever is flagged: palettes, tile map, OAM, registers.
- `LcdInit` sends a start-up table to the LCD controller itself.

## Other devices

| Device | Pins | Code |
|---|---|---|
| Sound chip | `$4153` bits 0-1, 8 bits, lowest first | `PlaySound` |
| Save EEPROM (I2C, "24C04" on the test screen) | `$4150-$4153` bits 2-3 | `EepromRead`, `EepromWrite` |
| Protection chip | `$4148`, `$414A`, `$414B` bits 4-5 | `CheckProtection` |
| Shop demo strap | `$4153` bit 4 low at power-on | `CheckDemoStrap` |

**All sound is made by a separate chip.** The ROM only holds command numbers,
so there is no music or sample data to extract from it. The commands are listed
in [sound.md](sound.md).

The protection chip gets a challenge byte and must answer so that
`swap_nibbles(answer) + challenge = 0`. Ten wrong answers reset the console.

## Hidden modes

- **Factory test**: hold Y + Up while switching on. Screen, colours, keys,
  sound, EEPROM check, and an editor for the EEPROM.
- **Shop demo ("Try Me")**: strap, see above. Switches off after 13 x 30 frames.
- **Auto power-off**: after about 3,300 frames without a key, the game saves
  and tells the sound chip to cut the power (command `$80`).
