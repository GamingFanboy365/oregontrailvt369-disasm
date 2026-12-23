# ROM map

Offsets in the flash image, without the 16-byte header.

| Offset | Bank | Contents |
|---|---|---|
| 00000-1FFFF | 00-0F | background tiles: title, menu, map, boot, travel strips, wagon party, tombstone |
| 20000-39FFF | 10-1C | 16x16 sprite tiles: common, travel, river/raft, hunt, map, test |
| 3A000-3DFFF | 1D-1E | background tiles: fort stores |
| 40000-4DBFF | 20-26 | 55 tile maps, $400 bytes each |
| 50000-5D3FF | 28-2E | text records |
| 60000-6FFFF | 30-37 | game code |
| 70000-715FF | 38 | metasprites |
| 72000-73EFF | 39 | tile blocks (ground, boxes), event text |
| 74000-75FFF | 3A | empty |
| 76000-77FFF | 3B | shared library |
| 78000-7BFFF | 3C-3D | empty |
| 7C000-7FFFF | 3E-3F | fixed: kernel, tables, interrupts, drivers |
| 80000-F3FFF | 40-79 | background tiles: landmarks, arrival, raft, hunt |
| F4000-FFFFF | 7A-7F | empty |

Exact limits of each tile set are in `tools/layout.py`.

| Code bank | What it does |
|---|---|
| 30 | boot, title, points, occupation, start month, Matt's store |
| 31 | names, landmarks, landmark and trail menus |
| 32 | travelling and trail events |
| 33 | supplies, pace, rations, rest, talk, map, fort stores |
| 34 | trading |
| 35 | hunting |
| 36 | river crossings and the raft |
| 37 | tombstone, arrival, Top Ten, fork, Barlow Toll Road, quit, factory test |
| 3B | rules: weather, health, miles, food, death, arithmetic, text drawing |

`ModeTable` in `src/fixed.s` lists
the routine and bank of every screen.
