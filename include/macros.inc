; =============================================================================
; Macros and constants
; =============================================================================

; Bank $30-$37 stub for a library routine in bank $3B: remember which bank to
; come back to, then go through the trampoline in fixed memory.
.macro thunk target
        lda     #BANK
        sta     callerBank
        jsr     target
        rts
.endmacro

; Trampoline in fixed memory: map bank $3B at $A000, call, map the caller back.
.macro farcall target
        lda     #$3B
        sta     VT_PRGA000
        sta     bankA000
        jsr     target
        lda     callerBank
        sta     VT_PRGA000
        sta     bankA000
        rts
.endmacro

; Object list entry: sprite set, animation, frame, x, y (signed 16 bit)
.macro object set, anim, frame, xpos, ypos
        .byte   set, anim, frame, 0
        .byte   >(xpos), <(xpos), >(ypos), <(ypos)
.endmacro

; Trade record: supply index, amount, text
.macro trade item, count, text
        .byte   item, count
        .word   text
.endmacro

; Text record: label from assets.inc (bank and address), font (0 normal, 1 light)
.macro message text, font
        .word   .loword(text)
        .byte   ^text, font
.endmacro

; Dispatch entry: routine in a bank mapped at $A000
.macro entry bank, label
        .word   label
        .byte   bank, 0
.endmacro

; ---- buttons (joyPrev) --------------------------------------------------------
KEY_Y           = $80
KEY_N           = $40
KEY_SELECT      = $20
KEY_ENTER       = $10
KEY_UP          = $08
KEY_DOWN        = $04
KEY_LEFT        = $02
KEY_RIGHT       = $01

