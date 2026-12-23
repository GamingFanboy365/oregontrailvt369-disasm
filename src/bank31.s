; =============================================================================
; Bank $31: party names, landmark screen and menus
; =============================================================================

.segment "BANK31"
.scope Bank31
BANK = $31

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate        ; not used in this bank
ClearTileMap:        thunk   Far_ClearTileMap
BinToDigits:         thunk   Far_BinToDigits        ; not used in this bank
DrawMoneyRight:      thunk   Far_DrawMoneyRight        ; not used in this bank
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight        ; not used in this bank
DayToMonth:          thunk   Far_DayToMonth        ; not used in this bank
WrapYear:            thunk   Far_WrapYear
InitCash:            thunk   Far_InitCash
DrawString:          thunk   Far_DrawString        ; not used in this bank
UploadTileMap:       thunk   Far_UploadTileMap
UploadTileMap2:      thunk   Far_UploadTileMap2        ; not used in this bank
DrawText224:         thunk   Far_DrawText224        ; not used in this bank
DrawStringAlt:       thunk   Far_DrawStringAlt
UpdateHealth:        thunk   Far_UpdateHealth
UpdateWeather:       thunk   Far_UpdateWeather
UpdateGround:        thunk   Far_UpdateGround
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
DrawDateTop:         thunk   Far_DrawDateTop
DrawDateAlt:         thunk   Far_DrawDateAlt
DrawMoneyDot:        thunk   Far_DrawMoneyDot        ; not used in this bank
DrawMoneyQuestion:   thunk   Far_DrawMoneyQuestion        ; not used in this bank
DrawNumberLeft:      thunk   Far_DrawNumberLeft        ; not used in this bank
DrawTopTen:          thunk   Far_DrawTopTen        ; not used in this bank
EatFood:             thunk   Far_EatFood
ComputeMilesToday:   thunk   Far_ComputeMilesToday        ; not used in this bank
DrawStatusWords:     thunk   Far_DrawStatusWords
WaitEnterOrSelect:   thunk   Far_WaitEnterOrSelect        ; not used in this bank
DrawTravelPanel:     thunk   Far_DrawTravelPanel        ; not used in this bank
DrawGroundTop:       thunk   Far_DrawGroundTop        ; not used in this bank
DrawGroundBottom:    thunk   Far_DrawGroundBottom        ; not used in this bank
ShowScreen:          thunk   Far_ShowScreen
CheckRiverLandmark:  thunk   Far_CheckRiverLandmark
CheckForkLandmark:   thunk   Far_CheckForkLandmark
CheckBrokenPart:     thunk   Far_CheckBrokenPart
ClearMsgBuf:         thunk   Far_ClearMsgBuf        ; not used in this bank
StartLeg:            thunk   Far_StartLeg
FindLeg:             thunk   Far_FindLeg        ; not used in this bank
PickVictim:          thunk   Far_PickVictim        ; not used in this bank
CheckDeath:          thunk   Far_CheckDeath

; -----------------------------------------------------------------------------
; Scr_LeaderName - Name the wagon leader.
Scr_LeaderName:
        lda     #$00
        sta     screenDone
        sta     cursor
        sta     victim
        sta     msgLen
        sta     popupOpen
        jsr     ClearAttrArea
        lda     #$00
        sta     blkX
        lda     #$04
        sta     blkY
        lda     #<KeyboardBlock
        sta     blkPtr
        lda     #>KeyboardBlock
        sta     blkPtrHi
        jsr     j_DrawTileBlock
        lda     #MSG_NAMES
        sta     msgGroup
        ldx     #$00
        stx     msgSub
        ldx     #$02
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$00
        sta     objects
        lda     #$0D
        sta     obj1Sprite
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     LeaderNameInputOrDemo
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Name2 - Name party member 2.
Scr_Name2:
        lda     #$00
        sta     screenDone
        jsr     InitNameShuffle
        lda     #MSG_NAMES
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        stx     msgSub
        jsr     DrawMessage
        jsr     ShowTypedName2
        jsr     UploadTileMap
        jsr     NameEntryInit2
@loop1:
        jsr     ShuffleNames
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     Name2Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Name3
Scr_Name3:
        lda     #$00
        sta     screenDone
        jsr     ShowTypedName3
        jsr     UploadTileMap
        jsr     NameEntryInit3
@loop1:
        jsr     ShuffleNames
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     Name3Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Name4
Scr_Name4:
        lda     #$00
        sta     screenDone
        jsr     ShowTypedName4
        jsr     UploadTileMap
        jsr     NameEntryInit4
@loop1:
        jsr     ShuffleNames
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     Name4Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Name5
Scr_Name5:
        lda     #$00
        sta     screenDone
        jsr     ShowTypedName5
        jsr     UploadTileMap
        jsr     NameEntryInit5
@loop1:
        jsr     ShuffleNames
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     Name5Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_NamesDone
Scr_NamesDone:
        lda     #$00
        sta     screenDone
        lda     #MSG_NAMES
        sta     msgGroup
        lda     #$01
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     NamesDoneInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Landmark - Landmark picture, date and tune.
Scr_Landmark:
        lda     #$00
        sta     screenDone
        jsr     DemoPartySetup
        lda     landmark
        clc
        adc     #$1E
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_LANDMARK
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawDateAlt
        jsr     UploadTileMap
        jsr     ShowScreen
        ldx     landmark
        lda     LandmarkTunes,x
        ora     #SND_LOOP
        jsr     j_PlaySound
@loop1:
        jsr     LandmarkInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_LandmarkMenu - The "You may:" menu at a landmark.
Scr_LandmarkMenu:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        jsr     PickLandmarkMenu
        lda     #SCR_MOUNTAINS
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        lda     #MSG_ENTER_12
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     PickMenuText
        jsr     DrawMessage
        lda     landmark
        clc
        adc     #$04
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawDateTop
        jsr     UpdateWeather
        jsr     UpdateGround
        jsr     UpdateHealth
        jsr     DrawStatusWords
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MenuCursorObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     LandmarkMenuInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_TrailMenu - The size-up menu on the trail.
Scr_TrailMenu:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$08
        sta     menuMax
        lda     #SCR_MOUNTAINS
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        lda     #MSG_ENTER_13
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     DrawDateTop
        jsr     UpdateWeather
        jsr     UpdateGround
        jsr     UpdateHealth
        jsr     DrawStatusWords
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MenuCursorObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TrailMenuInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_NoBullets - "You need bullets to hunt."
Scr_NoBullets:
        lda     #$00
        sta     screenDone
        lda     #$01
        sta     objects
        jsr     DrawNoBulletsBox
        jsr     UploadTileMap
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     NoBulletsInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_AfterRest - Day passes; may end the game.
Scr_AfterRest:
        lda     #$00
        sta     screenDone
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        lda     brokenPart
        beq     @skip1
        jsr     ClearTileMap
        jsr     UploadTileMap
        jsr     CheckDeath
@skip1:
        lda     partyCount
        beq     @exit
        lda     #MODE_SIZEUP
        sta     mode
        lda     #$0E
        sta     submode
@exit:
        rts

; -----------------------------------------------------------------------------
; MenuCursorObjects
MenuCursorObjects:
        lda     #<Sprites_common
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MenuCursorObjectsList
        sta     ptr0
        lda     #>MenuCursorObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MenuCursorObjectsList:
        .byte   3
        object  SPR_DIGIT, 0, 1, 178, 199
        object  OBJ_OFF, 0, 0, 146, 80
        object  SPR_POINTER, 0, 0, 12, 110

; -----------------------------------------------------------------------------
; NamesDoneInput
NamesDoneInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip3
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        beq     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     ClearAilments
        lda     #$05
        sta     partyCount
        lda     #MODE_SETUP
        sta     mode
        lda     #$08
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; LandmarkInput
LandmarkInput:
        lda     demoMode
        beq     @skip1
        ldy     #$5A
        jsr     j_WaitFrames
        jmp     @skip3
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        beq     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
@skip3:
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        lda     #MODE_TRAIL
        sta     mode
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; NoBulletsInput
NoBulletsInput:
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
        ora     #$FF
        sta     screenDone
@exit:
        rts

LandmarkMenuCursorY:
        .byte   $6E, $76, $7E, $86, $8E, $96, $9E, $A6, $AE, $B6

; -----------------------------------------------------------------------------
; LandmarkMenuInput
LandmarkMenuInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip3
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        beq     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip6
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     atLandmark
        bne     @skip4
        lda     #<MenuTargets
        sta     ptr0
        lda     #>MenuTargets
        bne     @skip5
@skip4:
        lda     #<LandmarkMenuTargets
        sta     ptr0
        lda     #>LandmarkMenuTargets
@skip5:
        sta     ptr0Hi
        jsr     LandmarkMenuSelect
        jmp     @exit
@skip6:
        cmp     #KEY_DOWN
        bne     @skip7
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip7:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        ldx     menuIndex
        lda     LandmarkMenuCursorY,x
        sta     obj2Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; mode, submode for every menu entry
; Not at a landmark: the trail menu
MenuTargets:
        .byte   $02, $00
        .byte   $03, $00
        .byte   $03, $0F
        .byte   $03, $01
        .byte   $03, $03
        .byte   $03, $04
        .byte   $01, $04
        .byte   $03, $05
        .byte   $02, $14

; mode, submode for every menu entry
LandmarkMenuTargets:
        .byte   $02, $00
        .byte   $03, $00
        .byte   $03, $0F
        .byte   $03, $01
        .byte   $03, $03
        .byte   $03, $04
        .byte   $01, $04
        .byte   $03, $05
        .byte   $03, $06
        .byte   $02, $14

; -----------------------------------------------------------------------------
; LandmarkMenuSelect
LandmarkMenuSelect:
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     menuIndex
        bne     @skip1
        jsr     CheckBrokenPart
        lda     brokenPart
        bne     @skip2
        jsr     CheckRiverLandmark
        lda     screenDone
        bne     @exit
        jsr     CheckForkLandmark
        lda     screenDone
        bne     @exit
        lda     menuIndex
@skip1:
        asl     a
        tay
        lda     (ptr0),y
        sta     mode
        sta     screenDone
        iny
        lda     (ptr0),y
        sta     submode
        cmp     #$06
        bne     @exit
        lda     #$00
        sta     fortStoreOpen
        beq     @exit
@skip2:
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$15
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; TrailMenuInput
TrailMenuInput:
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
        jsr     TrailMenuSelect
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
        lda     LandmarkMenuCursorY,x
        sta     obj2Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; mode, submode for every menu entry
TrailMenuTargets:
        .byte   $02, $00
        .byte   $03, $00
        .byte   $03, $0F
        .byte   $03, $01
        .byte   $03, $03
        .byte   $03, $04
        .byte   $03, $0E
        .byte   $04, $00
        .byte   $02, $14

; -----------------------------------------------------------------------------
; TrailMenuSelect
TrailMenuSelect:
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     menuIndex
        pha
        asl     a
        tay
        lda     TrailMenuTargets,y
        sta     mode
        sta     screenDone
        iny
        lda     TrailMenuTargets,y
        sta     submode
        pla
        cmp     #$07
        bne     @exit
        lda     bullets
        bne     @exit
        lda     bulletsHi
        bne     @exit
        lda     #MODE_TRAIL
        sta     mode
        lda     #$03
        sta     submode
@exit:
        rts

; -----------------------------------------------------------------------------
; DemoPartySetup - Ready-made party for the Try-Me mode.
DemoPartySetup:
        lda     demoMode
        beq     @exit
        ldx     #$00
        lda     StartDays,x
        sta     dayOfYear
        lda     #$00
        sta     dayOfYearHi
        tax
        lda     LeapTable,x
        sta     leapIdx
        lda     #$38
        sta     yearLo
        lda     #$07
        sta     yearHi
        jsr     InitCash
        lda     #$01
        sta     pace
        sta     topRank
        lda     #$01
        sta     weather
        lda     #$00
        sta     healthClass
        lda     #$70
        sta     groundWater
        lda     #$17
        sta     groundWaterHi
        lda     #$05
        sta     partyCount
        lda     #$04
        sta     coldFactor
        lda     #$14
        sta     oxen
        lda     #$28
        sta     clothing
        lda     #$F0
        sta     bullets
        lda     #$03
        sta     wheels
        sta     axles
        sta     tongues
        lda     #$D0
        sta     food
        lda     #$07
        sta     foodHi
        jsr     DemoNames
        jsr     StartLeg
@exit:
        rts

; -----------------------------------------------------------------------------
; LeaderNameInputOrDemo
LeaderNameInputOrDemo:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jsr     NameDemoKeys
        jmp     @exit
@skip1:
        jsr     LeaderNameInput
@exit:
        rts

; -----------------------------------------------------------------------------
; LeaderNameInput
LeaderNameInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
@loop1:
        jmp     @exit
@skip1:
        cmp     joyPrev
        bne     @skip2
        jmp     @exit
@skip2:
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip7
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     cursor
        cpx     #$35
        beq     @skip3
        cpx     #$34
        bne     @skip6
        lda     msgLen
        bne     @skip5
        jmp     @exit
@skip3:
        lda     msgLen
        bpl     @skip4
        jmp     @exit
@skip4:
        lda     #$6F
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     EraseLetter
        jmp     @join1
@skip5:
        lda     #$14
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        jmp     @exit
@skip6:
        ldy     msgLen
        cpy     #$0A
        bcs     @loop1
        lda     #$6F
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     TypeLetter
        jmp     @join1
@skip7:
        cmp     #KEY_LEFT
        bne     @skip8
        jsr     LetterLeft
        jmp     @join1
@skip8:
        cmp     #KEY_RIGHT
        bne     @skip9
        jsr     LetterRight
        jmp     @join1
@skip9:
        cmp     #KEY_DOWN
        bne     @skip10
        jsr     LetterDown
        jmp     @join1
@skip10:
        cmp     #KEY_UP
        bne     @exit
        jsr     LetterUp
@join1:
        lda     cursor
        sta     obj1Frame
        asl     a
        tax
        lda     KeyboardCursorPos,x
        sta     obj1X
        inx
        lda     KeyboardCursorPos,x
        sta     obj1Y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; Name2Input
Name2Input:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        ldx     #$34
        stx     cursor
        jmp     @skip4
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        jmp     @exit
@skip2:
        cmp     joyPrev
        bne     @skip3
        jmp     @exit
@skip3:
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip9
@skip4:
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     cursor
        cpx     #$35
        beq     @skip5
        cpx     #$34
        bne     @skip8
        lda     #MODE_SETUP
        sta     mode
        lda     msgLen
        bne     @skip7
        jsr     DefaultNames4
        jsr     DrawDefaultNames4
        lda     #$18
        sta     submode
        sta     screenDone
        jmp     @exit
@skip5:
        lda     msgLen
        bpl     @skip6
        jmp     @exit
@skip6:
        lda     #$E3
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     EraseLetter
        jmp     @join1
@skip7:
        lda     #$15
        sta     submode
        sta     screenDone
@loop1:
        jmp     @exit
@skip8:
        ldy     msgLen
        cpy     #$0A
        bcs     @loop1
        lda     #$E3
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     TypeLetter
        jmp     @join1
@skip9:
        cmp     #KEY_LEFT
        bne     @skip10
        jsr     LetterLeft
        jmp     @join1
@skip10:
        cmp     #KEY_RIGHT
        bne     @skip11
        jsr     LetterRight
        jmp     @join1
@skip11:
        cmp     #KEY_DOWN
        bne     @skip12
        jsr     LetterDown
        jmp     @join1
@skip12:
        cmp     #KEY_UP
        bne     @exit
        jsr     LetterUp
@join1:
        lda     cursor
        sta     obj1Frame
        asl     a
        tax
        lda     KeyboardCursorPos,x
        sta     obj1X
        inx
        lda     KeyboardCursorPos,x
        sta     obj1Y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; Name5Input
Name5Input:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        bne     @skip2
        jmp     @exit
@skip2:
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip6
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     cursor
        cpx     #$35
        beq     @skip3
        cpx     #$34
        bne     @skip5
        lda     #MODE_SETUP
        sta     mode
        lda     #$18
        sta     submode
        sta     screenDone
        lda     msgLen
        bne     @loop1
        jsr     DefaultNames1
        jsr     DrawDefaultNames1
@loop1:
        jmp     @exit
@skip3:
        lda     msgLen
        bpl     @skip4
        jmp     @exit
@skip4:
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     EraseLetter
        jmp     @join1
@skip5:
        ldy     msgLen
        cpy     #$0A
        bcs     @loop1
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     TypeLetter
        jmp     @join1
@skip6:
        cmp     #KEY_LEFT
        bne     @skip7
        jsr     LetterLeft
        jmp     @join1
@skip7:
        cmp     #KEY_RIGHT
        bne     @skip8
        jsr     LetterRight
        jmp     @join1
@skip8:
        cmp     #KEY_DOWN
        bne     @skip9
        jsr     LetterDown
        jmp     @join1
@skip9:
        cmp     #KEY_UP
        bne     @exit
        jsr     LetterUp
@join1:
        lda     cursor
        sta     obj1Frame
        asl     a
        tax
        lda     KeyboardCursorPos,x
        sta     obj1X
        inx
        lda     KeyboardCursorPos,x
        sta     obj1Y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; Name3Input
Name3Input:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        bne     @skip2
        jmp     @exit
@skip2:
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip7
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     cursor
        cpx     #$35
        beq     @skip3
        cpx     #$34
        bne     @skip6
        lda     #MODE_SETUP
        sta     mode
        lda     msgLen
        bne     @skip5
        jsr     DefaultNames3
        jsr     DrawDefaultNames3
        lda     #$18
        sta     submode
        sta     screenDone
        jmp     @exit
@skip3:
        lda     msgLen
        bpl     @skip4
        jmp     @exit
@skip4:
        lda     #$03
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     EraseLetter
        jmp     @join1
@skip5:
        lda     #$16
        sta     submode
        sta     screenDone
@loop1:
        jmp     @exit
@skip6:
        ldy     msgLen
        cpy     #$0A
        bcs     @loop1
        lda     #$03
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     TypeLetter
        jmp     @join1
@skip7:
        cmp     #KEY_LEFT
        bne     @skip8
        jsr     LetterLeft
        jmp     @join1
@skip8:
        cmp     #KEY_RIGHT
        bne     @skip9
        jsr     LetterRight
        jmp     @join1
@skip9:
        cmp     #KEY_DOWN
        bne     @skip10
        jsr     LetterDown
        jmp     @join1
@skip10:
        cmp     #KEY_UP
        bne     @exit
        jsr     LetterUp
@join1:
        lda     cursor
        sta     obj1Frame
        asl     a
        tax
        lda     KeyboardCursorPos,x
        sta     obj1X
        inx
        lda     KeyboardCursorPos,x
        sta     obj1Y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; Name4Input
Name4Input:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        bne     @skip2
        jmp     @exit
@skip2:
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip7
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldx     cursor
        cpx     #$35
        beq     @skip3
        cpx     #$34
        bne     @skip6
        lda     #MODE_SETUP
        sta     mode
        lda     msgLen
        bne     @skip5
        jsr     DefaultNames2
        jsr     DrawDefaultNames2
        lda     #$18
        sta     submode
        sta     screenDone
        jmp     @exit
@skip3:
        lda     msgLen
        bpl     @skip4
        jmp     @exit
@skip4:
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     EraseLetter
        jmp     @join1
@skip5:
        lda     #$17
        sta     submode
        sta     screenDone
@loop1:
        jmp     @exit
@skip6:
        ldy     msgLen
        cpy     #$0A
        bcs     @loop1
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     TypeLetter
        jmp     @join1
@skip7:
        cmp     #KEY_LEFT
        bne     @skip8
        jsr     LetterLeft
        jmp     @join1
@skip8:
        cmp     #KEY_RIGHT
        bne     @skip9
        jsr     LetterRight
        jmp     @join1
@skip9:
        cmp     #KEY_DOWN
        bne     @skip10
        jsr     LetterDown
        jmp     @join1
@skip10:
        cmp     #KEY_UP
        bne     @exit
        jsr     LetterUp
@join1:
        lda     cursor
        sta     obj1Frame
        asl     a
        tax
        lda     KeyboardCursorPos,x
        sta     obj1X
        inx
        lda     KeyboardCursorPos,x
        sta     obj1Y
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; TypeLetter
TypeLetter:
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr0
        lda     #$00
        adc     #>partyNames
        sta     ptr0Hi
        lda     cursor
        asl     a
        asl     a
        tax
        lda     FontMapLetters,x
        sta     (ptr0),y
        inx
        inx
        txa
        clc
        adc     #<FontMapLetters
        sta     ptr1
        lda     #>FontMapLetters
        adc     #$00
        sta     ptr1Hi
        ldy     #$00
        lda     (ptr1),y
        sta     ptr2
        iny
        lda     (ptr1),y
        sta     ptr2Hi
        jsr     DrawTypedLetter
        lda     obj0X
        clc
        adc     #$08
        sta     obj0X
        ldx     victim
        inc     msgLen
        lda     msgLen
        sta     nameLen,x
        rts

; -----------------------------------------------------------------------------
; EraseLetter
EraseLetter:
        ldy     msgLen
        bmi     @exit
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr0
        lda     #$00
        adc     #>partyNames
        sta     ptr0Hi
        lda     #$20
        sta     (ptr0),y
        lda     #<GlyphTilesSpace
        sta     ptr2
        lda     #>GlyphTilesSpace
        sta     ptr2Hi
        dec     msgLen
        bpl     @skip1
        lda     #$00
        sta     msgLen
        beq     @exit
@skip1:
        jsr     DrawTypedLetter
        ldx     victim
        lda     msgLen
        sta     nameLen,x
        lda     obj0X
        sec
        sbc     #$08
        sta     obj0X
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTypedLetter
DrawTypedLetter:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        ldy     #$00
        lda     (ptr2),y
        ldy     msgLen
        sta     (mapPtr),y
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; NameEntryInit2
NameEntryInit2:
        ldx     #$00
        stx     cursor
        stx     msgLen
        stx     popupOpen
        lda     #$18
        sta     obj0X
        lda     #$BC
        sta     obj0Y
        lda     #$20
        sta     obj1X
        lda     #$28
        sta     obj1Y
        lda     #$00
        sta     obj1Frame
        rts

; -----------------------------------------------------------------------------
; NameEntryInit3
NameEntryInit3:
        ldx     #$00
        stx     cursor
        stx     msgLen
        stx     popupOpen
        lda     #$18
        sta     obj0X
        lda     #$C4
        sta     obj0Y
        lda     #$20
        sta     obj1X
        lda     #$28
        sta     obj1Y
        lda     #$00
        sta     obj1Frame
        rts

; -----------------------------------------------------------------------------
; NameEntryInit4
NameEntryInit4:
        ldx     #$00
        stx     cursor
        stx     msgLen
        stx     popupOpen
        lda     #$18
        sta     obj0X
        lda     #$CC
        sta     obj0Y
        lda     #$20
        sta     obj1X
        lda     #$28
        sta     obj1Y
        lda     #$00
        sta     obj1Frame
        rts

; -----------------------------------------------------------------------------
; NameEntryInit5
NameEntryInit5:
        ldx     #$00
        stx     cursor
        stx     msgLen
        stx     popupOpen
        lda     #$18
        sta     obj0X
        lda     #$D4
        sta     obj0Y
        lda     #$20
        sta     obj1X
        lda     #$28
        sta     obj1Y
        lda     #$00
        sta     obj1Frame
        rts

; -----------------------------------------------------------------------------
; InitNameShuffle
InitNameShuffle:
        ldx     #$00
        ldy     #$00
@loop1:
        txa
        sta     nameOrder,y
        inx
        iny
        cpy     #$06
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; ShowTypedName2
ShowTypedName2:
        lda     #$C3
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        ldx     #$00
        stx     victim
        stx     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        rts

; -----------------------------------------------------------------------------
; ShowTypedName3
ShowTypedName3:
        lda     #$E3
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        ldx     #$01
        stx     victim
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        rts

; -----------------------------------------------------------------------------
; ShowTypedName4
ShowTypedName4:
        lda     #$03
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        ldx     #$02
        stx     victim
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        rts

; -----------------------------------------------------------------------------
; ShowTypedName5
ShowTypedName5:
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        ldx     #$03
        stx     victim
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        rts

; -----------------------------------------------------------------------------
; DefaultNames4 - Fill in four stock names.
DefaultNames4:
        lda     #$01
        sta     victim
        ldx     #$00
@loop1:
        lda     nameOrder,x
        asl     a
        asl     a
        asl     a
        clc
        adc     #<DefaultNameText
        sta     ptr0
        lda     #$00
        adc     #>DefaultNameText
        sta     ptr0Hi
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr1
        lda     #$00
        adc     #>partyNames
        sta     ptr1Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        cmp     #$20
        beq     @skip1
        sta     (ptr1),y
        iny
        cpy     #$08
        bcc     @loop2
@skip1:
        tya
        ldy     victim
        sta     nameLen,y
        inc     victim
        inx
        cpx     #$04
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawDefaultNames4
DrawDefaultNames4:
        ldx     #$01
        stx     victim
        lda     #$E3
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$03
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; DefaultNames3
DefaultNames3:
        lda     #$02
        sta     victim
        ldx     #$00
@loop1:
        lda     nameOrder,x
        asl     a
        asl     a
        asl     a
        clc
        adc     #<DefaultNameText
        sta     ptr0
        lda     #$00
        adc     #>DefaultNameText
        sta     ptr0Hi
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr1
        lda     #$00
        adc     #>partyNames
        sta     ptr1Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        cmp     #$20
        beq     @skip1
        sta     (ptr1),y
        iny
        cpy     #$08
        bcc     @loop2
@skip1:
        tya
        ldy     victim
        sta     nameLen,y
        inc     victim
        inx
        cpx     #$03
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawDefaultNames3
DrawDefaultNames3:
        ldx     #$02
        stx     victim
        lda     #$03
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; DefaultNames2
DefaultNames2:
        lda     #$03
        sta     victim
        ldx     #$00
@loop1:
        lda     nameOrder,x
        asl     a
        asl     a
        asl     a
        clc
        adc     #<DefaultNameText
        sta     ptr0
        lda     #$00
        adc     #>DefaultNameText
        sta     ptr0Hi
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr1
        lda     #$00
        adc     #>partyNames
        sta     ptr1Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        cmp     #$20
        beq     @skip1
        sta     (ptr1),y
        iny
        cpy     #$08
        bcc     @loop2
@skip1:
        tya
        ldy     victim
        sta     nameLen,y
        inc     victim
        inx
        cpx     #$02
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawDefaultNames2
DrawDefaultNames2:
        ldx     #$03
        stx     victim
        lda     #$23
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        inc     victim
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; DefaultNames1
DefaultNames1:
        lda     #$04
        sta     victim
        ldx     #$00
        lda     nameOrder,x
        asl     a
        asl     a
        asl     a
        clc
        adc     #<DefaultNameText
        sta     ptr0
        lda     #$00
        adc     #>DefaultNameText
        sta     ptr0Hi
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     ptr1
        lda     #$00
        adc     #>partyNames
        sta     ptr1Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        cmp     #$20
        beq     @skip1
        sta     (ptr1),y
        iny
        cpy     #$08
        bcc     @loop1
@skip1:
        tya
        ldy     victim
        sta     nameLen,y
        rts

; -----------------------------------------------------------------------------
; DrawDefaultNames1
DrawDefaultNames1:
        ldx     #$04
        stx     victim
        lda     #$43
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     GetNamePtr
        jsr     DrawStringAlt
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; GetNamePtr - textPtr/textLen = name of party member `victim`.
GetNamePtr:
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<partyNames
        sta     textPtr
        lda     #$00
        adc     #>partyNames
        sta     textPtrHi
        ldx     victim
        lda     nameLen,x
        sta     textLen
        rts

; On-screen keyboard
KeyboardBlock:
        .byte   32, 12
        .byte   $00, $00, $00, $69, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6B, $00
        .byte   $00, $00, $00, $6C, $6E, $6F, $72, $73, $6E, $73, $72, $6F, $72, $7A, $72, $7A, $7E, $73, $81, $82, $84, $85, $01, $88, $8B, $8C, $81, $01, $8F, $90, $92, $00
        .byte   $00, $00, $00, $6D, $70, $71, $74, $75, $76, $77, $78, $79, $74, $7B, $7C, $7D, $7F, $80, $7C, $83, $86, $87, $89, $8A, $8D, $8E, $78, $87, $91, $83, $92, $00
        .byte   $00, $00, $00, $6D, $8F, $82, $7E, $73, $72, $73, $7E, $73, $72, $73, $7E, $99, $9B, $9C, $81, $82, $81, $82, $8B, $82, $A2, $A3, $81, $88, $A8, $A9, $92, $00
        .byte   $00, $00, $00, $6D, $8D, $93, $7F, $94, $95, $96, $7F, $97, $95, $98, $9A, $75, $9D, $9E, $7F, $94, $9F, $8A, $A0, $A1, $A4, $A5, $A6, $A7, $AA, $7B, $92, $00
        .byte   $00, $00, $00, $6D, $AB, $AC, $81, $01, $AB, $AC, $01, $82, $AB, $AC, $B4, $7A, $AB, $B6, $81, $01, $BA, $BB, $01, $85, $C0, $C1, $9B, $C4, $C6, $AC, $92, $00
        .byte   $00, $00, $00, $6D, $AD, $AE, $74, $75, $7F, $AF, $B0, $B1, $B2, $B3, $B5, $7D, $B7, $B8, $7C, $B9, $BC, $BD, $BE, $BF, $C2, $C3, $C5, $BD, $C7, $C8, $92, $00
        .byte   $00, $00, $00, $6D, $C6, $AC, $AB, $AC, $C6, $AC, $AB, $B6, $CE, $B6, $AB, $AC, $D2, $AC, $D4, $C1, $D4, $C1, $D4, $C1, $D4, $C1, $D4, $C1, $AB, $B6, $92, $00
        .byte   $00, $00, $00, $6D, $C9, $C8, $7F, $94, $CA, $CB, $CC, $CD, $CF, $01, $D0, $D1, $D3, $77, $7F, $D5, $D6, $D7, $D8, $D9, $DA, $C3, $DB, $DC, $DD, $DE, $92, $00
        .byte   $00, $00, $00, $6D, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $92, $00
        .byte   $00, $00, $00, $6D, $01, $01, $01, $01, $14, $27, $26, $13, $01, $01, $01, $01, $01, $01, $01, $01, $14, $13, $22, $13, $32, $13, $01, $01, $01, $01, $92, $00
        .byte   $00, $00, $00, $DF, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E0, $E1, $E2, $00

; Cursor x, y for every letter
KeyboardCursorPos:
        .byte   $20, $28, $30, $28, $40, $28, $50, $28, $60, $28, $70, $28, $80, $28, $90, $28, $A0, $28, $B0, $28, $C0, $28, $D0, $28, $E0, $28
        .byte   $20, $38, $30, $38, $40, $38, $50, $38, $60, $38, $70, $38, $80, $38, $90, $38, $A0, $38, $B0, $38, $C0, $38, $D0, $38, $E0, $38
        .byte   $20, $48, $30, $48, $40, $48, $50, $48, $60, $48, $70, $48, $80, $48, $90, $48, $A0, $48, $B0, $48, $C0, $48, $D0, $48, $E0, $48
        .byte   $20, $58, $30, $58, $40, $58, $50, $58, $60, $58, $70, $58, $80, $58, $90, $58, $A0, $58, $B0, $58, $C0, $58, $D0, $58, $E0, $58
        .byte   $20, $68, $90, $68

; -----------------------------------------------------------------------------
; ShuffleNames - Swap two entries of the stock-name order every frame.
ShuffleNames:
        lda     rng0
        and     #$07
        cmp     #$05
        bcc     @skip1
        sec
        sbc     #$02
@skip1:
        tax
        lda     rng1
        and     #$07
        cmp     #$05
        bcc     @skip2
        sec
        sbc     #$02
@skip2:
        tay
        lda     nameOrder,x
        sta     tmpA
        lda     nameOrder,y
        sta     nameOrder,x
        lda     tmpA
        sta     nameOrder,y
        rts

DefaultNameText:
        .byte   "Zeke    "
        .byte   "Emily   "
        .byte   "Anna    "
        .byte   "Joey    "
        .byte   "Jed     "
        .byte   "Beth    "

; -----------------------------------------------------------------------------
; ClearAttrArea
ClearAttrArea:
        lda     #$00
        clc
        adc     #$C0
        sta     ptr0
        lda     #$08
        clc
        adc     #$03
        sta     ptr0Hi
        lda     #$00
        tay
@loop1:
        sta     (ptr0),y
        iny
        cpy     #$40
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DemoNames
DemoNames:
        lda     #<DefaultNameText
        sta     ptr0
        lda     #>DefaultNameText
        sta     ptr0Hi
        ldx     #$00
@loop1:
        ldy     #$00
@loop2:
        lda     (ptr0),y
        sta     partyNames,x
        inx
        iny
        cpy     #$08
        bcc     @loop2
        lda     ptr0
        clc
        adc     #$08
        sta     ptr0
        lda     ptr0Hi
        adc     #$00
        sta     ptr0Hi
        txa
        clc
        adc     #$08
        tax
        cpx     #$50
        bcc     @loop1
        ldx     #$03
        stx     nameLen4
        inx
        stx     nameLen
        stx     nameLen2
        stx     nameLen3
        inx
        stx     nameLen1
        rts

LandmarkMenuBreaks:
        .byte   $00, $03, $05, $09, $0B, $0D, $0F

; -----------------------------------------------------------------------------
; PickLandmarkMenu - Forts have a longer menu.
PickLandmarkMenu:
        ldx     #$00
        stx     atLandmark
        ldy     legMiles
        bne     @skip2
@loop1:
        lda     landmark
        cmp     LandmarkMenuBreaks,x
        bne     @skip1
        lda     #$09
        sta     atLandmark
        bne     @skip3
@skip1:
        inx
        cpx     #$07
        bcc     @loop1
@skip2:
        lda     #$08
@skip3:
        sta     menuMax
        rts

; -----------------------------------------------------------------------------
; PickMenuText
PickMenuText:
        ldx     atLandmark
        beq     @skip1
        lda     #$03
        bne     @skip2
@skip1:
        lda     #$02
@skip2:
        sta     msgItem
        rts

; -----------------------------------------------------------------------------
; DrawNoBulletsBox
DrawNoBulletsBox:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::NoBulletsBox
        sta     blkPtr
        lda     #>Bank39::NoBulletsBox
        sta     blkPtrHi
        lda     #$01
        sta     blkX
        lda     #$0A
        sta     blkY
        jsr     j_DrawTileBlock
        rts

; Tune by landmark
LandmarkTunes:
        .byte   SND_TUNE_INDEPENDENCE
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_CHIMNEY_ROCK
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_IND_ROCK
        .byte   SND_TUNE_SOUTH_PASS
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_SODA_SPRINGS
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_BLUE_MOUNTAINS
        .byte   SND_TUNE_FORT
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_RIVER
        .byte   SND_TUNE_RIVER
        .byte   SND_ARRIVAL

; -----------------------------------------------------------------------------
; NameDemoKeys - Try-Me mode types a name.
NameDemoKeys:
        lda     #$00
        sta     demoStep
@loop1:
        ldx     demoStep
        lda     NameDemoScript,x
        sta     joy
        lda     #$00
        sta     joyPrev
        jsr     LeaderNameInput
        jsr     j_UpdateSprites
        ldy     #$01
        jsr     j_WaitFrames
        inc     demoStep
        lda     demoStep
        cmp     #$21
        bcc     @loop1
        rts

; Buttons played by the Try-Me mode
NameDemoScript:
        .byte   $01, $01, $01, $01, $01, $01, $04, $10, $04, $04, $02, $02, $10, $02, $02, $02
        .byte   $02, $08, $10, $01, $01, $10, $01, $01, $01, $01, $01, $01, $10, $04, $04, $01
        .byte   $10, $AD, $A4, $0E, $C9, $35, $F0, $08, $C9, $34, $F0, $08, $A9, $00, $F0, $06
        .byte   $A9, $04, $D0, $02, $A9, $05, $8D, $0A, $0C, $60, $A5, $1A, $D0, $04, $85, $1C
        .byte   $F0, $13, $C5, $1C, $F0, $0F, $85, $1C, $C9, $10, $D0, $09, $A9, $0B, $20, $45
        .byte   $C0, $A9, $FF, $85, $4C, $60

; -----------------------------------------------------------------------------
; LetterLeft
LetterLeft:
        lda     cursor
        beq     @skip2
        cmp     #$0D
        beq     @skip3
        cmp     #$1A
        beq     @skip4
        cmp     #$27
        beq     @skip5
        cmp     #$34
        beq     @skip1
        dec     cursor
        jmp     @exit
@skip1:
        lda     #$35
        bne     @join1
@skip2:
        lda     #$0C
        bne     @join1
@skip3:
        lda     #$19
        bne     @join1
@skip4:
        lda     #$26
        bne     @join1
@skip5:
        lda     #$33
@join1:
        sta     cursor
@exit:
        rts

; -----------------------------------------------------------------------------
; LetterRight
LetterRight:
        lda     cursor
        cmp     #$0C
        beq     @skip2
        cmp     #$19
        beq     @skip3
        cmp     #$26
        beq     @skip4
        cmp     #$33
        beq     @skip5
        cmp     #$35
        beq     @skip1
        inc     cursor
        jmp     @exit
@skip1:
        lda     #$34
        bne     @join1
@skip2:
        lda     #$00
        beq     @join1
@skip3:
        lda     #$0D
        bne     @join1
@skip4:
        lda     #$1A
        bne     @join1
@skip5:
        lda     #$27
@join1:
        sta     cursor
@exit:
        rts

; -----------------------------------------------------------------------------
; LetterUp
LetterUp:
        lda     cursor
        cmp     #$34
        beq     @join1
        cmp     #$35
        beq     @join1
        cmp     #$0D
        bcc     @skip1
        sec
        sbc     #$0D
        jmp     @join2
@skip1:
        lda     #$34
        bne     @join2
@join1:
        lda     #$27
@join2:
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; LetterDown
LetterDown:
        lda     cursor
        cmp     #$34
        beq     @join1
        cmp     #$35
        beq     @join1
        cmp     #$27
        bcc     @skip1
        cmp     #$34
        bcc     @skip2
@skip1:
        clc
        adc     #$0D
        bne     @join2
@skip2:
        lda     #$34
        bne     @join2
@join1:
        lda     #$00
@join2:
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; ClearAilments
ClearAilments:
        lda     #$00
        tay
@loop1:
        sta     sickDays,y
        sta     hurtDays,y
        sta     ailment,y
        iny
        cpy     #$05
        bcc     @loop1
        rts

; 3316 bytes of $FF up to the end of the bank

.endscope
