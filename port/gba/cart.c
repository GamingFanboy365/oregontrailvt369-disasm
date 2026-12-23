/*
 * Cartridge timing.
 *
 * Retail cartridges run at 3/1 wait states with prefetch (WAITCNT 4317h).  Many
 * flash cartridges cannot, and code running from one then crashes at once.  So
 * this code runs from the GBA's own memory: it adds up the whole cartridge at the
 * safe timing, then at the fast one, and keeps the fast one only if every pass
 * gives the same sum.  Select held at power-on keeps the safe timing.
 */
#include "port.h"

enum { SAFE = 0x0003, FAST = 0x4317, PASSES = 3 };      /* both: SRAM at 8 cycles */
#define CART     ((const u32 *)0x08000000)
#define CART_END ((const u32 *)(IMAGE_ADDR + 0x100000))

u8 cartFast;

IWRAM ARMCODE static u32 cartSum(void) {
    const u32 *p = CART;
    u32 sum = 0;
    do {
        /* eight words in a burst: one first access, then sequential ones */
        asm volatile("ldmia %0!, {r3-r10}\n\t"
                     "add %1, r3, %1, ror #31\n\tadd %1, r4, %1, ror #31\n\t"
                     "add %1, r5, %1, ror #31\n\tadd %1, r6, %1, ror #31\n\t"
                     "add %1, r7, %1, ror #31\n\tadd %1, r8, %1, ror #31\n\t"
                     "add %1, r9, %1, ror #31\n\tadd %1, r10, %1, ror #31"
                     : "+r"(p), "+r"(sum) :: "r3", "r4", "r5", "r6", "r7", "r8", "r9", "r10", "cc", "memory");
    } while (p < CART_END);
    return sum;
}

/* interrupts must be off */
IWRAM ARMCODE void cartTiming(void) {
    REG(0x204) = SAFE;
    cartFast = 0;
    if (!(REG(0x130) & 4)) return;                      /* Select */
    u32 want = cartSum();
#ifdef CART_TIMING_TEST_FAIL
    want ^= 1;                                          /* always act as a slow cartridge */
#endif
    REG(0x204) = FAST;
    for (int i = 0; i < PASSES; i++)
        if (cartSum() != want) { REG(0x204) = SAFE; return; }
    cartFast = 1;
}
