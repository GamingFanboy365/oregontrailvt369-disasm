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

TxtOfferNoGoods:
        .byte   "                            "
        .byte   "                            "
        .byte   "         You meet another em"
        .byte   "igrant who   wants          "
        .byte   "                 You don't h"
        .byte   "ave this.                   "
        .byte   "                           P"
        .byte   "ress Enter to continue      "

TxtOffer:
        .byte   " You meet another emigrant w"
        .byte   "ho   wants                  "
        .byte   "         He will trade you  "
        .byte   "                            "
        .byte   "                            "
        .byte   "                     Are you"
        .byte   " willing to              tra"
        .byte   "de?<Y/N>                    "

TxtFreeFood:
        .byte   "  Indians help find food.   "

TxtThunderstorm:
        .byte   "    Severe thunderstorm.    "
        .byte   "         Lose 1 day.        "

TxtBlizzard:
        .byte   "       Severe blizzard.     "
        .byte   "         Lose 5 days.       "

TxtSnowBound:
        .byte   "  Snow bound. Lose 3 days.  "

TxtHeavyFog:
        .byte   "          Heavy fog.        "

TxtHeavyFogDay:
        .byte   "  Heavy fog. Lose 1 day.    "

TxtHailStorm:
        .byte   "          Hail storm.       "

TxtOxDied:
        .byte   " One of the oxen has died.  "

TxtOxInjured:
        .byte   "       An ox is injured.    "

TxtLostTrail:
        .byte   "   You've lost the trail.   "
        .byte   "         Lose 1 day.        "

TxtWrongTrail:
        .byte   " You took the wrong trail.  "
        .byte   "         Lose 3 days.       "

TxtRoughTrail:
        .byte   "        Rough trail.        "

TxtImpassable:
        .byte   " The trail is impassable.   "
        .byte   "         Lose 3 days.       "

TxtWildFruit:
        .byte   " You found some wild fruit. "

TxtBadWater:
        .byte   "         Bad water.         "

TxtLittleWater:
        .byte   "    Very Little Water.      "

TxtLittleGrass:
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

TxtNoOxen:
        .byte   " You are unable to continue "
        .byte   " your journey.You have no   "
        .byte   " oxen to pull your wagon.   "

TxtNoSpareWheel:
        .byte   " Since you don't have a     "
        .byte   " spare wheel,you must       "
        .byte   " trade for one.             "

TxtNoSpareAxle:
        .byte   " Since you don't have a     "
        .byte   " spare axle,you must        "
        .byte   " trade for one.             "

TxtNoSpareTongue:
        .byte   " Since you don't have a     "
        .byte   " spare tongue,you must      "
        .byte   " trade for one.             "

TxtStuckInMud:
        .byte   " Stuck in mud, lose 1 day.  "

TxtFordSafe:
        .byte   "You had no problem crossing."

TxtFordRough:
        .byte   "       Rough crossing,      "
        .byte   " but you did not overturn.  "

TxtTooShallow:
        .byte   " It is too shallow to float "
        .byte   " across the weather.        "
        .byte   "         Wait 1 day.        "

TxtCaulkSafe:
        .byte   "You had no trouble floating "
        .byte   "the wagon across.           "

TxtFerrySafe:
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

TxtGiveOxen1_0:
        .byte   "1 set of clothing.        "

TxtGiveOxen1_1:
        .byte   "20 pounds of food.        "

TxtGiveOxen1_2:
        .byte   "24 pounds of food.        "

TxtGiveOxen1_3:
        .byte   "28 pounds of food.        "

TxtGiveOxen1_4:
        .byte   "32 pounds of food.        "

TxtGiveOxen1_5:
        .byte   "36 pounds of food.        "

TxtGiveOxen1_6:
        .byte   "40 pounds of food.        "

TxtGiveOxen1_7:
        .byte   "10 bullets.               "

TxtGiveOxen1_8:
        .byte   "12 bullets.               "

TxtGiveOxen1_9:
        .byte   "14 bullets.               "

TxtGiveOxen1_10:
        .byte   "16 bullets.               "

TxtGiveOxen1_11:
        .byte   "18 bullets.               "

TxtGiveOxen1_12:
        .byte   "20 bullets.               "

TxtGiveOxen1_13:
        .byte   "1 wagon wheel.            "

TxtGiveOxen1_14:
        .byte   "1 wagon axle.             "

TxtGiveOxen1_15:
        .byte   "1 wagon tongue.           "

TxtGiveOxen2_0:
        .byte   "1 set of clothing.        "

TxtGiveOxen2_1:
        .byte   "40 pounds of food.        "

TxtGiveOxen2_2:
        .byte   "48 pounds of food.        "

TxtGiveOxen2_3:
        .byte   "56 pounds of food.        "

TxtGiveOxen2_4:
        .byte   "64 pounds of food.        "

TxtGiveOxen2_5:
        .byte   "72 pounds of food.        "

TxtGiveOxen2_6:
        .byte   "80 pounds of food.        "

TxtGiveOxen2_7:
        .byte   "20 bullets.               "

TxtGiveOxen2_8:
        .byte   "24 bullets.               "

TxtGiveOxen2_9:
        .byte   "28 bullets.               "

TxtGiveOxen2_10:
        .byte   "32 bullets.               "

TxtGiveOxen2_11:
        .byte   "36 bullets.               "

TxtGiveOxen2_12:
        .byte   "40 bullets.               "

TxtGiveOxen2_13:
        .byte   "1 wagon wheel.            "

TxtGiveOxen2_14:
        .byte   "1 wagon axle.             "

TxtGiveOxen2_15:
        .byte   "1 wagon tongue.           "

TxtGiveClothing1_0:
        .byte   "20 pounds of food.        "

TxtGiveClothing1_1:
        .byte   "24 pounds of food.        "

TxtGiveClothing1_2:
        .byte   "28 pounds of food.        "

TxtGiveClothing1_3:
        .byte   "32 pounds of food.        "

TxtGiveClothing1_4:
        .byte   "36 pounds of food.        "

TxtGiveClothing1_5:
        .byte   "40 pounds of food.        "

TxtGiveClothing1_6:
        .byte   "10 bullets.               "

TxtGiveClothing1_7:
        .byte   "12 bullets.               "

TxtGiveClothing1_8:
        .byte   "14 bullets.               "

TxtGiveClothing1_9:
        .byte   "16 bullets.               "

TxtGiveClothing1_10:
        .byte   "18 bullets.               "

TxtGiveClothing1_11:
        .byte   "20 bullets.               "

TxtGiveClothing1_12:
        .byte   "1 wagon wheel.            "

TxtGiveClothing1_13:
        .byte   "1 wagon axle.             "

TxtGiveClothing1_14:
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
