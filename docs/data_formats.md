# Data formats

## Tiles

Both kinds are 4 bits per pixel, low nibble first (left pixel), rows top to
bottom, not split into planes. Background tiles are 8x8 (32 bytes), sprite
tiles 16x16 (128 bytes). Sprite colour 0 is transparent.

## Tile maps

$400 bytes: 32x30 tile numbers, then 64 attribute bytes. The two attribute
bits of each 2x2 group are bits 8-9 of its four tile numbers. `assets/maps/`
has the complete 10-bit numbers as text. Maps, tile sets and sprite sets have
labels too (`Map_`, `Tiles_`, `Sprites_`); a tile sheet that outgrows its banks
moves to the empty ones at the end of the ROM.

## Screens

`ScreenTable` points to 54 descriptors: tile map, tile base, background
palette, sprite palette, flags, raster table, object list. Palettes are 256
background and 128 sprite colours, little endian, red in the high bits.

## Metasprites (bank $38)

```
MetaspriteSets -> set -> (animation, 0) ... -> (cells, attribute) ... 0
cells: columns, rows, then columns x rows words; 0 = empty
```

- Each cell is one 16x16 sprite tile; the word is its number from the sprite
  base of the current screen.
- The position of an object is the **top left corner** of the grid. There are
  no per-tile offsets, so frames of an animation line up at that corner.
- Attribute: palette = bits 0-1, plus bit 5 as palette bit 2.
- An object (`object` macro) is set, animation, frame, x, y. Set $FF hides it.
  Lower object numbers are in front.

`make dump` puts all of this together. `metasprites.json` gives, per frame, the
ROM address, palette, size and the OAM cells (`x`, `y`, `tile`).

## Text

A record is x, y, width, height, then the characters in fixed-width lines.
`MsgDirectory[msgGroup][msgSub][msgItem]` gives address, bank and font.
Characters go through `FontMap` (white on black) or `FontMapAlt` (black on
white) to a glyph tile. `~` is an opening quote; $80 is a blank.

The records have names (`Txt_<group>_<msgSub>_<msgItem>`). The build writes their
addresses to `build/data/assets.inc`. A text that outgrows its place moves to a
free one and its label follows. The trail messages (`box`) must stay in one bank.

Line breaks are baked into the records as padding, which matters for the GBA
port: lines have to be joined and wrapped again.

## Saves

`SaveLayout` lists (address, length) pairs that `SaveGame` copies to the
EEPROM one after the other. A formatted chip is marked with $AA $55. The Top
Ten is stored separately.
