/*
 * Oregon Trail (VT369) on the Game Boy Advance: picture, buttons, save.
 *
 * The game draws a 256x240 screen.  It is not scaled down.  Each GBA line shows
 * one line of the original, picked by a table for each screen (port/layout.txt),
 * so text keeps all its pixels and only gaps and artwork lose lines.
 */
#include "port.h"

static u16 mapBuf[0x800] EWRAM ALIGN4;      /* two 32x32 maps side by side */
static u16 objBuf[128 * 4] EWRAM ALIGN4;
static u16 bgOffset[2][161] EWRAM ALIGN4;
static u8 firstLine[257];                   /* first GBA line at or below an original line */
static const struct Layout *layout;
static u8 page, offsetsReady, mapReady;
static u32 tileBase = ~0u, spriteBase = ~0u;

/* sprites live in 256 slots of OBJ memory, filled as they are needed */
static u16 slotTile[256];
static u8 slotAge[256], loadSlot[128];
static u8 tileSlot[2048] EWRAM;
static int loads;

static const u16 *lineOffsets;              /* 0: picture is off */

/* one new vertical offset after each line, started again for every picture */
ARMCODE static void startOffsets(void) {
    REG(0xBA) = 0;
    if (!lineOffsets) return;
    REG(0x12) = lineOffsets[0];
    REG32(0xB0) = (u32)(lineOffsets + 1); REG32(0xB4) = 0x04000012;
    REG32(0xB8) = 0xA2400001;
}

/* the BIOS calls this in ARM state; only the vertical blank is ever enabled */
IWRAM ARMCODE void irq(void) {
    REG(0x202) = 1;
    startOffsets();
    vblankFlag = 1;
    statusVblank = 0x80;
    *(volatile u16 *)0x03007FF8 |= 1;
}

static void waitVblank(void) {
    register u32 r0 asm("r0") = 1, r1 asm("r1") = 1;
    asm volatile("swi 0x04" : "+r"(r0), "+r"(r1) :: "r2", "r3", "memory");
}

static void copy32(volatile void *to, const void *from, u32 words) {
    REG32(0xD4) = (u32)from; REG32(0xD8) = (u32)to;
    REG32(0xDC) = words | 0x84000000;
}

static void fill32(volatile void *to, const u32 *value, u32 words) {
    REG32(0xD4) = (u32)value; REG32(0xD8) = (u32)to;
    REG32(0xDC) = words | 0x85000000;
}

/* --- layout ------------------------------------------------------------- */

static int panY;

static int rowHasText(int row) {
    int n = 0;
    for (int x = 0; x < 32; x++) {
        int t = mapBuf[row * 32 + x] & 0x3FF;
        if (t >= 2 && t <= 158 && t != 98) n++;     /* the font's tiles */
    }
    return n >= 3;
}

static int fits(const struct Layout *l, u32 m, u32 s, u32 n) {
    return (l->mode == 255 || l->mode == m) && (l->submode == 255 || l->submode == s)
        && (l->screen == 255 || l->screen == n) && (l->box == 255 || rowHasText(l->box));
}

static void useLayout(void) {
    u16 *o = bgOffset[page ^ 1];
    int g = 0;
    for (int i = 0; i < 160; i++) o[i] = layout->line[i] + panY - i;
    o[160] = o[0];
    for (int y = 0; y <= 256; y++) {
        while (g < 160 && layout->line[g] + panY < y) g++;
        firstLine[y] = g;
    }
    offsetsReady = 1;
}

static void pickLayout(int newMap) {
    static u32 last;
    static int stable, sameScreen;
    u32 m = ram[config->aMode], s = ram[config->aSubmode], n = ram[config->aScreen];
    const struct Layout *l = config->layout, *end = l + config->layouts - 1;

    /* The numbers change before the picture does, so wait until the game switches
     * it off.  With the same screen number, new text is enough. */
    u32 now = m << 16 | s << 8 | n;
    if (now != last) { sameScreen = !((now ^ last) & 255); last = now; stable = 0; }
    if (sameScreen && newMap) stable = 100;
    if (layout && !pictureOff && ++stable < 100) return;
    pictureOff = 0;

    while (l < end && !fits(l, m, s, n)) l++;
    if (l == layout) {
        int y = panY;
        if (!l->pan || !(reg20[1] & 0x18)) return;
        if (!(REG(0x130) & 0x40) && y > 0) y -= 2;
        if (!(REG(0x130) & 0x80) && y < 80) y += 2;
        if (y == panY) return;
        panY = y;
    } else {
        layout = l;
        panY = 0;
    }
    useLayout();
}

/* --- picture ------------------------------------------------------------ */

IWRAM ARMCODE static void buildMap(void) {
    for (int t = 0; t < 2; t++) {
        const u8 *table = vram + (reg41[6] & 1 ? 0 : t * 0x400), *n = table;
        u16 *o = mapBuf + t * 0x400;
        for (int y = 0; y < 30; y++) {
            const u8 *at = table + 0x3C0 + (y >> 2) * 8;
            int up = (y & 2) << 1;
            for (int x = 0; x < 32; x += 4) {
                u32 a = *at++ >> up;
                *o++ = *n++ | (a & 3) << 8; *o++ = *n++ | (a & 3) << 8;
                *o++ = *n++ | (a & 12) << 6; *o++ = *n++ | (a & 12) << 6;
            }
        }
    }
}

IWRAM ARMCODE static void buildSprites(void) {
    u16 *o = objBuf;
    int left = layout->left;
    loads = 0;
    for (int i = 0; i < 256; i++) if (slotAge[i] < 255) slotAge[i]++;
    int next = 0;
    for (int i = 0; i < 128; i++, o += 4) {
        const u8 *s = oam + i * 4;
        int at = s[2], y = s[0] - ((at & 0x80) << 1), x = s[3] - ((at & 0x40) << 2) - left;
        o[0] = 0x200;
        if (y >= 240 || y <= -16 || x >= 240 || x <= -16) continue;
        int top = firstLine[y < 0 ? 0 : y], rows = firstLine[y + 16 > 240 ? 240 : y + 16] - top;
        if (y < 0) { top = y + firstLine[0]; rows = 16; }
        if (rows <= 0) continue;
        int tile = s[1] | (at & 0x1C) << 6, slot = tileSlot[tile];
        if (slotTile[slot] != tile) {
            while (slotAge[next] < 3) if (++next == 256) goto done;
            slot = next++;
            slotTile[slot] = tile; tileSlot[tile] = slot;
            loadSlot[loads++] = slot;
        }
        slotAge[slot] = 0;
        if (rows < 16) {                /* shrunk by as much as the lines behind it */
            o[0] = ((top - 8 + (rows >> 1)) & 255) | 0x100;
            o[1] = (x & 511) | 0x4000 | rows << 9;
        } else {
            o[0] = top & 255;
            o[1] = (x & 511) | 0x4000;
        }
        o[2] = slot << 2 | ((at & 3) | (at & 0x20) >> 3) << 12;
    }
done:
    for (int i = 1; i < 16; i++) {      /* shrink table: one entry for each height */
        objBuf[i * 16 + 3] = 256; objBuf[i * 16 + 7] = 0;
        objBuf[i * 16 + 11] = 0; objBuf[i * 16 + 15] = (4096 + i / 2) / i;
    }
}

/* 16x16 pixels stored line by line -> four 8x8 tiles */
IWRAM ARMCODE static void loadSprites(void) {
    for (int i = 0; i < loads; i++) {
        int slot = loadSlot[i];
        const u32 *s = (const u32 *)(romImage + ((spriteBase + slotTile[slot] * 128) & 0xFFFFF));
        volatile u32 *d = (volatile u32 *)(0x06010000 + slot * 128);
        for (int y = 0; y < 16; y++) {
            volatile u32 *r = d + (y & 7) + (y & 8 ? 16 : 0);
            r[0] = *s++; r[8] = *s++;
        }
    }
    loads = 0;
}

static u32 color(const u8 *p) {
    u32 c = p[0] | p[1] << 8;
    return (c >> 10 & 31) | (c & 0x3E0) | (c & 31) << 10;
}

/* prepare the next picture while the current one is on screen */
static void prepare(void) {
    int newMap = mapDirty;
    if (newMap) { mapDirty = 0; buildMap(); mapReady = 1; }
    pickLayout(newMap);
    u32 sb = (reg20[0x22] | reg20[0x23] << 8) * 0x2000;
    if (sb != spriteBase) {
        spriteBase = sb;
        for (int i = 0; i < 256; i++) { slotTile[i] = 0xFFFF; slotAge[i] = 255; }
    }
    buildSprites();
}

/* hand it to the video chip, during vertical blank */
static void show(void) {
    u32 on = reg20[1], tb = (reg20[0x20] | reg20[0x21] << 8) * 0x2000 & 0xFFFFF;
    u32 mode = 0x1040 | (on & 8 ? 0x100 : 0);
    if (!(on & 16)) mode &= ~0x1000;
    if (tb != tileBase) {
        REG(0) = 0;                 /* 32 KiB takes longer than the blank */
        tileBase = tb;
        copy32((void *)0x06000000, romImage + tb, 0x2000);
        mode = 0;                   /* so leave this frame dark */
    }
    if (offsetsReady) { offsetsReady = 0; page ^= 1; }
    lineOffsets = mode ? bgOffset[page] : 0;
    startOffsets();
    REG(0x10) = ram[0x0C] + (ram[0x0D] & 1) * 256 + layout->left;
    copy32((void *)0x07000000, objBuf, 256);
    if (mapReady) { mapReady = 0; copy32((void *)0x0600E000, mapBuf, 0x400); }
    if (palDirty) {
        palDirty = 0;
        volatile u16 *p = (volatile u16 *)0x05000000;
        for (int i = 0; i < 16; i++) p[i] = color(pal + i * 2);
        for (int i = 0; i < 128; i++) p[256 + i] = color(pal + 0x200 + i * 2);
    }
    loadSprites();
    REG(0) = mode;
}

/* --- buttons ------------------------------------------------------------ */

enum { KEY_RIGHT = 1, KEY_LEFT = 2, KEY_DOWN = 4, KEY_UP = 8, KEY_ENTER = 16, KEY_WAGON = 32, KEY_N = 64, KEY_Y = 128 };
/* the four diagonal buttons, as cpu.c reports them */
enum { DIAG_UP_LEFT = 1, DIAG_UP_RIGHT = 2, DIAG_DOWN_LEFT = 16, DIAG_DOWN_RIGHT = 32 };
enum { SCREEN_HUNT = 23, SCREEN_RAFT = 27 };

/* is "<Y/N>" on the screen? */
static int asksYesNo(void) {
    for (int i = 0; i < 960 - 3; i++) {
        int k = 0;
        while (k < 3 && (mapBuf[i + k] & 0x3FF) == config->yesNo[k]) k++;
        if (k == 3) return 1;
    }
    return 0;
}

/* Everywhere but in the hunt and on the raft the game wants exactly one button
 * at a time, so the newest one wins. */
static void readButtons(void) {
    static u32 old, held;
    u32 k = ~REG(0x130) & 0x3FF, hit = k & ~old, screen = ram[config->aScreen];
    joyDiagonal = 0;
    if (screen == SCREEN_HUNT) {
        /* walk in eight directions and shoot at the same time */
        u32 left = k & 0x20, right = k & 0x10, up = k & 0x40, down = k & 0x80;
        joyState = (k & 0x009 ? KEY_ENTER : 0) | (k & 0x006 ? KEY_WAGON : 0);
        if (up && left) joyDiagonal = DIAG_UP_LEFT;
        else if (up && right) joyDiagonal = DIAG_UP_RIGHT;
        else if (down && left) joyDiagonal = DIAG_DOWN_LEFT;
        else if (down && right) joyDiagonal = DIAG_DOWN_RIGHT;
        else joyState |= up ? KEY_UP : down ? KEY_DOWN : left ? KEY_LEFT : right ? KEY_RIGHT : 0;
        old = k; held = 0;
        return;
    }
    if (screen == SCREEN_RAFT && k & 0x30) {
        /* steer for as long as Left or Right is down, whatever else is */
        joyState = k & 0x20 ? KEY_LEFT : KEY_RIGHT;
        old &= k; held = k & 0x30;
        return;
    }
    old = k;
    if (hit) {
        held = hit & -hit;
        int ask = hit & 3 ? asksYesNo() : 0;
        switch (held) {
        case 0x001: joyState = ask ? KEY_Y : KEY_ENTER; break;      /* A */
        case 0x002: joyState = ask ? KEY_N : KEY_WAGON; break;      /* B */
        case 0x004: joyState = KEY_WAGON; break;                    /* Select */
        case 0x008: joyState = KEY_ENTER; break;                    /* Start */
        case 0x010: joyState = KEY_RIGHT; break;
        case 0x020: joyState = KEY_LEFT; break;
        case 0x040: joyState = KEY_UP; break;
        case 0x080: joyState = KEY_DOWN; break;
        case 0x100: joyState = KEY_Y; break;                        /* R */
        case 0x200: joyState = KEY_N; break;                        /* L */
        }
        if (k == 0x240) joyState = KEY_Y | KEY_UP;                  /* L + Up: factory test at power-on */
    } else if (!(k & held)) {
        joyState = held = 0;
    }
}

/* ------------------------------------------------------------------------ */

volatile u32 faultPc, faultOp;

void cpuFault(u32 pc, u32 op) {         /* never happens; shows as a red screen */
    faultPc = pc; faultOp = op;
    REG(0) = 0; *(volatile u16 *)0x05000000 = 31;
    for (;;) waitVblank();
}

u32 lateFrames;         /* frames in which the game did not finish its work */

static void powerOn(void) {
    for (int i = 0; i < 0x2000; i++) ram[i] = 0;
    ram[0x1F0] = 0x07; ram[0x1F1] = 0xFB; ram[0x1F6] = 0x07; ram[0x1F7] = 0xFB;
    cpuReset();
}

/* Whatever a flash cartridge's menu left in the video and sound chips goes; crt0.s
 * has already stopped the rest and blanked the picture. */
static void hardwareReset(void) {
    static const u32 zero = 0;
    for (int r = 0x08; r < 0x56; r += 2) if (r != 0x4E) REG(r) = 0;     /* backgrounds, windows, mosaic, blending */
    REG(0x84) = 0;                                      /* resets the four tone channels */
    REG(0x82) = 0x8800; REG(0x82) = 0;                  /* empties both sample queues */
    REG(0x88) = 0x200;
    fill32((void *)0x05000000, &zero, 0x100);
    fill32((void *)0x06000000, &zero, 0x6000);
    for (int i = 0; i < 128; i++) ((volatile u32 *)0x07000000)[i * 2] = 0x200;     /* sprites off */
}

int main(void) {
    cartTiming();
    hardwareReset();
    REG(0x08) = 0x5C00;                 /* BG0: 64x32 map at 0600E000, 16 colours */
    REG(0x04) = 8; REG(0x200) = 1; REG(0x208) = 1;      /* vertical blank interrupt */
    saveLoad();
    soundInit();
    int behind = 0;
    powerOn();
    pickLayout(0);
    for (;;) {
        if (!behind) {
            waitVblank();
            show();
        }
        vblankFlag = 0;
        soundTick();
        readButtons();
        ram[config->aIdleFrames] = 16; ram[config->aIdleBlocks] = 14;   /* no automatic power-off */
        cpuNmi();
        cpuRun(29780);
        /* Still busy at the next blank?  Then carry on at once, without a new
         * picture, but not for more than three frames in a row. */
        behind = vblankFlag && behind < 3 ? behind + 1 : 0;
        lateFrames += vblankFlag;
        saveTick();
        if (soundPending) {
            soundPending = 0;
            if (soundCommand == 0x80) {         /* "switch me off": wait for a button */
                soundPlay(0);
                saveFlush();
                waitVblank();
                lineOffsets = 0; startOffsets();
                REG(0) = 0; *(volatile u16 *)0x05000000 = 0;
                while (~REG(0x130) & 0x3FF) waitVblank();
                while (!(~REG(0x130) & 0x3FF)) waitVblank();
                palDirty = mapDirty = 1; tileBase = ~0u;
                powerOn();
                behind = 0;
                continue;
            }
            soundPlay(soundCommand);
        }
        if (!behind) prepare();
    }
}
