# Game Boy Advance version

```bash
python3 tools/gba.py baserom.nes otrail.gba
```

Python 3.6 or newer is all it takes. The result holds your ROM, so keep it to
yourself. The repository has no game data in it: only the engine, as source and
compiled (`port/gba/engine.bin`), and the screen layouts. (`tools/gba.py` holds
the 156-byte Nintendo logo that every GBA cartridge needs to start.)

## Buttons

| GBA | Original |
|---|---|
| D-pad | arrows |
| A | ENTER; Y while a `<Y/N>` question is on the screen |
| B | WAGON (size up the situation); N while a `<Y/N>` question is on the screen |
| Start, Select | ENTER, WAGON |
| R, L | Y, N |

In the hunt, the D-pad walks and aims in eight directions (the original has extra
buttons for the diagonals), and A shoots, also while walking.

On the map, Left and Right scroll as in the original, and Up and Down move the
picture too. For the factory test, hold L + Up while switching on.

The game saves to 32 KiB SRAM through its own "Save and quit". It then switches
itself off: the screen goes dark, and any button starts it again. The automatic
power-off after a minute without a button is disabled.

## How it works

| File | |
|---|---|
| `port/gba/cpu.c` | runs the original 6502 program from your ROM and stands in for the console's chips: tile maps, sprites, save EEPROM, protection chip, multiplier |
| `port/gba/main.c` | shows the picture with the GBA's own background and sprites, reads the buttons |
| `port/gba/save.c` | keeps the save chip's contents in SRAM, two copies in turn |
| `port/gba/cart.c` | tests how fast the cartridge can be read |
| `port/gba/sound.c` | sound effects |
| `port/tunes.txt` | the landmark tunes |
| `port/layout.txt` | which lines of each screen are shown |
| `tools/gba.py` | puts engine, layouts and ROM together |

So the game itself is not rewritten. It is the original program, and what you
change in `src/` or `assets/` is in the GBA version after `make gba`.

**Screen layouts.** The original picture is 256x240, the GBA's is 240x160. The
engine does not shrink it. 8 pixels are cut off at each side, which are empty in
almost all texts, and each GBA line shows one line of the original, chosen in
`port/layout.txt`. Letters are 7 pixels high in rows of 8, so all text fits at
full size: only gaps, frames and artwork lose lines. The hunt and the raft ride
are shrunk evenly instead, because things move about there, and the map is not
shrunk at all. Sprites are shrunk like the lines behind them.

**Time saved.** Loops that wait for the next frame are recognised and skipped,
and so are delays meant for slow chips.

## Sound

The original's sounds are in a separate chip and not in the ROM
([sound.md](sound.md)). The effects here (cursor, choice, rifle, breakage, river,
rain, thunder, wagon) are new, simple ones.

The landmark tunes are **not the handheld's own music** either. They are the old
songs that the 1985 computer game plays at these places, going by
[a list on the Video Game Music Nerd blog](http://videogamemusicnerd.blogspot.com/2013/05/my-gaming-audio-history-oregon-trail.html);
its manual says they "were popular by 1848". The melodies follow transcriptions
of these traditional songs on abcnotation.com. The handheld has only nine tune
commands, one for all rivers and one for all forts, so those got one song each:

| Place | Song |
|---|---|
| Independence | Yankee Doodle |
| Rivers | Shenandoah (Snake River in 1985) |
| Forts | The Campbells Are Coming (Fort Kearney in 1985) |
| Chimney Rock | Auld Lang Syne |
| Independence Rock | Wayfaring Stranger |
| South Pass | Believe Me, If All Those Endearing Young Charms |
| Soda Springs | Charlie Is My Darling |
| Blue Mountains | Long, Long Ago |
| Willamette Valley | Vive l'Amour (Vive la Compagnie) |

They are in `port/tunes.txt` as plain ABC notation: change them, or delete one to
make that place silent, and build again. To hear them without a GBA:

```bash
python3 tools/tunes.py tunes
```

## Known differences

- Changing screens takes about twice as long as on the original (typically under
  a second, two seconds for the Top Ten).
- On-screen text still names the original buttons (ENTER, WAGON).
- Two texts use the very last column, so they lose a full stop ("You might get a
  buffalo...") and an exclamation mark ("Poor animals!").
- Scenes with many sprites can miss a frame now and then.

## Testing

`port/test/gbarun.c` runs the build in mGBA's library without a window. Its `b`
command plays with random buttons and checks on every screen that no line of any
letter is missing.

## On a real GBA

The build follows [GBA-HARDWARE-CHECKLIST.md](GBA-HARDWARE-CHECKLIST.md): right
header with the boot logo, clean start from any flash cartridge menu, one SRAM
save marker. At power-on it tests whether the cartridge can run at full speed and
otherwise uses the safe timing. If it still misbehaves, **hold Select while
switching on** to force the safe timing.

It has not been tried on a console yet. If you do and something is wrong, note
the GBA model, the flash cartridge and its firmware, whether extras such as
real-time saves were on, and whether holding Select changes it.

## Changing the engine

Install `gcc-arm-none-eabi` and run `make engine gba`.
