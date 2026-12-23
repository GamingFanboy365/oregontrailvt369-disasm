/* Linker script for the GBA engine. */
ENTRY(_start)
MEMORY {
    rom   : ORIGIN = 0x08000000, LENGTH = 64K
    iwram : ORIGIN = 0x03000000, LENGTH = 0x7E00
    ewram : ORIGIN = 0x02000000, LENGTH = 256K
}
SECTIONS {
    .text : {
        KEEP(*(.crt0))
        *(.text .text.*)
        *(.rodata .rodata.*)
        . = ALIGN(4);
    } > rom
    .data : {
        __data_start = .;
        *(.data .data.* .iwram .iwram.*)
        . = ALIGN(4);
        __data_end = .;
    } > iwram AT > rom
    __data_lma = LOADADDR(.data);
    .bss (NOLOAD) : {
        __bss_start = .;
        *(.bss .bss.* COMMON)
        . = ALIGN(4);
        __bss_end = .;
    } > iwram
    .ewram (NOLOAD) : {
        __ewram_start = .;
        *(.ewram .ewram.*)
        . = ALIGN(4);
        __ewram_end = .;
    } > ewram
    /* the stacks grow down from 03007F00: keep 2.5 KiB for them */
    ASSERT(__bss_end <= 0x03007500, "IWRAM is too full: no room for the stacks")
    /DISCARD/ : { *(.ARM.exidx*) *(.ARM.attributes) *(.comment) }
}
