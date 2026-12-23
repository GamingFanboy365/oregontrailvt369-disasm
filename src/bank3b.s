; =============================================================================
; Bank $3B: library called through the trampolines in bank $3D/$3E
; =============================================================================

.segment "BANK3B"
.scope Bank3B
BANK = $3B


; -----------------------------------------------------------------------------
; DrawMessage - Draw message msgGroup/msgSub/msgItem.
DrawMessage:
        lda     msgGroup
        asl     a
        tax
        lda     MsgDirectory,x
        sta     textPtr
        inx
        lda     MsgDirectory,x
        sta     textPtrHi
        lda     msgSub
        asl     a
        tay
        lda     (textPtr),y
        sta     textPtr2
        iny
        lda     (textPtr),y
        sta     textPtr2Hi
        lda     msgItem
        asl     a
        asl     a
        tay
        lda     (textPtr2),y
        sta     textPtr
        iny
        lda     (textPtr2),y
        sta     textPtrHi
        iny
        lda     (textPtr2),y
        sta     dataBank
        lda     dataBank
        sta     VT_PRG8000
        sta     bank8000
        iny
        lda     (textPtr2),y
        sta     altFont
        ldy     #$00
        lda     (textPtr),y
        sta     blkX
        iny
        lda     (textPtr),y
        sta     blkY
        iny
        lda     (textPtr),y
        sta     blkW
        iny
        lda     (textPtr),y
        sta     blkH
        lda     textPtr
        clc
        adc     #$04
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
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
        lda     #$00
        sta     textCol
        sta     textRow
        lda     altFont
        beq     @skip1
        lda     #<FontMapAlt
        sta     fontMap
        lda     #>FontMapAlt
        sta     fontMapHi
        bne     @loop1
@skip1:
        lda     #<FontMap
        sta     fontMap
        lda     #>FontMap
        sta     fontMapHi
@loop1:
        lda     fontMap
        sta     glyphEntry
        lda     fontMapHi
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip2
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip5
@skip2:
        cmp     #$80
        bne     @skip4
        lda     altFont
        beq     @skip3
        lda     #<GlyphTilesAltSpace
        sta     glyphPtr
        lda     #>GlyphTilesAltSpace
        sta     glyphPtrHi
        bne     @join1
@skip3:
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @join1
@skip4:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip5:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@join1:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     blkW
        bcs     @skip6
        jmp     @loop1
@skip6:
        lda     #$00
        sta     textCol
        inc     textRow
        lda     textRow
        cmp     blkH
        bcs     @exit
        lda     mapPtr
        sec
        sbc     blkW
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     mapPtr
        clc
        adc     #$20
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawDate - Draw "Mon. dd, yyyy" at mapPtr.
DrawDate:
        lda     altFont
        beq     @skip1
        lda     #<FontMapAlt
        sta     fontMap
        lda     #>FontMapAlt
        sta     fontMapHi
        lda     #<DigitGlyphsAlt
        sta     digitFont
        lda     #>DigitGlyphsAlt
        sta     digitFontHi
        lda     #<DateGlyphsAlt
        sta     commaGlyph
        lda     #>DateGlyphsAlt
        sta     commaGlyphHi
        bne     @skip2
@skip1:
        lda     #<FontMap
        sta     fontMap
        lda     #>FontMap
        sta     fontMapHi
        lda     #<DigitGlyphs
        sta     digitFont
        lda     #>DigitGlyphs
        sta     digitFontHi
        lda     #<DateGlyphs
        sta     commaGlyph
        lda     #>DateGlyphs
        sta     commaGlyphHi
@skip2:
        jsr     DayToMonth
        jsr     DrawMonth
        jsr     DrawDay
        jsr     DrawYear
        rts

; -----------------------------------------------------------------------------
; DrawMonth
DrawMonth:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #$00
        sta     textCol
        lda     monthIdx
        asl     a
        asl     a
        asl     a
        clc
        adc     #<MonthNames
        sta     textPtr
        lda     #>MonthNames
        adc     #$00
        sta     textPtrHi
@loop1:
        lda     fontMap
        sta     glyphEntry
        lda     fontMapHi
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip4
@skip1:
        cmp     #$80
        bne     @skip3
        lda     altFont
        beq     @skip2
        lda     #<GlyphTilesAltSpace
        sta     glyphPtr
        lda     #>GlyphTilesAltSpace
        sta     glyphPtrHi
        bne     @join1
@skip2:
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @join1
@skip3:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip4:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@join1:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        ldx     monthIdx
        cpx     #$05
        beq     @join2
        cpx     #$06
        beq     @join2
        cpx     #$08
        bne     @skip5
@join2:
        cmp     #$05
        bcs     @exit
        jmp     @loop1
@skip5:
        cmp     #$04
        bcs     @exit
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawDay
DrawDay:
        lda     dayOfMonth
        sta     divNum
        lda     #$00
        sta     divNumHi
        lda     #$0A
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit3
        lda     divRem
        sta     digit2
        lda     #$02
        sta     digitIdx
@loop1:
        ldy     digitIdx
        lda     digit5,y
        asl     a
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
        sta     glyphEntryHi
        ldy     #$02
        cpy     digitIdx
        bne     @skip1
        lda     digit5,y
        beq     @skip2
@skip1:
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
@skip2:
        inc     digitIdx
        lda     digitIdx
        cmp     #$04
        bcc     @loop1
        rts

DateGlyphs:
        .word   GlyphTiles+62, GlyphTiles+1, GlyphTiles+8

DateGlyphsAlt:
        .word   GlyphTilesSpace+69, GlyphTilesSpace+8, GlyphTilesSpace+15

; -----------------------------------------------------------------------------
; DrawYear - ", 18" and the two year digits.
DrawYear:
        ldx     #$00
@loop1:
        ldy     #$00
        lda     (commaGlyph),y
        sta     glyphEntry
        iny
        lda     (commaGlyph),y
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
        lda     commaGlyph
        clc
        adc     #$02
        sta     commaGlyph
        lda     commaGlyphHi
        adc     #$00
        sta     commaGlyphHi
        inx
        cpx     #$03
        bcc     @loop1
        lda     yearLo
        sec
        sbc     #$08
        sta     divNum
        lda     yearHi
        sec
        sbc     #$07
        sta     divNumHi
        lda     #$0A
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit3
        lda     divRem
        sta     digit2
        lda     #$02
        sta     digitIdx
@loop2:
        ldy     digitIdx
        lda     digit5,y
        asl     a
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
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
        inc     digitIdx
        lda     digitIdx
        cmp     #$04
        bcc     @loop2
        lda     altFont
        beq     @skip1
        lda     #<GlyphTilesAltSpace
        sta     glyphEntry
        lda     #>GlyphTilesAltSpace
        bne     @skip2
@skip1:
        lda     #<GlyphTilesSpace
        sta     glyphEntry
        lda     #>GlyphTilesSpace
@skip2:
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
@loop3:
        sta     (mapPtr),y
        iny
        cpy     #$04
        bcc     @loop3
        rts

; -----------------------------------------------------------------------------
; ClearTileMap
ClearTileMap:
        lda     #$00
        sta     mapPtr
        lda     #$08
        sta     mapPtrHi
        ldx     #$04
        lda     #$00
        tay
@loop1:
        sta     (mapPtr),y
        iny
        bne     @loop1
        inc     mapPtrHi
        dex
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; BinToDigits - num32 -> six decimal digits.
BinToDigits:
        lda     num32
        sta     div32Num
        lda     num32_1
        sta     div32Num1
        lda     num32_2
        sta     div32Num2
        lda     num32_3
        sta     div32Num3
        lda     #$A0
        sta     div32Den
        lda     #$86
        sta     div32Den1
        lda     #$01
        sta     div32Den2
        lda     #$00
        sta     div32Den3
        jsr     j_Divide32
        lda     div32Num
        sta     digit5
        lda     div32Rem
        sta     div32Num
        lda     div32Rem1
        sta     div32Num1
        lda     div32Rem2
        sta     div32Num2
        lda     div32Rem3
        sta     div32Num3
        lda     #$10
        sta     div32Den
        lda     #$27
        sta     div32Den1
        lda     #$00
        sta     div32Den2
        lda     #$00
        sta     div32Den3
        jsr     j_Divide32
        lda     div32Num
        sta     digit4
        lda     div32Rem
        sta     divNum
        lda     div32Rem1
        sta     divNumHi
        lda     #$E8
        sta     divDen
        lda     #$03
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit3
        lda     divRem
        sta     divNum
        lda     divRemHi
        sta     divNumHi
        lda     #$64
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit2
        lda     divRem
        sta     divNum
        lda     divRemHi
        sta     divNumHi
        lda     #$0A
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit1
        lda     divRem
        sta     digit0
        rts

; -----------------------------------------------------------------------------
; DrawMoneyRight - Draw num32 cents as dollars, right to left.
DrawMoneyRight:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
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
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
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
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     #<GlyphTilesDot
        sta     glyphEntry
        lda     #>GlyphTilesDot
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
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
        jsr     DrawMoneyR2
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
        jsr     DrawMoneyR3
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
        jsr     DrawMoneyR4
        jmp     @join2
@skip2:
        jsr     DrawMoneyR5
@join2:
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     #<GlyphTilesDollar
        sta     glyphEntry
        lda     #>GlyphTilesDollar
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DrawMoneyR1
DrawMoneyR1:
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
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
; DrawMoneyR2
DrawMoneyR2:
        jsr     DrawMoneyR1
        rts

; -----------------------------------------------------------------------------
; DrawMoneyR3
DrawMoneyR3:
        jsr     DrawMoneyR2
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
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
        rts

; -----------------------------------------------------------------------------
; DrawMoneyR4
DrawMoneyR4:
        jsr     DrawMoneyR3
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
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
        rts

; -----------------------------------------------------------------------------
; DrawMoneyR5
DrawMoneyR5:
        jsr     DrawMoneyR4
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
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
        rts

; -----------------------------------------------------------------------------
; DrawNumberRight - Draw num32 right-aligned at mapPtr.
DrawNumberRight:
        lda     altFont
        beq     @skip1
        lda     #<DigitGlyphsAlt
        sta     digitFont
        lda     #>DigitGlyphsAlt
        sta     digitFontHi
        lda     #<GlyphTilesAltSpace
        sta     glyphEntry
        lda     #>GlyphTilesAltSpace
        bne     @skip2
@skip1:
        lda     #<DigitGlyphs
        sta     digitFont
        lda     #>DigitGlyphs
        sta     digitFontHi
        lda     #<GlyphTilesSpace
        sta     glyphEntry
        lda     #>GlyphTilesSpace
@skip2:
        sta     glyphEntryHi
        lda     moneyWide
        beq     @skip3
        lda     #$00
        sta     moneyWide
        lda     #$02
        bne     @skip4
@skip3:
        lda     #$04
@skip4:
        sta     textIndent
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     mapPtr
        sec
        sbc     textIndent
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        ldy     #$00
        lda     (glyphEntry),y
@loop1:
        sta     (mapPtr),y
        iny
        cpy     textIndent
        bcc     @loop1
        lda     mapPtr
        clc
        adc     textIndent
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     num32
        sec
        sbc     #$0A
        sta     cmp32
        bcs     @join1
        lda     num32_1
        bne     @join1
        jsr     DrawNumR1
        jmp     @exit
@join1:
        lda     num32
        sec
        sbc     #$64
        sta     cmp32
        bcs     @join2
        lda     num32_1
        bne     @join2
        jsr     DrawNumR2
        jmp     @exit
@join2:
        lda     num32
        sec
        sbc     #$E8
        sta     cmp32
        lda     num32_1
        sbc     #$03
        sta     cmp32_1
        bcs     @skip5
        jsr     DrawNumR3
        jmp     @exit
@skip5:
        jsr     DrawNumR4
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawNumR4
DrawNumR4:
        jsr     DrawNumR3
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     digit3
        asl     a
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DrawNumR3
DrawNumR3:
        jsr     DrawNumR2
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     digit2
        asl     a
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DrawNumR2
DrawNumR2:
        jsr     DrawNumR1
        lda     mapPtr
        sec
        sbc     #$01
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     digit1
        asl     a
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DrawNumR1
DrawNumR1:
        lda     digit0
        asl     a
        tax
        tay
        lda     (digitFont),y
        sta     glyphEntry
        iny
        lda     (digitFont),y
        sta     glyphEntryHi
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
        rts

; -----------------------------------------------------------------------------
; DayToMonth - dayOfYear -> monthIdx, dayOfMonth.
DayToMonth:
        lda     yearLo
        sec
        sbc     #$38
        tax
        lda     LeapTable,x
        sta     leapIdx
        asl     a
        tax
        lda     MonthLengths,x
        sta     ptr0
        inx
        lda     MonthLengths,x
        sta     ptr0Hi
        lda     dayOfYear
        sta     tmpA
        sta     tmpC
        lda     dayOfYearHi
        sta     tmpB
        sta     tmpD
        ldy     #$00
@loop1:
        lda     tmpA
        sec
        sbc     (ptr0),y
        sta     tmpA
        lda     tmpB
        sbc     #$00
        sta     tmpB
        bpl     @skip1
@loop2:
        lda     tmpA
        clc
        adc     (ptr0),y
        jmp     @join2
@skip1:
        bne     @join1
        lda     tmpA
        beq     @loop2
        lda     tmpC
        cmp     (ptr0),y
        bcs     @join1
        ldx     tmpD
        beq     @join2
@join1:
        lda     tmpA
        sta     tmpC
        lda     tmpB
        sta     tmpD
        iny
        bne     @loop1
        lda     #$01
        iny
@join2:
        sta     dayOfMonth
        sty     monthIdx
        rts

; -----------------------------------------------------------------------------
; WrapYear - Carry dayOfYear into the next year.
WrapYear:
        lda     leapIdx
        asl     a
        tax
        lda     dayOfYear
        sec
        sbc     YearLength,x
        sta     tmpA
        inx
        lda     dayOfYearHi
        sbc     YearLength,x
        bcc     @exit
        bne     @skip1
        lda     tmpA
        beq     @exit
@skip1:
        lda     yearLo
        clc
        adc     #$01
        sta     yearLo
        lda     yearHi
        adc     #$00
        sta     yearHi
        lda     tmpA
        sta     dayOfYear
        lda     #$00
        sta     dayOfYearHi
@exit:
        rts

; -----------------------------------------------------------------------------
; InitCash - Starting cash for the occupation.
InitCash:
        lda     occupation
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
; DrawMoneyDot
DrawMoneyDot:
        jsr     DrawMoneyLeft
        jsr     PutTilesInWagonOrder
        rts

; -----------------------------------------------------------------------------
; DrawMoneyQuestion
DrawMoneyQuestion:
        jsr     DrawMoneyLeft
        jsr     PutTilesQuestion
        rts

; -----------------------------------------------------------------------------
; DrawMoneyLeft - Draw num32 cents as dollars, left to right.
DrawMoneyLeft:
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
        jsr     DrawMoneyL2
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
        jsr     DrawMoneyL3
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
        jsr     DrawMoneyL4
        jmp     @join2
@skip2:
        jsr     DrawMoneyL5
@join2:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     #<GlyphTilesDot
        sta     glyphEntry
        lda     #>GlyphTilesDot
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
        rts

; -----------------------------------------------------------------------------
; DrawMoneyL1
DrawMoneyL1:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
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
; DrawMoneyL2
DrawMoneyL2:
        jsr     DrawMoneyL1
        rts

; -----------------------------------------------------------------------------
; DrawMoneyL3
DrawMoneyL3:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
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
        jsr     DrawMoneyL2
        rts

; -----------------------------------------------------------------------------
; DrawMoneyL4
DrawMoneyL4:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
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
        jsr     DrawMoneyL3
        rts

; -----------------------------------------------------------------------------
; DrawMoneyL5
DrawMoneyL5:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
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
        jsr     DrawMoneyL4
        rts

WagonOrderTiles:
        .byte   $01, $32, $27, $01, $2F, $2A, $13, $26, $12, $44

; -----------------------------------------------------------------------------
; PutTilesInWagonOrder
PutTilesInWagonOrder:
        ldy     #$09
@loop1:
        lda     WagonOrderTiles,y
        sta     (mapPtr),y
        dey
        bpl     @loop1
        rts

QuestionTiles:
        .byte   $01, $0F, $0C, $2F, $1A

; -----------------------------------------------------------------------------
; PutTilesQuestion
PutTilesQuestion:
        ldy     #$04
@loop1:
        lda     QuestionTiles,y
        sta     (mapPtr),y
        dey
        bpl     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawString - Draw textLen characters from textPtr.
DrawString:
        lda     altFont
        beq     @skip1
        lda     #<FontMapAlt
        sta     fontMap
        lda     #>FontMapAlt
        sta     fontMapHi
        lda     #<DigitGlyphsAlt
        sta     digitFont
        lda     #>DigitGlyphsAlt
        sta     digitFontHi
        lda     #<DateGlyphsAlt
        sta     commaGlyph
        lda     #>DateGlyphsAlt
        sta     commaGlyphHi
        bne     @skip2
@skip1:
        lda     #<FontMap
        sta     fontMap
        lda     #>FontMap
        sta     fontMapHi
        lda     #<DigitGlyphs
        sta     digitFont
        lda     #>DigitGlyphs
        sta     digitFontHi
        lda     #<DateGlyphs
        sta     commaGlyph
        lda     #>DateGlyphs
        sta     commaGlyphHi
@skip2:
        jsr     DrawStringLoop
        rts

; -----------------------------------------------------------------------------
; DrawStringLoop
DrawStringLoop:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #$00
        sta     textCol
@loop1:
        lda     fontMap
        sta     glyphEntry
        lda     fontMapHi
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @join1
@skip1:
        cmp     #$80
        bne     @skip3
        lda     altFont
        beq     @skip2
        lda     #<GlyphTilesAltSpace
        sta     glyphPtr
        lda     #>GlyphTilesAltSpace
        sta     glyphPtrHi
        bne     @join1
@skip2:
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @join1
@skip3:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@join1:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     textLen
        bcs     @exit
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; UploadTileMap - Have the NMI upload tileMap to $2000 and wait.
UploadTileMap:
        lda     #$00
        sta     vramAddr
        lda     #$20
        sta     vramAddrHi
        lda     #$04
        sta     mapRows
        lda     nmiFlags
        ora     #$C0
        sta     nmiFlags
@loop1:
        lda     nmiFlags
        and     #$C0
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; UploadTileMap2 - Same, to $2400.
UploadTileMap2:
        lda     #$00
        sta     vramAddr
        lda     #$24
        sta     vramAddrHi
        lda     #$04
        sta     mapRows
        lda     nmiFlags
        ora     #$C0
        sta     nmiFlags
@loop1:
        lda     nmiFlags
        and     #$C0
        bne     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawText224 - Draw 224 characters (7 full rows).
DrawText224:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #$00
        sta     textCol
@loop1:
        lda     #<FontMap
        sta     glyphEntry
        lda     #>FontMap
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip3
@skip1:
        cmp     #$80
        bne     @skip2
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @skip4
@skip2:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip3:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@skip4:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     #$E0
        bcs     @exit
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawStringAlt
DrawStringAlt:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #$00
        sta     textCol
        lda     altFont
        beq     @skip1
        lda     #<FontMapAlt
        sta     fontMap
        lda     #>FontMapAlt
        bne     @skip2
@skip1:
        lda     #<FontMap
        sta     fontMap
        lda     #>FontMap
@skip2:
        sta     fontMapHi
@loop1:
        lda     fontMap
        sta     glyphEntry
        lda     fontMapHi
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip3
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip6
@skip3:
        cmp     #$80
        bne     @skip5
        lda     altFont
        beq     @skip4
        lda     #<GlyphTilesAltSpace
        sta     glyphPtr
        lda     #>GlyphTilesAltSpace
        sta     glyphPtrHi
        bne     @join1
@skip4:
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        bne     @join1
@skip5:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip6:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@join1:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     textLen
        bcs     @exit
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; UpdateHealth - Recompute healthPoints and healthClass for the day.
UpdateHealth:
        lda     #$00
        sta     healthPoints
        jsr     HealthTemperature
        jsr     HealthFood
        jsr     HealthPace
        jsr     HealthAilments
        jsr     HealthColdFactor
        jsr     ClassifyHealth
        rts

; -----------------------------------------------------------------------------
; ClothingPerPerson
ClothingPerPerson:
        lda     clothing
        sta     divNum
        lda     clothingHi
        sta     divNumHi
        lda     partyCount
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        rts

ColdClothingHealth:
        .byte   $02, $01, $00

; -----------------------------------------------------------------------------
; HealthClothingCold
HealthClothingCold:
        jsr     ClothingPerPerson
        lda     divNum
        cmp     #$02
        bcc     @skip1
        lda     #$02
        bne     @skip2
@skip1:
        ldy     #$00
        sty     coldFactor
@skip2:
        tax
        lda     ColdClothingHealth,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        rts

VeryColdClothingHealth:
        .byte   $04, $03, $02, $01, $00

; -----------------------------------------------------------------------------
; HealthClothingVeryCold
HealthClothingVeryCold:
        jsr     ClothingPerPerson
        lda     divNum
        cmp     #$04
        bcc     @skip1
        lda     #$04
        bne     @skip2
@skip1:
        ldy     #$00
        sty     coldFactor
@skip2:
        tax
        lda     VeryColdClothingHealth,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        rts

; -----------------------------------------------------------------------------
; HealthTemperature
HealthTemperature:
        lda     healthPoints
        ldx     tempClass
        cpx     #$00
        beq     @skip2
        cpx     #$01
        beq     @skip3
        cpx     #$04
        beq     @skip1
        cpx     #$05
        bne     @exit
        clc
        adc     #$02
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@skip1:
        clc
        adc     #$01
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@skip2:
        jsr     HealthClothingVeryCold
        jmp     @exit
@skip3:
        jsr     HealthClothingCold
        jmp     @exit
@join1:
        sta     healthPoints
@exit:
        rts

HungerHealth:
        .byte   $06, $0C, $12, $18, $1E, $24, $2A, $30, $40, $40

; -----------------------------------------------------------------------------
; HealthFood
HealthFood:
        ldx     rations
        lda     food
        bne     @join2
        lda     foodHi
        bne     @join2
        lda     travelState
        cmp     #$01
        bne     @join1
        inc     hungryDays
        lda     #$08
        cmp     hungryDays
        bcs     @join1
        sta     hungryDays
@join1:
        ldx     #$03
        lda     #$00
        sta     coldFactor
        beq     @skip1
@join2:
        lda     #$00
        sta     hungryDays
@skip1:
        cpx     #$03
        bne     @skip2
        ldx     hungryDays
        lda     HungerHealth,x
        bne     @skip3
@skip2:
        lda     HealthRations,x
@skip3:
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join3
        lda     #$FA
        bne     @join3
@join3:
        sta     healthPoints
        rts

; -----------------------------------------------------------------------------
; HealthPace
HealthPace:
        ldx     pace
        lda     HealthPaceTbl,x
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @join1
        lda     #$FA
        bne     @join1
@join1:
        sta     healthPoints
        rts

; -----------------------------------------------------------------------------
; HealthAilments
HealthAilments:
        ldx     #$00
@loop1:
        lda     sickDays,x
        beq     @skip2
        lda     #$01
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @skip1
        lda     #$FA
        sta     healthPoints
        bne     @exit
@skip1:
        sta     healthPoints
@skip2:
        inx
        cpx     partyCount
        bcc     @loop1
        ldx     #$00
@loop2:
        lda     hurtDays,x
        beq     @skip4
        lda     #$01
        clc
        adc     healthPoints
        cmp     #$FA
        bcc     @skip3
        lda     #$FA
        sta     healthPoints
        bne     @exit
@skip3:
        sta     healthPoints
@skip4:
        inx
        cpx     partyCount
        bcc     @loop2
@exit:
        rts

ColdFactorTenths:
        .byte   $08, $04, $02, $01, $00

; -----------------------------------------------------------------------------
; HealthColdFactor
HealthColdFactor:
        ldx     coldFactor
        cpx     #$04
        beq     @exit
        lda     ColdFactorTenths,x
        clc
        adc     #$0A
        sta     mulA
        lda     healthPoints
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     divNum
        lda     mulResHi
        sta     divNumHi
        lda     #$0A
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     healthPoints
@exit:
        rts

; -----------------------------------------------------------------------------
; ClassifyHealth
ClassifyHealth:
        lda     #<HealthClasses
        sta     ptr1
        lda     #>HealthClasses
        sta     ptr1Hi
        ldy     #$00
@loop1:
        lda     (ptr1),y
        cmp     healthPoints
        bcs     @skip1
        iny
        iny
        cpy     #$08
        bcc     @loop1
        lda     #$03
        bne     @skip2
@skip1:
        iny
        lda     (ptr1),y
@skip2:
        sta     healthClass
        rts

; -----------------------------------------------------------------------------
; UpdateWeather - Roll the day's weather from the landmark's climate table.
UpdateWeather:
        lda     rng0
        cmp     #$81
        bcs     @exit
        lda     landmark
        asl     a
        tax
        lda     ClimateByLandmark,x
        sta     ptr0
        inx
        lda     ClimateByLandmark,x
        sta     ptr0Hi
        lda     monthIdx
        asl     a
        tay
        lda     (ptr0),y
        sta     temperature
        iny
        lda     (ptr0),y
        sta     temperatureHi
        jsr     RollTemperature
        jsr     RollRain
        lda     isRaining
        beq     @skip1
        jsr     ClassifyRain
        jsr     SetPrecipitation
        jmp     @exit
@skip1:
        jsr     ClearPrecipitation
@exit:
        rts

; -----------------------------------------------------------------------------
; ClearPrecipitation
ClearPrecipitation:
        lda     #$00
        sta     rainToday
        sta     rainTodayHi
        sta     snowToday
        sta     snowTodayHi
        sta     snowPrev
        sta     snowPrevHi
        rts

; -----------------------------------------------------------------------------
; RollTemperature
RollTemperature:
        lda     rng0
        and     #$3F
        cmp     #$29
        bcc     @skip1
        sec
        sbc     #$17
@skip1:
        asl     a
        tax
        lda     TemperatureSpread,x
        sta     tmpA
        inx
        lda     TemperatureSpread,x
        sta     tmpB
        lda     temperature
        ldy     tmpA
        cpy     #$00
        beq     @skip2
        sec
        sbc     tmpB
        bpl     @join1
        lda     #$02
        bne     @join1
@skip2:
        clc
        adc     tmpB
        cmp     #$C8
        bcc     @join1
        lda     #$C8
@join1:
        sta     temperature
        jsr     ClassifyTemperature
        rts

; -----------------------------------------------------------------------------
; RollRain
RollRain:
        lda     rng1
        and     #$7F
        cmp     #$47
        bcc     @skip1
        sec
        sbc     #$39
@skip1:
        asl     a
        asl     a
        tax
        lda     RainThresholds,x
        sta     tmpA
        inx
        inx
        lda     RainThresholds,x
        sta     tmpB
        inx
        lda     RainThresholds,x
        sta     tmpC
        lda     temperatureHi
        ldy     tmpA
        cpy     #$00
        beq     @join1
        sec
        sbc     tmpB
        lda     #$00
        sbc     tmpC
        bpl     @join1
        lda     #$FF
        bne     @skip2
@join1:
        lda     #$00
@skip2:
        sta     isRaining
        rts

; -----------------------------------------------------------------------------
; ClassifyTemperature
ClassifyTemperature:
        lda     #<TemperatureClasses
        sta     ptr1
        lda     #>TemperatureClasses
        sta     ptr1Hi
        ldy     #$00
@loop1:
        lda     (ptr1),y
        cmp     temperature
        bcs     @skip1
        iny
        iny
        cpy     #$0C
        bcc     @loop1
        lda     #$05
        bne     @skip2
@skip1:
        iny
        lda     (ptr1),y
@skip2:
        sta     tempClass
        sta     weather
        rts

; -----------------------------------------------------------------------------
; ClassifyRain
ClassifyRain:
        lda     tempClass
        cmp     #$02
        bcc     @skip1
        ldx     #$06
        bne     @skip2
@skip1:
        lda     #$02
        sta     groundLook
        ldx     #$08
@skip2:
        stx     weather
        lda     rng2
        cmp     #$4E
        bcs     @exit
        inx
        stx     weather
@exit:
        rts

; -----------------------------------------------------------------------------
; SetPrecipitation
SetPrecipitation:
        lda     weather
        cmp     #$06
        beq     @skip1
        cmp     #$07
        beq     @skip2
        cmp     #$08
        beq     @skip3
        cmp     #$09
        bne     @exit
        jsr     HeavySnowAmount
        jmp     @exit
@skip1:
        jsr     RainAmount
        jmp     @exit
@skip2:
        jsr     HeavyRainAmount
        jmp     @exit
@skip3:
        jsr     SnowAmount
@exit:
        rts

; -----------------------------------------------------------------------------
; RainAmount
RainAmount:
        lda     rng3
        and     #$07
        cmp     #$06
        bcc     @skip1
        sec
        sbc     #$02
@skip1:
        asl     a
        tax
        lda     RainAmounts,x
        sta     rainToday
        inx
        lda     RainAmounts,x
        sta     rainTodayHi
        rts

; -----------------------------------------------------------------------------
; HeavyRainAmount
HeavyRainAmount:
        lda     rng3
        and     #$0F
        cmp     #$0B
        bcc     @skip1
        sec
        sbc     #$05
@skip1:
        asl     a
        tax
        lda     HeavyRainAmounts,x
        sta     rainToday
        inx
        lda     HeavyRainAmounts,x
        sta     rainTodayHi
        rts

; -----------------------------------------------------------------------------
; SnowAmount
SnowAmount:
        lda     snowToday
        sta     snowPrev
        lda     snowTodayHi
        sta     snowPrevHi
        lda     rng3
        and     #$07
        cmp     #$05
        bcc     @skip1
        sec
        sbc     #$03
@skip1:
        asl     a
        tax
        lda     SnowAmounts,x
        sta     snowToday
        inx
        lda     SnowAmounts,x
        sta     snowTodayHi
        rts

; -----------------------------------------------------------------------------
; HeavySnowAmount
HeavySnowAmount:
        lda     snowToday
        sta     snowPrev
        lda     snowTodayHi
        sta     snowPrevHi
        lda     rng3
        and     #$07
        cmp     #$06
        bcc     @skip1
        sec
        sbc     #$02
@skip1:
        asl     a
        tax
        lda     HeavySnowAmounts,x
        sta     snowToday
        inx
        lda     HeavySnowAmounts,x
        sta     snowTodayHi
        rts

; -----------------------------------------------------------------------------
; UpdateGround - Evaporate/melt ground water and snow.
UpdateGround:
        jsr     DryGround
        lda     groundWater
        clc
        adc     rainToday
        sta     groundWater
        lda     groundWaterHi
        adc     rainTodayHi
        sta     groundWaterHi
        lda     groundWater
        sec
        sbc     #$64
        lda     groundWaterHi
        sbc     #$00
        bcc     @skip2
        lda     groundWater
        sec
        sbc     #$01
        lda     groundWaterHi
        sbc     #$00
        bcc     @skip1
        lda     #$00
        beq     @join1
@skip1:
        lda     #$01
        bne     @join1
@skip2:
        lda     #$02
@join1:
        sta     hasWater
        beq     @skip3
        lda     #$01
        sta     groundLook
@skip3:
        lda     snowToday
        clc
        adc     snowPrev
        sta     snowDepth
        lda     snowTodayHi
        adc     snowPrevHi
        sta     snowDepthHi
        lda     tempClass
        cmp     #$03
        bcs     @join2
        lda     weather
        cmp     #$07
        bne     @join2
        jsr     MeltSnow
        jmp     @exit
@join2:
        cmp     #$08
        bcs     @exit
        lda     snowDepth
        sec
        sbc     #$88
        lda     snowDepthHi
        sbc     #$13
        bpl     @skip4
        lda     #$00
        sta     snowDepth
        sta     snowDepthHi
        beq     @exit
@skip4:
        lda     snowDepth
        sec
        sbc     #$88
        sta     snowDepth
        lda     snowDepthHi
        sbc     #$13
        sta     snowDepthHi
        lda     groundWater
        clc
        adc     #$F4
        sta     groundWater
        lda     groundWaterHi
        adc     #$01
        sta     groundWaterHi
@exit:
        rts

; -----------------------------------------------------------------------------
; DryGround - groundWater = groundWater * 9 / 10
DryGround:
        lda     groundWater
        sta     mul24A
        lda     groundWaterHi
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     #$09
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     div32Num
        lda     mul40Res1
        sta     div32Num1
        lda     mul40Res2
        sta     div32Num2
        lda     #$00
        sta     div32Num3
        lda     #$0A
        sta     div32Den
        lda     #$00
        sta     div32Den1
        sta     div32Den2
        sta     div32Den3
        jsr     j_Divide32
        lda     div32Num
        sta     groundWater
        lda     div32Num1
        sta     groundWaterHi
        rts

; -----------------------------------------------------------------------------
; MeltSnow - snowDepth = snow * 97 / 100
MeltSnow:
        lda     snowToday
        sta     mul24A
        lda     snowTodayHi
        sta     mul24A1
        lda     #$00
        sta     mul24A2
        lda     #$61
        sta     mul16B
        lda     #$00
        sta     mul16BHi
        jsr     j_Multiply24
        lda     mul40Res
        sta     div32Num
        lda     mul40Res1
        sta     div32Num1
        lda     mul40Res2
        sta     div32Num2
        lda     #$00
        sta     div32Num3
        lda     #$64
        sta     div32Den
        lda     #$00
        sta     div32Den1
        sta     div32Den2
        sta     div32Den3
        jsr     j_Divide32
        lda     div32Num
        sta     snowDepth
        lda     div32Num1
        sta     snowDepthHi
        rts

; -----------------------------------------------------------------------------
; DrawTextBox - Draw blkW x blkH characters from textPtr.
DrawTextBox:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     #$00
        sta     textCol
        sta     textRow
        lda     #<FontMap
        sta     fontMap
        lda     #>FontMap
        sta     fontMapHi
@loop1:
        lda     fontMap
        sta     glyphEntry
        lda     fontMapHi
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip3
@skip1:
        cmp     #$80
        bne     @skip2
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @skip4
@skip2:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip3:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@skip4:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     blkW
        bcs     @skip5
        jmp     @loop1
@skip5:
        lda     #$00
        sta     textCol
        inc     textRow
        lda     textRow
        cmp     blkH
        bcs     @exit
        lda     mapPtr
        sec
        sbc     blkW
        sta     mapPtr
        lda     mapPtrHi
        sbc     #$00
        sta     mapPtrHi
        lda     mapPtr
        clc
        adc     #$20
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; ClampFood - At most 2000 pounds.
ClampFood:
        lda     food
        sec
        sbc     #$D0
        lda     foodHi
        sbc     #$07
        bmi     @exit
        bcc     @exit
        lda     #$D0
        sta     food
        lda     #$07
        sta     foodHi
@exit:
        rts

; >>>> UNUSED: no path from RESET, NMI or IRQ reaches this code

; -----------------------------------------------------------------------------
; unused_ClampOxen - At most 20.
unused_ClampOxen:
        lda     oxen
        cmp     #$14
        bcc     @exit
        lda     #$14
        sta     oxen
@exit:
        rts

; <<<< end of unused code

; -----------------------------------------------------------------------------
; ClampWheels
ClampWheels:
        lda     wheels
        cmp     #$03
        bcc     @exit
        lda     #$03
        sta     wheels
@exit:
        rts

; -----------------------------------------------------------------------------
; ClampAxles
ClampAxles:
        lda     axles
        cmp     #$03
        bcc     @exit
        lda     #$03
        sta     axles
@exit:
        rts

; -----------------------------------------------------------------------------
; ClampTongues
ClampTongues:
        lda     tongues
        cmp     #$03
        bcc     @exit
        lda     #$03
        sta     tongues
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawBox1 - Message box frames from bank $39.
DrawBox1:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box1
        sta     blkPtr
        lda     #>Bank39::Box1
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox2
DrawBox2:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box2
        sta     blkPtr
        lda     #>Bank39::Box2
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox3
DrawBox3:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box3
        sta     blkPtr
        lda     #>Bank39::Box3
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox4
DrawBox4:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box4
        sta     blkPtr
        lda     #>Bank39::Box4
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox5
DrawBox5:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box5
        sta     blkPtr
        lda     #>Bank39::Box5
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox6
DrawBox6:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box6
        sta     blkPtr
        lda     #>Bank39::Box6
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox7
DrawBox7:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box7
        sta     blkPtr
        lda     #>Bank39::Box7
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox8
DrawBox8:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box8
        sta     blkPtr
        lda     #>Bank39::Box8
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox9
DrawBox9:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box9
        sta     blkPtr
        lda     #>Bank39::Box9
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawBox10
DrawBox10:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #$01
        sta     blkX
        lda     #$0B
        sta     blkY
        lda     #<Bank39::Box10
        sta     blkPtr
        lda     #>Bank39::Box10
        sta     blkPtrHi
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; RemoveVictim - A party member died: close the gap in the party arrays.
RemoveVictim:
        dec     partyCount
        bne     @skip1
        jsr     LeaderDied
        jmp     @exit
@skip1:
        jsr     RemoveVictimName
        jsr     RemoveVictimSick
        jsr     RemoveVictimHurt
        jsr     RemoveVictimNop
        jsr     RemoveVictimNameLen
@exit:
        rts

; -----------------------------------------------------------------------------
; RemoveVictimName
RemoveVictimName:
        ldx     victim
        beq     @exit
        inx
        cpx     partyCount
        lda     partyCount
        asl     a
        asl     a
        asl     a
        asl     a
        sta     tmpA
        lda     victim
        asl     a
        asl     a
        asl     a
        asl     a
@loop1:
        tay
        clc
        adc     #$10
        tax
        lda     #$00
        sta     tmpB
@loop2:
        lda     partyNames,x
        sta     partyNames,y
        iny
        inx
        inc     tmpB
        lda     tmpB
        cmp     #$0A
        bcc     @loop2
        tya
        sec
        sbc     #$0A
        clc
        adc     #$10
        cmp     tmpA
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; RemoveVictimSick
RemoveVictimSick:
        ldx     victim
        beq     @exit
        inx
        cpx     partyCount
        txa
        tay
        dex
@loop1:
        lda     sickDays,y
        sta     sickDays,x
        iny
        inx
        cpx     partyCount
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; RemoveVictimHurt
RemoveVictimHurt:
        ldx     victim
        beq     @exit
        inx
        cpx     partyCount
        txa
        tay
        dex
@loop1:
        lda     hurtDays,y
        sta     hurtDays,x
        iny
        inx
        cpx     partyCount
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; RemoveVictimNop - Loads the index and does nothing with it.
RemoveVictimNop:
        ldx     victim
        beq     @exit
        inx
        cpx     partyCount
@exit:
        rts

; -----------------------------------------------------------------------------
; RemoveVictimNameLen
RemoveVictimNameLen:
        ldx     victim
        beq     @exit
        inx
        cpx     partyCount
        txa
        tay
        dex
@loop1:
        lda     nameLen,y
        sta     nameLen,x
        iny
        inx
        cpx     partyCount
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; LeaderDied
LeaderDied:
        jsr     RecordGrave
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$0D
        sta     submode
        rts

; -----------------------------------------------------------------------------
; RecordGrave
RecordGrave:
        lda     landmark
        sta     graveLandmark
        lda     legMiles
        sta     graveMiles
        ldy     #$00
@loop1:
        lda     partyNames,y
        cmp     #$20
        beq     @skip1
        sta     graveName,y
        iny
        cpy     #$0A
        bcc     @loop1
@skip1:
        sty     graveNameLen
        rts

; -----------------------------------------------------------------------------
; DrawDateAlt
DrawDateAlt:
        lda     #$4A
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; DrawDateTop
DrawDateTop:
        lda     #$4A
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$00
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; DrawNumberLeft - Draw num32 left-aligned.
DrawNumberLeft:
        lda     mapPtr
        clc
        adc     #$00
        sta     mapPtr
        lda     mapPtrHi
        adc     #$08
        sta     mapPtrHi
        lda     num32
        sec
        sbc     #$0A
        lda     num32_1
        sbc     #$00
        lda     num32_2
        sbc     #$00
        bcs     @skip1
        jsr     DrawNumL1
        jmp     @exit
@skip1:
        lda     num32
        sec
        sbc     #$64
        lda     num32_1
        sbc     #$00
        lda     num32_2
        sbc     #$00
        bcs     @skip2
        jsr     DrawNumL2
        jmp     @exit
@skip2:
        lda     num32
        sec
        sbc     #$E8
        lda     num32_1
        sbc     #$03
        lda     num32_2
        sbc     #$00
        bcs     @skip3
        jsr     DrawNumL3
        jmp     @exit
@skip3:
        lda     num32
        sec
        sbc     #$10
        lda     num32_1
        sbc     #$27
        lda     num32_2
        sbc     #$00
        bcs     @skip4
        jsr     DrawNumL4
        jmp     @exit
@skip4:
        lda     num32
        sec
        sbc     #$A0
        lda     num32_1
        sbc     #$86
        lda     num32_2
        sbc     #$01
        bcs     @skip5
        jsr     DrawNumL5
        jmp     @exit
@skip5:
        jsr     DrawNumL6
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawNumL1
DrawNumL1:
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
        rts

; -----------------------------------------------------------------------------
; DrawNumL2
DrawNumL2:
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
        jsr     DrawNumL1
        rts

; -----------------------------------------------------------------------------
; DrawNumL3
DrawNumL3:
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
        jsr     DrawNumL2
        rts

; -----------------------------------------------------------------------------
; DrawNumL4
DrawNumL4:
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
        jsr     DrawNumL3
        rts

; -----------------------------------------------------------------------------
; DrawNumL5
DrawNumL5:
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
        jsr     DrawNumL4
        rts

; -----------------------------------------------------------------------------
; DrawNumL6
DrawNumL6:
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
        jsr     DrawNumL5
        rts

; -----------------------------------------------------------------------------
; DrawTopTen
DrawTopTen:
        jsr     DrawTopNames
        jsr     DrawTopScores
        jsr     DrawTopRatings
        rts

; -----------------------------------------------------------------------------
; DrawTopNames
DrawTopNames:
        lda     #$9F
        sta     textPtr
        sta     textPtr2
        lda     #$0D
        sta     textPtrHi
        sta     textPtr2Hi
        lda     #$C1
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
        lda     #$00
        sta     textLine
@loop1:
        lda     #<FontMap
        sta     glyphEntry
        lda     #>FontMap
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @skip3
@skip1:
        cmp     #$80
        bne     @skip2
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        bne     @skip4
@skip2:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@skip3:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
@skip4:
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     #$0A
        bcs     @skip5
        jmp     @loop1
@skip5:
        inc     textLine
        lda     textLine
        cmp     #$0A
        bcs     @exit
        lda     #$00
        sta     textCol
        lda     mapPtr
        clc
        adc     #$16
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        lda     textPtr2
        clc
        adc     #$10
        sta     textPtr
        sta     textPtr2
        lda     textPtr2Hi
        adc     #$00
        sta     textPtrHi
        sta     textPtr2Hi
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; SplitScore
SplitScore:
        lda     topScores,x
        sta     divNum
        inx
        lda     topScores,x
        sta     divNumHi
        lda     #$E8
        sta     divDen
        lda     #$03
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit5
        lda     divRem
        sta     divNum
        lda     divRemHi
        sta     divNumHi
        lda     #$64
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit4
        lda     divRem
        sta     divNum
        lda     divRemHi
        sta     divNumHi
        lda     #$0A
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
        sta     digit3
        lda     divRem
        sta     digit2
        rts

; -----------------------------------------------------------------------------
; DrawScoreDigits
DrawScoreDigits:
        lda     #$00
        sta     digitIdx
@loop1:
        ldy     digitIdx
        lda     digit5,y
        asl     a
        tay
        lda     DigitGlyphs,y
        sta     glyphEntry
        iny
        lda     DigitGlyphs,y
        sta     glyphEntryHi
        lda     digitIdx
        bne     @join1
        ldy     #$00
        lda     digit5,y
        bne     @join1
        sta     (mapPtr),y
        beq     @skip1
@join1:
        ldy     #$00
        lda     (glyphEntry),y
        sta     (mapPtr),y
@skip1:
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     digitIdx
        lda     digitIdx
        cmp     #$04
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawTopScores
DrawTopScores:
        lda     #$CE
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
        ldx     #$00
@loop1:
        txa
        pha
        jsr     SplitScore
        jsr     DrawScoreDigits
        lda     mapPtr
        clc
        adc     #$1C
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        pla
        tax
        inx
        inx
        cpx     #$14
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; DrawRating
DrawRating:
        lda     topRatings,x
        asl     a
        tax
        lda     RatingNames,x
        sta     textPtr
        inx
        lda     RatingNames,x
        sta     textPtrHi
        lda     #$00
        sta     textLine
@loop1:
        lda     #<FontMap
        sta     glyphEntry
        lda     #>FontMap
        sta     glyphEntryHi
        ldy     #$00
        lda     (textPtr),y
        sta     textChar
        lda     textPtr
        clc
        adc     #$01
        sta     textPtr
        lda     textPtrHi
        adc     #$00
        sta     textPtrHi
@loop2:
        ldy     #$00
        lda     (glyphEntry),y
        cmp     textChar
        bne     @skip1
        lda     glyphEntry
        clc
        adc     #$02
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @join1
@skip1:
        cmp     #$80
        bne     @skip2
        lda     #<GlyphTilesSpace
        sta     glyphPtr
        lda     #>GlyphTilesSpace
        sta     glyphPtrHi
        jmp     @join1
@skip2:
        lda     glyphEntry
        clc
        adc     #$04
        sta     glyphEntry
        lda     glyphEntryHi
        adc     #$00
        sta     glyphEntryHi
        jmp     @loop2
@join1:
        ldy     #$00
        lda     (glyphEntry),y
        sta     glyphPtr
        iny
        lda     (glyphEntry),y
        sta     glyphPtrHi
        ldy     #$00
        lda     (glyphPtr),y
        sta     (mapPtr),y
        lda     mapPtr
        clc
        adc     #$01
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        inc     textCol
        lda     textCol
        cmp     #$0B
        bcs     @exit
        jmp     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawTopRatings
DrawTopRatings:
        lda     #$D4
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
        lda     #$00
        sta     textCol
        tax
@loop1:
        txa
        pha
        jsr     DrawRating
        lda     #$00
        sta     textCol
        lda     mapPtr
        clc
        adc     #$15
        sta     mapPtr
        lda     mapPtrHi
        adc     #$00
        sta     mapPtrHi
        pla
        tax
        inx
        cpx     #$0A
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; EatFood - One day's food for the party.
EatFood:
        lda     food
        bne     @skip1
        lda     foodHi
        beq     @exit
@skip1:
        ldx     rations
        lda     RationPounds,x
        sta     mulA
        lda     partyCount
        sta     mulB
        jsr     j_Multiply8
        lda     food
        sec
        sbc     mulRes
        sta     food
        lda     foodHi
        sbc     #$00
        bcs     @skip2
        ldx     #$03
        lda     #$00
        sta     food
@skip2:
        sta     foodHi
@exit:
        rts

; -----------------------------------------------------------------------------
; ComputeMilesToday
ComputeMilesToday:
        jsr     MilesPace
        jsr     MilesTerrain
        jsr     MilesOxen
        jsr     MilesInjured
        jsr     MilesWeather
        lda     milesToday
        cmp     #$28
        bcc     @exit
        lda     #$28
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; MilesPace
MilesPace:
        lda     #$14
        sta     milesToday
        lsr     a
        sta     tmpA
        lda     milesToday
        ldx     pace
        cpx     #$02
        beq     @skip1
        cpx     #$03
        bne     @exit
        asl     a
        bne     @skip2
@skip1:
        clc
        adc     tmpA
@skip2:
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; MilesTerrain
MilesTerrain:
        ldx     terrain
        cpx     #$01
        bne     @exit
        lda     milesToday
        lsr     a
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; MilesOxen
MilesOxen:
        lda     oxen
        beq     @skip2
        cmp     #$05
        bcs     @exit
        asl     a
        sta     tmpA
        asl     a
        asl     a
        clc
        adc     tmpA
        ldy     baseSpeed
        beq     @skip1
        sec
        sbc     #$05
@skip1:
        sta     mulA
        lda     milesToday
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     divNum
        lda     mulResHi
        sta     divNumHi
        lda     #$28
        sta     divDen
        lda     #$00
        sta     divDenHi
        jsr     j_Divide16
        lda     divNum
@skip2:
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; MilesInjured
MilesInjured:
        ldx     partyCount
        dex
@loop1:
        lda     hurtDays,x
        bne     @skip1
        dex
        bpl     @loop1
        bmi     @exit
@skip1:
        lda     #$09
        sta     mulA
        lda     milesToday
        sta     mulB
        jsr     j_Multiply8
        lda     mulRes
        sta     divNum
        lda     #$0A
        sta     divDen
        jsr     j_Divide8
        lda     divNum
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; MilesWeather
MilesWeather:
        ldx     weather
        cpx     #$08
        bcc     @exit
        lda     milesToday
        lsr     a
        sta     tmpA
        lsr     a
        sta     tmpB
        lda     snowDepth
        sec
        sbc     #$E0
        lda     snowDepthHi
        sbc     #$93
        bcs     @skip2
        lda     snowDepth
        sec
        sbc     #$80
        lda     snowDepthHi
        sbc     #$A9
        bcs     @skip3
        lda     snowDepth
        sec
        sbc     #$C0
        lda     snowDepthHi
        sbc     #$D4
        bcs     @skip1
        lda     tmpA
        clc
        adc     tmpB
        jmp     @join1
@skip1:
        lda     tmpA
        jmp     @join1
@skip2:
        jsr     LoseThreeDays
@skip3:
        lda     tmpB
@join1:
        sta     milesToday
@exit:
        rts

; -----------------------------------------------------------------------------
; DrawStatusWords
DrawStatusWords:
        jsr     DrawWeatherWord
        jsr     DrawHealthWord
        jsr     DrawPaceWord
        jsr     DrawRationsWord
        rts

; -----------------------------------------------------------------------------
; DrawWeatherWord
DrawWeatherWord:
        lda     weather
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<WeatherNames
        sta     textPtr
        lda     #>WeatherNames
        adc     #$00
        sta     textPtrHi
        lda     #$AC
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; DrawHealthWord
DrawHealthWord:
        lda     healthClass
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<HealthNames
        sta     textPtr
        lda     #>HealthNames
        adc     #$00
        sta     textPtrHi
        lda     #$CC
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; DrawPaceWord
DrawPaceWord:
        lda     pace
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<PaceNames
        sta     textPtr
        lda     #>PaceNames
        adc     #$00
        sta     textPtrHi
        lda     #$EC
        sta     mapPtr
        lda     #$00
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; DrawRationsWord
DrawRationsWord:
        ldx     rations
        cpx     #$03
        bne     @skip1
        dex
@skip1:
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<RationNames
        sta     textPtr
        lda     #>RationNames
        adc     #$00
        sta     textPtrHi
        lda     #$0C
        sta     mapPtr
        lda     #$01
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; LoseThreeDays - Snowbound: three days pass.
LoseThreeDays:
        lda     #$00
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
        jsr     DrawBox1
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     #<Bank39::TxtSnowBound
        sta     textPtr
        lda     #>Bank39::TxtSnowBound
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
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        jsr     WaitEnterOrSelect
        lda     #$80
        sta     snowDepth
        lda     #$A9
        sta     snowDepthHi
        rts

; -----------------------------------------------------------------------------
; WaitEnterOrSelect
WaitEnterOrSelect:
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
        bne     @skip3
@skip2:
        jsr     PlayTravelSound
        jsr     CloseTravelBox
        jmp     @exit
@skip3:
        cmp     #KEY_SELECT
        bne     @loop1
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
; CloseTravelBox
CloseTravelBox:
        jsr     DrawGroundTop
        jsr     DrawGroundBottom
        lda     #$02
        sta     msgItem
        jsr     DrawMessage
        jsr     UploadTileMap
        rts

; -----------------------------------------------------------------------------
; DrawTravelPanel
DrawTravelPanel:
        jsr     PanelDate
        jsr     PanelWeather
        jsr     PanelHealth
        jsr     PanelFood
        jsr     PanelMilesLeft
        jsr     PanelMilesTotal
        rts

; -----------------------------------------------------------------------------
; PanelDate
PanelDate:
        lda     #$B0
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawDate
        rts

; -----------------------------------------------------------------------------
; PanelWeather
PanelWeather:
        lda     #$00
        sta     groundLook
        jsr     UpdateWeather
        jsr     UpdateGround
        lda     weather
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<WeatherNames
        sta     textPtr
        lda     #>WeatherNames
        adc     #$00
        sta     textPtrHi
        lda     #$D0
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; PanelHealth
PanelHealth:
        jsr     UpdateHealth
        lda     healthClass
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<HealthNames
        sta     textPtr
        lda     #>HealthNames
        adc     #$00
        sta     textPtrHi
        lda     #$F0
        sta     mapPtr
        lda     #$02
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        lda     #$10
        sta     textLen
        jsr     DrawString
        rts

; -----------------------------------------------------------------------------
; PanelFood
PanelFood:
        lda     food
        sta     num32
        lda     foodHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$13
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PanelMilesLeft
PanelMilesLeft:
        lda     milesLeft
        sta     num32
        lda     #$00
        sta     num32_1
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$33
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; PanelMilesTotal
PanelMilesTotal:
        lda     milesTotal
        sta     num32
        lda     milesTotalHi
        sta     num32_1
        lda     #$00
        sta     num32_2
        sta     num32_3
        jsr     BinToDigits
        lda     #$53
        sta     mapPtr
        lda     #$03
        sta     mapPtrHi
        lda     #$01
        sta     altFont
        jsr     DrawNumberRight
        rts

; -----------------------------------------------------------------------------
; DrawGroundTop
DrawGroundTop:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     groundLook
        beq     @skip1
        cmp     #$01
        beq     @skip2
        lda     #<Bank39::GroundTopSnow
        sta     blkPtr
        lda     #>Bank39::GroundTopSnow
        bne     @join1
@skip1:
        lda     #<Bank39::GroundTopGrass
        sta     blkPtr
        lda     #>Bank39::GroundTopGrass
        bne     @join1
@skip2:
        lda     #<Bank39::GroundTopDry
        sta     blkPtr
        lda     #>Bank39::GroundTopDry
@join1:
        sta     blkPtrHi
        lda     #$00
        sta     blkX
        lda     #$0A
        sta     blkY
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; DrawGroundBottom
DrawGroundBottom:
        lda     #$39
        sta     VT_PRG8000
        sta     bank8000
        lda     groundLook
        beq     @skip1
        cmp     #$01
        beq     @skip2
        lda     #<Bank39::GroundBottomSnow
        sta     blkPtr
        lda     #>Bank39::GroundBottomSnow
        bne     @join1
@skip1:
        lda     #<Bank39::GroundBottomGrass
        sta     blkPtr
        lda     #>Bank39::GroundBottomGrass
        bne     @join1
@skip2:
        lda     #<Bank39::GroundBottomDry
        sta     blkPtr
        lda     #>Bank39::GroundBottomDry
@join1:
        sta     blkPtrHi
        lda     #$00
        sta     blkX
        lda     #$12
        sta     blkY
        jsr     j_DrawTileBlockNoUpload
        rts

; -----------------------------------------------------------------------------
; ShowScreen - Turn rendering on.
ShowScreen:
        lda     #$18
        ora     r_2001
        sta     PPUMASK
        sta     r_2001
        rts

RiverLandmarks:
        .byte   $01, $02, $08, $0C

; -----------------------------------------------------------------------------
; CheckRiverLandmark
CheckRiverLandmark:
        lda     travelState
        bne     @exit
        ldx     #$00
        lda     landmark
@loop1:
        cmp     RiverLandmarks,x
        bne     @skip1
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$05
        sta     submode
        bne     @exit
@skip1:
        inx
        cpx     #$04
        bcc     @loop1
@exit:
        rts

ForkLandmarks:
        .byte   $07, $0E, $10

; -----------------------------------------------------------------------------
; CheckForkLandmark
CheckForkLandmark:
        lda     travelState
        bne     @exit
        ldy     legMiles
        bne     @exit
        ldx     #$00
        lda     landmark
@loop1:
        cmp     ForkLandmarks,x
        bne     @skip1
        lda     #MODE_LANDMARK
        sta     mode
        sta     screenDone
        lda     #$12
        sta     submode
        bne     @exit
@skip1:
        inx
        cpx     #$03
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; CheckBrokenPart
CheckBrokenPart:
        ldx     oxen
        bne     @skip1
        inx
        stx     brokenPart
        stx     screenDone
        lda     #MODE_LANDMARK
        sta     mode
        lda     #$15
        sta     submode
        bne     @exit
@skip1:
        ldx     brokenPart
        cpx     #$01
        beq     @join1
        cpx     #$02
        beq     @skip2
        cpx     #$03
        beq     @skip3
        cpx     #$04
        beq     @skip4
        bne     @exit
@skip2:
        lda     wheels
        beq     @exit
        dec     wheels
        jmp     @join1
@skip3:
        lda     axles
        beq     @exit
        dec     axles
        jmp     @join1
@skip4:
        lda     tongues
        beq     @exit
        dec     tongues
@join1:
        ldx     #$00
        stx     brokenPart
@exit:
        rts

; -----------------------------------------------------------------------------
; ClearMsgBuf
ClearMsgBuf:
        lda     #<msgBuf
        sta     ptr0
        lda     #>msgBuf
        sta     ptr0Hi
        ldy     #$00
        lda     #$20
@loop1:
        sta     (ptr0),y
        iny
        bne     @loop1
        inc     ptr0Hi
@loop2:
        sta     (ptr0),y
        iny
        cpy     #$18
        bcc     @loop2
        rts

; -----------------------------------------------------------------------------
; StartLeg - Load TrailLegs[legIndex].
StartLeg:
        lda     legIndex
        asl     a
        asl     a
        asl     a
        tay
        lda     TrailLegs,y
        sta     landmark
        iny
        lda     TrailLegs,y
        sta     nextLandmark
        iny
        lda     TrailLegs,y
        sta     legLength
        sta     milesLeft
        iny
        iny
        lda     TrailLegs,y
        sta     trailMsgPtr
        iny
        lda     TrailLegs,y
        sta     trailMsgPtrHi
        iny
        lda     TrailLegs,y
        sta     arriveMsgPtr
        iny
        lda     TrailLegs,y
        sta     arriveMsgPtrHi
        lda     #$00
        sta     travelState
        sta     legMiles
        ora     #$FF
        sta     graveHere
        rts

; -----------------------------------------------------------------------------
; FindLeg
FindLeg:
        lda     #$00
        sta     tmpA
@loop1:
        lda     tmpA
        asl     a
        asl     a
        asl     a
        tay
        lda     TrailLegs,y
        cmp     landmark
        bne     @join1
        iny
        lda     TrailLegs,y
        cmp     nextLandmark
        bne     @join1
        lda     tmpA
        sta     legIndex
        jmp     @exit
@join1:
        inc     tmpA
        lda     tmpA
        cmp     #$14
        bcc     @loop1
@exit:
        rts

; -----------------------------------------------------------------------------
; PickVictim
PickVictim:
        lda     partyCount
        cmp     #$01
        beq     @skip4
        cmp     #$02
        beq     @skip3
        cmp     #$03
        beq     @skip2
        cmp     #$04
        beq     @skip1
        lda     rng3
        and     #$07
        beq     @join1
        cmp     #$05
        bcc     @join2
        sta     tmpA
        lda     rng2
        and     #$01
        tax
        lda     tmpA
        sec
        sbc     VictimFallback2,x
        bne     @join2
@skip1:
        lda     rng3
        and     #$03
        beq     @join1
        bne     @join2
@skip2:
        lda     rng3
        and     #$03
        beq     @join1
        cmp     #$03
        bcc     @join2
        lda     rng2
        and     #$01
        tax
        lda     #$03
        sec
        sbc     VictimFallback,x
        bne     @join2
@skip3:
        lda     #$01
        bne     @join2
@skip4:
        lda     #$00
        beq     @join2
@join1:
        lda     #$01
@join2:
        sta     victim
        rts

VictimFallback:
        .byte   $01, $02

VictimFallback2:
        .byte   $03, $04

; -----------------------------------------------------------------------------
; LoadTopTen - Read the Top Ten from EEPROM, or set the defaults.
LoadTopTen:
        lda     #$00
        sta     eeAddr
        sta     eePage
        jsr     j_EepromRead
        lda     eeData
        sta     saveState
        lda     saveState
        bne     @skip1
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
        jmp     @exit
@skip1:
        jsr     ReadTopTen
@exit:
        rts

; -----------------------------------------------------------------------------
; ReadTopTen
ReadTopTen:
        lda     #$01
        sta     eeAddr
        lda     #$00
        sta     eePage
        tay
@loop1:
        jsr     j_EepromRead
        lda     eeData
        sta     topNames,y
        inc     eeAddr
        iny
        cpy     #$BE
        bcc     @loop1
        rts

; Chance of a death or illness by healthClass (none in good health)
DeathChanceTables:
        .word   0, Chance31, Chance12, Chance5

TxtHasDied:
        .byte   " has died.      "

DiedIndent:
        .byte   $00, $05, $05, $04, $04, $03, $03, $02, $02, $01, $01

; -----------------------------------------------------------------------------
; CheckDeath - Illness or poor health may kill a party member.
CheckDeath:
        lda     screenDone
        bne     @loop1
        lda     partyCount
        bne     @skip1
@loop1:
        jmp     @exit
@skip1:
        jsr     UpdateHealth
        lda     healthClass
        beq     @loop1
        asl     a
        tax
        lda     DeathChanceTables,x
        sta     ptr0
        inx
        lda     DeathChanceTables,x
        sta     ptr0Hi
        ldy     veryPoorDays
        lda     rng26
        cmp     (ptr0),y
        bcc     @skip2
        inc     veryPoorDays
        jmp     @exit
@skip2:
        lda     #$00
        sta     veryPoorDays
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
        lda     DiedIndent,y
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
        stx     msgLen
        ldy     victim
        lda     hurtDays,y
        beq     @skip3
        lda     #$00
        sta     sickDays,y
        sta     hurtDays,y
        ora     #$FF
        sta     ailment,y
        lda     #<TxtHasDied
        sta     ptr0
        lda     #>TxtHasDied
        sta     ptr0Hi
        ldy     #$00
        ldx     msgLen
@loop3:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$10
        bcc     @loop3
        jsr     RemoveVictim
        jmp     @skip4
@skip3:
        lda     #$0A
        sta     hurtDays,y
        jsr     PickAilment
@skip4:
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
        lda     brokenPart
        beq     @skip5
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        jmp     @skip6
@skip5:
        jsr     DrawTravelPanel
        lda     #$00
        sta     msgItem
        jsr     DrawMessage
        lda     #$01
        sta     msgItem
        jsr     DrawMessage
@skip6:
        jsr     UploadTileMap
        lda     brokenPart
        beq     @skip7
        jsr     WaitEnter
        jmp     @exit
@skip7:
        jsr     WaitEnterOrSelect
@exit:
        rts

; -----------------------------------------------------------------------------
; PickAilment
PickAilment:
        lda     rng1
        sta     divNum
        lda     #$06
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
        asl     a
        asl     a
        asl     a
        asl     a
        clc
        adc     #<AilmentText
        sta     ptr0
        lda     #$00
        adc     #>AilmentText
        sta     ptr0Hi
        ldy     #$00
        ldx     msgLen
@loop1:
        lda     (ptr0),y
        sta     msgBuf,x
        inx
        iny
        cpy     #$10
        bcc     @loop1
        rts

; -----------------------------------------------------------------------------
; WaitEnter
WaitEnter:
        lda     joy
        bne     @skip1
        sta     joyPrev
        beq     WaitEnter
@skip1:
        cmp     joyPrev
        beq     WaitEnter
        sta     joyPrev
        cmp     #KEY_ENTER
        bne     WaitEnter
        lda     #SND_ENTER
        jsr     j_PlaySound
        rts

; -----------------------------------------------------------------------------
; PlayTravelSound
PlayTravelSound:
        ldx     weather
        cpx     #$06
        bcc     @skip2
        cpx     #$08
        bcc     @skip1
        lda     #SND_SNOW
        bne     @join1
@skip1:
        lda     #SND_RAIN
        bne     @join1
@skip2:
        lda     #SND_WAGON
@join1:
        ora     #SND_LOOP
        jsr     j_PlaySound
        rts

; 1 bytes of $FF up to the end of the bank

.endscope
