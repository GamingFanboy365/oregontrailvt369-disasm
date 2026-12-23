@ GBA start-up code and cartridge header.  tools/gba.py fills in the boot logo
@ and the checksum.

    .section .crt0, "ax"
    .arm
    .global _start
_start:
    b       start
    .fill   156, 1, 0               @ boot logo
    .ascii  "OREGONTRAIL\0"         @ title (12)
    .ascii  "COTE"                  @ game code (4)
    .ascii  "00"                    @ maker (2)
    .byte   0x96, 0, 0
    .fill   7, 1, 0
    .byte   0, 0                    @ version, checksum
    .fill   2, 1, 0

@ A flash cart's menu may start this with anything still running, so nothing is
@ taken for granted: interrupts, DMA and timers go off before RAM is touched.
start:
    msr     cpsr_c, #0xD3           @ BIOS calls, interrupts off
    ldr     sp, =0x03007FE0
    msr     cpsr_c, #0xD2           @ interrupts
    ldr     sp, =0x03007FA0
    msr     cpsr_c, #0xDF           @ the program
    ldr     sp, =0x03007F00

    mov     r0, #0x04000000
    mov     r1, #0
    add     r2, r0, #0x200
    strh    r1, [r2, #0x08]         @ IME, IE
    strh    r1, [r2]
    strh    r1, [r0, #0xBA]         @ DMA 0-3
    strh    r1, [r0, #0xC6]
    strh    r1, [r0, #0xD2]
    strh    r1, [r0, #0xDE]
    add     r3, r0, #0x100
    strh    r1, [r3, #0x02]         @ timers 0-3
    strh    r1, [r3, #0x06]
    strh    r1, [r3, #0x0A]
    strh    r1, [r3, #0x0E]
    strh    r1, [r3, #0x28]         @ serial port
    strh    r1, [r3, #0x32]         @ button interrupt
    mov     r3, #0x80
    strh    r3, [r0]                @ picture off
    strh    r1, [r0, #0x04]
    mvn     r3, #0
    strh    r3, [r2, #0x02]         @ forget waiting interrupts
    mov     r3, #3
    strh    r3, [r2, #0x04]         @ safe cartridge timing, see cart.c

    ldr     r0, =__data_lma         @ copy code and data to fast memory
    ldr     r1, =__data_start
    ldr     r2, =__data_end
1:  cmp     r1, r2
    ldrlo   r3, [r0], #4
    strlo   r3, [r1], #4
    blo     1b
    ldr     r1, =__bss_start
    ldr     r2, =__bss_end
    bl      clear
    ldr     r1, =__ewram_start
    ldr     r2, =__ewram_end
    bl      clear
    ldr     r0, =0x03007FFC
    ldr     r1, =irq
    str     r1, [r0]
    mov     r1, #0
    strh    r1, [r0, #-4]           @ the BIOS's own interrupt flags
    msr     cpsr_c, #0x1F           @ interrupts are still off at IME
    ldr     r0, =main
    bx      r0
clear:
    mov     r3, #0
2:  cmp     r1, r2
    strlo   r3, [r1], #4
    blo     2b
    bx      lr
    .ltorg
