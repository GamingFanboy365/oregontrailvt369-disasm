; =============================================================================
; Banks $3E-$3F: fixed code and tables, $C000-$FFFF
; =============================================================================

.segment "FIXED"

j_InitMemory:        jmp     InitMemory
j_ReadJoypad:        jmp     ReadJoypad
j_WaitFrame:         jmp     WaitFrame
j_WaitFrames:        jmp     WaitFrames
j_LoadScreen:        jmp     LoadScreen
j_LoadObjects:       jmp     LoadObjects
j_UpdateSprites:     jmp     UpdateSprites
j_DrawMetasprite:    jmp     DrawMetasprite
j_Random:            jmp     Random
j_unused_RandomByte: jmp     unused_RandomByte
j_Divide16:          jmp     Divide16
j_Divide8:           jmp     Divide8
j_Multiply8:         jmp     Multiply8
j_SetSpriteMode:     jmp     SetSpriteMode
j_DrawTileBlock:     jmp     DrawTileBlock
j_BoxOverlap16:      jmp     BoxOverlap16
j_BoxOverlap8:       jmp     BoxOverlap8
j_PointInBox8:       jmp     PointInBox8
j_Multiply24:        jmp     Multiply24
j_Divide32:          jmp     Divide32
j_LoadScreenPalettes: jmp     LoadScreenPalettes
j_LoadScreen2:       jmp     LoadScreen2
j_DrawTileBlockNoUpload: jmp     DrawTileBlockNoUpload
j_PlaySound:         jmp     PlaySound
j_CheckProtection:   jmp     CheckProtection
j_ClearSprites:      jmp     ClearSprites
j_SaveGame:          jmp     SaveGame
j_SaveTopTen:        jmp     SaveTopTen
j_EepromFormat:      jmp     EepromFormat
j_EepromRead:        jmp     EepromRead
j_EepromWrite:       jmp     EepromWrite

; -----------------------------------------------------------------------------
; InitMemory - Clear RAM, VRAM and palettes.
InitMemory:
        sei
        cld
        lda     #$00
        sta     PPUCTRL
        sta     PPUMASK
        sta     SND_CHN
        ldy     rng0
        ldx     #$00
@loop1:
        sta     r_2000,x
        sta     oam,x
        sta     oam2,x
        sta     bgPalBuf,x
        sta     bgPalBuf2,x
        sta     sprPalBuf,x
        sta     sprPalBuf2,x
        sta     tileMap,x
        sta     tileMap1,x
        sta     tileMap2,x
        sta     tileMap3,x
        sta     objects,x
        sta     objByte0,x
        sta     $0E00,x
        sta     $0F00,x
        sta     $1000,x
        sta     $1100,x
        sta     $1200,x
        sta     $1300,x
        sta     $1400,x
        sta     $1500,x
        sta     $1600,x
        sta     $1700,x
        sta     $1800,x
        sta     $1900,x
        sta     $1A00,x
        sta     $1B00,x
        sta     $1C00,x
        sta     $1D00,x
        sta     $1E00,x
        sta     $1F00,x
        inx
        bne     @loop1
@loop2:
        sta     $0100,x
        inx
        cpx     #$F0
        bcc     @loop2
        sty     rng0
        lda     #$00
        sta     OAMADDR
        lda     #$00
        sta     OAMADDR_HI
        ldx     #$02
        ldy     #$00
@loop3:
        sta     OAMDATA
        iny
        bne     @loop3
        dex
        bne     @loop3
        lda     #$20
        sta     PPUADDR
        lda     #$00
        sta     PPUADDR
        ldx     #$10
        ldy     #$00
@loop4:
        sta     PPUDATA
        iny
        bne     @loop4
        dex
        bne     @loop4
        lda     #$3C
        sta     PPUADDR
        lda     #$00
        sta     PPUADDR
        ldx     #$04
        ldy     #$00
@loop5:
        sta     PPUDATA
        iny
        bne     @loop5
        dex
        bne     @loop5
        lda     #$18
        sta     VT_4119
        lda     #$00
        sta     VT_MIRROR
        lda     #$03
        sta     VT_412D
        lda     #$00
        sta     PPUSCROLL
        sta     PPUSCROLL
        sta     PPUADDR
        sta     PPUADDR
        lda     #$80
        sta     PPUCTRL
        sta     r_2000
        rts

; -----------------------------------------------------------------------------
; ReadJoypad - Read both controllers through $4016/$4017.
ReadJoypad:
        lda     demoMode
        bne     @exit
        ldx     #$00
        inx
        stx     JOY1
        dex
        stx     JOY1
        ldx     #$08
@loop1:
        lda     JOY1
        lsr     a
        rol     joy
        lda     JOY2_FRAME
        lsr     a
        rol     joy2
        dex
        bne     @loop1
        jsr     ReadGpioKeys
@exit:
        rts

; -----------------------------------------------------------------------------
; ReadGpioKeys - Read the extra keys wired to GPIO (idle timer only).
ReadGpioKeys:
        lda     joy
        sta     keys
        lda     #$00
        sta     keysGpio
        lda     VT_GPIO_414F
        eor     #$FF
        and     #$40
        beq     @skip1
        lda     #$20
        sta     keysGpio
        jmp     @exit
@skip1:
        lda     VT_GPIO_414F
        eor     #$FF
        and     #$20
        beq     @skip2
        lda     #$80
        sta     keysGpio
        jmp     @exit
@skip2:
        lda     VT_41EB
        eor     #$FF
        and     #$80
        beq     @skip3
        lda     #$10
        sta     keysGpio
        jmp     @exit
@skip3:
        lda     VT_41EB
        eor     #$FF
        and     #$40
        beq     @skip4
        lda     #$40
        sta     keysGpio
        jmp     @exit
@skip4:
        lda     VT_4153
        eor     #$FF
        and     #$40
        beq     @exit
        lda     #$08
        sta     keysGpio
@exit:
        rts

; -----------------------------------------------------------------------------
; WaitFrame - Wait for the next NMI.
WaitFrame:
        lda     frame
@loop1:
        nop
        cmp     frame
        beq     @loop1
        rts

; -----------------------------------------------------------------------------
; WaitFrames - Wait Y frames.
WaitFrames:
        jsr     WaitFrame
        dey
        bne     WaitFrames
        rts

; -----------------------------------------------------------------------------
; LoadScreen - Load screen `screenId`: descriptor, tilemap, palettes, tile base.
LoadScreen:
        lda     #$00
        sta     screenDone
        lda     r_2000
        ora     #$80
        sta     PPUCTRL
        sta     r_2000
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        jsr     ReadScreenDesc
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        jsr     CopyMapToBuffer
        jsr     LoadBgPalette
        lda     sprPalPtr
        sta     palSrc
        lda     sprPalPtrHi
        sta     palSrcHi
        jsr     LoadSpritePalette
        jsr     ApplyScreenFlags
        lda     bgTileBase
        sta     VT_BGBASE_LO
        lda     bgTileBaseHi
        sta     VT_BGBASE_HI
        lda     #$00
        sta     PPUSCROLL
        sta     scrollX
        sta     PPUSCROLL
        sta     scrollY
        lda     #$00
        sta     scrollXHi
        sta     scrollYHi
        lda     scrollXHi
        and     #$01
        sta     tmp2F
        lda     scrollYHi
        and     #$01
        asl     a
        ora     tmp2F
        and     #$03
        ora     r_2000
        sta     PPUCTRL
        rts

; -----------------------------------------------------------------------------
; ReadScreenDesc - Fetch the 12-byte ScreenTable descriptor.
ReadScreenDesc:
        lda     screenId
        asl     a
        tax
        lda     ScreenTable,x
        sta     ptr0
        lda     ScreenTable+1,x
        sta     ptr0Hi
        ldy     #$00
        lda     (ptr0),y
        sta     mapSrc
        iny
        lda     (ptr0),y
        sta     mapSrcHi
        iny
        lda     (ptr0),y
        sta     bgTileBase
        iny
        lda     (ptr0),y
        sta     bgTileBaseHi
        iny
        lda     (ptr0),y
        sta     palSrc
        iny
        lda     (ptr0),y
        sta     palSrcHi
        iny
        lda     (ptr0),y
        sta     sprPalPtr
        iny
        lda     (ptr0),y
        sta     sprPalPtrHi
        iny
        iny
        lda     (ptr0),y
        sta     scrFlags0
        iny
        lda     (ptr0),y
        sta     rasterTable
        iny
        lda     (ptr0),y
        sta     rasterTableHi
        ldy     #$00
        lda     (rasterTable),y
        sta     objByte0
        iny
        lda     (rasterTable),y
        sta     objLoop
        lda     objByte0
        ora     objLoop
        cmp     #$FF
        beq     @skip1
        cli
        lda     #$01
        sta     rasterOn
        jmp     @skip2
@skip1:
        sei
        lda     #$00
        sta     rasterOn
@skip2:
        ldy     #$08
        lda     (ptr0),y
        sta     dataBank
        lda     dataBank
        sta     VT_PRG8000
        sta     bank8000
        rts

; -----------------------------------------------------------------------------
; CopyMapToBuffer - Copy the screen's nametable to tileMap ($2000).
CopyMapToBuffer:
        lda     #$00
        sta     vramAddr
        lda     #$20
        sta     vramAddrHi
CopyMapToBuffer_C2BF:
        lda     #<tileMap
        sta     copyDst
        lda     #>tileMap
        sta     copyDstHi
        ldx     #$00
        ldy     #$00
@loop1:
        lda     (mapSrc),y
        sta     (copyDst),y
        iny
        bne     @loop1
        inc     mapSrcHi
        inc     copyDstHi
        inx
        cpx     #$04
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; CopyMapToBuffer2 - Same, for the second nametable ($2400).
CopyMapToBuffer2:
        lda     #$00
        sta     vramAddr
        lda     #$24
        sta     vramAddrHi
        jmp     CopyMapToBuffer_C2BF

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts_C2E7
unused_rts_C2E7:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; LoadBgPalette - Copy the BG palette and have the NMI upload it.
LoadBgPalette:
        lda     #<bgPalBuf
        sta     ptr0
        lda     #>bgPalBuf
        sta     ptr0Hi
        lda     palSrc
        sta     ptr1
        lda     palSrcHi
        sta     ptr1Hi
        ldx     #$02
        ldy     #$00
@loop1:
        lda     (ptr1),y
        sta     (ptr0),y
        iny
        bne     @loop1
        inc     ptr1Hi
        inc     ptr0Hi
        dex
        bne     @loop1
        lda     nmiFlags
        ora     #$20
        sta     nmiFlags
@loop2:
        lda     nmiFlags
        and     #$20
        bne     @loop2
        rts

; -----------------------------------------------------------------------------
; LoadSpritePalette - Copy the sprite palette and have the NMI upload it.
LoadSpritePalette:
        lda     #<sprPalBuf
        sta     ptr0
        lda     #>sprPalBuf
        sta     ptr0Hi
        lda     palSrc
        sta     ptr1
        lda     palSrcHi
        sta     ptr1Hi
        ldx     #$02
        ldy     #$00
@loop1:
        lda     (ptr1),y
        sta     (ptr0),y
        iny
        bne     @loop1
        inc     ptr1Hi
        inc     ptr0Hi
        dex
        bne     @loop1
        lda     nmiFlags
        ora     #$10
        sta     nmiFlags
@loop2:
        lda     nmiFlags
        and     #$10
        bne     @loop2
        rts

; -----------------------------------------------------------------------------
; ApplyScreenFlags - Unpack the descriptor flags into PPU registers.
ApplyScreenFlags:
        lda     scrFlags0
        and     #$01
        sta     VT_2024
        sta     r_2024
        lda     scrFlags0
        lsr     a
        and     #$01
        ora     r_2010
        sta     VT_PPU_MODE
        sta     r_2010
        lda     scrFlags0
        lsr     a
        lsr     a
        and     #$0F
        ora     r_201C
        sta     r_201C
        sta     VT369_HIRES
        lda     scrFlags0
        rol     a
        rol     a
        and     #$01
        ora     r_2050
        sta     r_2050
        lda     scrFlags1
        and     #$03
        sta     VT_MIRROR
        sta     r_4106
        lda     scrFlags1
        lsr     a
        and     #$02
        ora     r_2050
        sta     r_2050
        sta     VT_2050
        rts

; -----------------------------------------------------------------------------
; LoadObjects - Load an object list (count, then 8 bytes each) from ptr0.
LoadObjects:
        txa
        pha
        jsr     ClearObjects
        lda     #<objects
        sta     ptr1
        lda     #>objects
        sta     ptr1Hi
        ldy     #$00
        sty     objLoop
        lda     (ptr0),y
        sta     objByte0
        jsr     IncPtr0
@loop1:
        ldy     #$00
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        iny
        lda     (ptr0),y
        sta     (ptr1),y
        jsr     Ptr0Add8
        jsr     Ptr1Add8
        inc     objLoop
        lda     objLoop
        cmp     objByte0
        bcc     @loop1
        lda     sprTileBase
        sta     VT_SPRBASE_LO
        lda     sprTileBaseHi
        sta     VT_SPRBASE_HI
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; ClearObjects - Mark all 30 objects free ($FF).
ClearObjects:
        txa
        pha
        lda     #<objects
        sta     ptr1
        lda     #>objects
        sta     ptr1Hi
        ldy     #$00
        sty     objIndex
@loop1:
        lda     #$FF
        sta     (ptr1),y
        jsr     Ptr1Add8
        inc     objIndex
        lda     objIndex
        cmp     #$1E
        bcc     @loop1
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; UpdateSprites - Rebuild OAM from the objects and wait for the upload.
UpdateSprites:
        jsr     GetSpriteCellSize
        jsr     DrawObjects
        jsr     HideUnusedSprites
        lda     nmiFlags
        ora     #$01
        sta     nmiFlags
@loop1:
        lda     nmiFlags
        and     #$01
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; GetSpriteCellSize - Cell size in pixels from spriteMode0/1.
GetSpriteCellSize:
        lda     spriteMode0
        and     #$40
        bne     @skip12
        lda     spriteMode1
        and     #$40
        bne     @skip5
        lda     spriteMode1
        and     #$80
        bne     @skip10
        lda     spriteMode1
        and     #$02
        bne     @skip1
        lda     #$08
        sta     cellH
        jmp     @skip2
@skip1:
        lda     #$10
        sta     cellH
@skip2:
        lda     spriteMode1
        and     #$01
        bne     @skip3
        lda     #$08
        sta     cellW
        jmp     @skip4
@skip3:
        lda     #$10
        sta     cellW
@skip4:
        jmp     @exit
@skip5:
        lda     spriteMode1
        and     #$10
        bne     @skip6
        lda     #$08
        sta     cellH
        jmp     @skip7
@skip6:
        lda     #$10
        sta     cellH
@skip7:
        lda     spriteMode1
        and     #$08
        bne     @skip8
        lda     #$08
        sta     cellW
        jmp     @skip9
@skip8:
        lda     #$10
        sta     cellW
@skip9:
        jmp     @exit
@skip10:
        lda     spriteMode1
        and     #$02
        bne     @skip11
        lda     #$08
        sta     cellW
        sta     cellH
        jmp     @exit
@skip11:
        lda     #$08
        sta     cellW
        lda     #$10
        sta     cellH
        jmp     @exit
@skip12:
        lda     spriteMode1
        and     #$02
        bne     @skip13
        lda     #$08
        sta     cellW
        sta     cellH
        jmp     @exit
@skip13:
        lda     #$08
        sta     cellW
        lda     #$10
        sta     cellH
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawObjects - Draw every active object.
DrawObjects:
        lda     #$00
        sta     oamPtr
        lda     #$02
        sta     oamPtrHi
        lda     #<objects
        sta     ptr0
        lda     #>objects
        sta     ptr0Hi
        lda     #$00
        sta     objIndex
@loop1:
        ldy     #$00
        lda     (ptr0),y
        cmp     #$FF
        beq     @skip1
        jsr     DrawObject
@skip1:
        jsr     Ptr0Add8
        inc     objIndex
        lda     objIndex
        cmp     #$1E
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawObject - Draw one object.
DrawObject:
        lda     (ptr0),y
        sta     objSprite
        iny
        lda     (ptr0),y
        sta     objAnim
        iny
        lda     (ptr0),y
        sta     objFrame
        iny
        lda     (ptr0),y
        sta     objUnk
        iny
        lda     (ptr0),y
        pha
        iny
        lda     (ptr0),y
        sec
        sbc     scrollX
        sta     objX
        pla
        sbc     scrollXHi
        sta     objXHi
        iny
        lda     (ptr0),y
        pha
        iny
        lda     (ptr0),y
        sec
        sbc     scrollY
        sta     objY
        pla
        sbc     scrollYHi
        sta     objYHi
        jsr     LookupMetasprite
        jsr     DrawMetasprite
        rts

; -----------------------------------------------------------------------------
; LookupMetasprite - Bank $38: set -> animation -> frame.
LookupMetasprite:
        lda     #$38
        sta     VT_PRG8000
        sta     bank8000
        lda     objSprite
        asl     a
        tay
        lda     Bank38::MetaspriteSets,y
        sta     ptr2
        lda     Bank38::MetaspriteSets+1,y
        sta     ptr2Hi
        lda     objAnim
        asl     a
        asl     a
        tay
        lda     (ptr2),y
        sta     ptr1
        iny
        lda     (ptr2),y
        sta     ptr1Hi
        iny
        lda     (ptr2),y
        sta     dataBank
        lda     #$38
        sta     VT_PRG8000
        sta     bank8000
        lda     objFrame
        asl     a
        asl     a
        clc
        adc     ptr1
        sta     ptr1
        lda     ptr1Hi
        adc     #$00
        sta     ptr1Hi
        ldy     #$00
        lda     (ptr1),y
        sta     ptr2
        iny
        lda     (ptr1),y
        sta     ptr2Hi
        iny
        lda     (ptr1),y
        sta     objAttr
        iny
        lda     (ptr1),y
        sta     objAttrHi
        rts

; -----------------------------------------------------------------------------
; DrawMetasprite - Draw a metasprite at objX,objY.
DrawMetasprite:
        ldy     #$00
        lda     (ptr2),y
        sta     sprCols
        iny
        lda     (ptr2),y
        sta     sprRows
        lda     ptr2
        clc
        adc     #$02
        sta     ptr2
        lda     ptr2Hi
        adc     #$00
        sta     ptr2Hi
        jsr     DrawMetaspriteCells
        jmp     unused_DrawMetaspriteFlipXY_C597

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_DrawMetaspriteFlipX
unused_DrawMetaspriteFlipX:
        jsr     unused_CellsFlipX
        jmp     unused_DrawMetaspriteFlipXY_C597

; -----------------------------------------------------------------------------
; unused_DrawMetaspriteFlipY
unused_DrawMetaspriteFlipY:
        jsr     unused_CellsFlipY
        jmp     unused_DrawMetaspriteFlipXY_C597

; -----------------------------------------------------------------------------
; unused_DrawMetaspriteFlipXY
unused_DrawMetaspriteFlipXY:
        jsr     unused_CellsFlipXY

; <<<< end of unused code
unused_DrawMetaspriteFlipXY_C597:
        rts

; -----------------------------------------------------------------------------
; DrawMetaspriteCells - Normal orientation.
DrawMetaspriteCells:
        ldy     #$00
        sty     sprDY
@loop1:
        lda     sprCols
        sta     sprColCnt
        lda     #$00
        sta     sprDX
@loop2:
        lda     (ptr2),y
        sta     sprTile
        iny
        lda     (ptr2),y
        sta     sprTileHi
        iny
        lda     sprTileHi
        ora     sprTile
        beq     @skip1
        lda     oamPtrHi
        cmp     #$04
        bcs     @exit
        jsr     EmitSprite
@skip1:
        lda     sprDX
        clc
        adc     cellW
        sta     sprDX
        dec     sprColCnt
        bne     @loop2
        lda     sprDY
        clc
        adc     cellH
        sta     sprDY
        dec     sprRows
        bne     @loop1
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_CellsFlipX - Walks the columns right to left.
unused_CellsFlipX:
        ldy     #$00
        sty     sprDY
@loop1:
        lda     sprCols
        sta     sprColCnt
        sta     mulA
        lda     cellW
        sta     mulB
        jsr     Multiply8
        lda     mulRes
        sec
        sbc     cellW
        sta     sprDX
@loop2:
        lda     (ptr2),y
        sta     sprTile
        iny
        lda     (ptr2),y
        sta     sprTileHi
        iny
        lda     sprTileHi
        ora     sprTile
        beq     @skip1
        lda     oamPtrHi
        cmp     #$04
        bcs     @exit
        jsr     EmitSprite
@skip1:
        lda     sprDX
        sec
        sbc     cellW
        sta     sprDX
        dec     sprColCnt
        bne     @loop2
        lda     sprDY
        clc
        adc     cellH
        sta     sprDY
        dec     sprRows
        bne     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; unused_CellsFlipY - Walks the rows bottom to top.
unused_CellsFlipY:
        lda     sprRows
        sta     mulA
        lda     cellH
        sta     mulB
        jsr     Multiply8
        lda     mulRes
        sec
        sbc     cellH
        sta     sprDY
        ldy     #$00
@loop1:
        lda     sprCols
        sta     sprColCnt
        lda     #$00
        sta     sprDX
@loop2:
        lda     (ptr2),y
        sta     sprTile
        iny
        lda     (ptr2),y
        sta     sprTileHi
        iny
        lda     sprTileHi
        ora     sprTile
        beq     @skip1
        lda     oamPtrHi
        cmp     #$04
        bcs     @exit
        jsr     EmitSprite
@skip1:
        lda     sprDX
        clc
        adc     cellW
        sta     sprDX
        dec     sprColCnt
        bne     @loop2
        lda     sprDY
        sec
        sbc     cellH
        sta     sprDY
        dec     sprRows
        bne     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; unused_CellsFlipXY - Both.
unused_CellsFlipXY:
        lda     sprRows
        sta     mulA
        lda     cellH
        sta     mulB
        jsr     Multiply8
        lda     mulRes
        sec
        sbc     cellH
        sta     sprDY
        ldy     #$00
@loop1:
        lda     sprCols
        sta     sprColCnt
        sta     mulA
        lda     cellW
        sta     mulB
        jsr     Multiply8
        lda     mulRes
        sec
        sbc     cellW
        sta     sprDX
@loop2:
        lda     (ptr2),y
        sta     sprTile
        iny
        lda     (ptr2),y
        sta     sprTileHi
        iny
        lda     sprTileHi
        ora     sprTile
        beq     @skip1
        lda     oamPtrHi
        cmp     #$04
        bcs     @exit
        jsr     EmitSprite
@skip1:
        lda     sprDX
        sec
        sbc     cellW
        sta     sprDX
        dec     sprColCnt
        bne     @loop2
        lda     sprDY
        sec
        sbc     cellH
        sta     sprDY
        dec     sprRows
        bne     @loop1
@exit:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; EmitSprite - Append one hardware sprite to OAM, clipped to the screen.
EmitSprite:
        tya
        pha
        lda     objX
        clc
        adc     sprDX
        sta     sprX
        lda     objXHi
        adc     #$00
        sta     sprXHi
        beq     @join1
        cmp     #$FF
        beq     @join1
        jmp     @join3
@join1:
        lda     sprXHi
        and     #$01
        sta     sprXHi
        lda     objY
        clc
        adc     sprDY
        sta     sprY
        lda     objYHi
        adc     #$00
        sta     sprYHi
        beq     @join2
        cmp     #$FF
        beq     @join2
        jmp     @join3
@join2:
        lda     sprYHi
        and     #$01
        sta     sprYHi
        ldy     #$00
        lda     sprY
        sta     (oamPtr),y
        iny
        lda     sprTile
        sta     (oamPtr),y
        iny
        lda     sprTileHi
        and     #$07
        asl     a
        asl     a
        sta     sprTileHi
        lda     sprYHi
        asl     a
        clc
        adc     sprXHi
        and     #$03
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        ora     objAttr
        ora     sprTileHi
        sta     (oamPtr),y
        iny
        lda     sprX
        sta     (oamPtr),y
        lda     oamPtr
        clc
        adc     #$04
        sta     oamPtr
        lda     oamPtrHi
        adc     #$00
        sta     oamPtrHi
@join3:
        pla
        tay
        rts

; -----------------------------------------------------------------------------
; HideUnusedSprites - Fill the rest of OAM with Y=$F8.
HideUnusedSprites:
        ldy     #$00
        lda     oamPtrHi
        cmp     #$04
        bcs     @exit
        lda     #$F8
        sta     (oamPtr),y
        iny
        lda     #$00
        sta     (oamPtr),y
        lda     oamPtr
        clc
        adc     #$04
        sta     oamPtr
        lda     oamPtrHi
        adc     #$00
        sta     oamPtrHi
        jmp     HideUnusedSprites
@exit:
        rts

; -----------------------------------------------------------------------------
; Random - Advance the random shift register (called every NMI).
Random:
        lda     rng0
        bne     @skip1
        lda     frame
        sta     rng0
@skip1:
        lda     rng0
        and     #$02
        sta     rngTmp
        lda     rng1
        and     #$02
        eor     rngTmp
        clc
        beq     @skip2
        sec
@skip2:
        ror     rng0
        ror     rng1
        ror     rng2
        ror     rng3
        ror     rng5
        ror     rng6
        ror     rng7
        ror     rng8
        ror     rng9
        ror     rng10
        ror     rng11
        ror     rng12
        ror     rng13
        ror     rng14
        ror     rng15
        ror     rng16
        ror     rng17
        ror     rng18
        ror     rng19
        ror     rng20
        ror     rng21
        ror     rng22
        ror     rng23
        ror     rng24
        ror     rng25
        ror     rng26
        ror     rng27
        rts

; -----------------------------------------------------------------------------
; unused_RandomByte - Mixes rng0 into itself; only reachable through the jump table.
unused_RandomByte:
        lda     rng0
        asl     a
        asl     a
        eor     rng0
        asl     a
        eor     rng0
        asl     a
        eor     rng0
        asl     a
        asl     a
        asl     a
        asl     a
        eor     rng0
        asl     a
        rol     rng0
        rts

; -----------------------------------------------------------------------------
; Divide16 - divNum / divDen, 16 bits.
Divide16:
        txa
        pha
        tya
        pha
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        lda     #$00
        sta     divRem
        sta     divRemHi
        ldx     #$10
@loop1:
        asl     divNum
        rol     divNumHi
        rol     divRem
        rol     divRemHi
        lda     divRem
        sec
        sbc     divDen
        tay
        lda     divRemHi
        sbc     divDenHi
        bcc     @skip1
        inc     divNum
        sta     divRemHi
        sty     divRem
@skip1:
        dex
        bne     @loop1
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; Divide8 - divNum / divDen, 8 bits.
Divide8:
        txa
        pha
        tya
        pha
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        lda     #$00
        sta     divRem
        ldx     #$08
@loop1:
        asl     divNum
        rol     divRem
        lda     divRem
        sec
        sbc     divDen
        bcc     @skip1
        inc     divNum
        sta     divRem
@skip1:
        dex
        bne     @loop1
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; Multiply8 - mulA * mulB.
Multiply8:
        lda     mulA
        bne     @skip1
@loop1:
        lda     #$00
        sta     mulRes
        sta     mulResHi
        beq     @exit
@skip1:
        lda     mulB
        beq     @loop1
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        cld
        lda     #$00
        sta     mul16BHi
        sta     mulRes
        sta     mulResHi
@loop2:
        lsr     mulA
        bcc     @skip2
        clc
        lda     mulB
        adc     mulRes
        sta     mulRes
        lda     mul16BHi
        adc     mulResHi
        sta     mulResHi
@skip2:
        asl     mulB
        rol     mul16BHi
        lda     mulA
        bne     @loop2
@exit:
        rts

; -----------------------------------------------------------------------------
; SetSpriteMode - Apply spriteMode0/1 to $2000/$2010/$201C/$201D.
SetSpriteMode:
        lda     r_2000
        and     #$DF
        sta     r_2000
        lda     spriteMode1
        asl     a
        asl     a
        asl     a
        asl     a
        and     #$20
        ora     r_2000
        sta     r_2000
        sta     PPUCTRL
        lda     r_2010
        and     #$FA
        sta     r_2010
        lda     spriteMode1
        and     #$05
        ora     r_2010
        sta     r_2010
        sta     VT_PPU_MODE
        lda     r_201C
        and     #$0F
        sta     r_201C
        lda     spriteMode1
        lsr     a
        lsr     a
        and     #$30
        ora     spriteMode0
        and     #$F0
        ora     r_201C
        sta     r_201C
        sta     VT369_HIRES
        lda     r_201D
        and     #$F0
        sta     r_201D
        lda     spriteMode1
        lsr     a
        lsr     a
        and     #$06
        ora     spriteMode0
        and     #$0F
        ora     r_201D
        sta     r_201D
        sta     VT369_SPRMODE
        rts

; -----------------------------------------------------------------------------
; DrawTileBlock - Draw the tile block at blkPtr to blkX,blkY and request an upload.
DrawTileBlock:
        ldy     #$00
        lda     (blkPtr),y
        sta     blkW
        iny
        lda     (blkPtr),y
        sta     blkH
        lda     blkPtr
        clc
        adc     #$02
        sta     blkPtr
        lda     blkPtrHi
        adc     #$00
        sta     blkPtrHi
        jsr     CopyTileBlock
        lda     #$00
        sta     vramAddr
        lda     #$20
        sta     vramAddrHi
        lda     #$04
        sta     mapRows
        rts

; -----------------------------------------------------------------------------
; CopyTileBlock - Copy blkW x blkH tiles into tileMap.
CopyTileBlock:
        lda     blkPtr
        pha
        lda     blkPtrHi
        pha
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
        lda     (blkPtr),y
        sta     (mapPtr),y
        iny
        cpy     blkW
        bcc     @loop2
        lda     blkPtr
        clc
        adc     blkW
        sta     blkPtr
        lda     blkPtrHi
        adc     #$00
        sta     blkPtrHi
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
        pla
        sta     blkPtrHi
        pla
        sta     blkPtr
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_SetBlockAttributes - Write a palette block into an NES attribute table.
unused_SetBlockAttributes:
        lda     blkPtr
        pha
        lda     blkPtrHi
        pha
        lsr     blkX
        lsr     blkY
        lsr     blkW
        lsr     blkH
        lda     blkY
        lsr     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #$C0
        sta     mapPtr
        lda     #$0B
        adc     #$00
        sta     mapPtrHi
        ldx     #$00
@loop1:
        lda     blkX
        pha
        lda     #$00
        sta     blkI
@loop2:
        jsr     unused_GetAttrBits
        jsr     unused_PutAttrBits
        inc     blkX
        inc     blkI
        lda     blkI
        cmp     blkW
        bcc     @loop2
        pla
        sta     blkX
        txa
        and     #$01
        beq     @join1
        lda     blkW
        lsr     a
        clc
        adc     blkPtr
        sta     blkPtr
        lda     blkPtrHi
        adc     #$00
        sta     blkPtrHi
        lda     blkX
        and     #$01
        beq     @join1
        lda     blkPtr
        clc
        adc     #$01
        sta     blkPtr
        lda     blkPtrHi
        adc     #$00
        sta     blkPtrHi
@join1:
        lda     blkY
        and     #$01
        beq     @skip1
        lda     mapPtr
        clc
        adc     #$08
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
@skip1:
        inc     blkY
        inx
        cpx     blkH
        bcs     @skip2
        jmp     @loop1
@skip2:
        pla
        sta     blkPtrHi
        pla
        sta     blkPtr
        rts

; -----------------------------------------------------------------------------
; unused_GetAttrBits
unused_GetAttrBits:
        lda     blkI
        lsr     a
        tay
        lda     blkI
        and     #$01
        beq     @skip2
        txa
        and     #$01
        beq     @skip1
        lda     (blkPtr),y
        and     #$C0
        clc
        rol     a
        rol     a
        rol     a
        sta     blkPal
        jmp     @exit
@skip1:
        lda     (blkPtr),y
        and     #$0C
        lsr     a
        lsr     a
        sta     blkPal
        jmp     @exit
@skip2:
        txa
        and     #$01
        beq     @skip3
        lda     (blkPtr),y
        and     #$30
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     blkPal
        jmp     @exit
@skip3:
        lda     (blkPtr),y
        and     #$03
        sta     blkPal
@exit:
        rts

; -----------------------------------------------------------------------------
; unused_PutAttrBits
unused_PutAttrBits:
        lda     blkX
        lsr     a
        tay
        lda     blkX
        and     #$01
        beq     @skip2
        lda     blkY
        and     #$01
        beq     @skip1
        clc
        ror     blkPal
        ror     blkPal
        ror     blkPal
        lda     (mapPtr),y
        and     #$3F
        ora     blkPal
        sta     (mapPtr),y
        jmp     @exit
@skip1:
        asl     blkPal
        asl     blkPal
        lda     (mapPtr),y
        and     #$F3
        ora     blkPal
        sta     (mapPtr),y
        jmp     @exit
@skip2:
        lda     blkY
        and     #$01
        beq     @skip3
        asl     blkPal
        asl     blkPal
        asl     blkPal
        asl     blkPal
        lda     (mapPtr),y
        and     #$CF
        ora     blkPal
        sta     (mapPtr),y
        jmp     @exit
@skip3:
        lda     (mapPtr),y
        and     #$FC
        ora     blkPal
        sta     (mapPtr),y
@exit:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; IncPtr0
IncPtr0:
        inc     ptr0
        bne     @exit
        inc     ptr0Hi
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_IncPtr1
unused_IncPtr1:
        inc     ptr1
        bne     @exit
        inc     ptr1Hi
@exit:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; Ptr0Add8
Ptr0Add8:
        lda     ptr0
        clc
        adc     #$08
        sta     ptr0
        lda     ptr0Hi
        adc     #$00
        sta     ptr0Hi
        rts

; -----------------------------------------------------------------------------
; Ptr1Add8
Ptr1Add8:
        lda     ptr1
        clc
        adc     #$08
        sta     ptr1
        lda     ptr1Hi
        adc     #$00
        sta     ptr1Hi
        rts

; -----------------------------------------------------------------------------
; BoxOverlap16 - hitResult = boxes A and B overlap (16-bit).
BoxOverlap16:
        lda     hitAx0Hi
        cmp     hitBx0Hi
        bcc     @skip1
        bne     @join1
        lda     hitAx0
        cmp     hitBx0
        bcs     @join1
@skip1:
        lda     hitAx1Hi
        cmp     hitBx0Hi
        bcc     @join4
        bne     @join2
        lda     hitAx1
        cmp     hitBx0
        bcc     @join4
        jmp     @join2
@join1:
        lda     hitAx0Hi
        cmp     hitBx1Hi
        bcc     @join2
        bne     @join4
        lda     hitAx0
        cmp     hitBx1
        bcc     @join2
        beq     @join2
        jmp     @join4
@join2:
        lda     hitAy0Hi
        cmp     hitBy0Hi
        bcc     @skip2
        bne     @join3
        lda     hitAy0
        cmp     hitBy0
        bcs     @join3
@skip2:
        lda     hitAy1Hi
        cmp     hitBy0Hi
        bcc     @join4
        bne     @join5
        lda     hitAy1
        cmp     hitBy0
        bcc     @join4
        jmp     @join5
@join3:
        lda     hitAy0Hi
        cmp     hitBy1Hi
        bcc     @join5
        bne     @join4
        lda     hitAy0
        cmp     hitBy1
        bcc     @join5
        beq     @join5
@join4:
        lda     #$00
        sta     hitResult
        jmp     @exit
@join5:
        lda     #$FF
        sta     hitResult
@exit:
        rts

; -----------------------------------------------------------------------------
; BoxOverlap8 - hitResult = boxes A and B overlap (8-bit).
BoxOverlap8:
        lda     hitAx0
        cmp     hitBx0
        bcs     @skip1
        lda     hitAx1
        cmp     hitBx0
        bcc     @join2
        jmp     @join1
@skip1:
        lda     hitAx0
        cmp     hitBx1
        bcc     @join1
        beq     @join1
        jmp     @join2
@join1:
        lda     hitAy0
        cmp     hitBy0
        bcs     @skip2
        lda     hitAy1
        cmp     hitBy0
        bcc     @join2
        jmp     @join3
@skip2:
        lda     hitAy0
        cmp     hitBy1
        bcc     @join3
        beq     @join3
@join2:
        lda     #$00
        sta     hitResult
        jmp     @exit
@join3:
        lda     #$FF
        sta     hitResult
@exit:
        rts

; -----------------------------------------------------------------------------
; PointInBox8 - hitResult = point A is inside box B.
PointInBox8:
        lda     hitAx0
        cmp     hitBx0
        bcc     @join2
        lda     hitAx0
        cmp     hitBx1
        bcc     @join1
        beq     @join1
        jmp     @join2
@join1:
        lda     hitAy0
        cmp     hitBy0
        bcc     @join2
        lda     hitAy0
        cmp     hitBy1
        bcc     @join3
        beq     @join3
@join2:
        lda     #$00
        sta     hitResult
        jmp     @exit
@join3:
        lda     #$FF
        sta     hitResult
@exit:
        rts

; -----------------------------------------------------------------------------
; Multiply24 - mul24A * mul16B.
Multiply24:
        lda     mul24A
        bne     @join1
        lda     mul24A1
        bne     @join1
@loop1:
        lda     #$00
        sta     mul40Res
        sta     mul40Res1
        sta     mul40Res2
        sta     mul40Res3
        sta     mul40Res4
        beq     @exit
@join1:
        lda     mul16B
        bne     @skip1
        lda     mul16BHi
        beq     @loop1
@skip1:
        txa
        pha
        tya
        pha
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        lda     #$00
        sta     mul40Res2
        sta     mul40Res3
        sta     mul40Res4
        ldx     #$18
@loop2:
        lsr     mul24A2
        ror     mul24A1
        ror     mul24A
        bcc     @skip2
        lda     mul40Res3
        clc
        adc     mul16B
        sta     mul40Res3
        lda     mul40Res4
        adc     mul16BHi
@skip2:
        lsr     a
        sta     mul40Res4
        ror     mul40Res3
        ror     mul40Res2
        ror     mul40Res1
        ror     mul40Res
        dex
        bne     @loop2
        pla
        tay
        pla
        tax
@exit:
        rts

; -----------------------------------------------------------------------------
; Divide32 - div32Num / div32Den.
Divide32:
        txa
        pha
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        lda     #$00
        sta     div32Rem
        sta     div32Rem1
        sta     div32Rem2
        sta     div32Rem3
        ldx     #$20
@loop1:
        asl     div32Num
        rol     div32Num1
        rol     div32Num2
        rol     div32Num3
        rol     div32Rem
        rol     div32Rem1
        rol     div32Rem2
        rol     div32Rem3
        lda     div32Rem
        sec
        sbc     div32Den
        sta     div32Tmp
        lda     div32Rem1
        sbc     div32Den1
        sta     div32Tmp1
        lda     div32Rem2
        sbc     div32Den2
        sta     div32Tmp2
        lda     div32Rem3
        sbc     div32Den3
        sta     div32Tmp3
        bcc     @skip1
        inc     div32Num
        lda     div32Tmp
        sta     div32Rem
        lda     div32Tmp1
        sta     div32Rem1
        lda     div32Tmp2
        sta     div32Rem2
        lda     div32Tmp3
        sta     div32Rem3
@skip1:
        dex
        bne     @loop1
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; LoadScreenPalettes - LoadScreen without touching the tilemap.
LoadScreenPalettes:
        lda     #$00
        sta     screenDone
        lda     r_2000
        ora     #$80
        sta     PPUCTRL
        sta     r_2000
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        jsr     ReadScreenDesc
        jsr     LoadBgPalette
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        lda     sprPalPtr
        sta     palSrc
        lda     sprPalPtrHi
        sta     palSrcHi
        jsr     LoadSpritePalette
        jsr     ApplyScreenFlags
        lda     bgTileBase
        sta     VT_BGBASE_LO
        lda     bgTileBaseHi
        sta     VT_BGBASE_HI
        lda     #$00
        sta     PPUSCROLL
        sta     scrollX
        sta     PPUSCROLL
        sta     scrollY
        lda     #$00
        sta     scrollXHi
        sta     scrollYHi
        lda     scrollXHi
        and     #$01
        sta     tmp2F
        lda     scrollYHi
        and     #$01
        asl     a
        ora     tmp2F
        and     #$03
        ora     r_2000
        sta     PPUCTRL
        rts

; -----------------------------------------------------------------------------
; LoadScreen2 - LoadScreen into the second nametable ($2400).
LoadScreen2:
        lda     #$00
        sta     screenDone
        lda     r_2000
        ora     #$80
        sta     PPUCTRL
        sta     r_2000
        lda     r_2001
        and     #$06
        sta     PPUMASK
        sta     r_2001
        jsr     ReadScreenDesc
        jsr     CopyMapToBuffer2
        jsr     LoadBgPalette
        lda     sprPalPtr
        sta     palSrc
        lda     sprPalPtrHi
        sta     palSrcHi
        jsr     LoadSpritePalette
        lda     #$00
        sta     secRetry
        lda     frame
        sta     secChallenge
        jsr     j_CheckProtection
        jsr     ApplyScreenFlags
        lda     bgTileBase
        sta     VT_BGBASE_LO
        lda     bgTileBaseHi
        sta     VT_BGBASE_HI
        lda     #$00
        sta     PPUSCROLL
        sta     scrollX
        sta     PPUSCROLL
        sta     scrollY
        lda     #$00
        sta     scrollXHi
        sta     scrollYHi
        lda     scrollXHi
        and     #$01
        sta     tmp2F
        lda     scrollYHi
        and     #$01
        asl     a
        ora     tmp2F
        and     #$03
        ora     r_2000
        sta     PPUCTRL
        rts

; -----------------------------------------------------------------------------
; DrawTileBlockNoUpload - DrawTileBlock without the upload request.
DrawTileBlockNoUpload:
        ldy     #$00
        lda     (blkPtr),y
        sta     blkW
        iny
        lda     (blkPtr),y
        sta     blkH
        lda     blkPtr
        clc
        adc     #$02
        sta     blkPtr
        lda     blkPtrHi
        adc     #$00
        sta     blkPtrHi
        jsr     CopyTileBlock
        rts

; -----------------------------------------------------------------------------
; ClearSprites - Empty OAM and wait for the upload.
ClearSprites:
        lda     #$00
        sta     oamPtr
        lda     #$02
        sta     oamPtrHi
        jsr     HideUnusedSprites
        lda     nmiFlags
        ora     #$01
        sta     nmiFlags
@loop1:
        lda     nmiFlags
        and     #$01
        bne     @loop1
        rts
        ; no reference found
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $5D, $0E, $01, $00, $9F, $0D, $A0, $00, $3F, $0E, $14, $00, $53
        .byte   $0E, $0A, $00, $4A, $0F, $0A, $00, $54, $0F, $01, $00, $55, $0F, $01, $00, $56
        .byte   $0F, $01, $00, $57, $0F, $01, $00

; Everything stored in the EEPROM: address, length
SaveLayout:
        .word   cash, 4
        .word   partyNames, 80
        .word   sickDays, 5
        .word   hurtDays, 5
        .word   nameLen, 5
        .word   graveHere, 20
        .word   bill, 4
        .word   billClothes, 4
        .word   trailMsgPtr, 2
        .word   arriveMsgPtr, 2
        .word   dayOfYear, 2
        .word   yearLo, 2
        .word   oxen, 2
        .word   clothing, 2
        .word   bullets, 2
        .word   wheels, 2
        .word   axles, 2
        .word   tongues, 2
        .word   food, 2
        .word   milesTotal, 2
        .word   rainToday, 2
        .word   snowToday, 2
        .word   groundWater, 2
        .word   snowPrev, 2
        .word   snowDepth, 2
        .word   billOxen, 2
        .word   billFood, 2
        .word   billAmmo, 2
        .word   billParts, 2
        .word   score, 2
        .word   mode, 1
        .word   submode, 1
        .word   occupation, 1
        .word   ammoBoxes, 1
        .word   landmark, 1
        .word   nextLandmark, 1
        .word   talkIndex, 1
        .word   legMiles, 1
        .word   legLength, 1
        .word   milesLeft, 1
        .word   coldFactor, 1
        .word   baseSpeed, 1
        .word   noTopTen, 1
        .word   savedMode, 1
        .word   savedSubmode, 1
        .word   atLandmark, 1
        .word   brokenPart, 1
        .word   travelState, 1
        .word   billAmmoHi+1, 1
        .word   billAmmoHi+2, 1
        .word   billAmmoHi+3, 1
        .word   pace, 1
        .word   rations, 1
        .word   partyCount, 1
        .word   terrain, 1
        .word   canAfford, 1
        .word   healthPoints, 1
        .word   weather, 1
        .word   hasWater, 1
        .word   healthClass, 1
        .word   ferryDays, 1
        .word   rating, 1
        .word   legIndex, 1
        .word   hungryDays, 1
        .word   evFreeFood, 1
        .word   evStorm, 1
        .word   evBlizzard, 1
        .word   evFog, 1
        .word   evHail, 1
        .word   evOx, 2
        .word   evLimb, 2
        .word   evSnake, 2
        .word   evLoseTrail, 2
        .word   evWrongTrail, 2
        .word   evRough, 2
        .word   evImpassable, 2
        .word   evFruit, 2
        .word   evFire, 2
        .word   evLost, 2
        .word   evStray, 2
        .word   evFind, 2
        .word   evThief, 2
        .word   evLittleWater, 1
        .word   evBadWater, 1
        .word   evLittleGrass, 1
        .word   veryPoorDays, 1
        .word   evBroken, 1

AilmentText:
        .byte   " has exhaustion."
        .byte   " has typhoid.   "
        .byte   " has cholera.   "
        .byte   " has measles.   "
        .byte   " has dysentery. "
        .byte   " has fever.     "
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

DigitGlyphs:
        .word   GlyphTiles, GlyphTiles+1, GlyphTiles+2, GlyphTiles+3, GlyphTiles+4
        .word   GlyphTiles+5, GlyphTiles+6, GlyphTiles+7, GlyphTiles+8, GlyphTiles+9

; Character, address of its tile number
FontMap:
        .word   $20, EraseLetter_tbl
        .word   '0', GlyphTiles
        .word   '1', GlyphTiles+1
        .word   '2', GlyphTiles+2
        .word   '3', GlyphTiles+3
        .word   '4', GlyphTiles+4
        .word   '5', GlyphTiles+5
        .word   '6', GlyphTiles+6
        .word   '7', GlyphTiles+7
        .word   '8', GlyphTiles+8
        .word   '9', GlyphTiles+9

FontMapLetters:
        .word   'A', GlyphTiles+36
        .word   'B', GlyphTiles+37
        .word   'C', GlyphTiles+38
        .word   'D', GlyphTiles+39
        .word   'E', GlyphTiles+40
        .word   'F', GlyphTiles+41
        .word   'G', GlyphTiles+42
        .word   'H', GlyphTiles+43
        .word   'I', GlyphTiles+44
        .word   'J', GlyphTiles+45
        .word   'K', GlyphTiles+46
        .word   'L', GlyphTiles+47
        .word   'M', GlyphTiles+48
        .word   'N', GlyphTiles+49
        .word   'O', GlyphTiles+50
        .word   'P', GlyphTiles+51
        .word   'Q', GlyphTiles+52
        .word   'R', GlyphTiles+53
        .word   'S', GlyphTiles+54
        .word   'T', GlyphTiles+55
        .word   'U', GlyphTiles+56
        .word   'V', GlyphTiles+57
        .word   'W', GlyphTiles+58
        .word   'X', GlyphTiles+59
        .word   'Y', GlyphTiles+60
        .word   'Z', GlyphTiles+61
        .word   'a', GlyphTiles+10
        .word   'b', GlyphTiles+11
        .word   'c', GlyphTiles+12
        .word   'd', GlyphTiles+13
        .word   'e', GlyphTiles+14
        .word   'f', GlyphTiles+15
        .word   'g', GlyphTiles+16
        .word   'h', GlyphTiles+17
        .word   'i', GlyphTiles+18
        .word   'j', GlyphTiles+19
        .word   'k', GlyphTiles+20
        .word   'l', GlyphTiles+21
        .word   'm', GlyphTiles+22
        .word   'n', GlyphTiles+23
        .word   'o', GlyphTiles+24
        .word   'p', GlyphTiles+25
        .word   'q', GlyphTiles+26
        .word   'r', GlyphTiles+27
        .word   's', GlyphTiles+28
        .word   't', GlyphTiles+29
        .word   'u', GlyphTiles+30
        .word   'v', GlyphTiles+31
        .word   'w', GlyphTiles+32
        .word   'x', GlyphTiles+33
        .word   'y', GlyphTiles+34
        .word   'z', GlyphTiles+35
        .word   ',', GlyphTiles+62
        .word   '_', GlyphTiles+63
        .word   '$', DrawMoneyRight_tbl
        .word   ':', DrawMoneyRight_tbl+1
        .word   '.', DrawMoneyInline_tbl
        .word   '?', DrawMoneyInline_tbl+1
        .word   '-', DrawMoneyInline_tbl+2
        .word   $22, DrawMoneyInline_tbl+3
        .word   $27, DrawMoneyInline_tbl+4
        .word   '<', EraseLetter_tbl+1
        .word   '>', EraseLetter_tbl+2
        .word   '/', EraseLetter_tbl+3
        .word   '(', EraseLetter_tbl+4
        .word   ')', EraseLetter_tbl+5
        .word   '!', EraseLetter_tbl+6
        .word   ';', DrawMessage_tbl+7
        .word   '~', DrawMoneyInline_tbl+3
        .word   $80, $0080

DigitGlyphsAlt:
        .word   EraseLetter_tbl+7, EraseLetter_tbl+8, EraseLetter_tbl+9, EraseLetter_tbl+10, EraseLetter_tbl+11
        .word   EraseLetter_tbl+12, EraseLetter_tbl+13, EraseLetter_tbl+14, EraseLetter_tbl+15, EraseLetter_tbl+16

; Second character set (white on the dark panels)
FontMapAlt:
        .word   $20, DrawMessage_tbl
        .word   '0', EraseLetter_tbl+7
        .word   '1', EraseLetter_tbl+8
        .word   '2', EraseLetter_tbl+9
        .word   '3', EraseLetter_tbl+10
        .word   '4', EraseLetter_tbl+11
        .word   '5', EraseLetter_tbl+12
        .word   '6', EraseLetter_tbl+13
        .word   '7', EraseLetter_tbl+14
        .word   '8', EraseLetter_tbl+15
        .word   '9', EraseLetter_tbl+16
        .word   'a', EraseLetter_tbl+17
        .word   'b', EraseLetter_tbl+18
        .word   'c', EraseLetter_tbl+19
        .word   'd', EraseLetter_tbl+20
        .word   'e', EraseLetter_tbl+21
        .word   'f', EraseLetter_tbl+22
        .word   'g', EraseLetter_tbl+23
        .word   'h', EraseLetter_tbl+24
        .word   'i', EraseLetter_tbl+25
        .word   'j', EraseLetter_tbl+26
        .word   'k', EraseLetter_tbl+27
        .word   'l', EraseLetter_tbl+28
        .word   'm', EraseLetter_tbl+29
        .word   'n', EraseLetter_tbl+30
        .word   'o', EraseLetter_tbl+31
        .word   'p', EraseLetter_tbl+32
        .word   'q', EraseLetter_tbl+33
        .word   'r', EraseLetter_tbl+34
        .word   's', EraseLetter_tbl+35
        .word   't', EraseLetter_tbl+36
        .word   'u', EraseLetter_tbl+37
        .word   'v', EraseLetter_tbl+38
        .word   'w', EraseLetter_tbl+39
        .word   'x', EraseLetter_tbl+40
        .word   'y', EraseLetter_tbl+41
        .word   'z', EraseLetter_tbl+42
        .word   'A', EraseLetter_tbl+43
        .word   'B', EraseLetter_tbl+44
        .word   'C', EraseLetter_tbl+45
        .word   'D', EraseLetter_tbl+46
        .word   'E', EraseLetter_tbl+47
        .word   'F', EraseLetter_tbl+48
        .word   'G', EraseLetter_tbl+49
        .word   'H', EraseLetter_tbl+50
        .word   'I', EraseLetter_tbl+51
        .word   'J', EraseLetter_tbl+52
        .word   'K', EraseLetter_tbl+53
        .word   'L', EraseLetter_tbl+54
        .word   'M', EraseLetter_tbl+55
        .word   'N', EraseLetter_tbl+56
        .word   'O', EraseLetter_tbl+57
        .word   'P', EraseLetter_tbl+58
        .word   'Q', EraseLetter_tbl+59
        .word   'R', EraseLetter_tbl+60
        .word   'S', EraseLetter_tbl+61
        .word   'T', EraseLetter_tbl+62
        .word   'U', EraseLetter_tbl+63
        .word   'V', EraseLetter_tbl+64
        .word   'W', EraseLetter_tbl+65
        .word   'X', EraseLetter_tbl+66
        .word   'Y', EraseLetter_tbl+67
        .word   'Z', EraseLetter_tbl+68
        .word   ',', EraseLetter_tbl+69
        .word   '_', EraseLetter_tbl+70
        .word   '$', EraseLetter_tbl+71
        .word   ':', EraseLetter_tbl+72
        .word   '.', EraseLetter_tbl+73
        .word   '?', EraseLetter_tbl+74
        .word   '-', EraseLetter_tbl+75
        .word   $22, EraseLetter_tbl+76
        .word   $27, EraseLetter_tbl+77
        .word   '<', DrawMessage_tbl+1
        .word   '>', DrawMessage_tbl+2
        .word   '/', DrawMessage_tbl+3
        .word   '(', DrawMessage_tbl+4
        .word   ')', DrawMessage_tbl+5
        .word   '!', DrawMessage_tbl+6
        .word   ';', DrawMessage_tbl+8
        .word   $80, $0080
        .byte   $00

; Tile numbers of the characters
GlyphTiles:
        .byte   $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0E, $0F, $12, $13, $16
        .byte   $17, $1A, $1B, $1E, $1F, $22, $23, $26, $27, $2A, $2B, $2E, $2F, $32, $33, $36
        .byte   $37, $3A, $3B, $3E, $0D, $10, $11, $14, $15, $18, $19, $1C, $1D, $20, $21, $24
        .byte   $25, $28, $29, $2C, $2D, $30, $31, $34, $35, $38, $39, $3C, $3D, $3F, $40, $41

DrawMoneyRight_tbl:
        .byte   $42, $43

DrawMoneyInline_tbl:
        .byte   $44, $45, $46, $47, $48

EraseLetter_tbl:
        .byte   $01, $49, $4A, $4B, $4C, $4D, $4E, $4F, $51, $52, $55, $56, $59, $5A, $5D, $5E
        .byte   $61, $50, $53, $54, $57, $58, $5B, $5C, $5F, $60, $63, $64, $65, $66, $67, $68
        .byte   $69, $6A, $6B, $6C, $6D, $6E, $6F, $70, $71, $72, $73, $74, $76, $77, $7A, $7B
        .byte   $7E, $7F, $82, $83, $86, $87, $8A, $8B, $8E, $8F, $92, $93, $94, $95, $96, $97
        .byte   $98, $99, $9A, $9B, $9C, $75, $78, $79, $7C, $7D, $80, $81, $84, $85

DrawMessage_tbl:
        .byte   $62, $88, $89, $8C, $8D, $90, $91, $9D, $9E

; The trail as a graph: from, to, miles, 0, text while travelling, text on arrival (bank $2E)
TrailLegs:
        .byte   0, 1, 102, 0
        .word   $86F0, $8C14
        .byte   1, 2, 83, 1
        .word   $8744, $8C68
        .byte   2, 3, 119, 2
        .word   $8798, $8CBC
        .byte   3, 4, 250, 3
        .word   $87EC, $8D10
        .byte   4, 5, 86, 4
        .word   $8824, $8D64
        .byte   5, 6, 190, 5
        .word   $885C, $8DB8
        .byte   6, 7, 102, 6
        .word   $8894, $8E0C
        .byte   7, 8, 57, 7
        .word   $88CC, $8E60
        .byte   7, 9, 125, 9
        .word   $8974, $8F5C
        .byte   8, 10, 144, 8
        .word   $8920, $8F08
        .byte   9, 10, 162, 10
        .word   $89AC, $8F08
        .byte   10, 11, 57, 11
        .word   $89E4, $8FB0
        .byte   11, 12, 182, 12
        .word   $8A1C, $9004
        .byte   12, 13, 114, 13
        .word   $8A70, $9058
        .byte   13, 14, 160, 14
        .word   $8AC4, $90AC
        .byte   14, 15, 55, 15
        .word   $8AFC, $9154
        .byte   14, 16, 125, 17
        .word   $8B88, $91A8
        .byte   15, 16, 120, 16
        .word   $8B50, $91A8
        .byte   16, 19, 100, 18
        .word   $8BC0, $91A8
        .byte   16, 18, 0, 18
        .word   $8BC0, $91A8
        .byte   $E2, $1D, $3E, $16, $2A, $10, $81, $0B, $04, $08, $79, $05, $A9, $03, $67, $02
        .byte   $8C, $01, $FA, $00, $00, $01, $02

RatingNames:
        .word   RatingName0, RatingName1, RatingName2

RatingName0:
        .byte   "Greenhorn  "

RatingName1:
        .byte   "Adventurer "

RatingName2:
        .byte   "Trail guide"

; The Oregon Top Ten as shipped
DefaultTopNames:
        .byte   "Stephen M       "
        .byte   "David H         "
        .byte   "Andrew S        "
        .byte   "Celinda H       "
        .byte   "Ezra M          "
        .byte   "William V       "
        .byte   "Mary B          "
        .byte   "William W       "
        .byte   "Charles H       "
        .byte   "Elijah W        "

DefaultTopScores:
        .word   7650, 5694, 4138, 2945, 2052
        .word   1401, 937, 615, 396, 250

; 2 trail guide, 1 adventurer, 0 greenhorn
DefaultTopRatings:
        .byte   $02, $01, $01, $00, $00, $00, $00, $00, $00, $00

; Cents: banker, carpenter, farmer
StartCash:
        .dword  160000
        .dword  80000
        .dword  40000

; Price list by landmark (cents)
FortPriceTable:
        .word   FortPrices0, FortPrices0, FortPrices0, FortPrices1, FortPrices1, FortPrices2
        .word   FortPrices2, FortPrices2, FortPrices2, FortPrices3, FortPrices3, FortPrices4
        .word   FortPrices4, FortPrices5, FortPrices5, FortPrices6, FortPrices6, FortPrices6
        .word   FortPrices6, FortPrices6

; ox, clothing, food, ammunition box, wheel, axle, tongue
FortPrices0:
        .word   2000, 1000, 20, 200, 1000, 1000, 1000

FortPrices1:
        .word   2500, 1250, 25, 250, 1250, 1250, 1250

FortPrices2:
        .word   3000, 1500, 30, 300, 1500, 1500, 1500

FortPrices3:
        .word   3500, 1750, 35, 350, 1750, 1750, 1750

FortPrices4:
        .word   4000, 2000, 40, 400, 2000, 2000, 2000

FortPrices5:
        .word   4500, 2250, 45, 450, 2250, 2250, 2250

FortPrices6:
        .word   5000, 2500, 50, 500, 2500, 2500, 2500

; Upper limit in degrees, class
TemperatureClasses:
        .byte   $0A, $00
        .byte   $1E, $01
        .byte   $32, $02
        .byte   $46, $03
        .byte   $5A, $04
        .byte   $D4, $05

TemperatureSpread:
        .byte   $FF, $14, $00
        .byte   $14, $FF, $13
        .byte   $00, $13, $FF
        .byte   $12, $00, $12
        .byte   $FF, $11, $00
        .byte   $11, $FF, $10
        .byte   $00, $10, $FF
        .byte   $0F, $00, $0F
        .byte   $FF, $0E, $00
        .byte   $0E, $FF, $0D
        .byte   $00, $0D, $FF
        .byte   $0C, $00, $0C
        .byte   $FF, $0B, $00
        .byte   $0B, $FF, $0A
        .byte   $00, $0A, $FF
        .byte   $09, $00, $09
        .byte   $FF, $08, $00
        .byte   $08, $FF, $07
        .byte   $00, $07, $FF
        .byte   $06, $00, $06
        .byte   $FF, $05, $00
        .byte   $05, $FF, $04
        .byte   $00, $04, $FF
        .byte   $03, $00, $03
        .byte   $FF, $02, $00
        .byte   $02, $FF, $01
        .byte   $00, $01, $00
        .byte   $00

RainTables:
        .word   RainAmounts, HeavyRainAmounts

RainAmounts:
        .word   500, 600, 700, 800, 900, 1000

HeavyRainAmounts:
        .word   1000, 1100, 1200, 1300, 1400, 1500
        .word   1600, 1700, 1800, 1900, 2000

SnowTables:
        .word   SnowAmounts, HeavySnowAmounts

SnowAmounts:
        .word   1000, 2000, 3000, 4000, 5000

HeavySnowAmounts:
        .word   5000, 6000, 7000, 8000, 9000
        .word   10000, 256, 770, 1284, 1798
        .word   2312, 2826

MonthNames:
        .byte   "Jan. ", $00, $00, $00
        .byte   "Feb. ", $00, $00, $00
        .byte   "Mar. ", $00, $00, $00
        .byte   "Apr. ", $00, $00, $00
        .byte   "May. ", $00, $00, $00
        .byte   "June.", $00, $00, $00
        .byte   "July.", $00, $00, $00
        .byte   "Aug. ", $00, $00, $00
        .byte   "Sept.", $00, $00, $00
        .byte   "Oct. ", $00, $00, $00
        .byte   "Nov. ", $00, $00, $00
        .byte   "Dec. ", $00, $00, $00

RainThresholds:
        .word   $00FF, $015E, $0000, $015E
        .word   $00FF, $0154, $0000, $0154
        .word   $00FF, $014A, $0000, $014A
        .word   $00FF, $0140, $0000, $0140
        .word   $00FF, $0136, $0000, $0136
        .word   $00FF, $012C, $0000, $012C
        .word   $00FF, $0122, $0000, $0122
        .word   $00FF, $0118, $0000, $0118
        .word   $00FF, $010E, $0000, $010E
        .word   $00FF, $0104, $0000, $0104
        .word   $00FF, $00FA, $0000, $00FA
        .word   $00FF, $00F0, $0000, $00F0
        .word   $00FF, $00E6, $0000, $00E6
        .word   $00FF, $00DC, $0000, $00DC
        .word   $00FF, $00D2, $0000, $00D2
        .word   $00FF, $00C8, $0000, $00C8
        .word   $00FF, $00BE, $0000, $00BE
        .word   $00FF, $00B4, $0000, $00B4
        .word   $00FF, $00AA, $0000, $00AA
        .word   $00FF, $00A0, $0000, $00A0
        .word   $00FF, $0096, $0000, $0096
        .word   $00FF, $008C, $0000, $008C
        .word   $00FF, $0082, $0000, $0082
        .word   $00FF, $0078, $0000, $0078
        .word   $00FF, $006E, $0000, $006E
        .word   $00FF, $0064, $0000, $0064
        .word   $00FF, $005A, $0000, $005A
        .word   $00FF, $0050, $0000, $0050
        .word   $00FF, $0046, $0000, $0046
        .word   $00FF, $003C, $0000, $003C
        .word   $00FF, $0032, $0000, $0032
        .word   $00FF, $0028, $0000, $0028
        .word   $00FF, $001E, $0000, $001E
        .word   $00FF, $0014, $0000, $0014
        .word   $00FF, $000A, $0000, $000A
        .word   $0000, $0000

; Climate table by landmark
ClimateByLandmark:
        .word   Climate0, Climate0, Climate0, Climate1, Climate1
        .word   Climate2, Climate3, Climate3, Climate3, Climate3
        .word   Climate3, Climate4, Climate4, Climate4, Climate4
        .word   Climate4, Climate5, Climate5, Climate5, Climate5

; January to December: mean temperature (F), chance of rain / 256
Climate0:
        .byte   31, 38
        .byte   36, 50
        .byte   46, 72
        .byte   57, 123
        .byte   67, 170
        .byte   76, 183
        .byte   81, 132
        .byte   80, 147
        .byte   70, 139
        .byte   59, 116
        .byte   46, 71
        .byte   34, 57

Climate1:
        .byte   26, 10
        .byte   29, 17
        .byte   38, 36
        .byte   48, 72
        .byte   58, 111
        .byte   68, 123
        .byte   74, 95
        .byte   72, 80
        .byte   63, 52
        .byte   50, 56
        .byte   37, 23
        .byte   27, 13

Climate2:
        .byte   24, 17
        .byte   27, 18
        .byte   35, 27
        .byte   43, 43
        .byte   52, 67
        .byte   62, 53
        .byte   70, 47
        .byte   68, 29
        .byte   57, 35
        .byte   45, 36
        .byte   33, 25
        .byte   23, 15

Climate3:
        .byte   21, 13
        .byte   25, 19
        .byte   35, 38
        .byte   43, 61
        .byte   53, 73
        .byte   63, 42
        .byte   71, 26
        .byte   69, 19
        .byte   58, 35
        .byte   45, 43
        .byte   31, 29
        .byte   21, 19

Climate4:
        .byte   31, 40
        .byte   36, 32
        .byte   44, 46
        .byte   50, 40
        .byte   59, 46
        .byte   67, 23
        .byte   75, 10
        .byte   75, 8
        .byte   65, 19
        .byte   53, 25
        .byte   40, 44
        .byte   31, 51

Climate5:
        .byte   41, 162
        .byte   43, 122
        .byte   48, 122
        .byte   52, 90
        .byte   58, 82
        .byte   64, 56
        .byte   69, 22
        .byte   69, 22
        .byte   64, 48
        .byte   55, 99
        .byte   46, 187
        .byte   40, 182
        .byte   244, 1
        .byte   144, 1
        .byte   44, 1
        .byte   200, 0

; Upper limit of healthPoints, class
HealthClasses:
        .byte   $23, $00
        .byte   $42, $01
        .byte   $69, $02
        .byte   $8C, $03

HealthRations:
        .byte   $00, $02, $04, $06

RationPounds:
        .byte   $03, $02, $01, $00

HealthPaceTbl:
        .byte   $00, $02, $04, $06

EventHealthHits:
        .byte   $14, $0A, $14, $0A

LeapTable:
        .byte   $01, $00, $00, $00

YearLength:
        .word   365, 366

MonthLengths:
        .word   MonthLengthsNormal, MonthLengthsLeap

MonthLengthsNormal:
        .byte   31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31

MonthLengthsLeap:
        .byte   31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31

; Day of the year on which each start month begins (the first of March to July)
StartDays:
        .byte   61, 92, 122, 153, 183

PaceValues:
        .byte   $00, $01, $02, $03

PaceNames:
        .byte   "Resting         "
        .byte   "Steady          "
        .byte   "Strenuous       "
        .byte   "Grueling        "

RationValues:
        .byte   $00, $01, $02, $03

RationNames:
        .byte   "Filling         "
        .byte   "Meager          "
        .byte   "BareBones       "
        .byte   "RunOut          "

WeatherNames:
        .byte   "Very Cold       "
        .byte   "Cold            "
        .byte   "Cool            "
        .byte   "Warm            "
        .byte   "Hot             "
        .byte   "Very Hot        "
        .byte   "Rainy           "
        .byte   "Very Rainy      "
        .byte   "Snowy           "
        .byte   "Very Snowy      "
        .byte   "Good            "
        .byte   "Fair            "
        .byte   "Poor            "
        .byte   "Very Poor       "
        .byte   $08, $10, $19, "!)1:BJR[cks|", $84
        .byte   $8C, $94, $9D, $A5, $AD, $B5, $BE, $C6, $CE, $D6, $DF, $E7, $EF, $F7, $FF

Ev_Fog_tbl:
        .byte   $01, $03, $04, $06, $07, $08, $0A, $0B, $0D, $0E, $0F, $11, $12, $13, $15, $16
        .byte   $18, $19, $1A, $1C, $1D, $1F, $20, $21, $23, $24, $26, $27, $28, $2A, $2B, $2D
        .byte   $2E, $2F, $31, $32, $34, $35, $36, $38, $39, $3A, $3C, $3D, $3F, $40, $41, $43
        .byte   $44, $46, $47, $48, $4A, $4B, $4D, $4E, $4F, $51, $52, $52, $55, $56, $58, $59
        .byte   $5B, $5C, $5D, $5F, $60, $61, $63, $64, $66, $67, $68, $6A, $6B, $6D, $6E, $6F
        .byte   $71, $72, $74, $75, $76, $78, $79, $7B, $7C, $7D, $7F, $80, $82, $83, $84, $86
        .byte   $87, $88, $8A, $8B, $8D, $8E, $8F, $91, $92, $94, $95, $96, $98, $99, $9B, $9C
        .byte   $9D, $9F, $A0, $A1, $A3, $A4, $A6, $A7, $A9, $AA, $AB, $AD, $AE, $AF, $B1, $B2
        .byte   $B4, $B5, $B6, $B8, $B9, $BB, $BC, $BD, $BF, $C0, $C2, $C3, $C4, $C6, $C7, $C9
        .byte   $CA, $CB, $CC, $CE, $D0, $D1, $D2, $D4, $D5, $D6, $D8, $D9, $DB, $DC, $DD, $DF
        .byte   $E0, $E2, $E3, $E4, $E6, $E7, $E9, $EA, $EB, $ED, $EE, $F0, $F1, $F2, $F4, $F5
        .byte   $F6, $F8, $F9, $FB, $FC, $FD, $FF

Ev_Thunderstorm_tbl:
        .byte   $04, $08, $0B, $0F, $13, $17, $1A, $1E, $22, $26, $2A, $2D, $31, $35, $39, $3C
        .byte   $40, $44, $48, $4B, $4F, $53, $57, $5B, $5E, $62, $66, $6A, $6D, $71, $75, $79
        .byte   $7D, $80, $84, $88, $8C, $8F, $93, $97, $9B, $9F, $A2, $A6, $AA, $AE, $B1, $B5
        .byte   $B9, $BD, $C1, $C4, $C8, $CC, $D0, $D3, $D7, $DB, $DF, $E2, $E6, $EA, $EE, $F2
        .byte   $F5, $F9, $FD, $FF

Ev_BadWater_tbl:
        .byte   $0E, $1D, $2B, $39, $47, $56, $64, $72, $80, $8F, $9D, $AB, $B9, $C8, $D6, $E4
        .byte   $F2, $FF, $16, $2B, $41, $57, $6C, $82, $99, $AE, $C3, $D9, $EF, $FF, $34, $67
        .byte   $9B, $CE, $FF
Far_DrawMessage:         farcall Bank3B::DrawMessage
Far_DrawDate:            farcall Bank3B::DrawDate
Far_ClearTileMap:        farcall Bank3B::ClearTileMap
Far_BinToDigits:         farcall Bank3B::BinToDigits
Far_DrawMoneyRight:      farcall Bank3B::DrawMoneyRight
Far_DrawMoneyLeft:       farcall Bank3B::DrawMoneyLeft
Far_DrawNumberRight:     farcall Bank3B::DrawNumberRight
Far_DayToMonth:          farcall Bank3B::DayToMonth
Far_WrapYear:            farcall Bank3B::WrapYear
Far_InitCash:            farcall Bank3B::InitCash
Far_DrawString:          farcall Bank3B::DrawString
Far_UploadTileMap:       farcall Bank3B::UploadTileMap
Far_UploadTileMap2:      farcall Bank3B::UploadTileMap2
Far_DrawText224:         farcall Bank3B::DrawText224
Far_DrawStringAlt:       farcall Bank3B::DrawStringAlt
Far_UpdateHealth:        farcall Bank3B::UpdateHealth
Far_UpdateWeather:       farcall Bank3B::UpdateWeather
Far_UpdateGround:        farcall Bank3B::UpdateGround
Far_DrawTextBox:         farcall Bank3B::DrawTextBox
Far_ClampFood:           farcall Bank3B::ClampFood
        ; no reference found
        .byte   $00, $00, $00, $00
Far_unused_ClampOxen:    farcall Bank3B::unused_ClampOxen
Far_ClampWheels:         farcall Bank3B::ClampWheels
Far_ClampAxles:          farcall Bank3B::ClampAxles
Far_ClampTongues:        farcall Bank3B::ClampTongues
Far_DrawBox1:            farcall Bank3B::DrawBox1
Far_DrawBox2:            farcall Bank3B::DrawBox2
Far_DrawBox3:            farcall Bank3B::DrawBox3
Far_DrawBox4:            farcall Bank3B::DrawBox4
Far_DrawBox5:            farcall Bank3B::DrawBox5
Far_DrawBox6:            farcall Bank3B::DrawBox6
Far_DrawBox7:            farcall Bank3B::DrawBox7
Far_DrawBox8:            farcall Bank3B::DrawBox8
Far_DrawBox9:            farcall Bank3B::DrawBox9
Far_DrawBox10:           farcall Bank3B::DrawBox10
Far_RemoveVictim:        farcall Bank3B::RemoveVictim
Far_DrawDateTop:         farcall Bank3B::DrawDateTop
Far_DrawDateAlt:         farcall Bank3B::DrawDateAlt
Far_DrawMoneyDot:        farcall Bank3B::DrawMoneyDot
Far_DrawMoneyQuestion:   farcall Bank3B::DrawMoneyQuestion
Far_DrawNumberLeft:      farcall Bank3B::DrawNumberLeft
Far_DrawTopTen:          farcall Bank3B::DrawTopTen
Far_EatFood:             farcall Bank3B::EatFood
Far_ComputeMilesToday:   farcall Bank3B::ComputeMilesToday
Far_DrawStatusWords:     farcall Bank3B::DrawStatusWords
Far_WaitEnterOrSelect:   farcall Bank3B::WaitEnterOrSelect
Far_DrawTravelPanel:     farcall Bank3B::DrawTravelPanel
Far_DrawGroundTop:       farcall Bank3B::DrawGroundTop
Far_DrawGroundBottom:    farcall Bank3B::DrawGroundBottom
Far_ShowScreen:          farcall Bank3B::ShowScreen
Far_CheckRiverLandmark:  farcall Bank3B::CheckRiverLandmark
Far_CheckForkLandmark:   farcall Bank3B::CheckForkLandmark
Far_CheckBrokenPart:     farcall Bank3B::CheckBrokenPart
Far_ClearMsgBuf:         farcall Bank3B::ClearMsgBuf
Far_StartLeg:            farcall Bank3B::StartLeg
Far_FindLeg:             farcall Bank3B::FindLeg
Far_PickVictim:          farcall Bank3B::PickVictim
Far_LoadTopTen:          farcall Bank3B::LoadTopTen
Far_CheckDeath:          farcall Bank3B::CheckDeath

; Text by msgGroup, msgSub and msgItem (see docs/data_formats.md)
MsgDirectory:
        .word   MsgTitle               ; $00
        .word   MsgLearn               ; $01
        .word   MsgTopTenList          ; $02
        .word   MsgPoints              ; $03
        .word   MsgContinue            ; $04
        .word   MsgOccupation          ; $05
        .word   MsgOccupationHelp      ; $06
        .word   MsgStartMonth          ; $07
        .word   MsgStartMonthHelp      ; $08
        .word   MsgBeforeLeaving       ; $09
        .word   MsgMatt                ; $0A
        .word   MsgMattStore           ; $0B
        .word   MsgEnter12             ; $0C
        .word   MsgEnter13             ; $0D
        .word   MsgSupplies            ; $0E
        .word   MsgPace                ; $0F
        .word   MsgRations             ; $10
        .word   MsgFortStore           ; $11
        .word   MsgTrade               ; $12
        .word   MsgNames               ; $13
        .word   MsgRiver               ; $14
        .word   MsgTombstone           ; $15
        .word   MsgArrival             ; $16
        .word   MsgFork                ; $17
        .word   MsgQuit                ; $18
        .word   MsgMustTrade           ; $19
        .word   MsgHunt                ; $1A
        .word   MsgTalkIndependence    ; $1B
        .word   MsgTalkKansasRiver     ; $1C
        .word   MsgTalkBigBlueRiver    ; $1D
        .word   MsgTalkFortKearney     ; $1E
        .word   MsgTalkChimneyRock     ; $1F
        .word   MsgTalkFortLaramie     ; $20
        .word   MsgTalkIndependenceRock ; $21
        .word   MsgTalkSouthPass       ; $22
        .word   MsgTalkGreenRiver      ; $23
        .word   MsgTalkFortBridger     ; $24
        .word   MsgTalkSodaSprings     ; $25
        .word   MsgTalkFortHall        ; $26
        .word   MsgTalkSnakeRiver      ; $27
        .word   MsgTalkFortBoise       ; $28
        .word   MsgTalkBlueMountains   ; $29
        .word   MsgTalkFortWallaWalla  ; $2A
        .word   MsgTalkTheDalles       ; $2B
        .word   MsgLandmark            ; $2C
        .word   MsgTest                ; $2D

MsgTitle:
        .word   MsgTitle_0

MsgLearn:
        .word   MsgLearn_0
        .word   MsgLearn_1
        .word   MsgLearn_2
        .word   MsgLearn_3
        .word   MsgLearn_4

MsgTopTenList:
        .word   MsgTopTenList_0

MsgPoints:
        .word   MsgPoints_0
        .word   MsgPoints_1
        .word   MsgPoints_2

MsgContinue:
        .word   MsgContinue_0

MsgOccupation:
        .word   MsgOccupation_0

MsgOccupationHelp:
        .word   MsgOccupationHelp_0

MsgStartMonth:
        .word   MsgStartMonth_0

MsgStartMonthHelp:
        .word   MsgStartMonthHelp_0

MsgBeforeLeaving:
        .word   MsgBeforeLeaving_0
        .word   MsgBeforeLeaving_1

MsgMatt:
        .word   MsgMatt_0

MsgMattStore:
        .word   MsgMattStore_0
        .word   MsgMattStore_1
        .word   MsgMattStore_2
        .word   MsgMattStore_3
        .word   MsgMattStore_4
        .word   MsgMattStore_5

MsgEnter12:
        .word   MsgEnter12_0

MsgSupplies:
        .word   MsgSupplies_0

MsgPace:
        .word   MsgPace_0
        .word   MsgPace_1

MsgRations:
        .word   MsgRations_0

MsgFortStore:
        .word   MsgFortStore_0
        .word   MsgFortStore_1

MsgTrade:
        .word   MsgTrade_0

MsgNames:
        .word   MsgNames_0
        .word   MsgNames_1

MsgEnter13:
        .word   MsgEnter13_0

MsgEnter13_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $8C0C, 1        ; Weather: Health: Pace: Rations:
        message $2D, $9E07, 0        ; You may: 1. Continue on trail 2....

MsgTalkIndependence:
        .word   MsgTalkIndependence_0
        .word   MsgTalkIndependence_1
        .word   MsgTalkIndependence_2

MsgTalkKansasRiver:
        .word   MsgTalkKansasRiver_0
        .word   MsgTalkKansasRiver_1
        .word   MsgTalkKansasRiver_2

MsgTalkBigBlueRiver:
        .word   MsgTalkBigBlueRiver_0
        .word   MsgTalkBigBlueRiver_1
        .word   MsgTalkBigBlueRiver_2

MsgTitle_0:
        message $28, $8000, 0        ; 1.Travel the trail 2.Learn about...
        message $28, $80E4, 0        ; 1.Continue game 2.Learn about th...
        message $28, $81C8, 0        ; You may:
        message $28, $81EC, 0        ; What is your choice?
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLearn_0:
        message $28, $8210, 0        ; Try taking a journey by covered ...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLearn_1:
        message $28, $8334, 0        ; How will you cross the rivers? I...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLearn_2:
        message $28, $8458, 0        ; What about supplies? Well, if yo...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLearn_3:
        message $28, $857C, 0        ; At the Dalles, you can try navig...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLearn_4:
        message $28, $86A0, 0        ; If for some reason you don't sur...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTopTenList_0:
        message $28, $880C, 0        ; The Oregon Top Ten
        message $28, $8830, 0        ; Name Points Rating

MsgPoints_0:
        message $28, $8854, 0        ; On Arriving in Oregon
        message $28, $8878, 0        ; Your most important resource is ...
        message $28, $895C, 0        ; good 500 fair 400 poor 300 very ...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgPoints_1:
        message $28, $89E0, 0        ; On Arriving in Oregon
        message $28, $8A04, 0        ; The resources you arrive with wi...
        message $28, $8AE8, 0        ; wagon 50 ox 4 spare wagon part 2...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgPoints_2:
        message $28, $8BCC, 0        ; On Arriving in Oregon
        message $28, $8C70, 0        ; You receive points for your occu...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgContinue_0:
        message $28, $8DD4, 0        ; Would you like to continue a sav...

MsgOccupation_0:
        message $28, $8F38, 0        ; Many kinds of people made the tr...

MsgOccupationHelp_0:
        message $28, $911C, 0        ; Traveling to Oregon isn't easy! ...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgStartMonth_0:
        message $28, $9300, 0        ; It is 1848. Your jumping off pla...

MsgStartMonthHelp_0:
        message $28, $94C4, 0        ; You attend a public meeting held...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgBeforeLeaving_0:
        message $28, $9688, 0        ; Before leaving Independence you ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $28, $984C, 0        ; supplies. You have $1600.00 in
        message $28, $9870, 0        ; supplies. You have $800.00 in
        message $28, $9894, 0        ; supplies. You have $400.00 in

MsgBeforeLeaving_1:
        message $28, $98B8, 0        ; You can buy whatever you need at...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgMatt_0:
        message $28, $9A9C, 0        ; Hello, I'm Matt. So you're going...
        message $28, $9B00, 0        ; - a team of oxen to pull your wa...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $28, $9B81, 0        ; - plenty of food for the trip - ...

MsgMattStore_0:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $28, $9CB1, 0        ; 1. Oxen 2. Food 3. Clothing 4. A...
        message $28, $9D3F, 0        ; Total bill:
        message $28, $9D5A, 0        ; 
        message $28, $9D77, 0        ; Which item would you like to buy...
        message $28, $9DC0, 0        ; Don't forget, you'll need oxen t...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $28, $9E60, 0        ; Well then, you're ready to start...
        message $28, $9EEE, 0        ; Okay, that comes to a total of $...
        message $28, $9F8E, 0        ; Amount you have: $1600.00
        message $28, $9FAC, 0        ; Amount you have: $800.00
        message $28, $9FCA, 0        ; Amount you have: $400.00

MsgMattStore_1:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $29, $8000, 0        ; There are 2 oxen in a yoke. I re...
        message $29, $80A5, 0        ; Bill so far:
        message $29, $80C0, 0        ; You'll never be able to leave In...
        message $29, $8120, 0        ; 

MsgMattStore_2:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $29, $8180, 0        ; I recommend you take at least 20...
        message $29, $80A5, 0        ; Bill so far:
        message $29, $8298, 0        ; Your wagon may only carry 2000 p...

MsgMattStore_3:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $29, $83C7, 0        ; You'll need warm clothing in the...
        message $29, $80A5, 0        ; Bill so far:

MsgMattStore_4:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $29, $84B1, 0        ; I sell ammunition in boxes of 20...
        message $29, $80A5, 0        ; Bill so far:

MsgMattStore_5:
        message $28, $9C4D, 0        ; Matt's General Store Independenc...
        message $29, $859B, 0        ; It's a good idea to have a few s...
        message $29, $80A5, 0        ; Bill so far:
        message $29, $866E, 0        ; How many wagon wheels?
        message $29, $86A0, 0        ; How many wagon axles?
        message $29, $86D2, 0        ; How many wagon tongues?

MsgEnter12_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $8C0C, 1        ; Weather: Health: Pace: Rations:
        message $29, $88EC, 0        ; You may: 1. Continue on trail 2....
        message $29, $8728, 0        ; You may: 1. Continue on trail 2....
        message $29, $8704, 0        ; Independence
        message $2C, $92F4, 0        ; Kansas River crossing
        message $2C, $9318, 0        ; Big Blue River crossing
        message $2C, $933C, 0        ; Fort Kearney
        message $2C, $9360, 0        ; Chimney Rock
        message $2C, $9384, 0        ; Fort Laramie
        message $2C, $93A8, 0        ; Independence Rock
        message $2C, $93CC, 0        ; South Pass
        message $2C, $93F0, 0        ; Green River crossing
        message $2C, $9414, 0        ; Fort Bridger
        message $2C, $9438, 0        ; Soda Springs
        message $2C, $945C, 0        ; Fort Hall
        message $2C, $9480, 0        ; Snake River crossing
        message $2C, $94A4, 0        ; Fort Boise
        message $2C, $94C8, 0        ; Blue Mountains
        message $2C, $94EC, 0        ; Fort Walla Walla
        message $2C, $9510, 0        ; The Dalles
        message $2C, $9534, 0        ; Barlow Toll Road
        message $2C, $9558, 0        ; Columbia River
        message $2C, $957C, 0        ; Willamette Valley

MsgSupplies_0:
        message $29, $8AB0, 0        ; Your Supplies oxen sets of cloth...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgPace_0:
        message $29, $8BF6, 0        ; Change pace The pace at which yo...
        message $29, $909E, 0        ; (currently ~steady~)
        message $29, $90C2, 0        ; (currently ~strenuous~)
        message $29, $90E6, 0        ; (currently ~grueling~)
        message $28, $87C4, 0        ; Press ENTER to continue

MsgPace_1:
        message $29, $8DDA, 0        ; steady - You travel about 8 hour...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgRations_0:
        message $29, $910A, 0        ; Change food rations The amount o...
        message $29, $934E, 0        ; (currently ~filling~)
        message $29, $9372, 0        ; (currently ~meager~)
        message $29, $9396, 0        ; (currently ~bare bones~)
        message $28, $87C4, 0        ; Press ENTER to continue

MsgFortStore_0:
        message $2C, $8834, 0        ; You may buy: 1. Oxen 2. Clothing...
        message $2C, $89F8, 1        ; Independence
        message $2C, $8A44, 1        ; Fort Kearney
        message $2C, $8A90, 1        ; Fort Laramie
        message $2C, $8ADC, 1        ; Fort Bridger
        message $2C, $8B28, 1        ; Fort Hall
        message $2C, $8B74, 1        ; Fort Boise
        message $2C, $8BC0, 1        ; Fort Walla Walla

MsgFortStore_1:
        message $2C, $8CD0, 0        ; You cannot afford that.
        message $2C, $8D14, 0        ; You cannot afford that many.
        message $2C, $8D58, 0        ; You may only take 20 oxen.
        message $2C, $8D9C, 0        ; You may only take 99 sets of clo...
        message $2C, $8DE0, 0        ; You may only take 99 boxes of bu...
        message $2C, $8E24, 0        ; Your wagon may only carry 3 wago...
        message $2C, $8E68, 0        ; Your wagon may only carry 3 wago...
        message $2C, $8EAC, 0        ; Your wagon may only carry 3 wago...
        message $2C, $8EF0, 0        ; Your wagon may only carry 2000 p...
        message $2C, $8F34, 0        ; How many oxen?
        message $2C, $8F78, 0        ; How many sets?
        message $2C, $8FBC, 0        ; How many boxes?
        message $2C, $9000, 0        ; How many wheels?
        message $2C, $9044, 0        ; How many axles?
        message $2C, $9088, 0        ; How many tongues?
        message $2C, $90CC, 0        ; How many pounds?  
        message $2C, $910B, 0        ; 
        message $28, $87C4, 0        ; Press ENTER to continue
        message $28, $87E8, 0        ; 

MsgTrade_0:
        message $2C, $914F, 0        ; Your Supplies oxen sets of cloth...
        message $2C, $9250, 0        ; No one wants to trade with you t...

MsgNames_0:
        message $2C, $9765, 0        ; What is the first name of the wa...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2E, $9250, 0        ; Spell the name then select Done

MsgNames_1:
        message $2C, $97A9, 0        ; What are the first names of the ...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkIndependence_0:
        message $29, $93BA, 0        ; A trader named Jim tells you: ~B...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkIndependence_1:
        message $29, $953E, 0        ; A traveler, Miles Hendricks, tel...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkIndependence_2:
        message $29, $96E2, 0        ; A town resident tells you: ~Some...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkKansasRiver_0:
        message $29, $9866, 0        ; Aunt Rebecca Sims tells you: ~Wi...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkKansasRiver_1:
        message $29, $99EA, 0        ; A stranger tells you: ~Can't aff...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkKansasRiver_2:
        message $29, $9BAE, 0        ; A ferry operator tells you: ~Don...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkBigBlueRiver_0:
        message $29, $9D32, 0        ; A lady, Marnie Stewart, tells yo...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkBigBlueRiver_1:
        message $2E, $8000, 0        ; Big Louie, a trail driver, tells...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkBigBlueRiver_2:
        message $2A, $8000, 0        ; A party leader heading east tell...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortKearney:
        .word   MsgTalkFortKearney_0
        .word   MsgTalkFortKearney_0+8
        .word   MsgTalkFortKearney_0+16

MsgTalkFortKearney_0:
        message $2A, $81A4, 0        ; A Fort Kearney scout tells you: ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $8348, 0        ; A fort soldier tells you: ~The t...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $850C, 0        ; Big Louie tells you: ~The Platte...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkChimneyRock:
        .word   MsgTalkChimneyRock_0
        .word   MsgTalkChimneyRock_0+8
        .word   MsgTalkChimneyRock_0+16

MsgTalkChimneyRock_0:
        message $2A, $86B0, 0        ; Alonzo Delano tells you: ~About ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $8854, 0        ; Aunt Rebecca Sims tells you: ~I ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $89F8, 0        ; Celinda Hines tells you: ~Chimne...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortLaramie:
        .word   MsgTalkFortLaramie_0
        .word   MsgTalkFortLaramie_0+8
        .word   MsgTalkFortLaramie_0+16

MsgTalkFortLaramie_0:
        message $2A, $8B9C, 0        ; A mountain man tells you: ~These...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $8D40, 0        ; A Sioux brave tells you: ~The Pa...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $8EE4, 0        ; A woman traveler tells you: ~Be ...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkIndependenceRock:
        .word   MsgTalkIndependenceRock_0
        .word   MsgTalkIndependenceRock_0+8
        .word   MsgTalkIndependenceRock_0+16

MsgTalkIndependenceRock_0:
        message $2A, $9088, 0        ; Big Louie tells you: ~Goodbye Pl...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $922C, 0        ; A young boy tells you: ~I carved...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $93D0, 0        ; Aunt Rebecca Sims tells you: ~No...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkSouthPass:
        .word   MsgTalkSouthPass_0
        .word   MsgTalkSouthPass_0+8
        .word   MsgTalkSouthPass_0+16

MsgTalkSouthPass_0:
        message $2A, $9574, 0        ; An Arapaho tells you: ~When the ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $9718, 0        ; A young girl tells you: ~My fath...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $98BC, 0        ; A Mormon traveler tells you: ~My...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkGreenRiver:
        .word   MsgTalkGreenRiver_0
        .word   MsgTalkGreenRiver_0+8
        .word   MsgTalkGreenRiver_0+16

MsgTalkGreenRiver_0:
        message $2A, $9A60, 0        ; A young boy tells you: ~My famil...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $9C04, 0        ; A Shoshoni tells you: ~When wago...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2A, $9DA8, 0        ; Big Louie tells you: ~Five dolla...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortBridger:
        .word   MsgTalkFortBridger_0
        .word   MsgTalkFortBridger_0+8
        .word   MsgTalkFortBridger_0+16

MsgTalkFortBridger_0:
        message $2B, $8000, 0        ; A trader tells you: ~This fort w...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $81A1, 0        ; Aunt Rebecca tells you: ~We shou...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $8345, 0        ; A tired-looking woman tells you:...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkSodaSprings:
        .word   MsgTalkSodaSprings_0
        .word   MsgTalkSodaSprings_0+8
        .word   MsgTalkSodaSprings_0+16

MsgTalkSodaSprings_0:
        message $2B, $84E9, 0        ; Miles Hendrick tells you: ~I've ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $868D, 0        ; Celinda Hines tells you: ~My, th...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $8831, 0        ; A young boy tells you: ~My job e...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortHall:
        .word   MsgTalkFortHall_0
        .word   MsgTalkFortHall_0+8
        .word   MsgTalkFortHall_0+16

MsgTalkFortHall_0:
        message $2B, $89D5, 0        ; A fellow traveler tells you: ~Fo...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $8B79, 0        ; Miles Hendrick tells you: ~Well,...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $8D1D, 0        ; Aunt Rebecca tells you: ~Hear th...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkSnakeRiver:
        .word   MsgTalkSnakeRiver_0
        .word   MsgTalkSnakeRiver_0+8
        .word   MsgTalkSnakeRiver_0+16

MsgTalkSnakeRiver_0:
        message $2B, $8EC1, 0        ; An overlander tells you: ~Down t...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $9065, 0        ; Big Louie tells you: ~See that w...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $9209, 0        ; A frantic wife tells you: ~It sa...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortBoise:
        .word   MsgTalkFortBoise_0
        .word   MsgTalkFortBoise_0+8
        .word   MsgTalkFortBoise_0+16

MsgTalkFortBoise_0:
        message $2B, $93AD, 0        ; A trader with 6 mules tells you:...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $9551, 0        ; Aunt Rebecca tells you: ~At ever...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $96F5, 0        ; Jacob Hofsteader tells you: ~Eve...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkBlueMountains:
        .word   MsgTalkBlueMountains_0
        .word   MsgTalkBlueMountains_0+8
        .word   MsgTalkBlueMountains_0+16

MsgTalkBlueMountains_0:
        message $2B, $9899, 0        ; Jacob Hofsteader tells you: ~Thi...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $9A3D, 0        ; A tired overlander tells you: ~S...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2B, $9BE1, 0        ; Marnie Stewart tells you: ~We fo...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkFortWallaWalla:
        .word   MsgTalkFortWallaWalla_0
        .word   MsgTalkFortWallaWalla_0+8
        .word   MsgTalkFortWallaWalla_0+16

MsgTalkFortWallaWalla_0:
        message $2B, $9D85, 0        ; A young mother tells you: ~I've ...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $8000, 0        ; Amy Witherspoon tells you: ~My c...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $81A4, 0        ; A Cayuse tells you: ~You ask abo...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgTalkTheDalles:
        .word   MsgTalkTheDalles_0
        .word   MsgTalkTheDalles_0+8
        .word   MsgTalkTheDalles_0+16

MsgTalkTheDalles_0:
        message $2C, $8348, 0        ; Amy Witherspoon tells you: ~My c...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $84EC, 0        ; A toll collector tells you: ~I c...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $8690, 0        ; A mountain man tells you: ~These...
        message $28, $87C4, 0        ; Press ENTER to continue

MsgLandmark:
        .word   MsgLandmark_0
        .word   MsgLandmark_0+4

MsgLandmark_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $9A46, 0        ; Press the WAGON to size up the s...
        message $28, $87E8, 0        ; 
        message $2C, $990D, 1        ; Date: Weather: Health: Food: pou...

MsgTest:
        .word   MsgTest_0

MsgTest_0:
        message $2E, $9338, 0        ; Addr: 0x 0 Write: 0x Read:

MsgRiver:
        .word   MsgRiver_0
        .word   MsgRiver_0+24
        .word   MsgRiver_0+40
        .word   MsgRiver_0+40
        .word   MsgRiver_0+40
        .word   MsgRiver_0+64
        .word   MsgRiver_0+72

MsgRiver_0:
        message $2C, $9A8A, 0        ; Kansas River Crossing
        message $2C, $9B0E, 0        ; Big Blue River Crossing
        message $2C, $9B92, 0        ; Green River Crossing
        message $2C, $9C16, 0        ; Snake River Crossing
        message $2C, $9C9A, 0        ; You must cross the river in orde...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2C, $9D5E, 0        ; Weather: River width: feet River...
        message $2D, $8000, 0        ; Weather: River width: feet River...
        message $2D, $81E4, 0        ; Weather: River width: feet River...
        message $28, $87E8, 0        ; 
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $8858, 0        ; The ferry operator says that he ...
        message $2D, $8A3C, 0        ; You do not have enough money to ...
        message $2D, $8C20, 0        ; A Shoshoni guide says that he wi...
        message $2D, $8E04, 0        ; You don't have 2 sets of clothin...
        message $2D, $8E48, 0        ; The Shoshoni guide will help you...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $902C, 0        ; You camp near the river for a da...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $83C8, 0        ; To ford a river means to pull yo...
        message $2D, $85AC, 0        ; To caulk the wagon means to seal...
        message $2D, $8690, 0        ; To use a ferry means to put your...
        message $2D, $8774, 0        ; To hire an Indian means that you...

MsgTombstone:
        .word   MsgTombstone_0

MsgTombstone_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $9210, 0        ; All of the people in your party ...

MsgArrival:
        .word   MsgArrival_0
        .word   MsgArrival_0+28

MsgArrival_0:
        message $2D, $9254, 0        ; people in good health
        message $2D, $9278, 0        ; people in fair health
        message $2D, $929C, 0        ; people in poor health
        message $2D, $92C0, 0        ; ppl in very poor health
        message $2D, $92E4, 1        ; Points for arriving in Oregon
        message $2D, $9307, 0        ; 1 wagon oxen spare wagon parts s...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $952B, 0        ; You have accumulated points. Thi...
        message $2D, $95AF, 0        ; Congratulations!
        message $28, $880C, 0        ; The Oregon Top Ten
        message $28, $8830, 0        ; Name Points Rating
        message $28, $87C4, 0        ; Press ENTER to continue

MsgFork:
        .word   MsgFork_0
        .word   MsgFork_0+8
        .word   MsgFork_0+16

MsgFork_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $9633, 0        ; The trail divides here. You may:...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $9817, 0        ; The trail divides here. You may:...
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2D, $99FB, 0        ; The trail divides here. You may:...
        message $2D, $9BDF, 0        ; You must pay $8.50 to travel the...
        message $2D, $9DC3, 0        ; You do not have enough cash.

MsgQuit:
        .word   MsgQuit_0

MsgQuit_0:
        message $28, $87C4, 0        ; Press ENTER to continue
        message $2E, $81A4, 0        ; Leaving the Oregon Trail
        message $2E, $81C8, 0        ; Do you want to save your game?<Y...
        message $2E, $822C, 0        ; Saving ... Please do not turn of...
        message $2E, $82D0, 0        ; Your game has been saved.
        message $2E, $9294, 0        ; Loading ... Please do not turn o...

MsgMustTrade:
        .word   MsgMustTrade_0

MsgMustTrade_0:
        message $2E, $8374, 0        ; You must trade for an ox to be a...
        message $2E, $83D8, 0        ; You must trade for a wheel to be...
        message $2E, $843C, 0        ; You must trade for a axle to be ...
        message $2E, $84A0, 0        ; You must trade for a tongue to b...
        message $2C, $8C0C, 1        ; Weather: Health: Pace: Rations:
        message $28, $87C4, 0        ; Press ENTER to continue

MsgHunt:
        .word   MsgHunt_0

MsgHunt_0:
        message $2E, $8504, 0        ; You were unable to shoot any foo...
        message $2E, $8568, 0        ; From the animal(s) you shot, you...
        message $2E, $85CC, 0        ; From the animals you shot, you g...
        message $28, $87C4, 0        ; Press ENTER to continue

; -----------------------------------------------------------------------------
; Nmi_None
Nmi_None:
        rts

; -----------------------------------------------------------------------------
; Nmi_Title - Cursor blink for the menu screens.
Nmi_Title:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_ContinueYN
Nmi_ContinueYN:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_ContinueGame
Nmi_ContinueGame:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_StoreMenu
Nmi_StoreMenu:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj2Sprite
        eor     #$FF
        sta     obj2Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_StoreMenu2
Nmi_StoreMenu2:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_StoreMenu3
Nmi_StoreMenu3:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_StoreMenu4
Nmi_StoreMenu4:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_StoreMenu5
Nmi_StoreMenu5:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Popup0 - Timers whose blink was removed.
Nmi_Popup0:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        lda     popupOpen
        bne     @exit
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Timer1
Nmi_Timer1:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Timer2
Nmi_Timer2:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Timer3
Nmi_Timer3:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Timer4
Nmi_Timer4:
        lda     screenDone
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
@exit:
        rts

TravelAnimLimits:
        .byte   $01, $04, $01, $01

; -----------------------------------------------------------------------------
; Nmi_Travel - Wagon animation and travel timer.
Nmi_Travel:
        lda     screenDone
        bne     @exit
        jsr     NmiTravelAnim
        inc     animTimer
        lda     animTimer
        cmp     #$0A
        bcc     @exit
        lda     #$00
        sta     animTimer
        ldx     obj0Anim
        lda     obj0Frame
        clc
        adc     #$01
        cmp     TravelAnimLimits,x
        bcc     @skip1
        lda     #$00
@skip1:
        sta     obj0Frame
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits1
Nmi_BuyDigits1:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits2
Nmi_BuyDigits2:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits3
Nmi_BuyDigits3:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits4
Nmi_BuyDigits4:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits5
Nmi_BuyDigits5:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits6
Nmi_BuyDigits6:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BuyDigits7
Nmi_BuyDigits7:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     obj1Sprite
        eor     #$FF
        sta     obj1Sprite
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_BlinkPopup
Nmi_BlinkPopup:
        lda     screenDone
        bne     @exit
        lda     popupOpen
        bne     @exit
        inc     animTimer
        lda     animTimer
        cmp     #$14
        bcc     @exit
        lda     #$00
        sta     animTimer
        lda     objects
        eor     #$FF
        sta     objects
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_AnimTimer
Nmi_AnimTimer:
        lda     screenDone
        bne     @exit
        lda     animTimer
        beq     @exit
        dec     animTimer
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_Hunt - Hunting clock.
Nmi_Hunt:
        lda     spawnTimer
        beq     @skip1
        dec     spawnTimer
@skip1:
        lda     animalTimer
        beq     @skip2
        dec     animalTimer
@skip2:
        lda     loadSecs
        ora     loadFrames
        beq     @exit
        dec     loadFrames
        bne     @exit
        lda     #$3C
        sta     loadFrames
        dec     loadSecs
        bne     @exit
        lda     #$FF
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; Nmi_AnimTimer2
Nmi_AnimTimer2:
        lda     screenDone
        bne     @exit
        lda     animTimer
        beq     @exit
        dec     animTimer
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiTravelAnim
NmiTravelAnim:
        lda     travelState
        cmp     #$01
        bne     @exit
        jsr     NmiCheckSizeUp
        lda     travelTimer
        beq     @exit
        dec     travelTimer
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiCheckSizeUp
NmiCheckSizeUp:
        lda     travelState
        cmp     #$01
        bne     @exit
        lda     travelSoundOn
        beq     @exit
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     @exit
@skip1:
        cmp     joyPrev
        beq     @exit
        sta     joyPrev
        cmp     #KEY_SELECT
        bne     @exit
        lda     #$00
        sta     travelSoundOn
        lda     #SND_ENTER
        jsr     j_PlaySound
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     #$02
        sta     submode
        lda     #MODE_TRAIL
        sta     mode
        sta     screenDone
@exit:
        rts

; -----------------------------------------------------------------------------
; NMI
NMI:
        pha
        txa
        pha
        tya
        pha
        jsr     NmiRaster
        jsr     NmiOam
        jsr     NmiBgPalette
        jsr     NmiSpritePalette
        jsr     NmiTilemap
        jsr     NmiScreen
        jsr     NmiRegisters
        jsr     NmiCommon
        pla
        tay
        pla
        tax
        pla
        rti

; -----------------------------------------------------------------------------
; NmiBgPalette - Upload the BG palette by DMA.
NmiBgPalette:
        lda     nmiFlags
        and     #$20
        beq     @exit
        lda     #$03
        sta     VT_412D
        lda     #$01
        sta     VT_DMA_CTRL
        lda     #$3C
        sta     PPUADDR
        lda     #$00
        sta     PPUADDR
        lda     #$00
        sta     VT_DMA_MID
        lda     #$04
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$05
        sta     OAMDMA
        lda     nmiFlags
        and     #$DF
        sta     nmiFlags
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiSpritePalette - Upload the sprite palette by DMA.
NmiSpritePalette:
        lda     nmiFlags
        and     #$10
        beq     @exit
        lda     #$03
        sta     VT_412D
        lda     #$01
        sta     VT_DMA_CTRL
        lda     #$3E
        sta     PPUADDR
        lda     #$00
        sta     PPUADDR
        lda     #$00
        sta     VT_DMA_MID
        lda     #$06
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$07
        sta     OAMDMA
        lda     nmiFlags
        and     #$EF
        sta     nmiFlags
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiTilemap - Upload tileMap by DMA.
NmiTilemap:
        lda     nmiFlags
        and     #$80
        beq     @exit
        lda     #$03
        sta     VT_412D
        lda     #$01
        sta     VT_DMA_CTRL
        lda     vramAddrHi
        sta     PPUADDR
        lda     vramAddr
        sta     PPUADDR
        lda     #$00
        sta     VT_DMA_MID
        lda     #$08
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$09
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$0A
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$0B
        sta     OAMDMA
        lda     nmiFlags
        and     #$3F
        sta     nmiFlags
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiOam - Upload OAM by DMA.
NmiOam:
        lda     nmiFlags
        and     #$01
        beq     @exit
        lda     #$03
        sta     VT_412D
        lda     #$00
        sta     VT_DMA_CTRL
        lda     #$00
        sta     OAMADDR
        lda     #$00
        sta     OAMADDR_HI
        lda     #$00
        sta     VT_DMA_MID
        lda     #$02
        sta     OAMDMA
        lda     #$00
        sta     VT_DMA_MID
        lda     #$03
        sta     OAMDMA
        lda     nmiFlags
        and     #$FE
        sta     nmiFlags
@exit:
        rts

; -----------------------------------------------------------------------------
; NmiRegisters - Copy the register shadows to the PPU.
NmiRegisters:
        lda     scrollX
        sta     PPUSCROLL
        lda     scrollY
        sta     PPUSCROLL
        lda     r_201C
        sta     VT369_HIRES
        lda     scrollXHi
        and     #$01
        sta     rasterTmpHi
        lda     scrollYHi
        and     #$01
        asl     a
        ora     rasterTmpHi
        and     #$03
        ora     r_2000
        sta     PPUCTRL
        lda     r_2001
        sta     PPUMASK
        lda     r_4106
        sta     VT_MIRROR
        lda     r_2010
        sta     VT_PPU_MODE
        lda     r_2024
        sta     VT_2024
        lda     r_201D
        sta     VT369_SPRMODE
        lda     r_201E
        sta     VT369_ENHANCED
        lda     r_204C
        sta     VT_204C
        rts

; -----------------------------------------------------------------------------
; NmiScreen - Run the current screen's NMI handler.
NmiScreen:
        jsr     j_Random
        lda     mode
        asl     a
        tax
        lda     NmiModeTable,x
        sta     nmiTable
        lda     NmiModeTable+1,x
        sta     nmiTableHi
        lda     submode
        asl     a
        tay
        lda     (nmiTable),y
        sta     nmiVec
        iny
        lda     (nmiTable),y
        sta     nmiVecHi
        jmp     (nmiVec)

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts_EA79
unused_rts_EA79:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; NmiCommon - Frame counter, joypad, demo and idle timers.
NmiCommon:
        lda     #$00
        sta     frameTick
        inc     frame
        jsr     j_ReadJoypad
        jsr     DemoTimer
        jsr     IdleTimer
        rts

; -----------------------------------------------------------------------------
; IRQ - Raster interrupt: step the tile base down the screen.
IRQ:
        pha
        txa
        pha
        tya
        pha
        lda     #$00
        sta     VT_TIMER_IRQOFF
        lda     rasterTileBase
        clc
        adc     #$20
        sta     rasterTileBase
        sta     VT_BGBASE_LO
        lda     rasterTileBaseHi
        adc     #$00
        sta     rasterTileBaseHi
        sta     VT_BGBASE_HI
        inc     rasterIndex
        lda     rasterIndex
        asl     a
        tay
        lda     (rasterTable),y
        sta     rasterTmp
        iny
        lda     (rasterTable),y
        sta     rasterTmpHi
        lda     rasterTmp
        and     rasterTmpHi
        cmp     #$FF
        beq     @skip1
        lsr     rasterTmpHi
        ror     rasterTmp
        lda     rasterTmp
        sta     VT_TIMER_LO
        sta     VT_TIMER_LOAD
        sta     VT_TIMER_IRQON
@skip1:
        pla
        tay
        pla
        tax
        pla
        rti

; -----------------------------------------------------------------------------
; unused_rti_EADA
unused_rti_EADA:
        rti

; -----------------------------------------------------------------------------
; unused_rti_EADB
unused_rti_EADB:
        pha
        txa
        pha
        tya
        pha
        pla
        tay
        pla
        tax
        pla
        rti

; -----------------------------------------------------------------------------
; unused_rti_EAE6
unused_rti_EAE6:
        rti

; -----------------------------------------------------------------------------
; unused_rti_EAE7
unused_rti_EAE7:
        rti

; -----------------------------------------------------------------------------
; NmiRaster - Arm the raster interrupt for the frame.
NmiRaster:
        lda     rasterOn
        beq     @exit
        lda     #$00
        sta     rasterIndex
        asl     a
        tay
        lda     (rasterTable),y
        sta     rasterTmp
        iny
        lda     (rasterTable),y
        sta     rasterTmpHi
        lsr     rasterTmpHi
        ror     rasterTmp
        lda     rasterTmp
        sta     VT_TIMER_LO
        sta     VT_TIMER_LOAD
        sta     VT_TIMER_IRQON
        lda     bgTileBase
        sta     VT_BGBASE_LO
        sta     rasterTileBase
        lda     bgTileBaseHi
        sta     VT_BGBASE_HI
        sta     rasterTileBaseHi
@exit:
        rts

ScreenTable:
        .word   Screen_Title     ; 0
        .word   Screen_TopTen     ; 1
        .word   Screen_PointsPeople     ; 2
        .word   Screen_PointsItems     ; 3
        .word   Screen_Menu     ; 4
        .word   Screen_MattStore     ; 5
        .word   Screen_MattOxen     ; 6
        .word   Screen_MattFood     ; 7
        .word   Screen_MattClothing     ; 8
        .word   Screen_MattAmmo     ; 9
        .word   Screen_MattParts     ; 10
        .word   Screen_Trade     ; 11
        .word   Screen_Supplies     ; 12
        .word   Screen_MapLeft     ; 13
        .word   Screen_MapRight     ; 14
        .word   Screen_Grassland     ; 15
        .word   Screen_Mountains     ; 16
        .word   Screen_WagonParty     ; 17
        .word   Screen_RiverCrossing     ; 18
        .word   Screen_Tombstone     ; 19
        .word   Screen_Arrival     ; 20
        .word   Screen_Arrival2     ; 21
        .word   Screen_HuntHelp     ; 22
        .word   Screen_Hunt     ; 23
        .word   Screen_HuntResult     ; 24
        .word   Screen_Columbia     ; 25
        .word   Screen_Columbia2     ; 26
        .word   Screen_Raft     ; 27
        .word   Screen_Boot     ; 28
        .word   Screen_Test     ; 29
        .word   Screen_Independence     ; 30
        .word   Screen_KansasRiver     ; 31
        .word   Screen_BigBlueRiver     ; 32
        .word   Screen_FortKearney     ; 33
        .word   Screen_ChimneyRock     ; 34
        .word   Screen_FortLaramie     ; 35
        .word   Screen_IndependenceRock     ; 36
        .word   Screen_SouthPass     ; 37
        .word   Screen_GreenRiver     ; 38
        .word   Screen_FortBridger     ; 39
        .word   Screen_SodaSprings     ; 40
        .word   Screen_FortHall     ; 41
        .word   Screen_SnakeRiver     ; 42
        .word   Screen_FortBoise     ; 43
        .word   Screen_BlueMountains     ; 44
        .word   Screen_FortWallaWalla     ; 45
        .word   Screen_TheDalles     ; 46
        .word   Screen_StoreIndependence     ; 47
        .word   Screen_StoreFortKearney     ; 48
        .word   Screen_StoreFortLaramie     ; 49
        .word   Screen_StoreFortBridger     ; 50
        .word   Screen_StoreFortHall     ; 51
        .word   Screen_StoreFortBoise     ; 52
        .word   Screen_StoreFortWallaWalla     ; 53

Screen_Title:
        .word   $8000, $00, BgPal_EEFC, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_TopTen:
        .word   $8800, $01, BgPal_EF08, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_PointsPeople:
        .word   $8C00, $01, BgPal_EF08, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_PointsItems:
        .word   $9000, $01, BgPal_EF08, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_Menu:
        .word   $8400, $00, BgPal_EEFC, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_MattStore:
        .word   $9800, $02, BgPal_EF16, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_MattOxen:
        .word   $9C00, $02, BgPal_EF16, SprPal_EE12
        .byte   $20, $04
        .word   RasterNone

Screen_MattFood:
        .word   $8000, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_MattClothing:
        .word   $8400, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_MattAmmo:
        .word   $8800, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_MattParts:
        .word   $8C00, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_Trade:
        .word   $9000, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_Supplies:
        .word   $9400, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_MapLeft:
        .word   $8000, $05, BgPal_EF36, SprPal_EEEA
        .byte   $22, $04
        .word   RasterNone

Screen_MapRight:
        .word   $8400, $05, BgPal_EF36, SprPal_EEEA
        .byte   $22, $04
        .word   RasterNone

Screen_Grassland:
        .word   $8800, $09, BgPal_EF3A, SprPal_EE2E
        .byte   $22, $04
        .word   RasterNone

Screen_Mountains:
        .word   $8C00, $0A, BgPal_EF4A, SprPal_EE2E
        .byte   $22, $04
        .word   RasterNone

Screen_WagonParty:
        .word   $9000, $0C, BgPal_EF5E, SprPal_EE12
        .byte   $22, $04
        .word   RasterNone

Screen_RiverCrossing:
        .word   $9C00, $78, BgPal_F1E4, SprPal_EEAE
        .byte   $25, $04
        .word   RasterNone

Screen_Tombstone:
        .word   $9400, $0E, BgPal_EF7E, SprPal_EEAE
        .byte   $22, $04
        .word   RasterNone

Screen_Arrival:
        .word   $8C00, $75, BgPal_F1A4, SprPal_EEAE
        .byte   $25, $04
        .word   RasterNone

Screen_Arrival2:
        .word   $9000, $75, BgPal_F1A4, SprPal_EEAE
        .byte   $25, $04
        .word   RasterNone

Screen_HuntHelp:
        .word   $9400, $01, BgPal_EF08, SprPal_EEAE
        .byte   $20, $04
        .word   RasterNone

Screen_Hunt:
        .word   $8000, $79, BgPal_F1C4, SprPal_EECA
        .byte   $21, $04
        .word   RasterNone

Screen_HuntResult:
        .word   $9800, $02, BgPal_EF16, SprPal_EE12
        .byte   $21, $04
        .word   RasterNone

Screen_Columbia:
        .word   $8400, $71, BgPal_F184, SprPal_EE12
        .byte   $25, $04
        .word   RasterNone

Screen_Columbia2:
        .word   $8800, $71, BgPal_F184, SprPal_EE12
        .byte   $25, $04
        .word   RasterNone

Screen_Raft:
        .word   $9800, $78, BgPal_F1E4, SprPal_EEAE
        .byte   $25, $04
        .word   RasterNone

Screen_Boot:
        .word   $9400, $08, BgPal_F1EE, SprPal_EEF0
        .byte   $25, $04
        .word   RasterNone

Screen_Test:
        .word   $8000, $00, BgPal_EEFC, SprPal_EEF0
        .byte   $20, $04
        .word   RasterNone

Screen_Independence:
        .word   $8000, $40, BgPal_EF88, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_KansasRiver:
        .word   $8400, $43, BgPal_EFA8, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_BigBlueRiver:
        .word   $8800, $46, BgPal_EFC8, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_FortKearney:
        .word   $8C00, $49, BgPal_EFE8, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_ChimneyRock:
        .word   $9000, $4C, BgPal_F008, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_FortLaramie:
        .word   $9400, $4F, BgPal_F028, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_IndependenceRock:
        .word   $9800, $52, BgPal_F048, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_SouthPass:
        .word   $9C00, $55, BgPal_F068, SprPal_EE12
        .byte   $23, $04
        .word   RasterNone

Screen_GreenRiver:
        .word   $8000, $58, BgPal_F088, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_FortBridger:
        .word   $8400, $5C, BgPal_F0A8, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_SodaSprings:
        .word   $8800, $5F, BgPal_F0C8, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_FortHall:
        .word   $8C00, $62, BgPal_F0E8, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_SnakeRiver:
        .word   $9000, $65, BgPal_F108, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_FortBoise:
        .word   $9400, $68, BgPal_F128, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_BlueMountains:
        .word   $9800, $6B, BgPal_F148, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_FortWallaWalla:
        .word   $9C00, $6E, BgPal_F164, SprPal_EE12
        .byte   $24, $04
        .word   RasterNone

Screen_TheDalles:
        .word   $8000, $71, BgPal_F184, SprPal_EE12
        .byte   $25, $04
        .word   RasterNone

Screen_StoreIndependence:
        .word   $8000, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortKearney:
        .word   $8400, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortLaramie:
        .word   $8800, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortBridger:
        .word   $8C00, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortHall:
        .word   $9000, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortBoise:
        .word   $9400, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

Screen_StoreFortWallaWalla:
        .word   $9800, $1D, BgPal_F1F2, SprPal_EE12
        .byte   $26, $04
        .word   RasterNone

SprPal_EE12:
        .word   $0000, $7FFF, $0000, $7FBC, $7F58, $6400, $1442, $318C
        .word   $6739, $4E73, $4966, $28A1, $2318, $7FC0

SprPal_EE2E:
        .word   $0000, $7FFF, $7FC0, $7DE0, $3925, $4566, $55A8, $6A0A
        .word   $7F14, $7FBB, $7C00, $5EF7, $2D6B, $0580, $00EC, $000C
        .word   $0000, $7FFF, $01B6, $22DF, $2EFF, $4F5F, $023C, $2BFF
        .word   $7FC0, $77BD, $6739, $6739, $5EF7, $56B5, $4210, $0130
        .word   $0000, $7FFF, $7DE0, $4100, $5940, $3D25, $3104, $620A
        .word   $4D87, $762B, $7E8D, $7F78, $7000, $39CE, $2108, $001C
        .word   $0000, $7FFF, $5017, $3417, $027F, $02C0, $0600, $0100
        .word   $3260, $21C0, $3524, $5800, $6739, $5C11, $444F, $0601

SprPal_EEAE:
        .word   $0000, $0800, $7FFF, $4632, $4D87, $0173, $0D4E, $7FFF
        .word   $3524, $5F9F, $3AC0, $41F0, $5EF7, $7EF2

SprPal_EECA:
        .word   $0000, $4D20, $40E0, $7F77, $7FFF, $5940, $7E6C, $318C
        .word   $7C84, $6739, $61EA, $2D04, $7D5F, $24E3, $3925, $4966

SprPal_EEEA:
        .word   $7C1F, $7FFF, $0000

SprPal_EEF0:
        .word   $0000, $7FFF, $7C00, $03E0, $001F

RasterNone:
        .word   $FFFF

BgPal_EEFC:
        .word   $0000, $7FFF, $0000, $7F14, $5145, $34C2

BgPal_EF08:
        .word   $0000, $4210, $318C, $6F7B, $7FFF, $0000, $2BFF

BgPal_EF16:
        .word   $0000, $7FFF, $4E7F, $4C13, $3013, $7EF3, $4546, $7FBB
        .word   $7F58, $762B, $6318, $4E73, $6F7F, $3104, $0000, $7C00

BgPal_EF36:
        .word   $0000, $7FFF

BgPal_EF3A:
        .word   $0000, $02C0, $7FFF, $0160, $2A00, $0000, $0300, $7F36

BgPal_EF4A:
        .word   $0000, $7FFF, $0234, $5C0E, $3417, $2417, $5C11, $0000
        .word   $0300, $7F36

BgPal_EF5E:
        .word   $0000, $7FFF, $4E73, $4145, $4D87, $7E6C, $7F9A, $3104
        .word   $7F7B, $5DE9, $7EDF, $01B6, $010E, $6FBF, $7DEF, $0000

BgPal_EF7E:
        .word   $0000, $7FFF, $0000, $56B5, $02C0

BgPal_EF88:
        .word   $0000, $7FFF, $641A, $51A7, $59C9, $61E9, $7736, $6739
        .word   $4210, $3924, $4200, $6C00, $3F3F, $0320, $3079, $0000

BgPal_EFA8:
        .word   $0000, $3F3F, $4340, $21C0, $0260, $3260, $3AC0, $01B6
        .word   $12BF, $5F9F, $3D25, $025D, $5C10, $7FFF, $6F7B, $0000

BgPal_EFC8:
        .word   $0000, $2D04, $3260, $3F3F, $4145, $22DF, $023C, $5F9F
        .word   $7FFF, $5C0E, $3AC0, $5540, $7BBD, $56B5, $7F57, $0000

BgPal_EFE8:
        .word   $0000, $7FFF, $6F7B, $5AD6, $5C11, $1017, $3F3F, $2A00
        .word   $5800, $39CE, $3946, $1100, $12BF, $6A0A, $7D5F, $0000

BgPal_F008:
        .word   $0000, $7EAB, $3F3F, $5940, $71A0, $34C0, $3400, $7E23
        .word   $180A, $7FFF, $4320, $3260, $6F7B, $66F6, $0000, $21C0

BgPal_F028:
        .word   $0000, $3925, $7F36, $7FFF, $01B5, $5C15, $77BD, $61A5
        .word   $2A00, $3DEF, $24E3, $762B, $7DE0, $3F3F, $7ED0, $0000

BgPal_F048:
        .word   $0000, $3260, $3925, $22DF, $01F9, $010E, $3F3F, $023C
        .word   $01B6, $5DE9, $294A, $5816, $3816, $7FFF, $4E73, $0000

BgPal_F068:
        .word   $0000, $3260, $5C12, $2417, $318C, $7FFF, $6B39, $3524
        .word   $65E9, $6E7F, $72F7, $4545, $3F3F, $77EA, $4320, $0000

BgPal_F088:
        .word   $0000, $7FFF, $4966, $12BF, $3F3F, $01F9, $0173, $22DF
        .word   $65E9, $1960, $6F7B, $5EF7, $59C8, $3AC0, $2A00, $0000

BgPal_F0A8:
        .word   $0000, $3F3F, $7FFF, $4017, $5C11, $0135, $4566, $3013
        .word   $6318, $28E3, $4D87, $7E8E, $1960, $7F57, $3260, $0000

BgPal_F0C8:
        .word   $0000, $6318, $7FFF, $5C11, $3C1E, $3F3F, $7FBB, $59C8
        .word   $3260, $4566, $7F14, $1500, $023C, $12BF, $5017, $0000

BgPal_F0E8:
        .word   $0000, $762B, $7ED0, $28E3, $3924, $1500, $3260, $6739
        .word   $7FFF, $001C, $3F3F, $69A6, $4017, $5260, $7FEB, $0000

BgPal_F108:
        .word   $0000, $3260, $4E60, $3F3F, $16BF, $5B9F, $318C, $6F7B
        .word   $7FFF, $4C00, $65E9, $7F77, $5187, $4017, $0000, $5C15

BgPal_F128:
        .word   $0000, $7FFF, $5EFF, $01D5, $3924, $2CE3, $7F9B, $61E9
        .word   $7FF7, $2A00, $7ED0, $1100, $0380, $295F, $4017, $0000

BgPal_F148:
        .word   $0000, $7FFF, $6F7B, $3F3F, $0234, $01B5, $3AC0, $0100
        .word   $2A00, $21C0, $6739, $39CE, $0000, $1084

BgPal_F164:
        .word   $0000, $5C15, $5DE9, $7E6C, $7FFF, $21C0, $7D4A, $5A60
        .word   $7EF2, $7E73, $56B5, $294A, $3F3F, $0135, $3925, $0000

BgPal_F184:
        .word   $0000, $01B6, $7FFF, $6739, $01F9, $7E8D, $59A8, $027E
        .word   $3925, $2AFF, $2D6B, $0173, $5EF7, $4E73, $7F36, $0000

BgPal_F1A4:
        .word   $0000, $3F3F, $5F9F, $069F, $1960, $01F9, $21C0, $1500
        .word   $3925, $2A00, $4566, $3260, $4017, $7FFF, $5C15, $0000

BgPal_F1C4:
        .word   $0000, $0600, $0340, $2CA0, $5120, $0160, $1D80, $2E40
        .word   $713F, $56B5, $39CE, $294A, $5BA3, $001C, $5400, $6E7F

BgPal_F1E4:
        .word   $0000, $7FFF, $0000, $22DF, $7EF2

BgPal_F1EE:
        .word   $0000, $7FFF

BgPal_F1F2:
        .word   $0000, $7FFF, $0000

; -----------------------------------------------------------------------------
; LcdInit - Initialise the LCD controller from LcdInitTable.
LcdInit:
        jsr     LcdTimingInit
        jsr     LcdReset
        ldy     #$00
@loop1:
        lda     LcdInitTable,y
        jsr     LcdWriteCommand
        iny
@loop2:
        lda     LcdInitTable,y
        cmp     #$FE
        beq     @skip1
        cmp     #$FF
        beq     @skip2
        jsr     LcdWriteData
        iny
        jmp     @loop2
@skip1:
        iny
        jmp     @loop1
@skip2:
        nop
        nop
        nop
        nop
        lda     VT_GPIO_4147
        ora     #$40
        sta     VT_GPIO_4147
        lda     VT_GPIO_414B
        ora     #$02
        sta     VT_GPIO_414B
@loop3:
        lda     PPUSTATUS
        and     #$80
        beq     @loop3
        lda     VT_GPIO_414B
        ora     #$02
        sta     VT_GPIO_414B
        lda     VT_GPIO_4147
        and     #$BF
        ora     #$20
        sta     VT_GPIO_4147
        lda     #$30
        sta     VT_GPIO_4155
        lda     #$1F
        sta     VT_GPIO_4157
        lda     #$FC
        sta     VT_GPIO_415A
        lda     #$0F
        sta     VT_GPIO_415B
        rts

; -----------------------------------------------------------------------------
; LcdReset - Pulse the LCD reset line.
LcdReset:
        jsr     LcdPortInit
        lda     VT_GPIO_414B
        ora     #$04
        sta     VT_GPIO_414B
        jsr     LcdDelayShort
        lda     VT_GPIO_414B
        and     #$FB
        sta     VT_GPIO_414B
        jsr     LcdDelayLong
        lda     VT_GPIO_414B
        ora     #$04
        sta     VT_GPIO_414B
        jsr     LcdDelayLong
        jsr     LcdDelayLong
        jsr     LcdDelayLong
        rts

; -----------------------------------------------------------------------------
; LcdPortInit - Set up the GPIO pins of the LCD bus.
LcdPortInit:
        lda     #$71
        sta     VT_GPIO_4144
        lda     #$71
        sta     VT_GPIO_4146
        lda     #$00
        sta     VT_GPIO_4155
        lda     VT_GPIO_414B
        ora     #$0E
        sta     VT_GPIO_414B
        lda     #$00
        sta     VT_GPIO_4156
        lda     VT_GPIO_414C
        ora     #$1F
        sta     VT_GPIO_414C
        lda     VT_GPIO_414F
        ora     #$1F
        sta     VT_GPIO_414F
        lda     #$00
        sta     VT_GPIO_4157
        lda     VT_41E4
        ora     #$FC
        sta     VT_41E4
        lda     VT_41E7
        ora     #$FC
        sta     VT_41E7
        lda     #$00
        sta     VT_GPIO_415A
        lda     VT_41E8
        ora     #$0F
        sta     VT_41E8
        lda     VT_41EB
        ora     #$0F
        sta     VT_41EB
        lda     #$00
        sta     VT_GPIO_415B
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rti_F2E6
unused_rti_F2E6:
        rti

; <<<< end of unused code

LcdTiming:
        .byte   $A0, $01, $78, $FF, $69, $0A, $66, $26, $00

; -----------------------------------------------------------------------------
; LcdTimingInit - Copy LcdTimings to $2040-$2049.
LcdTimingInit:
        lda     unused_rti_F2E6
        sta     VT_LCD_2040
        lda     LcdTiming
        sta     VT_LCD_2041
        lda     LcdTiming+1
        sta     VT_LCD_2042
        lda     LcdTiming+2
        sta     VT_LCD_2043
        lda     LcdTiming+3
        sta     VT_LCD_2044
        lda     LcdTiming+4
        sta     VT_LCD_2045
        lda     LcdTiming+5
        sta     VT_LCD_2046
        lda     LcdTiming+6
        sta     VT_LCD_2047
        lda     LcdTiming+7
        sta     VT_LCD_2048
        lda     LcdTiming+8
        sta     VT_LCD_2049
        rts

; -----------------------------------------------------------------------------
; LcdWriteCommand
LcdWriteCommand:
        jsr     LcdPutLowByte
        lda     #$00
        jsr     LcdPutHighByte
        lda     VT_GPIO_414B
        and     #$FD
        sta     VT_GPIO_414B
        lda     VT_GPIO_4147
        and     #$BF
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        ora     #$40
        sta     VT_GPIO_4147
        rts

; -----------------------------------------------------------------------------
; LcdWriteData
LcdWriteData:
        jsr     LcdPutLowByte
        lda     #$00
        jsr     LcdPutHighByte
        lda     VT_GPIO_414B
        ora     #$02
        sta     VT_GPIO_414B
        lda     VT_GPIO_4147
        and     #$BF
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        and     #$DF
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        ora     #$20
        sta     VT_GPIO_4147
        lda     VT_GPIO_4147
        ora     #$40
        sta     VT_GPIO_4147
        rts

; -----------------------------------------------------------------------------
; LcdDelayLong
LcdDelayLong:
        txa
        pha
        tya
        pha
        ldx     #$00
        ldy     #$2A
@loop1:
        dex
        bne     @loop1
        dey
        bne     @loop1
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; LcdDelayShort
LcdDelayShort:
        txa
        pha
        tya
        pha
        ldx     #$00
        ldy     #$0A
@loop1:
        dex
        bne     @loop1
        dey
        bne     @loop1
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; LcdPutLowByte
LcdPutLowByte:
        sta     lcdByte
        and     #$1F
        sta     VT_GPIO_414F
        lda     lcdByte
        and     #$E0
        lsr     a
        lsr     a
        lsr     a
        sta     lcdTmp
        lda     VT_41E7
        and     #$E3
        ora     lcdTmp
        sta     VT_41E7
        rts

; -----------------------------------------------------------------------------
; LcdPutHighByte
LcdPutHighByte:
        sta     lcdByte
        and     #$07
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        sta     lcdTmp
        lda     VT_41E7
        and     #$1F
        ora     lcdTmp
        sta     VT_41E7
        lda     lcdByte
        and     #$78
        lsr     a
        lsr     a
        lsr     a
        sta     VT_41EB
        lda     lcdByte
        and     #$80
        lsr     a
        lsr     a
        lsr     a
        sta     lcdTmp
        lda     VT_GPIO_4147
        and     #$EF
        ora     lcdTmp
        sta     VT_GPIO_4147
        rts

; register, value pairs sent to the LCD controller
LcdInitTable:
        .byte   $11, $FE
        .byte   $36, $60
        .byte   $FE, $3A
        .byte   $05, $FE
        .byte   $B2, $0C
        .byte   $0C, $00
        .byte   $33, $33
        .byte   $FE, $B7
        .byte   $35, $FE
        .byte   $BB, $35
        .byte   $FE, $C0
        .byte   $2C, $FE
        .byte   $C2, $01
        .byte   $FE, $C3
        .byte   $0B, $FE
        .byte   $C4, $20
        .byte   $FE, $C6
        .byte   $0F, $FE
        .byte   $D0, $A4
        .byte   $A1, $FE
        .byte   $E0, $D0
        .byte   $00, $0E
        .byte   $0E, $15
        .byte   $0D, $37
        .byte   $43, $46
        .byte   $07, $10
        .byte   $12, $18
        .byte   $19, $FE
        .byte   $E1, $D0
        .byte   $00, $05
        .byte   $0D, $0C
        .byte   $06, $2D
        .byte   $44, $3F
        .byte   $0C, $18
        .byte   $17, $18
        .byte   $19, $FE
        .byte   $2A, $00
        .byte   $00, $01
        .byte   $40, $FE
        .byte   $2B, $00
        .byte   $00, $00
        .byte   $EF, $FE
        .byte   $29, $FE
        .byte   $2C, $FF
        .byte   $AD, $44
        .byte   $41, $09
        .byte   $01, $8D
        .byte   $44, $41
        .byte   $AD, $47
        .byte   $41, $29
        .byte   $FE, $8D
        .byte   $47, $41
        .byte   $60

; -----------------------------------------------------------------------------
; BacklightOn
BacklightOn:
        lda     VT_GPIO_4144
        ora     #$01
        sta     VT_GPIO_4144
        lda     VT_GPIO_4147
        ora     #$01
        sta     VT_GPIO_4147
        rts

; -----------------------------------------------------------------------------
; SndDelay10
SndDelay10:
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        jsr     SndDelay
        rts

; -----------------------------------------------------------------------------
; SndDelay
SndDelay:
        txa
        pha
        ldx     #$00
@loop1:
        inx
        cpx     #$23
        bcc     @loop1
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; PlaySound - Send command A to the external sound chip.
PlaySound:
        sta     lastSound
        sta     sndShift
        lda     #$FE
        and     VT_4153
        sta     VT_4153
        lda     #$FD
        and     VT_4153
        sta     VT_4153
        jsr     SndDelay10
        lda     #$01
        ora     VT_4153
        sta     VT_4153
        jsr     SndDelay10
        lda     #$FE
        and     VT_4153
        sta     VT_4153
        jsr     SndDelay10
        ldx     #$00
@loop1:
        lda     sndShift
        and     #$01
        beq     @skip1
        lda     #$02
        ora     VT_4153
        sta     VT_4153
        jmp     @skip2
@skip1:
        lda     #$FD
        and     VT_4153
        sta     VT_4153
@skip2:
        jsr     SndDelay
        lda     #$01
        ora     VT_4153
        sta     VT_4153
        jsr     SndDelay
        lda     #$FE
        and     VT_4153
        sta     VT_4153
        lsr     sndShift
        inx
        cpx     #$08
        bcc     @loop1
        lda     #$FD
        and     VT_4153
        sta     VT_4153
        rts

; -----------------------------------------------------------------------------
; SecDelay
SecDelay:
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        rts

; -----------------------------------------------------------------------------
; SecStart - Protection chip: I2C-style start.
SecStart:
        lda     #$20
        ora     VT_GPIO_4148
        sta     secDirShadow
        sta     VT_GPIO_4148
        lda     #$10
        ora     VT_GPIO_4148
        sta     secDirShadow
        sta     VT_GPIO_4148
        lda     #$10
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        jsr     SecDelay
        lda     #$EF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        rts

; -----------------------------------------------------------------------------
; SecStop - Protection chip: stop.
SecStop:
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        lda     #$EF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$10
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        jsr     SecDelay
        jsr     SecDelay
        rts

; -----------------------------------------------------------------------------
; SecReadByte
SecReadByte:
        lda     #$EF
        and     VT_GPIO_4148
        sta     secDirShadow
        sta     VT_GPIO_4148
        lda     #$10
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$00
        sta     secShift
        ldx     #$00
@loop1:
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        asl     secShift
        lda     VT_GPIO_414B
        and     #$10
        beq     @skip1
        lda     secShift
        ora     #$01
        sta     secShift
@skip1:
        jsr     SecDelay
        jsr     SecDelay
        inx
        cpx     #$08
        bcc     @loop1
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecStop
        lda     secShift
        rts

; -----------------------------------------------------------------------------
; SecWriteByte
SecWriteByte:
        sta     secShift
        ldx     #$00
@loop1:
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     secShift
        and     #$80
        beq     @skip1
        lda     #$10
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jmp     @skip2
@skip1:
        lda     #$EF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
@skip2:
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        asl     secShift
        inx
        cpx     #$08
        bcc     @loop1
        lda     #$DF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$EF
        and     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        lda     #$20
        ora     VT_GPIO_414A
        sta     secPortShadow
        sta     VT_GPIO_414A
        jsr     SecDelay
        rts

; -----------------------------------------------------------------------------
; SecLongDelay
SecLongDelay:
        txa
        pha
        ldx     #$00
@loop1:
        jsr     SecDelay
        inx
        cpx     #$2D
        bcc     @loop1
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; SecTransact - Send secCmd and secChallenge, read secReply.
SecTransact:
        jsr     SecStart
        lda     secCmd
        jsr     SecWriteByte
        lda     secChallenge
        jsr     SecWriteByte
        jsr     SecStop
        jsr     SecLongDelay
        jsr     SecReadByte
        sta     secReply
        rts

; -----------------------------------------------------------------------------
; SecVerify - Zero if swapnibbles(reply)+challenge = 0.
SecVerify:
        lda     secReply
        asl     a
        asl     a
        asl     a
        asl     a
        sta     secShift
        lsr     secReply
        lsr     secReply
        lsr     secReply
        lsr     secReply
        lda     secReply
        ora     secShift
        clc
        adc     secChallenge
        rts

; -----------------------------------------------------------------------------
; CheckProtection - Runtime protection check; resets the console after 10 failures.
CheckProtection:
        lda     secRetry
        cmp     #$0A
        bcc     @skip1
        jmp     (DrawVersionDigits_txt+248)
@skip1:
        lda     #$80
        sta     secCmd
        jsr     SecTransact
        jsr     SecVerify
        bne     CheckProtection
        rts

SecSeed:
        .byte   $CA, $B3, $71, $89, $0D, $F6

; The developer's name, compared by the second protection check
DeveloperName:
        .byte   "Wellminds Technology"

; -----------------------------------------------------------------------------
; unused_CheckProtection2 - Second protection check, using the "Wellmind" part of the developer name as challenges. Never called.
unused_CheckProtection2:
        ldy     #$00
@loop1:
        lda     #$00
        sta     secRetry
@loop2:
        jsr     SecLongDelay
        lda     DeveloperName,y
        sta     secChallenge
        lda     #$80
        sta     secCmd
        jsr     SecTransact
        lda     secReply
        sta     secReplies,y
        inc     secRetry
        lda     secRetry
        cmp     #$0A
        bcc     @skip1
        pla
        pla
        jmp     (secFailVec1)
@skip1:
        jsr     SecVerify
        bne     @loop2
        iny
        cpy     #$08
        bcc     @loop1
        ldy     #$00
@loop3:
        lda     secReplies,y
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     secShift
        lda     secReplies,y
        asl     a
        asl     a
        asl     a
        asl     a
        ora     secShift
        clc
        adc     DeveloperName,y
        beq     @skip2
        pla
        pla
        jmp     (secFailVec2)
@skip2:
        iny
        cpy     #$08
        bcc     @loop3
        rts

; -----------------------------------------------------------------------------
; EeSdaOut
EeSdaOut:
        lda     VT_4150
        ora     #$08
        sta     VT_4150
        rts

; -----------------------------------------------------------------------------
; EeSdaIn
EeSdaIn:
        lda     VT_4151
        and     #$F7
        sta     VT_4151
        lda     VT_4152
        ora     #$08
        sta     VT_4152
        lda     VT_4150
        and     #$F7
        sta     VT_4150
        rts

; -----------------------------------------------------------------------------
; EeSclOut
EeSclOut:
        lda     VT_4150
        ora     #$04
        sta     VT_4150
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_EeSclIn
unused_EeSclIn:
        lda     VT_4150
        and     #$FB
        sta     VT_4150
        lda     VT_4152
        ora     #$04
        sta     VT_4152
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; EeSdaHigh
EeSdaHigh:
        lda     VT_4152
        ora     #$08
        sta     VT_4152
        rts

; -----------------------------------------------------------------------------
; EeSdaLow
EeSdaLow:
        lda     VT_4152
        and     #$F7
        sta     VT_4152
        rts

; -----------------------------------------------------------------------------
; EeSclHigh
EeSclHigh:
        lda     VT_4152
        ora     #$04
        sta     VT_4152
        rts

; -----------------------------------------------------------------------------
; EeSclLow
EeSclLow:
        lda     VT_4152
        and     #$FB
        sta     VT_4152
        rts

; -----------------------------------------------------------------------------
; EeStart
EeStart:
        jsr     EeSdaHigh
        jsr     EeSclHigh
        jsr     EeSdaLow
        jsr     EeSclLow
        rts

; -----------------------------------------------------------------------------
; EeStop
EeStop:
        jsr     EeSclLow
        jsr     EeSdaLow
        jsr     EeSclHigh
        jsr     EeSdaHigh
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_EeSendAck
unused_EeSendAck:
        jsr     EeSdaLow
        jsr     EeSclHigh
        jsr     EeSclLow
        jsr     EeSdaHigh
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; EeSendNak
EeSendNak:
        jsr     EeSdaHigh
        jsr     EeSclHigh
        jsr     EeSclLow
        rts

; -----------------------------------------------------------------------------
; EeGetAck
EeGetAck:
        jsr     EeSdaHigh
        jsr     EeSclHigh
        lda     VT_4152
        and     #$08
        sta     eeAck
        jsr     EeSclLow
        rts

; -----------------------------------------------------------------------------
; EeShiftOut
EeShiftOut:
        lda     #$08
        sta     eeBits
@loop1:
        asl     eeShift
        bcs     @skip1
        jsr     EeSdaLow
        jsr     EeSclHigh
        jsr     EeSclLow
        jmp     @skip2
@skip1:
        jsr     EeSdaHigh
        jsr     EeSclHigh
        jsr     EeSclLow
@skip2:
        dec     eeBits
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; EepromWrite - Write eeData to eePage:eeAddr.
EepromWrite:
        txa
        pha
        tya
        pha
        jsr     EeSdaOut
        jsr     EeSclOut
        jsr     EeStart
        lda     eePage
        asl     a
        ora     #$A0
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        lda     eeAddr
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        lda     eeData
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        jsr     EeStop
        ldy     #$02
        jsr     EeWriteDelay
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; EeShiftIn
EeShiftIn:
        lda     #$08
        sta     eeBits
@loop1:
        jsr     EeSclHigh
        lda     VT_4153
        lda     VT_4153
        and     #$08
        bne     @skip1
        clc
        rol     eeShift
        jmp     @skip2
@skip1:
        sec
        rol     eeShift
@skip2:
        jsr     EeSclLow
        dec     eeBits
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; EepromRead - Read eePage:eeAddr into eeData.
EepromRead:
        txa
        pha
        tya
        pha
        jsr     EeSdaOut
        jsr     EeSclOut
        jsr     EeStart
        lda     eePage
        asl     a
        ora     #$A0
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        lda     eeAddr
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        jsr     EeStart
        lda     eePage
        asl     a
        ora     #$A1
        sta     eeShift
        jsr     EeShiftOut
        jsr     EeGetAck
        jsr     EeSdaIn
        jsr     EeShiftIn
        jsr     EeSendNak
        jsr     EeStop
        lda     eeShift
        sta     eeData
        pla
        tay
        pla
        tax
        rts

; -----------------------------------------------------------------------------
; EeWriteDelay
EeWriteDelay:
        ldx     #$00
@loop1:
        nop
        nop
        inx
        bne     @loop1
        dey
        bpl     EeWriteDelay
        rts

; -----------------------------------------------------------------------------
; EepromFormat - Erase the save chip and write the $AA/$55 signature.
EepromFormat:
        jsr     ShowErasingScreen
        lda     #$00
        sta     eeAddr
        sta     eePage
        tay
@loop1:
        lda     #$00
        sta     eeData
        jsr     j_EepromWrite
        inc     eeAddr
        iny
        bne     @loop1
        inc     eePage
        lda     eePage
        cmp     #$02
        bcc     @loop1
        lda     #$01
        sta     eePage
        lda     #$FE
        sta     eeAddr
        lda     #$AA
        sta     eeData
        jsr     j_EepromWrite
        lda     #$01
        sta     eePage
        lda     #$FF
        sta     eeAddr
        lda     #$55
        sta     eeData
        jsr     j_EepromWrite
        jsr     ResetTopTen
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_EepromCheckFormat - Format the chip if the signature is missing.
unused_EepromCheckFormat:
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
        jsr     EepromFormat
@exit:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; SaveGame - Write everything in SaveLayout to the EEPROM.
SaveGame:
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
        lda     #$01
        sta     eePage
        lda     #$F0
        sta     eeAddr
        lda     #$AA
        sta     eeData
        jsr     j_EepromWrite
        lda     savedMode
        sta     mode
        lda     savedSubmode
        sta     submode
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
        lda     (ptr1),y
        sta     eeData
        jsr     j_EepromWrite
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
        bne     @skip3
@skip2:
        lda     ptr0
        cmp     #$80
        bcc     @loop1
@skip3:
        lda     #$01
        sta     eePage
        lda     #$F0
        sta     eeAddr
        lda     #$AA
        sta     eeData
        jsr     j_EepromWrite
        lda     #$01
        sta     eePage
        lda     #$F1
        sta     eeAddr
        lda     #$55
        sta     eeData
        jsr     j_EepromWrite
        rts

; -----------------------------------------------------------------------------
; SaveTopTen
SaveTopTen:
        lda     #$00
        sta     eeAddr
        lda     #$00
        sta     eePage
        lda     #$AA
        sta     eeData
        jsr     j_EepromWrite
        lda     #$01
        sta     eeAddr
        lda     #$00
        sta     eePage
        ldy     #$00
@loop1:
        lda     topNames,y
        sta     eeData
        jsr     j_EepromWrite
        inc     eeAddr
        iny
        cpy     #$BE
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; ShowErasingScreen
ShowErasingScreen:
        lda     mode
        cmp     #$06
        beq     @exit
        lda     #SCR_TOP_TEN
        sta     screenId
        jsr     j_LoadScreenPalettes
        jsr     Far_ClearTileMap
        lda     #MSG_QUIT
        sta     msgGroup
        lda     #$00
        sta     msgSub
        lda     #$05
        sta     msgItem
        jsr     Far_DrawMessage
        jsr     Far_UploadTileMap
        jsr     Far_ShowScreen
@exit:
        rts

; -----------------------------------------------------------------------------
; ResetTopTen - Restore the default Top Ten.
ResetTopTen:
        ldx     #$00
@loop1:
        lda     DefaultTopNames,x
        sta     topNames,x
        inx
        cpx     #$A0
        bcc     @loop1
        ldx     #$00
@loop2:
        lda     DefaultTopScores,x
        sta     topScores,x
        inx
        cpx     #$14
        bcc     @loop2
        ldx     #$00
@loop3:
        lda     DefaultTopRatings,x
        sta     topRatings,x
        inx
        cpx     #$0A
        bcc     @loop3
        stx     saveState
        jsr     j_SaveTopTen
        rts

; -----------------------------------------------------------------------------
; RESET
RESET:
        ldx     #$FF
        txs
        jsr     BacklightOn
        jsr     j_InitMemory
        jsr     InitPpu
        lda     VT_411F
        and     #$FD
        ora     #$01
        sta     VT_411F
        ldy     #$00
@loop1:
        lda     #$00
        sta     secRetry
@loop2:
        jsr     SecLongDelay
        lda     SecSeed,y
        sta     secChallenge
        lda     #$80
        sta     secCmd
        jsr     SecTransact
        lda     secReply
        sta     secReplies,y
        inc     secRetry
        lda     secRetry
        cmp     #$0A
        bcc     @skip1
        pla
        pla
        jmp     (secFailVec1)
@skip1:
        jsr     SecVerify
        bne     @loop2
        iny
        cpy     #$06
        bcc     @loop1
        ldy     #$00
@loop3:
        lda     secReplies,y
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     secShift
        lda     secReplies,y
        asl     a
        asl     a
        asl     a
        asl     a
        ora     secShift
        clc
        adc     SecSeed,y
        beq     @skip2
        pla
        pla
        jmp     (secFailVec2)
@skip2:
        iny
        cpy     #$06
        bcc     @loop3
        jsr     InitGameState
        jsr     LcdInit
        jsr     InitGpio
        jsr     CheckDemoStrap
        jsr     CheckTestMode
        lda     #SND_STOP
        jsr     j_PlaySound
        jsr     j_WaitFrame
        lda     #SND_STOP
        jsr     j_PlaySound
@loop4:
        jsr     MainDispatch
        jmp     @loop4

; -----------------------------------------------------------------------------
; MainDispatch - Run the current mode/submode.
MainDispatch:
        lda     mode
        asl     a
        tay
        lda     ModeTable,y
        sta     ptr0
        lda     ModeTable+1,y
        sta     ptr0Hi
        lda     submode
        asl     a
        asl     a
        tay
        lda     (ptr0),y
        sta     ptr1
        iny
        lda     (ptr0),y
        sta     ptr1Hi
        iny
        lda     (ptr0),y
        sta     dataBank
        lda     dataBank
        sta     VT_PRGA000
        sta     bankA000
        jmp     (ptr1)

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_rts_FBC7
unused_rts_FBC7:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; InitGameState
InitGameState:
        lda     #MODE_SETUP
        sta     mode
        lda     #$19
        sta     submode
        rts

; -----------------------------------------------------------------------------
; InitPpu
InitPpu:
        lda     #$06
        sta     PPUMASK
        sta     r_2001
        lda     #$00
        sta     PPUSTATUS
        lda     #$08
        sta     VT369_SPRMODE
        sta     r_201D
        lda     #$0B
        sta     VT369_ENHANCED
        sta     r_201E
        lda     #$88
        sta     VT_PRG_MODE
        lda     #$80
        sta     $07DA
        sta     r_2010
        lda     #$00
        sta     VT_201F
        lda     #$C0
        sta     JOY2_FRAME
        rts

; -----------------------------------------------------------------------------
; InitGpio
InitGpio:
        lda     VT_GPIO_414C
        and     #$9F
        sta     VT_GPIO_414C
        lda     VT_GPIO_414F
        ora     #$60
        sta     VT_GPIO_414F
        lda     VT_41E8
        ora     #$3F
        sta     VT_41E8
        lda     VT_41EB
        ora     #$C0
        sta     VT_41EB
        lda     VT_4150
        and     #$8F
        ora     #$03
        sta     VT_4150
        lda     VT_4153
        ora     #$70
        sta     VT_4153
        rts

; -----------------------------------------------------------------------------
; CheckDemoStrap - GPIO $4153 bit 4 low at power-on = Try-Me demo mode.
CheckDemoStrap:
        lda     VT_4153
        and     #$10
        bne     @exit
        ora     #$FF
        sta     demoMode
        lda     #$1E
        sta     demoFrames
        lda     #$0D
        sta     demoBlocks
@exit:
        rts

; -----------------------------------------------------------------------------
; DemoTimer - Try-Me mode: switch off after 13 half-seconds.
DemoTimer:
        lda     demoMode
        beq     @exit
        dec     demoFrames
        bne     @exit
        lda     #$1E
        sta     demoFrames
        dec     demoBlocks
        bne     @exit
@loop1:
        lda     #SND_POWEROFF
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; IdleTimer - Auto power-off after inactivity; saves a running game first.
IdleTimer:
        lda     keys
        ora     keysGpio
        bne     @skip2
        dec     idleFrames
        bne     @exit
        dec     idleBlocks
        bne     @exit
        lda     mode
        sta     savedMode
        lda     submode
        sta     savedSubmode
        lda     mode
        cmp     #$01
        beq     @skip1
        cmp     #$02
        bne     @loop1
@skip1:
        jsr     j_SaveGame
@loop1:
        lda     #SND_POWEROFF
        jsr     j_PlaySound
        ldy     #$06
        jsr     j_WaitFrames
        jmp     @loop1
@skip2:
        lda     #$10
        sta     idleFrames
        lda     #$0E
        sta     idleBlocks
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckTestMode - Y + Up held at power-on enters the factory test.
CheckTestMode:
        jsr     ReadJoypad
        lda     joy
        cmp     #$88
        bne     @exit
        lda     #MODE_TEST
        sta     mode
        lda     #$00
        sta     submode
@exit:
        rts

; Main dispatcher: mode, then submode
ModeTable:
        .word   ModeSetup
        .word   ModeTrail
        .word   ModeLandmark
        .word   ModeSizeup
        .word   ModeHunt
        .word   ModeColumbia
        .word   ModeTest

ModeSetup:
        entry   $30, Bank30::Scr_Title
        entry   $30, Bank30::Scr_TrailIntro
        entry   $30, Bank30::Scr_ContinueYN
        entry   $30, Bank30::Scr_LearnPoints
        entry   $30, Bank30::Scr_ContinueGame
        entry   $30, Bank30::Scr_Occupation
        entry   $30, Bank30::Scr_NameLeader
        entry   $30, Bank30::Scr_OccupationHelp
        entry   $30, Bank30::Scr_StartMonth
        entry   $30, Bank30::Scr_StartMonthHelp
        entry   $30, Bank30::Scr_BeforeLeaving
        entry   $30, Bank30::Scr_MattHello
        entry   $30, Bank30::Scr_MattStore
        entry   $30, Bank30::Scr_MattOxen
        entry   $30, Bank30::Scr_MattFood
        entry   $30, Bank30::Scr_MattClothing
        entry   $30, Bank30::Scr_MattAmmo
        entry   $30, Bank30::Scr_MattParts
        entry   $30, Bank30::Scr_MattCheckout
        entry   $31, Bank31::Scr_LeaderName
        entry   $31, Bank31::Scr_Name2
        entry   $31, Bank31::Scr_Name3
        entry   $31, Bank31::Scr_Name4
        entry   $31, Bank31::Scr_Name5
        entry   $31, Bank31::Scr_NamesDone
        entry   $30, Bank30::Scr_Boot

ModeTrail:
        entry   $31, Bank31::Scr_Landmark
        entry   $31, Bank31::Scr_LandmarkMenu
        entry   $31, Bank31::Scr_TrailMenu
        entry   $31, Bank31::Scr_NoBullets
        entry   $31, Bank31::Scr_AfterRest

ModeLandmark:
        entry   $32, Bank32::Scr_Travel
        entry   $32, Bank32::Scr_None1
        entry   $32, Bank32::Scr_None2
        entry   $32, Bank32::Scr_None3
        entry   $32, Bank32::Scr_None4
        entry   $36, Bank36::Scr_River
        entry   $36, Bank36::Scr_RiverMenu
        entry   $36, Bank36::Scr_RiverHelp
        entry   $36, Bank36::Scr_RiverFord
        entry   $36, Bank36::Scr_RiverCaulk
        entry   $36, Bank36::Scr_RiverFerryAsk
        entry   $36, Bank36::Scr_RiverWait
        entry   $36, Bank36::Scr_RiverFerry
        entry   $37, Bank37::Scr_Tombstone
        entry   $37, Bank37::Scr_Arrival
        entry   $37, Bank37::Scr_Arrival2
        entry   $37, Bank37::Scr_Points
        entry   $37, Bank37::Scr_TopTen
        entry   $37, Bank37::Scr_Fork
        entry   $37, Bank37::Scr_BarlowToll
        entry   $37, Bank37::Scr_Quit
        entry   $37, Bank37::Scr_MustTrade

ModeSizeup:
        entry   $33, Bank33::Scr_CheckSupplies
        entry   $33, Bank33::Scr_ChangePace
        entry   $33, Bank33::Scr_PaceHelp
        entry   $33, Bank33::Scr_ChangeRations
        entry   $33, Bank33::Scr_Rest
        entry   $33, Bank33::Scr_Talk
        entry   $33, Bank33::Scr_FortStore
        entry   $33, Bank33::Scr_BuyOxen
        entry   $33, Bank33::Scr_BuyClothing
        entry   $33, Bank33::Scr_BuyAmmo
        entry   $33, Bank33::Scr_BuyWheels
        entry   $33, Bank33::Scr_BuyAxles
        entry   $33, Bank33::Scr_BuyTongues
        entry   $33, Bank33::Scr_BuyFood
        entry   $34, Bank34::Scr_Trade
        entry   $33, Bank33::Scr_Map

ModeHunt:
        entry   $35, Bank35::Scr_HuntIntro
        entry   $35, Bank35::Scr_Hunt
        entry   $35, Bank35::Scr_HuntResult

ModeColumbia:
        entry   $37, Bank37::Scr_ColumbiaIntro
        entry   $37, Bank37::Scr_ColumbiaIntro2
        entry   $36, Bank36::Scr_RaftColumbia

ModeTest:
        entry   $37, Bank37::Scr_Test
        entry   $37, Bank37::Scr_TestColors
        entry   $37, Bank37::Scr_TestEeAddr
        entry   $37, Bank37::Scr_TestEeWrite
        entry   $37, Bank37::Scr_TestEeRead

; Per-frame handler: mode, then submode
NmiModeTable:
        .word   NmiModeSetup
        .word   NmiModeTrail
        .word   NmiModeLandmark
        .word   NmiModeSizeup
        .word   NmiModeHunt
        .word   NmiModeColumbia
        .word   NmiModeTest

NmiModeSetup:
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_Title
        .word   Nmi_None
        .word   Nmi_ContinueYN
        .word   Nmi_None
        .word   Nmi_ContinueGame
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_StoreMenu
        .word   Nmi_StoreMenu2
        .word   Nmi_StoreMenu3
        .word   Nmi_StoreMenu4
        .word   Nmi_StoreMenu5
        .word   Nmi_None
        .word   Nmi_Popup0
        .word   Nmi_Timer1
        .word   Nmi_Timer2
        .word   Nmi_Timer3
        .word   Nmi_Timer4
        .word   Nmi_None
        .word   Nmi_None

NmiModeTrail:
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None

NmiModeLandmark:
        .word   Nmi_Travel
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None

NmiModeSizeup:
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_BuyDigits1
        .word   Nmi_BuyDigits2
        .word   Nmi_BuyDigits3
        .word   Nmi_BuyDigits4
        .word   Nmi_BuyDigits5
        .word   Nmi_BuyDigits6
        .word   Nmi_BuyDigits7
        .word   Nmi_BlinkPopup
        .word   Nmi_AnimTimer

NmiModeHunt:
        .word   Nmi_None
        .word   Nmi_Hunt
        .word   Nmi_None

NmiModeColumbia:
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_AnimTimer2

NmiModeTest:
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   Nmi_None
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .word   DrawVersionDigits_txt+251
        .res    1, $FF

; Build date and time shown by the factory test (it prints the last eight digits)
BuildDate:
        .byte   "2017"

DrawVersionDigits_txt:
        .byte   $31, $32, $30, $31, $31, $30, $33, $39, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte   $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $DA, $EA
        .byte   $DB, $EA, $E6, $EA, $E7, $EA

.segment "VECTORS"
        .word   NMI, RESET, IRQ
