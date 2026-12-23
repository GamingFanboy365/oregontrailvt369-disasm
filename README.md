# The Oregon Trail (VT369) disassembly

A disassembly of The Oregon Trail handheld by Basic Fun, a VT369
"NES on a chip" game. It rebuilds the original ROM byte for byte.

<!-- status:begin -->
**Disassembly: 100.0%** `████████████████████`  
**GBA port: 88%** `█████████████████░░░`
<!-- status:end -->

Details and the to-do list: [STATUS.md](STATUS.md)

**Bring your own ROM.** Graphics, maps and most text are not in this
repository; they are extracted from your copy. (Short event messages and table
strings that sit between the code are part of the source.)

## Building

You need cc65 (`ca65`, `ld65`), Python 3 and make. Put the ROM here as
`baserom.nes`; its SHA-1 with the NES 2.0 header (mapper 427) is
`257ebc03f333bebebd4bc6ac54f9a057eaa186cf`.

```bash
make
```

This extracts `assets/`, builds `build/otrail.nes` and checks its SHA-1.

## Assets

```bash
make dump
```

writes pictures of everything as it looks in the game:

| Folder | Contents |
|---|---|
| `dump/metasprites/` | all 294 metasprites put together from their 16x16 tiles, right palette, transparent background; `metasprites.json` has the hotspot, palette and every OAM offset |
| `dump/animations/` | each animation as an animated PNG and as a strip, frames lined up on the hotspot |
| `dump/screens/` | all 54 backgrounds |
| `dump/scenes/` | 25 complete game screens: background, text, tile blocks and objects |

The editable originals are in `assets/`: tile sheets (indexed PNG), tile maps
and `text.txt`. `make` puts your edits back into the ROM. Texts and tile sheets may
grow: the build finds room and the code follows by label. Code can move as well,
but banks $33 and $3B are full.

## Game Boy Advance version

You need only Python 3 (3.6 or newer) and your ROM, no compiler:

```bash
python3 tools/gba.py baserom.nes otrail.gba
```

or, with your own changes to the game in it:

```bash
make gba
```

Text keeps its full size on the 240x160 screen. Buttons, limits and how it works:
[docs/gba.md](docs/gba.md).

## Contents

| Path | |
|---|---|
| `src/bank30.s` - `bank37.s` | game code, one file per 8 KiB bank |
| `src/bank38.s` | metasprite tables |
| `src/bank39.s` | tile blocks and event text |
| `src/bank3b.s` | shared library |
| `src/fixed.s` | fixed banks: kernel, interrupts, drivers, tables |
| `include/` | RAM map, VT369 registers, constants, macros |
| `port/` | Game Boy Advance engine and screen layouts |
| `docs/` | [hardware](docs/hardware.md), [ROM map](docs/rom_map.md), [data formats](docs/data_formats.md), [sound](docs/sound.md), [game mechanics](docs/game_mechanics.md), [unused content](docs/unused.md), [GBA version](docs/gba.md) |
