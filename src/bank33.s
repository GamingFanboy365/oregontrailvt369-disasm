; =============================================================================
; Bank $33: supplies, pace, rations, rest, talk, fort store and the map
; =============================================================================

.segment "BANK33"
.scope Bank33
BANK = $33

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate
ClearTileMap:        thunk   Far_ClearTileMap
BinToDigits:         thunk   Far_BinToDigits
DrawMoneyRight:      thunk   Far_DrawMoneyRight
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight
DayToMonth:          thunk   Far_DayToMonth        ; not used in this bank
WrapYear:            thunk   Far_WrapYear
InitCash:            thunk   Far_InitCash        ; not used in this bank
DrawString:          thunk   Far_DrawString        ; not used in this bank
UploadTileMap:       thunk   Far_UploadTileMap
UploadTileMap2:      thunk   Far_UploadTileMap2
DrawText224:         thunk   Far_DrawText224        ; not used in this bank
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
DrawMoneyDot:        thunk   Far_DrawMoneyDot
DrawMoneyQuestion:   thunk   Far_DrawMoneyQuestion        ; not used in this bank
DrawNumberLeft:      thunk   Far_DrawNumberLeft        ; not used in this bank
DrawTopTen:          thunk   Far_DrawTopTen        ; not used in this bank
EatFood:             thunk   Far_EatFood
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
; Scr_CheckSupplies
Scr_CheckSupplies:
        lda     #$00
        sta     screenDone
        lda     #SCR_SUPPLIES
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_SUPPLIES
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     DrawSupplies
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     SuppliesInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_ChangePace
Scr_ChangePace:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #$03
        sta     menuMax
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_PACE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        ldx     pace
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     PaceObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     PaceInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_PaceHelp
Scr_PaceHelp:
        lda     #$00
        sta     screenDone
        jsr     ClearTileMap
        lda     #MSG_PACE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        stx     msgSub
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     PaceHelpObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     PaceHelpInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_ChangeRations
Scr_ChangeRations:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #$02
        sta     menuMax
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_RATIONS
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        stx     msgSub
        jsr     DrawMessage
        ldx     #$04
        stx     msgItem
        jsr     DrawMessage
        lda     rations
        cmp     #$03
        bne     @skip1
        ldx     #$02
        bne     @skip2
@skip1:
        ldx     rations
@skip2:
        inx
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     RationsObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     RationsInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_Rest - How many days would you like to rest?
Scr_Rest:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #$01
        sta     obj1Sprite
        sta     objects
        lda     #$09
        sta     menuMax
        lda     #$04
        sta     blkX
        lda     #$08
        sta     blkY
        lda     #<RestBox
        sta     blkPtr
        lda     #>RestBox
        sta     blkPtrHi
        jsr     j_DrawTileBlock
        jsr     UploadTileMap
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     RestInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_Talk - Talk to people: three per landmark.
Scr_Talk:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     landmark
        clc
        adc     #$1B
        sta     msgGroup
        lda     talkIndex
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     TalkInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_FortStore
Scr_FortStore:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #$07
        sta     menuMax
        jsr     BlankScreen3
        lda     fortStoreOpen
        bne     @skip1
        ldx     landmark
        lda     FortScreen,x
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_FORT_STORE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        ldx     landmark
        lda     FortNameMsg,x
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawStoreDate2
        jsr     GetFortPrices
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
@skip1:
        jsr     FortStoreObjects
        jsr     j_UpdateSprites
        jsr     DrawFortCash
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     FortStoreInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyOxen
Scr_BuyOxen:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyOxen
        jsr     OxenCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyOxenInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyClothing
Scr_BuyClothing:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyClothing
        jsr     ClothingCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyClothingInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyAmmo
Scr_BuyAmmo:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyAmmo
        jsr     AmmoCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyAmmoInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyWheels
Scr_BuyWheels:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyWheels
        jsr     WheelsCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyWheelsInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyAxles
Scr_BuyAxles:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyAxles
        jsr     AxlesCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyAxlesInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyTongues
Scr_BuyTongues:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyTongues
        jsr     TonguesCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyTonguesInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BuyFood
Scr_BuyFood:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     msgSub
        sta     fortStoreOpen
        jsr     AskHowManyFood
        jsr     FoodCountInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     BuyFoodInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Map - Scrolling map of the trail.
Scr_Map:
        lda     #$00
        sta     screenDone
        lda     #SCR_MAP_LEFT
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        lda     #SCR_MAP_RIGHT
        sta     screenId
        jsr     j_LoadScreen2
        jsr     UploadTileMap2
        jsr     InitMapScroll
        lda     #$09
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MapObjects
        jsr     PlaceMapSprites
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     MapInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; SuppliesInput
SuppliesInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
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
; PaceHelpInput
PaceHelpInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     #$01
        stx     submode
        stx     screenDone
        inx
        inx
        stx     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawSupplies
DrawSupplies:
        jsr     SupplyOxen
        jsr     SupplyClothing
        jsr     SupplyBullets
        jsr     SupplyWheels
        jsr     SupplyAxles
        jsr     SupplyTongues
        jsr     SupplyFood
        jsr     SupplyCash
        rts

; -----------------------------------------------------------------------------
; SupplyOxen
SupplyOxen:
        lda     oxen
        sta     num32
        lda     #$00
        sta     num32_1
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
; SupplyClothing
SupplyClothing:
        lda     clothing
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
        ora     #$FF
        sta     moneyWide
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; SupplyBullets
SupplyBullets:
        lda     bullets
        sta     num32
        lda     bulletsHi
        sta     num32_1
        lda     #$00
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
; SupplyWheels
SupplyWheels:
        lda     wheels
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
; SupplyAxles
SupplyAxles:
        lda     axles
        sta     num32
        lda     #$00
        sta     num32_1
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
; SupplyTongues
SupplyTongues:
        lda     tongues
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$9B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; SupplyFood
SupplyFood:
        lda     food
        sta     num32
        lda     foodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$BB
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; SupplyCash
SupplyCash:
        lda     cash
        sta     num32
        lda     cash1
        sta     num32_1
        lda     cash2
        sta     num32_2
        lda     cash3
        sta     num32_3
        jsr     BinToDigits
        lda     #$DE
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; MapObjects
MapObjects:
        lda     #$1A
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MapObjects_list
        sta     ptr0
        lda     #>MapObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MapObjects_list:
        .byte   22
        object  SPR_MAP, 0, 0, 32, 224
        object  OBJ_OFF, 1, 0, 328, 172
        object  OBJ_OFF, 1, 1, 319, 163
        object  OBJ_OFF, 1, 2, 305, 161
        object  OBJ_OFF, 1, 3, 277, 155
        object  OBJ_OFF, 1, 4, 253, 148
        object  OBJ_OFF, 1, 5, 223, 135
        object  OBJ_OFF, 1, 6, 200, 134
        object  OBJ_OFF, 1, 7, 188, 139
        object  OBJ_OFF, 1, 8, 176, 138
        object  OBJ_OFF, 1, 9, 184, 142
        object  OBJ_OFF, 1, 10, 175, 140
        object  OBJ_OFF, 1, 11, 154, 129
        object  OBJ_OFF, 1, 12, 128, 120
        object  OBJ_OFF, 1, 13, 116, 102
        object  OBJ_OFF, 1, 14, 101, 84
        object  OBJ_OFF, 1, 15, 95, 68
        object  OBJ_OFF, 1, 16, 85, 68
        object  OBJ_OFF, 1, 17, 82, 74
        object  OBJ_OFF, 1, 18, 66, 70
        object  SPR_POINTER, 2, 0, 0, 112
        object  SPR_POINTER, 2, 1, 240, 112

; -----------------------------------------------------------------------------
; PaceObjects
PaceObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<PaceObjects_list
        sta     ptr0
        lda     #>PaceObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

PaceObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 172, 159
        object  SPR_POINTER, 0, 0, 20, 102

; -----------------------------------------------------------------------------
; PaceHelpObjects
PaceHelpObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<PaceHelpObjects_list
        sta     ptr0
        lda     #>PaceHelpObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

PaceHelpObjects_list:
        .byte   3
        object  SPR_POINTER, 1, 0, 8, 0
        object  SPR_POINTER, 1, 1, 8, 39
        object  SPR_POINTER, 1, 2, 8, 103

; -----------------------------------------------------------------------------
; RationsObjects
RationsObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<RationsObjects_list
        sta     ptr0
        lda     #>RationsObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

RationsObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 172, 191
        object  SPR_POINTER, 0, 0, 12, 110

; -----------------------------------------------------------------------------
; FortStoreObjects
FortStoreObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<FortStoreObjects_list
        sta     ptr0
        lda     #>FortStoreObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

FortStoreObjects_list:
        .byte   7
        object  SPR_DIGIT, 0, 1, 114, 160
        object  OBJ_OFF, 0, 3, 124, 180
        object  OBJ_OFF, 0, 0, 132, 164
        object  OBJ_OFF, 0, 0, 140, 164
        object  OBJ_OFF, 0, 0, 148, 164
        object  OBJ_OFF, 0, 0, 156, 164
        object  SPR_POINTER, 0, 0, 2, 70

PaceInput_tbl:
        .byte   $66, $6E, $76, $7E

; -----------------------------------------------------------------------------
; PaceInput
PaceInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     PaceSelect
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        ldx     menuIndex
        lda     PaceInput_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; TalkInput
TalkInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        lda     #$01
        sta     screenDone
        inc     talkIndex
        lda     talkIndex
        cmp     #$03
        bcc     @exit
        lda     #$00
        sta     talkIndex
@exit:
        rts

; -----------------------------------------------------------------------------
; PaceSelect
PaceSelect:
        ldx     menuIndex
        cpx     #$03
        beq     @skip1
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        jmp     @skip2
@skip1:
        stx     mode
        dex
        stx     submode
@skip2:
        ldx     menuIndex
        cpx     menuMax
        bcs     @skip3
        inx
        lda     PaceValues,x
        sta     pace
@skip3:
        lda     #$FF
        sta     screenDone
        rts

RationsInput_tbl:
        .byte   $6E, $86, $9E

; -----------------------------------------------------------------------------
; RationsInput
RationsInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     RationsSelect
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        ldx     menuIndex
        lda     RationsInput_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; RestInput
RestInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     RestSelect
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
        bne     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
@join1:
        ldx     menuIndex
        stx     obj1Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; RationsSelect
RationsSelect:
        ldx     menuIndex
        lda     RationValues,x
        sta     rations
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        lda     #$01
        sta     screenDone
        rts

; -----------------------------------------------------------------------------
; RestSelect
RestSelect:
        lda     menuIndex
        beq     @join1
        clc
        adc     dayOfYear
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        ldy     menuIndex
        beq     @join1
        sty     loopDays
@loop1:
        jsr     EatFood
        dec     loopDays
        bne     @loop1
@join1:
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        lda     #$01
        sta     screenDone
        rts

RestBox:
        .byte   25, 4
        .byte   $9F, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A1
        .byte   $A2, $1C, $27, $37, $01, $23, $0C, $26, $3B, $01, $12, $0C, $3B, $2F, $01, $37, $27, $33, $22, $12, $01, $3B, $27, $33, $A5
        .byte   $A2, $22, $1B, $1F, $13, $01, $32, $27, $01, $2E, $13, $2F, $32, $45, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $A5
        .byte   $A3, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A4, $A6

; -----------------------------------------------------------------------------
; DrawStoreDate2
DrawStoreDate2:
        lda     #$4A
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; GetFortPrices - Copy the fort's price list to storePrices.
GetFortPrices:
        lda     landmark
        asl     a
        tax
        lda     FortPriceTable,x
        sta     ptr0
        inx
        lda     FortPriceTable,x
        sta     ptr0Hi
        ldy     #$00
        lda     (ptr0),y
        sta     priceOx
        iny
        lda     (ptr0),y
        sta     priceOxHi
        iny
        lda     (ptr0),y
        sta     priceClothing
        iny
        lda     (ptr0),y
        sta     priceClothingHi
        iny
        lda     (ptr0),y
        sta     priceFood
        iny
        lda     (ptr0),y
        sta     priceFoodHi
        iny
        lda     (ptr0),y
        sta     priceAmmo
        iny
        lda     (ptr0),y
        sta     priceAmmoHi
        iny
        lda     (ptr0),y
        sta     priceWheel
        iny
        lda     (ptr0),y
        sta     priceWheelHi
        iny
        lda     (ptr0),y
        sta     priceAxle
        iny
        lda     (ptr0),y
        sta     priceAxleHi
        iny
        lda     (ptr0),y
        sta     priceTongue
        iny
        lda     (ptr0),y
        sta     priceTongueHi
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_DrawFortPrices - Draws the prices the message text already contains.
unused_DrawFortPrices:
        jsr     unused_DrawPriceOx
        jsr     unused_DrawPriceClothing
        jsr     unused_DrawPriceAmmo
        jsr     unused_DrawPriceWheel
        jsr     unused_DrawPriceAxle
        jsr     unused_DrawPriceTongue
        jsr     unused_DrawPriceFood
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceOx
unused_DrawPriceOx:
        lda     priceOx
        sta     num32
        lda     priceOxHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$3D
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceClothing
unused_DrawPriceClothing:
        lda     priceClothing
        sta     num32
        lda     priceClothingHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$5D
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceAmmo
unused_DrawPriceAmmo:
        lda     priceAmmo
        sta     num32
        lda     priceAmmoHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$7D
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceWheel
unused_DrawPriceWheel:
        lda     priceWheel
        sta     num32
        lda     priceWheelHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$9D
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceAxle
unused_DrawPriceAxle:
        lda     priceAxle
        sta     num32
        lda     priceAxleHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$BD
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceTongue
unused_DrawPriceTongue:
        lda     priceTongue
        sta     num32
        lda     priceTongueHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$DD
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; unused_DrawPriceFood
unused_DrawPriceFood:
        lda     priceFood
        sta     num32
        lda     priceFoodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$FD
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; DrawFortCash
DrawFortCash:
        jsr     ClearCashLine
        lda     cash
        sta     num32
        lda     cash1
        sta     num32_1
        lda     cash2
        sta     num32_2
        lda     cash3
        sta     num32_3
        jsr     BinToDigits
        lda     #$4A
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawMoneyDot
        rts

; -----------------------------------------------------------------------------
; ClearCashLine
ClearCashLine:
        lda     #$4A
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #<EraseLetter_tbl
        sta     glyphEntry
        lda     #>EraseLetter_tbl
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        ldy     #$16
@loop1:
        sta     (mapPtr),y
        dey
        bne     @loop1
        rts

unused_BuyOxenLeftRight_tbl:
        .byte   $7C, $7C

; -----------------------------------------------------------------------------
; BuyOxenInput
BuyOxenInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_BuyOxenLeftRight_AD21
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_BuyOxenLeftRight_AC9C
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyOxenConfirm
@skip2:
        jmp     unused_BuyOxenLeftRight_AD21

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyOxenLeftRight - Unreachable: Left/Right between the digits.
unused_BuyOxenLeftRight:
        cmp     #$02
        bne     @skip2
        dec     cursor
        bmi     @skip1
@loop1:
        jmp     unused_BuyOxenLeftRight_AD13
@skip1:
        lda     #$00
        sta     cursor
        beq     @loop1
@skip2:
        cmp     #$01
        bne     unused_BuyOxenLeftRight_AC9C
        inc     cursor
        lda     cursor
        cmp     #$02
        bcc     unused_BuyOxenLeftRight_AD13
        lda     #$01
        sta     cursor
        bne     unused_BuyOxenLeftRight_AD13

; <<<< end of unused code
unused_BuyOxenLeftRight_AC9C:
        cmp     #$04
        bne     @skip1
        lda     digit4
        bne     @join1
        lda     digit5
        bne     @join1
        lda     #$02
        sta     digit5
        lda     #$00
        sta     digit4
        beq     @join3
@join1:
        dec     digit4
        bpl     @join3
        lda     #$09
        sta     digit4
        dec     digit5
        bpl     @join3
        lda     #$09
        sta     digit5
        bne     @join3
@skip1:
        cmp     #$08
        bne     unused_BuyOxenLeftRight_AD21
        lda     digit4
        bne     @join2
        lda     digit5
        cmp     #$02
        bne     @join2
        lda     #$00
        sta     digit5
        sta     digit4
        beq     @join3
@join2:
        inc     digit4
        lda     digit4
        cmp     #$0A
        bcc     @join3
        lda     #$00
        sta     digit4
        inc     digit5
        lda     digit5
        cmp     #$0A
        bcc     @join3
        lda     #$00
        sta     digit5
@join3:
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
        jmp     unused_BuyOxenLeftRight_AD1C

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code
unused_BuyOxenLeftRight_AD13:
        ldy     cursor
        lda     unused_BuyOxenLeftRight_tbl,y
        sta     obj1X

; <<<< end of unused code
unused_BuyOxenLeftRight_AD1C:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_BuyOxenLeftRight_AD21:
        rts

unused_BuyClothingMoveCursor_tbl:
        .byte   $7C, $7C

; -----------------------------------------------------------------------------
; BuyClothingInput
BuyClothingInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_BuyClothingMoveCursor_ADC3
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_BuyClothingLeftRight_AD6A
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyClothingConfirm
@skip2:
        jmp     unused_BuyClothingMoveCursor_ADC3

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyClothingLeftRight
unused_BuyClothingLeftRight:
        cmp     #$02
        bne     @skip1
        dec     cursor
        bpl     unused_BuyClothingMoveCursor
        lda     #$00
        sta     cursor
        beq     unused_BuyClothingMoveCursor
@skip1:
        cmp     #$01
        bne     unused_BuyClothingLeftRight_AD6A
        inc     cursor
        lda     cursor
        cmp     #$02
        bcc     unused_BuyClothingMoveCursor
        lda     #$01
        sta     cursor
        bne     unused_BuyClothingMoveCursor

; <<<< end of unused code
unused_BuyClothingLeftRight_AD6A:
        cmp     #$04
        bne     @skip1
        dec     digit4
        bpl     @join1
        lda     #$09
        sta     digit4
        dec     digit5
        bpl     @join1
        lda     #$09
        sta     digit5
        bne     @join1
@skip1:
        cmp     #$08
        bne     unused_BuyClothingMoveCursor_ADC3
        inc     digit4
        lda     digit4
        cmp     #$0A
        bcc     @join1
        lda     #$00
        sta     digit4
        inc     digit5
        lda     digit5
        cmp     #$0A
        bcc     @join1
        lda     #$00
        sta     digit5
@join1:
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
        jmp     unused_BuyClothingMoveCursor_ADBE

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyClothingMoveCursor
unused_BuyClothingMoveCursor:
        ldy     cursor
        lda     unused_BuyClothingMoveCursor_tbl,y
        sta     obj1X

; <<<< end of unused code
unused_BuyClothingMoveCursor_ADBE:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_BuyClothingMoveCursor_ADC3:
        rts

; -----------------------------------------------------------------------------
; BuyOxenConfirm
BuyOxenConfirm:
        jsr     HideDigitsOxen
        jsr     j_UpdateSprites
        lda     digit4
        sta     tmpA
        lda     digit5
        asl     a
        sta     digit3
        asl     a
        asl     a
        clc
        adc     digit3
        adc     tmpA
        sta     tmpA
        jsr     LimitOxen
        lda     screenDone
        bne     @exit
        jsr     PayOxen
@exit:
        rts

FortStoreInput_txt:
        .byte   "FNV^fnv~"

; -----------------------------------------------------------------------------
; FortStoreInput
FortStoreInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     FortStoreSelect
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        ldx     menuIndex
        lda     FortStoreInput_txt,x
        sta     obj6Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; mode, submode for every menu entry
StoreTargets:
        .byte   $03, $07
        .byte   $03, $08
        .byte   $03, $09
        .byte   $03, $0A
        .byte   $03, $0B
        .byte   $03, $0C
        .byte   $03, $0D

; -----------------------------------------------------------------------------
; FortStoreSelect
FortStoreSelect:
        jsr     CheckNoCash
        lda     noCash
        beq     @join1
        lda     menuIndex
        cmp     menuMax
        beq     @join1
        jsr     CannotAffordNotice
        jmp     @exit
@join1:
        lda     menuIndex
        cmp     #$07
        bne     @skip1
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        jmp     @skip2
@skip1:
        asl     a
        tax
        lda     StoreTargets,x
        sta     mode
        inx
        lda     StoreTargets,x
        sta     submode
@skip2:
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckNoCash
CheckNoCash:
        ldx     #$00
@loop1:
        lda     cash,x
        bne     @exit
        inx
        cpx     #$04
        bcc     @loop1
        eor     #$FF
        sta     noCash
@exit:
        rts

; -----------------------------------------------------------------------------
; CannotAffordNotice
CannotAffordNotice:
        lda     #$01
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$10
        sta     msgItem
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; AskHowManyOxen
AskHowManyOxen:
        lda     oxen
        cmp     #$14
        bcc     @skip2
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$09
        sta     msgItem
        jsr     DrawMessage
        jsr     ShowDigitsOxen
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyClothing
AskHowManyClothing:
        lda     clothing
        cmp     #$63
        bcc     @skip2
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$0A
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigitsClothing
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyAmmo
AskHowManyAmmo:
        lda     ammoBoxes
        cmp     #$63
        bcc     @skip2
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$0B
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigitsAmmo
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyWheels
AskHowManyWheels:
        lda     wheels
        cmp     #$03
        bcc     @skip2
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$0C
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigitWheels
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyAxles
AskHowManyAxles:
        lda     axles
        cmp     #$03
        bcc     @skip2
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$0D
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigitAxles
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyTongues
AskHowManyTongues:
        lda     tongues
        cmp     #$03
        bcc     @skip2
        lda     #$07
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@skip2:
        lda     #$0E
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigitTongues
@exit:
        rts

; -----------------------------------------------------------------------------
; AskHowManyFood
AskHowManyFood:
        lda     food
        sec
        sbc     #$D0
        lda     foodHi
        sbc     #$07
        bcc     @join1
        bne     @join1
        lda     #$08
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jmp     @exit
@join1:
        lda     #$0F
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowDigits4
@exit:
        rts

; -----------------------------------------------------------------------------
; ShowDigits4
ShowDigits4:
        lda     #$00
        sta     popupOpen
        sta     obj1Sprite
        lda     #$05
        sta     obj1Frame
        lda     #$8C
        sta     obj1X
        lda     #$94
        sta     obj3X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        sta     obj3Sprite
        sta     obj4Sprite
        sta     obj5Sprite
        lda     #$8C
        sta     obj2X
        lda     #$9C
        sta     obj4X
        lda     #$A4
        sta     obj5X
        lda     #$AF
        sta     obj2Y
        sta     obj3Y
        sta     obj4Y
        sta     obj5Y
        rts

; -----------------------------------------------------------------------------
; HideDigits4
HideDigits4:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        sta     obj3Sprite
        sta     obj4Sprite
        sta     obj5Sprite
        rts

; -----------------------------------------------------------------------------
; ShowDigitsOxen
ShowDigitsOxen:
        lda     #$00
        sta     popupOpen
        sta     obj1Sprite
        lda     #$7C
        sta     obj1X
        lda     #$84
        sta     obj3X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        sta     obj3Sprite
        lda     #$7C
        sta     obj2X
        lda     #$AF
        sta     obj2Y
        sta     obj3Y
        rts

; -----------------------------------------------------------------------------
; HideDigitsOxen
HideDigitsOxen:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        sta     obj3Sprite
        rts

; -----------------------------------------------------------------------------
; ShowDigitsClothing
ShowDigitsClothing:
        lda     #$00
        sta     popupOpen
        sta     obj1Sprite
        lda     #$7C
        sta     obj1X
        lda     #$84
        sta     obj3X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        sta     obj3Sprite
        lda     #$7C
        sta     obj2X
        lda     #$AF
        sta     obj2Y
        sta     obj3Y
        rts

; -----------------------------------------------------------------------------
; HideDigitsClothing
HideDigitsClothing:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        sta     obj3Sprite
        rts

; -----------------------------------------------------------------------------
; AmmoCountInit
AmmoCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; ClothingCountInit
ClothingCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; OxenCountInit
OxenCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; LimitOxen - At most 20.
LimitOxen:
        lda     tmpA
        clc
        adc     oxen
        cmp     #$14
        beq     @exit
        bcc     @exit
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayOxen
PayOxen:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceOx
        sta     mul16B
        lda     priceOxHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     oxen
        sta     oxen
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckAfford - "You cannot afford that."
CheckAfford:
        lda     cash
        sec
        sbc     num32
        lda     cash1
        sbc     num32_1
        lda     cash2
        sbc     num32_2
        bcs     @exit
        beq     @exit
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyClothingConfirm
BuyClothingConfirm:
        jsr     HideDigitsClothing
        jsr     j_UpdateSprites
        lda     digit4
        sta     tmpA
        lda     digit5
        asl     a
        sta     digit3
        asl     a
        asl     a
        clc
        adc     digit3
        adc     tmpA
        sta     tmpA
        jsr     LimitClothing
        lda     screenDone
        bne     @exit
        jsr     PayClothing
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitClothing - At most 99.
LimitClothing:
        lda     tmpA
        clc
        adc     clothing
        cmp     #$63
        beq     @exit
        bcc     @exit
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayClothing
PayClothing:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceClothing
        sta     mul16B
        lda     priceClothingHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     clothing
        sta     clothing
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; ShowDigitWheels
ShowDigitWheels:
        lda     #$00
        sta     popupOpen
        sta     obj1Frame
        sta     obj1Sprite
        lda     #$8C
        sta     obj1X
        sta     obj2X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        lda     #$AF
        sta     obj2Y
        rts

; -----------------------------------------------------------------------------
; HideDigitWheels
HideDigitWheels:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        rts

; -----------------------------------------------------------------------------
; ShowDigitAxles
ShowDigitAxles:
        lda     #$00
        sta     popupOpen
        sta     obj1Frame
        sta     obj1Sprite
        lda     #$84
        sta     obj1X
        sta     obj2X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        lda     #$AF
        sta     obj2Y
        rts

; -----------------------------------------------------------------------------
; HideDigitAxles
HideDigitAxles:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        rts

; -----------------------------------------------------------------------------
; ShowDigitTongues
ShowDigitTongues:
        lda     #$00
        sta     popupOpen
        sta     obj1Frame
        sta     obj1Sprite
        lda     #$94
        sta     obj1X
        sta     obj2X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        lda     #$AF
        sta     obj2Y
        rts

; -----------------------------------------------------------------------------
; HideDigitTongues
HideDigitTongues:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        rts

; -----------------------------------------------------------------------------
; ShowDigitsAmmo
ShowDigitsAmmo:
        lda     #$00
        sta     popupOpen
        sta     obj1Sprite
        lda     #$84
        sta     obj1X
        lda     #$8C
        sta     obj3X
        lda     #$B4
        sta     obj1Y
        lda     #$01
        sta     obj2Sprite
        sta     obj3Sprite
        lda     #$84
        sta     obj2X
        lda     #$AF
        sta     obj2Y
        sta     obj3Y
        rts

; -----------------------------------------------------------------------------
; HideDigitsAmmo
HideDigitsAmmo:
        lda     #$FF
        sta     popupOpen
        sta     obj1Sprite
        sta     obj2Sprite
        sta     obj3Sprite
        rts

unused_BuyAmmoMoveCursor_tbl:
        .byte   $84, $84

; -----------------------------------------------------------------------------
; BuyAmmoInput
BuyAmmoInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_BuyAmmoMoveCursor_B5D9
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_BuyAmmoLeftRight_B580
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyAmmoConfirm
@skip2:
        jmp     unused_BuyAmmoMoveCursor_B5D9

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyAmmoLeftRight
unused_BuyAmmoLeftRight:
        cmp     #$02
        bne     @skip1
        dec     cursor
        bpl     unused_BuyAmmoMoveCursor
        lda     #$00
        sta     cursor
        beq     unused_BuyAmmoMoveCursor
@skip1:
        cmp     #$01
        bne     unused_BuyAmmoLeftRight_B580
        inc     cursor
        lda     cursor
        cmp     #$02
        bcc     unused_BuyAmmoMoveCursor
        lda     #$01
        sta     cursor
        bne     unused_BuyAmmoMoveCursor

; <<<< end of unused code
unused_BuyAmmoLeftRight_B580:
        cmp     #$04
        bne     @skip1
        dec     digit4
        bpl     @join1
        lda     #$09
        sta     digit4
        dec     digit5
        bpl     @join1
        lda     #$09
        sta     digit5
        bne     @join1
@skip1:
        cmp     #$08
        bne     unused_BuyAmmoMoveCursor_B5D9
        inc     digit4
        lda     digit4
        cmp     #$0A
        bcc     @join1
        lda     #$00
        sta     digit4
        inc     digit5
        lda     digit5
        cmp     #$0A
        bcc     @join1
        lda     #$00
        sta     digit5
@join1:
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
        jmp     unused_BuyAmmoMoveCursor_B5D4

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyAmmoMoveCursor
unused_BuyAmmoMoveCursor:
        ldy     cursor
        lda     unused_BuyAmmoMoveCursor_tbl,y
        sta     obj1X

; <<<< end of unused code
unused_BuyAmmoMoveCursor_B5D4:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_BuyAmmoMoveCursor_B5D9:
        rts

; -----------------------------------------------------------------------------
; BuyAmmoConfirm
BuyAmmoConfirm:
        jsr     HideDigitsAmmo
        jsr     j_UpdateSprites
        lda     digit4
        sta     tmpA
        lda     digit5
        asl     a
        sta     digit3
        asl     a
        asl     a
        clc
        adc     digit3
        adc     tmpA
        sta     tmpA
        jsr     LimitAmmo
        lda     screenDone
        bne     @exit
        jsr     PayAmmo
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitAmmo - At most 99 boxes.
LimitAmmo:
        lda     tmpA
        clc
        adc     ammoBoxes
        cmp     #$63
        beq     @exit
        bcc     @exit
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayAmmo
PayAmmo:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceAmmo
        sta     mul16B
        lda     priceAmmoHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     ammoBoxes
        sta     ammoBoxes
        lda     ammoBoxes
        sta     mulA
        lda     #$14
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     bullets
        lda     mulResHi
        sta     bulletsHi
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyTonguesInput
BuyTonguesInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyTonguesConfirm
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        dec     digit5,x
        bpl     @join1
        lda     #$03
        sta     digit5,x
        bne     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        inc     digit5,x
        lda     digit5,x
        cmp     #KEY_DOWN
        bcc     @join1
        lda     #$00
        sta     digit5,x
@join1:
        txa
        asl     a
        asl     a
        asl     a
        clc
        adc     #$10
        tay
        lda     digit5,x
        sta     obj0Frame,y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyAxlesInput
BuyAxlesInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyAxlesConfirm
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        dec     digit5,x
        bpl     @join1
        lda     #$03
        sta     digit5,x
        bne     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        inc     digit5,x
        lda     digit5,x
        cmp     #KEY_DOWN
        bcc     @join1
        lda     #$00
        sta     digit5,x
@join1:
        txa
        asl     a
        asl     a
        asl     a
        clc
        adc     #$10
        tay
        lda     digit5,x
        sta     obj0Frame,y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyWheelsInput
BuyWheelsInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyWheelsConfirm
        jmp     @exit
@skip2:
        cmp     #KEY_DOWN
        bne     @skip3
        dec     digit5,x
        bpl     @join1
        lda     #$03
        sta     digit5,x
        bne     @join1
@skip3:
        cmp     #KEY_UP
        bne     @exit
        inc     digit5,x
        lda     digit5,x
        cmp     #KEY_DOWN
        bcc     @join1
        lda     #$00
        sta     digit5,x
@join1:
        txa
        asl     a
        asl     a
        asl     a
        clc
        adc     #$10
        tay
        lda     digit5,x
        sta     obj0Frame,y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; WheelsCountInit
WheelsCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; BuyWheelsConfirm
BuyWheelsConfirm:
        jsr     HideDigitWheels
        jsr     j_UpdateSprites
        lda     digit5
        sta     tmpA
        jsr     LimitWheels
        lda     screenDone
        bne     @exit
        jsr     PayWheels
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitWheels
LimitWheels:
        lda     tmpA
        clc
        adc     wheels
        cmp     #$03
        beq     @exit
        bcc     @exit
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayWheels
PayWheels:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceWheel
        sta     mul16B
        lda     priceWheelHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     wheels
        sta     wheels
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; AxlesCountInit
AxlesCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; BuyAxlesConfirm
BuyAxlesConfirm:
        jsr     HideDigitAxles
        jsr     j_UpdateSprites
        lda     digit5
        sta     tmpA
        jsr     LimitAxles
        lda     screenDone
        bne     @exit
        jsr     PayAxles
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitAxles
LimitAxles:
        lda     tmpA
        clc
        adc     axles
        cmp     #$03
        beq     @exit
        bcc     @exit
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayAxles
PayAxles:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceAxle
        sta     mul16B
        lda     priceAxleHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     axles
        sta     axles
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; TonguesCountInit
TonguesCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; BuyTonguesConfirm
BuyTonguesConfirm:
        jsr     HideDigitTongues
        jsr     j_UpdateSprites
        lda     digit5
        sta     tmpA
        jsr     LimitTongues
        lda     screenDone
        bne     @exit
        jsr     PayTongues
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitTongues - BUG: shows message 6, "3 wagon axles", instead of 7.
LimitTongues:
        lda     tmpA
        clc
        adc     tongues
        cmp     #$03
        beq     @exit
        bcc     @exit
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayTongues
PayTongues:
        lda     tmpA
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     priceTongue
        sta     mul16B
        lda     priceTongueHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     tongues
        sta     tongues
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; FoodCountInit
FoodCountInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

unused_BuyFoodLeftRight_tbl:
        .byte   $8C, $8C, $8C, $8C

; -----------------------------------------------------------------------------
; BuyFoodInput
BuyFoodInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_BuyFoodLeftRight_BB93
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_BuyFoodLeftRight_BB0E
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     BuyFoodConfirm
@skip2:
        jmp     unused_BuyFoodLeftRight_BB93

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_BuyFoodLeftRight
unused_BuyFoodLeftRight:
        cmp     #$02
        bne     @skip2
        dec     cursor
        bmi     @skip1
@loop1:
        jmp     unused_BuyFoodLeftRight_BB85
@skip1:
        lda     #$00
        sta     cursor
        beq     @loop1
@skip2:
        cmp     #$01
        bne     unused_BuyFoodLeftRight_BB0E
        inc     cursor
        lda     cursor
        cmp     #$04
        bcc     unused_BuyFoodLeftRight_BB85
        lda     #$03
        sta     cursor
        bne     unused_BuyFoodLeftRight_BB85

; <<<< end of unused code
unused_BuyFoodLeftRight_BB0E:
        cmp     #$04
        bne     @skip1
        lda     digit4
        bne     @join1
        lda     digit5
        bne     @join1
        lda     #$02
        sta     digit5
        lda     #$00
        sta     digit4
        beq     @join3
@join1:
        dec     digit4
        bpl     @join3
        lda     #$09
        sta     digit4
        dec     digit5
        bpl     @join3
        lda     #$09
        sta     digit5
        bne     @join3
@skip1:
        cmp     #$08
        bne     unused_BuyFoodLeftRight_BB93
        lda     digit4
        bne     @join2
        lda     digit5
        cmp     #$02
        bne     @join2
        lda     #$00
        sta     digit5
        sta     digit4
        beq     @join3
@join2:
        inc     digit4
        lda     digit4
        cmp     #$0A
        bcc     @join3
        lda     #$00
        sta     digit4
        inc     digit5
        lda     digit5
        cmp     #$0A
        bcc     @join3
        lda     #$00
        sta     digit5
@join3:
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
        jmp     unused_BuyFoodLeftRight_BB8E

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code
unused_BuyFoodLeftRight_BB85:
        ldy     cursor
        lda     unused_BuyFoodLeftRight_tbl,y
        sta     obj1X

; <<<< end of unused code
unused_BuyFoodLeftRight_BB8E:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_BuyFoodLeftRight_BB93:
        rts

; -----------------------------------------------------------------------------
; BuyFoodConfirm
BuyFoodConfirm:
        jsr     HideDigits4
        jsr     j_UpdateSprites
        lda     digit2
        sta     tmpA
        lda     #$00
        sta     tmpB
        lda     digit5
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     #$E8
        sta     mul16B
        lda     #$03
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        clc
        adc     tmpA
        sta     tmpA
        lda     mul40Res1
        adc     tmpB
        sta     tmpB
        lda     digit4
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     #$64
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        clc
        adc     tmpA
        sta     tmpA
        lda     mul40Res1
        adc     tmpB
        sta     tmpB
        lda     digit3
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     #$0A
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        clc
        adc     tmpA
        sta     tmpA
        lda     mul40Res1
        adc     tmpB
        sta     tmpB
        jsr     LimitFood
        lda     screenDone
        bne     @exit
        jsr     PayFood
@exit:
        rts

; -----------------------------------------------------------------------------
; LimitFood - At most 2000 pounds.
LimitFood:
        lda     tmpA
        clc
        adc     food
        sta     tmpC
        lda     tmpB
        adc     foodHi
        sta     tmpD
        lda     tmpD
        cmp     #$07
        beq     @skip1
        bcs     @skip2
        bcc     @exit
@skip1:
        lda     tmpC
        cmp     #$D1
        bcc     @exit
@skip2:
        lda     #$08
        sta     msgItem
        jsr     DrawMessage
        lda     #$11
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        lda     joy
        bne     @skip3
        sta     joyPrev
        jmp     @loop1
@skip3:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PayFood
PayFood:
        lda     tmpA
        sta     mul24A
        lda     tmpB
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     priceFood
        sta     mul16B
        lda     priceFoodHi
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     mul40Res2
        sta     num32_2
        jsr     CheckAfford
        lda     screenDone
        bne     @exit
        lda     tmpA
        clc
        adc     food
        sta     food
        lda     tmpB
        adc     foodHi
        sta     foodHi
        lda     cash
        sec
        sbc     num32
        sta     cash
        lda     cash1
        sbc     num32_1
        sta     cash1
        lda     cash2
        sbc     num32_2
        sta     cash2
        lda     #$06
        sta     submode
        lda     #$10
        sta     msgItem
        sta     screenDone
        jsr     DrawMessage
        lda     #$12
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; MapInput - Left/Right scroll the map.
MapInput:
        lda     animTimer
        bne     @exit
        lda     #$03
        sta     animTimer
        lda     joy
        cmp     #$10
        bne     @skip1
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
        lda     #$01
        sta     screenDone
        bne     @exit
@skip1:
        cmp     #$02
        bne     @skip2
        lda     scrollX
        sec
        sbc     #$04
        bpl     @join1
        lda     #$00
        beq     @join1
@skip2:
        cmp     #$01
        bne     @exit
        lda     scrollX
        clc
        adc     #$04
        cmp     #$80
        bcc     @join1
        lda     #$80
@join1:
        sta     scrollX
        clc
        adc     #$20
        sta     obj0X
        lda     scrollX
        clc
        adc     #$00
        sta     obj20X
        lda     scrollX
        clc
        adc     #$F0
        sta     obj21X
        lda     #$00
        adc     #$00
        sta     obj21XHi
        jsr     MapEdgeArrows
@exit:
        rts

; First scroll position, by landmark
MapStartScroll:
        .byte   $80, $80, $80, $80, $80, $80, $80, $40, $40, $40, $40, $40, $40, $00, $00, $00, $00

; -----------------------------------------------------------------------------
; InitMapScroll
InitMapScroll:
        ldx     landmark
        lda     MapStartScroll,x
        sta     scrollX
        rts

; -----------------------------------------------------------------------------
; BlankScreen3
BlankScreen3:
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        rts

; -----------------------------------------------------------------------------
; PlaceMapSprites
PlaceMapSprites:
        lda     scrollX
        clc
        adc     #$20
        sta     obj0X
        lda     scrollX
        clc
        adc     #$00
        sta     obj20X
        lda     #$00
        sec
        sbc     scrollX
        clc
        adc     #$F0
        sta     obj21X
        lda     #$00
        adc     #$00
        sta     obj21XHi
        jsr     MapEdgeArrows
        jsr     MapHidePassed
        lda     #$FF
        cmp     obj16Sprite
        beq     @exit
        sta     obj18Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; MapHidePassed - Show the wagon route covered so far.
MapHidePassed:
        lda     landmark
        beq     @exit
        lda     #$00
        sta     tmpA
@loop1:
        lda     tmpA
        asl     a
        asl     a
        asl     a
        tay
        lda     TrailLegs,y
        tax
        lda     graveHere,x
        beq     @join1
        iny
        lda     TrailLegs,y
        tax
        lda     graveHere,x
        beq     @join1
        iny
        iny
        lda     TrailLegs,y
        clc
        adc     #$01
        asl     a
        asl     a
        asl     a
        tax
        lda     #$09
        sta     objects,x
@join1:
        inc     tmpA
        lda     tmpA
        cmp     #$14
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; MapEdgeArrows
MapEdgeArrows:
        lda     scrollX
        bne     @skip1
        ora     #$FF
        bne     @skip2
@skip1:
        lda     #$0C
@skip2:
        sta     obj20Sprite
        lda     scrollX
        cmp     #$80
        bne     @skip3
        ora     #$FF
        bne     @skip4
@skip3:
        lda     #$0C
@skip4:
        sta     obj21Sprite
        rts

; Screen number of the store, by landmark
FortScreen:
        .byte   47, 47, 47, 48, 48, 49, 49, 49, 49, 50, 50, 51, 51, 52, 52, 53, 53, 53, 53, 53

FortNameMsg:
        .byte   1, 1, 1, 2, 2, 3, 3, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 7, 7, 7
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255
        .byte   255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255

.endscope
