/*
 * The console's CPU and devices.
 *
 * The game program runs from your own ROM, one 6502 instruction at a time.
 * Everything here lives in the GBA's fast memory (see gba.ld).
 */
#include "port.h"

u8 ram[0x2000] ALIGN4;
u8 vram[0x1000] ALIGN4;         /* tile maps: 4 x 1 KiB */
u8 pal[0x400] EWRAM ALIGN4;     /* 512 colours, red in the high bits */
u8 oam[0x200] EWRAM ALIGN4;
u8 reg20[256] EWRAM, reg41[256] EWRAM;
u8 eeprom[512] EWRAM;
u8 joyState, joyDiagonal;
u8 mapDirty, palDirty, oamDirty, eepromDirty;
volatile u8 vblankFlag;
u8 statusVblank;
u8 pictureOff;                  /* the game switched the picture off to load a new one */

static u8 reg40_24, reg40_34, sram[0x800] EWRAM;
static u16 vaddr, oamAddr;
static u8 vtoggle, joyShift;

static struct {
    u32 a, x, y, s, nz, c, v, i;
    u32 pc;
} cpu;

/* CPU address -> ROM, one entry for each 8 KiB from $8000 */
static const u8 *bank[4];
/* set when something changed or was read that a waiting loop could see */
static u32 dirty;

/* --- save EEPROM: 24C04 on a two-wire bus ------------------------------- */

static u8 eeScl = 1, eeSda = 1, eeOut = 1, eeState, eeBit, eeShift, eeRead;
static u16 eeAddr;

IWRAM ARMCODE static void eePins(u32 c, u32 d) {
    if (eeScl && c) {
        if (eeSda && !d) { eeState = 1; eeBit = 0; eeShift = 0; eeOut = 1; }   /* start */
        else if (!eeSda && d) { eeState = 0; eeOut = 1; }                     /* stop */
    } else if (!eeScl && c) {
        if (eeState && eeState != 4 && eeBit < 8) eeShift = eeShift << 1 | d;
        if (eeState) eeBit++;
    } else if (eeScl && !c) {
        if (eeState && eeState != 4) {
            if (eeBit == 8) {                       /* byte complete: acknowledge */
                eeOut = 0;
                if (eeState == 1) { eeRead = eeShift & 1; eeAddr = (eeAddr & 0xFF) | (eeShift >> 1 & 1) << 8; }
                else if (eeState == 2) eeAddr = (eeAddr & 0x100) | eeShift;
                else {
                    eepromDirty |= eeprom[eeAddr] != eeShift ? 1 : 2;     /* 2: written, but no change */
                    eeprom[eeAddr] = eeShift;
                    eeAddr = (eeAddr & 0x1F0) | ((eeAddr + 1) & 15);
                }
            } else if (eeBit == 9) {
                eeOut = 1; eeBit = 0; eeShift = 0;
                if (eeState == 1) eeState = eeRead ? 4 : 2; else if (eeState == 2) eeState = 3;
                if (eeState == 4) eeOut = eeprom[eeAddr] >> 7;
            }
        } else if (eeState == 4) {
            if (eeBit < 8) eeOut = eeprom[eeAddr] >> (7 - eeBit) & 1;
            else if (eeBit == 8) eeOut = 1;
            else { eeBit = 0; eeAddr = (eeAddr + 1) & 511; eeOut = eeprom[eeAddr] >> 7; }
        }
    }
    eeScl = c; eeSda = d;
}

/* --- protection chip: answers a challenge byte -------------------------- */

static u8 prClk = 1, prDat = 1, prBit, prShift, prValue, prAnswer;

static void protPins(u32 c, u32 d, u32 out) {
    if (!prClk && c) {
        if (out) {
            if (prBit < 8) prShift = prShift << 1 | d;
            if (++prBit == 9) { prValue = prShift; prBit = 0; }
        } else prBit++;
    }
    if (prClk && c && out && d != prDat) {
        prBit = 0;
        if (d) { u8 r = -prValue; prAnswer = r << 4 | r >> 4; }
    }
    prClk = c; prDat = d;
}

/* --- sound chip: 8 bits, lowest first ----------------------------------- */

static u8 sndClk = 1, sndBits, sndShift;
u8 soundCommand, soundPending;

static void sndPins(u32 v) {
    u32 clk = v & 1;
    if (clk && !sndClk) {
        if (sndBits) sndShift = sndShift >> 1 | (v & 2) << 6;   /* the first pulse is a start mark */
        if (++sndBits == 9) { sndBits = 0; soundCommand = sndShift; soundPending = 1; }
    }
    sndClk = clk;
}

/* --- memory map --------------------------------------------------------- */

static void setBank(int i, u32 b) { bank[i] = romImage + (b & 0x7F) * 0x2000; }

IWRAM ARMCODE static void vramWrite(u8 v) {
    u32 a = vaddr & 0x3FFF;
    if (a >= 0x3C00) { a &= 0x3FF; if (pal[a] != v) { pal[a] = v; palDirty = 1; } }
    else if (a >= 0x2000) { a &= 0xFFF; if (vram[a] != v) { vram[a] = v; mapDirty = 1; } }
    vaddr += reg20[0] & 4 ? 32 : 1;
}

IWRAM ARMCODE static u32 ioRead(u32 a);

IWRAM ARMCODE static u32 rd(u32 a) {
    if (a < 0x2000) return ram[a];
    if (a >= 0x8000) return bank[(a >> 13) & 3][a & 0x1FFF];
    return ioRead(a);
}

IWRAM ARMCODE static u32 ioRead(u32 a) {
    dirty = 1;
    if (a >= 0x3000 && a < 0x4000) return vram[a & 0xFFF];
    if (a == 0x2002) { u32 v = statusVblank; vtoggle = 0; statusVblank = 0; return v; }
    if (a == 0x2007) { u32 p = vaddr & 0x3FFF; vaddr += reg20[0] & 4 ? 32 : 1; return p >= 0x3C00 ? pal[p & 0x3FF] : p >= 0x2000 ? vram[p & 0xFFF] : 0; }
    if (a >= 0x2000 && a < 0x2100) return reg20[a & 255];
    if (a == 0x4016) { u32 v = joyShift < 8 ? joyState >> (7 - joyShift) & 1 : 1; joyShift++; return v; }
    if (a >= 0x4100 && a < 0x4200) {
        u32 r = a & 255;
        if (r == 0x4B) return (prAnswer >> (8 - prBit) & 1) << 4;
        if (r == 0x53) return (reg41[0x53] & 7) | 0x70 | (eeOut & eeSda ? 8 : 0);
        if (r == 0x4F) return ~(joyDiagonal & 0x0F) << 5 | 0x1F;     /* the diagonal buttons, low = pressed */
        if (r == 0xEB) return ~(joyDiagonal >> 4) << 6 | 0x3F;
        if (r == 0x36) return 0;            /* the divider is always ready */
        return reg41[r];
    }
    if (a >= 0x4800 && a < 0x5000) return sram[a & 0x7FF];
    return 0;
}

IWRAM ARMCODE static void dma(u32 page) {
    u32 s = page << 8 | reg40_24, l = reg40_34 >> 1 & 7;
    l = l ? 1u << l : 256;
    if (l < 16) l = 256;
    if (reg40_34 & 1) {
        u32 t = vaddr & 0x3FFF;
        if (l == 256 && !(s & 0xFF) && s < 0x2000 && t >= 0x2000 && t < 0x3000 && !(t & 0xFF) && !(reg20[0] & 4)) {
            const u32 *from = (const u32 *)(ram + s);           /* a page of a tile map */
            u32 *to = (u32 *)(vram + (t & 0xFFF)), diff = 0;
            for (int i = 0; i < 64; i++) { diff |= to[i] ^ from[i]; to[i] = from[i]; }
            if (diff) mapDirty = 1;
            vaddr += 256;
        } else while (l--) vramWrite(rd(s++));
    } else { while (l--) { oam[oamAddr] = rd(s++); oamAddr = (oamAddr + 1) & 511; } oamDirty = 1; }
}

IWRAM ARMCODE static void ioWrite(u32 a, u32 v) {
    dirty = 1;
    if (a >= 0x3000 && a < 0x4000) { vram[a & 0xFFF] = v; mapDirty = 1; return; }
    if (a >= 0x2000 && a < 0x2100) {
        u32 r = a & 255;
        reg20[r] = v;
        if (r == 1) { if (!(v & 0x18)) pictureOff = 1; }
        else if (r == 3) oamAddr = (oamAddr & 0x100) | v;
        else if (r == 8) oamAddr = (oamAddr & 0xFF) | (v & 1) << 8;
        else if (r == 4) { oam[oamAddr] = v; oamAddr = (oamAddr + 1) & 511; oamDirty = 1; }
        else if (r == 5) vtoggle ^= 1;
        else if (r == 6) { vaddr = vtoggle ? (vaddr & 0xFF00) | v : (vaddr & 0xFF) | v << 8; vtoggle ^= 1; }
        else if (r == 7) vramWrite(v);
        return;
    }
    if (a == 0x4016) { if (v & 1) joyShift = 0; return; }
    if (a == 0x4014) { dma(v); return; }
    if (a == 0x4024) { reg40_24 = v; return; }
    if (a == 0x4034) { reg40_34 = v; return; }
    if (a >= 0x4100 && a < 0x4200) {
        u32 r = a & 255;
        reg41[r] = v;
        if (r == 7) setBank(0, v);
        else if (r == 8) setBank(1, v);
        else if (r == 0x4A || r == 0x48) protPins(reg41[0x4A] >> 5 & 1, reg41[0x4A] >> 4 & 1, reg41[0x48] >> 4 & 1);
        else if (r == 0x52 || r == 0x50) eePins(reg41[0x52] >> 2 & 1, reg41[0x50] & 8 ? reg41[0x52] >> 3 & 1 : 1);
        else if (r == 0x53) sndPins(v);
        else if (r == 0x35) {
            u32 m = (reg41[0x30] | reg41[0x31] << 8) * (u32)(reg41[0x34] | reg41[0x35] << 8);
            for (int i = 0; i < 4; i++) reg41[0x38 + i] = reg41[0x30 + i] = m >> 8 * i;
        } else if (r == 0x37) {
            u32 n = reg41[0x30] | reg41[0x31] << 8 | reg41[0x32] << 16 | (u32)reg41[0x33] << 24;
            u32 d = reg41[0x36] | reg41[0x37] << 8;
            if (d) {
                u32 q = n / d, m = n % d;
                for (int i = 0; i < 4; i++) reg41[0x30 + i] = reg41[0x38 + i] = q >> 8 * i;
                reg41[0x34] = reg41[0x3C] = m; reg41[0x35] = reg41[0x3D] = m >> 8;
            }
        }
        return;
    }
    if (a >= 0x4800 && a < 0x5000) sram[a & 0x7FF] = v;
}

IWRAM ARMCODE static void wr(u32 a, u32 v) {
    if (a < 0x2000) { if (ram[a] != (u8)v) { ram[a] = v; dirty = 1; } }
    else if (a < 0x8000) ioWrite(a, v);
}

/* --- 6502 --------------------------------------------------------------- */

static void push(u32 v) { ram[0x100 | cpu.s] = v; cpu.s = (cpu.s - 1) & 255; }

static u32 flags(void) {
    return (cpu.nz & 0x80) | (cpu.v ? 0x40 : 0) | 0x20 | (cpu.i ? 4 : 0) | ((cpu.nz & 0x1FF) ? 0 : 2) | cpu.c;
}

static void setFlags(u32 p) {
    /* nz: bit 7 = N, zero in the low 9 bits = Z (bit 8 marks "N and not zero") */
    cpu.nz = (p & 0x80) | (p & 2 ? 0 : 0x100);
    if ((p & 0x82) == 0x82) cpu.nz = 0;         /* both at once never happens in the game */
    cpu.v = p >> 6 & 1; cpu.i = p >> 2 & 1; cpu.c = p & 1;
}

void cpuReset(void) {
    for (int i = 0; i < 256; i++) reg41[i] = reg20[i] = 0;
    setBank(0, 0); setBank(1, 1); setBank(2, 0x3E); setBank(3, 0x3F);
    reg41[8] = 1;
    cpu.s = 0xFF; cpu.i = 1; cpu.nz = 1;
    cpu.pc = rd(0xFFFC) | rd(0xFFFD) << 8;
}

void cpuNmi(void) {
    if (!(reg20[0] & 0x80)) return;
    push(cpu.pc >> 8); push(cpu.pc); push(flags());
    cpu.i = 1;
    cpu.pc = rd(0xFFFA) | rd(0xFFFB) << 8;
}

/*
 * Run until the frame is over: the budget is spent, or the next vertical blank
 * starts, or the program waits in a loop that nothing but the NMI can end.
 * Returns 1 if it was waiting.
 */
IWRAM ARMCODE int cpuRun(int budget) {
    u32 a = cpu.a, x = cpu.x, y = cpu.y, nz = cpu.nz, c = cpu.c;
    const u8 *p, *base;
    u32 loopPc = 0, loopSig = 0, loopAge = 0, ea, v, t;

#define SETPC(n) do { u32 n_ = (n) & 0xFFFF; base = n_ < 0x2000 ? ram : bank[(n_ >> 13) & 3] - (n_ & 0xE000); p = base + n_; } while (0)
#define PC ((u32)(p - base))
#define IMM (*p++)
#define ABS (p += 2, p[-2] | p[-1] << 8)
#define ZP(n) ((n) & 255)
#define IND(z) (t = (z) & 255, ram[t] | ram[(t + 1) & 255] << 8)
#define RD(n) (ea = (n), ea < 0x2000 ? ram[ea] : rd(ea))
#define WR(n, d) wr((n), (d))
#define SAVE() (cpu.a = a, cpu.x = x, cpu.y = y, cpu.nz = nz, cpu.c = c, cpu.pc = PC)
#define ADC(m) do { v = (m); t = a + v + c; cpu.v = (~(a ^ v) & (a ^ t)) >> 7 & 1; c = t >> 8; nz = a = t & 255; } while (0)
#define SBC(m) ADC((m) ^ 255)
#define CMP(r, m) do { t = (r) - (m); c = !(t >> 31); nz = t & 255; } while (0)
/* a jump back: if nothing at all has changed since the last time here, wait */
#define BACK() do { \
        u32 sig = a | x << 8 | y << 16 | cpu.s << 24, pc_ = PC; \
        if (pc_ == loopPc && sig == loopSig && !dirty) { SAVE(); return 1; } \
        if (dirty || ++loopAge > 16) { loopPc = pc_; loopSig = sig; dirty = 0; loopAge = 0; } \
        if (vblankFlag) { SAVE(); return 0; } } while (0)
#define BR(cond) do { s32 d_ = (s8)*p++; if (cond) { p += d_; if (d_ < 0) BACK(); } } while (0)

    SETPC(cpu.pc);
    dirty = 1;
    while ((budget -= 4) > 0) {
        u32 op = *p++;
        switch (op) {
        /* load and store */
        case 0xA9: nz = a = IMM; break;
        case 0xA5: nz = a = ram[IMM]; break;
        case 0xB5: nz = a = ram[ZP(IMM + x)]; break;
        case 0xAD: nz = a = RD(ABS); break;
        case 0xBD: nz = a = RD(ABS + x); break;
        case 0xB9: nz = a = RD(ABS + y); break;
        case 0xA1: nz = a = RD(IND(IMM + x)); break;
        case 0xB1: v = IMM; nz = a = RD(IND(v) + y); break;
        case 0xA2: nz = x = IMM; break;
        case 0xA6: nz = x = ram[IMM]; break;
        case 0xB6: nz = x = ram[ZP(IMM + y)]; break;
        case 0xAE: nz = x = RD(ABS); break;
        case 0xBE: nz = x = RD(ABS + y); break;
        case 0xA0: nz = y = IMM; break;
        case 0xA4: nz = y = ram[IMM]; break;
        case 0xB4: nz = y = ram[ZP(IMM + x)]; break;
        case 0xAC: nz = y = RD(ABS); break;
        case 0xBC: nz = y = RD(ABS + x); break;
        case 0x85: WR(IMM, a); break;
        case 0x95: WR(ZP(IMM + x), a); break;
        case 0x8D: ea = ABS; WR(ea, a); break;
        case 0x9D: ea = ABS + x; WR(ea, a); break;
        case 0x99: ea = ABS + y; WR(ea, a); break;
        case 0x81: v = IMM + x; WR(IND(v), a); break;
        case 0x91: v = IMM; ea = IND(v) + y; WR(ea, a); break;
        case 0x86: WR(IMM, x); break;
        case 0x96: WR(ZP(IMM + y), x); break;
        case 0x8E: ea = ABS; WR(ea, x); break;
        case 0x84: WR(IMM, y); break;
        case 0x94: WR(ZP(IMM + x), y); break;
        case 0x8C: ea = ABS; WR(ea, y); break;
        /* registers */
        case 0xAA: nz = x = a; break;
        case 0x8A: nz = a = x; break;
        case 0xA8: nz = y = a; break;
        case 0x98: nz = a = y; break;
        case 0xBA: nz = x = cpu.s; break;
        case 0x9A: cpu.s = x; break;
        case 0xE8: nz = x = (x + 1) & 255; break;
        case 0xCA: nz = x = (x - 1) & 255; break;
        case 0xC8: nz = y = (y + 1) & 255; break;
        case 0x88: nz = y = (y - 1) & 255; break;
        case 0x48: push(a); break;
        case 0x68: cpu.s = (cpu.s + 1) & 255; nz = a = ram[0x100 | cpu.s]; break;
        case 0x08: cpu.nz = nz; cpu.c = c; push(flags() | 0x10); break;
        case 0x28: cpu.s = (cpu.s + 1) & 255; setFlags(ram[0x100 | cpu.s]); nz = cpu.nz; c = cpu.c; break;
        /* arithmetic and logic, one line for each addressing mode */
#define GROUP(o, DO) \
        case o + 0x09: v = IMM; DO; break; \
        case o + 0x05: v = ram[IMM]; DO; break; \
        case o + 0x15: v = ram[ZP(IMM + x)]; DO; break; \
        case o + 0x0D: v = RD(ABS); DO; break; \
        case o + 0x1D: v = RD(ABS + x); DO; break; \
        case o + 0x19: v = RD(ABS + y); DO; break; \
        case o + 0x01: v = RD(IND(IMM + x)); DO; break; \
        case o + 0x11: v = IMM; v = RD(IND(v) + y); DO; break;
        GROUP(0x00, nz = a |= v)
        GROUP(0x20, nz = a &= v)
        GROUP(0x40, nz = a ^= v)
        GROUP(0x60, ADC(v))
        GROUP(0xE0, SBC(v))
        GROUP(0xC0, CMP(a, v))
        case 0xE0: v = IMM; CMP(x, v); break;
        case 0xE4: v = ram[IMM]; CMP(x, v); break;
        case 0xEC: v = RD(ABS); CMP(x, v); break;
        case 0xC0: v = IMM; CMP(y, v); break;
        case 0xC4: v = ram[IMM]; CMP(y, v); break;
        case 0xCC: v = RD(ABS); CMP(y, v); break;
        case 0x24: v = ram[IMM]; goto bit;
        case 0x2C: v = RD(ABS);
        bit: cpu.v = v >> 6 & 1; nz = (v & 0x80) | (v & a ? 0x100 : 0); break;
        /* shifts, increments */
#define RMW(o, DO) \
        case o + 0x06: ea = IMM; v = ram[ea]; DO; nz = v; WR(ea, v); break; \
        case o + 0x16: ea = ZP(IMM + x); v = ram[ea]; DO; nz = v; WR(ea, v); break; \
        case o + 0x0E: ea = ABS; v = rd(ea); DO; nz = v; WR(ea, v); break; \
        case o + 0x1E: ea = ABS + x; v = rd(ea); DO; nz = v; WR(ea, v); break;
#define ASL c = v >> 7; v = v << 1 & 255
#define ROL t = c; c = v >> 7; v = (v << 1 | t) & 255
#define LSR c = v & 1; v >>= 1
#define ROR t = c; c = v & 1; v = v >> 1 | t << 7
        RMW(0x00, ASL) RMW(0x20, ROL) RMW(0x40, LSR) RMW(0x60, ROR)
        RMW(0xC0, v = (v - 1) & 255) RMW(0xE0, v = (v + 1) & 255)
        case 0x0A: v = a; ASL; nz = a = v; break;
        case 0x2A: v = a; ROL; nz = a = v; break;
        case 0x4A: v = a; LSR; nz = a = v; break;
        case 0x6A: v = a; ROR; nz = a = v; break;
        /* branches */
        case 0x10: BR(!(nz & 0x80)); break;
        case 0x30: BR(nz & 0x80); break;
        case 0x50: BR(!cpu.v); break;
        case 0x70: BR(cpu.v); break;
        case 0x90: BR(!c); break;
        case 0xB0: BR(c); break;
        case 0xD0:
            /* a loop that only counts to waste time for a slow chip: skip it */
            if (nz && (p[-2] == 0xE8 || p[-2] == 0xCA || p[-2] == 0xC8 || p[-2] == 0x88)
                && (p[0] == 0xFD || (p[0] == 0xFB && p[-3] == 0xEA && p[-4] == 0xEA))) {
                if (p[-2] & 0x40 && p[-2] != 0xC8) x = 0; else y = 0;
                nz = 0; p++;
                break;
            }
            BR(nz); break;
        case 0xF0: BR(!nz); break;
        /* jumps */
        case 0x4C: ea = ABS; t = PC; SETPC(ea); if (ea < t) BACK(); break;
        case 0x6C: ea = ABS; ea = rd(ea) | rd((ea & 0xFF00) | ((ea + 1) & 255)) << 8; SETPC(ea); break;
        case 0x20: ea = ABS;
            if (ea >= 0x8000 && bank[(ea >> 13) & 3][ea & 0x1FFF] == 0xEA) {    /* only wastes time? */
                const u8 *q = bank[(ea >> 13) & 3] + (ea & 0x1FFF);
                while (*q == 0xEA) q++;
                if (*q == 0x60) break;
            }
            t = PC - 1; push(t >> 8); push(t); SETPC(ea); break;
        case 0x60: t = ram[0x100 | ((cpu.s + 1) & 255)] | ram[0x100 | ((cpu.s + 2) & 255)] << 8;
                   cpu.s = (cpu.s + 2) & 255; SETPC(t + 1); break;
        case 0x40: cpu.s = (cpu.s + 1) & 255; setFlags(ram[0x100 | cpu.s]); nz = cpu.nz; c = cpu.c;
                   t = ram[0x100 | ((cpu.s + 1) & 255)] | ram[0x100 | ((cpu.s + 2) & 255)] << 8;
                   cpu.s = (cpu.s + 2) & 255; SETPC(t); dirty = 1; break;
        /* flags */
        case 0x18: c = 0; break;
        case 0x38: c = 1; break;
        case 0x58: cpu.i = 0; break;
        case 0x78: cpu.i = 1; break;
        case 0xB8: cpu.v = 0; break;
        case 0xD8: case 0xF8: case 0xEA: break;
        default: p--; SAVE(); cpuFault(cpu.pc, op); return 1;
        }
    }
    SAVE();
    return 0;
}

/* the compiler may turn loops into calls to these */
__attribute__((optimize("no-tree-loop-distribute-patterns"))) void *memset(void *to, int v, unsigned n) {
    u8 *d = to;
    while (n--) *d++ = v;
    return to;
}
__attribute__((optimize("no-tree-loop-distribute-patterns"))) void *memcpy(void *to, const void *from, unsigned n) {
    u8 *d = to; const u8 *s = from;
    while (n--) *d++ = *s++;
    return to;
}
