@ GBA start-up code and cartridge header.  tools/gba.py fills in the checksum
@ (and the boot logo, if given).

    .section .crt0, "ax"
    .arm
    .global _start
_start:
    b       start
    .fill   156, 1, 0               @ boot logo
    .ascii  "OREGONTRAIL "          @ title (12)
    .ascii  "COTE"                  @ game code (4)
    .ascii  "00"                    @ maker (2)
    .byte   0x96, 0, 0
    .fill   7, 1, 0
    .byte   0, 0                    @ version, checksum
    .fill   2, 1, 0

start:
    mov     r0, #0x12               @ stack for interrupts
    msr     cpsr_c, r0
    ldr     sp, =0x03007FA0
    mov     r0, #0x1F               @ stack for the program
    msr     cpsr_c, r0
    ldr     sp, =0x03007F00
    ldr     r0, =0x03007FFC
    ldr     r1, =irq
    str     r1, [r0]
    ldr     r0, =__data_lma         @ copy code and data to fast memory
    ldr     r1, =__data_start
    ldr     r2, =__data_end
1:  cmp     r1, r2
    ldrlt   r3, [r0], #4
    strlt   r3, [r1], #4
    blt     1b
    ldr     r1, =__bss_start
    ldr     r2, =__bss_end
    bl      clear
    ldr     r1, =__ewram_start
    ldr     r2, =__ewram_end
    bl      clear
    ldr     r0, =main
    bx      r0
clear:
    mov     r3, #0
2:  cmp     r1, r2
    strlt   r3, [r1], #4
    blt     2b
    bx      lr
    .ltorg
