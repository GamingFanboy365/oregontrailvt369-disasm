; =============================================================================
; Bank $35: hunting
; =============================================================================

.segment "BANK35"
.scope Bank35
BANK = $35

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate        ; not used in this bank
ClearTileMap:        thunk   Far_ClearTileMap
BinToDigits:         thunk   Far_BinToDigits
DrawMoneyRight:      thunk   Far_DrawMoneyRight        ; not used in this bank
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight        ; not used in this bank
DayToMonth:          thunk   Far_DayToMonth        ; not used in this bank
WrapYear:            thunk   Far_WrapYear
InitCash:            thunk   Far_InitCash        ; not used in this bank
DrawString:          thunk   Far_DrawString        ; not used in this bank
UploadTileMap:       thunk   Far_UploadTileMap
UploadTileMap2:      thunk   Far_UploadTileMap2        ; not used in this bank
DrawText224:         thunk   Far_DrawText224        ; not used in this bank
DrawStringAlt:       thunk   Far_DrawStringAlt        ; not used in this bank
UpdateHealth:        thunk   Far_UpdateHealth        ; not used in this bank
UpdateWeather:       thunk   Far_UpdateWeather        ; not used in this bank
UpdateGround:        thunk   Far_UpdateGround        ; not used in this bank
DrawTextBox:         thunk   Far_DrawTextBox        ; not used in this bank
ClampFood:           thunk   Far_ClampFood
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
DrawNumberLeft:      thunk   Far_DrawNumberLeft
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
; Scr_HuntIntro
Scr_HuntIntro:
        lda     #$00
        sta     screenDone
        lda     #SCR_HUNT_HELP
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_HUNT
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
@loop1:
        jsr     HuntIntroInput
        lda     screenDone
        beq     @loop1
@loop2:
        lda     joy
        bne     @loop2
        rts

; -----------------------------------------------------------------------------
; Scr_Hunt
Scr_Hunt:
        jsr     HuntInit
        lda     #SCR_HUNT
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     ClearTileMap
        jsr     PlaceScenery
        lda     #$09
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     HuntObjects
        jsr     PlaceHunter
        jsr     j_UpdateSprites
        jsr     ShowScreen
        lda     #$00
        sta     screenDone
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     SpawnAnimal
        jsr     MoveAnimals
        jsr     AnimateAnimals
        jsr     HunterInput
        jsr     MoveBullet
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        lda     #$02
        sta     submode
        rts

; -----------------------------------------------------------------------------
; Scr_HuntResult
Scr_HuntResult:
        lda     #$00
        sta     screenDone
        lda     #SCR_HUNT_RESULT
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_HUNT
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     TakeMeat
        jsr     DrawMessage
        jsr     DrawMeatWeight
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     HuntResultInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; HuntInit - 30 seconds on the clock.
HuntInit:
        lda     #$00
        sta     meat
        sta     meatHi
        lda     #$1E
        sta     loadSecs
        lda     #$3C
        sta     loadFrames
        jsr     j_Random
        lda     rng0
        and     #$0F
        sta     huntSeed
        lda     #$00
        sta     hunterStep
        sta     bgPalBuf
        sta     bgPalBuf1
        sta     $0402
        sta     $0403
        sta     $0404
        sta     $0405
        sta     spawnTimer
        sta     animalTimer
        rts

; -----------------------------------------------------------------------------
; HuntObjects
HuntObjects:
        lda     #$17
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<HuntObjects_list
        sta     ptr0
        lda     #>HuntObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

HuntObjects_list:
        .byte   6
        object  SPR_HUNTER, 0, 0, 178, 199
        object  OBJ_OFF, 12, 0, 178, 199
        object  OBJ_OFF, 0, 0, 146, 32
        object  OBJ_OFF, 2, 0, 50, 80
        object  OBJ_OFF, 4, 0, 82, 128
        object  OBJ_OFF, 6, 0, 98, 160

; -----------------------------------------------------------------------------
; PlaceScenery - Scatter 5-8 obstacles suited to the landmark.
PlaceScenery:
        jsr     j_Random
        lda     rng0
        and     #$03
        clc
        adc     #$05
        sta     objByte0
        sta     sceneryCount
@loop1:
        jsr     j_Random
        lda     rng0
        and     #$07
        cmp     #$06
        bcc     @skip1
        sec
        sbc     #$06
@skip1:
        sta     objLoop
        asl     a
        asl     a
        tax
        lda     SceneryRange,x
        sta     objByte2
        lda     SceneryRange+1,x
        sta     objByte3
        lda     SceneryRange+2,x
        sta     objByte4
        lda     SceneryRange+3,x
        sta     objByte5
        lda     landmark
        cmp     objByte2
        bcc     @join1
        cmp     objByte3
        bcs     @join1
        jmp     @skip2
@join1:
        lda     objByte4
        cmp     #$FF
        beq     @loop1
        lda     landmark
        cmp     objByte4
        bcc     @loop1
        cmp     objByte5
        bcs     @loop1
@skip2:
        jsr     PlaceOneScenery
        dec     objByte0
        lda     objByte0
        bne     @loop1
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; PlaceOneScenery
PlaceOneScenery:
        lda     objLoop
        asl     a
        tax
        lda     SceneryTables,x
        sta     ptr1
        lda     SceneryTables+1,x
        sta     ptr1Hi
        lda     rng1
        and     #$03
        asl     a
        tay
        lda     (ptr1),y
        sta     blkPtr
        iny
        lda     (ptr1),y
        sta     blkPtrHi
@loop1:
        jsr     j_Random
        lda     rng0
        and     #$1F
        cmp     #$1A
        bcc     @skip1
        sec
        sbc     #$1A
@skip1:
        sta     blkX
        lda     rng1
        and     #$1F
        cmp     #$18
        bcc     @skip2
        sec
        sbc     #$18
@skip2:
        sta     blkY
        jsr     SceneryFits
        beq     @loop1
        jsr     j_DrawTileBlockNoUpload
        jsr     AddSceneryBox
        rts

; -----------------------------------------------------------------------------
; SceneryFits - Zero if the area is already occupied.
SceneryFits:
        ldy     #$00
        lda     (blkPtr),y
        sta     blkW
        iny
        lda     (blkPtr),y
        sta     blkH
        lda     #$00
        sta     mapPtrHi
        lda     blkY
        asl     a
        rol     mapPtrHi
        asl     a
        rol     mapPtrHi
        asl     a
        rol     mapPtrHi
        asl     a
        rol     mapPtrHi
        asl     a
        rol     mapPtrHi
        sta     mapPtr
        lda     mapPtr
        clc
        adc     blkX
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        ldx     #$00
@loop1:
        ldy     #$00
@loop2:
        lda     (mapPtr),y
        bne     @skip1
        iny
        cpy     blkW
        bcc     @loop2
        lda     mapPtr
        clc
        adc     #$20
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inx
        cpx     blkH
        bcc     @loop1
        lda     #$01
        jmp     @exit
@skip1:
        lda     #$00
@exit:
        rts

; -----------------------------------------------------------------------------
; AddSceneryBox
AddSceneryBox:
        lda     objByte0
        sec
        sbc     #$01
        asl     a
        asl     a
        tax
        lda     blkX
        asl     a
        asl     a
        asl     a
        sta     sceneryBoxes,x
        lda     blkX
        clc
        adc     blkW
        asl     a
        asl     a
        asl     a
        sta     sceneryBoxes1,x
        lda     blkY
        asl     a
        asl     a
        asl     a
        sta     sceneryBoxes2,x
        lda     blkY
        clc
        adc     blkH
        asl     a
        asl     a
        asl     a
        sta     sceneryBoxes3,x
        rts

; -----------------------------------------------------------------------------
; PlaceHunter
PlaceHunter:
        lda     #$00
        asl     a
        tax
        lda     SceneryTables,x
        sta     ptr1
        lda     SceneryTables+1,x
        sta     ptr1Hi
        lda     #$00
        tay
        lda     (ptr1),y
        sta     blkPtr
        iny
        lda     (ptr1),y
        sta     blkPtrHi
@loop1:
        jsr     j_Random
        lda     rng0
        and     #$1F
        cmp     #$1A
        bcc     @skip1
        sec
        sbc     #$1A
@skip1:
        sta     blkX
        lda     rng1
        and     #$1F
        cmp     #$18
        bcc     @skip2
        sec
        sbc     #$18
@skip2:
        sta     blkY
        jsr     SceneryFits
        beq     @loop1
        lda     blkX
        asl     a
        asl     a
        asl     a
        sta     obj0X
        lda     blkY
        asl     a
        asl     a
        asl     a
        sta     obj0Y
        lda     rng2
        and     #$07
        sta     obj0Anim
        rts

; -----------------------------------------------------------------------------
; SpawnAnimal
SpawnAnimal:
        lda     spawnTimer
        bne     @exit
        lda     #$3F
        sta     spawnTimer
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        asl     a
        tax
        lda     obj2Sprite,x
        cmp     #$FF
        bne     @skip3
        jsr     j_Random
        ldy     #$00
@loop2:
        lda     rng0
        cmp     AnimalOdds,y
        bcc     @skip1
        iny
        cpy     #$05
        bcc     @loop2
@skip1:
        tya
        sta     objLoop
        asl     a
        asl     a
        tay
        lda     AnimalRange,y
        sta     objByte2
        lda     AnimalRange+1,y
        sta     objByte3
        lda     AnimalRange+2,y
        sta     objByte4
        lda     AnimalRange+3,y
        sta     objByte5
        lda     landmark
        cmp     objByte2
        bcc     @join1
        cmp     objByte3
        bcs     @join1
        jmp     @skip2
@join1:
        lda     objByte4
        cmp     #$FF
        beq     @exit
        lda     landmark
        cmp     objByte4
        bcc     @exit
        cmp     objByte5
        bcs     @exit
@skip2:
        jsr     SpawnSide
        jmp     @exit
@skip3:
        inc     objByte0
        lda     objByte0
        cmp     #$04
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; SpawnSide
SpawnSide:
        jsr     j_Random
        lda     rng0
        cmp     #$80
        bcs     @skip1
        jsr     SpawnFromRight
        jmp     @exit
@skip1:
        jsr     SpawnFromLeft
@exit:
        rts

; -----------------------------------------------------------------------------
; SpawnFromRight
SpawnFromRight:
        lda     objLoop
        asl     a
        sta     obj2Anim,x
        lda     #$00
        sta     obj2Frame,x
        lda     rng1
        cmp     #$D0
        bcc     @skip1
        sec
        sbc     #$D0
@skip1:
        sta     obj2Y,x
        lda     #$00
        sta     obj2YHi,x
        lda     #$E0
        sta     obj2X,x
        lda     #$FF
        sta     obj2XHi,x
        lda     rng2
        and     #$40
        sta     obj2Extra,x
        lda     rng2
        and     #$03
        bne     @skip2
        ora     #$01
@skip2:
        ora     obj2Extra,x
        ora     #$03
        sta     obj2Extra,x
        lda     #$08
        sta     obj2Sprite,x
        rts

; -----------------------------------------------------------------------------
; SpawnFromLeft
SpawnFromLeft:
        lda     objLoop
        asl     a
        clc
        adc     #$01
        sta     obj2Anim,x
        lda     #$00
        sta     obj2Frame,x
        lda     rng1
        cmp     #$D0
        bcc     @skip1
        sec
        sbc     #$D0
@skip1:
        sta     obj2Y,x
        lda     #$00
        sta     obj2YHi,x
        lda     #$FF
        sta     obj2X,x
        lda     #$00
        sta     obj2XHi,x
        lda     rng2
        and     #$40
        ora     #$80
        sta     obj2Extra,x
        lda     rng2
        and     #$03
        bne     @skip2
        ora     #$01
@skip2:
        ora     obj2Extra,x
        ora     #$03
        sta     obj2Extra,x
        lda     #$08
        sta     obj2Sprite,x
        rts

; -----------------------------------------------------------------------------
; MoveAnimals
MoveAnimals:
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        asl     a
        tax
        lda     obj2Sprite,x
        cmp     #$FF
        beq     @join1
        lda     obj2Frame,x
        cmp     #$03
        beq     @join1
        lda     obj2Extra,x
        and     #$03
        sta     objLoop
        lda     obj2Extra,x
        and     #$80
        beq     @skip2
        lda     obj2Extra,x
        and     #$40
        beq     @skip1
        jsr     MoveLeftDown
        jmp     @join1
@skip1:
        jsr     MoveLeftUp
        jmp     @join1
@skip2:
        lda     obj2Extra,x
        and     #$40
        beq     @skip3
        jsr     MoveRightDown
        jmp     @join1
@skip3:
        jsr     MoveRightUp
@join1:
        jsr     CullAnimal
        inc     objByte0
        lda     objByte0
        cmp     #$04
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; MoveLeftDown
MoveLeftDown:
        jsr     ProbeDown
        jsr     ProbeScenery
        bne     @skip5
        jsr     ProbeLeft
        jsr     ProbeScenery
        bne     @skip4
        ldy     objByte0
        lda     bgPalBuf,y
        bne     @skip1
        jsr     HunterBox
        jsr     j_BoxOverlap16
        bne     @skip3
        jmp     @skip2
@skip1:
        lda     bgPalBuf,y
        sec
        sbc     #$01
        sta     bgPalBuf,y
@skip2:
        lda     obj2X,x
        sec
        sbc     objLoop
        sta     obj2X,x
        lda     obj2XHi,x
        sbc     #$00
        sta     obj2XHi,x
        lda     obj2Y,x
        clc
        adc     #$01
        sta     obj2Y,x
        lda     obj2YHi,x
        adc     #$00
        sta     obj2YHi,x
        jmp     @exit
@skip3:
        lda     #$08
        sta     bgPalBuf,y
@skip4:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$40
        sta     obj2Extra,x
        jmp     @exit
@loop1:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$00
        sta     obj2Extra,x
        jmp     @exit
@skip5:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        lda     obj2Extra,x
        and     #$BF
        sta     obj2Extra,x
        jmp     @exit
@exit:
        rts

; -----------------------------------------------------------------------------
; MoveLeftUp
MoveLeftUp:
        jsr     ProbeUp
        jsr     ProbeScenery
        bne     @skip6
        jsr     ProbeLeft
        jsr     ProbeScenery
        bne     @skip4
        ldy     objByte0
        lda     bgPalBuf,y
        bne     @skip1
        jsr     HunterBox
        jsr     j_BoxOverlap16
        bne     @skip3
        jmp     @skip2
@skip1:
        lda     bgPalBuf,y
        sec
        sbc     #$01
        sta     bgPalBuf,y
@skip2:
        lda     obj2X,x
        sec
        sbc     objLoop
        sta     obj2X,x
        lda     obj2XHi,x
        sbc     #$00
        sta     obj2XHi,x
        lda     obj2Y,x
        sec
        sbc     #$01
        sta     obj2Y,x
        lda     obj2YHi,x
        sbc     #$00
        sta     obj2YHi,x
        jmp     @exit
@skip3:
        lda     #$08
        sta     bgPalBuf,y
@skip4:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @skip5
@loop1:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$40
        sta     obj2Extra,x
        jmp     @exit
@skip5:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$00
        sta     obj2Extra,x
        jmp     @exit
@skip6:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        lda     obj2Extra,x
        ora     #$40
        sta     obj2Extra,x
        jmp     @exit
@exit:
        rts

; -----------------------------------------------------------------------------
; MoveRightDown
MoveRightDown:
        jsr     ProbeDown
        jsr     ProbeScenery
        bne     @skip5
        jsr     ProbeRight
        jsr     ProbeScenery
        bne     @skip4
        ldy     objByte0
        lda     bgPalBuf,y
        bne     @skip1
        jsr     HunterBox
        jsr     j_BoxOverlap16
        bne     @skip3
        jmp     @skip2
@skip1:
        lda     bgPalBuf,y
        sec
        sbc     #$01
        sta     bgPalBuf,y
@skip2:
        lda     obj2X,x
        clc
        adc     objLoop
        sta     obj2X,x
        lda     obj2XHi,x
        adc     #$00
        sta     obj2XHi,x
        lda     obj2Y,x
        clc
        adc     #$01
        sta     obj2Y,x
        lda     obj2YHi,x
        adc     #$00
        sta     obj2YHi,x
        jmp     @exit
@skip3:
        lda     #$08
        sta     bgPalBuf,y
@skip4:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$C0
        sta     obj2Extra,x
        jmp     @exit
@loop1:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$80
        sta     obj2Extra,x
        jmp     @exit
@skip5:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        lda     obj2Extra,x
        and     #$BF
        sta     obj2Extra,x
        jmp     @exit
@exit:
        rts

; -----------------------------------------------------------------------------
; MoveRightUp
MoveRightUp:
        jsr     ProbeUp
        jsr     ProbeScenery
        bne     @skip6
        jsr     ProbeRight
        jsr     ProbeScenery
        bne     @skip4
        ldy     objByte0
        lda     bgPalBuf,y
        bne     @skip1
        jsr     HunterBox
        jsr     j_BoxOverlap16
        bne     @skip3
        jmp     @skip2
@skip1:
        lda     bgPalBuf,y
        sec
        sbc     #$01
        sta     bgPalBuf,y
@skip2:
        lda     obj2X,x
        clc
        adc     objLoop
        sta     obj2X,x
        lda     obj2XHi,x
        adc     #$00
        sta     obj2XHi,x
        lda     obj2Y,x
        sec
        sbc     #$01
        sta     obj2Y,x
        lda     obj2YHi,x
        sbc     #$00
        sta     obj2YHi,x
        jmp     @exit
@skip3:
        lda     #$08
        sta     bgPalBuf,y
@skip4:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @skip5
@loop1:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$C0
        sta     obj2Extra,x
        jmp     @exit
@skip5:
        jsr     TurnAnimal
        lda     obj2Extra,x
        and     #$0F
        ora     #$80
        sta     obj2Extra,x
        jmp     @exit
@skip6:
        jsr     j_Random
        lda     rng0
        and     #$01
        beq     @loop1
        lda     obj2Extra,x
        ora     #$40
        sta     obj2Extra,x
        jmp     @exit
@exit:
        rts

; -----------------------------------------------------------------------------
; TurnAnimal
TurnAnimal:
        lda     obj2Anim,x
        eor     #$FF
        and     #$01
        sta     rngTmp
        lda     obj2Anim,x
        and     #$FE
        ora     rngTmp
        sta     obj2Anim,x
        rts

; -----------------------------------------------------------------------------
; ProbeLeft
ProbeLeft:
        ldy     #$00
        jsr     AnimalProbeBox
        rts

; -----------------------------------------------------------------------------
; ProbeDown
ProbeDown:
        ldy     #$04
        jsr     AnimalProbeBox
        rts

; -----------------------------------------------------------------------------
; ProbeUp
ProbeUp:
        ldy     #$08
        jsr     AnimalProbeBox
        rts

; -----------------------------------------------------------------------------
; ProbeRight
ProbeRight:
        ldy     #$0C
        jsr     AnimalProbeBox
        rts

; -----------------------------------------------------------------------------
; AnimalProbeBox
AnimalProbeBox:
        txa
        pha
        lda     obj2Anim,x
        lsr     a
        asl     a
        tax
        lda     AnimalProbes,x
        sta     sprPalPtr
        lda     AnimalProbes+1,x
        sta     sprPalPtrHi
        pla
        tax
        lda     (sprPalPtr),y
        clc
        adc     obj2X,x
        sta     hitAx0
        lda     obj2XHi,x
        adc     #$00
        sta     hitAx0Hi
        iny
        lda     (sprPalPtr),y
        clc
        adc     obj2Y,x
        sta     hitAy0
        lda     obj2YHi,x
        adc     #$00
        sta     hitAy0Hi
        iny
        lda     (sprPalPtr),y
        clc
        adc     obj2X,x
        sta     hitAx1
        lda     obj2XHi,x
        adc     #$00
        sta     hitAx1Hi
        iny
        lda     (sprPalPtr),y
        clc
        adc     obj2Y,x
        sta     hitAy1
        lda     obj2YHi,x
        adc     #$00
        sta     hitAy1Hi
        rts

; Per animal: probe boxes x0,y0,x1,y1 for left, down, up, right
AnimalProbes:
        .word   AnimalProbe0, AnimalProbe1, AnimalProbe2, AnimalProbe3, AnimalProbe4, AnimalProbe5

AnimalProbe0:
        .byte   $00, $09, $02, $0E
        .byte   $04, $0F, $0B, $11
        .byte   $04, $06, $0B, $08
        .byte   $0D, $09, $0F, $0E

AnimalProbe1:
        .byte   $02, $09, $04, $0E
        .byte   $06, $0F, $19, $11
        .byte   $06, $06, $19, $08
        .byte   $1B, $09, $1D, $0E

AnimalProbe2:
        .byte   $01, $0D, $04, $1D
        .byte   $06, $1E, $19, $20
        .byte   $06, $0A, $19, $0C
        .byte   $1B, $0D, $1E, $1D

AnimalProbe3:
        .byte   $01, $0D, $04, $1D
        .byte   $06, $1E, $19, $20
        .byte   $06, $0A, $19, $0C
        .byte   $1B, $0D, $1E, $1D

AnimalProbe4:
        .byte   $01, $03, $03, $0D
        .byte   $05, $0E, $1A, $10
        .byte   $05, $00, $1A, $02
        .byte   $1C, $03, $1E, $0D

AnimalProbe5:
        .byte   $01, $10, $04, $1D
        .byte   $06, $1E, $19, $20
        .byte   $06, $0D, $19, $0F
        .byte   $1B, $10, $1E, $1D

; -----------------------------------------------------------------------------
; ProbeScenery
ProbeScenery:
        txa
        pha
        lda     #$00
        sta     objByte2
@loop1:
        lda     objByte2
        asl     a
        asl     a
        tax
        lda     sceneryBoxes,x
        sta     hitBx0
        lda     sceneryBoxes1,x
        sta     hitBx1
        lda     sceneryBoxes2,x
        sta     hitBy0
        lda     sceneryBoxes3,x
        sta     hitBy1
        lda     #$00
        sta     hitBx0Hi
        sta     hitBy0Hi
        sta     hitBx1Hi
        sta     hitBy1Hi
        jsr     j_BoxOverlap16
        bne     @skip1
        inc     objByte2
        lda     objByte2
        cmp     sceneryCount
        bcc     @loop1
        pla
        tax
        lda     #$00
        jmp     @exit
@skip1:
        pla
        tax
        lda     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterBox
HunterBox:
        lda     obj0X
        sta     hitBx0
        lda     obj0Y
        sta     hitBy0
        lda     obj0X
        clc
        adc     #$20
        sta     hitBx1
        lda     obj0Y
        clc
        adc     #$20
        sta     hitBy1
        lda     #$00
        sta     hitBx0Hi
        sta     hitBy0Hi
        sta     hitBx1Hi
        sta     hitBy1Hi
        rts

; -----------------------------------------------------------------------------
; CullAnimal
CullAnimal:
        lda     obj2YHi,x
        cmp     #$FF
        bne     @skip1
        lda     obj2Y,x
        cmp     #$E0
        bcs     @exit
        jmp     @join1
@skip1:
        lda     obj2Y,x
        cmp     #$E0
        bcc     @skip2
        jmp     @join1
@skip2:
        lda     obj2XHi,x
        cmp     #$FF
        bne     @skip3
        lda     obj2X,x
        cmp     #$E0
        bcs     @exit
        jmp     @join1
@skip3:
        lda     obj2XHi,x
        cmp     #$01
        bne     @exit
@join1:
        lda     #$FF
        sta     obj2Sprite,x
@exit:
        rts

; -----------------------------------------------------------------------------
; AnimateAnimals
AnimateAnimals:
        lda     animalTimer
        bne     @exit
        lda     #$07
        sta     animalTimer
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        asl     a
        tax
        lda     obj2Sprite,x
        cmp     #$FF
        beq     @join1
        lda     obj2Frame,x
        cmp     #$03
        beq     @join1
        inc     obj2Frame,x
        lda     obj2Frame,x
        cmp     #$03
        bcc     @join1
        lda     #$00
        sta     obj2Frame,x
@join1:
        inc     objByte0
        lda     objByte0
        cmp     #$04
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterInput - Eight directions, using the GPIO diagonals.
HunterInput:
        lda     keys
        and     #$08
        bne     @skip1
        lda     keys
        and     #$04
        bne     @skip2
        lda     keys
        and     #$02
        bne     @skip3
        lda     keys
        and     #$01
        bne     @skip4
        lda     keysGpio
        and     #$80
        bne     @skip5
        lda     keysGpio
        and     #$40
        bne     @skip6
        lda     keysGpio
        and     #$20
        bne     @skip7
        lda     keysGpio
        and     #$10
        bne     @skip8
        jmp     @join1
@skip1:
        jsr     HunterUp
        jmp     @join1
@skip2:
        jsr     HunterDown
        jmp     @join1
@skip3:
        jsr     HunterLeft
        jmp     @join1
@skip4:
        jsr     HunterRight
        jmp     @join1
@skip5:
        jsr     HunterUpLeft
        jmp     @join1
@skip6:
        jsr     HunterDownLeft
        jmp     @join1
@skip7:
        jsr     HunterUpRight
        jmp     @join1
@skip8:
        jsr     HunterDownRight
@join1:
        jsr     FireRifle
        rts

; -----------------------------------------------------------------------------
; HunterUp
HunterUp:
        lda     #$02
        sta     obj0Anim
        jsr     HunterProbeUp
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        beq     @exit
        sec
        sbc     #$02
        sta     obj0Y
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterDown
HunterDown:
        lda     #$01
        sta     obj0Anim
        jsr     HunterProbeDown
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        cmp     #$D0
        bcs     @exit
        clc
        adc     #$02
        sta     obj0Y
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterLeft
HunterLeft:
        lda     #$00
        sta     obj0Anim
        jsr     HunterProbeLeft
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0X
        beq     @exit
        sec
        sbc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterRight
HunterRight:
        lda     #$03
        sta     obj0Anim
        jsr     HunterProbeRight
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0X
        cmp     #$E0
        bcs     @exit
        clc
        adc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterUpLeft
HunterUpLeft:
        lda     #$05
        sta     obj0Anim
        lda     obj0Y
        beq     @exit
        lda     obj0X
        beq     @exit
        jsr     HunterProbeLeft
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        jsr     HunterProbeUp
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        sec
        sbc     #$02
        sta     obj0Y
        lda     obj0X
        sec
        sbc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterDownLeft
HunterDownLeft:
        lda     #$07
        sta     obj0Anim
        lda     obj0Y
        cmp     #$D0
        bcs     @exit
        lda     obj0X
        beq     @exit
        jsr     HunterProbeLeft
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        jsr     HunterProbeDown
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        clc
        adc     #$02
        sta     obj0Y
        lda     obj0X
        sec
        sbc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterUpRight
HunterUpRight:
        lda     #$04
        sta     obj0Anim
        lda     obj0Y
        beq     @exit
        lda     obj0X
        cmp     #$E0
        bcs     @exit
        jsr     HunterProbeRight
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        jsr     HunterProbeUp
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        sec
        sbc     #$02
        sta     obj0Y
        lda     obj0X
        clc
        adc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterDownRight
HunterDownRight:
        lda     #$06
        sta     obj0Anim
        lda     obj0Y
        cmp     #$D0
        bcs     @exit
        lda     obj0X
        cmp     #$E0
        bcs     @exit
        jsr     HunterProbeRight
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        jsr     HunterProbeDown
        jsr     HunterHitsScenery
        bne     @exit
        jsr     HunterHitsAnimal
        bne     @exit
        lda     obj0Y
        clc
        adc     #$02
        sta     obj0Y
        lda     obj0X
        clc
        adc     #$02
        sta     obj0X
        jsr     HunterAnimate
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterAnimate
HunterAnimate:
        inc     hunterStep
        lda     hunterStep
        cmp     #$07
        bcc     @exit
        lda     #$00
        sta     hunterStep
        inc     obj0Frame
        lda     obj0Frame
        cmp     #$04
        bcc     @exit
        lda     #$00
        sta     obj0Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterProbeLeft
HunterProbeLeft:
        ldx     #$00
        jsr     HunterProbeBox
        rts

; -----------------------------------------------------------------------------
; HunterProbeDown
HunterProbeDown:
        ldx     #$04
        jsr     HunterProbeBox
        rts

; -----------------------------------------------------------------------------
; HunterProbeUp
HunterProbeUp:
        ldx     #$08
        jsr     HunterProbeBox
        rts

; -----------------------------------------------------------------------------
; HunterProbeRight
HunterProbeRight:
        ldx     #$0C
        jsr     HunterProbeBox
        rts

; -----------------------------------------------------------------------------
; HunterProbeBox
HunterProbeBox:
        lda     obj0X
        clc
        adc     HunterProbes,x
        sta     hitAx0
        lda     obj0Y
        clc
        adc     HunterProbes+1,x
        sta     hitAy0
        lda     obj0X
        clc
        adc     HunterProbes+2,x
        sta     hitAx1
        lda     obj0Y
        clc
        adc     HunterProbes+3,x
        sta     hitAy1
        lda     #$00
        sta     hitAx0Hi
        sta     hitAy0Hi
        sta     hitAx1Hi
        sta     hitAy1Hi
        rts

; x0,y0,x1,y1 for left, down, up, right
HunterProbes:
        .byte   $00, $08, $04, $1D
        .byte   $05, $20, $19, $24
        .byte   $05, $02, $1A, $05
        .byte   $1B, $08, $1F, $1D

; -----------------------------------------------------------------------------
; HunterHitsScenery
HunterHitsScenery:
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        tax
        lda     sceneryBoxes,x
        sta     hitBx0
        lda     sceneryBoxes1,x
        sta     hitBx1
        lda     sceneryBoxes2,x
        sta     hitBy0
        lda     sceneryBoxes3,x
        sta     hitBy1
        jsr     j_BoxOverlap8
        bne     @skip1
        inc     objByte0
        lda     objByte0
        cmp     sceneryCount
        bcc     @loop1
        lda     #$00
        jmp     @exit
@skip1:
        lda     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; HunterHitsAnimal
HunterHitsAnimal:
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        asl     a
        tax
        lda     obj2Sprite,x
        cmp     #$FF
        beq     @skip1
        jsr     AnimalBox
        jsr     j_BoxOverlap16
        bne     @skip2
@skip1:
        inc     objByte0
        lda     objByte0
        cmp     #$04
        bcc     @loop1
        lda     #$00
        jmp     @exit
@skip2:
        lda     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; FireRifle
FireRifle:
        lda     keys
        and     #$10
        beq     @exit
        lda     bullets
        bne     @skip1
        lda     bulletsHi
        beq     @exit
@skip1:
        lda     obj1Sprite
        cmp     #$FF
        bne     @exit
        lda     bullets
        sec
        sbc     #$01
        sta     bullets
        lda     bulletsHi
        sbc     #$00
        sta     bulletsHi
        lda     #SND_SHOT
        jsr     j_PlaySound
        lda     #$08
        sta     obj1Sprite
        lda     obj0Anim
        sta     obj1Extra
        lda     obj0Anim
        asl     a
        tay
        lda     MuzzlePos,y
        clc
        adc     obj0X
        sta     obj1X
        lda     MuzzlePos+1,y
        clc
        adc     obj0Y
        sta     obj1Y
@exit:
        rts

; Bullet start x,y by direction
MuzzlePos:
        .byte   $00, $0D
        .byte   $0B, $19
        .byte   $13, $02
        .byte   $1F, $0D
        .byte   $1C, $05
        .byte   $03, $05
        .byte   $19, $11
        .byte   $05, $11

; -----------------------------------------------------------------------------
; MoveBullet
MoveBullet:
        lda     obj1Sprite
        cmp     #$FF
        beq     @exit
        lda     obj1X
        sta     hitAx0
        clc
        adc     #$02
        sta     hitAx1
        lda     obj1Y
        sta     hitAy0
        clc
        adc     #$02
        sta     hitAy1
        lda     #$00
        sta     hitAx0Hi
        sta     hitAy0Hi
        sta     hitAx1Hi
        sta     hitAy1Hi
        jsr     BulletHitsScenery
        jsr     BulletHitsAnimal
        lda     obj1Extra
        asl     a
        tay
        lda     BulletJump,y
        sta     ptr2
        lda     BulletJump+1,y
        sta     ptr2Hi
        jmp     (ptr2)
@exit:
        rts

BulletJump:
        .word   BulletLeft
        .word   BulletDown
        .word   BulletUp
        .word   BulletRight
        .word   BulletUpRight
        .word   BulletUpLeft
        .word   BulletDownRight
        .word   BulletDownLeft

; -----------------------------------------------------------------------------
; BulletLeft
BulletLeft:
        lda     obj1X
        cmp     #$08
        bcs     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        sec
        sbc     #$08
        sta     obj1X
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletDown
BulletDown:
        lda     obj1Y
        cmp     #$E8
        bcc     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        clc
        adc     #$08
        sta     obj1Y
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletUp
BulletUp:
        lda     obj1Y
        cmp     #$08
        bcs     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        sec
        sbc     #$08
        sta     obj1Y
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletRight
BulletRight:
        lda     obj1X
        cmp     #$F8
        bcc     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        clc
        adc     #$08
        sta     obj1X
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletUpRight
BulletUpRight:
        jsr     BulletRight
        jsr     BulletRise4
        rts

; -----------------------------------------------------------------------------
; BulletUpLeft
BulletUpLeft:
        jsr     BulletLeft
        jsr     BulletRise4
        rts

; -----------------------------------------------------------------------------
; BulletDownRight
BulletDownRight:
        jsr     BulletRight
        jsr     BulletFall4
        rts

; -----------------------------------------------------------------------------
; BulletDownLeft
BulletDownLeft:
        jsr     BulletLeft
        jsr     BulletFall4
        rts

; -----------------------------------------------------------------------------
; BulletRise4
BulletRise4:
        lda     obj1Y
        cmp     #$08
        bcs     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        sec
        sbc     #$04
        sta     obj1Y
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletFall4
BulletFall4:
        lda     obj1Y
        cmp     #$E8
        bcc     @skip1
        lda     #$FF
        sta     obj1Sprite
        jmp     @exit
@skip1:
        clc
        adc     #$04
        sta     obj1Y
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletHitsScenery
BulletHitsScenery:
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        tax
        lda     sceneryBoxes,x
        sta     hitBx0
        lda     sceneryBoxes1,x
        sta     hitBx1
        lda     sceneryBoxes2,x
        sta     hitBy0
        lda     sceneryBoxes3,x
        sta     hitBy1
        jsr     j_PointInBox8
        bne     @skip1
        inc     objByte0
        lda     objByte0
        cmp     sceneryCount
        bcc     @loop1
        jmp     @exit
@skip1:
        lda     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; BulletHitsAnimal
BulletHitsAnimal:
        lda     #$00
        sta     objByte0
@loop1:
        lda     objByte0
        asl     a
        asl     a
        asl     a
        tax
        lda     obj2Sprite,x
        cmp     #$FF
        beq     @skip1
        jsr     AnimalBox
        jsr     j_BoxOverlap16
        bne     @skip2
@skip1:
        inc     objByte0
        lda     objByte0
        cmp     #$04
        bcc     @loop1
        jmp     @exit
@skip2:
        lda     #$FF
        sta     obj1Sprite
        lda     obj2Frame,x
        cmp     #$03
        beq     @exit
        jsr     AddMeat
        lda     #$03
        sta     obj2Frame,x
@exit:
        rts

; -----------------------------------------------------------------------------
; AnimalBox
AnimalBox:
        tya
        pha
        lda     obj2Anim,x
        lsr     a
        asl     a
        asl     a
        tay
        lda     obj2X,x
        clc
        adc     AnimalBoxes,y
        sta     hitBx0
        lda     obj2XHi,x
        adc     #$00
        sta     hitBx0Hi
        lda     obj2Y,x
        clc
        adc     AnimalBoxes+1,y
        sta     hitBy0
        lda     obj2YHi,x
        adc     #$00
        sta     hitBy0Hi
        lda     hitBx0
        clc
        adc     AnimalBoxes+2,y
        sta     hitBx1
        lda     hitBx0Hi
        adc     #$00
        sta     hitBx1Hi
        lda     hitBy0
        clc
        adc     AnimalBoxes+3,y
        sta     hitBy1
        lda     hitBy0Hi
        adc     #$00
        sta     hitBy1Hi
        pla
        tay
        rts

; x, y, width, height
AnimalBoxes:
        .byte   $00, $08, $10, $08
        .byte   $04, $08, $18, $08
        .byte   $00, $10, $20, $10
        .byte   $00, $10, $20, $10
        .byte   $00, $00, $20, $10
        .byte   $00, $10, $20, $10

; -----------------------------------------------------------------------------
; AddMeat - Random weight between the animal's minimum and maximum.
AddMeat:
        lda     obj2Anim,x
        lsr     a
        asl     a
        asl     a
        tay
        lda     MeatWeights,y
        sta     objByte2
        lda     MeatWeights+1,y
        sta     objByte3
        lda     MeatWeights+2,y
        sta     objByte4
        lda     MeatWeights+3,y
        sta     objByte5
        lda     objByte4
        sec
        sbc     objByte2
        sta     objByte4
        lda     objByte5
        sbc     objByte3
        sta     objByte5
        jsr     j_Random
        lda     rng0
        sta     objByte6
        lda     rng1
        and     #$07
        sta     objByte7
@loop1:
        lda     objByte6
        sec
        sbc     objByte4
        lda     objByte7
        sbc     objByte5
        bcc     @skip1
        lda     objByte6
        sec
        sbc     objByte4
        sta     objByte6
        lda     objByte7
        sbc     objByte5
        sta     objByte7
        jmp     @loop1
@skip1:
        lda     objByte2
        clc
        adc     objByte6
        sta     objByte2
        lda     objByte3
        adc     objByte7
        sta     objByte3
        lda     meat
        clc
        adc     objByte2
        sta     meat
        lda     meatHi
        adc     objByte3
        sta     meatHi
        rts

; Landmarks between which each animal lives: from, to, from, to ($FF = none)
AnimalRange:
        .byte   $00, $13, $FF, $FF
        .byte   $00, $13, $FF, $FF
        .byte   $00, $13, $FF, $FF
        .byte   $04, $0D, $FF, $FF
        .byte   $00, $0B, $FF, $FF
        .byte   $07, $0D, $10, $13

; The same for the scenery types
SceneryRange:
        .byte   $00, $04, $FF, $FF
        .byte   $07, $0D, $0E, $13
        .byte   $00, $04, $04, $07
        .byte   $0D, $0E, $FF, $FF
        .byte   $0D, $0E, $FF, $FF
        .byte   $07, $0D, $0D, $0E

; Cumulative chance / 256
AnimalOdds:
        .byte   $50, $90, $B8, $E0, $F8

AnimalOddsEnd:
        .byte   $00

; Minimum and maximum weight in pounds, by animal
MeatWeights:
        .word   3, 5
        .word   3, 5
        .word   42, 65
        .word   75, 140
        .word   875, 995
        .word   750, 1290

; Per scenery type: four tile blocks
SceneryTables:
        .word   SceneryType0, SceneryType1, SceneryType2, SceneryType3, SceneryType4, SceneryType5

SceneryType0:
        .word   Scenery_B19F, Scenery_B1BF, Scenery_B1D5, Scenery_B19F

SceneryType1:
        .word   Scenery_B154, Scenery_B16E, Scenery_B184, Scenery_B154

SceneryType2:
        .word   Scenery_B104, Scenery_B112, Scenery_B120, Scenery_B104

SceneryType3:
        .word   Scenery_B12C, Scenery_B149, Scenery_B12C, Scenery_B149

SceneryType4:
        .word   Scenery_B137, Scenery_B137, Scenery_B137, Scenery_B137

SceneryType5:
        .word   Scenery_B0E5, Scenery_B0F6, Scenery_B0E5, Scenery_B0F6

Scenery_B0E5:
        .byte   5, 3
        .byte   $00, $01, $02, $03, $00
        .byte   $06, $07, $08, $09, $0A
        .byte   $0F, $10, $11, $12, $13

Scenery_B0F6:
        .byte   4, 3
        .byte   $01, $04, $05, $00
        .byte   $0B, $0C, $0D, $0E
        .byte   $14, $15, $16, $17

Scenery_B104:
        .byte   6, 2
        .byte   $23, $24, $25, $26, $27, $28
        .byte   $3B, $3C, $3D, $3E, $3F, $40

Scenery_B112:
        .byte   6, 2
        .byte   $29, $2A, $2B, $2C, $2D, $00
        .byte   $41, $42, $43, $44, $45, $46

Scenery_B120:
        .byte   5, 2
        .byte   $2E, $2F, $30, $00, $00
        .byte   $47, $48, $49, $4A, $4B

Scenery_B12C:
        .byte   3, 3
        .byte   $1A, $1B, $1C
        .byte   $31, $32, $33
        .byte   $4C, $4D, $4E

Scenery_B137:
        .byte   4, 4
        .byte   $00, $18, $19, $00
        .byte   $1D, $1E, $1F, $00
        .byte   $34, $35, $36, $37
        .byte   $4F, $50, $51, $52

Scenery_B149:
        .byte   3, 3
        .byte   $20, $21, $22
        .byte   $38, $39, $3A
        .byte   $53, $54, $55

Scenery_B154:
        .byte   4, 6
        .byte   $00, $56, $57, $00
        .byte   $00, $5A, $5B, $00
        .byte   $6B, $6C, $6D, $6E
        .byte   $83, $84, $85, $86
        .byte   $9E, $9F, $A0, $A1
        .byte   $00, $B8, $B9, $BA

Scenery_B16E:
        .byte   4, 5
        .byte   $00, $5C, $5D, $00
        .byte   $6F, $70, $71, $00
        .byte   $87, $88, $89, $8A
        .byte   $A2, $A3, $A4, $A5
        .byte   $BB, $BC, $BD, $BE

Scenery_B184:
        .byte   5, 5
        .byte   $00, $5E, $00, $00, $00
        .byte   $72, $73, $00, $74, $00
        .byte   $8B, $8C, $8D, $8E, $8F
        .byte   $A6, $A7, $A8, $A9, $AA
        .byte   $BF, $C0, $C1, $C2, $C3

Scenery_B19F:
        .byte   5, 6
        .byte   $00, $58, $59, $00, $00
        .byte   $5F, $60, $61, $62, $00
        .byte   $75, $76, $77, $78, $79
        .byte   $90, $91, $92, $93, $94
        .byte   $AB, $AC, $AD, $AE, $00
        .byte   $00, $C4, $C5, $00, $00

Scenery_B1BF:
        .byte   4, 5
        .byte   $63, $64, $65, $66
        .byte   $7A, $7B, $7C, $7D
        .byte   $95, $96, $97, $98
        .byte   $AF, $B0, $B1, $B2
        .byte   $00, $C6, $C7, $00

Scenery_B1D5:
        .byte   5, 5
        .byte   $67, $68, $69, $6A, $00
        .byte   $7E, $7F, $80, $81, $82
        .byte   $99, $9A, $9B, $9C, $9D
        .byte   $B3, $B4, $B5, $B6, $B7
        .byte   $00, $C8, $C9, $CA, $00

; -----------------------------------------------------------------------------
; HuntIntroInput
HuntIntroInput:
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
        lda     #MODE_HUNT
        sta     mode
        lda     #$01
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; HuntResultInput
HuntResultInput:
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
        lda     #MODE_TRAIL
        sta     mode
        lda     #$02
        sta     submode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; TakeMeat - Only 100 pounds can be carried back.
TakeMeat:
        lda     meat
        bne     @join1
        lda     meatHi
        bne     @join1
        beq     @join2
@join1:
        lda     meat
        sec
        sbc     #$65
        lda     meatHi
        sbc     #$00
        bcs     @skip1
        lda     food
        clc
        adc     meat
        sta     food
        lda     foodHi
        adc     #$00
        sta     foodHi
        lda     #$01
        bne     @join2
@skip1:
        lda     food
        clc
        adc     #$64
        sta     food
        lda     foodHi
        adc     #$00
        sta     foodHi
        lda     #$02
@join2:
        sta     msgItem
        jsr     ClampFood
        rts

; -----------------------------------------------------------------------------
; DrawMeatWeight
DrawMeatWeight:
        ldx     msgItem
        beq     @exit
        lda     meat
        sta     num32
        lda     meatHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$4B
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawNumberLeft
@exit:
        rts

; 3419 bytes of $FF up to the end of the bank

.endscope
