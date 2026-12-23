; =============================================================================
; Bank $30: title, introduction, occupation, start month and Matt's store
; =============================================================================

.segment "BANK30"
.scope Bank30
BANK = $30

DrawMessage:         thunk   Far_DrawMessage
DrawDate:            thunk   Far_DrawDate
ClearTileMap:        thunk   Far_ClearTileMap
BinToDigits:         thunk   Far_BinToDigits
DrawMoneyRight:      thunk   Far_DrawMoneyRight
DrawMoneyLeft:       thunk   Far_DrawMoneyLeft        ; not used in this bank
DrawNumberRight:     thunk   Far_DrawNumberRight        ; not used in this bank
DayToMonth:          thunk   Far_DayToMonth
WrapYear:            thunk   Far_WrapYear        ; not used in this bank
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
DrawTopTen:          thunk   Far_DrawTopTen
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
StartLeg:            thunk   Far_StartLeg
FindLeg:             thunk   Far_FindLeg        ; not used in this bank
PickVictim:          thunk   Far_PickVictim        ; not used in this bank
LoadTopTen:          thunk   Far_LoadTopTen

; -----------------------------------------------------------------------------
; Scr_Title - Title menu.
Scr_Title:
        jsr     CheckForSave
        lda     #SCR_TITLE
        sta     screenId
        sta     menuIndex
        jsr     j_LoadScreen
        lda     #MSG_TITLE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        jsr     DrawMessage
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        lda     #$04
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     TitleObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     TitleInput
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_TrailIntro - "Learn about the trail" pages.
Scr_TrailIntro:
        lda     #SCR_TITLE
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_LEARN
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     ShowScreen
@loop1:
        jsr     TrailIntroInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_ContinueYN - "Would you like to..." yes/no after the intro.
Scr_ContinueYN:
        lda     #SCR_TOP_TEN
        sta     screenId
        jsr     j_LoadScreen
        jsr     LoadTopTen
        lda     #MSG_TOP_TEN_LIST
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawTopTen
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     ContinueYNObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     ContinueYNInput
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_LearnPoints - How points are awarded, three pages.
Scr_LearnPoints:
        lda     #SCR_POINTS_PEOPLE
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_POINTS
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$04
        bcc     @loop1
        jsr     UploadTileMap
        jsr     ShowScreen
@loop2:
        jsr     LearnPointsInput1
        lda     screenDone
        beq     @loop2
        lda     #SCR_POINTS_ITEMS
        sta     screenId
        jsr     j_LoadScreen
        lda     #$01
        sta     msgSub
        lda     #$00
        sta     msgItem
        sta     screenDone
@loop3:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$04
        bcc     @loop3
        jsr     UploadTileMap
        jsr     ShowScreen
@loop4:
        jsr     LearnPointsInput2
        lda     screenDone
        beq     @loop4
        lda     #SCR_TITLE
        sta     screenId
        jsr     j_LoadScreen
        lda     #$02
        sta     msgSub
        lda     #$00
        sta     msgItem
        sta     screenDone
@loop5:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$03
        bcc     @loop5
        jsr     UploadTileMap
        jsr     ShowScreen
@loop6:
        jsr     LearnPointsInput3
        lda     screenDone
        beq     @loop6
        rts

; -----------------------------------------------------------------------------
; Scr_ContinueGame - Resume a saved game?
Scr_ContinueGame:
        lda     #$00
        sta     screenDone
        jsr     BlankScreen0
        lda     #MSG_CONTINUE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     ContinueGameObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     ContinueGameInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_Occupation - Banker / carpenter / farmer.
Scr_Occupation:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$03
        sta     menuMax
        jsr     BlankScreen0
        lda     #MSG_OCCUPATION
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     OccupationObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     OccupationInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_NameLeader - Name entry frame and wagon art.
Scr_NameLeader:
        lda     #$00
        sta     screenDone
        jsr     ClearPartyNames
        lda     #SCR_WAGON_PARTY
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_NAMES
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        inc     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     NameLeaderObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     NameLeaderInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_OccupationHelp - What the difference between the choices is.
Scr_OccupationHelp:
        lda     #$00
        sta     screenDone
        lda     #MSG_OCCUPATION_HELP
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     OccupationHelpInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_StartMonth - Choose the month of departure.
Scr_StartMonth:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #$05
        sta     menuMax
        lda     #SCR_MENU
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_START_MONTH
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     StartMonthObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     StartMonthInput
        lda     screenDone
        beq     @loop1
        jsr     j_ClearSprites
        rts

; -----------------------------------------------------------------------------
; Scr_StartMonthHelp - The public meeting's advice.
Scr_StartMonthHelp:
        lda     #$00
        sta     menuIndex
        sta     screenDone
        lda     #MSG_START_MONTH_HELP
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     StartMonthHelpInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_BeforeLeaving - Buy equipment; shows the starting cash.
Scr_BeforeLeaving:
        lda     #$00
        sta     screenDone
        lda     #MSG_BEFORE_LEAVING
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        ldx     occupation
        inx
        inx
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@loop1:
        jsr     BeforeLeavingInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_MattHello - Matt introduces himself.
Scr_MattHello:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        jsr     BlankScreen0
        jsr     ClearTileMap
        lda     #MSG_MATT
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
        jsr     DrawMessage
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
        jsr     MattHelloObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     MattHelloInput
        lda     screenDone
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; Scr_MattStore - Matt's General Store: list and running bill.
Scr_MattStore:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$05
        sta     menuMax
        lda     #SCR_MATT_STORE
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        lda     #$00
        sta     msgSub
        sta     msgItem
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$05
        bcc     @loop1
        jsr     DrawOccupationCash
        jsr     DrawStoreDate
        jsr     DrawBill
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattStoreObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     StoreInputOrDemo
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattOxen
Scr_MattOxen:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$09
        sta     menuMax
        lda     #SCR_MATT_OXEN
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        stx     msgSub
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$03
        bcc     @loop1
        jsr     DrawBillSoFar
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattOxenObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     OxenInputOrDemo
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattFood
Scr_MattFood:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$09
        sta     menuMax
        lda     #SCR_MATT_FOOD
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        inx
        stx     msgSub
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$03
        bcc     @loop1
        jsr     DrawBillSoFar
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattFoodObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     FoodDigitsInit
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     FoodInput
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattClothing
Scr_MattClothing:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$09
        sta     menuMax
        lda     #SCR_MATT_CLOTHING
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        inx
        inx
        stx     msgSub
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$03
        bcc     @loop1
        jsr     DrawBillSoFar
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattClothingObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     ClothingDigitsInit
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     ClothingInput
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattAmmo
Scr_MattAmmo:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$09
        sta     menuMax
        lda     #SCR_MATT_AMMO
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        inx
        inx
        inx
        stx     msgSub
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$03
        bcc     @loop1
        jsr     DrawBillSoFar
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattAmmoObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     AmmoDigitsInit
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     AmmoInput
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattParts
Scr_MattParts:
        lda     #$00
        sta     screenDone
        sta     menuIndex
        lda     #$02
        sta     menuMax
        lda     #SCR_MATT_PARTS
        sta     screenId
        jsr     j_LoadScreen
        lda     #MSG_MATT_STORE
        sta     msgGroup
        ldx     #$00
        stx     msgItem
        inx
        inx
        inx
        inx
        inx
        stx     msgSub
@loop1:
        jsr     DrawMessage
        inc     msgItem
        lda     msgItem
        cmp     #$04
        bcc     @loop1
        jsr     DrawBillSoFar
        jsr     UploadTileMap
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattPartsObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
        jsr     PartsDigitsInit
@loop2:
        jsr     j_WaitFrame
        jsr     j_UpdateSprites
        jsr     PartsInput
        lda     screenDone
        beq     @loop2
        lda     #$FF
        sta     objects
        sta     obj1Sprite
        sta     obj2Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_MattCheckout
Scr_MattCheckout:
        lda     #$00
        sta     screenDone
        jsr     BlankScreen0
        jsr     Checkout
        lda     #$01
        sta     spriteMode0
        lda     #$5C
        sta     spriteMode1
        jsr     j_SetSpriteMode
        jsr     MattHelloObjects
        jsr     j_UpdateSprites
        jsr     ShowScreen
@loop1:
        jsr     CheckoutInput
        lda     screenDone
        beq     @loop1
        lda     #$FF
        sta     obj1Sprite
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; Scr_Boot - Loading screen; checks the save chip, then goes to the title.
Scr_Boot:
        lda     #SCR_BOOT
        sta     screenId
        jsr     j_LoadScreen
        jsr     UploadTileMap
        jsr     j_ClearSprites
        jsr     ShowScreen
        jsr     BacklightHoldOff
        jsr     LoadGrave
        ldy     #$1E
        jsr     j_WaitFrames
        jsr     CheckEepromFormat
        lda     #$00
        sta     submode
        sta     mode
        rts

; -----------------------------------------------------------------------------
; FoodDigitsInit
FoodDigitsInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; ClothingDigitsInit
ClothingDigitsInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; AmmoDigitsInit
AmmoDigitsInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$01
        sta     cursor
        rts

; -----------------------------------------------------------------------------
; PartsDigitsInit
PartsDigitsInit:
        lda     #$00
        sta     digit5
        sta     digit4
        sta     digit3
        sta     digit2
        lda     #$00
        sta     cursor
        rts

TooMuchFoodNotice_tbl:
        .byte   $83, $83, $83, $83

; -----------------------------------------------------------------------------
; FoodInput - Up/Down change the hundreds; ENTER accepts.
FoodInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_FoodInputLeftRight_A93F
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_FoodInputLeftRight_A8BA
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     ConfirmFood
@skip2:
        jmp     unused_FoodInputLeftRight_A93F

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_FoodInputLeftRight - Unreachable: Left/Right used to move between the digits.
unused_FoodInputLeftRight:
        cmp     #$02
        bne     @skip2
        dec     cursor
        bmi     @skip1
@loop1:
        jmp     unused_FoodInputLeftRight_A931
@skip1:
        lda     #$00
        sta     cursor
        beq     @loop1
@skip2:
        cmp     #$01
        bne     unused_FoodInputLeftRight_A8BA
        inc     cursor
        lda     cursor
        cmp     #$04
        bcc     unused_FoodInputLeftRight_A931
        lda     #$03
        sta     cursor
        bne     unused_FoodInputLeftRight_A931

; <<<< end of unused code
unused_FoodInputLeftRight_A8BA:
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
        bne     unused_FoodInputLeftRight_A93F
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
        jmp     unused_FoodInputLeftRight_A93A

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code
unused_FoodInputLeftRight_A931:
        ldy     cursor
        lda     TooMuchFoodNotice_tbl,y
        sta     obj0X

; <<<< end of unused code
unused_FoodInputLeftRight_A93A:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_FoodInputLeftRight_A93F:
        rts

; -----------------------------------------------------------------------------
; ClothingInput
ClothingInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_ClothingMoveCursor_A9DF
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_ClothingInputLeftRight_A986
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     ConfirmClothing
@skip2:
        jmp     unused_ClothingMoveCursor_A9DF

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_ClothingInputLeftRight - Unreachable, as in FoodInput.
unused_ClothingInputLeftRight:
        cmp     #$02
        bne     @skip1
        dec     cursor
        bpl     unused_ClothingMoveCursor
        lda     #$00
        sta     cursor
        beq     unused_ClothingMoveCursor
@skip1:
        cmp     #$01
        bne     unused_ClothingInputLeftRight_A986
        inc     cursor
        lda     cursor
        cmp     #$02
        bcc     unused_ClothingMoveCursor
        lda     #$01
        sta     cursor
        bne     unused_ClothingMoveCursor

; <<<< end of unused code
unused_ClothingInputLeftRight_A986:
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
        bne     unused_ClothingMoveCursor_A9DF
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
        jmp     unused_ClothingMoveCursor_A9DA

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_ClothingMoveCursor
unused_ClothingMoveCursor:
        ldy     cursor
        lda     TooMuchFoodNotice_tbl,y
        sta     obj0X

; <<<< end of unused code
unused_ClothingMoveCursor_A9DA:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_ClothingMoveCursor_A9DF:
        rts

; -----------------------------------------------------------------------------
; AmmoInput
AmmoInput:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     unused_AmmoMoveCursor_AA7F
@skip1:
        cmp     joyPrev
        beq     @skip2
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     unused_AmmoInputLeftRight_AA26
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     ConfirmAmmo
@skip2:
        jmp     unused_AmmoMoveCursor_AA7F

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_AmmoInputLeftRight - Unreachable, as in FoodInput.
unused_AmmoInputLeftRight:
        cmp     #$02
        bne     @skip1
        dec     cursor
        bpl     unused_AmmoMoveCursor
        lda     #$00
        sta     cursor
        beq     unused_AmmoMoveCursor
@skip1:
        cmp     #$01
        bne     unused_AmmoInputLeftRight_AA26
        inc     cursor
        lda     cursor
        cmp     #$02
        bcc     unused_AmmoMoveCursor
        lda     #$01
        sta     cursor
        bne     unused_AmmoMoveCursor

; <<<< end of unused code
unused_AmmoInputLeftRight_AA26:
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
        bne     unused_AmmoMoveCursor_AA7F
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
        jmp     unused_AmmoMoveCursor_AA7A

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_AmmoMoveCursor
unused_AmmoMoveCursor:
        ldy     cursor
        lda     TooMuchFoodNotice_tbl,y
        sta     obj0X

; <<<< end of unused code
unused_AmmoMoveCursor_AA7A:
        lda     #SND_CURSOR
        jsr     j_PlaySound
unused_AmmoMoveCursor_AA7F:
        rts

; -----------------------------------------------------------------------------
; PartsInput
PartsInput:
        ldx     cursor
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
        jsr     BuyParts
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
; OxenInputOrDemo
OxenInputOrDemo:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jsr     OxenDemoKeys
        jmp     @exit
@skip1:
        jsr     OxenInput
@exit:
        rts

; -----------------------------------------------------------------------------
; OxenInput
OxenInput:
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
        jsr     BuyOxen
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
        lda     #SND_CURSOR
        jsr     j_PlaySound
        ldx     menuIndex
        stx     obj0Frame
@exit:
        rts

StoreInput_tbl:
        .byte   ">FNV^f"

; -----------------------------------------------------------------------------
; StoreInputOrDemo - Try-Me mode buys 18 oxen and leaves.
StoreInputOrDemo:
        lda     demoMode
        beq     unused_StoreDemoCall_AB5A
        lda     #$12
        sta     oxen
        lda     #$10
        sta     joy
        lda     #$00
        sta     joyPrev
        jmp     unused_StoreDemoCall_AB5A

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_StoreDemoCall
unused_StoreDemoCall:
        jsr     unused_StoreDemoKeys
        jmp     unused_StoreDemoCall_AB5D

; <<<< end of unused code
unused_StoreDemoCall_AB5A:
        jsr     StoreInput
unused_StoreDemoCall_AB5D:
        rts

; -----------------------------------------------------------------------------
; StoreInput
StoreInput:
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
        jsr     StoreSelect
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
        lda     #SND_CURSOR
        jsr     j_PlaySound
        ldx     menuIndex
        lda     StoreInput_tbl,x
        sta     obj2Y
        inx
        stx     obj0Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyOxen - $20.00 each.
BuyOxen:
        lda     menuIndex
        bne     @skip1
        jsr     NeedOxenNotice
        jmp     @exit
@skip1:
        asl     a
        sta     oxen
        lda     bill
        sec
        sbc     billOxen
        sta     bill
        lda     bill1
        sbc     billOxenHi
        sta     bill1
        lda     bill2
        sbc     #$00
        sta     bill2
        lda     oxen
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     #$D0
        sta     mul16B
        lda     #$07
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     billOxen
        clc
        adc     bill
        sta     bill
        lda     mul40Res1
        sta     billOxenHi
        adc     bill1
        sta     bill1
        lda     #$00
        adc     bill2
        sta     bill2
        lda     #$0C
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; BuyClothing - $10.00 a set.
BuyClothing:
        lda     digit5
        asl     a
        sta     digit3
        asl     a
        asl     a
        clc
        adc     digit3
        adc     digit4
        sta     clothing
        lda     bill
        sec
        sbc     billClothes
        sta     bill
        lda     bill1
        sbc     billClothes1
        sta     bill1
        lda     bill2
        sbc     billClothes2
        sta     bill2
        lda     clothing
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
        sta     billClothes
        clc
        adc     bill
        sta     bill
        lda     mul40Res1
        sta     billClothes1
        adc     bill1
        sta     bill1
        lda     mul40Res2
        sta     billClothes2
        adc     bill2
        sta     bill2
        lda     #$00
        adc     bill3
        sta     bill3
        rts

; -----------------------------------------------------------------------------
; BuyAmmo - $2.00 a box of 20 bullets.
BuyAmmo:
        lda     digit4
        sta     ammoBoxes
        lda     digit5
        asl     a
        sta     digit3
        asl     a
        asl     a
        clc
        adc     digit3
        adc     ammoBoxes
        sta     ammoBoxes
        lda     bill
        sec
        sbc     billAmmo
        sta     bill
        lda     bill1
        sbc     billAmmoHi
        sta     bill1
        lda     bill2
        sbc     #$00
        sta     bill2
        lda     ammoBoxes
        sta     mul24A
        lda     #$00
        sta     mul24A1
        sta     mul24A2
        lda     #$C8
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     billAmmo
        clc
        adc     bill
        sta     bill
        lda     mul40Res1
        sta     billAmmoHi
        adc     bill1
        sta     bill1
        lda     #$00
        adc     bill2
        sta     bill2
        lda     ammoBoxes
        sta     mulA
        lda     #$14
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     bullets
        lda     mulResHi
        sta     bulletsHi
        rts

; -----------------------------------------------------------------------------
; BuyFood - 20 cents a pound.
BuyFood:
        lda     digit2
        sta     food
        lda     #$00
        sta     foodHi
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
        adc     food
        sta     food
        lda     mul40Res1
        adc     foodHi
        sta     foodHi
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
        adc     food
        sta     food
        lda     mul40Res1
        adc     foodHi
        sta     foodHi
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
        adc     food
        sta     food
        lda     mul40Res1
        adc     foodHi
        sta     foodHi
        lda     bill
        sec
        sbc     billFood
        sta     bill
        lda     bill1
        sbc     billFoodHi
        sta     bill1
        lda     bill2
        sbc     #$00
        sta     bill2
        lda     food
        sta     mul24A
        lda     foodHi
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     #$14
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     billFood
        clc
        adc     bill
        sta     bill
        lda     mul40Res1
        sta     billFoodHi
        adc     bill1
        sta     bill1
        lda     #$00
        adc     bill2
        sta     bill2
        rts

; -----------------------------------------------------------------------------
; ConfirmFood - Refuses more than 2000 pounds.
ConfirmFood:
        lda     digit5
        cmp     #$02
        bcc     @join2
        beq     @skip1
        jmp     @join1
@skip1:
        lda     digit4
        bne     @join1
        lda     digit3
        bne     @join1
        lda     digit2
        beq     @join2
@join1:
        jsr     TooMuchFoodNotice
        jmp     @exit
@join2:
        jsr     BuyFood
        lda     #$0C
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; ConfirmClothing
ConfirmClothing:
        jsr     BuyClothing
        lda     #$0C
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        rts

; -----------------------------------------------------------------------------
; ConfirmAmmo
ConfirmAmmo:
        jsr     BuyAmmo
        lda     #$0C
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        rts

; -----------------------------------------------------------------------------
; BuyParts - Wheels, axles, tongues at $10.00 each.
BuyParts:
        lda     digit5
        sta     wheels
        jsr     AskAxles
        jsr     AskTongues
        lda     bill
        sec
        sbc     billParts
        sta     bill
        lda     bill1
        sbc     billPartsHi
        sta     bill1
        lda     bill2
        sbc     #$00
        sta     bill2
        lda     wheels
        clc
        adc     axles
        adc     tongues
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
        sta     billParts
        clc
        adc     bill
        sta     bill
        lda     mul40Res1
        sta     billPartsHi
        adc     bill1
        sta     bill1
        lda     #$00
        adc     bill2
        sta     bill2
        lda     #$0C
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        rts

; -----------------------------------------------------------------------------
; AskAxles
AskAxles:
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$00
        sta     digit5
        sta     obj2Frame
        jsr     j_UpdateSprites
@loop1:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     digit5
        sta     axles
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
        bne     @loop1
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
        jsr     j_UpdateSprites
        lda     #SND_CURSOR
        jsr     j_PlaySound
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; AskTongues
AskTongues:
        inc     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        lda     #$00
        sta     digit5
        sta     obj2Frame
        jsr     j_UpdateSprites
@loop1:
        ldx     cursor
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @loop1
@skip1:
        cmp     joyPrev
        beq     @loop1
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @skip2
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     digit5
        sta     tongues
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
        bne     @loop1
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
        jsr     j_UpdateSprites
        lda     #SND_CURSOR
        jsr     j_PlaySound
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; NeedOxenNotice
NeedOxenNotice:
        ldx     #$03
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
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
        inc     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; TooMuchFoodNotice
TooMuchFoodNotice:
        lda     #$FF
        sta     objects
        sta     obj2Sprite
        sta     obj3Sprite
        sta     obj4Sprite
        sta     obj5Sprite
        jsr     j_UpdateSprites
        ldx     #$03
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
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
        ldx     #$01
        stx     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        ldx     #$00
        stx     digit5
        stx     digit4
        stx     digit3
        stx     digit2
        stx     obj2Frame
        stx     obj3Frame
        stx     obj4Frame
        stx     obj5Frame
        stx     objects
        inx
        stx     obj2Sprite
        stx     obj3Sprite
        stx     obj4Sprite
        stx     obj5Sprite
        stx     cursor
        lda     TooMuchFoodNotice_tbl,x
        sta     obj0X
        rts

StoreSelect_tbl:
        .byte   $0D, $0E, $0F, $10, $11, $12

; -----------------------------------------------------------------------------
; StoreSelect
StoreSelect:
        ldx     menuIndex
        lda     StoreSelect_tbl,x
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        rts

; -----------------------------------------------------------------------------
; Checkout - Take the bill off the cash, or refuse.
Checkout:
        lda     #$05
        sta     msgItem
        lda     #$00
        sta     canAfford
        lda     oxen
        beq     @skip2
        lda     cash
        sec
        sbc     bill
        sta     num32
        lda     cash1
        sbc     bill1
        sta     num32_1
        lda     cash2
        sbc     bill2
        sta     num32_2
        lda     cash3
        sbc     bill3
        sta     num32_3
        bcs     @skip1
        lda     #$08
        sta     msgItem
        jsr     DrawMessage
        lda     #$06
        sta     msgItem
        jsr     DrawMessage
        jsr     DrawCashAndBill
        jmp     @join1
@skip1:
        lda     num32
        sta     cash
        lda     num32_1
        sta     cash1
        lda     num32_2
        sta     cash2
        lda     num32_3
        sta     cash3
        jsr     ClearTileMap
        inc     msgItem
        jsr     DrawMessage
        inc     msgItem
        lda     #$FF
        sta     canAfford
        bne     @join1
@skip2:
        jsr     DrawMessage
        inc     msgItem
@join1:
        jsr     DrawMessage
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; CheckoutInput
CheckoutInput:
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
        lda     canAfford
        beq     @skip4
        jsr     StartJourney
        ldx     #$01
        stx     mode
        dex
        beq     @skip5
@skip4:
        lda     #MODE_SETUP
        sta     mode
        ldx     #$0C
@skip5:
        stx     submode
        inx
        stx     screenDone
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts_B12B
unused_rts_B12B:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; TitleObjects
TitleObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<TitleObjects_list
        sta     ptr0
        lda     #>TitleObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

TitleObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 180, 175
        object  SPR_POINTER, 0, 0, 12, 102

; -----------------------------------------------------------------------------
; ContinueYNObjects
ContinueYNObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<ContinueYNObjects_list
        sta     ptr0
        lda     #>ContinueYNObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

ContinueYNObjects_list:
        .byte   2
        object  SPR_CURSOR, 0, 0, 212, 202
        object  OBJ_OFF, 0, 0, 212, 200

TitleInput_tbl:
        .byte   $66, $76, $86, $96

; -----------------------------------------------------------------------------
; TitleInput
TitleInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        lda     #$00
        sta     submode
        lda     #MODE_TRAIL
        sta     mode
        sta     screenDone
        jmp     @exit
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
        bne     @skip3
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     TitleSelect
        jmp     @exit
@skip3:
        cmp     #KEY_DOWN
        bne     @skip4
        lda     #SND_CURSOR
        jsr     j_PlaySound
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip4:
        cmp     #KEY_UP
        bne     @exit
        lda     #SND_CURSOR
        jsr     j_PlaySound
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        ldx     menuIndex
        lda     TitleInput_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
@exit:
        rts

TitleSelect_tbl:
        .byte   $05, $01, $02

TitleSelect_tbl2:
        .byte   $FF, $01, $02, $05

; -----------------------------------------------------------------------------
; TitleSelect
TitleSelect:
        lda     hasSave
        beq     @skip1
        ldx     menuIndex
        lda     TitleSelect_tbl2,x
        cmp     #$FF
        bne     @skip2
        sta     screenDone
        jsr     LoadGame
        jmp     @exit
@skip1:
        ldx     menuIndex
        lda     TitleSelect_tbl,x
@skip2:
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

StartMonthSelect_tbl:
        .byte   $0A, $0A, $0A, $0A, $0A, $09

StartMonthSelect_tbl2:
        .byte   $01, $02, $02, $03, $03

; -----------------------------------------------------------------------------
; StartMonthSelect
StartMonthSelect:
        ldx     menuIndex
        lda     StartMonthSelect_tbl,x
        sta     submode
        cpx     #$05
        beq     @skip1
        lda     StartMonthSelect_tbl2,x
        sta     weather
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
        jsr     DayToMonth
@skip1:
        lda     #$FF
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        rts

; -----------------------------------------------------------------------------
; TrailIntroInput
TrailIntroInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
        lda     #SND_ENTER
        jsr     j_PlaySound
        inc     msgSub
        lda     msgSub
        cmp     #$05
        bcc     @skip2
        lda     #$00
        sta     submode
        sta     mode
        lda     #$FF
        sta     screenDone
        bne     @exit
@skip2:
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; ContinueYNInput
ContinueYNInput:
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
        lda     #$03
        sta     submode
        lda     #MODE_SETUP
        sta     mode
        lda     #$01
        bne     @skip3
@skip2:
        cmp     #KEY_N
        bne     @exit
        lda     #$00
        sta     submode
        sta     mode
        lda     #$02
@skip3:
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
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; LearnPointsInput1
LearnPointsInput1:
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
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; LearnPointsInput2
LearnPointsInput2:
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
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; LearnPointsInput3
LearnPointsInput3:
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
        lda     #$00
        sta     submode
        sta     mode
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; NameLeaderObjects
NameLeaderObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<NameLeaderObjects_list
        sta     ptr0
        lda     #>NameLeaderObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

NameLeaderObjects_list:
        .byte   2
        object  SPR_CURSOR, 0, 0, 120, 156
        object  OBJ_OFF, 0, 0, 32, 40

; -----------------------------------------------------------------------------
; ContinueGameObjects
ContinueGameObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<ContinueGameObjects_list
        sta     ptr0
        lda     #>ContinueGameObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

ContinueGameObjects_list:
        .byte   2
        object  SPR_CURSOR, 0, 0, 132, 106
        object  OBJ_OFF, 0, 0, 132, 102

; -----------------------------------------------------------------------------
; ContinueGameInput
ContinueGameInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        lda     #$40
        jmp     @join1
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        beq     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_Y
        bne     @join1
        jsr     TryLoadGame
        lda     #$01
        bne     @skip3
@join1:
        cmp     #KEY_N
        bne     @exit
        lda     #MODE_SETUP
        sta     mode
        lda     #$05
        sta     submode
        lda     #$02
@skip3:
        sta     obj1Frame
        lda     #$00
        sta     obj1Sprite
        jsr     j_UpdateSprites
        lda     #SND_ENTER
        jsr     j_PlaySound
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; OccupationObjects
OccupationObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<OccupationObjects_list
        sta     ptr0
        lda     #>OccupationObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

OccupationObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 170, 184
        object  SPR_POINTER, 0, 0, 12, 110

OccupationInput_tbl:
        .byte   $6E, $7E, $8E, $9E

; -----------------------------------------------------------------------------
; OccupationInput
OccupationInput:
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
        bne     @skip4
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     OccupationSelect
        jmp     @exit
@skip4:
        cmp     #KEY_DOWN
        bne     @skip5
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        beq     @join1
@skip5:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        lda     #SND_CURSOR
        jsr     j_PlaySound
        ldx     menuIndex
        lda     OccupationInput_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
@exit:
        rts

OccupationSelect_tbl:
        .byte   $06, $06, $06, $07

; -----------------------------------------------------------------------------
; OccupationSelect
OccupationSelect:
        ldx     menuIndex
        stx     occupation
        lda     OccupationSelect_tbl,x
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
        txa
        asl     a
        asl     a
        tax
        lda     StartCash,x
        sta     cash
        inx
        lda     StartCash,x
        sta     cash1
        inx
        lda     StartCash,x
        sta     cash2
        inx
        lda     StartCash,x
        sta     cash3
        rts

; -----------------------------------------------------------------------------
; OccupationHelpInput
OccupationHelpInput:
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
        lda     #$05
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; NameLeaderInput
NameLeaderInput:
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
        lda     #$13
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; StartMonthObjects
StartMonthObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<StartMonthObjects_list
        sta     ptr0
        lda     #>StartMonthObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

StartMonthObjects_list:
        .byte   2
        object  SPR_DIGIT, 0, 1, 172, 159
        object  SPR_POINTER, 0, 0, 20, 102

StartMonthInput_tbl:
        .byte   $66, $6E, $76, $7E, $86, $8E

; -----------------------------------------------------------------------------
; StartMonthInput
StartMonthInput:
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
        bne     @skip4
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     StartMonthSelect
        jmp     @exit
@skip4:
        cmp     #KEY_DOWN
        bne     @skip5
        inc     menuIndex
        lda     menuMax
        cmp     menuIndex
        bcs     @join1
        lda     #$00
        sta     menuIndex
        jmp     @join1
@skip5:
        cmp     #KEY_UP
        bne     @exit
        dec     menuIndex
        bpl     @join1
        lda     menuMax
        sta     menuIndex
@join1:
        lda     #SND_CURSOR
        jsr     j_PlaySound
        ldx     menuIndex
        lda     StartMonthInput_tbl,x
        sta     obj1Y
        inx
        stx     obj0Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; StartMonthHelpInput
StartMonthHelpInput:
        lda     joy
        bne     @skip1
        sta     joyPrev
        jmp     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     #$08
        sta     submode
        sta     screenDone
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; BeforeLeavingInput
BeforeLeavingInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip3
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        jmp     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        inc     msgSub
        lda     msgSub
        cmp     #KEY_LEFT
        bcc     @skip4
        lda     #MODE_SETUP
        sta     mode
        lda     #$0B
        sta     submode
        sta     screenDone
        bne     @exit
@skip4:
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; MattHelloInput
MattHelloInput:
        lda     demoMode
        beq     @skip1
        ldy     #$0A
        jsr     j_WaitFrames
        jmp     @skip3
@skip1:
        lda     joy
        bne     @skip2
        sta     joyPrev
        jmp     @exit
@skip2:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     @exit
@skip3:
        lda     #SND_ENTER
        jsr     j_PlaySound
        inc     menuIndex
        lda     menuIndex
        cmp     #KEY_LEFT
        bcc     @skip4
        jsr     ClearPurchases
        lda     #MODE_SETUP
        sta     mode
        lda     #$0C
        sta     submode
        sta     screenDone
        bne     @exit
@skip4:
        lda     #$00
        sta     msgSub
        lda     #$03
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawOccupationCash
DrawOccupationCash:
        lda     occupation
        clc
        adc     #$09
        sta     msgItem
        jsr     DrawMessage
        rts

; -----------------------------------------------------------------------------
; DrawStoreDate
DrawStoreDate:
        lda     #$D3
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; MattHelloObjects
MattHelloObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattHelloObjects_list
        sta     ptr0
        lda     #>MattHelloObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattHelloObjects_list:
        .byte   2
        object  OBJ_OFF, 0, 1, 170, 191
        object  SPR_MATT, 0, 0, 8, 64

; -----------------------------------------------------------------------------
; MattStoreObjects
MattStoreObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattStoreObjects_list
        sta     ptr0
        lda     #>MattStoreObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattStoreObjects_list:
        .byte   3
        object  SPR_DIGIT, 0, 1, 170, 191
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_POINTER, 0, 0, 60, 62

; -----------------------------------------------------------------------------
; MattOxenObjects
MattOxenObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattOxenObjects_list
        sta     ptr0
        lda     #>MattOxenObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattOxenObjects_list:
        .byte   3
        object  SPR_DIGIT, 0, 0, 114, 112
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_CURSOR, 0, 0, 114, 117

; -----------------------------------------------------------------------------
; MattFoodObjects
MattFoodObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattFoodObjects_list
        sta     ptr0
        lda     #>MattFoodObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattFoodObjects_list:
        .byte   6
        object  SPR_CURSOR, 0, 5, 132, 170
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_DIGIT, 0, 0, 132, 164
        object  SPR_DIGIT, 0, 0, 140, 164
        object  SPR_DIGIT, 0, 0, 148, 164
        object  SPR_DIGIT, 0, 0, 156, 164

; -----------------------------------------------------------------------------
; MattClothingObjects
MattClothingObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattClothingObjects_list
        sta     ptr0
        lda     #>MattClothingObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattClothingObjects_list:
        .byte   4
        object  SPR_CURSOR, 0, 3, 132, 154
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_DIGIT, 0, 0, 132, 148
        object  SPR_DIGIT, 0, 0, 140, 148

; -----------------------------------------------------------------------------
; MattAmmoObjects
MattAmmoObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattAmmoObjects_list
        sta     ptr0
        lda     #>MattAmmoObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattAmmoObjects_list:
        .byte   4
        object  SPR_CURSOR, 0, 3, 132, 138
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_DIGIT, 0, 0, 132, 132
        object  SPR_DIGIT, 0, 0, 140, 132

; -----------------------------------------------------------------------------
; MattPartsObjects
MattPartsObjects:
        lda     #$10
        sta     sprTileBase
        lda     #$00
        sta     sprTileBaseHi
        lda     #<MattPartsObjects_list
        sta     ptr0
        lda     #>MattPartsObjects_list
        sta     ptr0Hi
        ldx     #$00
        jsr     j_LoadObjects
        rts

MattPartsObjects_list:
        .byte   3
        object  SPR_CURSOR, 0, 0, 132, 154
        object  SPR_MATT, 0, 0, 8, 64
        object  SPR_DIGIT, 0, 0, 132, 148

; -----------------------------------------------------------------------------
; ClearPurchases
ClearPurchases:
        lda     #$00
        tay
@loop1:
        sta     oxen,y
        iny
        cpy     #$2A
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawBill
DrawBill:
        jsr     DrawBillOxen
        jsr     DrawBillFood
        jsr     DrawBillClothing
        jsr     DrawBillAmmo
        jsr     DrawBillParts
        jsr     DrawBillTotal
        rts

; -----------------------------------------------------------------------------
; DrawBillOxen
DrawBillOxen:
        lda     billOxen
        sta     num32
        lda     billOxenHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$1E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillFood
DrawBillFood:
        lda     billFood
        sta     num32
        lda     billFoodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$3E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillClothing
DrawBillClothing:
        lda     billClothes
        sta     num32
        lda     billClothes1
        sta     num32_1
        lda     billClothes2
        sta     num32_2
        lda     #$00
        sta     num32_3
        jsr     BinToDigits
        lda     #$5E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillAmmo
DrawBillAmmo:
        lda     billAmmo
        sta     num32
        lda     billAmmoHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$7E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillParts
DrawBillParts:
        lda     billParts
        sta     num32
        lda     billPartsHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$9E
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillTotal
DrawBillTotal:
        lda     bill
        sta     num32
        lda     bill1
        sta     num32_1
        lda     bill2
        sta     num32_2
        lda     bill3
        sta     num32_3
        jsr     BinToDigits
        lda     #$1E
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawBillSoFar
DrawBillSoFar:
        lda     bill
        sta     num32
        lda     bill1
        sta     num32_1
        lda     bill2
        sta     num32_2
        lda     bill3
        sta     num32_3
        jsr     BinToDigits
        lda     #$9E
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        jsr     DrawMoneyRight
        rts

; -----------------------------------------------------------------------------
; DrawCashAndBill
DrawCashAndBill:
        jsr     DrawCashHeld
        jsr     DrawBillDue
        rts

; -----------------------------------------------------------------------------
; DrawCashHeld
DrawCashHeld:
        lda     cash
        sta     num32
        lda     cash1
        sta     num32_1
        lda     cash2
        sta     num32_2
        lda     cash3
        sta     num32_3
        jsr     BinToDigits
        lda     #$D4
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawMoneyInline
        rts

; -----------------------------------------------------------------------------
; DrawBillDue
DrawBillDue:
        lda     bill
        sta     num32
        lda     bill1
        sta     num32_1
        lda     bill2
        sta     num32_2
        lda     bill3
        sta     num32_3
        jsr     BinToDigits
        lda     #$93
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        jsr     DrawMoneyInline
        rts

; -----------------------------------------------------------------------------
; DrawMoneyInline - Draw num32 cents as dollars inside a sentence.
DrawMoneyInline:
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
        jsr     DrawInlineL2
        jmp     @join2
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
        bcs     @skip1
        jsr     DrawInlineL3
        jmp     @join2
@skip1:
        lda     num32
        sec
        sbc     #$A0
        sta     cmp32
        lda     num32_1
        sbc     #$86
        sta     cmp32_1
        lda     num32_2
        sbc     #$01
        sta     cmp32_2
        bcs     @skip2
        jsr     DrawInlineL4
        jmp     @join2
@skip2:
        jsr     DrawInlineL5
@join2:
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
        rts

; -----------------------------------------------------------------------------
; DrawInlineL1
DrawInlineL1:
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
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        rts

; -----------------------------------------------------------------------------
; DrawInlineL2
DrawInlineL2:
        jsr     DrawInlineL1
        rts

; -----------------------------------------------------------------------------
; DrawInlineL3
DrawInlineL3:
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
        jsr     DrawInlineL2
        rts

; -----------------------------------------------------------------------------
; DrawInlineL4
DrawInlineL4:
        lda     digit4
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
        jsr     DrawInlineL3
        rts

; -----------------------------------------------------------------------------
; DrawInlineL5
DrawInlineL5:
        lda     digit5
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
        jsr     DrawInlineL4
        rts

; -----------------------------------------------------------------------------
; ClearPartyNames
ClearPartyNames:
        ldy     #$00
        lda     #$20
@loop1:
        sta     partyNames,y
        iny
        cpy     #$50
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; StartJourney - Set the opening trail state.
StartJourney:
        lda     #$2C
        sta     groundWater
        lda     #$01
        sta     groundWaterHi
        lda     #$05
        sta     partyCount
        lda     #$04
        sta     coldFactor
        lda     #$00
        sta     legIndex
        jsr     ClearGraveFlags
        jsr     StartLeg
        ldx     #$00
        stx     rations
        inx
        stx     pace
        rts

; -----------------------------------------------------------------------------
; BacklightHoldOff
BacklightHoldOff:
        lda     VT_GPIO_4144
        ora     #$01
        sta     VT_GPIO_4144
        lda     VT_GPIO_4147
        and     #$FE
        sta     VT_GPIO_4147
        rts

; -----------------------------------------------------------------------------
; BlankScreen0
BlankScreen0:
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_StoreSelectLater
unused_StoreSelectLater:
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #SND_ENTER
        jsr     j_PlaySound
        jsr     StoreSelect
        jsr     j_UpdateSprites
        rts

; -----------------------------------------------------------------------------
; unused_StoreDemoKeys - Scripted keys for the store in Try-Me mode.
unused_StoreDemoKeys:
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$00
        sta     demoStep
@loop1:
        ldx     demoStep
        lda     OxenDemoKeys_tbl,x
        sta     joy
        lda     #$00
        sta     joyPrev
        jsr     StoreInput
        jsr     j_UpdateSprites
        ldy     #$01
        jsr     j_WaitFrames
        inc     demoStep
        lda     demoStep
        cmp     #KEY_LEFT
        bcc     @loop1
        rts

; <<<< end of unused code

OxenDemoKeys_tbl:
        .byte   $08, $10

; -----------------------------------------------------------------------------
; OxenDemoKeys - Try-Me mode: play the scripted keys.
OxenDemoKeys:
        ldy     #$0F
        jsr     j_WaitFrames
        lda     #$00
        sta     demoStep
@loop1:
        ldx     demoStep
        lda     OxenDemoKeys_tbl,x
        sta     joy
        lda     #$00
        sta     joyPrev
        jsr     OxenInput
        jsr     j_UpdateSprites
        ldy     #$01
        jsr     j_WaitFrames
        inc     demoStep
        lda     demoStep
        cmp     #KEY_LEFT
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; LoadGrave - Read the tombstone from the EEPROM.
LoadGrave:
        lda     #$BF
        sta     eeAddr
        lda     #$00
        sta     eePage
        tay
@loop1:
        jsr     j_EepromRead
        lda     eeData
        sta     graveName,y
        inc     eeAddr
        iny
        cpy     #$0E
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; TryLoadGame - Load the save if its $AA/$55 mark is present.
TryLoadGame:
        lda     #$01
        sta     eePage
        lda     #$F0
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$AA
        bne     @join1
        lda     #$01
        sta     eePage
        lda     #$F1
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$55
        bne     @join1
        jsr     LoadGame
        jmp     @exit
@join1:
        lda     #$05
        sta     submode
        lda     #MODE_SETUP
        sta     mode
@exit:
        rts

; -----------------------------------------------------------------------------
; LoadGame - Read everything in SaveLayout from the EEPROM.
LoadGame:
        lda     #<SaveLayout
        sta     ptr0
        lda     #>SaveLayout
        sta     ptr0Hi
        lda     #$CD
        sta     eeAddr
        lda     #$00
        sta     eePage
@loop1:
        ldy     #$00
        lda     (ptr0),y
        sta     ptr1
        iny
        lda     (ptr0),y
        sta     ptr1Hi
        iny
        lda     (ptr0),y
        sta     tmpA
        ldy     #$00
@loop2:
        jsr     j_EepromRead
        lda     eeData
        sta     (ptr1),y
        inc     eeAddr
        bne     @skip1
        inc     eePage
@skip1:
        iny
        cpy     tmpA
        bcc     @loop2
        lda     ptr0
        clc
        adc     #$04
        sta     ptr0
        lda     ptr0Hi
        adc     #$00
        sta     ptr0Hi
        cmp     #$CF
        bcc     @loop1
        beq     @skip2
        bne     @exit
@skip2:
        lda     ptr0
        cmp     #$80
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckForSave
CheckForSave:
        lda     #$00
        sta     hasSave
        lda     #$01
        sta     eePage
        lda     #$F0
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$AA
        bne     @join1
        lda     #$01
        sta     eePage
        lda     #$F1
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$55
        beq     @skip1
        jsr     j_EepromFormat
        jmp     @join1
@skip1:
        sta     hasSave
        lda     #$01
        ldx     #$03
        bne     @skip2
@join1:
        lda     #$00
        ldx     #$02
@skip2:
        sta     msgItem
        stx     menuMax
        rts

; -----------------------------------------------------------------------------
; CheckEepromFormat - Format the chip if the $AA/$55 signature is missing.
CheckEepromFormat:
        lda     #$01
        sta     eePage
        lda     #$FE
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$AA
        bne     @skip1
        lda     #$01
        sta     eePage
        lda     #$FF
        sta     eeAddr
        jsr     j_EepromRead
        lda     eeData
        cmp     #$55
        beq     @exit
@skip1:
        jsr     j_EepromFormat
@exit:
        rts

; -----------------------------------------------------------------------------
; ClearGraveFlags
ClearGraveFlags:
        lda     #$00
        tay
@loop1:
        sta     graveHere,y
        iny
        cpy     #$14
        bcc     @loop1
        rts

; 844 bytes of $FF up to the end of the bank

.endscope
