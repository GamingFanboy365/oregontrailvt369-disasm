#!/usr/bin/env python3
"""Build the Game Boy Advance version from your own ROM.

    python3 tools/gba.py YOUR_ROM.nes otrail.gba
    python3 tools/gba.py --check otrail.gba

Needs only Python 3.6 or newer: no compiler, no extra modules.  The engine
(port/gba/engine.bin, made from the sources next to it) holds no game data.
YOUR_ROM.nes can also be build/otrail.nes with your own changes in it.

--check looks at a finished file for what a real GBA and flash cartridges insist
on.  Every build does this too.
"""
import argparse
import hashlib
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from layout import ROM_SHA1                                     # noqa: E402
from tunes import pack, read_tunes                             # noqa: E402

PORT = os.path.join(HERE, '..', 'port')
CONFIG, IMAGE = 0x10000, 0x20000
# The boot logo.  The console compares it with its own copy and does not start a
# cartridge without it; it is the same in every GBA cartridge.
LOGO = bytes.fromhex(
    '24ffae51699aa2213d84820a84e409ad11248b98c0817f21a352be199309ce2010464a4af82731'
    'ec58c7e83382e3cebf85f4df94ce4b09c194568ac01372a7fc9f844d73a3ca9a615897a327fc03'
    '9876231dc7610304ae56bf38840040a70efdff52fe036f9530f197fbc08560d68025a963be0301'
    '4e38e2f9a234ffbb3e0344780090cb88113a9465c07c6387f03cafd625e48b380aac7221d4f807')
SAVE_MARKS = (b'SRAM_V', b'SRAM_F_V', b'EEPROM_V', b'FLASH_V', b'FLASH512_V', b'FLASH1M_V')
# RAM addresses, see include/ram.inc
RAM_NAMES = ('mode', 'submode', 'screenId', 'idleFrames', 'idleBlocks')


def ram_addresses():
    text = open(os.path.join(HERE, '..', 'include', 'ram.inc'), encoding='utf-8').read()
    return [int(re.search(r'^%s\s*= \$(\w+)' % n, text, re.M).group(1), 16) for n in RAM_NAMES]


def read_layouts(path):
    """port/layout.txt -> list of ([mode, submode, screen, left, box, pan], 160 line numbers)"""
    out, cur = [], None
    for num, raw in enumerate(open(path, encoding='utf-8'), 1):
        text = raw.split('#')[0].split()
        if not text:
            continue
        if text[0] == '@':
            key = [255 if t == '*' else int(t) for t in text[1:4]]
            opt = dict(t.split('=') if '=' in t else (t, 1) for t in text[4:])
            cur = (key + [int(opt.get('left', 8)), int(opt.get('box', 255)), int(opt.get('pan', 0))], [], num)
            out.append(cur)
            continue
        for t in text:
            m = re.match(r'(\d+)(?:-(\d+))?(?::(\d+))?$', t)
            if not m:
                sys.exit('%s:%d: cannot read "%s"' % (path, num, t))
            a = int(m.group(1))
            b = int(m.group(2) or a)
            n = b - a + 1
            k = int(m.group(3) or n)
            cur[1].extend(a + (2 * i + 1) * n // (2 * k) for i in range(k))
    for _, lines, num in out:
        if len(lines) != 160 or lines != sorted(lines) or lines[-1] > 255:
            sys.exit('%s:%d: needs 160 lines in order, has %d' % (path, num, len(lines)))
    return out


def yes_no_tiles(image):
    """Tile numbers of "Y/N", through the game's own character table."""
    fixed = image[0x7C000:0x80000]
    at = fixed.find(b'\x20\x00')
    while at >= 0 and not (fixed[at + 4:at + 6] == b'0\0' and fixed[at + 8:at + 10] == b'1\0'):
        at = fixed.find(b'\x20\x00', at + 1)
    if at < 0:
        sys.exit('character table not found: is this an Oregon Trail VT369 ROM?')
    table = {}
    while fixed[at + 1] == 0 and 32 <= fixed[at] < 127 and fixed[at] not in table:
        table[fixed[at]] = struct.unpack_from('<H', fixed, at + 2)[0]
        at += 4
    return [fixed[table[c] - 0xC000] for c in b'Y/N']


def problems(d):
    """What a real console or a flash cartridge would trip over (docs/GBA-HARDWARE-CHECKLIST.md)"""
    out = []
    if len(d) < 0xC0:
        return ['too short']
    if d[3] != 0xEA:
        out.append('no ARM branch at the start')
    if d[4:0xA0] != LOGO:
        out.append('boot logo wrong or missing')
    if not re.match(rb'[A-Z0-9 ]+\0*$', d[0xA0:0xAC]):
        out.append('title is not uppercase ASCII with zeros behind it')
    if not re.match(rb'[A-Z0-9]{4}$', d[0xAC:0xB0]):
        out.append('bad game code')
    if d[0xB2] != 0x96 or d[0xB3] != 0:
        out.append('fixed header bytes wrong')
    if d[0xBD] != -(0x19 + sum(d[0xA0:0xBD])) & 0xFF:
        out.append('header checksum wrong')
    marks = [(m.start(), m.group()) for k in SAVE_MARKS for m in re.finditer(re.escape(k) + rb'\d', d)]
    if len(marks) != 1 or not marks[0][1].startswith(b'SRAM_V') or marks[0][0] % 4:
        out.append('needs exactly one save marker, SRAM_Vnnn, at a multiple of 4; found %s' % marks)
    return out


def check(path):
    with open(path, 'rb') as f:
        bad = problems(f.read())
    for b in bad:
        print('%s: %s' % (path, b))
    return not bad


def main():
    if len(sys.argv) == 3 and sys.argv[1] == '--check':
        if not check(sys.argv[2]):
            sys.exit(1)
        print('%s: header and save marker are right' % sys.argv[2])
        return
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('rom')
    ap.add_argument('output')
    ap.add_argument('--engine', default=os.path.join(PORT, 'gba', 'engine.bin'), help=argparse.SUPPRESS)
    ap.add_argument('--layout', default=os.path.join(PORT, 'layout.txt'), help=argparse.SUPPRESS)
    args = ap.parse_args()

    rom = open(args.rom, 'rb').read()
    if len(rom) != 0x100010 or rom[:4] != b'NES\x1a':
        sys.exit('%s: expected the 1 MiB Oregon Trail VT369 ROM with its 16-byte header' % args.rom)
    if hashlib.sha1(rom).hexdigest() != ROM_SHA1:
        print('Note: this ROM differs from the original (fine if you changed it).')
    image = rom[16:]

    engine = bytearray(open(args.engine, 'rb').read())
    if len(engine) > CONFIG:
        sys.exit('engine too big')
    layouts = read_layouts(args.layout)
    config = struct.pack('<4s6H3Hxx', b'OTGB', *(ram_addresses() + [len(layouts)] + yes_no_tiles(image)))
    body = b''.join(bytes(head + lines) for head, lines, _ in layouts)
    body += bytes(-len(body) % 4)
    tunes, where = read_tunes(), []
    for i in range(10):                 # offsets in words, 0 = silent
        where.append((len(config) + 20 + len(body)) // 4 if i in tunes else 0)
        body += pack(tunes[i]) if i in tunes else b''
    config += struct.pack('<10H', *where) + body
    if len(config) > IMAGE - CONFIG:
        sys.exit('too many layouts and tunes')

    engine[4:0xA0] = LOGO
    engine[0xBD] = -(0x19 + sum(engine[0xA0:0xBD])) & 0xFF
    out = bytes(engine).ljust(CONFIG, b'\xff') + config.ljust(IMAGE - CONFIG, b'\xff') + image
    with open(args.output, 'wb') as f:
        f.write(out)
    if not check(args.output):
        sys.exit('this file would not work on a real GBA')
    print('%s: %d KiB' % (args.output, len(out) // 1024))


if __name__ == '__main__':
    main()
