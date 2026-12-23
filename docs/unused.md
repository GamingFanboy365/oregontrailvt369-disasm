# Unused content

Code is marked `>>>> UNUSED` in the source when no path from RESET, NMI, IRQ or
a jump table reaches it.

## Text nobody can see

| ROM | Text |
|---|---|
| 595A0 | an older version of trading, with an example offer: "You meet another emigrant who want 1 set of clothing. He will trade you 40 pounds of food." The game now builds this text from parts. |
| 5CEB4, 5D100 | second copies of "You are now at Green River..." and "You are now at the Blue Mountains..." |
| 599F1 | "From Independence it is 102miles to the Kansas River crossing." (missing space included) |

All are in `assets/text.txt` under names starting with `Txt_Unused`.

## Graphics

- **Metasprite set 3** ("10" as one sprite): no object list and no code uses it.
  See `dump/metasprites/03_ten_*`.
- **Tile map 15** (43C00): no screen uses it. It seems to belong to a tile set that
  is gone: with every set left in the ROM it draws only jumbled
  letters or blocks.
- Tile maps 22 and 23 are blank (`$FF`).
- Metasprites flipped left-right, top-bottom and both ways
  (`unused_DrawMetaspriteFlipX/Y/XY`). The game draws left and right facing
  animals separately instead.

## Raster split

`IRQ` and `NmiRaster` can add 256 KiB to the tile base at chosen lines, so that
one screen could use more than 1,024 different tiles. Every one of the 54 screens
points to `RasterNone`, so the interrupt is never switched on.

## Left and Right in the stores

Numbers in the stores could once be entered digit by digit, with Left and Right
moving a cursor. The code is still there for food, clothing and ammunition at
Matt's and for oxen, clothing, ammunition and food at the forts
(`unused_*LeftRight`, `unused_*MoveCursor`).

## Fort prices drawn by code

`unused_DrawFortPrices` prints the seven prices of a fort one by one. The final
game has a finished background for each fort instead (screens 47-53).

## Second protection check

`unused_CheckProtection2` sends "Wellmind", the first eight letters of
**"Wellminds Technology"**, to the protection chip and checks all replies. That
name is nowhere on screen and is presumably the developer. On failure it jumps
through two pointers (`$01F0`, `$01F6`) that nothing ever sets.

## Test and demo leftovers

- `unused_DemoPartySetup`, `unused_DemoNames`: fill in a party without asking.
- `unused_StoreDemoCall`, `unused_StoreSelectLater`, `unused_StoreDemoKeys`:
  the demo working the store by itself.
- `unused_TestGraveName`: a name for testing the tombstone.
- `unused_EepromCheckFormat`, `unused_EeSclIn`, `unused_EeSendAck`: EEPROM.
- `unused_ClampOxen` (two copies), `unused_SetBlockAttributes`,
  `unused_IncPtr1` and several lone `rts` and `rti`.
- Build date `201712011039` (1 December 2017, 10:39) at FF00.

Used, but hidden: the factory test and the shop demo; see
[hardware.md](hardware.md).

## Bugs found on the way

- Buying too many wagon tongues at a fort shows the message for **axles**
  (`LimitTongues` shows text 6 instead of 7).
- Snow slows the wagon wrongly; see [game_mechanics.md](game_mechanics.md).
