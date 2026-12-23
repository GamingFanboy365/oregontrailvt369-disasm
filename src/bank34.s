; =============================================================================
; Bank $34: trading
; =============================================================================

.segment "BANK34"
.scope Bank34
BANK = $34

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate        ; not used in this bank
ClearTileMap:        thunk   Far_ClearTileMap        ; not used in this bank
BinToDigits:         thunk   Far_BinToDigits
DrawMoneyRight:      thunk   Far_DrawMoneyRight        ; not used in this bank
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight
DayToMonth:          thunk   Far_DayToMonth        ; not used in this bank
WrapYear:            thunk   Far_WrapYear        ; not used in this bank
InitCash:            thunk   Far_InitCash        ; not used in this bank
DrawString:          thunk   Far_DrawString        ; not used in this bank
UploadTileMap:       thunk   Far_UploadTileMap
UploadTileMap2:      thunk   Far_UploadTileMap2        ; not used in this bank
DrawText224:         thunk   Far_DrawText224
DrawStringAlt:       thunk   Far_DrawStringAlt        ; not used in this bank
UpdateHealth:        thunk   Far_UpdateHealth        ; not used in this bank
UpdateWeather:       thunk   Far_UpdateWeather        ; not used in this bank
UpdateGround:        thunk   Far_UpdateGround        ; not used in this bank
DrawTextBox:         thunk   Far_DrawTextBox        ; not used in this bank
ClampFood:           thunk   Far_ClampFood        ; not used in this bank
unused_ClampOxen:    thunk   Far_unused_ClampOxen        ; not used in this bank
ClampWheels:         thunk   Far_ClampWheels        ; not used in this bank
ClampAxles:          thunk   Far_ClampAxles        ; not used in this bank
ClampTongues:        thunk   Far_ClampTongues        ; not used in this bank
DrawBox1:            thunk   Far_DrawBox1        ; not used in this bank
DrawBox2:            thunk   Far_DrawBox2        ; not used in this bank
DrawBox3:            thunk   Far_DrawBox3        ; not used in this bank
DrawBox4:            thunk   Far_DrawBox4        ; not used in this bank
DrawBox5:            thunk   Far_DrawBox5        ; not used in this bank
DrawBox6:            thunk   Far_DrawBox6        ; not used in this bank
DrawBox7:            thunk   Far_DrawBox7        ; not used in this bank
DrawBox8:            thunk   Far_DrawBox8        ; not used in this bank
DrawBox9:            thunk   Far_DrawBox9        ; not used in this bank
DrawBox10:           thunk   Far_DrawBox10        ; not used in this bank
RemoveVictim:        thunk   Far_RemoveVictim        ; not used in this bank
DrawDateTop:         thunk   Far_DrawDateTop        ; not used in this bank
DrawDateAlt:         thunk   Far_DrawDateAlt        ; not used in this bank
DrawMoneyDot:        thunk   Far_DrawMoneyDot        ; not used in this bank
DrawMoneyQuestion:   thunk   Far_DrawMoneyQuestion        ; not used in this bank
DrawNumberLeft:      thunk   Far_DrawNumberLeft        ; not used in this bank
DrawTopTen:          thunk   Far_DrawTopTen        ; not used in this bank
EatFood:             thunk   Far_EatFood        ; not used in this bank
ComputeMilesToday:   thunk   Far_ComputeMilesToday        ; not used in this bank
DrawStatusWords:     thunk   Far_DrawStatusWords        ; not used in this bank
WaitEnterOrSelect:   thunk   Far_WaitEnterOrSelect        ; not used in this bank
DrawTravelPanel:     thunk   Far_DrawTravelPanel        ; not used in this bank
DrawGroundTop:       thunk   Far_DrawGroundTop        ; not used in this bank
DrawGroundBottom:    thunk   Far_DrawGroundBottom        ; not used in this bank
ShowScreen:          thunk   Far_ShowScreen
CheckRiverLandmark:  thunk   Far_CheckRiverLandmark        ; not used in this bank
CheckForkLandmark:   thunk   Far_CheckForkLandmark        ; not used in this bank
CheckBrokenPart:     thunk   Far_CheckBrokenPart        ; not used in this bank
ClearMsgBuf:         thunk   Far_ClearMsgBuf        ; not used in this bank
StartLeg:            thunk   Far_StartLeg        ; not used in this bank
FindLeg:             thunk   Far_FindLeg        ; not used in this bank
PickVictim:          thunk   Far_PickVictim        ; not used in this bank

; -----------------------------------------------------------------------------
; Scr_Trade - Attempt to trade.
Scr_Trade:
        lda     #$00
        sta     screenDone
        lda     #SCR_TRADE
        sta     screenId
        sta     popupOpen
        jsr     j_LoadScreen
        lda     #MSG_TRADE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawTradeSupplies
        jsr     MakeTradeOffer
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TradeObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        lda     popupOpen
        bne     @skip1
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
@skip1:
        jsr     TradeInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; TradeObjects
TradeObjects:
        lda     #<Sprites_common
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TradeObjectsList
        sta     ptr0
        lda     #>TradeObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TradeObjectsList:
        .byte   2
        object  OBJ_OFF, 0, 0, 100, 227
        object  OBJ_OFF, 0, 0, 100, 225

; -----------------------------------------------------------------------------
; DoTrade
DoTrade:
        lda     eventItem
        asl     a
        tax
        lda     oxen,x
        sec
        sbc     eventCount
        sta     oxen,x
        inx
        lda     oxen,x
        sbc     #$00
        sta     oxen,x
        lda     giveItem
        asl     a
        tax
        lda     oxen,x
        clc
        adc     giveCount
        sta     oxen,x
        inx
        lda     oxen,x
        adc     #$00
        sta     oxen,x
        ldx     brokenPart
        beq     @exit
        cpx     #$01
        beq     @join1
        cpx     #$02
        beq     @skip1
        cpx     #$03
        beq     @skip2
        cpx     #$04
        beq     @skip3
        bne     @exit
        lda     oxen
        beq     @exit
        dec     oxen
        jmp     @join1
@skip1:
        lda     wheels
        beq     @exit
        dec     wheels
        jmp     @join1
@skip2:
        lda     axles
        beq     @exit
        dec     axles
        jmp     @join1
@skip3:
        lda     tongues
        beq     @exit
        dec     tongues
@join1:
        ldx     #$00
        stx     brokenPart
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTradeSupplies
DrawTradeSupplies:
        jsr     TradeOxen
        jsr     TradeClothing
        jsr     TradeBullets
        jsr     TradeWheels
        jsr     TradeAxles
        jsr     TradeTongues
        jsr     TradeFood
        rts

; -----------------------------------------------------------------------------
; TradeOxen
TradeOxen:
        lda     oxen
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$BB
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeClothing
TradeClothing:
        lda     clothing
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$DB
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        ora     #$FF
        sta     moneyWide
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeBullets
TradeBullets:
        lda     bullets
        sta     num32
        lda     bulletsHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$FB
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeWheels
TradeWheels:
        lda     wheels
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$1B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeAxles
TradeAxles:
        lda     axles
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$3B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeTongues
TradeTongues:
        lda     tongues
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$5B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; TradeFood
TradeFood:
        lda     food
        sta     num32
        lda     foodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$7B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; RollTrade - One time in four nobody wants to trade.
RollTrade:
        lda     rng0
        and     #$03
        beq     @skip2
        lda     rng1
        and     #$0F
        cmp     #$0F
        bne     @skip1
        lda     rng3
        and     #$03
        clc
        adc     #$01
        sta     tmpA
        lda     #$0F
        sec
        sbc     tmpA
@skip1:
        sta     wagonFind
        jsr     MakeOffer
        jmp     @exit
@skip2:
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
@exit:
        rts

; What the emigrant asks for: item, count, text (bank $39).
; Item 0 oxen, 1 clothing, 2 bullets, 3 wheels, 4 axles, 5 tongues, 6 food.
WantTable:
        trade   0, 1, Bank39::WantTxt0
        trade   0, 2, Bank39::WantTxt1
        trade   1, 1, Bank39::WantTxt2
        trade   1, 2, Bank39::WantTxt3
        trade   2, 40, Bank39::WantTxt4
        trade   2, 60, Bank39::WantTxt5
        trade   3, 1, Bank39::WantTxt6
        trade   3, 2, Bank39::WantTxt7
        trade   4, 1, Bank39::WantTxt8
        trade   4, 2, Bank39::WantTxt9
        trade   5, 1, Bank39::WantTxt10
        trade   5, 2, Bank39::WantTxt11
        trade   6, 40, Bank39::WantTxt12
        trade   6, 80, Bank39::WantTxt13
        trade   6, 120, Bank39::WantTxt14

; What is offered in return, one table per entry of WantTable.
GiveTables:
        .word   GiveForOxen1
        .word   GiveForOxen2
        .word   GiveForClothing1
        .word   GiveForClothing2
        .word   GiveForBullets40
        .word   GiveForBullets60
        .word   GiveForWheels1
        .word   GiveForWheels2
        .word   GiveForAxles1
        .word   GiveForAxles2
        .word   GiveForTongues1
        .word   GiveForTongues2
        .word   GiveForFood40
        .word   GiveForFood80
        .word   GiveForFood120

GiveForOxen1:
        trade   1, 1, Bank39::TxtGiveOxen1_0
        trade   6, 20, Bank39::TxtGiveOxen1_1
        trade   6, 24, Bank39::TxtGiveOxen1_2
        trade   6, 28, Bank39::TxtGiveOxen1_3
        trade   6, 32, Bank39::TxtGiveOxen1_4
        trade   6, 36, Bank39::TxtGiveOxen1_5
        trade   6, 40, Bank39::TxtGiveOxen1_6
        trade   2, 10, Bank39::TxtGiveOxen1_7
        trade   2, 12, Bank39::TxtGiveOxen1_8
        trade   2, 14, Bank39::TxtGiveOxen1_9
        trade   2, 16, Bank39::TxtGiveOxen1_10
        trade   2, 18, Bank39::TxtGiveOxen1_11
        trade   2, 20, Bank39::TxtGiveOxen1_12
        trade   3, 1, Bank39::TxtGiveOxen1_13
        trade   4, 1, Bank39::TxtGiveOxen1_14
        trade   5, 1, Bank39::TxtGiveOxen1_15

GiveForOxen2:
        trade   1, 1, Bank39::TxtGiveOxen2_0
        trade   6, 40, Bank39::TxtGiveOxen2_1
        trade   6, 48, Bank39::TxtGiveOxen2_2
        trade   6, 56, Bank39::TxtGiveOxen2_3
        trade   6, 64, Bank39::TxtGiveOxen2_4
        trade   6, 72, Bank39::TxtGiveOxen2_5
        trade   6, 80, Bank39::TxtGiveOxen2_6
        trade   2, 20, Bank39::TxtGiveOxen2_7
        trade   2, 24, Bank39::TxtGiveOxen2_8
        trade   2, 28, Bank39::TxtGiveOxen2_9
        trade   2, 32, Bank39::TxtGiveOxen2_10
        trade   2, 36, Bank39::TxtGiveOxen2_11
        trade   2, 40, Bank39::TxtGiveOxen2_12
        trade   3, 1, Bank39::TxtGiveOxen2_13
        trade   4, 1, Bank39::TxtGiveOxen2_14
        trade   5, 1, Bank39::TxtGiveOxen2_15

GiveForClothing1:
        trade   6, 20, Bank39::TxtGiveClothing1_0
        trade   6, 24, Bank39::TxtGiveClothing1_1
        trade   6, 28, Bank39::TxtGiveClothing1_2
        trade   6, 32, Bank39::TxtGiveClothing1_3
        trade   6, 36, Bank39::TxtGiveClothing1_4
        trade   6, 40, Bank39::TxtGiveClothing1_5
        trade   2, 10, Bank39::TxtGiveClothing1_6
        trade   2, 12, Bank39::TxtGiveClothing1_7
        trade   2, 14, Bank39::TxtGiveClothing1_8
        trade   2, 16, Bank39::TxtGiveClothing1_9
        trade   2, 18, Bank39::TxtGiveClothing1_10
        trade   2, 20, Bank39::TxtGiveClothing1_11
        trade   3, 1, Bank39::TxtGiveClothing1_12
        trade   4, 1, Bank39::TxtGiveClothing1_13
        trade   5, 1, Bank39::TxtGiveClothing1_14

GiveForClothing2:
        trade   0, 1, TxtGiveClothing2_0
        trade   6, 40, TxtGiveClothing2_1
        trade   6, 48, TxtGiveClothing2_2
        trade   6, 56, TxtGiveClothing2_3
        trade   6, 64, TxtGiveClothing2_4
        trade   6, 72, TxtGiveClothing2_5
        trade   6, 80, TxtGiveClothing2_6
        trade   2, 20, TxtGiveClothing2_7
        trade   2, 24, TxtGiveClothing2_8
        trade   2, 28, TxtGiveClothing2_9
        trade   2, 32, TxtGiveClothing2_10
        trade   2, 36, TxtGiveClothing2_11
        trade   2, 40, TxtGiveClothing2_12
        trade   3, 1, TxtGiveClothing2_13
        trade   4, 1, TxtGiveClothing2_14
        trade   5, 1, TxtGiveClothing2_15

GiveForBullets40:
        trade   6, 20, TxtGiveBullets40_0

GiveForBullets60:
        trade   6, 20, TxtGiveBullets60_0
        trade   6, 24, TxtGiveBullets60_1
        trade   6, 28, TxtGiveBullets60_2

GiveForWheels1:
        trade   1, 1, TxtGiveWheels1_0
        trade   6, 20, TxtGiveWheels1_1
        trade   6, 24, TxtGiveWheels1_2
        trade   6, 28, TxtGiveWheels1_3
        trade   6, 32, TxtGiveWheels1_4
        trade   6, 36, TxtGiveWheels1_5
        trade   6, 40, TxtGiveWheels1_6
        trade   2, 10, TxtGiveWheels1_7
        trade   2, 12, TxtGiveWheels1_8
        trade   2, 14, TxtGiveWheels1_9
        trade   2, 16, TxtGiveWheels1_10
        trade   2, 18, TxtGiveWheels1_11
        trade   2, 20, TxtGiveWheels1_12
        trade   4, 1, TxtGiveWheels1_13
        trade   5, 1, TxtGiveWheels1_14

GiveForWheels2:
        trade   0, 1, TxtGiveWheels2_0
        trade   1, 1, TxtGiveWheels2_1
        trade   1, 2, TxtGiveWheels2_2
        trade   6, 40, TxtGiveWheels2_3
        trade   6, 48, TxtGiveWheels2_4
        trade   6, 56, TxtGiveWheels2_5
        trade   6, 64, TxtGiveWheels2_6
        trade   6, 72, TxtGiveWheels2_7
        trade   6, 80, TxtGiveWheels2_8
        trade   2, 20, TxtGiveWheels2_9
        trade   2, 24, TxtGiveWheels2_10
        trade   2, 28, TxtGiveWheels2_11
        trade   2, 32, TxtGiveWheels2_12
        trade   2, 36, TxtGiveWheels2_13
        trade   2, 40, TxtGiveWheels2_14
        trade   4, 1, TxtGiveWheels2_15
        trade   5, 1, TxtGiveWheels2_16

GiveForAxles1:
        trade   1, 1, TxtGiveAxles1_0
        trade   6, 20, TxtGiveAxles1_1
        trade   6, 24, TxtGiveAxles1_2
        trade   6, 28, TxtGiveAxles1_3
        trade   6, 32, TxtGiveAxles1_4
        trade   6, 36, TxtGiveAxles1_5
        trade   6, 40, TxtGiveAxles1_6
        trade   2, 10, TxtGiveAxles1_7
        trade   2, 12, TxtGiveAxles1_8
        trade   2, 14, TxtGiveAxles1_9
        trade   2, 16, TxtGiveAxles1_10
        trade   2, 18, TxtGiveAxles1_11
        trade   2, 20, TxtGiveAxles1_12
        trade   3, 1, TxtGiveAxles1_13
        trade   5, 1, TxtGiveAxles1_14

GiveForAxles2:
        trade   0, 1, TxtGiveAxles2_0
        trade   1, 1, TxtGiveAxles2_1
        trade   1, 2, TxtGiveAxles2_2
        trade   6, 40, TxtGiveAxles2_3
        trade   6, 48, TxtGiveAxles2_4
        trade   6, 56, TxtGiveAxles2_5
        trade   6, 64, TxtGiveAxles2_6
        trade   6, 72, TxtGiveAxles2_7
        trade   6, 80, TxtGiveAxles2_8
        trade   2, 20, TxtGiveAxles2_9
        trade   2, 24, TxtGiveAxles2_10
        trade   2, 28, TxtGiveAxles2_11
        trade   2, 32, TxtGiveAxles2_12
        trade   2, 36, TxtGiveAxles2_13
        trade   2, 40, TxtGiveAxles2_14
        trade   3, 1, TxtGiveAxles2_15
        trade   5, 1, TxtGiveAxles2_16

GiveForTongues1:
        trade   1, 1, TxtGiveTongues1_0
        trade   6, 20, TxtGiveTongues1_1
        trade   6, 24, TxtGiveTongues1_2
        trade   6, 28, TxtGiveTongues1_3
        trade   6, 32, TxtGiveTongues1_4
        trade   6, 36, TxtGiveTongues1_5
        trade   6, 40, TxtGiveTongues1_6
        trade   2, 10, TxtGiveTongues1_7
        trade   2, 12, TxtGiveTongues1_8
        trade   2, 14, TxtGiveTongues1_9
        trade   2, 16, TxtGiveTongues1_10
        trade   2, 18, TxtGiveTongues1_11
        trade   2, 20, TxtGiveTongues1_12
        trade   3, 1, TxtGiveTongues1_13
        trade   4, 1, TxtGiveTongues1_14

GiveForTongues2:
        trade   0, 1, TxtGiveTongues2_0
        trade   1, 1, TxtGiveTongues2_1
        trade   1, 2, TxtGiveTongues2_2
        trade   6, 40, TxtGiveTongues2_3
        trade   6, 48, TxtGiveTongues2_4
        trade   6, 56, TxtGiveTongues2_5
        trade   6, 64, TxtGiveTongues2_6
        trade   6, 72, TxtGiveTongues2_7
        trade   6, 80, TxtGiveTongues2_8
        trade   2, 20, TxtGiveTongues2_9
        trade   2, 24, TxtGiveTongues2_10
        trade   2, 28, TxtGiveTongues2_11
        trade   2, 32, TxtGiveTongues2_12
        trade   2, 36, TxtGiveTongues2_13
        trade   2, 40, TxtGiveTongues2_14
        trade   3, 1, TxtGiveTongues2_15
        trade   4, 1, TxtGiveTongues2_16

GiveForFood40:
        trade   2, 10, TxtGiveFood40_0
        trade   2, 12, TxtGiveFood40_1
        trade   2, 14, TxtGiveFood40_2
        trade   2, 16, TxtGiveFood40_3
        trade   2, 18, TxtGiveFood40_4
        trade   2, 20, TxtGiveFood40_5

GiveForFood80:
        trade   1, 1, TxtGiveFood80_0
        trade   2, 20, TxtGiveFood80_1
        trade   2, 24, TxtGiveFood80_2
        trade   2, 28, TxtGiveFood80_3
        trade   2, 32, TxtGiveFood80_4
        trade   2, 36, TxtGiveFood80_5
        trade   2, 40, TxtGiveFood80_6
        trade   3, 1, TxtGiveFood80_7
        trade   4, 1, TxtGiveFood80_8
        trade   5, 1, TxtGiveFood80_9

GiveForFood120:
        trade   0, 1, TxtGiveFood120_0
        trade   1, 1, TxtGiveFood120_1
        trade   1, 2, TxtGiveFood120_2
        trade   2, 30, TxtGiveFood120_3
        trade   2, 36, TxtGiveFood120_4
        trade   2, 42, TxtGiveFood120_5
        trade   2, 48, TxtGiveFood120_6
        trade   2, 54, TxtGiveFood120_7
        trade   2, 60, TxtGiveFood120_8
        trade   3, 1, TxtGiveFood120_9
        trade   3, 2, TxtGiveFood120_10
        trade   4, 1, TxtGiveFood120_11
        trade   4, 2, TxtGiveFood120_12

GiveTxt0:
        .byte   $05, $01, "c", $B6, $05, $02, "}", $B6

TxtGiveClothing2_0:
        .byte   "1 ox.             "

GiveTxt1:
        .byte   "        "

TxtGiveClothing2_1:
        .byte   "40 pounds of food."

GiveTxt2:
        .byte   "        "

TxtGiveClothing2_2:
        .byte   "48 pounds of food."

GiveTxt3:
        .byte   "        "

TxtGiveClothing2_3:
        .byte   "56 pounds of food."

GiveTxt4:
        .byte   "        "

TxtGiveClothing2_4:
        .byte   "64 pounds of food."

GiveTxt5:
        .byte   "        "

TxtGiveClothing2_5:
        .byte   "72 pounds of food."

GiveTxt6:
        .byte   "        "

TxtGiveClothing2_6:
        .byte   "80 pounds of food."

GiveTxt7:
        .byte   "        "

TxtGiveClothing2_7:
        .byte   "20 bullets.       "

GiveTxt8:
        .byte   "        "

TxtGiveClothing2_8:
        .byte   "24 bullets.       "

GiveTxt9:
        .byte   "        "

TxtGiveClothing2_9:
        .byte   "28 bullets.       "

GiveTxt10:
        .byte   "        "

TxtGiveClothing2_10:
        .byte   "32 bullets.       "

GiveTxt11:
        .byte   "        "

TxtGiveClothing2_11:
        .byte   "36 bullets.       "

GiveTxt12:
        .byte   "        "

TxtGiveClothing2_12:
        .byte   "40 bullets.       "

GiveTxt13:
        .byte   "        "

TxtGiveClothing2_13:
        .byte   "1 wagon wheel.    "

GiveTxt14:
        .byte   "        "

TxtGiveClothing2_14:
        .byte   "1 wagon axle.     "

GiveTxt15:
        .byte   "        "

TxtGiveClothing2_15:
        .byte   "1 wagon tongue.   "

GiveTxt16:
        .byte   "        "

TxtGiveBullets40_0:
        .byte   "20 pounds of food."

GiveTxt17:
        .byte   "        "

TxtGiveBullets60_0:
        .byte   "20 pounds of food."

GiveTxt18:
        .byte   "        "

TxtGiveBullets60_1:
        .byte   "24 pounds of food."

GiveTxt19:
        .byte   "        "

TxtGiveBullets60_2:
        .byte   "28 pounds of food."

GiveTxt20:
        .byte   "        "

TxtGiveWheels1_0:
        .byte   "1 set of clothing."

GiveTxt21:
        .byte   "        "

TxtGiveWheels1_1:
        .byte   "20 pounds of food."

GiveTxt22:
        .byte   "        "

TxtGiveWheels1_2:
        .byte   "24 pounds of food."

GiveTxt23:
        .byte   "        "

TxtGiveWheels1_3:
        .byte   "28 pounds of food."

GiveTxt24:
        .byte   "        "

TxtGiveWheels1_4:
        .byte   "32 pounds of food."

GiveTxt25:
        .byte   "        "

TxtGiveWheels1_5:
        .byte   "36 pounds of food."

GiveTxt26:
        .byte   "        "

TxtGiveWheels1_6:
        .byte   "40 pounds of food."

GiveTxt27:
        .byte   "        "

TxtGiveWheels1_7:
        .byte   "10 bullets.       "

GiveTxt28:
        .byte   "        "

TxtGiveWheels1_8:
        .byte   "12 bullets.       "

GiveTxt29:
        .byte   "        "

TxtGiveWheels1_9:
        .byte   "14 bullets.       "

GiveTxt30:
        .byte   "        "

TxtGiveWheels1_10:
        .byte   "16 bullets.       "

GiveTxt31:
        .byte   "        "

TxtGiveWheels1_11:
        .byte   "18 bullets.       "

GiveTxt32:
        .byte   "        "

TxtGiveWheels1_12:
        .byte   "20 bullets.       "

GiveTxt33:
        .byte   "        "

TxtGiveWheels1_13:
        .byte   "1 wagon axle.     "

GiveTxt34:
        .byte   "        "

TxtGiveWheels1_14:
        .byte   "1 wagon tongue.   "

GiveTxt35:
        .byte   "        "

TxtGiveWheels2_0:
        .byte   "1 ox.             "

GiveTxt36:
        .byte   "        "

TxtGiveWheels2_1:
        .byte   "1 set of clothing."

GiveTxt37:
        .byte   "        "

TxtGiveWheels2_2:
        .byte   "2 sets of clothing"

GiveTxt38:
        .byte   ".       "

TxtGiveWheels2_3:
        .byte   "40 pounds of food."

GiveTxt39:
        .byte   "        "

TxtGiveWheels2_4:
        .byte   "48 pounds of food."

GiveTxt40:
        .byte   "        "

TxtGiveWheels2_5:
        .byte   "56 pounds of food."

GiveTxt41:
        .byte   "        "

TxtGiveWheels2_6:
        .byte   "64 pounds of food."

GiveTxt42:
        .byte   "        "

TxtGiveWheels2_7:
        .byte   "72 pounds of food."

GiveTxt43:
        .byte   "        "

TxtGiveWheels2_8:
        .byte   "80 pounds of food."

GiveTxt44:
        .byte   "        "

TxtGiveWheels2_9:
        .byte   "20 bullets.       "

GiveTxt45:
        .byte   "        "

TxtGiveWheels2_10:
        .byte   "24 bullets.       "

GiveTxt46:
        .byte   "        "

TxtGiveWheels2_11:
        .byte   "28 bullets.       "

GiveTxt47:
        .byte   "        "

TxtGiveWheels2_12:
        .byte   "32 bullets.       "

GiveTxt48:
        .byte   "        "

TxtGiveWheels2_13:
        .byte   "36 bullets.       "

GiveTxt49:
        .byte   "        "

TxtGiveWheels2_14:
        .byte   "40 bullets.       "

GiveTxt50:
        .byte   "        "

TxtGiveWheels2_15:
        .byte   "1 wagon axle.     "

GiveTxt51:
        .byte   "        "

TxtGiveWheels2_16:
        .byte   "1 wagon tongue.   "

GiveTxt52:
        .byte   "        "

TxtGiveAxles1_0:
        .byte   "1 set of clothing."

GiveTxt53:
        .byte   "        "

TxtGiveAxles1_1:
        .byte   "20 pounds of food."

GiveTxt54:
        .byte   "        "

TxtGiveAxles1_2:
        .byte   "24 pounds of food."

GiveTxt55:
        .byte   "        "

TxtGiveAxles1_3:
        .byte   "28 pounds of food."

GiveTxt56:
        .byte   "        "

TxtGiveAxles1_4:
        .byte   "32 pounds of food."

GiveTxt57:
        .byte   "        "

TxtGiveAxles1_5:
        .byte   "36 pounds of food."

GiveTxt58:
        .byte   "        "

TxtGiveAxles1_6:
        .byte   "40 pounds of food."

GiveTxt59:
        .byte   "        "

TxtGiveAxles1_7:
        .byte   "10 bullets.       "

GiveTxt60:
        .byte   "        "

TxtGiveAxles1_8:
        .byte   "12 bullets.       "

GiveTxt61:
        .byte   "        "

TxtGiveAxles1_9:
        .byte   "14 bullets.       "

GiveTxt62:
        .byte   "        "

TxtGiveAxles1_10:
        .byte   "16 bullets.       "

GiveTxt63:
        .byte   "        "

TxtGiveAxles1_11:
        .byte   "18 bullets.       "

GiveTxt64:
        .byte   "        "

TxtGiveAxles1_12:
        .byte   "20 bullets.       "

GiveTxt65:
        .byte   "        "

TxtGiveAxles1_13:
        .byte   "1 wagon wheel.    "

GiveTxt66:
        .byte   "        "

TxtGiveAxles1_14:
        .byte   "1 wagon tongue.   "

GiveTxt67:
        .byte   "        "

TxtGiveAxles2_0:
        .byte   "1 ox.             "

GiveTxt68:
        .byte   "        "

TxtGiveAxles2_1:
        .byte   "1 set of clothing."

GiveTxt69:
        .byte   "        "

TxtGiveAxles2_2:
        .byte   "2 sets of clothing"

GiveTxt70:
        .byte   ".       "

TxtGiveAxles2_3:
        .byte   "40 pounds of food."

GiveTxt71:
        .byte   "        "

TxtGiveAxles2_4:
        .byte   "48 pounds of food."

GiveTxt72:
        .byte   "        "

TxtGiveAxles2_5:
        .byte   "56 pounds of food."

GiveTxt73:
        .byte   "        "

TxtGiveAxles2_6:
        .byte   "64 pounds of food."

GiveTxt74:
        .byte   "        "

TxtGiveAxles2_7:
        .byte   "72 pounds of food."

GiveTxt75:
        .byte   "        "

TxtGiveAxles2_8:
        .byte   "80 pounds of food."

GiveTxt76:
        .byte   "        "

TxtGiveAxles2_9:
        .byte   "20 bullets.       "

GiveTxt77:
        .byte   "        "

TxtGiveAxles2_10:
        .byte   "24 bullets.       "

GiveTxt78:
        .byte   "        "

TxtGiveAxles2_11:
        .byte   "28 bullets.       "

GiveTxt79:
        .byte   "        "

TxtGiveAxles2_12:
        .byte   "32 bullets.       "

GiveTxt80:
        .byte   "        "

TxtGiveAxles2_13:
        .byte   "36 bullets.       "

GiveTxt81:
        .byte   "        "

TxtGiveAxles2_14:
        .byte   "40 bullets.       "

GiveTxt82:
        .byte   "        "

TxtGiveAxles2_15:
        .byte   "1 wagon Wheel.    "

GiveTxt83:
        .byte   "        "

TxtGiveAxles2_16:
        .byte   "1 wagon tongue.   "

GiveTxt84:
        .byte   "        "

TxtGiveTongues1_0:
        .byte   "1 set of clothing."

GiveTxt85:
        .byte   "        "

TxtGiveTongues1_1:
        .byte   "20 pounds of food."

GiveTxt86:
        .byte   "        "

TxtGiveTongues1_2:
        .byte   "24 pounds of food."

GiveTxt87:
        .byte   "        "

TxtGiveTongues1_3:
        .byte   "28 pounds of food."

GiveTxt88:
        .byte   "        "

TxtGiveTongues1_4:
        .byte   "32 pounds of food."

GiveTxt89:
        .byte   "        "

TxtGiveTongues1_5:
        .byte   "36 pounds of food."

GiveTxt90:
        .byte   "        "

TxtGiveTongues1_6:
        .byte   "40 pounds of food."

GiveTxt91:
        .byte   "        "

TxtGiveTongues1_7:
        .byte   "10 bullets.       "

GiveTxt92:
        .byte   "        "

TxtGiveTongues1_8:
        .byte   "12 bullets.       "

GiveTxt93:
        .byte   "        "

TxtGiveTongues1_9:
        .byte   "14 bullets.       "

GiveTxt94:
        .byte   "        "

TxtGiveTongues1_10:
        .byte   "16 bullets.       "

GiveTxt95:
        .byte   "        "

TxtGiveTongues1_11:
        .byte   "18 bullets.       "

GiveTxt96:
        .byte   "        "

TxtGiveTongues1_12:
        .byte   "20 bullets.       "

GiveTxt97:
        .byte   "        "

TxtGiveTongues1_13:
        .byte   "1 wagon wheel.    "

GiveTxt98:
        .byte   "        "

TxtGiveTongues1_14:
        .byte   "1 wagon Axle.     "

GiveTxt99:
        .byte   "        "

TxtGiveTongues2_0:
        .byte   "1 ox.             "

GiveTxt100:
        .byte   "        "

TxtGiveTongues2_1:
        .byte   "1 set of clothing."

GiveTxt101:
        .byte   "        "

TxtGiveTongues2_2:
        .byte   "2 sets of clothing"

GiveTxt102:
        .byte   ".       "

TxtGiveTongues2_3:
        .byte   "40 pounds of food."

GiveTxt103:
        .byte   "        "

TxtGiveTongues2_4:
        .byte   "48 pounds of food."

GiveTxt104:
        .byte   "        "

TxtGiveTongues2_5:
        .byte   "56 pounds of food."

GiveTxt105:
        .byte   "        "

TxtGiveTongues2_6:
        .byte   "64 pounds of food."

GiveTxt106:
        .byte   "        "

TxtGiveTongues2_7:
        .byte   "72 pounds of food."

GiveTxt107:
        .byte   "        "

TxtGiveTongues2_8:
        .byte   "80 pounds of food."

GiveTxt108:
        .byte   "        "

TxtGiveTongues2_9:
        .byte   "20 bullets.       "

GiveTxt109:
        .byte   "        "

TxtGiveTongues2_10:
        .byte   "24 bullets.       "

GiveTxt110:
        .byte   "        "

TxtGiveTongues2_11:
        .byte   "28 bullets.       "

GiveTxt111:
        .byte   "        "

TxtGiveTongues2_12:
        .byte   "32 bullets.       "

GiveTxt112:
        .byte   "        "

TxtGiveTongues2_13:
        .byte   "36 bullets.       "

GiveTxt113:
        .byte   "        "

TxtGiveTongues2_14:
        .byte   "40 bullets.       "

GiveTxt114:
        .byte   "        "

TxtGiveTongues2_15:
        .byte   "1 wagon Wheel.    "

GiveTxt115:
        .byte   "        "

TxtGiveTongues2_16:
        .byte   "1 wagon Axle.     "

GiveTxt116:
        .byte   "        "

TxtGiveFood40_0:
        .byte   "10 bullets.       "

GiveTxt117:
        .byte   "        "

TxtGiveFood40_1:
        .byte   "12 bullets.       "

GiveTxt118:
        .byte   "        "

TxtGiveFood40_2:
        .byte   "14 bullets.       "

GiveTxt119:
        .byte   "        "

TxtGiveFood40_3:
        .byte   "16 bullets.       "

GiveTxt120:
        .byte   "        "

TxtGiveFood40_4:
        .byte   "18 bullets.       "

GiveTxt121:
        .byte   "        "

TxtGiveFood40_5:
        .byte   "20 bullets.       "

GiveTxt122:
        .byte   "        "

TxtGiveFood80_0:
        .byte   "1 set of clothing."

GiveTxt123:
        .byte   "        "

TxtGiveFood80_1:
        .byte   "20 bullets.       "

GiveTxt124:
        .byte   "        "

TxtGiveFood80_2:
        .byte   "24 bullets.       "

GiveTxt125:
        .byte   "        "

TxtGiveFood80_3:
        .byte   "28 bullets.       "

GiveTxt126:
        .byte   "        "

TxtGiveFood80_4:
        .byte   "32 bullets.       "

GiveTxt127:
        .byte   "        "

TxtGiveFood80_5:
        .byte   "36 bullets.       "

GiveTxt128:
        .byte   "        "

TxtGiveFood80_6:
        .byte   "40 bullets.       "

GiveTxt129:
        .byte   "        "

TxtGiveFood80_7:
        .byte   "1 wagon wheel.    "

GiveTxt130:
        .byte   "        "

TxtGiveFood80_8:
        .byte   "1 wagon axle.     "

GiveTxt131:
        .byte   "        "

TxtGiveFood80_9:
        .byte   "1 wagon tongue.   "

GiveTxt132:
        .byte   "        "

TxtGiveFood120_0:
        .byte   "1 ox.             "

GiveTxt133:
        .byte   "        "

TxtGiveFood120_1:
        .byte   "1 set of clothing."

GiveTxt134:
        .byte   "        "

TxtGiveFood120_2:
        .byte   "2 sets of clothing"

GiveTxt135:
        .byte   ".       "

TxtGiveFood120_3:
        .byte   "30 bullets.       "

GiveTxt136:
        .byte   "        "

TxtGiveFood120_4:
        .byte   "36 bullets.       "

GiveTxt137:
        .byte   "        "

TxtGiveFood120_5:
        .byte   "42 bullets.       "

GiveTxt138:
        .byte   "        "

TxtGiveFood120_6:
        .byte   "48 bullets.       "

GiveTxt139:
        .byte   "        "

TxtGiveFood120_7:
        .byte   "54 bullets.       "

GiveTxt140:
        .byte   "        "

TxtGiveFood120_8:
        .byte   "60 bullets.       "

GiveTxt141:
        .byte   "        "

TxtGiveFood120_9:
        .byte   "1 wagon wheel.    "

GiveTxt142:
        .byte   "        "

TxtGiveFood120_10:
        .byte   "2 wagon wheels.   "

GiveTxt143:
        .byte   "        "

TxtGiveFood120_11:
        .byte   "1 wagon Axle.     "

GiveTxt144:
        .byte   "        "

TxtGiveFood120_12:
        .byte   "2 wagon Axles.    "

GiveTxt145:
        .byte   "        1 wagon Tongue.   "

GiveTxt146:
        .byte   "        2 wagon Tongues.  "
        .byte   "        "

; -----------------------------------------------------------------------------
; MakeOffer
MakeOffer:
        jsr     PickWant
        lda     eventItem
        asl     a
        tax
        lda     oxen,x
        sec
        sbc     eventCount
        inx
        lda     oxen,x
        sbc     #$00
        bcs     @join1
        beq     @join1
        jsr     ComposeRefusal
        jmp     @skip1
@join1:
        jsr     ComposeOffer
        lda     #$00
        sta     popupOpen
        sta     objects
@skip1:
        jsr     DrawOffer
        rts

; -----------------------------------------------------------------------------
; LoadOfferNoGoods - "You don't have this."
LoadOfferNoGoods:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::TxtOfferNoGoods
        sta     ptr1
        lda     #>Bank39::TxtOfferNoGoods
        sta     ptr1Hi
        ldy     #$00
@loop1:
        lda     (ptr1),y
        sta     bgPalBuf,y
        iny
        cpy     #$E0
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; LoadOfferText
LoadOfferText:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::TxtOffer
        sta     ptr1
        lda     #>Bank39::TxtOffer
        sta     ptr1Hi
        ldy     #$00
@loop1:
        lda     (ptr1),y
        sta     bgPalBuf,y
        iny
        cpy     #$E0
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; ComposeOffer
ComposeOffer:
        jsr     LoadOfferText
        ldx     #$27
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     bgPalBuf,x
        inx
        iny
        cpy     #$1A
        bcc     @loop1
        jsr     PickGive
        ldx     #$61
        ldy     #$00
@loop2:
        lda     (sprPalPtr),y
        sta     bgPalBuf,x
        inx
        iny
        cpy     #$1A
        bcc     @loop2
        rts

; -----------------------------------------------------------------------------
; PickWant - What the emigrant wants.
PickWant:
        lda     wagonFind
        asl     a
        asl     a
        tax
        lda     WantTable,x
        sta     eventItem
        inx
        lda     WantTable,x
        sta     eventCount
        inx
        lda     WantTable,x
        sta     ptr0
        inx
        lda     WantTable,x
        sta     ptr0Hi
        rts

; -----------------------------------------------------------------------------
; ComposeRefusal
ComposeRefusal:
        jsr     LoadOfferNoGoods
        ldx     #$67
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     bgPalBuf,x
        inx
        iny
        cpy     #$1A
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawOffer
DrawOffer:
        lda     #$00
        sta     textPtr
        sta     textPtr2
        lda     #$04
        sta     textPtrHi
        sta     textPtr2Hi
        lda     #$C0
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawText224
        rts

; -----------------------------------------------------------------------------
; TradeInput
TradeInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_Y
        bne     @skip2
        jsr     DoTrade
        lda     #$01
        bne     @skip3
@skip2:
        cmp     #KEY_N
        bne     @skip4
        lda     #$02
@skip3:
        sta     obj1Frame
        lda     #$00
        sta     obj1Sprite
        lda     obj0X
        clc
        adc     #$08
        sta     obj0X
        lda     popupOpen
        bne     @exit
        jsr     j_UpdateSprites
        jmp     @skip5
@skip4:
        cmp     #KEY_ENTER
        bne     @exit
        lda     popupOpen
        beq     @exit
@skip5:
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        lda     #$01
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; PickGive - What the emigrant gives, through TradeGiveJump.
PickGive:
        lda     wagonFind
        asl     a
        tay
        tax
        lda     GiveTables,x
        sta     ptr1
        inx
        lda     GiveTables,x
        sta     ptr1Hi
        lda     TradeGiveJump,y
        sta     ptr2
        iny
        lda     TradeGiveJump,y
        sta     ptr2Hi
        jmp     (ptr2)

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts2
unused_rts2:
        rts

; <<<< end of unused code

; Handler that rolls the entry of GiveTables.
TradeGiveJump:
        .word   Give_16
        .word   Give_16
        .word   Give_Rare4
        .word   Give_16
        .word   Give_1
        .word   Give_Rare2
        .word   Give_Rare4
        .word   Give_17
        .word   Give_Rare4
        .word   Give_17
        .word   Give_Rare4
        .word   Give_17
        .word   Give_6
        .word   Give_10
        .word   Give_Rare4

; -----------------------------------------------------------------------------
; Give_16
Give_16:
        lda     rng2
        and     #$0F
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_Rare4
Give_Rare4:
        lda     rng2
        and     #$0F
        cmp     #$0F
        bne     @skip1
        lda     rng3
        and     #$03
        clc
        adc     #$01
        sta     tmpA
        lda     #$0F
        sec
        sbc     tmpA
@skip1:
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_1
Give_1:
        ldy     #$00
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_Rare2
Give_Rare2:
        lda     rng2
        and     #$03
        cmp     #$03
        bne     @skip1
        lda     rng3
        and     #$01
        clc
        adc     #$01
        sta     tmpA
        lda     #$03
        sec
        sbc     tmpA
@skip1:
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_17
Give_17:
        lda     rng2
        and     #$1F
        cmp     #$11
        bcc     @skip1
        sec
        sbc     #$0F
@skip1:
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_6
Give_6:
        lda     rng2
        and     #$07
        cmp     #$06
        bcc     @skip1
        sec
        sbc     #$02
@skip1:
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; -----------------------------------------------------------------------------
; Give_10
Give_10:
        lda     rng2
        and     #$0F
        cmp     #$0A
        bcc     @skip1
        sec
        sbc     #$06
@skip1:
        asl     a
        asl     a
        tay
        lda     (ptr1),y
        sta     giveItem
        iny
        lda     (ptr1),y
        sta     giveCount
        iny
        lda     (ptr1),y
        sta     sprPalPtr
        iny
        lda     (ptr1),y
        sta     sprPalPtrHi
        rts

; When a part is needed: lists of what may be asked for it, by brokenPart.
PartWantTables:
        .word   PartWant0
        .word   PartWant0
        .word   PartWant2
        .word   PartWant3
        .word   PartWant4

; The part offered, by brokenPart.
PartGiveTable:
        trade   0, 1, Bank39::WantTxt0
        trade   0, 1, Bank39::WantTxt0
        trade   3, 1, Bank39::WantTxt6
        trade   4, 1, Bank39::WantTxt8
        trade   5, 1, Bank39::WantTxt10

; -----------------------------------------------------------------------------
; PickPartOffer - Offer the part the player needs to go on.
PickPartOffer:
        lda     brokenPart
        asl     a
        tax
        lda     PartWantTables,x
        sta     tradePtr
        lda     PartWantTables+1,x
        sta     tradePtrHi
        lda     #$00
        sta     tradeTry
@loop1:
        lda     tradeTry
        asl     a
        asl     a
        tay
        lda     (tradePtr),y
        sta     eventItem
        iny
        lda     (tradePtr),y
        sta     eventCount
        iny
        lda     (tradePtr),y
        sta     tmp2E
        iny
        lda     (tradePtr),y
        sta     tmp2F
        lda     eventItem
        asl     a
        tax
        lda     oxen,x
        sec
        sbc     eventCount
        inx
        lda     oxen,x
        sbc     #$00
        bcs     @join1
        beq     @join1
        inc     tradeTry
        lda     tradeTry
        cmp     #$06
        bcc     @loop1
        bcs     @exit
@join1:
        lda     tmp2E
        sta     ptr0
        lda     tmp2F
        sta     ptr0Hi
        lda     brokenPart
        asl     a
        asl     a
        tay
        lda     PartGiveTable,y
        sta     giveItem
        iny
        lda     PartGiveTable,y
        sta     giveCount
        iny
        lda     PartGiveTable,y
        sta     sprPalPtr
        iny
        lda     PartGiveTable,y
        sta     sprPalPtrHi
@exit:
        rts

; -----------------------------------------------------------------------------
; MakeTradeOffer
MakeTradeOffer:
        lda     brokenPart
        beq     @join1
        jsr     PickPartOffer
        lda     tradeTry
        cmp     #$06
        bcs     @join1
        jsr     ComposePartOffer
        lda     #$00
        sta     popupOpen
        sta     objects
        jsr     DrawOffer
        jmp     @exit
@join1:
        jsr     RollTrade
@exit:
        rts

; -----------------------------------------------------------------------------
; ComposePartOffer
ComposePartOffer:
        jsr     LoadOfferText
        ldx     #$27
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     bgPalBuf,x
        inx
        iny
        cpy     #$1A
        bcc     @loop1
        ldx     #$61
        ldy     #$00
@loop2:
        lda     (sprPalPtr),y
        sta     bgPalBuf,x
        inx
        iny
        cpy     #$1A
        bcc     @loop2
        rts

PartWant0:
        trade   1, 3, PartWantTxt0
        trade   6, 150, PartWantTxt1
        trade   2, 250, PartWantTxt2
        trade   3, 2, PartWantTxt3
        trade   4, 2, PartWantTxt4
        trade   5, 2, PartWantTxt5

PartWant2:
        trade   1, 2, PartWantTxt6
        trade   6, 80, PartWantTxt7
        trade   2, 130, PartWantTxt8
        trade   4, 2, PartWantTxt9
        trade   5, 2, PartWantTxt10
        trade   0, 1, PartWantTxt11

PartWant3:
        trade   1, 2, PartWantTxt12
        trade   6, 80, PartWantTxt13
        trade   2, 130, PartWantTxt14
        trade   3, 2, PartWantTxt15
        trade   5, 2, PartWantTxt16
        trade   0, 1, PartWantTxt17

PartWant4:
        trade   1, 2, PartWantTxt18
        trade   6, 80, PartWantTxt19
        trade   2, 130, PartWantTxt20
        trade   3, 2, PartWantTxt21
        trade   4, 2, PartWantTxt22
        trade   0, 1, PartWantTxt23

PartWantTxt0:
        .byte   "3 sets of clothing.       "

PartWantTxt1:
        .byte   "150 pounds of food.       "

PartWantTxt2:
        .byte   "250 bullets.              "

PartWantTxt3:
        .byte   "2 wagon wheels.           "

PartWantTxt4:
        .byte   "2 wagon axles.            "

PartWantTxt5:
        .byte   "2 wagon tongues.          "

PartWantTxt6:
        .byte   "2 sets of clothing.       "

PartWantTxt7:
        .byte   "80 pounds of food.        "

PartWantTxt8:
        .byte   "130 bullets.              "

PartWantTxt9:
        .byte   "2 wagon axles.            "

PartWantTxt10:
        .byte   "2 wagon tongues.          "

PartWantTxt11:
        .byte   "1 ox.                     "

PartWantTxt12:
        .byte   "2 sets of clothing.       "

PartWantTxt13:
        .byte   "80 pounds of food.        "

PartWantTxt14:
        .byte   "130 bullets.              "

PartWantTxt15:
        .byte   "2 wagon wheels.           "

PartWantTxt16:
        .byte   "2 wagon tongues.          "

PartWantTxt17:
        .byte   "1 ox.                     "

PartWantTxt18:
        .byte   "2 sets of clothing.       "

PartWantTxt19:
        .byte   "80 pounds of food.        "

PartWantTxt20:
        .byte   "130 bullets.              "

PartWantTxt21:
        .byte   "2 wagon wheels.           "

PartWantTxt22:
        .byte   "2 wagon axles.            "

PartWantTxt23:
        .byte   "1 ox.                     "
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
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

.endscope
