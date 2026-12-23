"""Minimal PNG reader/writer (standard library only)."""
import struct
import zlib


def _chunk(kind, data):
    return (struct.pack('>I', len(data)) + kind + data
            + struct.pack('>I', zlib.crc32(kind + data)))


def _header(w, h, colour):
    return _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, colour, 0, 0, 0))


def _pack(w, h, bpp, pix):
    raw = b''.join(b'\0' + bytes(pix[y * w * bpp:(y + 1) * w * bpp]) for y in range(h))
    return zlib.compress(raw, 9)


SIG = b'\x89PNG\r\n\x1a\n'


def write_indexed(path, w, h, pix, palette, transparent0=False):
    """pix: one byte per pixel, palette: list of (r, g, b)."""
    out = SIG + _header(w, h, 3) + _chunk(b'PLTE', bytes(c for p in palette for c in p))
    if transparent0:
        out += _chunk(b'tRNS', b'\0')
    with open(path, 'wb') as f:
        f.write(out + _chunk(b'IDAT', _pack(w, h, 1, pix)) + _chunk(b'IEND', b''))


def write_rgba(path, w, h, pix):
    with open(path, 'wb') as f:
        f.write(SIG + _header(w, h, 6) + _chunk(b'IDAT', _pack(w, h, 4, pix))
                + _chunk(b'IEND', b''))


def write_apng(path, w, h, frames, delay_num, delay_den):
    """Animated PNG from RGBA frames; every frame replaces the one before."""
    out = SIG + _header(w, h, 6) + _chunk(b'acTL', struct.pack('>II', len(frames), 0))
    seq = 0
    for i, pix in enumerate(frames):
        out += _chunk(b'fcTL', struct.pack('>IIIIIHHBB', seq, w, h, 0, 0,
                                           delay_num, delay_den, 1, 0))
        seq += 1
        data = _pack(w, h, 4, pix)
        if i == 0:
            out += _chunk(b'IDAT', data)
        else:
            out += _chunk(b'fdAT', struct.pack('>I', seq) + data)
            seq += 1
    with open(path, 'wb') as f:
        f.write(out + _chunk(b'IEND', b''))


def read_indexed(path):
    """Return (w, h, pixels) of a palette PNG with 1, 2, 4 or 8 bits per pixel."""
    with open(path, 'rb') as f:
        d = f.read()
    if d[:8] != SIG:
        raise ValueError('%s: not a PNG' % path)
    pos, idat = 8, b''
    while pos < len(d):
        n, kind = struct.unpack('>I4s', d[pos:pos + 8])
        body = d[pos + 8:pos + 8 + n]
        pos += n + 12
        if kind == b'IHDR':
            w, h, depth, colour, _, _, interlace = struct.unpack('>IIBBBBB', body)
            if colour != 3 or interlace:
                raise ValueError('%s: save it as an indexed, non-interlaced PNG' % path)
        elif kind == b'IDAT':
            idat += body
    raw = zlib.decompress(idat)
    stride = (w * depth + 7) // 8
    prev, out = bytearray(stride), bytearray()
    for y in range(h):
        ft = raw[y * (stride + 1)]
        line = bytearray(raw[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
        for i in range(stride):
            a = line[i - 1] if i else 0
            b, c = prev[i], prev[i - 1] if i else 0
            if ft == 1:
                p = a
            elif ft == 2:
                p = b
            elif ft == 3:
                p = (a + b) // 2
            elif ft == 4:
                e = a + b - c
                pa, pb, pc = abs(e - a), abs(e - b), abs(e - c)
                p = a if pa <= pb and pa <= pc else b if pb <= pc else c
            else:
                p = 0
            line[i] = (line[i] + p) & 255
        prev = line
        for x in range(w):
            bit = x * depth
            out.append((line[bit >> 3] >> (8 - depth - (bit & 7))) & ((1 << depth) - 1))
    return w, h, out
