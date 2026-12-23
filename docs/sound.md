# Sound commands

`PlaySound` sends one byte to the sound chip. The sounds are inside that chip, so
the names in `include/constants.inc` say **where the game uses a command**, not
what it sounds like.

| Command | Constant | Used for |
|---|---|---|
| 00 | `SND_STOP` | silence, normally sent twice |
| 01 | `SND_TUNE_CHIMNEY_ROCK` | Chimney Rock |
| 02 | `SND_TUNE_SOUTH_PASS` | South Pass |
| 03 | `SND_TUNE_RIVER` | the four river crossings, The Dalles, start of the raft ride |
| 04 | `SND_TUNE_BLUE_MOUNTAINS` | Blue Mountains |
| 05 | `SND_TUNE_SODA_SPRINGS` | Soda Springs |
| 06 | `SND_TUNE_FORT` | every fort |
| 07 | `SND_ARRIVAL` | Willamette Valley |
| 08 | `SND_TUNE_IND_ROCK` | Independence Rock |
| 09 | `SND_TUNE_INDEPENDENCE` | Independence, factory test |
| 0A | `SND_CURSOR` | cursor moves |
| 0B | `SND_ENTER` | a choice is made |
| 0C | `SND_SHOT` | the rifle |
| 0D | `SND_WAGON` | travelling in dry weather |
| 0F | `SND_BREAK` | broken wagon part |
| 11 | `SND_RIVER` | crossing a river, raft ride |
| 12 | `SND_ACCIDENT` | accidents on the river |
| 13 | `SND_RAIN` | travelling in rain |
| 14 | `SND_THUNDER` | thunderstorm |
| 15 | `SND_SNOW` | travelling in snow |
| 80 | `SND_POWEROFF` | sent over and over to switch the console off |

Tunes and background noise are sent with $20 added (`SND_LOOP`), presumably to
repeat them. The game never sends 0E or 10, so the chip may hold sounds nobody
hears.

The GBA version has stand-ins for these, see [gba.md](gba.md#sound).
