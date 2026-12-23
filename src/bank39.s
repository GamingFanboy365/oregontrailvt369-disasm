; =============================================================================
; Bank $39: tile blocks and event text
; =============================================================================

.segment "BANK39"
.scope Bank39
BANK = $39


; Message frame with 1 text line
Box1:
        .byte   30, 3
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 2 text lines
Box2:
        .byte   30, 4
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 3 text lines
Box3:
        .byte   30, 5
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 4 text lines
Box4:
        .byte   30, 6
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 5 text lines
Box5:
        .byte   30, 7
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 6 text lines
Box6:
        .byte   30, 8
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; Message frame with 7 text lines
Box7:
        .byte   30, 9
        .byte   $A7, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $AA, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AC

; Message frame with 8 text lines
Box8:
        .byte   30, 10
        .byte   $A7, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $AA, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AC

; Message frame with 9 text lines
Box9:
        .byte   30, 11
        .byte   $A7, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $AA, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AC

; Message frame with 10 text lines
Box10:
        .byte   30, 12
        .byte   $A7, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $AA, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AC

GroundTopGrass:
        .byte   32, 8
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD

GroundBottomGrass:
        .byte   32, 2
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD
        .byte   $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD, $AD

GroundTopDry:
        .byte   32, 8
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE

GroundBottomDry:
        .byte   32, 2
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE
        .byte   $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE, $AE

GroundTopSnow:
        .byte   32, 8
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62

GroundBottomSnow:
        .byte   32, 2
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62
        .byte   $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62, $62

NoBulletsBox:
        .byte   30, 4
        .byte   $A7, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A9
        .byte   $A2, $3D, $27, $33, $01, $0F, $0C, $26, $26, $27, $32, $01, $17, $27, $01, $1A, $33, $26, $32, $1B, $26, $17, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A2, $0E, $13, $0F, $0C, $33, $2F, $13, $01, $3B, $27, $33, $01, $1A, $0C, $36, $13, $01, $26, $27, $01, $0E, $33, $22, $22, $13, $32, $2F, $44, $A5
        .byte   $AA, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AB, $AC

LoadOfferNoGoods_txt:
        .byte   "                            "
        .byte   "                            "
        .byte   "         You meet another em"
        .byte   "igrant who   wants          "
        .byte   "                 You don't h"
        .byte   "ave this.                   "
        .byte   "                           P"
        .byte   "ress Enter to continue      "

LoadOfferText_txt:
        .byte   " You meet another emigrant w"
        .byte   "ho   wants                  "
        .byte   "         He will trade you  "
        .byte   "                            "
        .byte   "                            "
        .byte   "                     Are you"
        .byte   " willing to              tra"
        .byte   "de?<Y/N>                    "

Ev_FreeFood_txt:
        .byte   "  Indians help find food.   "

Ev_Thunderstorm_txt:
        .byte   "    Severe thunderstorm.    "
        .byte   "         Lose 1 day.        "

Ev_Blizzard_txt:
        .byte   "       Severe blizzard.     "
        .byte   "         Lose 5 days.       "

LoseThreeDays_txt:
        .byte   "  Snow bound. Lose 3 days.  "
        .byte   "          Heavy fog.        "

Ev_Fog_txt:
        .byte   "  Heavy fog. Lose 1 day.    "

Ev_HailStorm_txt:
        .byte   "          Hail storm.       "

Ev_OxInjured_txt:
        .byte   " One of the oxen has died.  "

Ev_OxInjured_txt2:
        .byte   "       An ox is injured.    "

Ev_LoseTrail_txt:
        .byte   "   You've lost the trail.   "
        .byte   "         Lose 1 day.        "

Ev_WrongTrail_txt:
        .byte   " You took the wrong trail.  "
        .byte   "         Lose 3 days.       "

Ev_RoughTrail_txt:
        .byte   "        Rough trail.        "

Ev_Impassable_txt:
        .byte   " The trail is impassable.   "
        .byte   "         Lose 3 days.       "

Ev_WildFruit_txt:
        .byte   " You found some wild fruit. "

Ev_LittleWater_txt:
        .byte   "         Bad water.         "

Ev_BadWater_txt:
        .byte   "    Very Little Water.      "

Ev_LittleGrass_txt:
        .byte   "     Inadequate grass.      "

FindTxt1:
        .byte   "You found 1 set of clothing "
        .byte   "in an abandoned wagon.      "

FindTxt2:
        .byte   "You found 40 pounds of food "
        .byte   "in an abandoned wagon.      "

FindTxt3:
        .byte   "You found 1 wagon tongue    "
        .byte   "in an abandoned wagon.      "

FindTxt4:
        .byte   "You found 1 wagon axle      "
        .byte   "in an abandoned wagon.      "

FindTxt5:
        .byte   "You found 1 wagon wheel     "
        .byte   "in an abandoned wagon.      "

FindTxt0:
        .byte   "You found an abandoned      "
        .byte   "wagon, but there was nothing"
        .byte   "to be scavenged.            "

TxtAskWheel:
        .byte   " Broken wagon wheel.Would   "
        .byte   " you like to try to repair  "
        .byte   " it?                        "

TxtAskAxle:
        .byte   " Broken wagon axle.Would    "
        .byte   " you like to try to repair  "
        .byte   " it?                        "

TxtAskTongue:
        .byte   " Broken wagon tongue.Would  "
        .byte   " you like to try to repair  "
        .byte   " it?                        "

TxtRepairedWheel:
        .byte   " You were able to repair    "
        .byte   " the wagon wheel.           "

TxtRepairedAxle:
        .byte   " You were able to repair    "
        .byte   " the wagon axle.            "

TxtRepairedTongue:
        .byte   " You were able to repair    "
        .byte   " the wagon tongue.          "

TxtNotRepairedWheel:
        .byte   " You did not repair the     "
        .byte   " broken wagon wheel.You     "
        .byte   " must replace it with a     "
        .byte   " spare part.                "

TxtNotRepairedAxle:
        .byte   " You did not repair the     "
        .byte   " broken wagon axle.You      "
        .byte   " must replace it with a     "
        .byte   " spare part.                "

TxtNotRepairedTongue:
        .byte   " You did not repair the     "
        .byte   " broken wagon tongue.You    "
        .byte   " must replace it with a     "
        .byte   " spare part.                "

Ev_OxInjured_txt3:
        .byte   " You are unable to continue "
        .byte   " your journey.You have no   "
        .byte   " oxen to pull your wagon.   "

TxtReplacedWheel:
        .byte   " Since you don't have a     "
        .byte   " spare wheel,you must       "
        .byte   " trade for one.             "

TxtReplacedAxle:
        .byte   " Since you don't have a     "
        .byte   " spare axle,you must        "
        .byte   " trade for one.             "

TxtReplacedTongue:
        .byte   " Since you don't have a     "
        .byte   " spare tongue,you must      "
        .byte   " trade for one.             "

FordMuddy_txt:
        .byte   " Stuck in mud, lose 1 day.  "

FordSafe_txt:
        .byte   "You had no problem crossing."

FordRough_txt:
        .byte   "       Rough crossing,      "
        .byte   " but you did not overturn.  "

CaulkTooShallow_txt:
        .byte   " It is too shallow to float "
        .byte   " across the weather.        "
        .byte   "         Wait 1 day.        "

CaulkSafe_txt:
        .byte   "You had no trouble floating "
        .byte   "the wagon across.           "

FerrySafe_txt:
        .byte   "  The ferry got your party  "
        .byte   "  and wagon safely across.  "
        .byte   "  Congratulations!You have  "
        .byte   "  made it to Oregon!Let", $A1, $AF, "s  "
        .byte   "   see how many points you  "
        .byte   "   have received.  "

WantTxt0:
        .byte   "1 ox.                     "

WantTxt1:
        .byte   "2 oxen.                   "

WantTxt2:
        .byte   "1 set of clothing.        "

WantTxt3:
        .byte   "2 sets of clothing.       "

WantTxt4:
        .byte   "40 bullets.               "

WantTxt5:
        .byte   "60 bullets.               "

WantTxt6:
        .byte   "1 wagon wheel.            "

WantTxt7:
        .byte   "2 wagon wheels.           "

WantTxt8:
        .byte   "1 wagon axle.             "

WantTxt9:
        .byte   "2 wagon axle.             "

WantTxt10:
        .byte   "1 wagon tongue.           "

WantTxt11:
        .byte   "2 wagon tongue.           "

WantTxt12:
        .byte   "40 pounds of food.        "

WantTxt13:
        .byte   "80 pounds of food.        "

WantTxt14:
        .byte   "120 pounds of food.       "

TradeTxt_9A1D:
        .byte   "1 set of clothing.        "

TradeTxt_9A37:
        .byte   "20 pounds of food.        "

TradeTxt_9A51:
        .byte   "24 pounds of food.        "

TradeTxt_9A6B:
        .byte   "28 pounds of food.        "

TradeTxt_9A85:
        .byte   "32 pounds of food.        "

TradeTxt_9A9F:
        .byte   "36 pounds of food.        "

TradeTxt_9AB9:
        .byte   "40 pounds of food.        "

TradeTxt_9AD3:
        .byte   "10 bullets.               "

TradeTxt_9AED:
        .byte   "12 bullets.               "

TradeTxt_9B07:
        .byte   "14 bullets.               "

TradeTxt_9B21:
        .byte   "16 bullets.               "

TradeTxt_9B3B:
        .byte   "18 bullets.               "

TradeTxt_9B55:
        .byte   "20 bullets.               "

TradeTxt_9B6F:
        .byte   "1 wagon wheel.            "

TradeTxt_9B89:
        .byte   "1 wagon axle.             "

TradeTxt_9BA3:
        .byte   "1 wagon tongue.           "

TradeTxt_9BBD:
        .byte   "1 set of clothing.        "

TradeTxt_9BD7:
        .byte   "40 pounds of food.        "

TradeTxt_9BF1:
        .byte   "48 pounds of food.        "

TradeTxt_9C0B:
        .byte   "56 pounds of food.        "

TradeTxt_9C25:
        .byte   "64 pounds of food.        "

TradeTxt_9C3F:
        .byte   "72 pounds of food.        "

TradeTxt_9C59:
        .byte   "80 pounds of food.        "

TradeTxt_9C73:
        .byte   "20 bullets.               "

TradeTxt_9C8D:
        .byte   "24 bullets.               "

TradeTxt_9CA7:
        .byte   "28 bullets.               "

TradeTxt_9CC1:
        .byte   "32 bullets.               "

TradeTxt_9CDB:
        .byte   "36 bullets.               "

TradeTxt_9CF5:
        .byte   "40 bullets.               "

TradeTxt_9D0F:
        .byte   "1 wagon wheel.            "

TradeTxt_9D29:
        .byte   "1 wagon axle.             "

TradeTxt_9D43:
        .byte   "1 wagon tongue.           "

TradeTxt_9D5D:
        .byte   "20 pounds of food.        "

TradeTxt_9D77:
        .byte   "24 pounds of food.        "

TradeTxt_9D91:
        .byte   "28 pounds of food.        "

TradeTxt_9DAB:
        .byte   "32 pounds of food.        "

TradeTxt_9DC5:
        .byte   "36 pounds of food.        "

TradeTxt_9DDF:
        .byte   "40 pounds of food.        "

TradeTxt_9DF9:
        .byte   "10 bullets.               "

TradeTxt_9E13:
        .byte   "12 bullets.               "

TradeTxt_9E2D:
        .byte   "14 bullets.               "

TradeTxt_9E47:
        .byte   "16 bullets.               "

TradeTxt_9E61:
        .byte   "18 bullets.               "

TradeTxt_9E7B:
        .byte   "20 bullets.               "

TradeTxt_9E95:
        .byte   "1 wagon wheel.            "

TradeTxt_9EAF:
        .byte   "1 wagon axle.             "

TradeTxt_9EC9:
        .byte   "1 wagon tongue.           "
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

.endscope
