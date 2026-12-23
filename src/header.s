; NES 2.0 header
.segment "HEADER"
        .byte   "NES", $1A
        .byte   $40             ; PRG ROM: 64 x 16 KiB = 1 MiB
        .byte   $00             ; CHR ROM: none (graphics live in PRG ROM)
        .byte   $B2             ; mapper bits 0-3 = $B, battery
        .byte   $AB             ; NES 2.0, console type 3 = extended, mapper bits 4-7 = $A
        .byte   $01             ; mapper bits 8-11 = 1 -> mapper 427, submapper 0
        .byte   $00             ; PRG/CHR size MSBs
        .byte   $30             ; PRG NVRAM: 64 << 3 = 512 bytes (the 24C04 EEPROM)
        .byte   $00             ; CHR RAM: none
        .byte   $00             ; timing: NTSC
        .byte   $0A             ; extended console type $A = VT369
        .byte   $00             ; misc ROMs: none
        .byte   $00             ; default expansion device: unspecified
