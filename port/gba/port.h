#ifndef PORT_H
#define PORT_H
#include <stdint.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32;
typedef int8_t s8; typedef int32_t s32;

#define IWRAM   __attribute__((section(".iwram"), long_call, noinline))
#define ARMCODE __attribute__((target("arm")))
#define EWRAM   __attribute__((section(".ewram")))
#define ALIGN4  __attribute__((aligned(4)))

#define REG(a)   (*(volatile u16 *)(0x04000000 + (a)))
#define REG32(a) (*(volatile u32 *)(0x04000000 + (a)))

/* what tools/gba.py puts behind the engine */
#define CONFIG_ADDR 0x08010000
#define IMAGE_ADDR  0x08020000
#define romImage ((const u8 *)IMAGE_ADDR)       /* the 1 MiB game ROM */

struct Layout {
    u8 mode, submode, screen;       /* 255 = any */
    u8 left;                        /* pixels cut off at the left (of 16) */
    u8 box;                         /* only while this row has text, 255 = always */
    u8 pan;                         /* Up and Down move the picture */
    u8 line[160];                   /* original line shown on each GBA line */
};
struct Config {
    u32 magic;
    u16 aMode, aSubmode, aScreen, aIdleFrames, aIdleBlocks, layouts;
    u16 yesNo[4];                   /* tile numbers of "Y/N", 0 */
    u16 tune[10];                   /* where each tune starts, in words from here; 0 = none */
    struct Layout layout[];
};
#define config ((const struct Config *)CONFIG_ADDR)

extern u8 ram[], vram[], pal[], oam[], reg20[], reg41[], eeprom[], joyState, joyDiagonal;
extern u8 mapDirty, palDirty, oamDirty, eepromDirty, soundCommand, soundPending, statusVblank, pictureOff;
extern volatile u8 vblankFlag;

void cpuReset(void);
void cpuNmi(void);
int  cpuRun(int budget);
void cpuFault(u32 pc, u32 op);
void cartTiming(void) __attribute__((long_call));
void saveLoad(void);
void saveTick(void);
void saveFlush(void);
void soundInit(void);
void soundPlay(u32 command);
void soundTick(void);
#endif
