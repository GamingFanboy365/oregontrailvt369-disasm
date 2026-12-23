/*
 * Runs the GBA build in mGBA without a window, driven by a script.
 *
 *   gbarun GAME.gba SCRIPT OUTPREFIX
 *
 * Script lines:  w N [keys]    run N frames with these GBA keys held (hex)
 *                t keys        press for 4 frames, release for 12
 *                s name        save a screenshot
 *                p addr val    write a byte of the game's RAM (hex)
 *                d addr len    print the game's RAM
 *                b N seed      play N frames with random buttons and check that every
 *                              line of every letter is on the screen
 *                u mode sub N  run until the game is in this mode, N frames at most
 * RAM=hex gives the GBA address of the game's RAM, MAP=hex the address of mapBuf
 * and TOP=hex the address of faultOp (see engine.map).
 * DIRTY=1 starts from the mess a flash cartridge's menu can leave.
 * WAV=file records the sound (raw 16-bit mono, 32768 Hz).
 * The save goes to OUTPREFIX.sav.
 * Build: cc -O2 -o gbarun port/test/gbarun.c -lmgba    (Debian/Ubuntu: libmgba-dev)
 */
#include <mgba/core/core.h>
#include <mgba/core/blip_buf.h>
#include <mgba/core/log.h>
#include <mgba-util/vfs.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static struct mCore *core;
static long complaints;

/* mGBA reports what real hardware would not put up with as "game errors" */
static void quiet(struct mLogger *l, int cat, enum mLogLevel level, const char *fmt, va_list args) {
    (void)l;
    if (level != mLOG_GAME_ERROR && level != mLOG_FATAL) return;
    if (complaints++ < 5) { printf("%s: ", mLogCategoryName(cat)); vprintf(fmt, args); puts(""); }
}

/* A flash cartridge's menu can leave anything behind: noise in all memory, and the
 * picture, sound, timers, DMA and interrupts running. */
static void dirtyStart(void) {
    unsigned r = 12345;
#define NOISE (r = r * 1103515245 + 12345, r >> 8)
    for (unsigned a = 0x02000000; a < 0x02040000; a += 4) core->busWrite32(core, a, NOISE);
    for (unsigned a = 0x03000000; a < 0x03007F00; a += 4) core->busWrite32(core, a, NOISE);
    for (unsigned a = 0x06000000; a < 0x06018000; a += 4) core->busWrite32(core, a, NOISE);
    for (unsigned a = 0; a < 0x400; a += 4) {
        core->busWrite32(core, 0x05000000 + a, NOISE); core->busWrite32(core, 0x07000000 + a, NOISE);
    }
    core->busWrite16(core, 0x04000084, 0x80);
    for (unsigned a = 0x04000008; a < 0x04000056; a += 2) if (a != 0x0400004E) core->busWrite16(core, a, NOISE);
    for (unsigned a = 0x04000060; a < 0x04000082; a += 2) core->busWrite16(core, a, NOISE);
    core->busWrite16(core, 0x04000000, 0x7F42);
    core->busWrite16(core, 0x04000004, 0x38);
    core->busWrite32(core, 0x040000B0, 0x02000000); core->busWrite32(core, 0x040000B4, 0x03001000);
    core->busWrite32(core, 0x040000B8, 0xA6000010);             /* every line, into the fast memory */
    core->busWrite32(core, 0x040000BC, 0x02000000); core->busWrite32(core, 0x040000C0, 0x040000A0);
    core->busWrite32(core, 0x040000C4, 0xB6000004);             /* sound samples */
    for (unsigned a = 0x04000100; a < 0x04000110; a += 4) core->busWrite32(core, a, 0x00C0FF00);
    core->busWrite16(core, 0x04000132, 0x43FF);
    core->busWrite16(core, 0x04000204, 0x4317);
    core->busWrite16(core, 0x04000200, 0x3FFF);
    core->busWrite16(core, 0x04000208, 1);
}

static unsigned long font[160];

static FILE *wav;

static void frameDone(void) {
    short s[4096];
    int n = blip_read_samples(core->getAudioChannel(core, 0), s, 4096, 0);
    if (wav) fwrite(s, 2, n, wav);
    blip_read_samples(core->getAudioChannel(core, 1), s, 4096, 0);
}

/* the shape of an 8x8 tile, whatever its colours */
static unsigned long shape(unsigned addr) {
    unsigned long m = 0; int back = core->busRead8(core, addr + 31) >> 4;
    for (int i = 0; i < 64; i++) { int p = core->busRead8(core, addr + i / 2); if ((i & 1 ? p >> 4 : p & 15) != back) m |= 1ul << i; }
    return m;
}

/* follows the video registers line by line, like the GBA itself */
static int checkText(const unsigned *offsets, unsigned map) {
    char shown[256] = { 0 };
    int bad = 0;
    for (int i = 0; i < 160; i++) shown[(offsets[i] + i) & 255] = 1;
    if (!font[2]) for (int t = 2; t <= 158; t++) font[t] = shape(0x08020000 + t * 32);
    for (int row = 0; row < 30; row++) {
        unsigned long ink = 0; int n = 0;
        for (int x = 1; x < 31; x++) {
            unsigned t = core->busRead16(core, map + (row * 32 + x) * 2) & 0x3FF;
            unsigned long m = shape(0x06000000 + t * 32);
            if (__builtin_popcountl(m) < 7) continue;
            for (int g = 2; g <= 158; g++) if (font[g] == m) { ink |= m; n++; break; }
        }
        if (n < 3) continue;
        for (int l = 0; l < 8; l++) if ((ink >> l * 8 & 255) && !shown[row * 8 + l]) bad++;
    }
    return bad;
}

int main(int argc, char **argv) {
    if (argc < 4) return 2;
    static struct mLogger logger = { .log = quiet };
    mLogSetDefaultLogger(&logger);
    unsigned base = strtoul(getenv("RAM") ? getenv("RAM") : "0", 0, 16), w, h, last = ~0u;
    core = mCoreFind(argv[1]);
    if (!core) return 1;
    core->init(core); mCoreInitConfig(core, NULL);
    core->desiredVideoDimensions(core, &w, &h);
    color_t *buf = malloc(w * h * sizeof *buf);
    core->setVideoBuffer(core, buf, w);
    core->loadROM(core, VFileOpen(argv[1], O_RDONLY));
    char path[600], line[200], name[100];
    snprintf(path, sizeof path, "%s.sav", argv[3]);
    core->loadSave(core, VFileOpen(path, O_RDWR | O_CREAT));
    core->reset(core);
    if (getenv("DIRTY")) dirtyStart();
    for (unsigned a = 0x03007500; a < 0x03007E80; a += 4) core->busWrite32(core, a, 0x57ACC57A);
    core->setAudioBufferSize(core, 2048);
    for (int i = 0; i < 2; i++) blip_set_rates(core->getAudioChannel(core, i), core->frequency(core), 32768);
    if (getenv("WAV")) wav = fopen(getenv("WAV"), "wb");
    FILE *in = fopen(argv[2], "r");
    long frame = 0;
    while (in && fgets(line, sizeof line, in)) {
        unsigned a = 0, b = 0, k = 0; int n = 0, um = -1, us = -1, tap = line[0] == 't';
        switch (line[0]) {
        case 's':
            sscanf(line + 1, "%99s", name); snprintf(path, sizeof path, "%s_%s.ppm", argv[3], name);
            FILE *o = fopen(path, "wb"); fprintf(o, "P6 %u %u 255\n", w, h);
            for (unsigned i = 0; i < w * h; i++) { unsigned c = buf[i]; fputc(c, o); fputc(c >> 8, o); fputc(c >> 16, o); }
            fclose(o); continue;
        case 'p': sscanf(line + 1, "%x %x", &a, &b); core->busWrite8(core, base + a, b); continue;
        case 'd': sscanf(line + 1, "%x %x", &a, &b); printf("%04X:", a);
            for (unsigned i = 0; i < b; i++) printf(" %02X", core->busRead8(core, base + a + i));
            puts(""); continue;
        case 'b': {
            unsigned seed = 1, map = strtoul(getenv("MAP"), 0, 16), fault = strtoul(getenv("TOP"), 0, 16), offs = strtoul(getenv("OFFS"), 0, 16), key = 0;
            long checks = 0, bad = 0; int shot = 0;
            static const unsigned keys[] = { 1, 1, 1, 1, 8, 0x80, 0x80, 0x80, 0x40, 0x10, 0x20, 0x100, 0x200, 4, 2 };
            sscanf(line + 1, "%d %u", &n, &seed);
            while (n-- > 0) {
                seed = seed * 1103515245 + 12345;
                int hunt = core->busRead8(core, base + 0x4F) == 4;
                if (n % 40 == 39 || (hunt && n % 10 == 9)) key = keys[(seed >> 16) % (hunt ? 12 : 15)];
                core->setKeys(core, n % 40 >= 34 || hunt ? key : 0);
                core->runFrame(core); frameDone(); frame++;
                if (core->busRead8(core, fault)) { printf("FAULT frame %ld op %02X\n", frame, core->busRead8(core, fault)); break; }
                if (n % 40 == 2 && core->busRead16(core, 0x04000000) & 0x100 && !core->busRead8(core, base + 0x4C)) {
                    unsigned o[160], page = core->busRead8(core, offs), at = strtoul(getenv("OFFB"), 0, 16);
                    for (int i = 0; i < 160; i++) o[i] = core->busRead16(core, at + page * 322 + i * 2);
                    int b2 = checkText(o, map); checks++;
                    if (b2) {
                        unsigned m = core->busRead8(core, base + 0x4F), s2 = core->busRead8(core, base + 0x50);
                        bad++; printf("cut %d lines: mode %u/%u screen %u shot %d\n", b2, m, s2, core->busRead8(core, base + 0x4D), shot);
                        if (shot < 12) { snprintf(path, sizeof path, "%s_cut%02d.ppm", argv[3], shot++); FILE *o2 = fopen(path, "wb"); fprintf(o2, "P6 %u %u 255\n", w, h);
                            for (unsigned i = 0; i < w * h; i++) { unsigned c = buf[i]; fputc(c, o2); fputc(c >> 8, o2); fputc(c >> 16, o2); } fclose(o2); }
                    }
                }
            }
            printf("random play: %ld screens checked, %ld with cut text\n", checks, bad);
            continue; }
        case 'w': sscanf(line + 1, "%d %x", &n, &k); break;
        case 't': sscanf(line + 1, "%x", &k); n = 16; break;
        case 'u': sscanf(line + 1, "%d %d %d", &um, &us, &n); break;
        default: continue;
        }
        while (n-- > 0) {
            core->setKeys(core, tap && n < 12 ? 0 : k);
            core->runFrame(core); frameDone(); frame++;
            unsigned m = core->busRead8(core, base + 0x4F) << 8 | core->busRead8(core, base + 0x50);
            if (m != last) { printf("f%ld mode %u/%u\n", frame, m >> 8, m & 255); last = m; }
            if (um >= 0 && m == (unsigned)(um << 8 | us)) break;
        }
    }
    unsigned low = 0x03007500;
    while (low < 0x03007E80 && core->busRead32(core, low) == 0x57ACC57A) low += 4;
    printf("stack: %u bytes used, %u free; %ld complaints\n", 0x03007F00 - low, low - 0x03007500, complaints);
    core->deinit(core);
    return 0;
}
