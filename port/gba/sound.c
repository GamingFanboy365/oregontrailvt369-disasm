/*
 * Simple stand-ins for the sounds.
 *
 * The console makes its sounds in a separate chip whose contents are not in the
 * game ROM (docs/sound.md).  These effects are new and only follow the commands.
 * The landmark tunes come from port/tunes.txt, on a channel of their own.
 */
#include "port.h"

static u8 loop, tick;
static const u16 *tune, *note;      /* pairs: tone (0 = rest), frames (0 = end) */
static u8 repeat;
static u32 left;

void soundInit(void) {
    REG(0x84) = 0x80; REG(0x80) = 0xFF55; REG(0x82) = 2;
}

static void tone(u32 envelope, u32 freq, u32 sweep) {
    REG(0x60) = sweep; REG(0x62) = envelope; REG(0x64) = 0x8000 | freq;
}
static void noise(u32 envelope, u32 shape) { REG(0x78) = envelope; REG(0x7C) = 0x8000 | shape; }

static void tuneStop(void) {
    if (tune) { tune = 0; REG(0x68) = 0; REG(0x6C) = 0x8000; }
}

static void tuneTick(void) {
    if (!tune || --left) return;
    if (!note[1]) {
        if (!repeat) { tuneStop(); return; }
        note = tune;
    }
    REG(0x68) = note[0] ? 0xA780 : 0;           /* each note is struck and fades */
    REG(0x6C) = 0x8000 | note[0];
    left = note[1];
    note += 2;
}

void soundPlay(u32 c) {
    u32 n = c & 0x1F;
    if (n == 0x0A) { tone(0x5180, 1750, 0); return; }       /* cursor: whatever plays goes on */
    loop = 0;
    tuneStop();
    if (n >= 1 && n <= 9) {
        if (config->tune[n]) { tune = note = (const u16 *)config + config->tune[n] * 2; repeat = c >> 5 & 1; left = 1; }
        return;
    }
    if (c == 0) { REG(0x62) = 0; REG(0x78) = 0; REG(0x64) = 0x8000; REG(0x7C) = 0x8000; return; }
    switch (n) {
    case 0x0B: tone(0x7280, 1797, 0x24); break;             /* choice made */
    case 0x0C: noise(0xF200, 0x43); break;                  /* rifle */
    case 0x0F: noise(0xC300, 0x64); break;                  /* broken part */
    case 0x12: noise(0xD500, 0x55); break;                  /* river accident */
    case 0x14: noise(0xF700, 0x77); break;                  /* thunder */
    case 0x0D: case 0x11: case 0x13: loop = n; tick = 0; break;
    }
}

void soundTick(void) {
    tuneTick();
    if (!loop) return;
    if (loop == 0x0D) { if (tick % 24 == 0) noise(0x3100, 0x60); }           /* wagon */
    else if (loop == 0x11) { if (tick % 32 == 0) noise(tick & 32 ? 0x3700 : 0x0B00, 0x52); }   /* river */
    else if (tick == 0) noise(0x2000, 0x31);                                 /* rain */
    if (++tick == 192) tick = loop == 0x13 ? 1 : 0;
}
