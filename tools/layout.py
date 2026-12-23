"""Where everything lives in the 1 MiB PRG ROM (offsets without the header)."""

ROM_SHA1 = '257ebc03f333bebebd4bc6ac54f9a057eaa186cf'

# Background tiles: 8x8, 4 bits per pixel, 32 bytes, low nibble = left pixel.
# (offset, end of data, name, screen whose palette suits it)
BG_TILES = [
    (0x00000, 0x04000, 'title', 0),
    (0x04000, 0x0A000, 'menu', 4),
    (0x0A000, 0x10000, 'map', 13),
    (0x10000, 0x12000, 'boot', 28),
    (0x12000, 0x14000, 'grassland', 15),
    (0x14000, 0x18000, 'mountains', 16),
    (0x18000, 0x1C000, 'wagon_party', 17),
    (0x1C000, 0x20000, 'tombstone', 19),
    (0x3A000, 0x3E000, 'fort_store', 47),
    (0x80000, 0x86000, 'independence', 30),
    (0x86000, 0x8C000, 'kansas_river', 31),
    (0x8C000, 0x92000, 'big_blue_river', 32),
    (0x92000, 0x98000, 'fort_kearney', 33),
    (0x98000, 0x9E000, 'chimney_rock', 34),
    (0x9E000, 0xA4000, 'fort_laramie', 35),
    (0xA4000, 0xAA000, 'independence_rock', 36),
    (0xAA000, 0xB0000, 'south_pass', 37),
    (0xB0000, 0xB8000, 'green_river', 38),
    (0xB8000, 0xBE000, 'fort_bridger', 39),
    (0xBE000, 0xC4000, 'soda_springs', 40),
    (0xC4000, 0xCA000, 'fort_hall', 41),
    (0xCA000, 0xD0000, 'snake_river', 42),
    (0xD0000, 0xD6000, 'fort_boise', 43),
    (0xD6000, 0xDC000, 'blue_mountains', 44),
    (0xDC000, 0xE2000, 'fort_walla_walla', 45),
    (0xE2000, 0xEA000, 'the_dalles', 46),
    (0xEA000, 0xF0000, 'arrival', 20),
    (0xF0000, 0xF2000, 'raft', 27),
    (0xF2000, 0xF4000, 'hunt', 23),
]
# Sprite tiles: 16x16, 4 bits per pixel, 128 bytes.
SPR_TILES = [
    (0x20000, 0x24000, 'common'),
    (0x24000, 0x2A000, 'travel'),
    (0x2A000, 0x2E000, 'river'),
    (0x2E000, 0x34000, 'hunt'),
    (0x34000, 0x36000, 'map'),
    (0x36000, 0x3A000, 'test'),
]
MAPS = (0x40000, 55)            # tile maps, 0x400 bytes each
TEXT = (0x50000, 0x60000)
