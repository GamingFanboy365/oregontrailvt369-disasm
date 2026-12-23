#!/usr/bin/env python3
"""Build the Game Boy Advance version from your own ROM.

    python3 tools/gba.py YOUR_ROM.nes otrail.gba [--logo some.gba]

Needs only Python 3.6 or newer: no compiler, no extra modules.  The engine
(port/gba/engine.bin, made from the sources next to it) holds no game data.
YOUR_ROM.nes can also be build/otrail.nes with your own changes in it.

--logo copies the 156-byte boot logo from a GBA game you own.  Emulators do not
need it, a real console does.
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

PORT = os.path.join(HERE, '..', 'port')
CONFIG, IMAGE = 0x10000, 0x20000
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


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('rom')
    ap.add_argument('output')
    ap.add_argument('--logo', metavar='GAME.gba')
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
    for head, lines, _ in layouts:
        config += bytes(head + lines)
    if len(config) > IMAGE - CONFIG:
        sys.exit('too many layouts')

    if args.logo:
        engine[4:0xA0] = open(args.logo, 'rb').read()[4:0xA0]
    engine[0xBD] = -(0x19 + sum(engine[0xA0:0xBD])) & 0xFF
    out = bytes(engine).ljust(CONFIG, b'\xff') + config.ljust(IMAGE - CONFIG, b'\xff') + image
    with open(args.output, 'wb') as f:
        f.write(out)
    print('%s: %d KiB' % (args.output, len(out) // 1024))


if __name__ == '__main__':
    main()
