/*
 * The game's 512-byte save chip, kept in the cartridge's SRAM.
 *
 * Two copies take turns, each with a number and a checksum, so there is always a
 * complete one: a console switched off (or a flash cartridge's snapshot taken) in
 * the middle of writing only loses the copy being written.  SRAM has an 8-bit
 * bus, so everything goes through single bytes.
 */
#include "port.h"

/* flash cartridges look for this to find out the kind of save memory */
static const char saveTag[] ALIGN4 __attribute__((used)) = "SRAM_V113";

#define SRAM ((volatile u8 *)0x0E000000)
enum { DATA = 512, HEAD = 12, SLOT0 = 0x400, SLOT1 = 0x800,     /* 0-1FF: first version's save */
       QUIET = 12, CHUNK = 64 };        /* frames without a write before writing; bytes a frame */
static const u8 mark[4] = { 'O', 'T', 'S', '1' };

static u32 number, sum;
static int target = SLOT0, waiting, quiet, at;

static u32 get32(int a) { return SRAM[a] | SRAM[a + 1] << 8 | SRAM[a + 2] << 16 | (u32)SRAM[a + 3] << 24; }
static void put32(int a, u32 v) { for (int i = 0; i < 4; i++) SRAM[a + i] = v >> 8 * i; }
static u32 add(u32 s, u32 byte) { return (s << 5 | s >> 27) + byte; }

static int good(int slot) {
    for (int i = 0; i < 4; i++) if (SRAM[slot + i] != mark[i]) return 0;
    u32 s = get32(slot + 4);
    for (int i = 0; i < DATA; i++) s = add(s, SRAM[slot + HEAD + i]);
    return s == get32(slot + 8);
}

void saveLoad(void) {
    int a = good(SLOT0), b = good(SLOT1), from = 0;
    if (a && b) a = (s32)(get32(SLOT0 + 4) - get32(SLOT1 + 4)) > 0;
    if (a) { from = SLOT0 + HEAD; target = SLOT1; number = get32(SLOT0 + 4); }
    else if (b) { from = SLOT1 + HEAD; target = SLOT0; number = get32(SLOT1 + 4); }
    for (int i = 0; i < DATA; i++) eeprom[i] = SRAM[from + i];
    /* anything else in there: the game checks its own mark and starts afresh */
}

/* once a frame */
void saveTick(void) {
    /* The game clears its "valid" flag, writes everything and sets the flag again.
     * Wait for the end of that, so that no copy holds a half-finished save. */
    if (eepromDirty) { waiting |= eepromDirty & 1; eepromDirty = 0; quiet = 0; at = 0; }
    if (!waiting || ++quiet < QUIET) return;
    if (at == 0) {
        SRAM[target] = 0;               /* not valid until it is complete */
        sum = ++number;
    }
    for (int end = at + CHUNK; at < end; at++) {
        SRAM[target + HEAD + at] = eeprom[at];
        sum = add(sum, eeprom[at]);
    }
    if (at < DATA) return;
    put32(target + 4, number);
    put32(target + 8, sum);
    for (int i = 3; i >= 0; i--) SRAM[target + i] = mark[i];
    target ^= SLOT0 ^ SLOT1;
    waiting = at = 0;
}

void saveFlush(void) {
    do { saveTick(); quiet = QUIET; } while (waiting);
}
