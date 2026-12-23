; =============================================================================
; Bank $37: tombstone, ending, points, Top Ten, forks, saving, factory test
; =============================================================================

.segment "BANK37"
.scope Bank37
BANK = $37

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate        ; not used in this bank
ClearTileMap:        thunk   Far_ClearTileMap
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
DrawMoneyQuestion:   thunk   Far_DrawMoneyQuestion
DrawNumberLeft:      thunk   Far_DrawNumberLeft
DrawTopTen:          thunk   Far_DrawTopTen
EatFood:             thunk   Far_EatFood        ; not used in this bank
ComputeMilesToday:   thunk   Far_ComputeMilesToday        ; not used in this bank
DrawStatusWords:     thunk   Far_DrawStatusWords
WaitEnterOrSelect:   thunk   Far_WaitEnterOrSelect        ; not used in this bank
DrawTravelPanel:     thunk   Far_DrawTravelPanel        ; not used in this bank
DrawGroundTop:       thunk   Far_DrawGroundTop        ; not used in this bank
DrawGroundBottom:    thunk   Far_DrawGroundBottom        ; not used in this bank
ShowScreen:          thunk   Far_ShowScreen
CheckRiverLandmark:  thunk   Far_CheckRiverLandmark        ; not used in this bank
CheckForkLandmark:   thunk   Far_CheckForkLandmark        ; not used in this bank
CheckBrokenPart:     thunk   Far_CheckBrokenPart        ; not used in this bank
ClearMsgBuf:         thunk   Far_ClearMsgBuf        ; not used in this bank
StartLeg:            thunk   Far_StartLeg
FindLeg:             thunk   Far_FindLeg
PickVictim:          thunk   Far_PickVictim        ; not used in this bank
LoadTopTen:          thunk   Far_LoadTopTen

; -----------------------------------------------------------------------------
; Scr_Tombstone
Scr_Tombstone:
        lda     #$00
        sta     screenDone
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     #SCR_TOMBSTONE
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_TOMBSTONE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     graveVisit
        bne     @skip1
        inc     msgItem
        jsr     DrawMessage
@skip1:
        jsr     DrawGraveName
        jsr     UploadTileMap
        jsr     ShowScreen
        lda     partyCount
        bne     @loop1
        jsr     SaveGrave
        jsr     EraseSavedGame
@loop1:
        jsr     TombstoneInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Arrival - Welcome to Oregon!
Scr_Arrival:
        lda     #$00
        sta     screenDone
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     #SCR_ARRIVAL
        sta     screenId
        jsr     j_LoadScreen
        jsr     DrawDateAlt
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
        lda     #SND_ARRIVAL
        ora     #SND_LOOP
        jsr     j_PlaySound
@loop1:
        jsr     ArrivalInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Arrival2
Scr_Arrival2:
        lda     #$00
        sta     screenDone
        lda     #SCR_ARRIVAL2
        sta     screenId
        jsr     j_LoadScreen
        jsr     DrawDateAlt
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     Arrival2Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Points - Points for arriving in Oregon.
Scr_Points:
        lda     #$00
        sta     screenDone
        lda     #SCR_TITLE
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     healthClass
        sta     msgItem
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     ComputePoints
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     PointsInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_TopTen
Scr_TopTen:
        lda     #$00
        sta     screenDone
        lda     #SCR_TITLE
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        jsr     LoadTopTen
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$01
        sta     msgSub
        jsr     CheckTopTen
        jsr     DrawMessage
        jsr     DrawFinalScore
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawTopTen
        jsr     UploadTileMap
        jsr     ShowScreen
        jsr     j_SaveTopTen
        jsr     EraseSavedGame
@loop1:
        jsr     TopTenInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Fork - The trail divides here.
Scr_Fork:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        jsr     ForkMenuSize
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_FORK
        sta     msgGroup
        jsr     PickForkText
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     ForkObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     ForkInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BarlowToll
Scr_BarlowToll:
        lda     #$00
        sta     screenDone
        jsr     BlankScreen7
        lda     #MSG_FORK
        sta     msgGroup
        lda     #$02
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TollObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TollInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Quit - Leaving the Oregon Trail: save?
Scr_Quit:
        lda     #$00
        sta     screenDone
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_QUIT
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     QuitObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     QuitInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_MustTrade - You must trade for a part to go on.
Scr_MustTrade:
        lda     #$00
        sta     screenDone
        lda     #SCR_MOUNTAINS
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        lda     #MSG_MUST_TRADE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        ldx     brokenPart
        dex
        stx     msgItem
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        lda     #$05
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawDateTop
        jsr     UpdateWeather
        jsr     UpdateGround
        jsr     UpdateHealth
        jsr     DrawStatusWords
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     MustTradeInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_ColumbiaIntro
Scr_ColumbiaIntro:
        lda     #$00
        sta     screenDone
        lda     #SCR_COLUMBIA
        sta     screenId
        jsr     j_LoadScreen
        jsr     DrawDateAlt
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
        lda     #SND_TUNE_RIVER
        ora     #SND_LOOP
        jsr     j_PlaySound
@loop1:
        jsr     ColumbiaInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_ColumbiaIntro2
Scr_ColumbiaIntro2:
        lda     #$00
        sta     screenDone
        lda     #SCR_COLUMBIA2
        sta     screenId
        jsr     j_LoadScreen
        jsr     DrawDateAlt
        lda     #MSG_ARRIVAL
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     Columbia2Input
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_Test - Factory test: colour bars, keys, sound, 24C04.
Scr_Test:
        lda     #$00
        sta     screenDone
        lda     #SCR_TEST
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        jsr     UploadTileMap
        lda     #$09
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TestObjects
        jsr     DrawVersionDigits
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     BacklightHoldOff2
        lda     #SND_TUNE_INDEPENDENCE
        ora     #SND_LOOP
        jsr     j_PlaySound
        jsr     TestEeprom
        jsr     j_UpdateSprites
@loop1:
        lda     keys
        bne     @loop1
        lda     keysGpio
        bne     @loop1
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TestKeys
        lda     screenDone
        beq     @loop2
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_TestColors - Factory test: solid colours, then power off.
Scr_TestColors:
        lda     #$00
        sta     screenDone
        jsr     TestRed
@loop1:
        jsr     TestColorLoop
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_TestEeAddr - EEPROM editor: address.
Scr_TestEeAddr:
        lda     #$00
        sta     screenDone
        sta     digit5
        sta     digit4
        sta     cursor
        lda     #SCR_TEST
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        lda     #MSG_TEST
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$09
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TestEepromObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     BacklightHoldOff2
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TestEeAddrInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_TestEeWrite - EEPROM editor: byte to write.
Scr_TestEeWrite:
        lda     #$00
        sta     screenDone
        jsr     TestEeWriteInit
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TestEeWriteInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     obj4Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_TestEeRead - EEPROM editor: read back.
Scr_TestEeRead:
        lda     #$00
        sta     screenDone
        jsr     TestEeClearPal
        jsr     TestEeDump
@loop1:
        jsr     TestEeReadInput
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; ForkSouthPass
ForkSouthPass:
        ldx     menuIndex
        beq     @skip1
        cpx     #$01
        beq     @skip2
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     #$0F
        sta     submode
        lda     #MODE_SIZEUP
        sta     mode
        sta     screenDone
        bne     @exit
@skip1:
        lda     #$08
        sta     nextLandmark
        bne     @exit
@skip2:
        lda     #$09
        sta     nextLandmark
@exit:
        rts

; -----------------------------------------------------------------------------
; ForkBlueMountains
ForkBlueMountains:
        ldx     menuIndex
        beq     @skip1
        cpx     #$01
        beq     @skip2
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     #$0F
        sta     submode
        lda     #MODE_SIZEUP
        sta     mode
        sta     screenDone
        bne     @exit
@skip1:
        lda     #$0F
        sta     nextLandmark
        bne     @exit
@skip2:
        lda     #$10
        sta     nextLandmark
@exit:
        rts

; -----------------------------------------------------------------------------
; ForkDalles
ForkDalles:
        ldx     menuIndex
        beq     @skip1
        lda     #$11
        sta     nextLandmark
        lda     #$13
        sta     submode
        lda     #MODE_LANDMARK
        sta     mode
        bne     @skip2
@skip1:
        lda     #$12
        sta     nextLandmark
        lda     #$00
        sta     submode
        lda     #MODE_COLUMBIA
        sta     mode
@skip2:
        sta     screenDone
        rts

; -----------------------------------------------------------------------------
; ForkSelect
ForkSelect:
        ldx     landmark
        cpx     #$07
        beq     @skip2
        cpx     #$0E
        beq     @skip1
        jsr     ForkDalles
        jmp     @exit
@skip1:
        jsr     ForkBlueMountains
        jmp     @exit
@skip2:
        jsr     ForkSouthPass
@exit:
        rts

ForkCursorY:
        .byte   $5E, $76, $86

; -----------------------------------------------------------------------------
; ForkInput
ForkInput:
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
        jsr     ForkSelect
        jsr     FindLeg
        jsr     StartLeg
        lda     screenDone
        bne     @exit
        lda     #$00
        sta     submode
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        bne     @exit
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
        lda     ForkCursorY,x
        sta     obj1Y
        inx
        stx     obj0Frame
        lda     #SND_CURSOR
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; ForkObjects
ForkObjects:
        lda     #<Sprites_common
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<ForkObjectsList
        sta     ptr0
        lda     #>ForkObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

ForkObjectsList:
        .byte   2
        object  SPR_DIGIT, 0, 1, 186, 183
        object  SPR_POINTER, 0, 0, 28, 94

; -----------------------------------------------------------------------------
; TollObjects
TollObjects:
        lda     #<Sprites_common
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TollObjectsList
        sta     ptr0
        lda     #>TollObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TollObjectsList:
        .byte   2
        object  SPR_CURSOR, 0, 0, 104, 124
        object  OBJ_OFF, 0, 0, 104, 120

; -----------------------------------------------------------------------------
; QuitObjects
QuitObjects:
        lda     #<Sprites_common
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<QuitObjectsList
        sta     ptr0
        lda     #>QuitObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

QuitObjectsList:
        .byte   2
        object  SPR_CURSOR, 0, 0, 154, 132
        object  OBJ_OFF, 0, 0, 154, 128

; -----------------------------------------------------------------------------
; PickForkText
PickForkText:
        ldx     landmark
        cpx     #$07
        beq     @skip2
        cpx     #$0E
        beq     @skip1
        lda     #$02
        bne     @join1
@skip1:
        lda     #$01
        bne     @join1
@skip2:
        lda     #$00
@join1:
        sta     msgSub
        rts

; -----------------------------------------------------------------------------
; ForkMenuSize
ForkMenuSize:
        ldx     landmark
        cpx     #$10
        bne     @skip1
        lda     #$01
        bne     @skip2
@skip1:
        lda     #$02
@skip2:
        sta     menuMax
        rts

; -----------------------------------------------------------------------------
; TollInput
TollInput:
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
        jsr     PayToll
        jmp     @skip3
@skip2:
        cmp     #KEY_N
        bne     @exit
        lda     #$12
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
; PayToll - $8.50
PayToll:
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
        lda     cash
        sec
        sbc     #$52
        lda     cash1
        sbc     #$03
        lda     cash2
        sbc     #$00
        bcs     @skip1
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     WaitEnter2
        lda     #$12
        bne     @skip2
@skip1:
        lda     cash
        sec
        sbc     #$52
        sta     cash
        lda     cash1
        sbc     #$03
        sta     cash1
        lda     cash2
        sbc     #$00
        sta     cash2
        lda     #$00
@skip2:
        sta     submode
        rts

; -----------------------------------------------------------------------------
; SaveAndPowerOff
SaveAndPowerOff:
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
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        ldy     #$0F
        jsr     j_WaitFrames
        jsr     j_SaveGame
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldy     #$96
        jsr     j_WaitFrames
@loop1:
        lda     #SND_POWEROFF
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        jmp     @loop1

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts3
unused_rts3:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; QuitInput
QuitInput:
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
        jsr     SaveAndPowerOff
        jmp     @exit
@skip2:
        cmp     #KEY_N
        bne     @exit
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

; -----------------------------------------------------------------------------
; WaitEnter2
WaitEnter2:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     WaitEnter2
@skip1:
        cmp     joyPrev
        beq     WaitEnter2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     WaitEnter2
        lda     #SND_ENTER
        jsr     j_PlaySound
        rts

; -----------------------------------------------------------------------------
; MustTradeInput
MustTradeInput:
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
        lda     #$01
        sta     submode
        lda     #MODE_TRAIL
        sta     mode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; ColumbiaInput
ColumbiaInput:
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
        lda     #$01
        sta     submode
        lda     #MODE_COLUMBIA
        sta     mode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; Columbia2Input
Columbia2Input:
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
        lda     #$02
        sta     submode
        lda     #MODE_COLUMBIA
        sta     mode
        sta     screenDone
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_DemoPartySetup - Copy of DemoPartySetup for testing the ending.
unused_DemoPartySetup:
        lda     topRank
        bne     @exit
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
        sta     healthPoints
        lda     #$60
        sta     groundWater
        lda     #$EA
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
        jsr     unused_DemoNames
@exit:
        rts

; -----------------------------------------------------------------------------
; unused_DemoNames
unused_DemoNames:
        lda     #<unused_DemoNameText
        sta     ptr0
        lda     #>unused_DemoNameText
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

; <<<< end of unused code

unused_DemoNameText:
        .byte   "Zeke    Emily   Anna    Joey"
        .byte   "    Jed     Beth    "

; -----------------------------------------------------------------------------
; ComputePoints
ComputePoints:
        ldx     occupation
        inx
        stx     occupation
        jsr     DrawPeopleCount
        jsr     DrawPointsOxen
        jsr     DrawPointsParts
        jsr     DrawPointsClothing
        jsr     DrawPointsBullets
        jsr     DrawPointsFood
        jsr     DrawPointsCash
        jsr     PointsPeople
        jsr     PointsWagon
        jsr     PointsOxen
        jsr     PointsParts
        jsr     PointsClothing
        jsr     PointsBullets
        jsr     PointsFood
        jsr     PointsCash
        jsr     PointsTotal
        rts

; -----------------------------------------------------------------------------
; DrawPeopleCount
DrawPeopleCount:
        lda     #$61
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     partyCount
        cmp     #$05
        bcc     @skip1
        lda     #$05
        sta     partyCount
@skip1:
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

HealthPoints:
        .word   500, 400, 300, 200

; -----------------------------------------------------------------------------
; PointsPeople - 500/400/300/200 each by health.
PointsPeople:
        lda     partyCount
        sta     mulA
        lda     occupation
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     healthClass
        asl     a
        tax
        lda     HealthPoints,x
        sta     mul16B
        inx
        lda     HealthPoints,x
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        sta     score
        lda     mul40Res1
        sta     num32_1
        sta     scoreHi
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$7E
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsWagon - 50
PointsWagon:
        lda     #$32
        sta     mulA
        lda     occupation
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mulRes
        sta     score
        lda     scoreHi
        adc     #$00
        sta     scoreHi
        jsr     BinToDigits
        lda     #$BE
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsOxen - 4 each
PointsOxen:
        lda     oxen
        asl     a
        asl     a
        sta     mulA
        lda     occupation
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mulRes
        sta     score
        lda     scoreHi
        adc     #$00
        sta     scoreHi
        jsr     BinToDigits
        lda     #$FE
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsParts - 2 each
PointsParts:
        lda     wheels
        clc
        adc     axles
        clc
        adc     tongues
        cmp     #$09
        bcc     @skip1
        lda     #$09
@skip1:
        asl     a
        sta     mulA
        lda     occupation
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mulRes
        sta     score
        lda     scoreHi
        adc     #$00
        sta     scoreHi
        jsr     BinToDigits
        lda     #$3E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsClothing - 2 each
PointsClothing:
        lda     clothing
        asl     a
        sta     mulA
        lda     occupation
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     num32
        lda     mulResHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mulRes
        sta     score
        lda     scoreHi
        adc     mulResHi
        sta     scoreHi
        jsr     BinToDigits
        lda     #$7E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsBullets - 1 per 50
PointsBullets:
        lda     bullets
        sta     divNum
        lda     bulletsHi
        sta     divNumHi
        lda     #$32
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     mul24A
        lda     divNumHi
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     occupation
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mul40Res
        sta     score
        lda     scoreHi
        adc     mul40Res1
        sta     scoreHi
        jsr     BinToDigits
        lda     #$BE
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsFood - 1 per 25 pounds
PointsFood:
        lda     food
        sta     divNum
        lda     foodHi
        sta     divNumHi
        lda     #$19
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     occupation
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mul40Res
        sta     score
        lda     scoreHi
        adc     #$00
        sta     scoreHi
        jsr     BinToDigits
        lda     #$FE
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PointsCash - 1 per $5
PointsCash:
        lda     cash
        sta     div32Num
        lda     cash1
        sta     div32Num1
        lda     cash2
        sta     div32Num2
        lda     #$F4
        sta     div32Den
        lda     #$01
        sta     div32Den1
        lda     #$00
        sta     div32Num3
        sta     div32Den2
        sta     div32Den3
        jsr     j_Divide32
        lda     div32Num
        sta     mul24A
        lda     div32Num1
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     occupation
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     num32
        lda     mul40Res1
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        lda     score
        clc
        adc     mul40Res
        sta     score
        lda     scoreHi
        adc     mul40Res1
        sta     scoreHi
        jsr     BinToDigits
        lda     #$3E
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; RatePoints
RatePoints:
        lda     score
        sec
        sbc     #$71
        lda     scoreHi
        sbc     #$17
        bcc     @skip1
        lda     #$02
        bne     @join1
        lda     score
        sec
        sbc     #$B9
        lda     scoreHi
        sbc     #$0B
        bcc     @skip2
@skip1:
        lda     #$01
        bne     @join1
@skip2:
        lda     #$00
@join1:
        sta     rating
        rts

; -----------------------------------------------------------------------------
; PointsTotal
PointsTotal:
        lda     score
        sec
        sbc     #$0F
        lda     scoreHi
        sbc     #$27
        bcc     @skip1
        lda     #$0F
        sta     score
        lda     #$27
        sta     scoreHi
@skip1:
        jsr     RatePoints
        lda     score
        sta     num32
        lda     scoreHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$9E
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; CapCash
CapCash:
        lda     cash
        ldx     occupation
        dex
        beq     @skip2
        cpx     #$01
        beq     @skip1
        sec
        sbc     #$40
        lda     cash1
        sbc     #$9C
        lda     cash2
        sbc     #$00
        bcc     @exit
        lda     #$00
        sta     cash2
        lda     #$9C
        sta     cash1
        lda     #$40
        bne     @join1
@skip1:
        sec
        sbc     #$80
        lda     cash1
        sbc     #$38
        lda     cash2
        sbc     #$01
        bcc     @exit
        lda     #$01
        sta     cash2
        lda     #$38
        sta     cash1
        lda     #$80
        bne     @join1
@skip2:
        sec
        sbc     #$00
        lda     cash1
        sbc     #$71
        lda     cash2
        sbc     #$02
        bcc     @exit
        lda     #$02
        sta     cash2
        lda     #$71
        sta     cash1
        lda     #$00
@join1:
        sta     cash
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawPointsCash
DrawPointsCash:
        jsr     CapCash
        lda     cash
        sta     num32
        lda     cash1
        sta     num32_1
        lda     cash2
        sta     num32_2
        lda     cash3
        sta     num32_3
        jsr     BinToDigits
        lda     #$27
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawMoneyQuestion
        rts

; -----------------------------------------------------------------------------
; DrawPointsOxen
DrawPointsOxen:
        lda     oxen
        cmp     #$14
        bcc     @skip1
        lda     #$14
        sta     oxen
@skip1:
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$E1
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        jsr     DrawNumberLeft
        rts

; -----------------------------------------------------------------------------
; DrawPointsParts
DrawPointsParts:
        lda     wheels
        clc
        adc     axles
        clc
        adc     tongues
        cmp     #$09
        bcc     @skip1
        lda     #$09
@skip1:
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$21
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawNumberLeft
        rts

; -----------------------------------------------------------------------------
; DrawPointsClothing
DrawPointsClothing:
        lda     clothing
        cmp     #$63
        bcc     @skip1
        lda     #$63
        sta     clothing
@skip1:
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$61
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawNumberLeft
        rts

; -----------------------------------------------------------------------------
; DrawPointsBullets
DrawPointsBullets:
        lda     bullets
        sec
        sbc     #$F0
        lda     bulletsHi
        sbc     #$3C
        bcc     @skip1
        lda     #$F0
        sta     bullets
        lda     #$3C
        sta     bulletsHi
@skip1:
        lda     bullets
        sta     num32
        lda     bulletsHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$A1
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawNumberLeft
        rts

; -----------------------------------------------------------------------------
; DrawPointsFood
DrawPointsFood:
        lda     food
        sec
        sbc     #$D0
        lda     foodHi
        sbc     #$07
        bcc     @skip1
        lda     #$D0
        sta     food
        lda     #$07
        sta     foodHi
@skip1:
        lda     food
        sta     num32
        lda     foodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$E1
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawNumberLeft
        rts

; -----------------------------------------------------------------------------
; CheckTopTen
CheckTopTen:
        lda     score
        sec
        sbc     topScore9
        sta     tmpA
        lda     scoreHi
        sbc     topScore9Hi
        bcc     @join1
        bne     @skip1
        lda     tmpA
        beq     @join1
@skip1:
        jsr     FindTopTenSlot
        lda     #$01
        bne     @skip2
@join1:
        lda     #$00
@skip2:
        sta     msgItem
        sta     noTopTen
        rts

; -----------------------------------------------------------------------------
; DrawFinalScore
DrawFinalScore:
        lda     noTopTen
        bne     @exit
        lda     score
        sta     num32
        lda     scoreHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$F6
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawNumberLeft
@exit:
        rts

; -----------------------------------------------------------------------------
; FindTopTenSlot
FindTopTenSlot:
        lda     #$09
        sta     tmpA
@loop1:
        lda     tmpA
        asl     a
        tax
        lda     score
        sec
        sbc     topScores,x
        sta     tmpB
        inx
        lda     scoreHi
        sbc     topScores,x
        bcs     @skip1
@loop2:
        inc     tmpA
        jsr     InsertTopTen
        jmp     @exit
@skip1:
        bne     @skip2
        lda     tmpB
        beq     @loop2
@skip2:
        dec     tmpA
        bpl     @loop1
        bmi     @loop2
@exit:
        rts

; -----------------------------------------------------------------------------
; InsertTopTen
InsertTopTen:
        jsr     InsertTopName
        jsr     InsertTopScore
        jsr     InsertTopRating
        rts

; -----------------------------------------------------------------------------
; InsertTopName
InsertTopName:
        lda     tmpA
        cmp     #$09
        bne     @skip1
        ldx     #$90
        bne     @skip4
@skip1:
        ldx     #$08
        stx     tmpB
        inx
        stx     tmpC
@loop1:
        lda     #$09
        sta     tmpD
        lda     tmpB
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        lda     tmpC
        asl     a
        asl     a
        asl     a
        asl     a
        tay
@loop2:
        lda     topNames,x
        sta     topNames,y
        inx
        iny
        dec     tmpD
        bpl     @loop2
        dec     tmpC
        lda     tmpA
        bne     @skip2
        dec     tmpB
        bpl     @loop1
        bmi     @skip3
@skip2:
        dec     tmpB
        lda     tmpB
        cmp     tmpA
        bcs     @loop1
@skip3:
        lda     tmpA
        asl     a
        asl     a
        asl     a
        asl     a
        tax
@skip4:
        ldy     #$00
@loop3:
        lda     partyNames,y
        sta     topNames,x
        inx
        iny
        cpy     #$0A
        bcc     @loop3
        rts

; -----------------------------------------------------------------------------
; InsertTopScore
InsertTopScore:
        lda     tmpA
        cmp     #$09
        bne     @skip1
        asl     a
        tax
        bne     @skip4
@skip1:
        ldx     #$08
        stx     tmpB
        inx
        stx     tmpC
@loop1:
        lda     #$01
        sta     tmpD
        lda     tmpB
        asl     a
        tax
        lda     tmpC
        asl     a
        tay
@loop2:
        lda     topScores,x
        sta     topScores,y
        inx
        iny
        dec     tmpD
        bpl     @loop2
        dec     tmpC
        lda     tmpA
        bne     @skip2
        dec     tmpB
        bpl     @loop1
        bmi     @skip3
@skip2:
        dec     tmpB
        lda     tmpB
        cmp     tmpA
        bcs     @loop1
@skip3:
        lda     tmpA
        asl     a
        tax
@skip4:
        ldy     #$00
@loop3:
        lda     score,y
        sta     topScores,x
        inx
        iny
        cpy     #$02
        bcc     @loop3
        rts

; -----------------------------------------------------------------------------
; InsertTopRating
InsertTopRating:
        lda     tmpA
        cmp     #$09
        bne     @skip1
        tax
        bne     @skip4
@skip1:
        ldx     #$08
        stx     tmpB
        inx
        stx     tmpC
@loop1:
        ldx     tmpB
        ldy     tmpC
        lda     topRatings,x
        sta     topRatings,y
        dec     tmpC
        lda     tmpA
        bne     @skip2
        dec     tmpB
        bpl     @loop1
        bmi     @skip3
@skip2:
        dec     tmpB
        lda     tmpB
        cmp     tmpA
        bcs     @loop1
@skip3:
        ldx     tmpA
@skip4:
        lda     rating
        sta     topRatings,x
        rts

; -----------------------------------------------------------------------------
; ArrivalInput
ArrivalInput:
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
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$0F
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; Arrival2Input
Arrival2Input:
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
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$10
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; PointsInput
PointsInput:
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
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$11
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; TopTenInput
TopTenInput:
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
        lda     #MODE_SETUP
        sta     mode
        sta     submode
        ora     #$FF
        sta     screenDone
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_TestGraveName - Puts the first stock name on the tombstone.
unused_TestGraveName:
        lda     #<unused_DemoNameText
        sta     ptr0
        lda     #>unused_DemoNameText
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        cmp     #$20
        beq     @skip1
        sta     graveName,y
        iny
        cpy     #$08
        bcc     @loop1
@skip1:
        sty     graveNameLen
        rts

; <<<< end of unused code

GraveNameIndent:
        .byte   $04, $03, $03, $02, $02, $01, $01, $00, $00, $01, $00

; -----------------------------------------------------------------------------
; DrawGraveName
DrawGraveName:
        lda     #$CD
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        ldx     #$00
        stx     victim
        inx
        stx     altFont
        stx     graveExists
        ldy     graveNameLen
        sty     textLen
        lda     GraveNameIndent,y
        clc
        adc     mapPtr
        sta     mapPtr
        lda     #$00
        adc     mapPtrHi
        sta     mapPtrHi
        lda     #<graveName
        sta     textPtr
        lda     #>graveName
        sta     textPtrHi
        jsr     DrawStringAlt
        rts

; -----------------------------------------------------------------------------
; TombstoneInput
TombstoneInput:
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
        lda     graveVisit
        beq     @skip2
        lda     #$00
        sta     graveVisit
        sta     submode
        lda     #MODE_LANDMARK
        sta     mode
        bne     @skip3
@skip2:
        lda     #MODE_SETUP
        sta     mode
        sta     submode
@skip3:
        ora     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; BlankScreen7
BlankScreen7:
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        rts

; -----------------------------------------------------------------------------
; TestObjects
TestObjects:
        lda     #<Sprites_test
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TestObjectsList
        sta     ptr0
        lda     #>TestObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TestObjectsList:
        .byte   24
        object  SPR_TEST, 2, 0, 48, 168
        object  SPR_TEST, 3, 0, 144, 48
        object  SPR_TEST, 3, 1, 192, 48
        object  SPR_TEST, 3, 2, 144, 80
        object  SPR_TEST, 3, 3, 144, 112
        object  SPR_TEST, 3, 4, 64, 48
        object  SPR_TEST, 3, 5, 64, 112
        object  SPR_TEST, 3, 6, 32, 80
        object  SPR_TEST, 3, 7, 96, 80
        object  SPR_TEST, 3, 8, 32, 48
        object  SPR_TEST, 3, 9, 32, 112
        object  SPR_TEST, 3, 10, 96, 48
        object  SPR_TEST, 3, 11, 96, 112
        object  SPR_TEST, 3, 12, 224, 32
        object  OBJ_OFF, 2, 0, 180, 168
        object  SPR_TEST, 4, 0, 48, 208
        object  SPR_TEST, 0, 0, 128, 208
        object  SPR_TEST, 0, 0, 136, 208
        object  SPR_TEST, 0, 0, 144, 208
        object  SPR_TEST, 0, 0, 152, 208
        object  SPR_TEST, 0, 0, 160, 208
        object  SPR_TEST, 0, 0, 168, 208
        object  SPR_TEST, 0, 0, 176, 208
        object  SPR_TEST, 0, 0, 184, 208

; -----------------------------------------------------------------------------
; TestEepromObjects
TestEepromObjects:
        lda     #<Sprites_test
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TestEepromObjectsList
        sta     ptr0
        lda     #>TestEepromObjectsList
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TestEepromObjectsList:
        .byte   5
        object  SPR_TEST, 0, 0, 104, 63
        object  SPR_TEST, 0, 0, 112, 63
        object  SPR_TEST, 0, 0, 104, 79
        object  SPR_TEST, 0, 0, 112, 79
        object  SPR_TEST, 0, 16, 104, 68

; -----------------------------------------------------------------------------
; TestKeys
TestKeys:
        jsr     TestAllKeysDone
        lda     screenDone
        bne     @exit
        lda     keys
        cmp     testKeysPrev
        beq     @skip1
        sta     testKeysPrev
        ldx     #$08
        ldy     #$00
@loop1:
        lda     keys
        cmp     TestKeyMasks,y
        beq     @join1
        txa
        clc
        adc     #$08
        tax
        iny
        cpy     #$08
        bcc     @loop1
        bcs     @exit
@skip1:
        lda     keysGpio
        cmp     testGpioPrev
        beq     @exit
        sta     testGpioPrev
        ldx     #$48
        ldy     #$00
@loop2:
        lda     keysGpio
        cmp     TestGpioMasks,y
        beq     @join1
        txa
        clc
        adc     #$08
        tax
        iny
        cpy     #$05
        bcc     @loop2
        bcs     @exit
@join1:
        lda     #$01
        sta     obj0Anim,x
@exit:
        rts

TestKeyMasks:
        .byte   $80, $40, $20, $10, $08, $04, $02, $01

TestGpioMasks:
        .byte   $80, $40, $20, $10, $08

; -----------------------------------------------------------------------------
; BacklightHoldOff2
BacklightHoldOff2:
        lda     VT_GPIO_4144
        ora     #$01
        sta     VT_GPIO_4144
        lda     VT_GPIO_4147
        and     #$FE
        sta     VT_GPIO_4147
        rts

; -----------------------------------------------------------------------------
; TestAllKeysDone
TestAllKeysDone:
        ldx     #$08
@loop1:
        lda     obj0Anim,x
        cmp     #$01
        bne     @exit
        txa
        clc
        adc     #$08
        tax
        cpx     #$70
        bcc     @loop1
        jsr     j_UpdateSprites
@loop2:
        lda     keys
        bne     @loop2
        lda     keysGpio
        bne     @loop2
        jsr     WaitEnter2
        lda     #$01
        sta     submode
        sta     screenDone
        lda     #MODE_TEST
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; TestColorLoop
TestColorLoop:
        lda     #$01
        sta     tmpA
@loop1:
        jsr     WaitEnter2
        jsr     TestShowColor
        inc     tmpA
        lda     tmpA
        cmp     #$04
        bcc     @loop1
        jsr     WaitEnter2
        ldy     #$06
        jsr     j_WaitFrames
@loop2:
        lda     #SND_POWEROFF
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        jmp     @loop2

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts4
unused_rts4:
        rts

; <<<< end of unused code

ColorRed:
        .word   $7C00

ColorGreen:
        .word   $03E0

ColorBlue:
        .word   $001F

ColorWhite:
        .word   $7FFF

; -----------------------------------------------------------------------------
; TestRed
TestRed:
        lda     #<ColorRed
        sta     ptr1
        lda     #>ColorRed
        sta     ptr1Hi
        jsr     SetBackdrop
        rts

; -----------------------------------------------------------------------------
; TestGreen
TestGreen:
        lda     #<ColorGreen
        sta     ptr1
        lda     #>ColorGreen
        sta     ptr1Hi
        jsr     SetBackdrop
        rts

; -----------------------------------------------------------------------------
; TestBlue
TestBlue:
        lda     #<ColorBlue
        sta     ptr1
        lda     #>ColorBlue
        sta     ptr1Hi
        jsr     SetBackdrop
        rts

; -----------------------------------------------------------------------------
; TestWhite
TestWhite:
        lda     #<ColorWhite
        sta     ptr1
        lda     #>ColorWhite
        sta     ptr1Hi
        jsr     SetBackdrop
        rts

ColorJump:
        .word   TestRed, TestGreen, TestBlue, TestWhite

; -----------------------------------------------------------------------------
; TestShowColor
TestShowColor:
        lda     tmpA
        asl     a
        tay
        lda     ColorJump,y
        sta     ptr0
        iny
        lda     ColorJump,y
        sta     ptr0Hi
        jmp     (ptr0)

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts5
unused_rts5:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; SetBackdrop
SetBackdrop:
        lda     #<bgPalBuf
        sta     ptr0
        lda     #>bgPalBuf
        sta     ptr0Hi
        ldy     #$00
        lda     (ptr1),y
        sta     (ptr0),y
        iny
        lda     (ptr1),y
        sta     (ptr0),y
        lda     nmiFlags
        ora     #$20
        sta     nmiFlags
@loop1:
        lda     nmiFlags
        and     #$20
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; SaveGrave
SaveGrave:
        lda     #$BF
        sta     eeAddr
        lda     #$00
        sta     eePage
        tay
@loop1:
        lda     graveName,y
        sta     eeData
        jsr     j_EepromWrite
        inc     eeAddr
        iny
        cpy     #$0E
        bcc     @loop1
        rts

TestPattern:
        .byte   $E1, $E2, $E3, $E4, $E5, $E6, $E7, $E8

; -----------------------------------------------------------------------------
; TestEeprom - Write and verify $E1-$E8.
TestEeprom:
        lda     #$F0
        sta     eeAddr
        lda     #$01
        sta     eePage
        ldy     #$00
@loop1:
        lda     TestPattern,y
        sta     eeData
        jsr     j_EepromWrite
        inc     eeAddr
        iny
        cpy     #$08
        bcc     @loop1
        lda     #$F0
        sta     eeAddr
        lda     #$01
        sta     eePage
        ldy     #$00
@loop2:
        jsr     j_EepromRead
        lda     eeData
        sta     testBuf,y
        cmp     TestPattern,y
        bne     @skip1
        inc     eeAddr
        iny
        cpy     #$08
        bcc     @loop2
        lda     #$01
        bne     @skip2
@skip1:
        lda     #$02
@skip2:
        sta     obj14Frame
        jsr     j_EepromFormat
        lda     #$0B
        sta     obj14Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; EraseSavedGame
EraseSavedGame:
        lda     #$01
        sta     eePage
        lda     #$F0
        sta     eeAddr
        lda     #$00
        sta     eeData
        jsr     j_EepromWrite
        lda     #$01
        sta     eePage
        lda     #$F1
        sta     eeAddr
        lda     #$00
        sta     eeData
        jsr     j_EepromWrite
        rts

; -----------------------------------------------------------------------------
; DrawVersionDigits
DrawVersionDigits:
        ldx     #$80
        ldy     #$00
@loop1:
        lda     BuildDateShown,y
        sec
        sbc     #$30
        sta     obj0Frame,x
        txa
        clc
        adc     #$08
        tax
        iny
        cpy     #$08
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; TestEeAddrInput
TestEeAddrInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
@loop1:
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        sta     screenDone
        inc     submode
        lda     digit5
        sta     testPage
        lda     digit4
        asl     a
        asl     a
        asl     a
        asl     a
        sta     testAddr
        jmp     @exit
@skip2:
        cmp     #KEY_LEFT
        bne     @skip3
        beq     @skip4
@skip3:
        cmp     #KEY_RIGHT
        bne     @skip5
@skip4:
        ldx     cursor
        lda     TestOtherDigit,x
        jmp     @skip9
@skip5:
        cmp     #KEY_DOWN
        bne     @skip7
        ldx     cursor
        beq     @loop2
        ldx     digit4
        inx
        cpx     #$10
        bcc     @skip6
        ldx     #$00
@skip6:
        stx     digit4
        jmp     @join1
@loop2:
        lda     digit5
        eor     #$01
        sta     digit5
        jmp     @join1
@skip7:
        cmp     #KEY_UP
        bne     @exit
        ldx     cursor
        beq     @loop2
        ldx     digit4
        dex
        bpl     @skip8
        ldx     #$0F
@skip8:
        stx     digit4
        jmp     @join1
@skip9:
        sta     cursor
@join1:
        lda     cursor
        asl     a
        tax
        lda     TestAddrCursorPos,x
        sta     obj4X
        lda     TestAddrCursorPos+1,x
        sta     obj4Y
        lda     digit5
        sta     obj0Frame
        lda     digit4
        sta     obj1Frame
@exit:
        rts

TestAddrCursorPos:
        .byte   $68, $44, $70, $44

TestOtherDigit:
        .byte   $01, $00

TestWriteCursorPos:
        .byte   $68, $54, $70, $54

; -----------------------------------------------------------------------------
; TestEeWriteInput
TestEeWriteInput:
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
        sta     screenDone
        inc     submode
        jsr     TestEeFill
        jmp     @exit
@skip2:
        cmp     #KEY_LEFT
        bne     @skip3
        beq     @skip4
@skip3:
        cmp     #KEY_RIGHT
        bne     @skip5
@skip4:
        lda     TestOtherDigit,x
        jmp     @skip9
@skip5:
        cmp     #KEY_DOWN
        bne     @skip7
        lda     digit5,x
        tay
        iny
        cpy     #$10
        bcc     @skip6
        ldy     #$00
@skip6:
        tya
        sta     digit5,x
        jmp     @join1
@skip7:
        cmp     #KEY_UP
        bne     @exit
        lda     digit5,x
        tay
        dey
        bpl     @skip8
        ldy     #$0F
@skip8:
        tya
        sta     digit5,x
        jmp     @join1
@skip9:
        sta     cursor
@join1:
        lda     cursor
        asl     a
        tax
        lda     TestWriteCursorPos,x
        sta     obj4X
        lda     TestWriteCursorPos+1,x
        sta     obj4Y
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; TestEeWriteInit
TestEeWriteInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     cursor
        lda     #$68
        sta     obj4X
        lda     #$54
        sta     obj4Y
        rts

; -----------------------------------------------------------------------------
; TestEeFill
TestEeFill:
        lda     testAddr
        sta     eeAddr
        lda     testPage
        sta     eePage
        lda     digit5
        asl     a
        asl     a
        asl     a
        asl     a
        ora     digit4
        sta     eeData
        ldy     #$00
@loop1:
        jsr     j_EepromWrite
        inc     eeAddr
        iny
        cpy     #$10
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; TestEeDump
TestEeDump:
        lda     testAddr
        sta     eeAddr
        lda     testPage
        sta     eePage
        ldy     #$00
@loop1:
        jsr     j_EepromRead
        lda     eeData
        sta     bgPalBuf,y
        inc     eeAddr
        iny
        cpy     #$10
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; TestEeReadInput
TestEeReadInput:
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
        sta     screenDone
        inc     submode
        jsr     TestEeFill
        jmp     @exit
@skip2:
        cmp     #KEY_LEFT
        bne     @skip3
        beq     @skip4
@skip3:
        cmp     #KEY_RIGHT
        bne     @skip5
@skip4:
        lda     TestOtherDigit,x
        jmp     @skip9
@skip5:
        cmp     #KEY_DOWN
        bne     @skip7
        lda     digit5,x
        tay
        iny
        cpy     #$10
        bcc     @skip6
        ldy     #$00
@skip6:
        tya
        sta     digit5,x
        jmp     @join1
@skip7:
        cmp     #KEY_UP
        bne     @exit
        lda     digit5,x
        tay
        dey
        bpl     @skip8
        ldy     #$0F
@skip8:
        tya
        sta     digit5,x
        jmp     @join1
@skip9:
        sta     cursor
@join1:
        lda     cursor
        asl     a
        tax
        lda     TestWriteCursorPos,x
        sta     obj4X
        lda     TestWriteCursorPos+1,x
        sta     obj4Y
        lda     digit5
        sta     obj2Frame
        lda     digit4
        sta     obj3Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; TestEeClearPal
TestEeClearPal:
        lda     #$20
        ldy     #$00
@loop1:
        sta     bgPalBuf,y
        iny
        cpy     #$80
        bcc     @loop1
        rts

; 2228 bytes of $FF up to the end of the bank

.endscope
