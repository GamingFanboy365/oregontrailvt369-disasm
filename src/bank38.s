; =============================================================================
; Bank $38: metasprites (see docs/data_formats.md)
; =============================================================================

.segment "BANK38"
.scope Bank38
BANK = $38


; Sprite sets, in the order of the SPR_ constants
MetaspriteSets:
        .word   Set_Cursor
        .word   Set_Digit
        .word   Set_Matt
        .word   Set_Ten
        .word   Set_Wagon
        .word   Set_Scenery
        .word   Set_River
        .word   Set_Hunter
        .word   Set_Animal
        .word   Set_Map
        .word   Set_Raft
        .word   Set_Test
        .word   Set_Pointer
        .word   Set_Keyboard

Set_Cursor:
        .word   Cursor_0, 0

Set_Digit:
        .word   Digit_0, 0

Set_Matt:
        .word   Matt_0, 0

Set_Ten:
        .word   Ten_0, 0

Set_Wagon:
        .word   Wagon_0, 0
        .word   Wagon_1, 0
        .word   Wagon_2, 0
        .word   Wagon_3, 0

Set_Scenery:
        .word   Scenery_0, 0
        .word   Scenery_1, 0
        .word   Scenery_2, 0
        .word   Scenery_3, 0

Set_River:
        .word   River_0, 0
        .word   River_1, 0
        .word   River_2, 0

Set_Hunter:
        .word   Hunter_0, 0
        .word   Hunter_1, 0
        .word   Hunter_2, 0
        .word   Hunter_3, 0
        .word   Hunter_4, 0
        .word   Hunter_5, 0
        .word   Hunter_6, 0
        .word   Hunter_7, 0

Set_Animal:
        .word   Animal_0, 0
        .word   Animal_1, 0
        .word   Animal_2, 0
        .word   Animal_3, 0
        .word   Animal_4, 0
        .word   Animal_5, 0
        .word   Animal_6, 0
        .word   Animal_7, 0
        .word   Animal_8, 0
        .word   Animal_9, 0
        .word   Animal_10, 0
        .word   Animal_11, 0
        .word   Animal_12, 0

Set_Map:
        .word   Map_0, 0
        .word   Map_1, 0

Set_Raft:
        .word   Raft_0, 0
        .word   Raft_1, 0

Set_Test:
        .word   Test_0, 0
        .word   Test_1, 0
        .word   Test_2, 0
        .word   Test_3, 0
        .word   Test_4, 0

Set_Pointer:
        .word   Pointer_0, 0
        .word   Pointer_1, 0
        .word   Pointer_2, 0

Set_Keyboard:
        .word   Keyboard_0, 0

Cursor_0:
        .word   Cursor_0_f0, $0000
        .word   Cursor_0_f1, $0000
        .word   Cursor_0_f2, $0000
        .word   Cursor_0_f3, $0000
        .word   Cursor_0_f4, $0000
        .word   Cursor_0_f5, $0000

Digit_0:
        .word   Digit_0_f0, $0000
        .word   Digit_0_f1, $0000
        .word   Digit_0_f2, $0000
        .word   Digit_0_f3, $0000
        .word   Digit_0_f4, $0000
        .word   Digit_0_f5, $0000
        .word   Digit_0_f6, $0000
        .word   Digit_0_f7, $0000
        .word   Digit_0_f8, $0000
        .word   Digit_0_f9, $0000
        .word   Digit_0_f10, $0000

Matt_0:
        .word   Matt_0_f0, $0000

Ten_0:
        .word   Digit_0_f10, $0000

Wagon_0:
        .word   Wagon_0_f0, $0000

Wagon_1:
        .word   Wagon_1_f0, $0000
        .word   Wagon_0_f0, $0000
        .word   Wagon_1_f2, $0000
        .word   Wagon_0_f0, $0000

Wagon_2:
        .word   Wagon_2_f0, $0000
        .word   Wagon_2_f1, $0000

Wagon_3:
        .word   Wagon_3_f0, $0000

Scenery_0:
        .word   Scenery_0_f0, $0001
        .word   Scenery_0_f1, $0001
        .word   Scenery_0_f2, $0001

Scenery_1:
        .word   Scenery_1_f0, $0003
        .word   Scenery_1_f1, $0002

Scenery_2:
        .word   Scenery_2_f0, $0000
        .word   Scenery_2_f1, $0000
        .word   Scenery_2_f2, $0000

Scenery_3:
        .word   Scenery_3_f0, $0001
        .word   Scenery_3_f1, $0002
        .word   Scenery_3_f2, $0002
        .word   Scenery_3_f3, $0002
        .word   Scenery_3_f4, $0001
        .word   Scenery_3_f5, $0001
        .word   Scenery_3_f6, $0002
        .word   Scenery_3_f7, $0001
        .word   Scenery_3_f8, $0002
        .word   Scenery_3_f9, $0002
        .word   Scenery_3_f10, $0003
        .word   Scenery_3_f11, $0002
        .word   Scenery_3_f12, $0003
        .word   Scenery_3_f13, $0003

River_0:
        .word   River_0_f0, $0000
        .word   River_0_f1, $0000
        .word   River_0_f2, $0000

River_1:
        .word   River_1_f0, $0000
        .word   River_1_f1, $0000
        .word   River_1_f2, $0000
        .word   River_1_f3, $0000
        .word   River_1_f4, $0000
        .word   River_1_f5, $0000
        .word   River_1_f6, $0000
        .word   River_1_f7, $0000
        .word   River_1_f8, $0000
        .word   River_1_f9, $0000
        .word   River_1_f10, $0000
        .word   River_1_f11, $0000
        .word   River_1_f12, $0000
        .word   River_1_f13, $0000

River_2:
        .word   River_2_f0, $0000
        .word   River_2_f1, $0000
        .word   River_2_f2, $0000
        .word   River_2_f3, $0000
        .word   River_2_f4, $0000
        .word   River_2_f5, $0000
        .word   River_2_f6, $0000
        .word   River_2_f7, $0000
        .word   River_2_f8, $0000
        .word   River_2_f9, $0000
        .word   River_2_f10, $0000
        .word   River_2_f11, $0000
        .word   River_2_f12, $0000
        .word   River_2_f13, $0000
        .word   River_2_f14, $0000

Hunter_0:
        .word   Hunter_0_f0, $0000
        .word   Hunter_0_f1, $0000
        .word   Hunter_0_f0, $0000
        .word   Hunter_0_f3, $0000

Hunter_1:
        .word   Hunter_1_f0, $0000
        .word   Hunter_1_f1, $0000
        .word   Hunter_1_f0, $0000
        .word   Hunter_1_f3, $0000

Hunter_2:
        .word   Hunter_2_f0, $0000
        .word   Hunter_2_f1, $0000
        .word   Hunter_2_f0, $0000
        .word   Hunter_2_f3, $0000

Hunter_3:
        .word   Hunter_3_f0, $0000
        .word   Hunter_3_f1, $0000
        .word   Hunter_3_f0, $0000
        .word   Hunter_3_f3, $0000

Hunter_4:
        .word   Hunter_4_f0, $0000
        .word   Hunter_4_f1, $0000
        .word   Hunter_4_f0, $0000
        .word   Hunter_4_f3, $0000

Hunter_5:
        .word   Hunter_5_f0, $0000
        .word   Hunter_5_f1, $0000
        .word   Hunter_5_f1, $0000
        .word   Hunter_5_f3, $0000

Hunter_6:
        .word   Hunter_6_f0, $0000
        .word   Hunter_6_f1, $0000
        .word   Hunter_6_f0, $0000
        .word   Hunter_6_f3, $0000

Hunter_7:
        .word   Hunter_7_f0, $0000
        .word   Hunter_7_f1, $0000
        .word   Hunter_7_f0, $0000
        .word   Hunter_7_f3, $0000

Animal_0:
        .word   Animal_0_f0, $0000
        .word   Animal_0_f1, $0000
        .word   Animal_0_f2, $0000
        .word   Animal_0_f3, $0000

Animal_1:
        .word   Animal_1_f0, $0000
        .word   Animal_1_f1, $0000
        .word   Animal_1_f2, $0000
        .word   Animal_1_f3, $0000

Animal_2:
        .word   Animal_2_f0, $0000
        .word   Animal_2_f1, $0000
        .word   Animal_2_f2, $0000
        .word   Animal_2_f3, $0000

Animal_3:
        .word   Animal_3_f0, $0000
        .word   Animal_3_f1, $0000
        .word   Animal_3_f2, $0000
        .word   Animal_3_f3, $0000

Animal_4:
        .word   Animal_4_f0, $0000
        .word   Animal_4_f1, $0000
        .word   Animal_4_f2, $0000
        .word   Animal_4_f3, $0000

Animal_5:
        .word   Animal_5_f0, $0000
        .word   Animal_5_f1, $0000
        .word   Animal_5_f2, $0000
        .word   Animal_5_f3, $0000

Animal_6:
        .word   Animal_6_f0, $0000
        .word   Animal_6_f1, $0000
        .word   Animal_6_f2, $0000
        .word   Animal_6_f3, $0000

Animal_7:
        .word   Animal_7_f0, $0000
        .word   Animal_7_f1, $0000
        .word   Animal_7_f2, $0000
        .word   Animal_7_f3, $0000

Animal_10:
        .word   Animal_10_f0, $0000
        .word   Animal_10_f1, $0000
        .word   Animal_10_f2, $0000
        .word   Animal_10_f3, $0000

Animal_11:
        .word   Animal_11_f0, $0000
        .word   Animal_11_f1, $0000
        .word   Animal_11_f2, $0000
        .word   Animal_11_f3, $0000

Animal_8:
        .word   Animal_8_f0, $0000
        .word   Animal_8_f1, $0000
        .word   Animal_8_f2, $0000
        .word   Animal_8_f3, $0000

Animal_9:
        .word   Animal_9_f0, $0000
        .word   Animal_9_f1, $0000
        .word   Animal_9_f2, $0000
        .word   Animal_9_f3, $0000

Animal_12:
        .word   Animal_12_f0, $0000

Map_0:
        .word   Map_0_f0, $0000

Map_1:
        .word   Map_1_f0, $0000
        .word   Map_1_f1, $0000
        .word   Map_1_f2, $0000
        .word   Map_1_f3, $0000
        .word   Map_1_f4, $0000
        .word   Map_1_f5, $0000
        .word   Map_1_f6, $0000
        .word   Map_1_f7, $0000
        .word   Map_1_f8, $0000
        .word   Map_1_f9, $0000
        .word   Map_1_f10, $0000
        .word   Map_1_f11, $0000
        .word   Map_1_f12, $0000
        .word   Map_1_f13, $0000
        .word   Map_1_f14, $0000
        .word   Map_1_f15, $0000
        .word   Map_1_f16, $0000
        .word   Map_1_f17, $0000
        .word   Map_1_f18, $0000

Raft_0:
        .word   Raft_0_f0, $0000

Raft_1:
        .word   Raft_1_f0, $0000
        .word   Raft_1_f1, $0000
        .word   Raft_1_f2, $0000
        .word   Raft_1_f3, $0000

Test_0:
        .word   Test_0_f0, $0000
        .word   Test_0_f1, $0000
        .word   Test_0_f2, $0000
        .word   Test_0_f3, $0000
        .word   Test_0_f4, $0000
        .word   Test_0_f5, $0000
        .word   Test_0_f6, $0000
        .word   Test_0_f7, $0000
        .word   Test_0_f8, $0000
        .word   Test_0_f9, $0000
        .word   Test_0_f10, $0000
        .word   Test_0_f11, $0000
        .word   Test_0_f12, $0000
        .word   Test_0_f13, $0000
        .word   Test_0_f14, $0000
        .word   Test_0_f15, $0000
        .word   Test_0_f16, $0000

Test_1:
        .word   Test_1_f0, $0000
        .word   Test_1_f1, $0000
        .word   Test_1_f2, $0000
        .word   Test_1_f3, $0000
        .word   Test_1_f4, $0000
        .word   Test_1_f5, $0000
        .word   Test_1_f6, $0000
        .word   Test_1_f7, $0000
        .word   Test_1_f8, $0000
        .word   Test_1_f9, $0000
        .word   Test_1_f10, $0000
        .word   Test_1_f11, $0000
        .word   Test_1_f12, $0000

Test_2:
        .word   Test_2_f0, $0000
        .word   Test_2_f1, $0000
        .word   Test_2_f2, $0000

Test_3:
        .word   Test_3_f0, $0000
        .word   Test_3_f1, $0000
        .word   Test_3_f2, $0000
        .word   Test_3_f3, $0000
        .word   Test_3_f4, $0000
        .word   Test_3_f5, $0000
        .word   Test_3_f6, $0000
        .word   Test_3_f7, $0000
        .word   Test_3_f8, $0000
        .word   Test_3_f9, $0000
        .word   Test_3_f10, $0000
        .word   Test_3_f11, $0000
        .word   Test_3_f12, $0000

Test_4:
        .word   Test_4_f0, $0000

Pointer_0:
        .word   Pointer_0_f0, $0000

Pointer_1:
        .word   Pointer_1_f0, $0000
        .word   Pointer_1_f1, $0000
        .word   Pointer_1_f2, $0000

Pointer_2:
        .word   Pointer_2_f0, $0000
        .word   Pointer_2_f1, $0000

Keyboard_0:
        .word   Keyboard_0_f0, $0000
        .word   Keyboard_0_f1, $0000
        .word   Keyboard_0_f2, $0000
        .word   Keyboard_0_f3, $0000
        .word   Keyboard_0_f4, $0000
        .word   Keyboard_0_f5, $0000
        .word   Keyboard_0_f6, $0000
        .word   Keyboard_0_f7, $0000
        .word   Keyboard_0_f8, $0000
        .word   Keyboard_0_f9, $0000
        .word   Keyboard_0_f10, $0000
        .word   Keyboard_0_f11, $0000
        .word   Keyboard_0_f12, $0000
        .word   Keyboard_0_f13, $0000
        .word   Keyboard_0_f14, $0000
        .word   Keyboard_0_f15, $0000
        .word   Keyboard_0_f16, $0000
        .word   Keyboard_0_f17, $0000
        .word   Keyboard_0_f18, $0000
        .word   Keyboard_0_f19, $0000
        .word   Keyboard_0_f20, $0000
        .word   Keyboard_0_f21, $0000
        .word   Keyboard_0_f22, $0000
        .word   Keyboard_0_f23, $0000
        .word   Keyboard_0_f24, $0000
        .word   Keyboard_0_f25, $0000
        .word   Keyboard_0_f26, $0000
        .word   Keyboard_0_f27, $0000
        .word   Keyboard_0_f28, $0000
        .word   Keyboard_0_f29, $0000
        .word   Keyboard_0_f30, $0000
        .word   Keyboard_0_f31, $0000
        .word   Keyboard_0_f32, $0000
        .word   Keyboard_0_f33, $0000
        .word   Keyboard_0_f34, $0000
        .word   Keyboard_0_f35, $0000
        .word   Keyboard_0_f36, $0000
        .word   Keyboard_0_f37, $0000
        .word   Keyboard_0_f38, $0000
        .word   Keyboard_0_f39, $0000
        .word   Keyboard_0_f40, $0000
        .word   Keyboard_0_f41, $0000
        .word   Keyboard_0_f42, $0000
        .word   Keyboard_0_f43, $0000
        .word   Keyboard_0_f44, $0000
        .word   Keyboard_0_f45, $0000
        .word   Keyboard_0_f46, $0000
        .word   Keyboard_0_f47, $0000
        .word   Keyboard_0_f48, $0000
        .word   Keyboard_0_f49, $0000
        .word   Keyboard_0_f50, $0000
        .word   Keyboard_0_f51, $0000
        .word   Keyboard_0_f52, $0000
        .word   Keyboard_0_f53, $0000

Digit_0_f0:
        .byte   1, 1
        .word   $006

Digit_0_f1:
        .byte   1, 1
        .word   $007

Digit_0_f2:
        .byte   1, 1
        .word   $008

Digit_0_f3:
        .byte   1, 1
        .word   $009

Digit_0_f4:
        .byte   1, 1
        .word   $00A

Digit_0_f5:
        .byte   1, 1
        .word   $00B

Digit_0_f6:
        .byte   1, 1
        .word   $00C

Digit_0_f7:
        .byte   1, 1
        .word   $00D

Digit_0_f8:
        .byte   1, 1
        .word   $00E

Digit_0_f9:
        .byte   1, 1
        .word   $00F

Cursor_0_f0:
        .byte   1, 1
        .word   $003

Cursor_0_f1:
        .byte   1, 1
        .word   $004

Cursor_0_f2:
        .byte   1, 1
        .word   $005

Matt_0_f0:
        .byte   3, 8
        .word   $012, $013, $014
        .word   $015, $016, $017
        .word   $019, $01A, $01B
        .word   $01C, $01D, $01E
        .word   $01F, $020, $021
        .word   $022, $023, $024
        .word   $025, $026, $027
        .word   $028, $029, $02A

Digit_0_f10:
        .byte   1, 1
        .word   $010

Pointer_0_f0:
        .byte   1, 1
        .word   $011

Pointer_1_f0:
        .byte   3, 1
        .word   $02B, $02B, $02B

Pointer_1_f1:
        .byte   5, 1
        .word   $02C, $02C, $02C, $02C, $02D

Pointer_1_f2:
        .byte   4, 1
        .word   $02C, $02C, $02C, $02C

Cursor_0_f3:
        .byte   1, 1
        .word   $02E

Cursor_0_f4:
        .byte   3, 1
        .word   $02E, $02E, $02E

Cursor_0_f5:
        .byte   2, 1
        .word   $02E, $02E

Keyboard_0_f0:
        .byte   1, 1
        .word   $02F

Keyboard_0_f1:
        .byte   1, 1
        .word   $030

Keyboard_0_f2:
        .byte   1, 1
        .word   $031

Keyboard_0_f3:
        .byte   1, 1
        .word   $032

Keyboard_0_f4:
        .byte   1, 1
        .word   $033

Keyboard_0_f5:
        .byte   1, 1
        .word   $034

Keyboard_0_f6:
        .byte   1, 1
        .word   $035

Keyboard_0_f7:
        .byte   1, 1
        .word   $036

Keyboard_0_f8:
        .byte   1, 1
        .word   $037

Keyboard_0_f9:
        .byte   1, 1
        .word   $038

Keyboard_0_f10:
        .byte   1, 1
        .word   $039

Keyboard_0_f11:
        .byte   1, 1
        .word   $03A

Keyboard_0_f12:
        .byte   1, 1
        .word   $03B

Keyboard_0_f13:
        .byte   1, 1
        .word   $03C

Keyboard_0_f14:
        .byte   1, 1
        .word   $03D

Keyboard_0_f15:
        .byte   1, 1
        .word   $03E

Keyboard_0_f16:
        .byte   1, 1
        .word   $03F

Keyboard_0_f17:
        .byte   1, 1
        .word   $040

Keyboard_0_f18:
        .byte   1, 1
        .word   $041

Keyboard_0_f19:
        .byte   1, 1
        .word   $042

Keyboard_0_f20:
        .byte   1, 1
        .word   $043

Keyboard_0_f21:
        .byte   1, 1
        .word   $044

Keyboard_0_f22:
        .byte   1, 1
        .word   $045

Keyboard_0_f23:
        .byte   1, 1
        .word   $046

Keyboard_0_f24:
        .byte   1, 1
        .word   $047

Keyboard_0_f25:
        .byte   1, 1
        .word   $048

Keyboard_0_f26:
        .byte   1, 1
        .word   $049

Keyboard_0_f27:
        .byte   1, 1
        .word   $04A

Keyboard_0_f28:
        .byte   1, 1
        .word   $04B

Keyboard_0_f29:
        .byte   1, 1
        .word   $04C

Keyboard_0_f30:
        .byte   1, 1
        .word   $04D

Keyboard_0_f31:
        .byte   1, 1
        .word   $04E

Keyboard_0_f32:
        .byte   1, 1
        .word   $04F

Keyboard_0_f33:
        .byte   1, 1
        .word   $050

Keyboard_0_f34:
        .byte   1, 1
        .word   $051

Keyboard_0_f35:
        .byte   1, 1
        .word   $052

Keyboard_0_f36:
        .byte   1, 1
        .word   $053

Keyboard_0_f37:
        .byte   1, 1
        .word   $054

Keyboard_0_f38:
        .byte   1, 1
        .word   $055

Keyboard_0_f39:
        .byte   1, 1
        .word   $056

Keyboard_0_f40:
        .byte   1, 1
        .word   $057

Keyboard_0_f41:
        .byte   1, 1
        .word   $058

Keyboard_0_f42:
        .byte   1, 1
        .word   $059

Keyboard_0_f43:
        .byte   1, 1
        .word   $05A

Keyboard_0_f44:
        .byte   1, 1
        .word   $05B

Keyboard_0_f45:
        .byte   1, 1
        .word   $05C

Keyboard_0_f46:
        .byte   1, 1
        .word   $05D

Keyboard_0_f47:
        .byte   1, 1
        .word   $05E

Keyboard_0_f48:
        .byte   1, 1
        .word   $05F

Keyboard_0_f49:
        .byte   1, 1
        .word   $060

Keyboard_0_f50:
        .byte   1, 1
        .word   $061

Keyboard_0_f51:
        .byte   1, 1
        .word   $062

Keyboard_0_f52:
        .byte   5, 1
        .word   $063, $064, $065, $066, $067

Keyboard_0_f53:
        .byte   5, 1
        .word   $068, $069, $06A, $06B, $06C

Wagon_1_f0:
        .byte   6, 3
        .word   $000, $000, $000, $000, $000, $000
        .word   $011, $012, $013, $014, $015, $000
        .word   $016, $017, $018, $019, $01A, $000

Wagon_0_f0:
        .byte   6, 3
        .word   $000, $000, $000, $000, $000, $000
        .word   $011, $012, $013, $014, $015, $000
        .word   $01B, $01C, $01D, $01E, $01F, $000

Wagon_1_f2:
        .byte   6, 3
        .word   $000, $000, $000, $000, $000, $000
        .word   $011, $012, $013, $014, $015, $000
        .word   $020, $021, $022, $023, $024, $000

Wagon_2_f0:
        .byte   6, 3
        .word   $000, $000, $000, $000, $000, $000
        .word   $011, $025, $026, $027, $028, $029
        .word   $01B, $01C, $02E, $02F, $030, $031

Wagon_2_f1:
        .byte   6, 3
        .word   $000, $000, $000, $000, $000, $000
        .word   $011, $02A, $02B, $027, $02C, $02D
        .word   $01B, $01C, $032, $033, $034, $035

Wagon_3_f0:
        .byte   6, 3
        .word   $000, $000, $000, $000, $036, $000
        .word   $011, $012, $037, $038, $039, $000
        .word   $01B, $01C, $03A, $03B, $03C, $000

Scenery_0_f0:
        .byte   3, 2
        .word   $043, $044, $045
        .word   $04E, $04F, $050

Scenery_0_f1:
        .byte   3, 2
        .word   $040, $041, $042
        .word   $000, $04D, $000

Scenery_0_f2:
        .byte   3, 2
        .word   $03D, $03E, $03F
        .word   $04A, $04B, $04C

Scenery_1_f0:
        .byte   2, 2
        .word   $048, $049
        .word   $053, $054

Scenery_1_f1:
        .byte   2, 2
        .word   $046, $047
        .word   $051, $052

Scenery_2_f0:
        .byte   1, 1
        .word   $002

Scenery_2_f1:
        .byte   1, 1
        .word   $003

Scenery_2_f2:
        .byte   1, 1
        .word   $004

Scenery_3_f0:
        .byte   4, 2
        .word   $055, $056, $000, $000
        .word   $05A, $05B, $05C, $05D

Scenery_3_f1:
        .byte   3, 2
        .word   $075, $076, $077
        .word   $07E, $07F, $080

Scenery_3_f2:
        .byte   3, 2
        .word   $085, $000, $000
        .word   $086, $087, $000

Scenery_3_f3:
        .byte   3, 2
        .word   $000, $067, $068
        .word   $06D, $06E, $06F

Scenery_3_f4:
        .byte   3, 2
        .word   $000, $000, $000
        .word   $063, $064, $000

Scenery_3_f5:
        .byte   4, 2
        .word   $000, $000, $000, $000
        .word   $05E, $05F, $060, $000

Scenery_3_f6:
        .byte   4, 2
        .word   $000, $078, $000, $000
        .word   $081, $082, $083, $084

Scenery_3_f7:
        .byte   4, 2
        .word   $000, $000, $000, $000
        .word   $057, $058, $059, $000

Scenery_3_f8:
        .byte   5, 2
        .word   $073, $000, $074, $000, $000
        .word   $079, $07A, $07B, $07C, $07D

Scenery_3_f9:
        .byte   3, 2
        .word   $000, $069, $000
        .word   $070, $071, $072

Scenery_3_f10:
        .byte   3, 2
        .word   $000, $000, $000
        .word   $099, $09A, $09B

Scenery_3_f11:
        .byte   4, 2
        .word   $000, $065, $066, $000
        .word   $06A, $06B, $06C, $000

Scenery_3_f12:
        .byte   5, 2
        .word   $088, $089, $08A, $08B, $08C
        .word   $090, $091, $092, $093, $094

Scenery_3_f13:
        .byte   4, 2
        .word   $08D, $08E, $08F, $000
        .word   $095, $096, $097, $098

Raft_0_f0:
        .byte   3, 2
        .word   $001, $002, $000
        .word   $009, $00A, $00B

Raft_1_f0:
        .byte   1, 1
        .word   $003

Raft_1_f1:
        .byte   1, 1
        .word   $004

Raft_1_f2:
        .byte   2, 2
        .word   $005, $006
        .word   $00C, $00D

Raft_1_f3:
        .byte   2, 3
        .word   $007, $008
        .word   $00E, $00F
        .word   $010, $011

River_0_f0:
        .byte   5, 4
        .word   $012, $013, $014, $015, $000
        .word   $016, $017, $018, $019, $000
        .word   $000, $01A, $01B, $01C, $01D
        .word   $000, $000, $000, $000, $01E

River_0_f1:
        .byte   4, 3
        .word   $01F, $020, $021, $000
        .word   $022, $023, $024, $000
        .word   $025, $026, $027, $028

River_0_f2:
        .byte   5, 4
        .word   $029, $02A, $02B, $000, $000
        .word   $02C, $02D, $02E, $02F, $000
        .word   $030, $031, $032, $033, $034
        .word   $000, $000, $035, $036, $037

River_1_f0:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $038, $039
        .word   $000, $000, $000, $000, $038, $039, $03B, $03C
        .word   $000, $000, $038, $039, $03B, $03C, $03C, $03C
        .word   $038, $039, $03B, $03C, $03C, $03C, $03C, $03C

River_1_f1:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $03D
        .word   $000, $000, $000, $000, $000, $03D, $03F, $03C
        .word   $000, $000, $000, $03D, $03F, $03C, $03C, $03C
        .word   $000, $03D, $03F, $03C, $03C, $03C, $03C, $03C

River_1_f2:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $040
        .word   $000, $000, $000, $000, $000, $040, $043, $044
        .word   $000, $000, $000, $040, $043, $044, $03C, $03C
        .word   $000, $040, $043, $044, $03C, $03C, $03C, $03C

River_1_f3:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $047, $048
        .word   $000, $000, $000, $000, $047, $048, $03C, $03C
        .word   $000, $000, $047, $048, $03C, $03C, $03C, $03C

River_1_f4:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $04C, $04D
        .word   $000, $000, $000, $000, $04C, $04D, $04E, $03C
        .word   $000, $000, $04C, $04D, $04E, $03C, $03C, $03C

River_1_f5:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $052
        .word   $000, $000, $000, $000, $000, $052, $053, $054
        .word   $000, $000, $000, $052, $053, $054, $03C, $03C

River_1_f6:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $058
        .word   $000, $000, $000, $000, $000, $058, $059, $05A
        .word   $000, $000, $000, $058, $059, $05A, $03C, $03C

River_1_f7:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $05E, $05F
        .word   $000, $000, $000, $000, $05E, $05F, $060, $03C

River_1_f8:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $064, $065
        .word   $000, $000, $000, $000, $064, $065, $066, $03C

River_1_f9:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $06A
        .word   $000, $000, $000, $000, $000, $06A, $06B, $06C

River_1_f10:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $06F, $070

River_1_f11:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $074, $075

River_1_f12:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $078

River_1_f13:
        .byte   8, 4
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $07C

River_2_f0:
        .byte   8, 4
        .word   $03A, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f1:
        .byte   8, 4
        .word   $03E, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f2:
        .byte   8, 4
        .word   $041, $042, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f3:
        .byte   8, 4
        .word   $045, $046, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f4:
        .byte   8, 4
        .word   $049, $04A, $04B, $000, $000, $000, $000, $000
        .word   $04B, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f5:
        .byte   8, 4
        .word   $03C, $04F, $050, $051, $000, $000, $000, $000
        .word   $050, $051, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f6:
        .byte   8, 4
        .word   $03C, $055, $056, $057, $000, $000, $000, $000
        .word   $056, $057, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f7:
        .byte   8, 4
        .word   $03C, $03C, $05B, $05C, $05D, $000, $000, $000
        .word   $05B, $05C, $05D, $000, $000, $000, $000, $000
        .word   $05D, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f8:
        .byte   8, 4
        .word   $03C, $03C, $061, $062, $063, $000, $000, $000
        .word   $061, $062, $063, $000, $000, $000, $000, $000
        .word   $063, $000, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f9:
        .byte   8, 4
        .word   $03C, $03C, $03C, $067, $068, $069, $000, $000
        .word   $03C, $067, $068, $069, $000, $000, $000, $000
        .word   $068, $069, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f10:
        .byte   8, 4
        .word   $03C, $03C, $03C, $03C, $06D, $06E, $000, $000
        .word   $03C, $03C, $06D, $06E, $000, $000, $000, $000
        .word   $06D, $06E, $000, $000, $000, $000, $000, $000
        .word   $000, $000, $000, $000, $000, $000, $000, $000

River_2_f11:
        .byte   8, 4
        .word   $03C, $03C, $03C, $03C, $071, $072, $073, $000
        .word   $03C, $03C, $071, $072, $073, $000, $000, $000
        .word   $071, $072, $073, $000, $000, $000, $000, $000
        .word   $073, $000, $000, $000, $000, $000, $000, $000

River_2_f12:
        .byte   8, 4
        .word   $03C, $03C, $03C, $03C, $03C, $076, $077, $000
        .word   $03C, $03C, $03C, $076, $077, $000, $000, $000
        .word   $03C, $076, $077, $000, $000, $000, $000, $000
        .word   $077, $000, $000, $000, $000, $000, $000, $000

River_2_f13:
        .byte   8, 4
        .word   $03C, $03C, $03C, $03C, $03C, $079, $07A, $07B
        .word   $03C, $03C, $03C, $079, $07A, $07B, $000, $000
        .word   $03C, $079, $07A, $07B, $000, $000, $000, $000
        .word   $07A, $07B, $000, $000, $000, $000, $000, $000

River_2_f14:
        .byte   8, 4
        .word   $03C, $03C, $03C, $03C, $03C, $079, $07A, $07B
        .word   $03C, $03C, $03C, $079, $07A, $07B, $000, $000
        .word   $03C, $079, $07A, $07B, $000, $000, $000, $000
        .word   $07D, $07E, $000, $000, $000, $000, $000, $000

Hunter_0_f0:
        .byte   2, 2
        .word   $001, $002
        .word   $009, $00A

Hunter_0_f1:
        .byte   2, 2
        .word   $001, $002
        .word   $00B, $00C

Hunter_0_f3:
        .byte   2, 2
        .word   $001, $002
        .word   $00D, $00E

Hunter_1_f0:
        .byte   2, 2
        .word   $003, $004
        .word   $00F, $010

Hunter_1_f1:
        .byte   2, 2
        .word   $003, $004
        .word   $011, $010

Hunter_1_f3:
        .byte   2, 2
        .word   $003, $004
        .word   $00F, $012

Hunter_2_f0:
        .byte   2, 2
        .word   $005, $006
        .word   $013, $014

Hunter_2_f1:
        .byte   2, 2
        .word   $005, $006
        .word   $015, $014

Hunter_2_f3:
        .byte   2, 2
        .word   $005, $006
        .word   $013, $016

Hunter_3_f0:
        .byte   2, 2
        .word   $007, $008
        .word   $017, $018

Hunter_3_f1:
        .byte   2, 2
        .word   $007, $008
        .word   $019, $01A

Hunter_3_f3:
        .byte   2, 2
        .word   $007, $008
        .word   $01B, $01C

Hunter_4_f0:
        .byte   2, 2
        .word   $01D, $01E
        .word   $025, $000

Hunter_4_f1:
        .byte   2, 2
        .word   $01D, $01E
        .word   $026, $027

Hunter_4_f3:
        .byte   2, 2
        .word   $01D, $01E
        .word   $028, $029

Hunter_5_f0:
        .byte   2, 2
        .word   $01F, $020
        .word   $000, $02A

Hunter_5_f1:
        .byte   2, 2
        .word   $01F, $020
        .word   $02B, $02C

Hunter_5_f3:
        .byte   2, 2
        .word   $01F, $020
        .word   $02D, $00E

Hunter_6_f0:
        .byte   2, 2
        .word   $021, $022
        .word   $02E, $02F

Hunter_6_f1:
        .byte   2, 2
        .word   $021, $022
        .word   $030, $031

Hunter_6_f3:
        .byte   2, 2
        .word   $021, $022
        .word   $032, $033

Hunter_7_f0:
        .byte   2, 2
        .word   $023, $024
        .word   $034, $035

Hunter_7_f1:
        .byte   2, 2
        .word   $023, $024
        .word   $036, $037

Hunter_7_f3:
        .byte   2, 2
        .word   $023, $024
        .word   $038, $039

Animal_0_f0:
        .byte   1, 1
        .word   $03A

Animal_0_f1:
        .byte   1, 1
        .word   $03B

Animal_0_f2:
        .byte   1, 1
        .word   $03C

Animal_0_f3:
        .byte   1, 1
        .word   $03D

Animal_1_f0:
        .byte   1, 1
        .word   $03E

Animal_1_f1:
        .byte   1, 1
        .word   $03F

Animal_1_f2:
        .byte   1, 1
        .word   $040

Animal_1_f3:
        .byte   1, 1
        .word   $041

Animal_2_f0:
        .byte   2, 1
        .word   $043, $044

Animal_2_f1:
        .byte   2, 1
        .word   $045, $046

Animal_2_f2:
        .byte   2, 1
        .word   $047, $048

Animal_2_f3:
        .byte   2, 1
        .word   $049, $04A

Animal_3_f0:
        .byte   2, 1
        .word   $04B, $04C

Animal_3_f1:
        .byte   2, 1
        .word   $04D, $04E

Animal_3_f2:
        .byte   2, 1
        .word   $04F, $050

Animal_3_f3:
        .byte   2, 1
        .word   $051, $052

Animal_4_f0:
        .byte   2, 2
        .word   $000, $053
        .word   $059, $05A

Animal_4_f1:
        .byte   2, 2
        .word   $000, $054
        .word   $05B, $05C

Animal_4_f2:
        .byte   2, 2
        .word   $000, $055
        .word   $05D, $05E

Animal_4_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $05F, $060

Animal_5_f0:
        .byte   2, 2
        .word   $056, $000
        .word   $061, $062

Animal_5_f1:
        .byte   2, 2
        .word   $057, $000
        .word   $063, $064

Animal_5_f2:
        .byte   2, 2
        .word   $058, $000
        .word   $065, $066

Animal_5_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $067, $068

Animal_6_f0:
        .byte   2, 2
        .word   $000, $069
        .word   $06F, $070

Animal_6_f1:
        .byte   2, 2
        .word   $000, $06A
        .word   $071, $072

Animal_6_f2:
        .byte   2, 2
        .word   $000, $06B
        .word   $073, $074

Animal_6_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $075, $076

Animal_7_f0:
        .byte   2, 2
        .word   $06C, $000
        .word   $077, $078

Animal_7_f1:
        .byte   2, 2
        .word   $06D, $000
        .word   $079, $07A

Animal_7_f2:
        .byte   2, 2
        .word   $06E, $000
        .word   $07B, $07C

Animal_7_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $07D, $07E

Animal_10_f0:
        .byte   2, 1
        .word   $07F, $080

Animal_10_f1:
        .byte   2, 1
        .word   $081, $082

Animal_10_f2:
        .byte   2, 1
        .word   $083, $084

Animal_10_f3:
        .byte   2, 1
        .word   $085, $086

Animal_11_f0:
        .byte   2, 1
        .word   $087, $088

Animal_11_f1:
        .byte   2, 1
        .word   $089, $08A

Animal_11_f2:
        .byte   2, 1
        .word   $08B, $08C

Animal_11_f3:
        .byte   2, 1
        .word   $08D, $08E

Animal_8_f0:
        .byte   2, 2
        .word   $08F, $090
        .word   $09B, $09C

Animal_8_f1:
        .byte   2, 2
        .word   $091, $092
        .word   $09D, $09E

Animal_8_f2:
        .byte   2, 2
        .word   $093, $094
        .word   $09F, $0A0

Animal_8_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $0A1, $0A2

Animal_9_f0:
        .byte   2, 2
        .word   $095, $096
        .word   $0A3, $0A4

Animal_9_f1:
        .byte   2, 2
        .word   $097, $098
        .word   $0A5, $0A6

Animal_9_f2:
        .byte   2, 2
        .word   $099, $09A
        .word   $0A7, $0A8

Animal_9_f3:
        .byte   2, 2
        .word   $000, $000
        .word   $0A9, $0AA

Animal_12_f0:
        .byte   1, 1
        .word   $042

Map_0_f0:
        .byte   12, 1
        .word   $001, $002, $003, $004, $005, $006, $007, $008, $009, $00A, $00B, $00C

Map_1_f0:
        .byte   1, 1
        .word   $00D

Map_1_f1:
        .byte   1, 1
        .word   $00E

Map_1_f2:
        .byte   2, 1
        .word   $00F, $010

Map_1_f3:
        .byte   2, 1
        .word   $011, $012

Map_1_f4:
        .byte   2, 1
        .word   $013, $014

Map_1_f5:
        .byte   2, 1
        .word   $015, $016

Map_1_f6:
        .byte   2, 1
        .word   $017, $018

Map_1_f7:
        .byte   1, 1
        .word   $019

Map_1_f8:
        .byte   1, 1
        .word   $01A

Map_1_f9:
        .byte   1, 2
        .word   $01B
        .word   $01D

Map_1_f10:
        .byte   1, 2
        .word   $01C
        .word   $01E

Map_1_f11:
        .byte   2, 1
        .word   $01F, $020

Map_1_f12:
        .byte   2, 1
        .word   $021, $022

Map_1_f13:
        .byte   1, 2
        .word   $023
        .word   $024

Map_1_f14:
        .byte   1, 2
        .word   $025
        .word   $026

Map_1_f15:
        .byte   1, 1
        .word   $027

Map_1_f16:
        .byte   1, 1
        .word   $028

Map_1_f17:
        .byte   2, 1
        .word   $029, $02A

Map_1_f18:
        .byte   2, 1
        .word   $02D, $02E

Pointer_2_f0:
        .byte   1, 2
        .word   $02B
        .word   $02F

Pointer_2_f1:
        .byte   1, 2
        .word   $02C
        .word   $030

Test_0_f0:
        .byte   1, 1
        .word   $001

Test_0_f1:
        .byte   1, 1
        .word   $002

Test_0_f2:
        .byte   1, 1
        .word   $003

Test_0_f3:
        .byte   1, 1
        .word   $004

Test_0_f4:
        .byte   1, 1
        .word   $005

Test_0_f5:
        .byte   1, 1
        .word   $006

Test_0_f6:
        .byte   1, 1
        .word   $007

Test_0_f7:
        .byte   1, 1
        .word   $008

Test_0_f8:
        .byte   1, 1
        .word   $009

Test_0_f9:
        .byte   1, 1
        .word   $00A

Test_1_f0:
        .byte   1, 1
        .word   $015

Test_1_f1:
        .byte   1, 1
        .word   $016

Test_1_f2:
        .byte   4, 1
        .word   $019, $01A, $01B, $01C

Test_1_f3:
        .byte   4, 1
        .word   $020, $021, $022, $023

Test_1_f4:
        .byte   1, 1
        .word   $013

Test_1_f5:
        .byte   1, 1
        .word   $01E

Test_1_f6:
        .byte   1, 1
        .word   $017

Test_1_f7:
        .byte   1, 1
        .word   $018

Test_1_f8:
        .byte   1, 1
        .word   $012

Test_1_f9:
        .byte   1, 1
        .word   $01D

Test_1_f10:
        .byte   1, 1
        .word   $014

Test_1_f11:
        .byte   1, 1
        .word   $01F

Test_2_f0:
        .byte   8, 1
        .word   $024, $025, $026, $027, $028, $029, $02A, $02B

Test_2_f1:
        .byte   3, 1
        .word   $02C, $02D, $02E

Test_1_f12:
        .byte   1, 1
        .word   $011

Test_3_f0:
        .byte   1, 1
        .word   $037

Test_3_f1:
        .byte   1, 1
        .word   $038

Test_3_f2:
        .byte   4, 1
        .word   $03B, $03C, $03D, $03E

Test_3_f3:
        .byte   4, 1
        .word   $042, $043, $044, $045

Test_3_f4:
        .byte   1, 1
        .word   $035

Test_3_f5:
        .byte   1, 1
        .word   $040

Test_3_f6:
        .byte   1, 1
        .word   $039

Test_3_f7:
        .byte   1, 1
        .word   $03A

Test_3_f8:
        .byte   1, 1
        .word   $034

Test_3_f9:
        .byte   1, 1
        .word   $03F

Test_3_f10:
        .byte   1, 1
        .word   $036

Test_3_f11:
        .byte   1, 1
        .word   $041

Test_3_f12:
        .byte   1, 1
        .word   $033

Test_2_f2:
        .byte   4, 1
        .word   $02F, $030, $031, $032

Test_4_f0:
        .byte   10, 1
        .word   $04A, $04B, $04C, $04D, $04E, $000, $000, $000, $000, $000

Test_0_f10:
        .byte   1, 1
        .word   $00B

Test_0_f11:
        .byte   1, 1
        .word   $00C

Test_0_f12:
        .byte   1, 1
        .word   $00D

Test_0_f13:
        .byte   1, 1
        .word   $00E

Test_0_f14:
        .byte   1, 1
        .word   $00F

Test_0_f15:
        .byte   1, 1
        .word   $010

Test_0_f16:
        .byte   1, 1
        .word   $000
        ; (unreferenced)
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF

.endscope
