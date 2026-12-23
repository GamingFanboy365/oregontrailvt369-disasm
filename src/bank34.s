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
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TradeObjects_list
        sta     ptr0
        lda     #>TradeObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TradeObjects_list:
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
        .word   Give_00_list
        .word   Give_01_list
        .word   Give_02_list
        .word   Give_03_list
        .word   Give_04_list
        .word   Give_05_list
        .word   Give_06_list
        .word   Give_07_list
        .word   Give_08_list
        .word   Give_09_list
        .word   Give_10_list
        .word   Give_11_list
        .word   Give_12_list
        .word   Give_13_list
        .word   Give_14_list

Give_00_list:
        trade   1, 1, Bank39::TradeTxt_9A1D
        trade   6, 20, Bank39::TradeTxt_9A37
        trade   6, 24, Bank39::TradeTxt_9A51
        trade   6, 28, Bank39::TradeTxt_9A6B
        trade   6, 32, Bank39::TradeTxt_9A85
        trade   6, 36, Bank39::TradeTxt_9A9F
        trade   6, 40, Bank39::TradeTxt_9AB9
        trade   2, 10, Bank39::TradeTxt_9AD3
        trade   2, 12, Bank39::TradeTxt_9AED
        trade   2, 14, Bank39::TradeTxt_9B07
        trade   2, 16, Bank39::TradeTxt_9B21
        trade   2, 18, Bank39::TradeTxt_9B3B
        trade   2, 20, Bank39::TradeTxt_9B55
        trade   3, 1, Bank39::TradeTxt_9B6F
        trade   4, 1, Bank39::TradeTxt_9B89
        trade   5, 1, Bank39::TradeTxt_9BA3

Give_01_list:
        trade   1, 1, Bank39::TradeTxt_9BBD
        trade   6, 40, Bank39::TradeTxt_9BD7
        trade   6, 48, Bank39::TradeTxt_9BF1
        trade   6, 56, Bank39::TradeTxt_9C0B
        trade   6, 64, Bank39::TradeTxt_9C25
        trade   6, 72, Bank39::TradeTxt_9C3F
        trade   6, 80, Bank39::TradeTxt_9C59
        trade   2, 20, Bank39::TradeTxt_9C73
        trade   2, 24, Bank39::TradeTxt_9C8D
        trade   2, 28, Bank39::TradeTxt_9CA7
        trade   2, 32, Bank39::TradeTxt_9CC1
        trade   2, 36, Bank39::TradeTxt_9CDB
        trade   2, 40, Bank39::TradeTxt_9CF5
        trade   3, 1, Bank39::TradeTxt_9D0F
        trade   4, 1, Bank39::TradeTxt_9D29
        trade   5, 1, Bank39::TradeTxt_9D43

Give_02_list:
        trade   6, 20, Bank39::TradeTxt_9D5D
        trade   6, 24, Bank39::TradeTxt_9D77
        trade   6, 28, Bank39::TradeTxt_9D91
        trade   6, 32, Bank39::TradeTxt_9DAB
        trade   6, 36, Bank39::TradeTxt_9DC5
        trade   6, 40, Bank39::TradeTxt_9DDF
        trade   2, 10, Bank39::TradeTxt_9DF9
        trade   2, 12, Bank39::TradeTxt_9E13
        trade   2, 14, Bank39::TradeTxt_9E2D
        trade   2, 16, Bank39::TradeTxt_9E47
        trade   2, 18, Bank39::TradeTxt_9E61
        trade   2, 20, Bank39::TradeTxt_9E7B
        trade   3, 1, Bank39::TradeTxt_9E95
        trade   4, 1, Bank39::TradeTxt_9EAF
        trade   5, 1, Bank39::TradeTxt_9EC9

Give_03_list:
        trade   0, 1, TradeTxt_A7A9
        trade   6, 40, TradeTxt_A7C3
        trade   6, 48, TradeTxt_A7DD
        trade   6, 56, TradeTxt_A7F7
        trade   6, 64, TradeTxt_A811
        trade   6, 72, TradeTxt_A82B
        trade   6, 80, TradeTxt_A845
        trade   2, 20, TradeTxt_A85F
        trade   2, 24, TradeTxt_A879
        trade   2, 28, TradeTxt_A893
        trade   2, 32, TradeTxt_A8AD
        trade   2, 36, TradeTxt_A8C7
        trade   2, 40, TradeTxt_A8E1
        trade   3, 1, TradeTxt_A8FB
        trade   4, 1, TradeTxt_A915
        trade   5, 1, TradeTxt_A92F

Give_04_list:
        trade   6, 20, TradeTxt_A949

Give_05_list:
        trade   6, 20, TradeTxt_A963
        trade   6, 24, TradeTxt_A97D
        trade   6, 28, TradeTxt_A997

Give_06_list:
        trade   1, 1, TradeTxt_A9B1
        trade   6, 20, TradeTxt_A9CB
        trade   6, 24, TradeTxt_A9E5
        trade   6, 28, TradeTxt_A9FF
        trade   6, 32, TradeTxt_AA19
        trade   6, 36, TradeTxt_AA33
        trade   6, 40, TradeTxt_AA4D
        trade   2, 10, TradeTxt_AA67
        trade   2, 12, TradeTxt_AA81
        trade   2, 14, TradeTxt_AA9B
        trade   2, 16, TradeTxt_AAB5
        trade   2, 18, TradeTxt_AACF
        trade   2, 20, TradeTxt_AAE9
        trade   4, 1, TradeTxt_AB03
        trade   5, 1, TradeTxt_AB1D

Give_07_list:
        trade   0, 1, TradeTxt_AB37
        trade   1, 1, TradeTxt_AB51
        trade   1, 2, TradeTxt_AB6B
        trade   6, 40, TradeTxt_AB85
        trade   6, 48, TradeTxt_AB9F
        trade   6, 56, TradeTxt_ABB9
        trade   6, 64, TradeTxt_ABD3
        trade   6, 72, TradeTxt_ABED
        trade   6, 80, TradeTxt_AC07
        trade   2, 20, TradeTxt_AC21
        trade   2, 24, TradeTxt_AC3B
        trade   2, 28, TradeTxt_AC55
        trade   2, 32, TradeTxt_AC6F
        trade   2, 36, TradeTxt_AC89
        trade   2, 40, TradeTxt_ACA3
        trade   4, 1, TradeTxt_ACBD
        trade   5, 1, TradeTxt_ACD7

Give_08_list:
        trade   1, 1, TradeTxt_ACF1
        trade   6, 20, TradeTxt_AD0B
        trade   6, 24, TradeTxt_AD25
        trade   6, 28, TradeTxt_AD3F
        trade   6, 32, TradeTxt_AD59
        trade   6, 36, TradeTxt_AD73
        trade   6, 40, TradeTxt_AD8D
        trade   2, 10, TradeTxt_ADA7
        trade   2, 12, TradeTxt_ADC1
        trade   2, 14, TradeTxt_ADDB
        trade   2, 16, TradeTxt_ADF5
        trade   2, 18, TradeTxt_AE0F
        trade   2, 20, TradeTxt_AE29
        trade   3, 1, TradeTxt_AE43
        trade   5, 1, TradeTxt_AE5D

Give_09_list:
        trade   0, 1, TradeTxt_AE77
        trade   1, 1, TradeTxt_AE91
        trade   1, 2, TradeTxt_AEAB
        trade   6, 40, TradeTxt_AEC5
        trade   6, 48, TradeTxt_AEDF
        trade   6, 56, TradeTxt_AEF9
        trade   6, 64, TradeTxt_AF13
        trade   6, 72, TradeTxt_AF2D
        trade   6, 80, TradeTxt_AF47
        trade   2, 20, TradeTxt_AF61
        trade   2, 24, TradeTxt_AF7B
        trade   2, 28, TradeTxt_AF95
        trade   2, 32, TradeTxt_AFAF
        trade   2, 36, TradeTxt_AFC9
        trade   2, 40, TradeTxt_AFE3
        trade   3, 1, TradeTxt_AFFD
        trade   5, 1, TradeTxt_B017

Give_10_list:
        trade   1, 1, TradeTxt_B031
        trade   6, 20, TradeTxt_B04B
        trade   6, 24, TradeTxt_B065
        trade   6, 28, TradeTxt_B07F
        trade   6, 32, TradeTxt_B099
        trade   6, 36, TradeTxt_B0B3
        trade   6, 40, TradeTxt_B0CD
        trade   2, 10, TradeTxt_B0E7
        trade   2, 12, TradeTxt_B101
        trade   2, 14, TradeTxt_B11B
        trade   2, 16, TradeTxt_B135
        trade   2, 18, TradeTxt_B14F
        trade   2, 20, TradeTxt_B169
        trade   3, 1, TradeTxt_B183
        trade   4, 1, TradeTxt_B19D

Give_11_list:
        trade   0, 1, TradeTxt_B1B7
        trade   1, 1, TradeTxt_B1D1
        trade   1, 2, TradeTxt_B1EB
        trade   6, 40, TradeTxt_B205
        trade   6, 48, TradeTxt_B21F
        trade   6, 56, TradeTxt_B239
        trade   6, 64, TradeTxt_B253
        trade   6, 72, TradeTxt_B26D
        trade   6, 80, TradeTxt_B287
        trade   2, 20, TradeTxt_B2A1
        trade   2, 24, TradeTxt_B2BB
        trade   2, 28, TradeTxt_B2D5
        trade   2, 32, TradeTxt_B2EF
        trade   2, 36, TradeTxt_B309
        trade   2, 40, TradeTxt_B323
        trade   3, 1, TradeTxt_B33D
        trade   4, 1, TradeTxt_B357

Give_12_list:
        trade   2, 10, TradeTxt_B371
        trade   2, 12, TradeTxt_B38B
        trade   2, 14, TradeTxt_B3A5
        trade   2, 16, TradeTxt_B3BF
        trade   2, 18, TradeTxt_B3D9
        trade   2, 20, TradeTxt_B3F3

Give_13_list:
        trade   1, 1, TradeTxt_B40D
        trade   2, 20, TradeTxt_B427
        trade   2, 24, TradeTxt_B441
        trade   2, 28, TradeTxt_B45B
        trade   2, 32, TradeTxt_B475
        trade   2, 36, TradeTxt_B48F
        trade   2, 40, TradeTxt_B4A9
        trade   3, 1, TradeTxt_B4C3
        trade   4, 1, TradeTxt_B4DD
        trade   5, 1, TradeTxt_B4F7

Give_14_list:
        trade   0, 1, TradeTxt_B511
        trade   1, 1, TradeTxt_B52B
        trade   1, 2, TradeTxt_B545
        trade   2, 30, TradeTxt_B55F
        trade   2, 36, TradeTxt_B579
        trade   2, 42, TradeTxt_B593
        trade   2, 48, TradeTxt_B5AD
        trade   2, 54, TradeTxt_B5C7
        trade   2, 60, TradeTxt_B5E1
        trade   3, 1, TradeTxt_B5FB
        trade   3, 2, TradeTxt_B615
        trade   4, 1, TradeTxt_B62F
        trade   4, 2, TradeTxt_B649

GiveTxt0:
        .byte   $05, $01, "c", $B6, $05, $02, "}", $B6

TradeTxt_A7A9:
        .byte   "1 ox.             "

GiveTxt1:
        .byte   "        "

TradeTxt_A7C3:
        .byte   "40 pounds of food."

GiveTxt2:
        .byte   "        "

TradeTxt_A7DD:
        .byte   "48 pounds of food."

GiveTxt3:
        .byte   "        "

TradeTxt_A7F7:
        .byte   "56 pounds of food."

GiveTxt4:
        .byte   "        "

TradeTxt_A811:
        .byte   "64 pounds of food."

GiveTxt5:
        .byte   "        "

TradeTxt_A82B:
        .byte   "72 pounds of food."

GiveTxt6:
        .byte   "        "

TradeTxt_A845:
        .byte   "80 pounds of food."

GiveTxt7:
        .byte   "        "

TradeTxt_A85F:
        .byte   "20 bullets.       "

GiveTxt8:
        .byte   "        "

TradeTxt_A879:
        .byte   "24 bullets.       "

GiveTxt9:
        .byte   "        "

TradeTxt_A893:
        .byte   "28 bullets.       "

GiveTxt10:
        .byte   "        "

TradeTxt_A8AD:
        .byte   "32 bullets.       "

GiveTxt11:
        .byte   "        "

TradeTxt_A8C7:
        .byte   "36 bullets.       "

GiveTxt12:
        .byte   "        "

TradeTxt_A8E1:
        .byte   "40 bullets.       "

GiveTxt13:
        .byte   "        "

TradeTxt_A8FB:
        .byte   "1 wagon wheel.    "

GiveTxt14:
        .byte   "        "

TradeTxt_A915:
        .byte   "1 wagon axle.     "

GiveTxt15:
        .byte   "        "

TradeTxt_A92F:
        .byte   "1 wagon tongue.   "

GiveTxt16:
        .byte   "        "

TradeTxt_A949:
        .byte   "20 pounds of food."

GiveTxt17:
        .byte   "        "

TradeTxt_A963:
        .byte   "20 pounds of food."

GiveTxt18:
        .byte   "        "

TradeTxt_A97D:
        .byte   "24 pounds of food."

GiveTxt19:
        .byte   "        "

TradeTxt_A997:
        .byte   "28 pounds of food."

GiveTxt20:
        .byte   "        "

TradeTxt_A9B1:
        .byte   "1 set of clothing."

GiveTxt21:
        .byte   "        "

TradeTxt_A9CB:
        .byte   "20 pounds of food."

GiveTxt22:
        .byte   "        "

TradeTxt_A9E5:
        .byte   "24 pounds of food."

GiveTxt23:
        .byte   "        "

TradeTxt_A9FF:
        .byte   "28 pounds of food."

GiveTxt24:
        .byte   "        "

TradeTxt_AA19:
        .byte   "32 pounds of food."

GiveTxt25:
        .byte   "        "

TradeTxt_AA33:
        .byte   "36 pounds of food."

GiveTxt26:
        .byte   "        "

TradeTxt_AA4D:
        .byte   "40 pounds of food."

GiveTxt27:
        .byte   "        "

TradeTxt_AA67:
        .byte   "10 bullets.       "

GiveTxt28:
        .byte   "        "

TradeTxt_AA81:
        .byte   "12 bullets.       "

GiveTxt29:
        .byte   "        "

TradeTxt_AA9B:
        .byte   "14 bullets.       "

GiveTxt30:
        .byte   "        "

TradeTxt_AAB5:
        .byte   "16 bullets.       "

GiveTxt31:
        .byte   "        "

TradeTxt_AACF:
        .byte   "18 bullets.       "

GiveTxt32:
        .byte   "        "

TradeTxt_AAE9:
        .byte   "20 bullets.       "

GiveTxt33:
        .byte   "        "

TradeTxt_AB03:
        .byte   "1 wagon axle.     "

GiveTxt34:
        .byte   "        "

TradeTxt_AB1D:
        .byte   "1 wagon tongue.   "

GiveTxt35:
        .byte   "        "

TradeTxt_AB37:
        .byte   "1 ox.             "

GiveTxt36:
        .byte   "        "

TradeTxt_AB51:
        .byte   "1 set of clothing."

GiveTxt37:
        .byte   "        "

TradeTxt_AB6B:
        .byte   "2 sets of clothing"

GiveTxt38:
        .byte   ".       "

TradeTxt_AB85:
        .byte   "40 pounds of food."

GiveTxt39:
        .byte   "        "

TradeTxt_AB9F:
        .byte   "48 pounds of food."

GiveTxt40:
        .byte   "        "

TradeTxt_ABB9:
        .byte   "56 pounds of food."

GiveTxt41:
        .byte   "        "

TradeTxt_ABD3:
        .byte   "64 pounds of food."

GiveTxt42:
        .byte   "        "

TradeTxt_ABED:
        .byte   "72 pounds of food."

GiveTxt43:
        .byte   "        "

TradeTxt_AC07:
        .byte   "80 pounds of food."

GiveTxt44:
        .byte   "        "

TradeTxt_AC21:
        .byte   "20 bullets.       "

GiveTxt45:
        .byte   "        "

TradeTxt_AC3B:
        .byte   "24 bullets.       "

GiveTxt46:
        .byte   "        "

TradeTxt_AC55:
        .byte   "28 bullets.       "

GiveTxt47:
        .byte   "        "

TradeTxt_AC6F:
        .byte   "32 bullets.       "

GiveTxt48:
        .byte   "        "

TradeTxt_AC89:
        .byte   "36 bullets.       "

GiveTxt49:
        .byte   "        "

TradeTxt_ACA3:
        .byte   "40 bullets.       "

GiveTxt50:
        .byte   "        "

TradeTxt_ACBD:
        .byte   "1 wagon axle.     "

GiveTxt51:
        .byte   "        "

TradeTxt_ACD7:
        .byte   "1 wagon tongue.   "

GiveTxt52:
        .byte   "        "

TradeTxt_ACF1:
        .byte   "1 set of clothing."

GiveTxt53:
        .byte   "        "

TradeTxt_AD0B:
        .byte   "20 pounds of food."

GiveTxt54:
        .byte   "        "

TradeTxt_AD25:
        .byte   "24 pounds of food."

GiveTxt55:
        .byte   "        "

TradeTxt_AD3F:
        .byte   "28 pounds of food."

GiveTxt56:
        .byte   "        "

TradeTxt_AD59:
        .byte   "32 pounds of food."

GiveTxt57:
        .byte   "        "

TradeTxt_AD73:
        .byte   "36 pounds of food."

GiveTxt58:
        .byte   "        "

TradeTxt_AD8D:
        .byte   "40 pounds of food."

GiveTxt59:
        .byte   "        "

TradeTxt_ADA7:
        .byte   "10 bullets.       "

GiveTxt60:
        .byte   "        "

TradeTxt_ADC1:
        .byte   "12 bullets.       "

GiveTxt61:
        .byte   "        "

TradeTxt_ADDB:
        .byte   "14 bullets.       "

GiveTxt62:
        .byte   "        "

TradeTxt_ADF5:
        .byte   "16 bullets.       "

GiveTxt63:
        .byte   "        "

TradeTxt_AE0F:
        .byte   "18 bullets.       "

GiveTxt64:
        .byte   "        "

TradeTxt_AE29:
        .byte   "20 bullets.       "

GiveTxt65:
        .byte   "        "

TradeTxt_AE43:
        .byte   "1 wagon wheel.    "

GiveTxt66:
        .byte   "        "

TradeTxt_AE5D:
        .byte   "1 wagon tongue.   "

GiveTxt67:
        .byte   "        "

TradeTxt_AE77:
        .byte   "1 ox.             "

GiveTxt68:
        .byte   "        "

TradeTxt_AE91:
        .byte   "1 set of clothing."

GiveTxt69:
        .byte   "        "

TradeTxt_AEAB:
        .byte   "2 sets of clothing"

GiveTxt70:
        .byte   ".       "

TradeTxt_AEC5:
        .byte   "40 pounds of food."

GiveTxt71:
        .byte   "        "

TradeTxt_AEDF:
        .byte   "48 pounds of food."

GiveTxt72:
        .byte   "        "

TradeTxt_AEF9:
        .byte   "56 pounds of food."

GiveTxt73:
        .byte   "        "

TradeTxt_AF13:
        .byte   "64 pounds of food."

GiveTxt74:
        .byte   "        "

TradeTxt_AF2D:
        .byte   "72 pounds of food."

GiveTxt75:
        .byte   "        "

TradeTxt_AF47:
        .byte   "80 pounds of food."

GiveTxt76:
        .byte   "        "

TradeTxt_AF61:
        .byte   "20 bullets.       "

GiveTxt77:
        .byte   "        "

TradeTxt_AF7B:
        .byte   "24 bullets.       "

GiveTxt78:
        .byte   "        "

TradeTxt_AF95:
        .byte   "28 bullets.       "

GiveTxt79:
        .byte   "        "

TradeTxt_AFAF:
        .byte   "32 bullets.       "

GiveTxt80:
        .byte   "        "

TradeTxt_AFC9:
        .byte   "36 bullets.       "

GiveTxt81:
        .byte   "        "

TradeTxt_AFE3:
        .byte   "40 bullets.       "

GiveTxt82:
        .byte   "        "

TradeTxt_AFFD:
        .byte   "1 wagon Wheel.    "

GiveTxt83:
        .byte   "        "

TradeTxt_B017:
        .byte   "1 wagon tongue.   "

GiveTxt84:
        .byte   "        "

TradeTxt_B031:
        .byte   "1 set of clothing."

GiveTxt85:
        .byte   "        "

TradeTxt_B04B:
        .byte   "20 pounds of food."

GiveTxt86:
        .byte   "        "

TradeTxt_B065:
        .byte   "24 pounds of food."

GiveTxt87:
        .byte   "        "

TradeTxt_B07F:
        .byte   "28 pounds of food."

GiveTxt88:
        .byte   "        "

TradeTxt_B099:
        .byte   "32 pounds of food."

GiveTxt89:
        .byte   "        "

TradeTxt_B0B3:
        .byte   "36 pounds of food."

GiveTxt90:
        .byte   "        "

TradeTxt_B0CD:
        .byte   "40 pounds of food."

GiveTxt91:
        .byte   "        "

TradeTxt_B0E7:
        .byte   "10 bullets.       "

GiveTxt92:
        .byte   "        "

TradeTxt_B101:
        .byte   "12 bullets.       "

GiveTxt93:
        .byte   "        "

TradeTxt_B11B:
        .byte   "14 bullets.       "

GiveTxt94:
        .byte   "        "

TradeTxt_B135:
        .byte   "16 bullets.       "

GiveTxt95:
        .byte   "        "

TradeTxt_B14F:
        .byte   "18 bullets.       "

GiveTxt96:
        .byte   "        "

TradeTxt_B169:
        .byte   "20 bullets.       "

GiveTxt97:
        .byte   "        "

TradeTxt_B183:
        .byte   "1 wagon wheel.    "

GiveTxt98:
        .byte   "        "

TradeTxt_B19D:
        .byte   "1 wagon Axle.     "

GiveTxt99:
        .byte   "        "

TradeTxt_B1B7:
        .byte   "1 ox.             "

GiveTxt100:
        .byte   "        "

TradeTxt_B1D1:
        .byte   "1 set of clothing."

GiveTxt101:
        .byte   "        "

TradeTxt_B1EB:
        .byte   "2 sets of clothing"

GiveTxt102:
        .byte   ".       "

TradeTxt_B205:
        .byte   "40 pounds of food."

GiveTxt103:
        .byte   "        "

TradeTxt_B21F:
        .byte   "48 pounds of food."

GiveTxt104:
        .byte   "        "

TradeTxt_B239:
        .byte   "56 pounds of food."

GiveTxt105:
        .byte   "        "

TradeTxt_B253:
        .byte   "64 pounds of food."

GiveTxt106:
        .byte   "        "

TradeTxt_B26D:
        .byte   "72 pounds of food."

GiveTxt107:
        .byte   "        "

TradeTxt_B287:
        .byte   "80 pounds of food."

GiveTxt108:
        .byte   "        "

TradeTxt_B2A1:
        .byte   "20 bullets.       "

GiveTxt109:
        .byte   "        "

TradeTxt_B2BB:
        .byte   "24 bullets.       "

GiveTxt110:
        .byte   "        "

TradeTxt_B2D5:
        .byte   "28 bullets.       "

GiveTxt111:
        .byte   "        "

TradeTxt_B2EF:
        .byte   "32 bullets.       "

GiveTxt112:
        .byte   "        "

TradeTxt_B309:
        .byte   "36 bullets.       "

GiveTxt113:
        .byte   "        "

TradeTxt_B323:
        .byte   "40 bullets.       "

GiveTxt114:
        .byte   "        "

TradeTxt_B33D:
        .byte   "1 wagon Wheel.    "

GiveTxt115:
        .byte   "        "

TradeTxt_B357:
        .byte   "1 wagon Axle.     "

GiveTxt116:
        .byte   "        "

TradeTxt_B371:
        .byte   "10 bullets.       "

GiveTxt117:
        .byte   "        "

TradeTxt_B38B:
        .byte   "12 bullets.       "

GiveTxt118:
        .byte   "        "

TradeTxt_B3A5:
        .byte   "14 bullets.       "

GiveTxt119:
        .byte   "        "

TradeTxt_B3BF:
        .byte   "16 bullets.       "

GiveTxt120:
        .byte   "        "

TradeTxt_B3D9:
        .byte   "18 bullets.       "

GiveTxt121:
        .byte   "        "

TradeTxt_B3F3:
        .byte   "20 bullets.       "

GiveTxt122:
        .byte   "        "

TradeTxt_B40D:
        .byte   "1 set of clothing."

GiveTxt123:
        .byte   "        "

TradeTxt_B427:
        .byte   "20 bullets.       "

GiveTxt124:
        .byte   "        "

TradeTxt_B441:
        .byte   "24 bullets.       "

GiveTxt125:
        .byte   "        "

TradeTxt_B45B:
        .byte   "28 bullets.       "

GiveTxt126:
        .byte   "        "

TradeTxt_B475:
        .byte   "32 bullets.       "

GiveTxt127:
        .byte   "        "

TradeTxt_B48F:
        .byte   "36 bullets.       "

GiveTxt128:
        .byte   "        "

TradeTxt_B4A9:
        .byte   "40 bullets.       "

GiveTxt129:
        .byte   "        "

TradeTxt_B4C3:
        .byte   "1 wagon wheel.    "

GiveTxt130:
        .byte   "        "

TradeTxt_B4DD:
        .byte   "1 wagon axle.     "

GiveTxt131:
        .byte   "        "

TradeTxt_B4F7:
        .byte   "1 wagon tongue.   "

GiveTxt132:
        .byte   "        "

TradeTxt_B511:
        .byte   "1 ox.             "

GiveTxt133:
        .byte   "        "

TradeTxt_B52B:
        .byte   "1 set of clothing."

GiveTxt134:
        .byte   "        "

TradeTxt_B545:
        .byte   "2 sets of clothing"

GiveTxt135:
        .byte   ".       "

TradeTxt_B55F:
        .byte   "30 bullets.       "

GiveTxt136:
        .byte   "        "

TradeTxt_B579:
        .byte   "36 bullets.       "

GiveTxt137:
        .byte   "        "

TradeTxt_B593:
        .byte   "42 bullets.       "

GiveTxt138:
        .byte   "        "

TradeTxt_B5AD:
        .byte   "48 bullets.       "

GiveTxt139:
        .byte   "        "

TradeTxt_B5C7:
        .byte   "54 bullets.       "

GiveTxt140:
        .byte   "        "

TradeTxt_B5E1:
        .byte   "60 bullets.       "

GiveTxt141:
        .byte   "        "

TradeTxt_B5FB:
        .byte   "1 wagon wheel.    "

GiveTxt142:
        .byte   "        "

TradeTxt_B615:
        .byte   "2 wagon wheels.   "

GiveTxt143:
        .byte   "        "

TradeTxt_B62F:
        .byte   "1 wagon Axle.     "

GiveTxt144:
        .byte   "        "

TradeTxt_B649:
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
        lda     #<Bank39::LoadOfferNoGoods_txt
        sta     ptr1
        lda     #>Bank39::LoadOfferNoGoods_txt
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
        lda     #<Bank39::LoadOfferText_txt
        sta     ptr1
        lda     #>Bank39::LoadOfferText_txt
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
; unused_rts_B7EA
unused_rts_B7EA:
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
