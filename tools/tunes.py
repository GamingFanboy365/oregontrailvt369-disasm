#!/usr/bin/env python3
"""Reads port/tunes.txt (ABC notation) for the GBA version.

    python3 tools/tunes.py out/      writes each tune as a WAV file to listen to
"""
import os
import re
import struct
import sys
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
PATH = os.path.join(HERE, '..', 'port', 'tunes.txt')
FPS = 16777216 / 280896.0
STEPS = {'C': 0, 'D': 2, 'E': 4, 'F': 5, 'G': 7, 'A': 9, 'B': 11}
SHARPS = {'C': 0, 'G': 1, 'D': 2, 'A': 3, 'E': 4, 'B': 5, 'F#': 6, 'F': -1, 'Bb': -2, 'Eb': -3, 'Ab': -4, 'Db': -5}
TOKEN = re.compile(r"(?P<note>(?P<acc>\^|_|=)?(?P<name>[A-Ga-gz])(?P<oct>[,']*)(?P<num>\d*)(?P<div>/*\d*)(?P<tie>-)?)"
                   r"|(?P<broken>[<>])|(?P<bar>[|\]:]+)|(?P<space>\s+)")


def key_signature(text):
    m = re.match(r'([A-G][b#]?)\s*(m|min|maj|major|minor)?\b', text)
    if not m:
        raise ValueError('cannot read K:%s' % text)
    n = SHARPS[m.group(1)] - (3 if m.group(2) in ('m', 'min', 'minor') else 0)
    if n >= 0:
        return {c: 1 for c in 'FCGDAEB'[:n]}
    return {c: -1 for c in 'BEADGCF'[:-n]}


def read_tunes(path=PATH):
    """-> {number: (title, [(MIDI note or None, whole-note length)], whole notes a minute)}"""
    tunes = {}
    number = title = None
    with open(path, encoding='utf-8') as f:
        lines = f.read().split('\n')
    for at, line in enumerate(lines, 1):
        line = line.split('%')[0].strip()
        if not line:
            continue
        try:
            m = re.match(r'([A-Z]):\s*(.*)', line)
            if m:
                k, v = m.groups()
                if k == 'X':
                    number, unit, speed, key, up = int(v), Fraction(1, 8), Fraction(30), {}, 0
                    if not 1 <= number <= 9 or number in tunes:
                        raise ValueError('X: must be 1 to 9, each once')
                    notes, tie, broken = [], False, None
                    tunes[number] = [title, notes, speed]
                elif k == 'T':
                    tunes[number][0] = v
                elif k == 'L':
                    unit = Fraction(v)
                elif k == 'Q':
                    a, b = v.split('=')
                    tunes[number][2] = Fraction(a) * int(b)
                elif k == 'K':
                    key = key_signature(v)
                    o = re.search(r'octave=(-?\d)', v)
                    up = int(o.group(1)) if o else 0
                    local = {}
                continue
            pos = 0
            while pos < len(line):
                m = TOKEN.match(line, pos)
                if not m:
                    raise ValueError('cannot read "%s"' % line[pos:pos + 8])
                pos = m.end()
                if m.group('bar'):
                    local = {}
                elif m.group('broken'):
                    broken = m.group('broken')
                    long, short = Fraction(3, 2), Fraction(1, 2)
                    notes[-1][1] *= long if broken == '>' else short
                elif m.group('note'):
                    n = Fraction(int(m.group('num') or 1))
                    d = m.group('div')
                    if d:
                        digits = d.lstrip('/')
                        n /= int(digits) if digits else 2 ** len(d)
                    n *= unit
                    if broken:
                        n *= Fraction(1, 2) if broken == '>' else Fraction(3, 2)
                        broken = None
                    c = m.group('name')
                    if c == 'z':
                        notes.append([None, n])
                        tie = False
                        continue
                    big, octv = c.upper(), m.group('oct')
                    place = (big, c.islower(), octv)
                    if m.group('acc'):
                        local[place] = {'^': 1, '_': -1, '=': 0}[m.group('acc')]
                    note = (60 + STEPS[big] + 12 * (c.islower() + octv.count("'") - octv.count(',') + up)
                            + local.get(place, key.get(big, 0)))
                    if tie and notes[-1][0] == note:
                        notes[-1][1] += n
                    else:
                        notes.append([note, n])
                    tie = bool(m.group('tie'))
        except (ValueError, KeyError, TypeError, IndexError, NameError) as e:
            sys.exit('%s:%d: %s' % (path, at, e))
    return tunes


def frames(tune):
    """[(MIDI note or None, frames)], rounded so that errors do not add up"""
    _, notes, speed = tune
    out, t, last = [], Fraction(0), 0
    for note, n in notes:
        t += n
        now = int(round(float(t / speed) * 60 * FPS))
        out.append((note, max(1, now - last)))
        last = now
    return out


def frequency(note):
    return 440.0 * 2 ** ((note - 69) / 12.0)


def pack(tune):
    """For the engine: 16-bit tone register (0 = rest) and frames; 0 frames ends it"""
    out = b''
    for note, n in frames(tune):
        reg = 0 if note is None else 2048 - int(round(131072 / frequency(note)))
        if not 0 <= reg < 2048:
            sys.exit('%s: note too low for the GBA' % tune[0])
        out += struct.pack('<HH', reg, n)
    return out + b'\0\0\0\0'


def main():
    import wave
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    if not os.path.isdir(sys.argv[1]):
        os.makedirs(sys.argv[1])
    for number, tune in sorted(read_tunes().items()):
        data, phase = [], 0.0
        for note, n in frames(tune):
            count = int(n / FPS * 32768)
            for i in range(count):
                level = max(0, 10 - int(i / 32768.0 * 64 / 7)) if note else 0
                phase += frequency(note) / 32768 if note else 0
                data.append((level if phase % 1 < .5 else -level) * 800)
        name = re.sub(r'[^A-Za-z]+', '_', tune[0].split(' (')[0]).strip('_')
        path = os.path.join(sys.argv[1], '%d_%s.wav' % (number, name))
        w = wave.open(path, 'wb')
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(32768)
        w.writeframes(struct.pack('<%dh' % len(data), *data))
        w.close()
        print('%s: %d notes, %d seconds' % (path, len(tune[1]), len(data) // 32768))


if __name__ == '__main__':
    main()
