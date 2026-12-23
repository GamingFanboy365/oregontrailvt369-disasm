; =============================================================================
; Bank $32: travelling and the random events
; =============================================================================

.segment "BANK32"
.scope Bank32
BANK = $32

DrawMessage:         thunk   Far_DrawMessage
UploadTileMap:       thunk   Far_UploadTileMap
DrawGroundBottom:    thunk   Far_DrawGroundBottom
ShowScreen:          thunk   Far_ShowScreen
CheckRiverLandmark:  thunk   Far_CheckRiverLandmark
CheckForkLandmark:   thunk   Far_CheckForkLandmark
CheckBrokenPart:     thunk   Far_CheckBrokenPart
ClearMsgBuf:         thunk   Far_ClearMsgBuf
StartLeg:            thunk   Far_StartLeg
FindLeg:             thunk   Far_FindLeg
PickVictim:          thunk   Far_PickVictim
DrawTravelPanel:     thunk   Far_DrawTravelPanel
DrawGroundTop:       thunk   Far_DrawGroundTop
DrawBox1:            thunk   Far_DrawBox1
DrawBox2:            thunk   Far_DrawBox2
DrawBox3:            thunk   Far_DrawBox3
DrawBox4:            thunk   Far_DrawBox4
DrawBox5:            thunk   Far_DrawBox5
DrawBox6:            thunk   Far_DrawBox6
DrawBox7:            thunk   Far_DrawBox7        ; not used in this bank
DrawBox8:            thunk   Far_DrawBox8        ; not used in this bank
DrawBox9:            thunk   Far_DrawBox9        ; not used in this bank
DrawBox10:           thunk   Far_DrawBox10        ; not used in this bank
DrawTextBox:         thunk   Far_DrawTextBox
WaitEnterOrSelect:   thunk   Far_WaitEnterOrSelect
EatFood:             thunk   Far_EatFood
WrapYear:            thunk   Far_WrapYear
ClampFood:           thunk   Far_ClampFood
unused_ClampOxen:    thunk   Far_unused_ClampOxen        ; not used in this bank
ClampWheels:         thunk   Far_ClampWheels
ClampAxles:          thunk   Far_ClampAxles
ClampTongues:        thunk   Far_ClampTongues
RemoveVictim:        thunk   Far_RemoveVictim        ; not used in this bank
BinToDigits:         thunk   Far_BinToDigits
ComputeMilesToday:   thunk   Far_ComputeMilesToday
UpdateHealth:        thunk   Far_UpdateHealth        ; not used in this bank
CheckDeath:          thunk   Far_CheckDeath

; -----------------------------------------------------------------------------
; Scr_Travel - The wagon on the trail.
Scr_Travel:
        lda     #$00
        sta     screenDone
        ldx     landmark
        cpx     #$05
        bcc     @skip1
        lda     #$10
        bne     @skip2
@skip1:
        lda     #SCR_GRASSLAND
@skip2:
        sta     screenId
        jsr     j_LoadScreen
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        lda     #MSG_LANDMARK
        sta     msgGroup
        lda     #$01
        sta     msgSub
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawTravelPanel
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TravelObjects
        jsr     InitWagonScene
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_UpdateSprites
        jsr     LeaveLandmark
        jsr     CheckGrave
        jsr     TravelTick
        jsr     ArriveLandmark
        lda     screenDone
        beq     @loop1
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_None1
Scr_None1:
        rts

; -----------------------------------------------------------------------------
; Scr_None2
Scr_None2:
        rts

; -----------------------------------------------------------------------------
; Scr_None3
Scr_None3:
        rts

; -----------------------------------------------------------------------------
; Scr_None4
Scr_None4:
        rts

; -----------------------------------------------------------------------------
; TravelObjects
TravelObjects:
        lda     #$12
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TravelObjects_list
        sta     ptr0
        lda     #>TravelObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TravelObjects_list:
        .byte   5
        object  SPR_WAGON, 0, 0, 130, 31
        object  OBJ_OFF, 0, 0, 98, 4
        object  OBJ_OFF, 2, 0, 88, 115
        object  OBJ_OFF, 2, 1, 88, 111
        object  OBJ_OFF, 3, 0, 4, 46

; -----------------------------------------------------------------------------
; DailyEvents - Roll every random event, in order.
DailyEvents:
        lda     travelState
        cmp     #$01
        bne     @exit
        jsr     Ev_FreeFood
        jsr     Ev_Thunderstorm
        jsr     Ev_Blizzard
        jsr     Ev_Fog
        jsr     Ev_HailStorm
        jsr     Ev_OxInjured
        jsr     Ev_BrokenLimb
        jsr     Ev_SnakeBite
        jsr     Ev_LoseTrail
        jsr     Ev_WrongTrail
        jsr     Ev_RoughTrail
        jsr     Ev_Impassable
        jsr     Ev_WildFruit
        jsr     Ev_WagonFire
        jsr     Ev_MemberLost
        jsr     Ev_OxStrayed
        jsr     Ev_FindWagon
        jsr     Ev_Thief
        jsr     Ev_LittleWater
        jsr     Ev_BadWater
        jsr     Ev_LittleGrass
        jsr     CheckDeath
        jsr     Ev_BrokenPart
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_FreeFood - Out of food: Indians help (+30 pounds).
Ev_FreeFood:
        lda     screenDone
        beq     @skip1
        jmp     @exit
@skip1:
        lda     food
        bne     @exit
        lda     foodHi
        bne     @exit
        inc     evFreeFood
        lda     rng5
        cmp     evFreeFood
        bcs     @exit
        lda     #$00
        sta     evFreeFood
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     food
        clc
        adc     #$1E
        sta     food
        lda     foodHi
        adc     #$00
        sta     foodHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_FreeFood_txt
        sta     textPtr
        lda     #>Bank39::Ev_FreeFood_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_Thunderstorm - Rainy, May-September: lose a day.
Ev_Thunderstorm:
        lda     screenDone
        bne     @loop1
        lda     weather
        cmp     #$06
        beq     @join1
        cmp     #$07
        beq     @join1
@loop1:
        jmp     @exit
@join1:
        lda     monthIdx
        cmp     #$04
        bcc     @loop1
        cmp     #$09
        bcs     @loop1
        ldx     evStorm
        lda     rng6
        cmp     Ev_Thunderstorm_tbl,x
        bcc     @skip1
        inc     evStorm
        jmp     @exit
@skip1:
        lda     #$00
        sta     evStorm
        sta     travelSoundOn
        lda     #$14
        jsr     j_PlaySound
        jsr     ClearMsgBuf
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_Thunderstorm_txt
        sta     textPtr
        lda     #>Bank39::Ev_Thunderstorm_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        ldx     #$00
        stx     obj1Anim
        inx
        stx     obj1Frame
        lda     #$62
        sta     obj1X
        lda     #$04
        sta     obj1Y
        lda     #$05
        sta     obj1Sprite
        jsr     j_UpdateSprites
        ldy     #$1E
        jsr     j_WaitFrames
        lda     #$13
        ora     #$20
        jsr     j_PlaySound
        jsr     WaitEnterOrSelect
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_Blizzard - Cold: lose five days.
Ev_Blizzard:
        lda     screenDone
        bne     @skip1
        lda     weather
        cmp     #$02
        bcc     @skip2
@skip1:
        jmp     @exit
@skip2:
        ldx     evBlizzard
        lda     rng7
        cmp     Ev_Thunderstorm_tbl,x
        bcc     @skip3
        inc     evBlizzard
        jmp     @exit
@skip3:
        lda     #$00
        sta     evBlizzard
        sta     travelSoundOn
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     ClearMsgBuf
        lda     dayOfYear
        clc
        adc     #$05
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        lda     #$05
        sta     loopDays
@loop1:
        jsr     EatFood
        dec     loopDays
        bne     @loop1
        lda     #$02
        sta     groundLook
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_Blizzard_txt
        sta     textPtr
        lda     #>Bank39::Ev_Blizzard_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        lda     #$02
        sta     obj1Frame
        ldx     #$00
        stx     obj1Anim
        lda     #$62
        sta     obj1X
        lda     #$04
        sta     obj1Y
        lda     #$05
        sta     obj1Sprite
        jsr     j_UpdateSprites
        jsr     WaitEnterOrSelect
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_Fog - Heavy fog; half the time it costs a day.
Ev_Fog:
        lda     screenDone
        bne     @loop1
        lda     landmark
        cmp     #$0B
        bcs     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     weather
        cmp     #$05
        beq     @loop1
        ldx     evFog
        lda     rng8
        cmp     Ev_Fog_tbl,x
        bcc     @skip2
        inc     evFog
        jmp     @exit
@skip2:
        lda     #$00
        sta     evFog
        sta     travelSoundOn
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     ClearMsgBuf
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     rng0
        cmp     #$81
        bcs     @skip3
        lda     #$8C
        sta     textPtr
        sta     textPtr2
        lda     #$8F
        bne     @skip4
@skip3:
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        lda     #<Bank39::Ev_Fog_txt
        sta     textPtr
        lda     #>Bank39::Ev_Fog_txt
@skip4:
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_HailStorm - Very hot weather only.
Ev_HailStorm:
        lda     screenDone
        beq     @skip1
        jmp     @exit
@skip1:
        lda     weather
        cmp     #$05
        bne     @exit
        ldx     evHail
        lda     rng9
        cmp     Ev_Fog_tbl,x
        bcc     @skip2
        inc     evHail
        jmp     @exit
@skip2:
        lda     #$00
        sta     evHail
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_HailStorm_txt
        sta     textPtr
        lda     #>Bank39::Ev_HailStorm_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        lda     #$62
        sta     obj1X
        lda     #$04
        sta     obj1Y
        lda     #$00
        sta     obj1Frame
        sta     obj1Anim
        lda     #$05
        sta     obj1Sprite
        jsr     j_UpdateSprites
        jsr     WaitEnterOrSelect
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_OxInjured - Injured ox, then a dead one.
Ev_OxInjured:
        lda     screenDone
        bne     @loop1
        lda     oxen
        bne     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evOx
        clc
        adc     #$01
        sta     evOx
        sta     divNum
        lda     evOxHi
        adc     #$00
        sta     evOxHi
        sta     divNumHi
        ldx     landmark
        cpx     #$05
        bcc     @skip2
        lda     #$03
        bne     @skip3
@skip2:
        lda     #$06
@skip3:
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng10
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evOx
        sta     evOxHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldx     baseSpeed
        beq     @skip4
        dec     oxen
        lda     #<Bank39::Ev_OxInjured_txt
        sta     textPtr
        lda     #>Bank39::Ev_OxInjured_txt
        sta     textPtrHi
        lda     #$00
        beq     @skip5
@skip4:
        lda     #<Bank39::Ev_OxInjured_txt2
        sta     textPtr
        lda     #>Bank39::Ev_OxInjured_txt2
        sta     textPtrHi
        lda     #$FF
@skip5:
        sta     baseSpeed
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompt
        lda     oxen
        bne     @skip6
        jsr     WaitEnterTrail
        lda     #<Bank39::Ev_OxInjured_txt3
        sta     textPtr
        lda     #>Bank39::Ev_OxInjured_txt3
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox3
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$03
        sta     blkH
        jsr     DrawTextBox
        jsr     UploadTileMap
        jsr     WaitEnterTrail
        ldx     #$01
        stx     brokenPart
        stx     screenDone
        inx
        stx     mode
        lda     #$15
        sta     submode
        bne     @exit
@skip6:
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

Ev_BrokenLimb_txt:
        .byte   " has a broken leg. has a bro"
        .byte   "ken arm."

; Spaces that centre a name, by its length
NameIndent:
        .byte   5, 4, 4, 3, 3, 2, 2, 1, 1, 1, 0

; -----------------------------------------------------------------------------
; Ev_BrokenLimb - Broken arm or leg: 30 days.
Ev_BrokenLimb:
        lda     screenDone
        bne     @loop1
        lda     partyCount
        bne     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evLimb
        clc
        adc     #$01
        sta     evLimb
        sta     divNum
        lda     evLimbHi
        adc     #$00
        sta     evLimbHi
        sta     divNumHi
        ldx     landmark
        cpx     #$05
        bcc     @skip2
        lda     #$03
        bne     @skip3
@skip2:
        lda     #$06
@skip3:
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng11
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evLimb
        sta     evLimbHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     PickVictim
        ldx     victim
        lda     #$1E
        sta     sickDays,x
        lda     nameLen,x
        sta     textLen
        tay
        lda     NameIndent,y
        pha
        clc
        adc     textLen
        sta     tmpA
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        tay
        pla
        tax
@loop2:
        lda     partyNames,y
        sta     msgBuf,x
        iny
        inx
        cpx     tmpA
        bcc     @loop2
        lda     rng1
        cmp     #$81
        bcs     @skip4
        lda     #$71
        sta     ptr0
        lda     #$A6
        bne     @skip5
@skip4:
        lda     #<Ev_BrokenLimb_txt
        sta     ptr0
        lda     #>Ev_BrokenLimb_txt
@skip5:
        sta     ptr0Hi
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$12
        bcc     @loop3
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

Ev_SnakeBite_txt:
        .byte   " has a snake bite."

; -----------------------------------------------------------------------------
; Ev_SnakeBite - June-October.
Ev_SnakeBite:
        lda     screenDone
        bne     @loop1
        lda     monthIdx
        cmp     #$05
        bcc     @loop1
        cmp     #$0A
        bcc     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evSnake
        clc
        adc     #$01
        sta     evSnake
        sta     divNum
        lda     evSnakeHi
        adc     #$00
        sta     evSnakeHi
        sta     divNumHi
        lda     #$19
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng12
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evSnake
        sta     evSnakeHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     PickVictim
        ldx     victim
        lda     nameLen,x
        sta     textLen
        tay
        lda     NameIndent,y
        pha
        clc
        adc     textLen
        sta     tmpA
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        tay
        pla
        tax
@loop2:
        lda     partyNames,y
        sta     msgBuf,x
        iny
        inx
        cpx     tmpA
        bcc     @loop2
        lda     #<Ev_SnakeBite_txt
        sta     ptr0
        lda     #>Ev_SnakeBite_txt
        sta     ptr0Hi
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$12
        bcc     @loop3
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_LoseTrail - One day.
Ev_LoseTrail:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evLoseTrail
        clc
        adc     #$01
        sta     evLoseTrail
        sta     divNum
        lda     evLoseTrailHi
        adc     #$00
        sta     evLoseTrailHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng13
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evLoseTrail
        sta     evLoseTrailHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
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
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_LoseTrail_txt
        sta     textPtr
        lda     #>Bank39::Ev_LoseTrail_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_WrongTrail - Three days.
Ev_WrongTrail:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evWrongTrail
        clc
        adc     #$01
        sta     evWrongTrail
        sta     divNum
        lda     evWrongTrailHi
        adc     #$00
        sta     evWrongTrailHi
        sta     divNumHi
        lda     #$19
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng14
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evWrongTrail
        sta     evWrongTrailHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     dayOfYear
        clc
        adc     #$03
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        jsr     EatFood
        jsr     EatFood
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::Ev_WrongTrail_txt
        sta     textPtr
        lda     #>Bank39::Ev_WrongTrail_txt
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_RoughTrail
Ev_RoughTrail:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        ldx     landmark
        cpx     #$05
        bcc     @loop1
        lda     evRough
        clc
        adc     #$01
        sta     evRough
        sta     divNum
        lda     evRoughHi
        adc     #$00
        sta     evRoughHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng15
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evRough
        sta     evRoughHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldx     #$03
        lda     EventHealthHits,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        lda     #<Bank39::Ev_RoughTrail_txt
        sta     textPtr
        lda     #>Bank39::Ev_RoughTrail_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_Impassable - Three days.
Ev_Impassable:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        ldx     landmark
        cpx     #$05
        bcc     @loop1
        lda     evImpassable
        clc
        adc     #$01
        sta     evImpassable
        sta     divNum
        lda     evImpassableHi
        adc     #$00
        sta     evImpassableHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng16
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evImpassable
        sta     evImpassableHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     dayOfYear
        clc
        adc     #$03
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     EatFood
        jsr     EatFood
        jsr     EatFood
        lda     #<Bank39::Ev_Impassable_txt
        sta     textPtr
        lda     #>Bank39::Ev_Impassable_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$02
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_WildFruit - May-September: +20 pounds of food.
Ev_WildFruit:
        lda     screenDone
        bne     @loop1
        lda     monthIdx
        cmp     #$04
        bcc     @loop1
        cmp     #$09
        bcc     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evFruit
        clc
        adc     #$01
        sta     evFruit
        sta     tmpA
        lda     evFruitHi
        adc     #$00
        sta     evFruitHi
        lsr     a
        ror     tmpA
        lda     rng17
        cmp     tmpA
        bcs     @loop1
        lda     #$00
        sta     evFruit
        sta     evFruitHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     food
        clc
        adc     #$14
        sta     food
        lda     foodHi
        adc     #$00
        sta     foodHi
        jsr     ClampFood
        lda     #<Bank39::Ev_WildFruit_txt
        sta     textPtr
        lda     #>Bank39::Ev_WildFruit_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        ldx     #$00
        stx     obj1Frame
        inx
        stx     obj1Anim
        lda     #$05
        sta     obj1Sprite
        lda     #$64
        sta     obj1X
        lda     #$34
        sta     obj1Y
        jsr     j_UpdateSprites
        jsr     WaitEnterOrSelect
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
@exit:
        rts

Ev_WagonFire_txt:
        .byte   " A fire in the wagon        "
        .byte   " results in the loss of:    "

FireClothing_txt:
        .byte   " set(s) of Clothing   "

FireWheels_txt:
        .byte   " wagon wheel(s)       "

FireAxles_txt:
        .byte   " wagon Axle(s)        "

FireTongues_txt:
        .byte   " wagon Tongue(s)      "

ColdDigits:
        .byte   "0123456789"

FireClothing_tbl:
        .byte   $3D, $59, $75, $91

; -----------------------------------------------------------------------------
; Ev_WagonFire
Ev_WagonFire:
        lda     screenDone
        bne     @loop1
        lda     evFire
        clc
        adc     #$01
        sta     evFire
        sta     divNum
        lda     evFireHi
        adc     #$00
        sta     evFireHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng18
        cmp     divNum
        bcc     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     #$00
        sta     evFire
        sta     evFireHi
        lda     wheels
        bne     @join1
        lda     axles
        bne     @join1
        lda     tongues
        bne     @join1
        lda     clothing
        beq     @loop1
@join1:
        lda     #$00
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldx     #$00
        stx     obj0Frame
        ldx     #$02
        stx     obj0Anim
        jsr     j_UpdateSprites
        lda     #<Ev_WagonFire_txt
        sta     ptr0
        lda     #>Ev_WagonFire_txt
        sta     ptr0Hi
        lda     #$00
        sta     digitIdx
        tax
        tay
@loop2:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$38
        bcc     @loop2
        jsr     FireClothing
        jsr     FireWheels
        jsr     FireAxles
        jsr     FireTongues
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        lda     digitIdx
        cmp     #$04
        beq     @skip2
        cmp     #$03
        beq     @skip3
        cmp     #$02
        beq     @skip4
        jsr     DrawBox3
        lda     #$03
        bne     @join2
@skip2:
        jsr     DrawBox6
        lda     #$06
        bne     @join2
@skip3:
        jsr     DrawBox5
        lda     #$05
        bne     @join2
@skip4:
        jsr     DrawBox4
        lda     #$04
@join2:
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
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompt
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
        ldx     #$00
        stx     obj0Frame
        ldx     #$01
        stx     obj0Anim
        jsr     j_UpdateSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; FireClothing
FireClothing:
        lda     clothing
        bne     @skip1
        jmp     @exit
@skip1:
        lda     rng0
        sta     divNum
        lda     clothing
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip2
        clc
        adc     divDen
        sta     divNum
@skip2:
        jsr     j_Divide8
        lda     divRem
        beq     @skip3
        cmp     #$64
        bcc     @join1
        lda     #$63
        bne     @join1
@skip3:
        lda     #$01
@join1:
        sta     eventCount
        cmp     #$0A
        bcc     @skip4
        lda     eventCount
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        ldx     digitIdx
        lda     FireClothing_tbl,x
        tax
        dex
        ldy     digit1
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     ColdDigits,y
        bne     @skip5
@skip4:
        ldx     digitIdx
        lda     FireClothing_tbl,x
        tax
        ldy     eventCount
        lda     ColdDigits,y
@skip5:
        sta     msgBuf,x
        inx
        lda     #<FireClothing_txt
        sta     ptr0
        lda     #>FireClothing_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$16
        bcc     @loop1
        lda     clothing
        sec
        sbc     eventCount
        sta     clothing
        inc     digitIdx
@exit:
        rts

; -----------------------------------------------------------------------------
; FireTongues
FireTongues:
        lda     tongues
        bne     @skip1
        jmp     @exit
@skip1:
        lda     rng3
        sta     divNum
        lda     tongues
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip2
        clc
        adc     divDen
        sta     divNum
@skip2:
        jsr     j_Divide8
        ldx     divRem
        inx
        stx     eventCount
        ldx     digitIdx
        lda     FireClothing_tbl,x
        tax
        ldy     eventCount
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<FireTongues_txt
        sta     ptr0
        lda     #>FireTongues_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$16
        bcc     @loop1
        lda     tongues
        sec
        sbc     eventCount
        sta     tongues
        inc     digitIdx
@exit:
        rts

; -----------------------------------------------------------------------------
; FireAxles
FireAxles:
        lda     axles
        bne     @skip1
        jmp     @exit
@skip1:
        lda     rng2
        sta     divNum
        lda     axles
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip2
        clc
        adc     divDen
        sta     divNum
@skip2:
        jsr     j_Divide8
        ldx     divRem
        inx
        stx     eventCount
        ldx     digitIdx
        lda     FireClothing_tbl,x
        tax
        ldy     eventCount
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<FireAxles_txt
        sta     ptr0
        lda     #>FireAxles_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$16
        bcc     @loop1
        lda     axles
        sec
        sbc     eventCount
        sta     axles
        inc     digitIdx
@exit:
        rts

; -----------------------------------------------------------------------------
; FireWheels
FireWheels:
        lda     wheels
        bne     @skip1
        jmp     @exit
@skip1:
        lda     rng1
        sta     divNum
        lda     wheels
        sta     divDen
        lda     divNum
        cmp     divDen
        bcs     @skip2
        clc
        adc     divDen
        sta     divNum
@skip2:
        jsr     j_Divide8
        ldx     divRem
        inx
        stx     eventCount
        ldx     digitIdx
        lda     FireClothing_tbl,x
        tax
        ldy     eventCount
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<FireWheels_txt
        sta     ptr0
        lda     #>FireWheels_txt
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$16
        bcc     @loop1
        lda     wheels
        sec
        sbc     eventCount
        sta     wheels
        inc     digitIdx
@exit:
        rts

Ev_MemberLost_txt:
        .byte   " got lost. "

Ev_MemberLost_txt2:
        .byte   $4C, $6F, $73, $65, $20

Ev_MemberLost_tbl:
        .byte   " days."

Ev_MemberLost_tbl2:
        .byte   $02, $03, $04, $05

Ev_MemberLost_tbl3:
        .byte   $32, $33, $34, $35

NameIndent2:
        .byte   0, 8, 7, 7, 6, 6, 5, 5, 4, 4, 3

; -----------------------------------------------------------------------------
; Ev_MemberLost - Someone gets lost: 2-5 days.
Ev_MemberLost:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     partyCount
        cmp     #$02
        bcc     @loop1
        lda     evLost
        clc
        adc     #$01
        sta     evLost
        sta     divNum
        lda     evLostHi
        adc     #$00
        sta     evLostHi
        sta     divNumHi
        lda     #$19
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng19
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evLost
        sta     evLostHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     PickVictim
        ldx     victim
        lda     nameLen,x
        sta     textLen
        tay
        lda     NameIndent2,y
        pha
        clc
        adc     textLen
        sta     tmpA
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        tay
        pla
        tax
@loop2:
        lda     partyNames,y
        sta     msgBuf,x
        iny
        inx
        cpx     tmpA
        bcc     @loop2
        lda     #<Ev_MemberLost_txt
        sta     ptr0
        lda     #>Ev_MemberLost_txt
        sta     ptr0Hi
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$0B
        bcc     @loop3
        lda     #<Ev_MemberLost_txt2
        sta     ptr0
        lda     #>Ev_MemberLost_txt2
        sta     ptr0Hi
        ldy     #$00
        lda     #$1C
        clc
        adc     #$08
        tax
@loop4:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$05
        bcc     @loop4
        lda     rng0
        and     #$03
        tay
        lda     Ev_MemberLost_tbl2,y
        sta     loopDays
        clc
        adc     dayOfYear
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        txa
        pha
        tya
        pha
        jsr     WrapYear
        pla
        tay
        pla
        tax
        lda     Ev_MemberLost_tbl3,y
        sta     msgBuf,x
        inx
        txa
        pha
@loop5:
        jsr     EatFood
        dec     loopDays
        bne     @loop5
        pla
        tax
        lda     #<Ev_MemberLost_tbl
        sta     ptr0
        lda     #>Ev_MemberLost_tbl
        sta     ptr0Hi
        ldy     #$00
@loop6:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$06
        bcc     @loop6
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$02
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

Ev_OxStrayed_txt:
        .byte   "     An ox wandered off.    "

Ev_OxStrayed_txt2:
        .byte   "        Lose "

; -----------------------------------------------------------------------------
; Ev_OxStrayed - 2-5 days.
Ev_OxStrayed:
        lda     screenDone
        beq     @skip1
@loop1:
        jmp     @exit
@skip1:
        lda     evStray
        clc
        adc     #$01
        sta     evStray
        sta     divNum
        lda     evStrayHi
        adc     #$00
        sta     evStrayHi
        sta     divNumHi
        lda     #$19
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng20
        cmp     divNum
        bcs     @loop1
        lda     #$00
        sta     evStray
        sta     evStrayHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     #<Ev_OxStrayed_txt
        sta     ptr0
        lda     #>Ev_OxStrayed_txt
        sta     ptr0Hi
        ldx     #$00
        ldy     #$00
@loop2:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$1C
        bcc     @loop2
        lda     #<Ev_OxStrayed_txt2
        sta     ptr0
        lda     #>Ev_OxStrayed_txt2
        sta     ptr0Hi
        ldx     #$1C
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$0D
        bcc     @loop3
        lda     rng1
        and     #$03
        tay
        lda     Ev_MemberLost_tbl2,y
        sta     loopDays
        clc
        adc     dayOfYear
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        txa
        pha
        tya
        pha
        jsr     WrapYear
        pla
        tay
        pla
        tax
        lda     Ev_MemberLost_tbl3,y
        sta     msgBuf,x
        inx
        txa
        pha
@loop4:
        jsr     EatFood
        dec     loopDays
        bne     @loop4
        pla
        tax
        lda     #<Ev_MemberLost_tbl
        sta     ptr0
        lda     #>Ev_MemberLost_tbl
        sta     ptr0Hi
        ldy     #$00
@loop5:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$06
        bcc     @loop5
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox2
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$02
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; Abandoned wagon: supply index and amount
WagonFindTable:
        .byte   $00, $00
        .byte   $01, $01
        .byte   $06, $28
        .byte   $05, $01
        .byte   $04, $01
        .byte   $03, $01

; Text (bank $39), lines, 0
WagonFindText:
        .word   Bank39::FindTxt0
        .byte   3, 0
        .word   Bank39::FindTxt1
        .byte   2, 0
        .word   Bank39::FindTxt2
        .byte   2, 0
        .word   Bank39::FindTxt3
        .byte   2, 0
        .word   Bank39::FindTxt4
        .byte   2, 0
        .word   Bank39::FindTxt5
        .byte   2, 0

; -----------------------------------------------------------------------------
; Ev_FindWagon - Abandoned wagon with a random find.
Ev_FindWagon:
        lda     screenDone
        bne     @skip1
        lda     evFind
        clc
        adc     #$01
        sta     evFind
        sta     divNum
        lda     evFindHi
        adc     #$00
        sta     evFindHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng21
        cmp     divNum
        bcc     @skip2
@skip1:
        jmp     @exit
@skip2:
        lda     #$00
        sta     evFind
        sta     evFindHi
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     rng3
        sta     divNum
        lda     #$06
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
        sta     wagonFind
        jsr     DrawGroundTop
        lda     wagonFind
        beq     @skip4
        jsr     DrawBox2
        jmp     @skip5
@skip4:
        jsr     DrawBox3
@skip5:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     wagonFind
        asl     a
        tax
        lda     WagonFindTable,x
        sta     eventItem
        inx
        lda     WagonFindTable,x
        sta     eventCount
        lda     wagonFind
        asl     a
        asl     a
        tay
        lda     WagonFindText,y
        sta     textPtr
        iny
        lda     WagonFindText,y
        sta     textPtrHi
        iny
        lda     WagonFindText,y
        sta     blkH
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        jsr     DrawTextBox
        lda     eventItem
        beq     @skip6
        asl     a
        tax
        lda     oxen,x
        clc
        adc     eventCount
        sta     oxen,x
        inx
        lda     oxen,x
        adc     #$00
        sta     oxen,x
        jsr     ClampFood
        jsr     ClampWheels
        jsr     ClampAxles
        jsr     ClampTongues
@skip6:
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

Ev_Thief_txt:
        .byte   "A thief comes during the    "
        .byte   "night and steals "

ThiefTakesClothing_txt:
        .byte   " set(s)   "

ThiefTakesClothing_txt2:
        .byte   " set(s)  "

ThiefTakesClothing_txt3:
        .byte   "of clothing."

ThiefTakesFood_txt:
        .byte   " pound(s) "

ThiefTakesFood_txt2:
        .byte   " pound(s)"

ThiefTakesFood_txt3:
        .byte   "of food."

; -----------------------------------------------------------------------------
; Ev_Thief
Ev_Thief:
        lda     screenDone
        bne     @skip1
        lda     evThief
        clc
        adc     #$01
        sta     evThief
        sta     divNum
        lda     evThiefHi
        adc     #$00
        sta     evThiefHi
        sta     divNumHi
        lda     #$06
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     rng22
        cmp     divNum
        bcc     @skip2
@skip1:
        jmp     @exit
@skip2:
        lda     #$00
        sta     evThief
        sta     evThiefHi
        lda     clothing
        bne     @join1
        lda     food
        bne     @join1
        lda     foodHi
        bne     @join1
        jmp     @exit
@join1:
        lda     #$00
        sta     travelSoundOn
        jsr     ClearMsgBuf
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     #<Ev_Thief_txt
        sta     ptr0
        lda     #>Ev_Thief_txt
        sta     ptr0Hi
        ldx     #$00
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$2D
        bcc     @loop1
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     DrawBox3
        lda     rng2
        and     #$01
        beq     @skip3
        lda     food
        bne     @loop2
        lda     foodHi
        beq     @skip4
@loop2:
        jsr     ThiefTakesFood
        jmp     @skip5
@skip3:
        lda     clothing
        beq     @loop2
@skip4:
        jsr     ThiefTakesClothing
@skip5:
        lda     #$1C
        sta     blkW
        lda     #$03
        sta     blkH
        lda     #<msgBuf
        sta     textPtr
        lda     #>msgBuf
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        ldx     #$01
        stx     obj1Frame
        stx     obj1Anim
        lda     #$05
        sta     obj1Sprite
        lda     #$D4
        sta     obj1X
        lda     #$36
        sta     obj1Y
        jsr     j_UpdateSprites
        jsr     WaitEnterOrSelect
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; ThiefTakesFood
ThiefTakesFood:
        lda     rng1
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
        ldx     #$2D
        ldy     digit1
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<ThiefTakesFood_txt2
        sta     ptr0
        lda     #>ThiefTakesFood_txt2
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$09
        bcc     @loop1
        bcs     @skip6
@skip5:
        ldx     #$2D
        ldy     eventCount
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<ThiefTakesFood_txt
        sta     ptr0
        lda     #>ThiefTakesFood_txt
        sta     ptr0Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$0A
        bcc     @loop2
@skip6:
        lda     #<ThiefTakesFood_txt3
        sta     ptr0
        lda     #>ThiefTakesFood_txt3
        sta     ptr0Hi
        ldx     #$38
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$08
        bcc     @loop3
        lda     food
        sec
        sbc     eventCount
        sta     food
        lda     foodHi
        sbc     #$00
        sta     foodHi
        rts

; -----------------------------------------------------------------------------
; ThiefTakesClothing
ThiefTakesClothing:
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
        ldx     #$2D
        ldy     digit1
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        ldy     digit0
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<ThiefTakesClothing_txt2
        sta     ptr0
        lda     #>ThiefTakesClothing_txt2
        sta     ptr0Hi
        ldy     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$09
        bcc     @loop1
        bcs     @skip4
@skip3:
        ldx     #$2D
        ldy     eventCount
        lda     ColdDigits,y
        sta     msgBuf,x
        inx
        lda     #<ThiefTakesClothing_txt
        sta     ptr0
        lda     #>ThiefTakesClothing_txt
        sta     ptr0Hi
        ldy     #$00
@loop2:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$0A
        bcc     @loop2
@skip4:
        lda     #<ThiefTakesClothing_txt3
        sta     ptr0
        lda     #>ThiefTakesClothing_txt3
        sta     ptr0Hi
        ldx     #$38
        ldy     #$00
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$0C
        bcc     @loop3
        lda     clothing
        sec
        sbc     eventCount
        sta     clothing
        rts

; -----------------------------------------------------------------------------
; Ev_LittleWater
Ev_LittleWater:
        lda     screenDone
        beq     @skip1
        jmp     @exit
@skip1:
        ldx     evLittleWater
        lda     rng23
        cmp     Ev_Thunderstorm_tbl,x
        bcc     @skip2
        inc     evLittleWater
        jmp     @exit
@skip2:
        lda     #$00
        sta     evLittleWater
        jsr     ClearMsgBuf
        lda     groundWater
        sec
        sbc     #$64
        lda     groundWaterHi
        sbc     #$00
        bpl     @exit
        bcs     @exit
        lda     #$00
        sta     travelSoundOn
        lda     #$01
        sta     groundLook
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldx     #$00
        lda     EventHealthHits,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        lda     #<Bank39::Ev_LittleWater_txt
        sta     textPtr
        lda     #>Bank39::Ev_LittleWater_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_BadWater
Ev_BadWater:
        lda     screenDone
        beq     @skip1
        jmp     @exit
@skip1:
        ldx     evBadWater
        lda     rng24
        cmp     Ev_BadWater_tbl,x
        bcc     @skip2
        inc     evBadWater
        jmp     @exit
@skip2:
        lda     #$00
        sta     evBadWater
        jsr     ClearMsgBuf
        lda     groundWater
        sec
        sbc     #$64
        lda     groundWaterHi
        sbc     #$00
        bpl     @exit
        bcs     @exit
        lda     #$00
        sta     travelSoundOn
        lda     #$01
        sta     groundLook
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        ldx     #$01
        lda     EventHealthHits,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        lda     #<Bank39::Ev_BadWater_txt
        sta     textPtr
        lda     #>Bank39::Ev_BadWater_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; Ev_LittleGrass
Ev_LittleGrass:
        lda     screenDone
        beq     @skip1
        jmp     @exit
@skip1:
        ldx     evLittleGrass
        lda     rng25
        cmp     Ev_BadWater_tbl,x
        bcc     @skip2
        inc     evLittleGrass
        jmp     @exit
@skip2:
        lda     #$00
        sta     evLittleGrass
        jsr     ClearMsgBuf
        lda     groundWater
        sec
        sbc     #$64
        lda     groundWaterHi
        sbc     #$00
        bpl     @exit
        bcs     @exit
        lda     #$00
        sta     travelSoundOn
        lda     #$01
        sta     groundLook
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        lda     #<Bank39::Ev_LittleGrass_txt
        sta     textPtr
        lda     #>Bank39::Ev_LittleGrass_txt
        sta     textPtrHi
        jsr     DrawGroundTop
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$01
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTravelPanel
        jsr     DrawTrailPrompts
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
@exit:
        rts

; By part: the question / repaired / replaced / no spare
BrokenPartTexts:
        .word   Bank39::TxtAskWheel, Bank39::TxtAskAxle, Bank39::TxtAskTongue

TryRepair_tbl:
        .byte   $B4, $93, $EC, $93, $24, $94

ReplacePart_tbl:
        .byte   $5C, $94, $CC, $94, $3C, $95

UseSparePart_tbl:
        .byte   $00, $96, $54, $96, $A8, $96

; -----------------------------------------------------------------------------
; Ev_BrokenPart - Broken wheel, axle or tongue: repair it?
Ev_BrokenPart:
        lda     screenDone
        bne     @skip1
        inc     evBroken
        lda     rng27
        cmp     evBroken
        bcc     @skip2
@skip1:
        jmp     @exit
@skip2:
        lda     #$00
        sta     evBroken
        sta     travelSoundOn
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     ClearMsgBuf
        ldx     #$00
        stx     obj0Frame
        ldx     #$03
        stx     obj0Anim
        lda     #$30
        sta     obj2X
        sta     obj3X
        lda     #$73
        sta     obj2Y
        lda     #$6F
        sta     obj3Y
        lda     #$05
        sta     obj2Sprite
        jsr     j_UpdateSprites
        lda     #$0F
        jsr     j_PlaySound
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     DrawBox3
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     rng1
        sta     divNum
        lda     #$03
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
        sta     eventItem
        asl     a
        tax
        lda     BrokenPartTexts,x
        sta     ptr0
        inx
        lda     BrokenPartTexts,x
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
        lda     #$03
        sta     blkH
        jsr     DrawTextBox
        jsr     UploadTileMap
        jsr     RepairInput
        lda     screenDone
        bne     @exit
        jsr     DrawTravelPanel
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     UploadTileMap
        ldx     #$00
        stx     obj0Frame
        inx
        stx     obj0Anim
        jsr     j_UpdateSprites
        jsr     TravelLoopSound
@exit:
        rts

; -----------------------------------------------------------------------------
; RepairInput
RepairInput:
        lda     demoMode
        beq     @loop1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip2
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_Y
        bne     @skip3
@skip2:
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     #$01
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        jsr     TryRepair
        lda     tmpA
        beq     @skip4
        bne     @exit
@skip3:
        cmp     #KEY_N
        bne     @loop1
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     #$02
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
@skip4:
        jsr     ReplacePart
@exit:
        rts

TryRepair_tbl2:
        .byte   $19, $CC, $80

; -----------------------------------------------------------------------------
; TryRepair - Chance depends on the occupation.
TryRepair:
        lda     #$FF
        sta     tmpA
        jsr     DrawGroundTop
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        ldx     occupation
        lda     rng2
        cmp     TryRepair_tbl2,x
        bcs     @skip1
        lda     eventItem
        asl     a
        tax
        lda     TryRepair_tbl,x
        sta     ptr0
        inx
        lda     TryRepair_tbl,x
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
        lda     #$02
        bne     @skip2
@skip1:
        lda     #$00
        sta     tmpA
        beq     @exit
@skip2:
        sta     blkH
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
        jsr     DrawTextBox
        jsr     UploadTileMap
        lda     #$FF
        sta     obj2Sprite
        sta     obj3Sprite
        jsr     j_UpdateSprites
        jsr     WaitEnterTrail
@exit:
        rts

; -----------------------------------------------------------------------------
; ReplacePart
ReplacePart:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     eventItem
        asl     a
        tax
        lda     ReplacePart_tbl,x
        sta     ptr0
        inx
        lda     ReplacePart_tbl,x
        sta     ptr0Hi
        ldy     #$00
        ldx     #$00
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$70
        bcc     @loop1
        jsr     DrawGroundTop
        jsr     DrawBox4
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
        lda     #$04
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTrailPrompt
        jsr     UploadTileMap
        lda     #$FF
        sta     obj2Sprite
        sta     obj3Sprite
        jsr     j_UpdateSprites
        jsr     WaitEnterTrail
        jsr     UseSparePart
        rts

; -----------------------------------------------------------------------------
; UseSparePart
UseSparePart:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     eventItem
        clc
        adc     #$03
        asl     a
        tax
        lda     oxen,x
        bne     @skip1
        lda     eventItem
        asl     a
        tax
        lda     UseSparePart_tbl,x
        sta     ptr0
        inx
        lda     UseSparePart_tbl,x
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
        jsr     DrawGroundTop
        jsr     DrawBox3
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
        lda     #$03
        sta     blkH
        jsr     DrawTextBox
        jsr     DrawTrailPrompt
        jsr     UploadTileMap
        jsr     WaitEnterTrail
        ldx     eventItem
        inx
        inx
        stx     brokenPart
        stx     screenDone
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$15
        sta     submode
        bne     @exit
@skip1:
        sec
        sbc     #$01
        sta     oxen,x
@exit:
        rts

LeaveTextIndex:
        .byte   $00, $00, $00, $01, $02, $03, $04, $05, $00, $06, $07, $08, $00, $09, $0A, $0B, $0C, $0D, $0D, $0D

LeaveTextLines:
        .byte   $03, $03, $03, $02, $02, $02, $02, $03, $02, $03, $02, $02, $03, $03, $02, $03, $02, $02, $03, $03

; -----------------------------------------------------------------------------
; LeaveLandmark - "From X it is N miles to Y."
LeaveLandmark:
        lda     travelState
        beq     @skip1
        jmp     @exit
@skip1:
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     WeatherSound
        jsr     ClearMsgBuf
        ldy     legIndex
        lda     LeaveTextLines,y
        cmp     #$02
        beq     @skip2
        jsr     DrawBox3
        lda     #$03
        bne     @skip3
@skip2:
        jsr     DrawBox2
        lda     #$02
@skip3:
        sta     blkH
        lda     trailMsgPtr
        sta     textPtr
        lda     trailMsgPtrHi
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$2E
        sta     VT_PRG8000
        sta     bank8000
        jsr     DrawTextBox
        jsr     DrawTrailPrompt
        jsr     DrawTravelPanel
        jsr     UploadTileMap
        ldx     #$00
        stx     obj0Frame
        inx
        stx     obj0Anim
        ldx     nextLandmark
        lda     LeaveTextIndex,x
        sta     obj4Frame
        lda     #$04
        sta     obj4X
        lda     #$2E
        sta     obj4Y
        lda     #$FF
        sta     obj4Sprite
        jsr     j_UpdateSprites
        jsr     WaitEnterTrail
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        inc     travelState
        jsr     TravelLoopSound
@exit:
        rts

; -----------------------------------------------------------------------------
; InitWagonScene
InitWagonScene:
        ldx     nextLandmark
        lda     LeaveTextIndex,x
        sta     obj4Frame
        lda     #$05
        jsr     PlaceLandmarkIcon
        lda     travelState
        cmp     #$01
        bne     @exit
        ldx     #$00
        stx     obj0Frame
        inx
        stx     obj0Anim
@exit:
        rts

; -----------------------------------------------------------------------------
; WaitEnterTrail
WaitEnterTrail:
        lda     demoMode
        beq     @loop1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip2
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @loop1
@skip2:
        lda     #SND_ENTER
        jsr     j_PlaySound
        rts

ArriveTextIndex:
        .byte   $01, $02, $03, $04, $05, $06, $07, $08, $0A, $0A, $0B, $0C, $0D, $0E, $0F, $10, $13, $13, $13, $13

LandmarkIconY:
        .byte   $48, $54, $68, $54, $64, $5C, $48, $58, $30, $58, $54, $50, $30, $48

; -----------------------------------------------------------------------------
; ArriveLandmark - "You are now at X. Look around?"
ArriveLandmark:
        lda     travelState
        cmp     #$02
        beq     @skip1
        jmp     @exit
@skip1:
        ldx     landmark
        cpx     #$04
        bne     @skip2
        lda     #$01
        sta     terrain
        lda     #MODE_TRAIL
        sta     mode
        sta     screenDone
        lda     #$00
        sta     submode
        beq     @skip3
@skip2:
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     CheckJourneyEnd
        lda     screenDone
        bne     @exit
        jsr     ClearMsgBuf
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     DrawBox3
        lda     arriveMsgPtr
        sta     textPtr
        lda     arriveMsgPtrHi
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$03
        sta     blkH
        lda     #$2E
        sta     VT_PRG8000
        sta     bank8000
        jsr     DrawTextBox
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawTravelPanel
        jsr     UploadTileMap
        ldx     obj4Frame
        lda     LandmarkIconY,x
        sta     obj4X
        jsr     j_UpdateSprites
        jsr     LookAroundInput
@skip3:
        ldx     nextLandmark
        stx     landmark
        lda     ArriveTextIndex,x
        sta     nextLandmark
        lda     #$FF
        sta     graveHere,x
        jsr     FindLeg
        jsr     StartLeg
        lda     screenDone
        bne     @exit
        jsr     CheckRiverLandmark
        lda     screenDone
        bne     @exit
        jsr     CheckForkLandmark
@exit:
        rts

PlaceYesNo_tbl:
        .byte   $D8, $73, $D8, $6F, $D8, $73, $D8, $6F, $70, $73, $70, $6F, $70, $73, $70, $6F
        .byte   $98, $73, $98, $6F, $98, $73, $98, $6F, $70, $73, $70, $6F, $98, $73, $98, $6F
        .byte   $70, $73, $70, $6F, $70, $73, $70, $6F, $70, $73, $70, $6F, $70, $73, $70, $6F
        .byte   $D8, $73, $D8, $6F, $70, $73, $70, $6F, $98, $73, $98, $6F, $98, $73, $98, $6F
        .byte   $70, $73, $70, $6F, $70, $73, $70, $6F, $70, $73, $70, $6F

; -----------------------------------------------------------------------------
; PlaceYesNo
PlaceYesNo:
        lda     legIndex
        asl     a
        asl     a
        tax
        lda     PlaceYesNo_tbl,x
        sta     obj2X
        lda     PlaceYesNo_tbl+1,x
        sta     obj2Y
        lda     PlaceYesNo_tbl+2,x
        sta     obj3X
        lda     PlaceYesNo_tbl+3,x
        sta     obj3Y
        rts

; -----------------------------------------------------------------------------
; LookAroundInput
LookAroundInput:
        jsr     PlaceYesNo
        lda     #$05
        sta     obj2Sprite
        jsr     j_UpdateSprites
        lda     demoMode
        beq     @loop1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip2
@loop1:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_Y
        bne     @skip3
@skip2:
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     #$01
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #MODE_TRAIL
        sta     mode
        sta     screenDone
        lda     #$00
        sta     submode
        beq     @exit
@skip3:
        cmp     #KEY_N
        bne     @loop1
        lda     #$02
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$FF
        sta     obj2Sprite
        sta     obj3Sprite
        jsr     j_UpdateSprites
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckGrave
CheckGrave:
        lda     travelState
        cmp     #$01
        bne     @exit
        lda     graveExists
        beq     @exit
        lda     graveSeen
        bne     @exit
        lda     landmark
        cmp     graveLandmark
        bne     @exit
        lda     legMiles
        cmp     graveMiles
        bcc     @exit
        jsr     GraveNotice
@exit:
        rts

; -----------------------------------------------------------------------------
; GraveNotice - "You pass a gravesite."
GraveNotice:
        jsr     ClearMsgBuf
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     DrawBox3
        lda     #<$91FC
        sta     textPtr
        lda     #>$91FC
        sta     textPtrHi
        lda     #$82
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$1C
        sta     blkW
        lda     #$03
        sta     blkH
        lda     #$2E
        sta     VT_PRG8000
        sta     bank8000
        jsr     DrawTextBox
        lda     #$01
        sta     msgItem
        sta     graveSeen
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     GraveInput
        rts

; -----------------------------------------------------------------------------
; GraveInput
GraveInput:
        jsr     PlaceGraveYesNo
        lda     #$05
        sta     obj2Sprite
        jsr     j_UpdateSprites
@loop1:
        jsr     j_UpdateSprites
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_Y
        bne     @skip2
        lda     #$01
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$0D
        sta     submode
        sta     graveVisit
        bne     @exit
@skip2:
        cmp     #KEY_N
        bne     @loop1
        lda     #$02
        sta     obj3Frame
        lda     #$05
        sta     obj3Sprite
        lda     obj2X
        clc
        adc     #$08
        sta     obj2X
        jsr     j_UpdateSprites
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$FF
        sta     obj2Sprite
        sta     obj3Sprite
        jsr     j_UpdateSprites
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; PlaceGraveYesNo
PlaceGraveYesNo:
        lda     #$74
        sta     obj2Y
        lda     #$70
        sta     obj2X
        sta     obj3X
        sta     obj3Y
        rts

; -----------------------------------------------------------------------------
; CheckJourneyEnd - Reaching the Willamette Valley ends the game.
CheckJourneyEnd:
        lda     nextLandmark
        cmp     #$13
        bne     @exit
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$0E
        sta     submode
@exit:
        rts

; -----------------------------------------------------------------------------
; TravelTick - One day every 30 frames.
TravelTick:
        lda     travelState
        cmp     #$01
        bne     @exit
        lda     travelTimer
        bne     @exit
        jsr     CheckBrokenPart
        lda     screenDone
        bne     @join1
        jsr     TravelDay
        lda     travelState
        cmp     #$01
        bne     @join1
        jsr     DailyEvents
@join1:
        lda     #$1E
        sta     travelTimer
@exit:
        rts

; -----------------------------------------------------------------------------
; TravelDay - Advance a day: food, health, miles, screen.
TravelDay:
        jsr     TravelLoopSound
        lda     dayOfYear
        clc
        adc     #$01
        sta     dayOfYear
        lda     dayOfYearHi
        adc     #$00
        sta     dayOfYearHi
        jsr     WrapYear
        jsr     ComputeMilesToday
        jsr     EatFood
        jsr     RecoverCold
        jsr     HealInjuries
        jsr     HealSickness
        jsr     DrawSizeUpPrompt
        lda     legMiles
        sta     tmpA
        clc
        adc     milesToday
        sta     legMiles
        bcs     @skip1
        cmp     legLength
        bcc     @skip2
@skip1:
        lda     legLength
        sec
        sbc     tmpA
        clc
        adc     milesTotal
        sta     milesTotal
        lda     milesTotalHi
        adc     #$00
        sta     milesTotalHi
        lda     #$00
        sta     milesLeft
        lda     #$02
        sta     travelState
        bne     @exit
@skip2:
        lda     milesTotal
        clc
        adc     milesToday
        sta     milesTotal
        lda     milesTotalHi
        adc     #$00
        sta     milesTotalHi
        lda     milesLeft
        sec
        sbc     milesToday
        sta     milesLeft
        jsr     PlaceLandmarkIcon
        jsr     DrawTravelPanel
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; RecoverCold
RecoverCold:
        ldx     coldFactor
        cpx     #$04
        beq     @exit
        inc     coldFactor
@exit:
        rts

; -----------------------------------------------------------------------------
; HealInjuries
HealInjuries:
        ldx     #$00
@loop1:
        lda     hurtDays,x
        beq     @skip1
        dec     hurtDays,x
@skip1:
        inx
        cpx     partyCount
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; HealSickness
HealSickness:
        ldx     #$00
@loop1:
        lda     sickDays,x
        beq     @skip1
        dec     sickDays,x
@skip1:
        inx
        cpx     partyCount
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; WeatherSound
WeatherSound:
        ldx     weather
        cpx     #$06
        bcc     @exit
        cpx     #$08
        bcc     @skip1
        lda     #$15
        bne     @skip2
@skip1:
        lda     #$13
@skip2:
        ora     #$20
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTrailPrompt
DrawTrailPrompt:
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        rts

; -----------------------------------------------------------------------------
; PlaceLandmarkIcon - Slide the landmark in as the wagon nears it.
PlaceLandmarkIcon:
        lda     legMiles
        bne     @skip1
@loop1:
        ldx     #$FF
        bne     @skip2
@skip1:
        lda     #$0A
        sta     mulA
        lda     legMiles
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     divNum
        lda     mulResHi
        sta     divNumHi
        lda     legLength
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        beq     @loop1
        cmp     #$04
        bcc     @loop1
        ldx     obj4Frame
        lda     LandmarkIconY,x
        sec
        sbc     #$04
        sta     mulA
        lda     legMiles
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     divNum
        lda     mulResHi
        sta     divNumHi
        lda     legLength
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        clc
        adc     #$04
        sta     obj4X
        ldx     #$05
@skip2:
        stx     obj4Sprite
        rts

; -----------------------------------------------------------------------------
; DrawSizeUpPrompt
DrawSizeUpPrompt:
        lda     #$01
        sta     msgItem
        sta     travelSoundOn
        jsr     DrawMessage
        rts

; -----------------------------------------------------------------------------
; TravelLoopSound
TravelLoopSound:
        lda     lastSound
        ldx     weather
        cpx     #$06
        bcc     @skip2
        cpx     #$08
        bcc     @skip1
        cmp     #$15
        beq     @exit
        lda     #$15
        bne     @join1
@skip1:
        cmp     #$13
        beq     @exit
        lda     #$13
        bne     @join1
@skip2:
        cmp     #$0D
        beq     @exit
        lda     #$0D
@join1:
        ora     #$20
        jsr     j_PlaySound
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTrailPrompts
DrawTrailPrompts:
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        rts

; 250 bytes of $FF up to the end of the bank

.endscope
