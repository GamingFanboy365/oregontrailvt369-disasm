; =============================================================================
; Bank $36: river crossings and the Columbia raft ride
; =============================================================================

.segment "BANK36"
.scope Bank36
BANK = $36

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate
ClearTileMap:        thunk   Far_ClearTileMap        ; not used in this bank
BinToDigits:         thunk   Far_BinToDigits
DrawMoneyRight:      thunk   Far_DrawMoneyRight        ; not used in this bank
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight        ; not used in this bank
DayToMonth:          thunk   Far_DayToMonth        ; not used in this bank
WrapYear:            thunk   Far_WrapYear
InitCash:            thunk   Far_InitCash        ; not used in this bank
DrawString:          thunk   Far_DrawString
UploadTileMap:       thunk   Far_UploadTileMap
UploadTileMap2:      thunk   Far_UploadTileMap2        ; not used in this bank
DrawText224:         thunk   Far_DrawText224        ; not used in this bank
DrawStringAlt:       thunk   Far_DrawStringAlt        ; not used in this bank
UpdateHealth:        thunk   Far_UpdateHealth        ; not used in this bank
UpdateWeather:       thunk   Far_UpdateWeather
UpdateGround:        thunk   Far_UpdateGround
DrawTextBox:         thunk   Far_DrawTextBox
ClampFood:           thunk   Far_ClampFood        ; not used in this bank
unused_ClampOxen:    thunk   Far_unused_ClampOxen        ; not used in this bank
ClampWheels:         thunk   Far_ClampWheels        ; not used in this bank
ClampAxles:          thunk   Far_ClampAxles        ; not used in this bank
ClampTongues:        thunk   Far_ClampTongues        ; not used in this bank
DrawBox1:            thunk   Far_DrawBox1
DrawBox2:            thunk   Far_DrawBox2
DrawBox3:            thunk   Far_DrawBox3
DrawBox4:            thunk   Far_DrawBox4
DrawBox5:            thunk   Far_DrawBox5
DrawBox6:            thunk   Far_DrawBox6
DrawBox7:            thunk   Far_DrawBox7
DrawBox8:            thunk   Far_DrawBox8
DrawBox9:            thunk   Far_DrawBox9
DrawBox10:           thunk   Far_DrawBox10
RemoveVictim:        thunk   Far_RemoveVictim
DrawDateTop:         thunk   Far_DrawDateTop        ; not used in this bank
DrawDateAlt:         thunk   Far_DrawDateAlt        ; not used in this bank
DrawMoneyDot:        thunk   Far_DrawMoneyDot        ; not used in this bank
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
ClearMsgBuf:         thunk   Far_ClearMsgBuf
StartLeg:            thunk   Far_StartLeg        ; not used in this bank
FindLeg:             thunk   Far_FindLeg        ; not used in this bank
PickVictim:          thunk   Far_PickVictim

; -----------------------------------------------------------------------------
; Scr_River - "You must cross the river."
Scr_River:
        lda     #$00
        sta     screenDone
        lda     #SCR_TITLE
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_RIVER
        sta     msgGroup
        lda     #$00
        sta     msgSub
        jsr     PickRiverName
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawRiverDate
        jsr     UpdateWeather
        jsr     UpdateGround
        jsr     ComputeRiver
        jsr     DrawRiverSize
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     RiverInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverMenu - Ford, caulk, ferry/guide, wait, get information.
Scr_RiverMenu:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        jsr     BlankScreen6
        lda     #$04
        sta     menuMax
        lda     #$01
        sta     msgSub
        lda     landmark
        cmp     #$02
        beq     @skip1
        cmp     #$0C
        beq     @skip2
        lda     #$00
        beq     @join1
@skip1:
        lda     #$03
        sta     menuMax
        lda     #$01
        bne     @join1
@skip2:
        lda     #$02
@join1:
        sta     msgItem
        jsr     DrawMessage
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawRiverDate
        jsr     UpdateWeather
        jsr     UpdateGround
        jsr     ComputeRiver
        jsr     DrawRiverWeather
        jsr     DrawRiverSize2
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     RiverMenuObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        lda     landmark
        cmp     #$02
        beq     @skip3
        jsr     RiverMenuInput5
        jmp     @skip4
@skip3:
        jsr     RiverMenuInput4
@skip4:
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_RiverHelp
Scr_RiverHelp:
        lda     #$00
        sta     screenDone
        lda     #$06
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     RiverHelpInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverFord
Scr_RiverFord:
        lda     #$00
        sta     screenDone
        lda     #SCR_RIVER_CROSSING
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     FordObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
        jsr     AnimateCrossing
        jsr     ClearMsgBuf
        jsr     FordOutcome
        lda     #MSG_RIVER
        sta     msgGroup
        lda     #$06
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     RiverDoneInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverCaulk
Scr_RiverCaulk:
        lda     #$00
        sta     screenDone
        lda     #SCR_RIVER_CROSSING
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     CaulkObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
        jsr     AnimateCrossing
        jsr     ClearMsgBuf
        jsr     CaulkOutcome
        lda     #MSG_RIVER
        sta     msgGroup
        lda     #$06
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     RiverDoneInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverFerryAsk - Ferry price or the Shoshoni guide.
Scr_RiverFerryAsk:
        lda     #$00
        sta     screenDone
        jsr     BlankScreen6
        lda     #$04
        sta     msgSub
        lda     landmark
        cmp     #$0C
        beq     @skip1
        lda     #$01
        bne     @skip2
@skip1:
        lda     #$03
@skip2:
        sta     msgItem
        jsr     DrawMessage
        jsr     RollFerryWait
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     FerryAskObjects
        jsr     PlaceFerryYesNo
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     FerryAskInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverWait
Scr_RiverWait:
        lda     #$00
        sta     screenDone
        lda     #$05
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     RiverWaitInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RiverFerry
Scr_RiverFerry:
        lda     #$00
        sta     screenDone
        lda     #SCR_RIVER_CROSSING
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     FerryObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
        jsr     AnimateCrossing
        jsr     ClearMsgBuf
        jsr     FerryOutcome
        lda     #MSG_RIVER
        sta     msgGroup
        lda     #$06
        sta     msgSub
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     RiverDoneInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_RaftColumbia - Rafting down the Columbia River.
Scr_RaftColumbia:
        lda     #$00
        sta     screenDone
        sta     raftMissed
        lda     #SCR_RAFT
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        lda     #$09
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     RaftObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        lda     #<RockTable
        sta     rockPtr
        lda     #>RockTable
        sta     rockPtrHi
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     RaftMoveRocks
        jsr     RaftInput
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        rts

; -----------------------------------------------------------------------------
; DrawRiverDate
DrawRiverDate:
        lda     #$8C
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; RiverInput
RiverInput:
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
        lda     #$06
        sta     submode
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$FF
        sta     screenDone
@exit:
        rts

RiverMenuSelect5_tbl:
        .byte   $08, $09, $0A, $0B, $07

; -----------------------------------------------------------------------------
; RiverMenuSelect5
RiverMenuSelect5:
        ldx     menuIndex
        lda     RiverMenuSelect5_tbl,x
        sta     submode
        sta     screenDone
        lda     #MODE_LANDMARK
        sta     mode
        rts

RiverMenuInput5_tbl:
        .byte   $6E, $76, $86, $8E, $9E

; -----------------------------------------------------------------------------
; RiverMenuInput5
RiverMenuInput5:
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
        lda     #SND_CURSOR
        jsr     j_PlaySound
        jsr     RiverMenuSelect5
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
        lda     RiverMenuInput5_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

RiverMenuSelect4_tbl:
        .byte   $08, $09, $0B, $07

; -----------------------------------------------------------------------------
; RiverMenuSelect4
RiverMenuSelect4:
        ldx     menuIndex
        lda     RiverMenuSelect4_tbl,x
        sta     submode
        sta     screenDone
        lda     #MODE_LANDMARK
        sta     mode
        rts

RiverMenuInput4_tbl:
        .byte   $6E, $76, $86, $96

; -----------------------------------------------------------------------------
; RiverMenuInput4 - The Big Blue has no ferry: four choices.
RiverMenuInput4:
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
        jsr     RiverMenuSelect4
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
        lda     RiverMenuInput4_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; RiverWaitInput
RiverWaitInput:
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
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$06
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; RiverDoneInput
RiverDoneInput:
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
        lda     milesTotal
        clc
        adc     #$01
        sta     milesTotal
        lda     milesTotalHi
        adc     #$00
        sta     milesTotalHi
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$00
        sta     submode
@exit:
        rts

; -----------------------------------------------------------------------------
; RiverHelpInput
RiverHelpInput:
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
        inc     msgItem
        lda     msgItem
        cmp     #KEY_DOWN
        bcc     @join1
        ldx     landmark
        cpx     #$0C
        bne     @skip2
        cmp     #$05
        bcc     @join1
@skip2:
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$06
        sta     submode
        sta     screenDone
        bne     @exit
@join1:
        lda     #$06
        sta     msgSub
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawRiverWeather
DrawRiverWeather:
        lda     weather
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #$2C
        sta     textPtr
        lda     #$D9
        adc     #$00
        sta     textPtrHi
        lda     #$2E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; Base width (feet) and depth (tenths of a foot), by landmark
RiverBase:
        .word   500, 300
        .word   500, 300
        .word   250, 225
        .word   500, 300
        .word   500, 300
        .word   500, 300
        .word   500, 300
        .word   500, 300
        .word   400, 2000
        .word   500, 300
        .word   500, 300
        .word   500, 300
        .word   1000, 600

; -----------------------------------------------------------------------------
; ComputeRiver - Width and depth from the base values and groundWater.
ComputeRiver:
        lda     landmark
        asl     a
        asl     a
        tax
        lda     RiverBase,x
        sta     riverWidth
        inx
        lda     RiverBase,x
        sta     riverWidthHi
        inx
        lda     RiverBase,x
        sta     riverDepth
        inx
        lda     RiverBase,x
        sta     riverDepthHi
        lda     groundWater
        sta     tmpA
        lda     groundWaterHi
        sta     tmpB
        lda     tmpA
        sta     divNum
        lda     tmpB
        sta     divNumHi
        lda     #$E0
        sta     divDen
        lda     #$2E
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     tmpA
        lda     divNumHi
        sta     tmpB
        lsr     tmpB
        ror     tmpA
        lsr     tmpB
        ror     tmpA
        lda     divNum
        clc
        adc     tmpA
        sta     tmpA
        lda     divNumHi
        adc     tmpB
        sta     tmpB
        lda     riverDepth
        clc
        adc     tmpA
        sta     riverDepth
        lda     riverDepthHi
        adc     tmpB
        sta     riverDepthHi
        lda     divNum
        sta     mulA
        lda     #$0F
        sta     mulB
        jsr     j_Multiply8
        lda     riverWidth
        clc
        adc     mulRes
        sta     riverWidth
        lda     riverWidthHi
        adc     mulResHi
        sta     riverWidthHi
        rts

; -----------------------------------------------------------------------------
; DrawRiverSize
DrawRiverSize:
        lda     riverWidth
        sta     num32
        lda     riverWidthHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$ED
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawFeet
        lda     riverDepth
        sta     num32
        lda     riverDepthHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$07
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawTenthsFeet
        rts

; -----------------------------------------------------------------------------
; DrawRivL1
DrawRivL1:
        lda     digit2
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DrawRivL2
DrawRivL2:
        jsr     DrawRivL1
        rts

; -----------------------------------------------------------------------------
; DrawRivL3
DrawRivL3:
        lda     digit3
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        jsr     DrawRivL2
        rts

; -----------------------------------------------------------------------------
; DrawFeet
DrawFeet:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     num32
        sec
        sbc     #$E8
        sta     cmp32
        lda     num32_1
        sbc     #$03
        sta     cmp32_1
        bcs     @join1
        lda     num32_2
        bne     @join1
        jsr     DrawRivL2
        jmp     @skip1
@join1:
        lda     num32
        sec
        sbc     #$10
        sta     cmp32
        lda     num32_1
        sbc     #$27
        sta     cmp32_1
        lda     num32_2
        sbc     #$00
        sta     cmp32_2
        bcs     @exit
        jsr     DrawRivL3
@skip1:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     digit1
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     digit0
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTenthsFeet
DrawTenthsFeet:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     num32
        sec
        sbc     #$E8
        sta     cmp32
        lda     num32_1
        sbc     #$03
        sta     cmp32_1
        bcs     @join1
        lda     num32_2
        bne     @join1
        jsr     DrawRivL2
        jmp     @skip1
@join1:
        lda     num32
        sec
        sbc     #$10
        sta     cmp32
        lda     num32_1
        sbc     #$27
        sta     cmp32_1
        lda     num32_2
        sbc     #$00
        sta     cmp32_2
        bcs     @exit
        jsr     DrawRivL3
@skip1:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     #<DrawMoneyInline_tbl
        sta     glyphEntry
        lda     #>DrawMoneyInline_tbl
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     digit1
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawRiverSize2
DrawRiverSize2:
        lda     riverWidth
        sta     num32
        lda     riverWidthHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$4E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawFeet
        lda     riverDepth
        sta     num32
        lda     riverDepthHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$6E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTenthsFeet
        rts

; -----------------------------------------------------------------------------
; FerryAskObjects
FerryAskObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<FerryAskObjects_list
        sta     ptr0
        lda     #>FerryAskObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

FerryAskObjects_list:
        .byte   2
        object  SPR_CURSOR, 0, 0, 104, 138
        object  OBJ_OFF, 0, 0, 104, 136

; -----------------------------------------------------------------------------
; RiverMenuObjects
RiverMenuObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<RiverMenuObjects_list
        sta     ptr0
        lda     #>RiverMenuObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

RiverMenuObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 170, 183
        object  SPR_POINTER, 0, 0, 12, 110

; 0 smooth, 1 muddy, 2 rough
RiverBottom:
        .byte   $00, $00, $01, $00, $00, $00, $00, $00, $02, $00, $00, $00, $01

; -----------------------------------------------------------------------------
; FordOutcome - By depth: safe, wet, or swamped.
FordOutcome:
        ldx     landmark
        lda     RiverBottom,x
        sta     riverBottom
        lda     riverDepth
        sec
        sbc     #$FA
        lda     riverDepthHi
        sbc     #$00
        bcc     @skip2
        lda     riverDepth
        sec
        sbc     #$F4
        lda     riverDepthHi
        sbc     #$01
        bcc     @skip1
        jsr     FordTooDeep
        jmp     @exit
@skip1:
        jsr     FordSwamped
        jmp     @exit
@skip2:
        jsr     FordShallow
@exit:
        rts

; -----------------------------------------------------------------------------
; FordSafe
FordSafe:
        jsr     AnimateFerry
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::FordSafe_txt
        sta     ptr0
        lda     #>Bank39::FordSafe_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$1C
        bcc     @loop1
        jsr     DrawBox1
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        rts

; -----------------------------------------------------------------------------
; FordShallow
FordShallow:
        lda     riverBottom
        beq     @skip2
        cmp     #$01
        beq     @skip1
        jsr     FordRough
        jmp     @exit
@skip1:
        jsr     FordMuddy
        jmp     @exit
@skip2:
        jsr     FordSafe
@exit:
        rts

; -----------------------------------------------------------------------------
; FordMuddy
FordMuddy:
        lda     rng0
        cmp     #$67
        bcc     @skip1
        jsr     FordSafe
        jmp     @exit
@skip1:
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::FordMuddy_txt
        sta     ptr0
        lda     #>Bank39::FordMuddy_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$1C
        bcc     @loop1
        jsr     DrawBox1
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
@exit:
        rts

LoseGoodsFord_txt:
        .byte   " Your wagon overturned.     "
        .byte   " You lost:                  "

; -----------------------------------------------------------------------------
; LoseGoodsFord
LoseGoodsFord:
        lda     #<LoseGoodsFord_txt
        sta     ptr0
        lda     #>LoseGoodsFord_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        rts

DigitChars:
        .byte   "0123456789"

; -----------------------------------------------------------------------------
; LoseClothing
LoseClothing:
        lda     rng1
        sta     divNum
        lda     clothing
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip1
        clc
        adc     divDen
        sta     divNum
@skip1:
        jsr     j_Divide8
        lda     divRem
        bne     @skip2
        lda     #$01
@skip2:
        sta     eventCount
        cmp     #$0A
        bcc     @skip3
        lda     eventCount
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     msgLen
        clc
        adc     #$06
        tax
        ldy     digit1
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     DigitChars,y
        bne     @skip4
@skip3:
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
@skip4:
        sta     msgBuf,x
        inx
        lda     #<LoseClothing_txt
        sta     ptr0
        lda     #>LoseClothing_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     clothing
        sec
        sbc     eventCount
        sta     clothing
        rts

LoseClothing_txt:
        .byte   " set(s) of clothing "

; -----------------------------------------------------------------------------
; MaybeLoseClothing
MaybeLoseClothing:
        lda     clothing
        bne     @skip1
        jmp     @exit
@skip1:
        jsr     LoseClothing
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

; -----------------------------------------------------------------------------
; LoseBullets
LoseBullets:
        lda     rng2
        sta     divNum
        lda     bullets
        beq     @skip1
        cmp     #$64
        bcc     @skip2
@skip1:
        lda     #$64
@skip2:
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip3
        clc
        adc     divDen
        sta     divNum
@skip3:
        jsr     j_Divide8
        lda     divRem
        bne     @skip4
        lda     #$01
@skip4:
        sta     eventCount
        cmp     #$0A
        bcc     @skip5
        lda     eventCount
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     msgLen
        clc
        adc     #$06
        tax
        ldy     digit1
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     DigitChars,y
        bne     @skip6
@skip5:
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
@skip6:
        sta     msgBuf,x
        inx
        lda     #<LoseBullets_txt
        sta     ptr0
        lda     #>LoseBullets_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     bullets
        sec
        sbc     eventCount
        sta     bullets
        lda     bulletsHi
        sbc     #$00
        sta     bulletsHi
        rts

LoseBullets_txt:
        .byte   " Bullet(s)          "

; -----------------------------------------------------------------------------
; MaybeLoseBullets
MaybeLoseBullets:
        lda     bullets
        bne     @join1
        lda     bulletsHi
        bne     @join1
        jmp     @exit
@join1:
        jsr     LoseBullets
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

LoseWheels_txt:
        .byte   " wagon wheel(s)     "

; -----------------------------------------------------------------------------
; LoseWheels
LoseWheels:
        lda     rng0
        sta     divNum
        lda     wheels
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip1
        clc
        adc     divDen
        sta     divNum
@skip1:
        jsr     j_Divide8
        lda     divRem
        bne     @skip2
        lda     #$01
@skip2:
        sta     eventCount
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        lda     #<LoseWheels_txt
        sta     ptr0
        lda     #>LoseWheels_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     wheels
        sec
        sbc     eventCount
        sta     wheels
        rts

; -----------------------------------------------------------------------------
; MaybeLoseWheels
MaybeLoseWheels:
        lda     wheels
        bne     @skip1
        jmp     @exit
@skip1:
        jsr     LoseWheels
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

LoseAxles_txt:
        .byte   " wagon axle(s)      "

; -----------------------------------------------------------------------------
; LoseAxles
LoseAxles:
        lda     rng0
        sta     divNum
        lda     axles
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip1
        clc
        adc     divDen
        sta     divNum
@skip1:
        jsr     j_Divide8
        lda     divRem
        bne     @skip2
        lda     #$01
@skip2:
        sta     eventCount
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        lda     #<LoseAxles_txt
        sta     ptr0
        lda     #>LoseAxles_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     axles
        sec
        sbc     eventCount
        sta     axles
        rts

; -----------------------------------------------------------------------------
; MaybeLoseAxles
MaybeLoseAxles:
        lda     axles
        bne     @skip1
        jmp     @exit
@skip1:
        jsr     LoseAxles
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

LoseTongues_txt:
        .byte   " wagon tongue(s)    "

; -----------------------------------------------------------------------------
; LoseTongues
LoseTongues:
        lda     rng0
        sta     divNum
        lda     tongues
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip1
        clc
        adc     divDen
        sta     divNum
@skip1:
        jsr     j_Divide8
        lda     divRem
        bne     @skip2
        lda     #$01
@skip2:
        sta     eventCount
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        lda     #<LoseTongues_txt
        sta     ptr0
        lda     #>LoseTongues_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     tongues
        sec
        sbc     eventCount
        sta     tongues
        rts

; -----------------------------------------------------------------------------
; MaybeLoseTongues
MaybeLoseTongues:
        lda     tongues
        bne     @skip1
        jmp     @exit
@skip1:
        jsr     LoseTongues
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

; -----------------------------------------------------------------------------
; LoseFood
LoseFood:
        lda     rng3
        sta     divNum
        lda     food
        beq     @skip1
        cmp     #$64
        bcc     @skip2
@skip1:
        lda     #$64
@skip2:
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip3
        clc
        adc     divDen
        sta     divNum
@skip3:
        jsr     j_Divide8
        lda     divRem
        bne     @skip4
        lda     #$01
@skip4:
        sta     eventCount
        cmp     #$0A
        bcc     @skip5
        lda     eventCount
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     msgLen
        clc
        adc     #$06
        tax
        ldy     digit1
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     DigitChars,y
        bne     @skip6
@skip5:
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
@skip6:
        sta     msgBuf,x
        inx
        lda     #<LoseFood_txt
        sta     ptr0
        lda     #>LoseFood_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     food
        sec
        sbc     eventCount
        sta     food
        lda     foodHi
        sbc     #$00
        sta     foodHi
        rts

LoseFood_txt:
        .byte   " pound(s) of food.  "

; -----------------------------------------------------------------------------
; MaybeLoseFood
MaybeLoseFood:
        lda     food
        bne     @join1
        lda     foodHi
        bne     @join1
        jmp     @exit
@join1:
        jsr     LoseFood
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawBoxForLength - Box size from msgLen.
DrawBoxForLength:
        lda     msgLen
        cmp     #$1C
        beq     @skip3
        cmp     #$38
        beq     @skip4
        cmp     #$54
        beq     @skip5
        cmp     #$70
        beq     @skip6
        cmp     #$8C
        beq     @skip7
        cmp     #$A8
        beq     @skip8
        cmp     #$C4
        beq     @skip9
        cmp     #$E0
        beq     @skip2
        cmp     #$FC
        beq     @skip1
        jsr     DrawBox10
        lda     #$0A
        bne     @join1
@skip1:
        jsr     DrawBox9
        lda     #$09
        bne     @join1
@skip2:
        jsr     DrawBox8
        lda     #$08
        bne     @join1
@skip3:
        jsr     DrawBox1
        lda     #$01
        bne     @join1
@skip4:
        jsr     DrawBox2
        lda     #$02
        bne     @join1
@skip5:
        jsr     DrawBox3
        lda     #$03
        bne     @join1
@skip6:
        jsr     DrawBox4
        lda     #$04
        bne     @join1
@skip7:
        jsr     DrawBox5
        lda     #$05
        bne     @join1
@skip8:
        jsr     DrawBox6
        lda     #$06
        bne     @join1
@skip9:
        jsr     DrawBox7
        lda     #$07
@join1:
        sta     blkH
        rts

; -----------------------------------------------------------------------------
; FordRough
FordRough:
        lda     rng0
        cmp     #$29
        bcs     @join1
        ldx     #$00
@loop1:
        lda     clothing,x
        bne     @skip1
        inx
        cpx     #$0C
        bcc     @loop1
        bcs     @join1
@skip1:
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsFord
        jsr     DrawBoxForLength
        jmp     @skip2
@join1:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::FordRough_txt
        sta     ptr0
        lda     #>Bank39::FordRough_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop2:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop2
        jsr     DrawBox2
        lda     #$02
        sta     blkH
@skip2:
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        rts

LoseGoodsDeep_txt:
        .byte   " The river is too deep to   "
        .byte   " ford. You lose:            "

; -----------------------------------------------------------------------------
; LoseGoodsDeep
LoseGoodsDeep:
        lda     #<LoseGoodsDeep_txt
        sta     ptr0
        lda     #>LoseGoodsDeep_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        jsr     MaybeDrown
        rts

; -----------------------------------------------------------------------------
; FordTooDeep
FordTooDeep:
        ldx     #$00
@loop1:
        lda     oxen,x
        bne     @skip1
        inx
        cpx     #$0E
        bcc     @loop1
        jsr     FordSafe
        jmp     @exit
@skip1:
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsDeep
        jsr     DrawBoxForLength
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
@exit:
        rts

DrownMember_txt:
        .byte   " (drowned)      "

; -----------------------------------------------------------------------------
; MaybeDrown
MaybeDrown:
        lda     partyCount
        cmp     #$02
        bcs     @join1
        lda     mode
        cmp     #$05
        beq     @join1
        jmp     @exit
@join1:
        jsr     DrownMember
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

DrownMember_tbl:
        .byte   $0A, $08, $08, $07, $07, $06, $06, $05, $05, $04, $04

; -----------------------------------------------------------------------------
; DrownMember
DrownMember:
        jsr     PickVictim
        lda     #$E0
        clc
        adc     msgLen
        sta     ptr1
        lda     #$04
        adc     #$00
        sta     ptr1Hi
        ldx     victim
        lda     nameLen,x
        sta     textLen
        tay
        lda     DrownMember_tbl,y
        clc
        adc     ptr1
        sta     ptr1
        lda     #$00
        adc     ptr1Hi
        sta     ptr1Hi
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        ldy     #$00
@loop1:
        lda     partyNames,x
        sta     (ptr1),y
        inx
        iny
        cpy     textLen
        bcc     @loop1
        tya
        clc
        adc     ptr1
        sta     ptr1
        lda     ptr1Hi
        adc     #$00
        sta     ptr1Hi
        lda     #<DrownMember_txt
        sta     ptr0
        lda     #>DrownMember_txt
        sta     ptr0Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        cpy     #$10
        bcc     @loop2
        jsr     RemoveVictim
        rts

LoseOxen_txt:
        .byte   " ox(en)             "

; -----------------------------------------------------------------------------
; MaybeLoseOxen
MaybeLoseOxen:
        lda     oxen
        bne     @skip1
        jmp     @exit
@skip1:
        jsr     LoseOxen
        lda     msgLen
        clc
        adc     #$1C
        sta     msgLen
@exit:
        rts

; -----------------------------------------------------------------------------
; LoseOxen
LoseOxen:
        lda     rng0
        sta     divNum
        lda     oxen
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip1
        clc
        adc     divDen
        sta     divNum
@skip1:
        jsr     j_Divide8
        lda     divRem
        bne     @skip2
        lda     #$01
@skip2:
        sta     eventCount
        cmp     #$0A
        bcc     @skip3
        lda     eventCount
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     msgLen
        clc
        adc     #$06
        tax
        ldy     digit1
        lda     DigitChars,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     DigitChars,y
        bne     @skip4
@skip3:
        lda     msgLen
        clc
        adc     #$07
        tax
        ldy     eventCount
        lda     DigitChars,y
@skip4:
        sta     msgBuf,x
        inx
        lda     #<LoseOxen_txt
        sta     ptr0
        lda     #>LoseOxen_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$14
        bcc     @loop1
        lda     oxen
        sec
        sbc     eventCount
        sta     oxen
        rts

LoseGoodsSwamped_txt:
        .byte   " Your wagon became swamped. "
        .byte   " You lost:                  "

; -----------------------------------------------------------------------------
; LoseGoodsSwamped
LoseGoodsSwamped:
        lda     #<LoseGoodsSwamped_txt
        sta     ptr0
        lda     #>LoseGoodsSwamped_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        rts

; -----------------------------------------------------------------------------
; FordSwamped
FordSwamped:
        ldx     #$00
@loop1:
        lda     oxen,x
        bne     @skip1
        inx
        cpx     #$0E
        bcc     @loop1
        jsr     FordSafe
        jmp     @exit
@skip1:
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsSwamped
        jsr     DrawBoxForLength
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
@exit:
        rts

; -----------------------------------------------------------------------------
; CaulkOutcome
CaulkOutcome:
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        lda     riverDepth
        sec
        sbc     #$96
        lda     riverDepthHi
        sbc     #$00
        bcc     @skip3
        lda     riverDepth
        sec
        sbc     #$FA
        lda     riverDepthHi
        sbc     #$00
        bcc     @skip2
        lda     riverDepth
        sec
        sbc     #$F4
        lda     riverDepthHi
        sbc     #$01
        bcc     @skip1
        jsr     CaulkVeryRisky
        jmp     @exit
@skip1:
        jsr     CaulkRisky
        jmp     @exit
@skip2:
        jsr     CaulkSafe
        jmp     @exit
@skip3:
        jsr     CaulkTooShallow
@exit:
        rts

; -----------------------------------------------------------------------------
; CaulkTooShallow
CaulkTooShallow:
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::CaulkTooShallow_txt
        sta     ptr0
        lda     #>Bank39::CaulkTooShallow_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$54
        bcc     @loop1
        jsr     DrawBox1
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$06
        sta     submode
        rts

; -----------------------------------------------------------------------------
; CaulkSafe
CaulkSafe:
        jsr     AnimateFerry
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::CaulkSafe_txt
        sta     ptr0
        lda     #>Bank39::CaulkSafe_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        jsr     DrawBox2
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$02
        sta     blkH
        jsr     DrawTextBox
        rts

LoseGoodsTipped_txt:
        .byte   " Your wagon tipped.         "
        .byte   " You lost:                  "

; -----------------------------------------------------------------------------
; LoseGoodsTipped
LoseGoodsTipped:
        lda     #<LoseGoodsTipped_txt
        sta     ptr0
        lda     #>LoseGoodsTipped_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        jsr     MaybeDrown
        rts

; -----------------------------------------------------------------------------
; CaulkRisky
CaulkRisky:
        lda     rng2
        cmp     #$34
        bcc     @skip1
@loop1:
        jsr     CaulkSafe
        jmp     @exit
@skip1:
        lda     partyCount
        cmp     #$02
        bcc     @loop1
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsTipped
        jsr     DrawBoxForLength
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
@exit:
        rts

; -----------------------------------------------------------------------------
; CaulkVeryRisky
CaulkVeryRisky:
        lda     rng2
        cmp     #$67
        bcc     @skip1
@loop1:
        jsr     CaulkSafe
        jmp     @exit
@skip1:
        lda     partyCount
        cmp     #$02
        bcc     @loop1
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsTipped
        jsr     DrawBoxForLength
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
@exit:
        rts

; -----------------------------------------------------------------------------
; FerryOutcome
FerryOutcome:
        lda     dayOfYear
        clc
        adc     ferryDays
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        lda     ferryDays
        sta     loopDays
@loop1:
        jsr     EatFood
        dec     loopDays
        bne     @loop1
        lda     riverDepth
        sec
        sbc     #$C2
        lda     riverDepthHi
        sbc     #$01
        bcc     @skip1
        jsr     FerryRisky
        jmp     @exit
@skip1:
        jsr     FerrySafe
@exit:
        rts

; -----------------------------------------------------------------------------
; FerrySafe
FerrySafe:
        jsr     AnimateFerry
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::FerrySafe_txt
        sta     ptr0
        lda     #>Bank39::FerrySafe_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        jsr     DrawBox2
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$02
        sta     blkH
        jsr     DrawTextBox
        rts

LoseGoodsFerry_txt:
        .byte   " Your wagon sank.           "
        .byte   " You lost:                  "

; -----------------------------------------------------------------------------
; LoseGoodsFerry
LoseGoodsFerry:
        lda     #<LoseGoodsFerry_txt
        sta     ptr0
        lda     #>LoseGoodsFerry_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        jsr     MaybeDrown
        rts

; -----------------------------------------------------------------------------
; FerryRisky
FerryRisky:
        lda     rng2
        cmp     #$0D
        bcc     @skip1
@loop1:
        jsr     FerrySafe
        jmp     @exit
@skip1:
        lda     partyCount
        cmp     #$02
        bcc     @loop1
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsFerry
        jsr     DrawBoxForLength
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
@exit:
        rts

; -----------------------------------------------------------------------------
; FerryAskInput
FerryAskInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_Y
        bne     @skip2
        jsr     FerryPay
        jmp     @skip3
@skip2:
        cmp     #KEY_N
        bne     @exit
        lda     #$06
        sta     submode
        lda     #$02
        sta     obj1Frame
        lda     #$00
        sta     obj1Sprite
        lda     obj0X
        clc
        adc     #$08
        sta     obj0X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     #$FF
        sta     screenDone
        lda     #MODE_LANDMARK
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; FerryPay - $5.00, or two sets of clothing for the guide.
FerryPay:
        lda     #$01
        sta     obj1Frame
        lda     #$00
        sta     obj1Sprite
        lda     obj0X
        clc
        adc     #$08
        sta     obj0X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        jsr     j_UpdateSprites
        lda     landmark
        cmp     #$0C
        beq     @skip1
        lda     cash
        sec
        sbc     #$F4
        lda     cash1
        sbc     #$01
        lda     cash2
        sbc     #$00
        bcs     @skip4
        lda     #$02
        bne     @skip2
@skip1:
        lda     clothing
        cmp     #$02
        bcs     @skip3
        lda     #$04
@skip2:
        sta     msgItem
        jsr     DrawMessage
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     WaitEnterRiver
        lda     #$06
        bne     @skip6
@skip3:
        lda     clothing
        sec
        sbc     #$02
        sta     clothing
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     WaitEnterRiver
        jmp     @skip5
@skip4:
        lda     cash
        sec
        sbc     #$F4
        sta     cash
        lda     cash1
        sbc     #$01
        sta     cash1
        lda     cash2
        sbc     #$00
        sta     cash2
@skip5:
        lda     #$0C
@skip6:
        sta     submode
        rts

; -----------------------------------------------------------------------------
; WaitEnterRiver
WaitEnterRiver:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     WaitEnterRiver
@skip1:
        cmp     joyPrev
        beq     WaitEnterRiver
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     WaitEnterRiver
        lda     #SND_ENTER
        jsr     j_PlaySound
        rts

; -----------------------------------------------------------------------------
; PlaceFerryYesNo
PlaceFerryYesNo:
        lda     landmark
        cmp     #$0C
        bne     @exit
        lda     #$D0
        sta     obj0X
        sta     obj1X
@exit:
        rts

FerryDays:
        .byte   2, 3, 4, 5

; -----------------------------------------------------------------------------
; RollFerryWait
RollFerryWait:
        lda     landmark
        cmp     #$0C
        beq     @exit
        lda     rng0
        and     #$03
        tax
        lda     FerryDays,x
        sta     ferryDays
        lda     #$F0
        clc
        adc     #$00
        sta     mapPtr
        lda     #$01
        adc     #$08
        sta     mapPtrHi
        lda     ferryDays
        asl     a
        tax
        lda     DigitGlyphs,x
        sta     glyphEntry
        inx
        lda     DigitGlyphs,x
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
@exit:
        rts

; -----------------------------------------------------------------------------
; FordObjects
FordObjects:
        lda     #$15
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<FordObjects_list
        sta     ptr0
        lda     #>FordObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

FordObjects_list:
        .byte   3
        object  SPR_RIVER, 0, 0, 88, 76
        object  SPR_RIVER, 1, 0, 84, 107
        object  OBJ_OFF, 2, 0, 44, 35

; -----------------------------------------------------------------------------
; CaulkObjects
CaulkObjects:
        lda     #$15
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<CaulkObjects_list
        sta     ptr0
        lda     #>CaulkObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

CaulkObjects_list:
        .byte   3
        object  SPR_RIVER, 0, 1, 104, 88
        object  SPR_RIVER, 1, 0, 84, 107
        object  OBJ_OFF, 2, 0, 44, 35

; -----------------------------------------------------------------------------
; FerryObjects
FerryObjects:
        lda     #$15
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<FerryObjects_list
        sta     ptr0
        lda     #>FerryObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

FerryObjects_list:
        .byte   3
        object  SPR_RIVER, 0, 2, 80, 76
        object  SPR_RIVER, 1, 0, 84, 107
        object  OBJ_OFF, 2, 0, 44, 35

; -----------------------------------------------------------------------------
; PickRiverName
PickRiverName:
        lda     landmark
        cmp     #$01
        beq     @skip3
        cmp     #$02
        beq     @skip2
        cmp     #$08
        beq     @skip1
        lda     #$03
        bne     @join1
@skip1:
        lda     #$02
        bne     @join1
@skip2:
        lda     #$01
        bne     @join1
@skip3:
        lda     #$00
        beq     @join1
@join1:
        sta     msgItem
        rts

; -----------------------------------------------------------------------------
; BlankScreen6
BlankScreen6:
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        rts

; -----------------------------------------------------------------------------
; RaftObjects
RaftObjects:
        lda     #$15
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<RaftObjects_list
        sta     ptr0
        lda     #>RaftObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

RaftObjects_list:
        .byte   9
        object  SPR_RAFT, 0, 0, 116, 90
        object  SPR_RAFT, 1, 0, 96, 48
        object  SPR_RAFT, 1, 1, 114, 64
        object  SPR_RAFT, 1, 0, 176, 128
        object  SPR_RAFT, 1, 1, 112, 160
        object  SPR_RAFT, 1, 1, -96, 288
        object  SPR_RAFT, 1, 0, -48, 160
        object  SPR_RAFT, 1, 1, -96, 240
        object  SPR_RAFT, 1, 0, -192, 320
        ; (unreferenced)
        .byte   $00, $60, $30, $FF, $01, $90, $40, $FF, $00, $B0, $80, $FF, $01, $70, $A0, $FF
        .byte   $01, $A0, $A0, $FF, $00, $D0, $20, $FF, $01, $A0, $70, $FF, $00, $40, $C0, $FF

; Raft ride: frame, x, y, $FF for every rock in order of appearance.
; Frames 2 and 3 are the signposts.
RockTable:
        .byte   0, $20, $60, $FF
        .byte   1, $E0, $70, $FF
        .byte   0, $20, $90, $FF
        .byte   0, $50, $C0, $FF
        .byte   1, $E0, $60, $FF
        .byte   0, $30, $80, $FF
        .byte   0, $A0, $80, $FF
        .byte   2, $C0, $C0, $FF
        .byte   1, $90, $40, $FF
        .byte   0, $60, $50, $FF
        .byte   0, $30, $80, $FF
        .byte   0, $40, $C0, $FF
        .byte   1, $D0, $10, $FF
        .byte   1, $90, $40, $FF
        .byte   0, $20, $60, $FF
        .byte   0, $E0, $70, $FF
        .byte   0, $30, $80, $FF
        .byte   0, $B0, $30, $FF
        .byte   1, $30, $50, $FF
        .byte   0, $40, $90, $FF
        .byte   1, $90, $A0, $FF
        .byte   1, $50, $D0, $FF
        .byte   1, $20, $60, $FF
        .byte   0, $D0, $60, $FF
        .byte   0, $90, $90, $FF
        .byte   2, $C0, $C0, $FF
        .byte   1, $60, $30, $FF
        .byte   0, $B0, $30, $FF
        .byte   1, $60, $80, $FF
        .byte   0, $10, $E0, $FF
        .byte   0, $80, $30, $FF
        .byte   1, $D0, $60, $FF
        .byte   1, $30, $70, $FF
        .byte   0, $10, $90, $FF
        .byte   0, $80, $30, $FF
        .byte   0, $50, $40, $FF
        .byte   1, $E0, $50, $FF
        .byte   1, $50, $80, $FF
        .byte   0, $40, $D0, $FF
        .byte   0, $A0, $30, $FF
        .byte   1, $30, $50, $FF
        .byte   0, $40, $70, $FF
        .byte   2, $C0, $C0, $FF
        .byte   1, $60, $30, $FF
        .byte   0, $B0, $30, $FF
        .byte   0, $10, $70, $FF
        .byte   1, $60, $C0, $FF
        .byte   1, $E0, $70, $FF
        .byte   0, $30, $80, $FF
        .byte   0, $B0, $80, $FF
        .byte   0, $40, $C0, $FF
        .byte   0, $B0, $30, $FF
        .byte   1, $30, $50, $FF
        .byte   0, $40, $90, $FF
        .byte   1, $90, $A0, $FF
        .byte   1, $50, $D0, $FF
        .byte   0, $A0, $30, $FF
        .byte   1, $40, $80, $FF
        .byte   3, $B0, $C0, $FF
        .byte   1, $20, $E0, $FF
        .byte   1, $80, $40, $FF
        .byte   0, $90, $50, $FF
        .byte   0, $10, $70, $FF
        .byte   1, $E0, $80, $FF
        .byte   0, $70, $B0, $FF
        .byte   0, $B0, $30, $FF
        .byte   0, $30, $70, $FF
        .byte   1, $40, $80, $FF
        .byte   1, $D0, $50, $FF
        .byte   1, $10, $60, $FF
        .byte   173, $44, $41, $09
        .byte   1, $8D, $44, $41
        .byte   173, $47, $41, $29
        .byte   254, $8D, $47, $41
        .byte   $60

; -----------------------------------------------------------------------------
; RaftMoveRocks
RaftMoveRocks:
        ldx     #$08
@loop1:
        lda     obj0X,x
        clc
        adc     #$02
        sta     obj0X,x
        lda     obj0XHi,x
        adc     #$00
        sta     obj0XHi,x
        cmp     #$01
        bne     @skip1
        jsr     RaftNextRock
        jmp     @join1
@skip1:
        lda     obj0Y,x
        sec
        sbc     #$01
        sta     obj0Y,x
        lda     obj0YHi,x
        sbc     #$00
        sta     obj0YHi,x
        cmp     #$FF
        bne     @join1
        jsr     RaftNextRock
@join1:
        txa
        clc
        adc     #$08
        tax
        cpx     #$48
        bcc     @loop1
        jsr     RaftCheckRocks
        rts

; -----------------------------------------------------------------------------
; RaftCheckShore
RaftCheckShore:
        lda     obj0Y
        cmp     #$74
        bcc     @skip1
        jsr     RaftSouthShore
        jmp     @exit
@skip1:
        jsr     RaftNorthShore
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftNorthShore
RaftNorthShore:
        lda     obj0Y
        asl     a
        cmp     #$6C
        bcs     @exit
        sta     tmpA
        lda     #$6C
        sec
        sbc     tmpA
        cmp     obj0X
        bcc     @exit
        jsr     RaftHitShore
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftSouthShore
RaftSouthShore:
        lda     #$F0
        sec
        sbc     obj0Y
        asl     a
        sta     tmpA
        sec
        sbc     #$18
        cmp     obj0X
        bcs     @exit
        lda     rockPtrHi
        cmp     #$B8
        beq     @skip1
        bcs     @join1
@skip1:
        lda     rockPtr
        cmp     #$D1
        bcs     @join1
        lda     rockPtrHi
        cmp     #$B8
        bcc     @join1
        lda     rockPtr
        cmp     #$C1
        bcc     @join1
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$0E
        sta     submode
        sta     screenDone
        bne     @exit
@join1:
        jsr     RaftHitShore
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftInput
RaftInput:
        lda     animTimer
        bne     @exit
        lda     #$03
        sta     animTimer
        lda     joy
        and     #$03
        beq     @skip2
        lda     joy
        cmp     #$02
        bne     @skip1
        lda     #$00
        sta     raftDir
        lda     obj0X
        sec
        sbc     #$04
        sta     obj0X
        lda     obj0Y
        sec
        sbc     #$02
        jmp     @loop1
@skip1:
        lda     joy
        cmp     #$01
        bne     @exit
        lda     #$01
        sta     raftDir
        lda     obj0X
        clc
        adc     #$04
        sta     obj0X
        lda     obj0Y
        clc
        adc     #$02
@loop1:
        sta     obj0Y
        jsr     j_UpdateSprites
        jsr     RaftCheckShore
        jsr     RaftCheckRocks
        jmp     @exit
@skip2:
        lda     raftDir
        beq     @skip3
        lda     obj0X
        clc
        adc     #$02
        sta     obj0X
        lda     obj0Y
        clc
        adc     #$01
        jmp     @loop1
@skip3:
        lda     obj0X
        sec
        sbc     #$02
        sta     obj0X
        lda     obj0Y
        sec
        sbc     #$01
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftCheckRocks
RaftCheckRocks:
        lda     obj0X
        clc
        adc     #$07
        sta     hitAx0
        lda     obj0Y
        clc
        adc     #$17
        sta     hitAy0
        lda     obj0X
        clc
        adc     #$1E
        sta     hitAx1
        lda     obj0Y
        clc
        adc     #$1E
        sta     hitAy1
        ldx     #$08
@loop1:
        lda     obj0X,x
        clc
        adc     #$01
        sta     hitBx0
        lda     obj0Y,x
        clc
        adc     #$09
        sta     hitBy0
        lda     obj0X,x
        clc
        adc     #$08
        sta     hitBx1
        lda     obj0Y,x
        clc
        adc     #$0E
        sta     hitBy1
        jsr     j_BoxOverlap8
        lda     hitResult
        beq     @skip1
        cpx     raftRock
        bne     @join1
        lda     raftRockY
        sec
        sbc     obj0Y,x
        cmp     #$10
        bcs     @join1
        lda     #$00
        sta     hitResult
@skip1:
        txa
        clc
        adc     #$08
        tax
        cpx     #$48
        bcc     @loop1
        bcs     @exit
@join1:
        stx     raftRock
        lda     obj0Y,x
        sta     raftRockY
        jsr     RaftHitRock
        lda     raftDir
        eor     #$01
        sta     raftDir
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftHitShore
RaftHitShore:
        jsr     ClearMsgBuf
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsShore
        jsr     DrawBoxForLength
        jsr     RaftHideUnderBox
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        jsr     UploadTileMap
        jsr     WaitEnterRiver
        jsr     RaftRestoreMap
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
        jsr     RaftShowObjects
        lda     #$74
        sta     obj0X
        lda     #$5A
        sta     obj0Y
        jsr     j_UpdateSprites
        lda     raftDir
        eor     #$01
        sta     raftDir
        rts

LoseGoodsShore_txt:
        .byte   " The raft has hit the shore."
        .byte   " You have lost:             "

; -----------------------------------------------------------------------------
; LoseGoodsShore
LoseGoodsShore:
        lda     #<LoseGoodsShore_txt
        sta     ptr0
        lda     #>LoseGoodsShore_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        jsr     MaybeDrown
        rts

; -----------------------------------------------------------------------------
; RaftRestoreMap
RaftRestoreMap:
        lda     #$25
        sta     dataBank
        lda     dataBank
        sta     VT_PRG8000
        sta     bank8000
        lda     #$00
        sta     mapSrc
        lda     #$98
        sta     mapSrcHi
        lda     #<tileMap
        sta     copyDst
        lda     #>tileMap
        sta     copyDstHi
        ldx     #$04
        ldy     #$00
@loop1:
        lda     (mapSrc),y
        sta     (copyDst),y
        iny
        bne     @loop1
        inc     mapSrcHi
        inc     copyDstHi
        dex
        bne     @loop1
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; RaftNextRock
RaftNextRock:
        ldy     #$00
        lda     (rockPtr),y
        sta     obj0Frame,x
        iny
        lda     (rockPtr),y
        sta     obj0X,x
        lda     #$FF
        sta     obj0XHi,x
        iny
        lda     (rockPtr),y
        clc
        adc     #$80
        sta     obj0Y,x
        lda     #$00
        adc     #$00
        sta     obj0YHi,x
        lda     rockPtr
        clc
        adc     #$04
        sta     rockPtr
        lda     rockPtrHi
        adc     #$00
        sta     rockPtrHi
        cmp     #$B8
        bcc     @skip1
        lda     rockPtr
        cmp     #$D9
        bcs     @skip2
@skip1:
        lda     rockPtrHi
        cmp     #$B8
        bcc     @exit
        lda     rockPtr
        cmp     #$D1
        bcc     @exit
        lda     raftMissed
        bne     @exit
        jsr     RaftMissedLanding
        jmp     @exit
@skip2:
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$0E
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; RaftMissedLanding
RaftMissedLanding:
        jsr     ClearMsgBuf
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsMissed
        jsr     DrawBoxForLength
        jsr     RaftHideUnderBox
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        jsr     UploadTileMap
        jsr     WaitEnterRiver
        jsr     RaftRestoreMap
        jsr     RaftShowObjects
        lda     #$74
        sta     obj0X
        lda     #$5A
        sta     obj0Y
        sta     raftMissed
        jsr     j_UpdateSprites
        rts

LoseGoodsMissed_txt:
        .byte   " You missed the landing.    "
        .byte   " You have lost:             "

; -----------------------------------------------------------------------------
; LoseGoodsMissed
LoseGoodsMissed:
        lda     #<LoseGoodsMissed_txt
        sta     ptr0
        lda     #>LoseGoodsMissed_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        rts

; -----------------------------------------------------------------------------
; RaftHitRock
RaftHitRock:
        jsr     ClearMsgBuf
        lda     #SND_ACCIDENT
        jsr     j_PlaySound
        jsr     LoseGoodsRock
        jsr     DrawBoxForLength
        jsr     RaftHideUnderBox
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        jsr     UploadTileMap
        jsr     WaitEnterRiver
        jsr     RaftRestoreMap
        lda     partyCount
        bne     @skip1
        jsr     RaftEveryoneDied
        jsr     WaitEnterRiver
        jmp     @exit
@skip1:
        lda     #$11
        ora     #$20
        jsr     j_PlaySound
        jsr     RaftShowObjects
        lda     #$74
        sta     obj0X
        lda     #$5A
        sta     obj0Y
        jsr     j_UpdateSprites
@exit:
        rts

LoseGoodsRock_txt:
        .byte   " The raft has hit a rock.   "
        .byte   " You have lost:             "

; -----------------------------------------------------------------------------
; LoseGoodsRock
LoseGoodsRock:
        lda     #<LoseGoodsRock_txt
        sta     ptr0
        lda     #>LoseGoodsRock_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        jsr     MaybeLoseClothing
        jsr     MaybeLoseBullets
        jsr     MaybeLoseWheels
        jsr     MaybeLoseAxles
        jsr     MaybeLoseTongues
        jsr     MaybeLoseFood
        jsr     MaybeLoseOxen
        jsr     MaybeDrown
        rts

; -----------------------------------------------------------------------------
; RaftHideUnderBox
RaftHideUnderBox:
        lda     #$08
        sta     hitAx0
        lda     #$58
        sta     hitAy0
        lda     #$F0
        sta     hitAx1
        lda     blkH
        asl     a
        asl     a
        asl     a
        clc
        adc     hitAy0
        clc
        adc     #$08
        sta     hitAy1
        ldx     #$00
@loop1:
        cpx     #$00
        bne     @skip1
        lda     obj0X,x
        clc
        adc     #$07
        sta     hitBx0
        lda     obj0Y,x
        clc
        adc     #$06
        sta     hitBy0
        lda     obj0X,x
        clc
        adc     #$1D
        sta     hitBx1
        lda     obj0Y,x
        clc
        adc     #$18
        bne     @skip2
@skip1:
        lda     obj0X,x
        clc
        adc     #$01
        sta     hitBx0
        lda     obj0Y,x
        clc
        adc     #$09
        sta     hitBy0
        lda     obj0X,x
        clc
        adc     #$0C
        sta     hitBx1
        lda     obj0Y,x
        clc
        adc     #$0E
@skip2:
        sta     hitBy1
        jsr     j_BoxOverlap8
        lda     hitResult
        beq     @skip3
        lda     #$FF
        sta     objects,x
@skip3:
        txa
        clc
        adc     #$08
        tax
        cpx     #$48
        bcc     @loop1
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; RaftShowObjects
RaftShowObjects:
        ldx     #$00
@loop1:
        lda     objects,x
        cmp     #$FF
        bne     @skip1
        lda     #$0A
        sta     objects,x
@skip1:
        txa
        clc
        adc     #$08
        tax
        cpx     #$48
        bcc     @loop1
        rts

RaftEveryoneDied_txt:
        .byte   "  Everyone in the party     "
        .byte   "  has died.                 "

; -----------------------------------------------------------------------------
; RaftEveryoneDied
RaftEveryoneDied:
        jsr     ClearMsgBuf
        jsr     DrawBox2
        lda     #<RaftEveryoneDied_txt
        sta     ptr0
        lda     #>RaftEveryoneDied_txt
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop1
        lda     #$38
        sta     msgLen
        lda     #$02
        sta     blkH
        lda     #$1C
        sta     blkW
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; AnimateCrossing
AnimateCrossing:
        ldy     #$0A
        jsr     j_WaitFrames
        inc     obj1Frame
        lda     obj1Frame
        cmp     #$0E
        bcc     @skip1
        lda     #$0D
        sta     obj1Frame
        lda     #$FF
        sta     obj1Sprite
        bne     @skip2
@skip1:
        jsr     j_UpdateSprites
        jmp     AnimateCrossing
@skip2:
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; AnimateFerry
AnimateFerry:
        lda     #$06
        sta     obj2Sprite
        jsr     j_UpdateSprites
@loop1:
        ldy     #$0A
        jsr     j_WaitFrames
        inc     obj2Frame
        lda     obj2Frame
        cmp     #$0E
        bcc     @skip1
        lda     #$FF
        sta     objects
        bne     @skip2
@skip1:
        jsr     j_UpdateSprites
        jmp     @loop1
@skip2:
        jsr     j_UpdateSprites
        rts

; 326 bytes of $FF up to the end of the bank

.endscope
