#!/usr/bin/env python3
"""Asset extractor and builder for The Oregon Trail (VT369).

  assets.py extract baserom.nes assets      ROM -> editable files
  assets.py build   assets build/data       editable files -> data for ca65
  assets.py dump    baserom.nes dump        previews: metasprites, animations and
                                            screens put together as in the game

extract/build are exact inverses.  dump is for looking at: nothing reads it back.
"""
import hashlib
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import png                                                      # noqa: E402
from layout import (BG_TILES, FREE_TILES, MAP_NAMES, MAPS, ROM_SHA1, SPR_TILES,  # noqa: E402
                    TEXT, TEXT_BOXES, TEXT_CUT, TEXT_RAW, TEXT_RECORDS)


# ---------------------------------------------------------------- ROM access
class Rom:
    def __init__(self, path):
        with open(path, 'rb') as f:
            d = f.read()
        if hashlib.sha1(d).hexdigest() != ROM_SHA1:
            sys.exit('%s is not the expected ROM (sha1 %s)' % (path, ROM_SHA1))
        self.b = d[16:]

    def w(self, a):
        return self.b[a] | self.b[a + 1] << 8

    @staticmethod
    def fixed(addr):
        """$C000-$FFFF is always banks $3E-$3F."""
        return 0x7C000 + addr - 0xC000

    def screen(self, n):
        s = self.fixed(self.w(self.fixed(0xEB1E) + 2 * n))
        return {'map': self.w(s) - 0x8000 + self.b[s + 8] * 0x2000,
                'tiles': self.w(s + 2) * 0x2000,
                'bgpal': self.palette(self.w(s + 4), 16),
                'sprpal': self.palette(self.w(s + 6), 128)}

    def palette(self, addr, n):
        out = []
        for i in range(n):
            c = self.w(self.fixed(addr) + 2 * i)
            # RGB555, red in the high bits
            out.append(tuple((v << 3 | v >> 2) for v in (c >> 10 & 31, c >> 5 & 31, c & 31)))
        return out


def untile8(d):
    """32 bytes -> 64 pixels"""
    return [p for c in d for p in (c & 15, c >> 4)]


# ---------------------------------------------------------------- extract
def used_len(b, start, end, size):
    while end > start and b[end - size:end] == b'\xff' * size:
        end -= size
    return end


def write_sheet(path, b, start, end, ts, per_row, pal, transparent0):
    """Tile sheet, ts x ts pixels per tile; the image height tells build the size."""
    size = ts * ts // 2
    n = (end - start) // size
    rows = (n + per_row - 1) // per_row
    w, h = per_row * ts, rows * ts
    pix = bytearray(w * h)
    for t in range(rows * per_row):
        d = b[start + t * size:start + (t + 1) * size]
        x0, y0 = t % per_row * ts, t // per_row * ts
        for y in range(ts):
            for x in range(ts // 2):
                c = d[y * ts // 2 + x]
                o = (y0 + y) * w + x0 + 2 * x
                pix[o], pix[o + 1] = c & 15, c >> 4
    png.write_indexed(path, w, h, pix, pal, transparent0)


def read_sheet(path, ts):
    w, h, pix = png.read_indexed(path)
    out = bytearray()
    for ty in range(h // ts):
        for tx in range(w // ts):
            for y in range(ts):
                o = (ty * ts + y) * w + tx * ts
                for x in range(0, ts, 2):
                    if max(pix[o + x], pix[o + x + 1]) > 15:
                        sys.exit('%s: only colours 0-15 may be used' % path)
                    out.append(pix[o + x] | pix[o + x + 1] << 4)
    return out


def map_to_text(d):
    """0x400 bytes -> 30 rows of 10-bit tile numbers (attribute bits = tile bits 8-9)."""
    lines = []
    for y in range(30):
        row = []
        for x in range(32):
            at = d[0x3C0 + (y >> 2) * 8 + (x >> 2)] >> ((y & 2) << 1 | (x & 2)) & 3
            row.append('%03X' % (at << 8 | d[y * 32 + x]))
        lines.append(' '.join(row))
    # The lower half of the last attribute row lies below the screen.
    lines.append('hidden ' + ' '.join('%X' % (v >> 4) for v in d[0x3F8:0x400]))
    return '\n'.join(lines) + '\n'


def text_to_map(path):
    with open(path) as f:
        lines = f.read().split('\n')
    d = bytearray(0x400)
    for y in range(30):
        row = [int(v, 16) for v in lines[y].split()]
        if len(row) != 32:
            sys.exit('%s: row %d needs 32 tiles' % (path, y))
        for x, t in enumerate(row):
            a, s = 0x3C0 + (y >> 2) * 8 + (x >> 2), (y & 2) << 1 | (x & 2)
            d[y * 32 + x] = t & 255
            if y & 1 == 0 and x & 1 == 0:
                d[a] |= (t >> 8 & 3) << s
            elif d[a] >> s & 3 != t >> 8:
                sys.exit('%s: row %d column %d: the four tiles of a 2x2 group must '
                         'come from the same 256-tile page' % (path, y, x))
    for i, v in enumerate(lines[30].split()[1:]):
        d[0x3F8 + i] |= int(v, 16) << 4
    return d


def far(a):
    """ROM offset -> bank and address in the $8000 window"""
    return (a >> 13) << 16 | 0x8000 | a & 0x1FFF


def quote(d):
    return ''.join(chr(c) if 32 <= c < 127 and c != 92 else '\\x%02x' % c for c in d)


def unquote(s):
    return bytes(int(m.group(1), 16) if m.group(1) else ord(m.group(2))
                 for m in re.finditer(r'\\x([0-9a-f]{2})|(.)', s, re.S))


def extract_text(rom, path):
    b, out = rom.b, []
    out.append('# Text.  @name, home address, then what kind it is:')
    out.append('#   x= y= w= h=   a text record: h lines of w characters')
    out.append('#   box w=28 h=   a message in a box (the box size is set in the code)')
    out.append('#   raw           bytes')
    out.append('#   cut=          the last line is this much too short in the original')
    out.append('# Each line between the bars must keep its width.  ~ draws an opening quote.')
    out.append('# A text that outgrows its place is moved by the build; its label follows.')
    out.append('# For new text write "new" in place of the address.')
    for o in sorted(set(TEXT_RECORDS) | set(TEXT_BOXES) | set(TEXT_RAW)):
        out.append('')
        if o in TEXT_RECORDS:
            x, y, w, h = b[o:o + 4]
            cut = TEXT_CUT.get(o, 0)
            out.append('@%s %05X x=%d y=%d w=%d h=%d%s'
                       % (TEXT_RECORDS[o], o, x, y, w, h, ' cut=%d' % cut if cut else ''))
            o += 4
        elif o in TEXT_BOXES:
            name, h = TEXT_BOXES[o]
            w = 28
            out.append('@%s %05X box w=28 h=%d' % (name, o, h))
            cut = 0
        else:
            name, n = TEXT_RAW[o]
            out.append('@%s %05X raw' % (name, o))
            for i in range(o, o + n, 32):
                out.append('|%s|' % quote(b[i:min(i + 32, o + n)]))
            continue
        for r in range(h):
            n = w - (cut if r == h - 1 else 0)
            out.append('|%s|' % quote(b[o + r * w:o + r * w + n]))
    with open(path, 'w') as f:
        f.write('\n'.join(out) + '\n')


def parse_text(path):
    """[(name, home or None, kind, bytes, characters missing at the end)]"""
    out = []
    head = re.compile(r'@(\w+) (new|[0-9A-F]{5}) (?:(raw)|(box) w=(\d+) h=(\d+)|'
                      r'x=(\d+) y=(\d+) w=(\d+) h=(\d+)(?: cut=(\d+))?)$')
    with open(path) as f:
        lines = f.read().split('\n')
    width = want = cut = 0

    def finish(n):
        if out and want and len(out[-1][3]) != want:
            sys.exit('%s:%d: %s should have %d characters, has %d'
                     % (path, n, out[-1][0], want, len(out[-1][3])))
    for n, line in enumerate(lines, 1):
        if line.startswith('@'):
            finish(n - 1)
            m = head.match(line)
            if not m:
                sys.exit('%s:%d: cannot read this heading' % (path, n))
            home = None if m.group(2) == 'new' else int(m.group(2), 16)
            data, width, want, cut, kind = bytearray(), 0, 0, 0, 'raw'
            if m.group(4):
                width, kind = int(m.group(5)), 'box'
                want = width * int(m.group(6))
            elif m.group(7):
                data += bytes(int(v) for v in m.group(7, 8, 9, 10))
                width, kind = data[2], 'record'
                cut = int(m.group(11) or 0)
                want = 4 + data[2] * data[3] - cut
            out.append((m.group(1), home, kind, data, cut))
        elif line.startswith('|'):
            s = unquote(line[1:line.rindex('|')])
            if width and len(s) not in (width, width - cut):
                sys.exit('%s:%d: %d characters, expected %d' % (path, n, len(s), width))
            out[-1][3].extend(s)
    finish(len(lines))
    names = [t[0] for t in out]
    if len(set(names)) != len(names):
        sys.exit('%s: a name is used twice' % path)
    return out


def build_text(path):
    """Place every text; returns the data and {name: offset}.  Texts stay at home
    while they fit, so an unchanged file gives the original ROM."""
    size, bank = TEXT[1] - TEXT[0], 0x2000
    d, used, at = bytearray(b'\xff' * size), bytearray(size), {}
    texts = parse_text(path)

    def place(name, o, data):
        d[o:o + len(data)] = data
        used[o:o + len(data)] = b'\1' * len(data)
        at[name] = TEXT[0] + o
    homes = sorted([t[1] - TEXT[0] for t in texts if t[1] is not None] + [size])
    moving = []
    for name, home, kind, data, cut in texts:
        if home is not None:
            o = home - TEXT[0]
            limit = min(homes[homes.index(o) + 1], (o // bank + 1) * bank)
            if o + len(data) <= limit:
                place(name, o, data)
                continue
        moving.append((name, kind, data + b' ' * cut))
    box = next(at[t[0]] for t in texts if t[2] == 'box' and t[0] in at) - TEXT[0]
    for name, kind, data in sorted(moving, key=lambda t: -len(t[2])):
        banks = [box // bank] if kind == 'box' else range(size // bank)
        for k in banks:
            o = used.find(bytes(len(data)), k * bank, (k + 1) * bank)
            if o >= 0:
                place(name, o, data)
                break
        else:
            sys.exit('%s: no room left for %s' % (path, name))
    return d, at


def extract(rom, out):
    b = rom.b
    for sub in ('tiles', 'sprites', 'maps'):
        os.makedirs(os.path.join(out, sub), exist_ok=True)
    for start, end, name, scr in BG_TILES:
        e = used_len(b, start, end, 32 * 32)
        write_sheet('%s/tiles/%s.png' % (out, name), b, start, e, 8, 32,
                    rom.screen(scr)['bgpal'], False)
    for start, end, name in SPR_TILES:
        e = used_len(b, start, end, 128 * 8)
        pal = rom.screen(SHEET_SCREEN[name])['sprpal']
        write_sheet('%s/sprites/%s.png' % (out, name), b, start, e, 16, 8, pal[:16], True)
    for i, name in enumerate(MAP_NAMES):
        a = MAPS[0] + i * 0x400
        with open('%s/maps/%s.txt' % (out, name), 'w') as f:
            f.write(map_to_text(b[a:a + 0x400]))
    extract_text(rom, out + '/text.txt')
    with open(out + '/.extracted', 'w') as f:
        f.write(ROM_SHA1 + '\n')
    build(out, None, rom)


def build(src, out, check=None):
    """Assemble the data areas (banks $00-$2F and $40-$7F) and their labels."""
    d, labels = bytearray(b'\xff' * 0x100000), []
    free = FREE_TILES[0]

    def put(kind, name, start, end, path, size):
        nonlocal free
        data = read_sheet(path, size)
        if len(data) > 0x8000 and size == 8:
            sys.exit('%s: a map can only show 1024 tiles' % path)
        if len(data) > end - start:                 # outgrown: use the empty banks
            start, free = free, free + (len(data) + 0x1FFF & ~0x1FFF)
            if free > FREE_TILES[1]:
                sys.exit('%s: no room left' % path)
        d[start:start + len(data)] = data
        labels.append(('%s_%s' % (kind, name), '$%02X' % (start >> 13)))
    labels.append('Tile sets: number of the 8 KiB unit')
    for start, end, name, scr in BG_TILES:
        put('Tiles', name, start, end, '%s/tiles/%s.png' % (src, name), 8)
    for start, end, name in SPR_TILES:
        put('Sprites', name, start, end, '%s/sprites/%s.png' % (src, name), 16)
    labels.append('Tile maps and text: bank, address at $8000')
    for i, name in enumerate(MAP_NAMES):
        a = MAPS[0] + i * 0x400
        d[a:a + 0x400] = text_to_map('%s/maps/%s.txt' % (src, name))
        labels.append(('Map_' + name, '$%06X' % far(a)))
    d[TEXT[0]:TEXT[1]], at = build_text(src + '/text.txt')
    labels += [(name, '$%06X' % far(a)) for name, a in at.items()]
    if check:
        for s, e in ((0, 0x60000), (0x80000, 0x100000)):
            bad = [i for i in range(s, e) if d[i] != check.b[i]]
            if bad:
                sys.exit('round trip failed at %05X (%d bytes)' % (bad[0], len(bad)))
        return
    os.makedirs(out, exist_ok=True)
    with open(out + '/assets.inc', 'w') as f:
        f.write('; Made by tools/assets.py from assets/; do not edit.\n')
        for x in labels:
            f.write('\n; %s\n' % x if isinstance(x, str) else '%-40s= %s\n' % x)
    for name, s, e in (('data0.bin', 0, 0x60000), ('data1.bin', 0x80000, 0x100000)):
        with open(os.path.join(out, name), 'wb') as f:
            f.write(d[s:e])


# ---------------------------------------------------------------- dump
# Sprite sets: name, base of the 16x16 tiles, screen whose sprite palette is
# loaded when the set is shown.
SETS = json.loads('''[
    ["cursor", "20000", 0],
    ["digit", "20000", 0],
    ["matt", "20000", 0],
    ["ten", "20000", 0],
    ["wagon", "24000", 15],
    ["scenery", "24000", 15],
    ["river", "2A000", 18],
    ["hunter", "2E000", 23],
    ["animal", "2E000", 23],
    ["map", "34000", 13],
    ["raft", "2A000", 27],
    ["test", "36000", 29],
    ["pointer", "20000", 0],
    ["keyboard", "20000", 0]
]''')
# Animations shown on a different screen from the rest of their set
ANIM_SETS = {(12, 2): ['pointer', '34000', 13]}
SCREENS = '''title top_ten points_people points_items menu matt_store matt_oxen matt_food
matt_clothing matt_ammo matt_parts trade supplies map_left map_right
grassland mountains wagon_party river_crossing tombstone arrival arrival2
hunt_help hunt hunt_result columbia columbia2 raft boot test independence
kansas_river big_blue_river fort_kearney chimney_rock fort_laramie
independence_rock south_pass green_river fort_bridger soda_springs fort_hall
snake_river fort_boise blue_mountains fort_walla_walla the_dalles
store_independence store_fort_kearney store_fort_laramie store_fort_bridger
store_fort_hall store_fort_boise store_fort_walla_walla'''.split()
SHEET_SCREEN = {'common': 0, 'travel': 15, 'river': 18, 'hunt': 23, 'map': 13, 'test': 29}


class Metasprites:
    def __init__(self, rom):
        self.rom = rom

    def ptr(self, a):
        return 0x70000 + (self.rom.w(a) & 0x1FFF)

    def sets(self):
        """[(set, anim, [frame, ...])], frame = list of cells + the attribute word."""
        w, b = self.rom.w, self.rom.b
        starts = [self.ptr(0x70000 + 2 * i) for i in range(14)]
        first_anim = min(self.ptr(a) for a in range(starts[0], 0x700E0, 4))
        anims = []
        for s, a in enumerate(starts):
            end = min([x for x in starts if x > a] + [first_anim])
            anims += [(s, k, self.ptr(p)) for k, p in enumerate(range(a, end, 4))]
        lists = sorted({p for _, _, p in anims})
        first_cell = min(self.ptr(p) for p in lists)
        out = []
        for s, k, p in anims:
            end = min([x for x in lists if x > p] + [first_cell])
            frames = []
            while p < end and w(p):
                c, attr = self.ptr(p), w(p + 2)
                cols, rows = b[c], b[c + 1]
                cells = []
                for i in range(cols * rows):
                    t = w(c + 2 + 2 * i)
                    if t:
                        cells.append({'x': i % cols * 16, 'y': i // cols * 16, 'tile': t})
                frames.append({'addr': c, 'cols': cols, 'rows': rows, 'attr': attr & 255,
                               'palette': (attr & 3) | (attr & 0x20) >> 3, 'cells': cells})
                p += 4
            out.append((s, k, frames))
        return out


def draw_frame(rom, canvas, w, h, ox, oy, frame, base, pal):
    """Draw one metasprite with its hotspot (top left corner) at ox, oy."""
    for c in frame['cells']:
        d = rom.b[base + c['tile'] * 128:base + c['tile'] * 128 + 128]
        for i, v in enumerate(d):
            for k, p in ((0, v & 15), (1, v >> 4)):
                x, y = ox + c['x'] + i % 8 * 2 + k, oy + c['y'] + i // 8
                if p and 0 <= x < w and 0 <= y < h:
                    o = (y * w + x) * 4
                    canvas[o:o + 4] = bytes(pal[frame['palette'] * 16 + p]) + b'\xff'


def draw_map(rom, scr, map_data=None):
    m = map_data or rom.b[scr['map']:scr['map'] + 0x400]
    canvas = bytearray(256 * 240 * 4)
    for cy in range(30):
        for cx in range(32):
            at = m[0x3C0 + (cy >> 2) * 8 + (cx >> 2)] >> ((cy & 2) << 1 | (cx & 2)) & 3
            a = scr['tiles'] + (at << 8 | m[cy * 32 + cx]) * 32
            for i, p in enumerate(untile8(rom.b[a:a + 32])):
                o = ((cy * 8 + i // 8) * 256 + cx * 8 + i % 8) * 4
                canvas[o:o + 4] = bytes(scr['bgpal'][p]) + b'\xff'
    return canvas


def glyphs(rom, addr, count):
    """FontMap: character -> tile number"""
    a = rom.fixed(addr)
    return {rom.w(a + 4 * i): rom.b[rom.fixed(rom.w(a + 4 * i + 2))] for i in range(count)}


def draw_messages(rom, m, group, sub, items):
    """What DrawMessage does: write the characters of a text record into the map."""
    w = rom.w
    t = rom.fixed(w(rom.fixed(0xDF9B) + 2 * group))
    t = rom.fixed(w(t + 2 * sub))
    fonts = glyphs(rom, 0xD014, 80), glyphs(rom, 0xD16C, 79)
    for i in items:
        rec = w(t + 4 * i) - 0x8000 + rom.b[t + 4 * i + 2] * 0x2000
        font = fonts[rom.b[t + 4 * i + 3]]
        x, y, cw, ch = rom.b[rec:rec + 4]
        for k in range(cw * ch):
            o = (y + k // cw) * 32 + x + k % cw
            c = rom.b[rec + 4 + k]
            if o < 0x3C0:
                m[o] = font[32] if c == 0x80 else font.get(c, font[32])


def draw_block(rom, m, a, x, y):
    """What DrawTileBlock does: width, height, tiles."""
    bw, bh = rom.b[a], rom.b[a + 1]
    for k in range(bw * bh):
        m[(y + k // bw) * 32 + x + k % bw] = rom.b[a + 2 + k]


def object_list(rom, a):
    out = []
    for i in range(rom.b[a]):
        s = rom.b[a + 1 + 8 * i:a + 9 + 8 * i]
        x, y = s[4] << 8 | s[5], s[6] << 8 | s[7]
        out.append((s[0], s[1], s[2], x - (x >> 15 << 16), y - (y >> 15 << 16)))
    return out


# Whole scenes as the game puts them together: name, screen, text (msgGroup,
# msgSub, msgItems), object list, sprite base, changes to the objects (index ->
# set, or set and frame; 255 hides it), tile blocks (offset, column, row).
SCENES = json.loads('''[
    ["01_title", 0, [[0, 0, [0, 2, 3, 4]]], "61144", "10", {}, []],
    ["02_top_ten", 1, [[2, 0, [0, 1]]], "6116D", "10", {}, []],
    ["03_points", 2, [[3, 0, [0, 1]]], null, "10", {}, []],
    ["04_continue_game", 0, [[4, 0, [0]]], "61387", "10", {}, []],
    ["05_occupation", 0, [[5, 0, [0]]], "61400", "10", {}, []],
    ["06_name_leader", 17, [[19, 0, [0]]], null, "10", {}, []],
    ["07_name_members", 17, [[19, 0, [0]], [19, 0, [2]]], "6135E", "10", {"0": [0, 0], "1": 255}, [["attr", 0, 64], ["62ECA", 0, 4]]],
    ["08_start_month", 4, [[7, 0, [0]]], "61515", "10", {}, []],
    ["09_matt_hello", 0, [[10, 0, [0, 1, 2]]], "6167E", "10", {}, [["clear", 0, 0]]],
    ["10_matt_store", 5, [[11, 0, [0, 1, 2, 3, 4]]], "616A7", "10", {}, []],
    ["11_matt_oxen", 6, [[11, 1, [0, 1, 2]]], "616D8", "10", {}, []],
    ["12_matt_food", 7, [[11, 2, [0, 1, 2]]], "61709", "10", {}, []],
    ["13_matt_clothing", 8, [[11, 3, [0, 1, 2]]], "61752", "10", {}, []],
    ["14_matt_ammo", 9, [[11, 4, [0, 1, 2]]], "6178B", "10", {}, []],
    ["15_matt_parts", 10, [[11, 5, [0, 1, 2]]], "617C4", "10", {}, []],
    ["16_travel", 15, [], "641DD", "12", {"1": 255, "4": [5, 3]}, [["728DE", 0, 8], ["729E0", 0, 16]]],
    ["17_travel_storm", 15, [], "641DD", "12", {"0": [4, 0], "1": [5, 1], "4": 255}, [["72A22", 0, 8], ["72B24", 0, 16]]],
    ["18_fork", 4, [[23, 2, [0, 1]]], "6E6E0", "10", {}, []],
    ["19_ford", 18, [], "6D698", "15", {"2": [6, 0]}, []],
    ["20_caulk", 18, [], "6D6C9", "15", {"2": [6, 4]}, []],
    ["21_ferry", 18, [], "6D6FA", "15", {"2": [6, 8]}, []],
    ["22_raft", 27, [], "6D758", "15", {}, []],
    ["23_hunt", 23, [], "6A311", "17", {"2": [8, 0], "3": [8, 1], "4": [8, 0], "5": [8, 2], "1": 255}, [["clear", 0, 0], ["6B0E5", 3, 5], ["6B12C", 22, 4], ["6B154", 20, 18], ["6B1BF", 4, 22]]],
    ["24_supplies", 12, [[14, 0, [0]]], null, "10", {}, []],
    ["25_pace", 4, [[15, 0, [0, 1]]], "667AB", "10", {}, []]
]''')


def dump(rom, out):
    for sub in ('metasprites', 'animations', 'screens', 'scenes'):
        os.makedirs(os.path.join(out, sub), exist_ok=True)
    ms, info = Metasprites(rom).sets(), []
    byset = {}
    for s, k, frames in ms:
        name, base, scr = ANIM_SETS.get((s, k), SETS[s])
        base = int(base, 16)
        byset[s, k] = frames
        pal = rom.screen(scr)['sprpal']
        w = max([f['cols'] for f in frames] + [1]) * 16
        h = max([f['rows'] for f in frames] + [1]) * 16
        pics = []
        for i, f in enumerate(frames):
            c = bytearray(w * h * 4)
            draw_frame(rom, c, w, h, 0, 0, f, base, pal)
            pics.append(c)
            fw, fh = f['cols'] * 16, f['rows'] * 16
            crop = b''.join(bytes(c[y * w * 4:y * w * 4 + fw * 4]) for y in range(fh))
            fn = 'metasprites/%02d_%s_anim%02d_frame%02d.png' % (s, name, k, i)
            png.write_rgba('%s/%s' % (out, fn), fw, fh, crop)
            info.append({'file': fn, 'set': s, 'anim': k, 'frame': i, 'rom': '%05X' % f['addr'],
                         'palette': f['palette'], 'attr': '%02X' % f['attr'],
                         'hotspot': [0, 0], 'width': fw, 'height': fh,
                         'tile_base': '%05X' % base, 'oam': f['cells']})
        if len(pics) > 1:
            fn = '%02d_%s_anim%02d' % (s, name, k)
            png.write_apng('%s/animations/%s.png' % (out, fn), w, h, pics, 1, 6)
            sheet = b''.join(bytes(p[y * w * 4:(y + 1) * w * 4]) for y in range(h) for p in pics)
            png.write_rgba('%s/animations/%s_sheet.png' % (out, fn), w * len(pics), h, sheet)
    with open(out + '/metasprites/metasprites.json', 'w') as f:
        json.dump(info, f, indent=1)
    for i in range(54):
        png.write_rgba('%s/screens/%02d_%s.png' % (out, i, SCREENS[i]), 256, 240, draw_map(rom, rom.screen(i)))
    for name, scr, msgs, objs, base, show, blocks in SCENES:
        s = rom.screen(scr)
        m = bytearray(rom.b[s['map']:s['map'] + 0x400])
        for at, bx, by in blocks:
            if at == 'clear':                       # ClearTileMap
                m[:] = bytes(0x400)
            elif at == 'attr':                      # ClearAttrArea
                m[0x3C0 + bx:0x3C0 + by] = bytes(by - bx)
            else:
                draw_block(rom, m, int(at, 16), bx, by)
        for g, sub, items in msgs:
            draw_messages(rom, m, g, sub, items)
        c = draw_map(rom, s, m)
        if objs:
            for n, (st, an, fr, x, y) in reversed(list(enumerate(object_list(rom, int(objs, 16))))):
                v = show.get(str(n), st)
                st, fr = v if isinstance(v, list) else (v, fr)
                if st != 255 and fr < len(byset.get((st, an), [])):
                    draw_frame(rom, c, 256, 240, x, y, byset[st, an][fr], int(base, 16) * 0x2000,
                               s['sprpal'])
        png.write_rgba('%s/scenes/%s.png' % (out, name), 256, 240, c)
    print('%d metasprites, 54 screens, %d scenes -> %s' % (len(info), len(SCENES), out))


def main():
    if len(sys.argv) != 4 or sys.argv[1] not in ('extract', 'build', 'dump'):
        sys.exit(__doc__)
    cmd, src, out = sys.argv[1:]
    if cmd == 'build':
        build(src, out)
    else:
        (extract if cmd == 'extract' else dump)(Rom(src), out)


if __name__ == '__main__':
    main()
