; ========================================================================
; PRG bank 11 (8 KB)  file offset $16010  runs at $A000-$BFFF
; ========================================================================
.segment "PRG11"

    .byte $03   ; operand bytes of the instruction at $9FFF (end of bank 10)
    jmp b10_loc_9FFA
b11_loc_A004:
    lda #$00
    sta $A6
    lda #$F0
    jsr queue_sound
    jsr wait_frame
    jsr sub_C24D
    jsr sub_C261
    rts
    .byte $20,$48,$C0,$A5,$12,$C9,$08,$D0,$05,$68,$68,$4C,$26,$A5,$60,$20
    .byte $4D,$C2,$20,$61,$C2,$A9,$06,$85,$39,$A9,$01,$85,$1C,$85,$A6,$20
    .byte $6F,$A4,$A2,$76,$8E,$04,$01,$E8,$8E,$05,$01,$20,$32,$C0,$A9,$25
    .byte $8D,$02,$01,$20,$32,$C0,$20,$ED,$C1,$20,$A8,$AB,$20,$B4,$AB,$A6
    .byte $A8,$BD,$DC,$AE,$0A,$0A,$AA,$BD,$2B,$AF,$20,$A1,$C1,$BD,$2C,$AF
    .byte $85,$75,$BD,$29,$AF,$30,$1A,$20,$3E,$AC,$20,$57,$C2,$20,$17,$A0
    .byte $20,$6B,$C2,$A6,$A8,$BD,$DC,$AE,$0A,$0A,$AA,$BD,$2A,$AF,$20,$84
    .byte $AB,$A6,$A8,$BD,$DC,$AE,$0A,$AA,$BD,$9C,$A0,$85,$08,$BD,$9D,$A0
    .byte $85,$09,$6C,$08,$00,$A6,$A0,$70,$A1,$DF,$A1,$FC,$A1,$91,$A2,$A9
    .byte $5A,$85,$72,$A9,$4C,$85,$03,$A9,$00,$85,$04,$20,$E5,$AB,$20,$17
    .byte $A0,$C6,$72,$D0,$EE,$20,$97,$AB,$A9,$1E,$85,$72,$20,$17,$A0,$C6
    .byte $72,$D0,$F9,$A2,$06,$20,$09,$A5,$A9,$20,$8D,$7B,$03,$A0,$01,$20
    .byte $14,$B0,$A5,$73,$C9,$05,$F0,$06,$20,$17,$A0,$4C,$D4,$A0,$A9,$01
    .byte $85,$73,$A5,$AC,$09,$01,$85,$AC,$A9,$03,$20,$5A,$AC,$20,$E9,$B6
    .byte $A9,$01,$85,$19,$A9,$20,$85,$72,$A9,$00,$85,$03,$A9,$08,$85,$04
    .byte $20,$E5,$AB,$C6,$72,$F0,$06,$20,$17,$A0,$4C,$FF,$A0,$A9,$00,$85
    .byte $1B,$85,$1A,$A0,$01,$20,$14,$B0,$A5,$73,$C9,$05,$F0,$06,$20,$17
    .byte $A0,$4C,$1A,$A1,$A9,$01,$85,$73,$A9,$3C,$85,$72,$20,$17,$A0,$C6
    .byte $72,$F0,$02,$D0,$F7,$A0,$01,$20,$14,$B0,$A5,$73,$C9,$05,$F0,$06
    .byte $20,$17,$A0,$4C,$3C,$A1,$A9,$01,$85,$73,$A9,$3C,$85,$72,$20,$17
    .byte $A0,$C6,$72,$F0,$02,$D0,$F7,$A0,$01,$20,$14,$B0,$A5,$73,$30,$06
    .byte $20,$17,$A0,$4C,$5E,$A1,$4C,$26,$A5,$A9,$04,$20,$3E,$AC,$20,$57
    .byte $C2,$20,$17,$A0,$20,$6B,$C2,$A9,$3C,$85,$80,$A0,$10,$A9,$80,$A2
    .byte $01,$20,$0D,$A5,$A9,$FF,$85,$72,$A9,$80,$85,$71,$A5,$72,$C9,$C3
    .byte $B0,$19,$A0,$01,$20,$14,$B0,$A5,$73,$30,$3A,$C9,$05,$D0,$0C,$C6
    .byte $80,$D0,$08,$A9,$3C,$85,$80,$A9,$01,$85,$73,$A5,$72,$F0,$20,$A5
    .byte $18,$85,$05,$A9,$13,$85,$03,$A9,$00,$85,$04,$20,$C7,$AB,$A5,$18
    .byte $C5,$05,$F0,$09,$E6,$71,$A5,$71,$A0,$10,$20,$A8,$A4,$C6,$72,$20
    .byte $17,$A0,$4C,$93,$A1,$4C,$26,$A5,$A0,$01,$20,$14,$B0,$A5,$73,$30
    .byte $11,$A9,$19,$85,$03,$A9,$00,$85,$04,$20,$E5,$AB,$20,$17,$A0,$4C
    .byte $DF,$A1,$4C,$26,$A5,$A9,$07,$20,$3E,$AC,$A9,$70,$85,$1A,$A9,$F8
    .byte $8D,$FC,$02,$20,$57,$C2,$20,$17,$A0,$20,$6B,$C2,$A9,$03,$20,$D2
    .byte $AD,$A9,$0E,$85,$72,$A9,$00,$85,$03,$A9,$08,$85,$04,$20,$21,$AC
    .byte $20,$17,$A0,$C6,$72,$D0,$EE,$A9,$00,$85,$1B,$85,$1A,$A9,$3C,$85
    .byte $72,$A9,$24,$20,$A1,$C1,$20,$17,$A0,$C6,$72,$D0,$F9,$20,$97,$AB
    .byte $A9,$1C,$85,$72,$20,$17,$A0,$C6,$72,$D0,$F9,$20,$61,$C2,$A9,$06
    .byte $20,$3E,$AC,$A9,$00,$85,$1A,$A9,$01,$85,$A6,$20,$6B,$C2,$A2,$03
    .byte $20,$09,$A5,$A9,$90,$85,$72,$A0,$01,$20,$14,$B0,$A5,$73,$30,$17
    .byte $A5,$72,$F0,$0D,$C6,$72,$A9,$19,$85,$03,$A9,$00,$85,$04,$20,$03
    .byte $AC,$20,$17,$A0,$4C,$6E,$A2,$4C,$26,$A5,$A0,$01,$20,$14,$B0,$A5
    .byte $73,$30,$06,$20,$17,$A0,$4C,$91,$A2,$A9,$1C,$85,$72,$20,$17,$A0
    .byte $C6,$72,$D0,$F9,$E6,$73,$20,$97,$AB,$A2,$09,$A9,$11,$20,$5E,$A4
    .byte $A9,$01,$20,$84,$AB,$A0,$01,$20,$14,$B0,$A5,$73,$30,$06,$20,$17
    .byte $A0,$4C,$BC,$A2,$A9,$1C,$85,$72,$20,$17,$A0,$C6,$72,$D0,$F9,$E6
    .byte $73,$20,$97,$AB,$A2,$0A,$A9,$08,$20,$5E,$A4,$A9,$01,$20,$84,$AB
    .byte $A0,$01,$20,$14,$B0,$A5,$73,$30,$06,$20,$17,$A0,$4C,$E7,$A2,$A9
    .byte $1C,$85,$72,$20,$17,$A0,$C6,$72,$D0,$F9,$E6,$73,$20,$97,$AB,$A2
    .byte $0B,$A9,$0B,$20,$5E,$A4,$20,$82,$A4,$A9,$30,$85,$72,$20,$F4,$A4
    .byte $A2,$04,$20,$60,$AB,$20,$17,$A0,$A5,$72,$10,$F1,$A0,$01,$20,$14
    .byte $B0,$A5,$73,$30,$06,$20,$17,$A0,$4C,$23,$A3,$A9,$3C,$85,$72,$C6
    .byte $72,$F0,$06,$20,$17,$A0,$4C,$36,$A3,$E6,$73,$20,$97,$AB,$20,$ED
    .byte $C1,$A2,$0C,$A9,$0A,$20,$5E,$A4,$A9,$03,$20,$84,$AB,$A0,$01,$20
    .byte $14,$B0,$A5,$73,$30,$11,$A9,$4C,$85,$03,$A9,$00,$85,$04,$20,$21
    .byte $AC,$20,$17,$A0,$4C,$54,$A3,$A9,$1C,$85,$72,$20,$17,$A0,$C6,$72
    .byte $D0,$F9,$E6,$73,$20,$97,$AB,$A2,$0D,$A9,$09,$20,$5E,$A4,$A9,$28
    .byte $85,$1A,$A9,$C0,$85,$72,$A9,$01,$20,$84,$AB,$A0,$01,$20,$14,$B0
    .byte $A5,$73,$30,$17,$A5,$72,$F0,$0D,$C6,$72,$A9,$4C,$85,$03,$A9,$00
    .byte $85,$04,$20,$03,$AC,$20,$17,$A0,$4C,$92,$A3,$A9,$1C,$85,$72,$20
    .byte $17,$A0,$C6,$72,$D0,$F9,$E6,$73,$20,$97,$AB,$A2,$0E,$A9,$08,$20
    .byte $5E,$A4,$A9,$01,$20,$84,$AB,$A0,$01,$20,$14,$B0,$A5,$73,$30,$06
    .byte $20,$17,$A0,$4C,$CE,$A3,$A9,$1C,$85,$72,$20,$17,$A0,$C6,$72,$D0
    .byte $F9,$E6,$73,$20,$97,$AB,$A2,$13,$A9,$11,$20,$5E,$A4,$A9,$01,$85
    .byte $19,$A9,$1F,$85,$72,$A9,$01,$20,$D2,$AD,$A9,$00,$85,$03,$A9,$08
    .byte $85,$04,$20,$C7,$AB,$20,$17,$A0,$C6,$72,$D0,$EE,$A9,$00,$85,$18
    .byte $85,$19,$A5,$AC,$29,$FC,$85,$AC,$A0,$01,$20,$14,$B0,$A5,$73,$30
    .byte $06,$20,$17,$A0,$4C,$1F,$A4,$A9,$1C,$85,$72,$20,$17,$A0,$C6,$72
    .byte $D0,$F9,$E6,$73,$20,$97,$AB,$A2,$14,$A9,$08,$20,$5E,$A4,$A9,$01
    .byte $20,$84,$AB,$A0,$01,$20,$14,$B0,$A5,$73,$30,$06,$20,$17,$A0,$4C
    .byte $4A,$A4,$E6,$73,$4C,$26,$A5,$48,$20,$61,$C2,$86,$75,$68,$20,$3E
    .byte $AC,$20,$6F,$A4,$20,$6B,$C2,$60

; (not executed during recorded play)
b11_sub_A46F:
    lda #$05
    sta $4D
    lda #$C0
    sta $4E
    lda #$00
    sta $7E
    sta $73
    lda #$08
    sta $78
    rts
    .byte $A2,$00,$A0,$00,$B9,$4D,$AF,$9D,$04,$02,$B9,$59,$AF,$9D,$07,$02
    .byte $B9,$65,$AF,$9D,$06,$02,$B9,$71,$AF,$9D,$05,$02,$E8,$E8,$E8,$E8
    .byte $C8,$C0,$0C,$D0,$DF,$60,$84,$00,$85,$01,$A2,$00,$A0,$00,$A5,$00
    .byte $9D,$04,$02,$B9,$3D,$AF,$9D,$05,$02,$A9,$01,$9D,$06,$02,$A5,$01
    .byte $9D,$07,$02,$A5,$01,$18,$69,$08,$85,$01,$C8,$98,$29,$03,$D0,$0E
    .byte $A5,$00,$18,$69,$08,$85,$00,$A5,$01,$38,$E9,$20,$85,$01,$E8,$E8
    .byte $E8,$E8,$C0,$10,$D0,$C8,$60,$A9,$13,$8D,$8E,$03,$A9,$3B,$8D,$8F
    .byte $03,$60,$A9,$37,$8D,$8A,$03,$A9,$17,$8D,$8B,$03,$A9,$30,$8D,$8E
    .byte $03,$A9,$2C,$8D,$8F,$03,$60,$A0,$10,$A9,$A0,$86,$71,$20,$A8,$A4
    .byte $A9,$30,$85,$72,$20,$E9,$A4,$A6,$71,$20,$60,$AB,$20,$48,$C0,$A5
    .byte $72,$10,$F1,$60,$A9,$3C,$85,$72,$20,$48,$C0,$C6,$72,$D0,$F9,$20
    .byte $97,$AB,$20,$ED,$C1,$A9,$F0,$20,$A1,$C1,$A9,$00,$85,$A6,$20,$4D
    .byte $C2,$20,$61,$C2,$60,$20,$4D,$C2,$20,$61,$C2,$20,$ED,$C1,$20,$A8
    .byte $AB,$20,$B4,$AB,$A9,$06,$85,$39,$A9,$01,$85,$1C,$85,$A6,$A2,$7A
    .byte $8E,$02,$01,$A2,$77,$8E,$05,$01,$20,$32,$C0,$A9,$2C,$20,$A1,$C1
    .byte $20,$57,$C2,$A9,$3C,$20,$56,$AB,$A2,$0F,$86,$75,$A9,$0E,$20,$3E
    .byte $AC,$20,$6F,$A4,$20,$48,$C0,$20,$6B,$C2,$A9,$01,$20,$84,$AB,$A9
    .byte $3C,$20,$56,$AB,$A0,$01,$20,$14,$B0,$A5,$73,$C9,$05,$F0,$06,$20
    .byte $48,$C0,$4C,$96,$A5,$A9,$5A,$20,$56,$AB,$A9,$01,$85,$73,$A0,$01
    .byte $20,$14,$B0,$A5,$73,$C9,$05,$F0,$09,$20,$6C,$A9,$20,$48,$C0,$4C
    .byte $B0,$A5,$A9,$01,$85,$73,$A9,$1C,$20,$56,$AB,$A0,$01,$20,$14,$B0
    .byte $A5,$73,$30,$06,$20,$48,$C0,$4C,$CD,$A5,$A9,$1C,$20,$56,$AB,$20
    .byte $97,$AB,$20,$ED,$C1,$A9,$0F,$A2,$10,$20,$5E,$A4,$A9,$02,$20,$84
    .byte $AB,$A0,$01,$20,$14,$B0,$A5,$73,$30,$06,$20,$48,$C0,$4C,$F3,$A5
    .byte $A9,$1C,$20,$56,$AB,$20,$97,$AB,$A9,$0E,$A2,$11,$20,$5E,$A4,$A9
    .byte $01,$20,$84,$AB,$A9,$F6,$20,$A1,$C1,$A9,$28,$20,$56,$AB,$A0,$01
    .byte $20,$14,$B0,$A5,$73,$30,$09,$20,$6C,$A9,$20,$48,$C0,$4C,$20,$A6
    .byte $A9,$00,$20,$A1,$C1,$A9,$16,$20,$A1,$C1,$A9,$1C,$20,$56,$AB,$20
    .byte $97,$AB,$20,$61,$C2,$A9,$00,$85,$1C,$A9,$01,$85,$7F,$A9,$0E,$8D
    .byte $70,$03,$A2,$01,$8E,$00,$A0,$A9,$01,$20,$5A,$AC,$20,$E9,$B6,$A9
    .byte $01,$85,$1B,$A9,$00,$85,$A6,$85,$7F,$20,$57,$C2,$20,$48,$C0,$20
    .byte $6B,$C2,$A9,$00,$20,$84,$AB,$A9,$1C,$20,$56,$AB,$A2,$00,$8E,$02
    .byte $01,$A9,$21,$8D,$00,$04,$A9,$80,$8D,$20,$05,$8D,$20,$06,$A9,$FE
    .byte $8D,$C0,$04,$8D,$00,$06,$A9,$01,$8D,$40,$05,$8D,$41,$05,$A9,$07
    .byte $8D,$80,$05,$8D,$C0,$05,$A9,$30,$8D,$8E,$03,$A9,$2C,$8D,$8F,$03
    .byte $A9,$C0,$8D,$40,$04,$8D,$20,$04,$A9,$16,$20,$A1,$C1,$A2,$00,$20
    .byte $F3,$DF,$AD,$C0,$04,$C9,$80,$8D,$00,$06,$90,$09,$20,$A5,$C0,$20
    .byte $48,$C0,$4C,$BF,$A6,$A9,$2D,$8D,$01,$04,$A9,$80,$8D,$41,$04,$8D
    .byte $21,$04,$AD,$C0,$04,$8D,$C1,$04,$8D,$01,$06,$AD,$20,$05,$8D,$21
    .byte $05,$8D,$21,$06,$A9,$01,$8D,$41,$05,$A9,$80,$8D,$00,$06,$A9,$22
    .byte $8D,$00,$04,$A2,$00,$20,$34,$E0,$AD,$20,$05,$C9,$20,$8D,$20,$06
    .byte $90,$09,$20,$A5,$C0,$20,$48,$C0,$4C,$05,$A7,$A9,$40,$8D,$20,$06
    .byte $A9,$FF,$8D,$C0,$05,$A9,$01,$85,$1B,$20,$B5,$A9,$A5,$1B,$D0,$F9
    .byte $A5,$1A,$D0,$F5,$A2,$00,$8E,$00,$A0,$A9,$06,$85,$1B,$20,$B5,$A9
    .byte $A5,$1B,$D0,$F9,$A9,$23,$8D,$01,$03,$A9,$C0,$8D,$02,$03,$A9,$20
    .byte $8D,$03,$03,$AA,$A9,$24,$9D,$04,$03,$CA,$10,$FA,$A9,$00,$8D,$24
    .byte $03,$A9,$1E,$85,$72,$20,$B5,$A9,$20,$9E,$A9,$C6,$72,$D0,$F6,$A2
    .byte $0F,$A9,$0F,$9D,$78,$03,$CA,$10,$FA,$20,$61,$C2,$A9,$01,$85,$1C
    .byte $A9,$10,$20,$3E,$AC,$A9,$01,$8D,$00,$A0,$85,$1B,$A9,$00,$85,$1A
    .byte $85,$1C,$A5,$AC,$09,$02,$85,$AC,$A9,$00,$20,$D2,$AD,$20,$6B,$C2
    .byte $20,$B5,$A9,$A5,$1B,$D0,$F9,$A5,$1A,$D0,$F5,$A9,$10,$8D,$00,$04
    .byte $A9,$EE,$8D,$20,$05,$8D,$20,$06,$A9,$40,$8D,$C0,$04,$8D,$00,$06
    .byte $A9,$00,$8D,$40,$05,$A9,$08,$8D,$C0,$05,$20,$F4,$A4,$A9,$80,$8D
    .byte $40,$04,$8D,$20,$04,$A9,$13,$20,$A1,$C1,$A2,$00,$20,$34,$E0,$AD
    .byte $20,$05,$C9,$70,$90,$11,$8D,$20,$06,$A9,$00,$8D,$60,$04,$20,$A5
    .byte $C0,$20,$48,$C0,$4C,$DC,$A7,$A9,$3C,$20,$56,$AB,$A9,$5A,$20,$56
    .byte $AB,$A9,$70,$8D,$04,$01,$20,$32,$C0,$A9,$A8,$85,$00,$A2,$00,$A0
    .byte $00,$A9,$B0,$9D,$E0,$02,$A9,$02,$9D,$E2,$02,$A5,$00,$9D,$E3,$02
    .byte $18,$69,$08,$85,$00,$B9,$7D,$AF,$18,$69,$80,$9D,$E1,$02,$E8,$E8
    .byte $E8,$E8,$C8,$C0,$07,$D0,$DA,$A9,$20,$8D,$93,$03,$A9,$5A,$20,$56
    .byte $AB,$A9,$01,$8D,$60,$04,$AD,$40,$04,$09,$20,$8D,$40,$04,$A9,$10
    .byte $8D,$00,$04,$A2,$00,$20,$34,$E0,$20,$A5,$C0,$20,$48,$C0,$AD,$40
    .byte $04,$30,$F0,$A9,$00,$8D,$20,$04,$8D,$40,$04,$20,$97,$AB,$A2,$70
    .byte $8E,$00,$01,$E8,$E8,$8E,$01,$01,$A2,$7C,$8E,$02,$01,$E8,$8E,$03
    .byte $01,$20,$32,$C0,$20,$61,$C2,$A9,$20,$20,$08,$AD,$A9,$23,$20,$82
    .byte $AD,$A9,$28,$20,$08,$AD,$A9,$2B,$20,$82,$AD,$A9,$20,$8D,$7B,$03
    .byte $20,$6B,$C2,$A9,$01,$85,$1B,$A9,$00,$85,$75,$85,$71,$A5,$75,$C9
    .byte $18,$B0,$2E,$A2,$00,$A5,$1A,$29,$08,$45,$72,$F0,$24,$A5,$72,$F0
    .byte $0F,$A5,$75,$20,$A7,$AC,$A9,$FF,$8D,$00,$03,$E6,$75,$4C,$E3,$A8
    .byte $A5,$75,$38,$E9,$11,$90,$0A,$09,$80,$20,$A7,$AC,$A9,$FF,$8D,$00
    .byte $03,$A5,$1A,$29,$08,$85,$72,$A5,$17,$18,$69,$33,$85,$17,$A5,$1A
    .byte $69,$00,$85,$1A,$C9,$F0,$90,$0E,$E6,$71,$A5,$1B,$69,$00,$29,$01
    .byte $85,$1B,$A9,$00,$85,$1A,$A5,$71,$C9,$02,$D0,$06,$A5,$1A,$C9,$88
    .byte $B0,$09,$20,$0C,$9E,$20,$48,$C0,$4C,$AF,$A8,$20,$0C,$9E,$20,$48
    .byte $C0,$4C,$1D,$A9,$60,$AD,$20,$04,$F0,$2C,$A2,$00,$20,$34,$E0,$AD
    .byte $20,$05,$C9,$EE,$B0,$20,$8D,$20,$06,$20,$A5,$C0,$AD,$20,$05,$38
    .byte $E9,$04,$8D,$00,$02,$18,$69,$08,$8D,$04,$02,$A9,$1C,$8D,$01,$02
    .byte $A9,$2C,$8D,$05,$02,$60,$A9,$00,$8D,$20,$04,$8D,$40,$04,$8D,$C0
    .byte $05,$A9,$F8,$8D,$00,$02,$8D,$04,$02,$60,$A9,$38,$8D,$04,$02,$8D
    .byte $08,$02,$A9,$80,$8D,$07,$02,$18,$69,$08,$8D,$0B,$02,$A9,$02,$8D
    .byte $06,$02,$8D,$0A,$02,$A0,$01,$A5,$A5,$29,$08,$D0,$02,$A0,$04,$8C
    .byte $05,$02,$C8,$8C,$09,$02,$A9,$1C,$8D,$92,$03,$60,$AD,$02,$03,$38
    .byte $E9,$20,$8D,$02,$03,$AD,$01,$03,$E9,$00,$8D,$01,$03,$A9,$FF,$8D
    .byte $00,$03,$60,$A9,$00,$85,$03,$A9,$08,$85,$04,$20,$21,$AC,$A5,$1B
    .byte $20,$27,$A9,$20,$48,$C0,$60,$20,$D7,$AA,$A2,$00,$A9,$09,$20,$BB
    .byte $AC,$A9,$0A,$20,$BB,$AC,$A9,$0B,$20,$BB,$AC,$A9,$FF,$8D,$00,$03
    .byte $A9,$00,$85,$18,$85,$1A,$85,$19,$85,$1B,$A5,$AC,$09,$01,$85,$AC
    .byte $20,$57,$C2,$20,$6B,$C2,$A9,$0E,$20,$A1,$C1,$A9,$07,$20,$84,$AB
    .byte $A9,$80,$8D,$20,$04,$8D,$40,$04,$A9,$60,$8D,$C0,$04,$8D,$00,$06
    .byte $A2,$00,$86,$72,$BD,$99,$AA,$8D,$20,$05,$8D,$20,$06,$A9,$2F,$8D
    .byte $00,$04,$A9,$FF,$85,$80,$20,$F4,$A4,$A5,$12,$29,$09,$F0,$29,$A5
    .byte $72,$F0,$0C,$20,$97,$AB,$20,$ED,$C1,$20,$48,$C0,$4C,$80,$FF,$20
    .byte $ED,$C1,$A9,$16,$20,$A1,$C1,$20,$97,$AB,$A9,$10,$20,$56,$AB,$A9
    .byte $F0,$20,$A1,$C1,$20,$48,$C0,$60,$A5,$12,$29,$30,$F0,$0C,$A0,$00
    .byte $29,$10,$D0,$01,$C8,$84,$72,$4C,$78,$AA,$A5,$12,$29,$04,$F0,$11
    .byte $A5,$72,$49,$01,$85,$72,$A4,$72,$B9,$99,$AA,$8D,$20,$05,$8D,$20
    .byte $06,$20,$A5,$C0,$A5,$80,$F0,$09,$C6,$80,$D0,$05,$A9,$0F,$20,$A1
    .byte $C1,$20,$48,$C0,$4C,$2B,$AA,$7C,$94
b11_loc_AA9B:
    jsr b11_sub_AAD7
    ldx #$00
    lda #$0C
    jsr b11_sub_ACBB
    lda #$FF
    sta $0300
    jsr b11_sub_AAAE
    rts

b11_sub_AAAE:
    lda #$00
    sta $18
    sta $1A
    sta $19
    sta $1B
    lda ppuctrl_shadow
    ora #$01
    sta ppuctrl_shadow
    jsr sub_C257
    jsr sub_C26B
    lda #$0E
    jsr queue_sound
    lda #$07
    jsr b11_sub_AB84
    lda #$FF
    jsr b11_sub_AB56
    jsr b11_sub_AB97
    rts

b11_sub_AAD7:
    jsr sub_C24D
    jsr sub_C261
    lda #$08
    sta ppuctrl_shadow
    sta PPUCTRL
    lda #$70
    sta $0100
    lda #$72
    sta $0101
    lda #$00
    sta $0102
    jsr restore_mmc3_regs
    lda #$24
    jsr b11_sub_AD08
    lda #$27
    jsr b11_sub_AD82
    jsr sub_C1ED
    jsr b11_sub_ABA8
    jsr b11_sub_ABB4
    rts

b11_sub_AB0A:
    jsr sub_C24D
    jsr sub_C261
    lda #$08
    sta ppuctrl_shadow
    sta PPUCTRL
    lda #$00
    sta MMC3_MIRRORING
    sta $41
    sta $19
    sta $18
    sta $1B
    sta $1A
    sta $71
    sta $72
    lda #$01
    sta $1C
    lda #$00
    jsr b11_sub_AC3E
    lda #$01
    sta $A6
    lda #$08
    sta $39
    jsr sub_C1ED
    jsr b11_sub_ABA8
    jsr b11_sub_ABB4
    lda #$0F
    sta $0388
    sta $037B
    sta $0385
    sta $0386
    sta $0387
    rts

b11_sub_AB56:
    sta $72
b11_loc_AB58:
    jsr wait_frame
    dec $72
    bne b11_loc_AB58
    rts

b11_sub_AB60:
    lda frame_counter
    and #$07
    bne b11_loc_AB83
    txa
    jsr b11_sub_ADD2
    ldy #$1F
b11_loc_AB6C:
    lda $0378,y
    sec
    sbc $72
    bpl b11_loc_AB76
    lda #$0F
b11_loc_AB76:
    sta $0378,y
    dey
    bpl b11_loc_AB6C
    lda $72
    sec
    sbc #$10
    sta $72
b11_loc_AB83:
    rts

b11_sub_AB84:
    sta $71
    lda #$30
    sta $72
b11_loc_AB8A:
    ldx $71
    jsr b11_sub_AB60
    jsr wait_frame
    lda $72
    bpl b11_loc_AB8A
    rts

b11_sub_AB97:
    lda #$00
    sta $2A
b11_loc_AB9B:
    jsr sub_D2AA
    jsr wait_frame
    lda $2A
    cmp #$04
    bne b11_loc_AB9B
    rts

b11_sub_ABA8:
    lda #$00
    tax
b11_loc_ABAB:
    sta $07C0,x
    inx
    cpx #$20
    bne b11_loc_ABAB
    rts

b11_sub_ABB4:
    ldx #$00
    txa
b11_loc_ABB7:
    sta $0400,x
    sta $0500,x
    sta $0600,x
    sta $0700,x
    inx
    bne b11_loc_ABB7
    rts

b11_sub_ABC7:
    lda $16
    clc
    adc $03
    sta $16
    lda $18
    adc $04
    sta $18
    lda $19
    adc #$00
    and #$01
    sta $19
    lda ppuctrl_shadow
    and #$FE
    ora $19
    sta ppuctrl_shadow
    rts
    .byte $A5,$16,$38,$E5,$03,$85,$16,$A5,$18,$E5,$04,$85,$18,$A5,$19,$E9
    .byte $00,$29,$01,$85,$19,$A5,$AC,$29,$FE,$05,$19,$85,$AC,$60,$A5,$17
    .byte $18,$65,$03,$85,$17,$A5,$1A,$65,$04,$85,$1A,$C9,$F0,$90,$0C,$A5
    .byte $1B,$69,$00,$85,$1B,$A5,$1A,$29,$0F,$85,$1A,$60,$A5,$17,$38,$E5
    .byte $03,$85,$17,$A5,$1A,$E5,$04,$85,$1A,$B0,$F0,$A5,$1B,$E9,$00,$85
    .byte $1B,$A5,$1A,$38,$E9,$10,$85,$1A,$60

b11_sub_AC3E:
    ldx #$00
    stx MMC3_MIRRORING
    jsr b11_sub_AC5A
    jsr b11_sub_B6E9
    lda #$24
    jsr b11_sub_AD08
    lda #$27
    jsr b11_sub_AD82
    lda ppuctrl_shadow
    and #$FC
    sta ppuctrl_shadow
    rts

b11_sub_AC5A:
    ldx #$00
    stx $18
    stx $19
    stx $1A
    stx $1B

b11_sub_AC64:
    asl a
    asl a
    tay
    lda b11_dat_AEE1,y
    sta $036C
    lda b11_dat_AEE3,y
    sta $0100
    lda b11_dat_AEE4,y
    sta $0101
    jsr restore_mmc3_regs
    lda b11_dat_AEE2,y
    jsr b11_sub_ADD2
    lda #$0A
    sta $A7
    rts

b11_sub_AC87:
    ldx #$00
    stx $18
    stx $19
    stx MMC3_MIRRORING
    jsr b11_sub_AC64
    jsr b11_sub_B6E9
    lda #$24
    jsr b11_sub_AD08
    lda #$27
    jsr b11_sub_AD82
    lda ppuctrl_shadow
    and #$FC
    sta ppuctrl_shadow
    rts
    .byte $48,$29,$7F,$0A,$A8,$B9,$8A,$97,$85,$08,$B9,$8B,$97,$85,$09,$A0
    .byte $00,$4C,$CC,$AC

b11_sub_ACBB:
    pha
    and #$7F
    asl a
    tay
    lda b11_dat_AE83,y
    sta $08
    lda b11_dat_AE84,y
    sta $09
    ldy #$00
    lda ($08),y
    sta $0301,x
    iny
    inx
    lda ($08),y
    sta $0301,x
    iny
    inx
    lda ($08),y
    sta $0301,x
    sta $00
    iny
    inx
    pla
    bmi b11_loc_ACF7
b11_loc_ACE6:
    lda ($08),y
    sta $0301,x
    iny
    inx
    dec $00
    bne b11_loc_ACE6
    lda #$00
    sta $0301,x
    rts
b11_loc_ACF7:
    lda #$24
    sta $0301,x
    iny
    inx
    dec $00
    bne b11_loc_ACF7
    lda #$00
    sta $0301,x
    rts

b11_sub_AD08:
    ldx PPUSTATUS
    pha
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    bmi b11_loc_AD33
    ldx #$04
    ldy #$00
    pla
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda #$24
b11_loc_AD24:
    sta PPUDATA
    iny
    bne b11_loc_AD24
    dex
    bne b11_loc_AD24
    lda ppuctrl_shadow
    sta PPUCTRL
    rts
b11_loc_AD33:
    pla
    sta $0301
    lda #$00
    sta $0302
    lda #$40
    sta $0303
    tay
    ldx #$00
b11_loc_AD44:
    lda #$24
    sta $0304,x
    inx
    dey
    bne b11_loc_AD44
    lda #$00
    sta $0304,x
b11_loc_AD52:
    lda #$FF
    sta $0300
    jsr sub_C0A5
    jsr wait_frame
    lda $0302
    adc #$40
    sta $0302
    lda $0301
    pha
    adc #$00
    sta $0301
    pla
    and #$04
    sta $00
    lda $0301
    and #$04
    eor $00
    beq b11_loc_AD52
    lda ppuctrl_shadow
    sta PPUCTRL
    rts

b11_sub_AD82:
    ldx PPUSTATUS
    pha
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    bmi b11_loc_ADA3
    pla
    sta PPUADDR
    lda #$C0
    sta PPUADDR
    ldx #$40
    lda #$00
b11_loc_AD9C:
    sta PPUDATA
    dex
    bne b11_loc_AD9C
    rts
b11_loc_ADA3:
    pla
    sta $0301
    lda #$C0
    sta $0302
    lda #$40
    sta $0303
    tay
    lda #$00
    tax
b11_loc_ADB5:
    sta $0304,x
    inx
    dey
    bne b11_loc_ADB5
    lda #$00
    sta $0304,x
    lda #$FF
    sta $0300
    jsr sub_C0A5
    jsr wait_frame
    lda ppuctrl_shadow
    sta PPUCTRL
    rts

b11_sub_ADD2:
    asl a
    tay
    lda b11_dat_B004,y
    sta $08
    lda b11_dat_B005,y
    sta $09
    ldy #$00
b11_loc_ADE0:
    lda ($08),y
    sta $0378,y
    iny
    cpy #$10
    bne b11_loc_ADE0
    rts
    .byte $24,$49,$0E,$01,$09,$09,$00,$24,$24,$C0,$24,$0C,$0A,$19,$0C,$18
    .byte $16,$27,$88,$01,$8C,$24,$69,$0D,$01,$09,$09,$00,$24,$24,$C0,$24
    .byte $63,$73,$40,$70,$63,$22,$78,$02,$0A,$1F,$24,$A6,$13,$0A,$24,$15
    .byte $12,$1D,$1D,$15,$0E,$24,$0B,$0A,$0C,$14,$10,$1B,$18,$1E,$17,$0D
    .byte $24,$89,$0F,$1C,$1D,$1B,$0E,$0E,$1D,$24,$24,$0F,$12,$10,$11,$1D
    .byte $0E,$1B,$24,$4E,$04,$02,$00,$01,$00,$27,$A6,$13,$BB,$BC,$75,$24
    .byte $25,$37,$4D,$2A,$39,$75,$26,$4D,$45,$4E,$3D,$24,$33,$51,$32,$24
    .byte $EB,$09,$10,$0A,$16,$0E,$24,$18,$1F,$0E,$1B,$25,$ED,$08,$0C,$18
    .byte $17,$1D,$12,$17,$1E,$0E,$26,$4D,$03,$0E,$17,$0D,$25,$CB,$09,$1D
    .byte $12,$16,$0E,$24,$18,$1F,$0E,$1B
b11_dat_AE83:
    .byte $EB
b11_dat_AE84:
    .byte $AD,$FC,$AD,$00,$AE,$10,$AE,$15,$AE,$2B,$AE,$3D,$AE,$44,$AE,$44
    .byte $AE,$5A,$AE,$66,$AE,$71,$AE,$77,$AE
b11_dat_AE9D:
    .byte $0F
b11_dat_AE9E:
    .byte $00,$10,$20,$20
b11_dat_AEA2:
    .byte $24,$24,$14,$14,$14
b11_dat_AEA7:
    .byte $34,$34,$24,$14,$24
b11_dat_AEAC:
    .byte $2F,$C0
b11_dat_AEAE:
    .byte $F8
b11_dat_AEAF:
    .byte $AC,$04,$00,$34,$00,$2F,$80,$30,$AC,$04,$04,$1C,$00,$2F,$C0,$A0
    .byte $3C,$04,$FF,$14,$00,$2F,$80,$40,$54,$04,$FC,$10,$00,$2F,$80,$78
    .byte $94,$04,$02,$10,$00,$2F,$80,$C8,$74,$00,$00,$00,$00
b11_dat_AEDC:
    .byte $00,$03,$02,$01,$04
b11_dat_AEE1:
    .byte $11
b11_dat_AEE2:
    .byte $05
b11_dat_AEE3:
    .byte $58
b11_dat_AEE4:
    .byte $6E,$0F,$06,$74,$78,$00,$06,$74,$78,$01,$01,$74,$76,$02,$06,$74
    .byte $76,$03,$01,$74,$76,$09,$06,$7C,$76,$0A,$06,$7C,$76,$07,$06,$7A
    .byte $76,$04,$06,$74,$76,$08,$06,$7A,$76,$0C,$06,$74,$78,$0D,$04,$74
    .byte $44,$06,$01,$58,$76,$05,$06,$7A,$76,$0B,$06,$7C,$76,$10,$06,$7C
    .byte $78,$03,$06,$74,$76,$0A,$03,$01,$04,$FF,$01,$01,$05,$11,$01,$01
    .byte $06,$FF,$01,$01,$07,$08,$01,$2B,$08,$96,$97,$D6,$D7,$A6,$A7,$E6
    .byte $E7,$A0,$D8,$F6,$F7,$B0,$F2,$D5,$E9,$32,$32,$38,$3A,$38,$40,$42
    .byte $40,$49,$49,$51,$51,$84,$84,$7C,$84,$8C,$7C,$84,$8C,$80,$88,$80
    .byte $88,$00,$01,$01,$01,$41,$01,$01,$41,$01,$41,$01,$41,$10,$20,$11
    .byte $30,$11,$21,$01,$21,$31,$31,$32,$32,$1D,$11,$0E,$24,$0E,$17,$0D
    .byte $0F,$01,$1B,$20,$0F,$05,$16,$27,$0F,$08,$1A,$28,$0F,$13,$20,$30
    .byte $0F,$0C,$1C,$20,$0F,$1C,$2C,$37,$0F,$17,$27,$37,$0F,$2C,$27,$37
    .byte $0F,$0F,$0F,$20,$0F,$0F,$0F,$0F,$0F,$16,$27,$36,$0F,$0F,$0F,$0F
    .byte $0F,$1C,$2C,$20,$0F,$0B,$1B,$3C,$0F,$0C,$1C,$37,$0F,$0C,$1C,$27
    .byte $0F,$0C,$1C,$20,$0F,$15,$26,$36,$0F,$17,$27,$37,$0F,$17,$27,$37
b11_dat_AFD4:
    .byte $0F,$07,$27,$20,$0F,$02,$26,$15,$0F,$1C,$2C,$3C,$0F,$1C,$24,$34
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$20,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
b11_dat_B004:
    .byte $84
b11_dat_B005:
    .byte $AF,$94,$AF,$A4,$AF,$B4,$AF,$C4,$AF,$D4,$AF,$E4,$AF,$F4,$AF

; (not executed during recorded play)
b11_sub_B014:
    sty $00
    lda $73
    asl a
    tax
    lda b11_dat_B027,x
    sta $0A
    lda b11_dat_B028,x
    sta $0B
    jmp ($0A)
b11_dat_B027:
    .byte $34
b11_dat_B028:
    .byte $B0,$6F,$B0,$A2,$B1,$B3,$B1,$E8,$B1,$33,$B0,$60,$A5,$00,$0A,$0A
    .byte $AA,$BD,$45,$B2,$85,$7C,$BD,$46,$B2,$85,$7B,$BD,$47,$B2,$85,$79
    .byte $8D,$FF,$02,$BD,$48,$B2,$85,$7A,$8D,$FC,$02,$A9,$C4,$8D,$FD,$02
    .byte $A9,$02,$8D,$FE,$02,$A5,$75,$0A,$AA,$BD,$90,$92,$85,$76,$BD,$91
    .byte $92,$85,$77,$A9,$01,$85,$73,$A9,$20,$8D,$93,$03,$A0,$00,$B1,$76
    .byte $C9,$FF,$D0,$0C,$A9,$FF,$85,$73,$A9,$F8,$85,$7A,$8D,$FC,$02,$60
    .byte $C9,$FE,$F0,$03,$4C,$18,$B1,$A5,$00,$0A,$0A,$AA,$BD,$1F,$B2,$85
    .byte $7B,$BD,$20,$B2,$85,$7C,$BD,$21,$B2,$85,$79,$8D,$FF,$02,$BD,$22
    .byte $B2,$85,$7A,$8D,$FC,$02,$E6,$78,$A5,$78,$C9,$0F,$90,$04,$A9,$00
    .byte $85,$78,$A6,$78,$A5,$7B,$18,$69,$40,$85,$7B,$A5,$7C,$69,$00,$85
    .byte $7C,$A5,$7A,$18,$69,$10,$C9,$E8,$90,$02,$A9,$D8,$85,$7A,$8D,$FC
    .byte $02,$CA,$D0,$E0,$A5,$7E,$F0,$26,$A9,$D8,$85,$7A,$8D,$FC,$02,$A5
    .byte $4E,$18,$69,$40,$85,$4E,$A5,$4D,$69,$00,$85,$4D,$C9,$07,$D0,$0E
    .byte $A5,$4E,$C9,$C0,$D0,$08,$A9,$04,$85,$4D,$A9,$00,$85,$4E,$A9,$03
    .byte $85,$73

b11_sub_B10A:
    lda $76
    clc
    adc #$01
    sta $76
    lda $77
    adc #$00
    sta $77
    rts
    .byte $C9,$FC,$D0,$0D,$A9,$8D,$8D,$04,$03,$A9,$24,$8D,$05,$03,$4C,$79
    .byte $B1,$C9,$FB,$D0,$08,$A9,$05,$85,$73,$20,$0A,$B1,$60,$C9,$FA,$D0
    .byte $08,$A9,$01,$85,$7E,$20,$0A,$B1,$60,$C9,$F7,$F0,$08,$C9,$F8,$F0
    .byte $04,$C9,$C3,$B0,$0B,$8D,$05,$03,$A9,$24,$8D,$04,$03,$4C,$79,$B1
    .byte $C9,$E6,$90,$04,$C9,$F0,$90,$0D,$29,$7F,$8D,$05,$03,$A9,$8C,$8D
    .byte $04,$03,$4C,$79,$B1,$29,$7F,$49,$30,$8D,$05,$03,$A9,$8B,$8D,$04
    .byte $03,$A5,$7B,$18,$69,$01,$85,$7B,$8D,$02,$03,$A5,$7C,$69,$00,$85
    .byte $7C,$8D,$01,$03,$A9,$82,$8D,$03,$03,$A9,$00,$8D,$06,$03,$20,$0A
    .byte $B1,$A9,$06,$85,$74,$A9,$02,$85,$73,$60,$C6,$74,$D0,$0C,$20,$4D
    .byte $B2,$A9,$FF,$8D,$00,$03,$A9,$01,$85,$73,$60,$A9,$00,$85,$01,$A0
    .byte $00,$A5,$78,$0A,$AA,$BD,$28,$B2,$18,$65,$01,$8D,$02,$03,$BD,$27
    .byte $B2,$69,$00,$8D,$01,$03,$A9,$18,$8D,$03,$03,$AA,$A9,$24,$99,$04
    .byte $03,$C8,$CA,$D0,$F9,$8E,$1C,$03,$A9,$FF,$8D,$00,$03,$E6,$73,$60
    .byte $A9,$20,$85,$01,$20,$B7,$B1,$A0,$00,$B1,$76,$C9,$F7,$F0,$18,$A9
    .byte $24,$8D,$04,$03,$8D,$05,$03,$A5,$76,$38,$E9,$01,$85,$76,$A5,$77
    .byte $E9,$00,$85,$77,$4C,$79,$B1,$8D,$05,$03,$A9,$24,$8D,$04,$03,$4C
    .byte $79,$B1,$A9,$01,$85,$73,$60,$AA,$24,$58,$30,$03,$24,$20,$08,$25
    .byte $C4,$26,$04,$26,$44,$26,$84,$26,$C4,$27,$04,$27,$44,$27,$84,$24
    .byte $04,$24,$44,$24,$84,$24,$C4,$25,$04,$25,$44,$25,$84,$24,$AA,$58
    .byte $30,$26,$03,$20,$88,$A5,$7A,$8D,$FC,$02,$A9,$C4,$8D,$FD,$02,$A9
    .byte $02,$8D,$FE,$02,$A5,$79,$18,$69,$08,$85,$79,$8D,$FF,$02,$60
b11_loc_B267:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B26F
    rts
b11_loc_B26F:
    clc
    lda $18
    pha
    adc $07
    sta $18
    sta $06
    pha
    lda $19
    adc #$00
    sta $19
    cmp $42
    bne b11_loc_B28D
    lda #$00
    sta $18
    sta $16
    pla
    pla
    rts
b11_loc_B28D:
    ldy $19
    iny
    sty $41
    lda $43
    bne b11_loc_B2A2
    inc $43
    pla
    and #$0C
    lsr a
    lsr a
    tax
    pla
    jmp b11_loc_B2B9
b11_loc_B2A2:
    lda $1C
    bne b11_loc_B2EF
    pla
    and #$0C
    lsr a
    lsr a
    tax
    pla
    and #$03
    clc
    adc $07
    lsr a
    lsr a
    beq b11_loc_B2EE
    jsr b11_sub_B4E9
b11_loc_B2B9:
    cpx #$00
    bne b11_loc_B2C7
    jsr b11_sub_B547
    jsr b11_sub_B4FF
    jsr b11_sub_B7A0
    rts
b11_loc_B2C7:
    cpx #$01
    bne b11_loc_B2DA
    jsr b11_sub_B4E1
    jsr b11_sub_B547
    lda #$08
    jsr b11_sub_B501
    jsr b11_sub_B7A0
    rts
b11_loc_B2DA:
    cpx #$02
    bne b11_loc_B2E5
    jsr b11_sub_B547
    jsr b11_sub_B7A0
    rts
b11_loc_B2E5:
    jsr b11_sub_B4E1
    jsr b11_sub_B547
    jsr b11_sub_B7A0
b11_loc_B2EE:
    rts
b11_loc_B2EF:
    pla
    and #$08
    tax
    pla
    and #$07
    clc
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B2EE
    jsr b11_sub_B4E9
    cpx #$00
    bne b11_loc_B30F
    jsr b11_sub_B547
    jsr b11_sub_B4FF
    jsr b11_sub_B7AC
    rts
b11_loc_B30F:
    jsr b11_sub_B547
    jsr b11_sub_B7AC
    rts
b11_loc_B316:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B31E
    rts
b11_loc_B31E:
    lda $43
    bne b11_loc_B323
    rts
b11_loc_B323:
    sec
    lda $18
    sta $06
    pha
    sbc $07
    sta $18
    pha
    php
    lda $19
    sbc #$00
    sta $19
    tay
    cmp #$FF
    bne b11_loc_B34A
    lda $07
    adc $18
    sta $07
    lda #$00
    sta $18
    sta $16
    sta $19
    sta $43
b11_loc_B34A:
    plp
    bcs b11_loc_B34E
    iny
b11_loc_B34E:
    sty $41
    lda $1C
    bne b11_loc_B3A4
    pla
    and #$0C
    lsr a
    lsr a
    clc
    adc #$01
    and #$03
    tax
    clc
    pla
    eor #$FF
    and #$03
    adc $07
    lsr a
    lsr a
    beq b11_loc_B3A3
    jsr b11_sub_B4E9
    cpx #$00
    bne b11_loc_B37C
    jsr b11_sub_B547
    jsr b11_sub_B4FF
    jsr b11_sub_B817
    rts
b11_loc_B37C:
    cpx #$01
    bne b11_loc_B38F
    jsr b11_sub_B4E1
    jsr b11_sub_B547
    lda #$08
    jsr b11_sub_B501
    jsr b11_sub_B817
    rts
b11_loc_B38F:
    cpx #$02
    bne b11_loc_B39A
    jsr b11_sub_B547
    jsr b11_sub_B817
    rts
b11_loc_B39A:
    jsr b11_sub_B4E1
    jsr b11_sub_B547
    jsr b11_sub_B817
b11_loc_B3A3:
    rts
b11_loc_B3A4:
    pla
    and #$08
    tax
    clc
    pla
    eor #$FF
    and #$07
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B3A3
    jsr b11_sub_B4E9
    cpx #$00
    bne b11_loc_B3C3
    jsr b11_sub_B547
    jsr b11_sub_B823
    rts
b11_loc_B3C3:
    jsr b11_sub_B547
    jsr b11_sub_B4FF
    jsr b11_sub_B823
    rts
b11_loc_B3CD:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B434
    clc
    lda $1A
    pha
    adc $07
    pha
    sta $1A
    cmp #$F0
    bcc b11_loc_B3ED
    lda $1B
    adc #$00
    sta $1B
    lda $1A
    and #$0F
    sta $1A
b11_loc_B3ED:
    lda $1B
    cmp $42
    bne b11_loc_B400
    lda #$00
    sta $1A
    sta $17
    sec
    lda $07
    sbc $1A
    sta $07
b11_loc_B400:
    pla
    and #$08
    tax
    pla
    and #$07
    clc
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B453
    cpx #$00
    bne b11_loc_B41F
    jsr b11_sub_B59A
    jsr b11_sub_B52A
    jsr b11_sub_B7B2
    jmp b11_sub_B425
b11_loc_B41F:
    jsr b11_sub_B59A
    jsr b11_sub_B7B2

b11_sub_B425:
    inc $3C
    lda $3C
    cmp #$1E
    bne b11_loc_B453
    inc $41
    lda #$00
    sta $3C
    rts
b11_loc_B434:
    bne b11_loc_B453
    lda ppuctrl_shadow
    and #$02
    bne b11_loc_B453
    clc
    lda $1A
    adc $07
    sta $1A
    cmp #$F0
    bcc b11_loc_B453
    lda $1B
    adc #$00
    sta $1B
    lda #$00
    sta $1A
    sta $17
b11_loc_B453:
    rts

b11_sub_B454:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B4BC
    sec
    lda $1A
    pha
    sbc $07
    sta $1A
    pha
    bcs b11_loc_B480
    lda $1B
    sbc #$00
    sta $1B
    bpl b11_loc_B479
    lda #$00
    sta $17
    sta $1A
    sta $1B
    pla
    pla
    rts
b11_loc_B479:
    sec
    lda $1A
    sbc #$10
    sta $1A
b11_loc_B480:
    pla
    and #$08
    tax
    clc
    pla
    eor #$FF
    and #$07
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B4E0
    cpx #$00
    bne b11_loc_B4A3
    dec $41
    jsr b11_sub_B59A
    jsr b11_sub_B52A
    jsr b11_sub_B829
    jmp b11_loc_B4AB
b11_loc_B4A3:
    dec $41
    jsr b11_sub_B59A
    jsr b11_sub_B829
b11_loc_B4AB:
    inc $41
    dec $3C
    lda $3C
    cmp #$FF
    bne b11_loc_B4E0
    dec $41
    lda #$1D
    sta $3C
    rts
b11_loc_B4BC:
    bne b11_loc_B4E0
    sec
    lda $1A
    sbc $07
    sta $1A
    bcs b11_loc_B4E0
    lda $1B
    sbc #$00
    sta $1B
    bpl b11_loc_B4D9
    lda #$00
    sta $17
    sta $1A
    sta $1B
    beq b11_loc_B4E0
b11_loc_B4D9:
    lda $1A
    sec
    sbc #$10
    sta $1A
b11_loc_B4E0:
    rts

b11_sub_B4E1:
    lda $41
    clc
    adc #$04
    sta $41
    rts

b11_sub_B4E9:
    lda #$00
    sta $3C
    lda $06
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    rts

b11_sub_B4FF:
    lda #$00

b11_sub_B501:
    ldx $40
    clc
    adc #$23
    sta $0346,x
    lda $3C
    lsr a
    lsr a
    ora #$C0
    sta $0347,x
    ldy #$CC
    lda $3C
    and #$02
    beq b11_loc_B51C
    ldy #$33
b11_loc_B51C:
    tya
    sta $0348,x
    lda $40
    eor #$0B
    sta $40
    inc $0345
    rts

b11_sub_B52A:
    ldx $40
    lda #$23
    sta $0346,x
    lda $3C
    and #$1C
    asl a
    ora #$C0
    sta $0347,x
    ldy #$F0
    lda $3C
    and #$02
    beq b11_loc_B51C
    ldy #$0F
    bne b11_loc_B51C

b11_sub_B547:
    txa
    and #$01
    asl a
    asl a
    asl a
    eor #$20
    ldx $3E
    stx $03
    sta $0301,x
    lda $3C
    sta $0302,x
    lda $40
    sta $04
    lda $3C
    and #$1C
    lsr a
    lsr a
    sta $02
b11_loc_B567:
    jsr b11_sub_B661
    lda $3C
    and #$02
    lsr a
    tay
    jsr b11_sub_B5EB
    lda $00
    pha
    iny
    iny
    jsr b11_sub_B5EB
    ldx $04
    pla
    ora $00
    sta $0349,x
    inc $04
    lda $02
    clc
    adc #$08
    sta $02
    and #$40
    beq b11_loc_B567
b11_loc_B590:
    inc $0300
    lda $3E
    eor #$22
    sta $3E
    rts

b11_sub_B59A:
    ldx $3E
    stx $03
    lda $40
    sta $04
    lda $3C
    pha
    and #$18
    lsr a
    lsr a
    lsr a
    ora #$20
    sta $0301,x
    pla
    and #$07
    asl a
    asl a
    asl a
    asl a
    asl a
    sta $0302,x
    lda $3C
    asl a
    and #$38
    sta $02
b11_loc_B5C1:
    jsr b11_sub_B661
    lda $3C
    and #$02
    tay
    jsr b11_sub_B5EB
    lda $00
    pha
    iny
    jsr b11_sub_B5EB
    pla
    ora $00
    sta $00
    ldx $04
    sta $0349,x
    inc $04
    lda $02
    inc $02
    eor $02
    and #$08
    beq b11_loc_B5C1
    bne b11_loc_B590

b11_sub_B5EB:
    tya
    pha
    lda ($0C),y
    tay
    ldx $03
    lda $1C
    lsr a
    lda $3C
    and #$01
    bne b11_loc_B61D
    bcs b11_loc_B60D
    lda b10_dat_8000,y
    sta $0303,x
    inx
    lda b10_dat_8200,y
    sta $0303,x
    jmp b11_loc_B63C
b11_loc_B60D:
    lda b10_dat_8000,y
    sta $0303,x
    inx
    lda b10_dat_8100,y
    sta $0303,x
    jmp b11_loc_B63C
b11_loc_B61D:
    bcs b11_loc_B62F
    lda b10_dat_8100,y
    sta $0303,x
    inx
    lda b10_dat_8300,y
    sta $0303,x
    jmp b11_loc_B63C
b11_loc_B62F:
    lda b10_dat_8200,y
    sta $0303,x
    inx
    lda b10_dat_8300,y
    sta $0303,x
b11_loc_B63C:
    inx
    stx $03
    lda b10_dat_8400,y
    and #$03
    sta $00
    pla
    tay
    sta $01
    and #$02
    beq b11_loc_B656
    asl $00
    asl $00
    asl $00
    asl $00
b11_loc_B656:
    lda $01
    and #$01
    beq b11_loc_B660
    asl $00
    asl $00
b11_loc_B660:
    rts

b11_sub_B661:
    ldy $41
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    lda #$00
    sta $08
    lda $036C,y
    pha
    lsr a
    ror $08
    lsr a
    ror $08
    sta $09
    pla
    asl a
    asl a
    asl a
    clc
    adc #$00
    adc $08
    sta $08
    lda #$8D
    adc $09
    sta $09
    lda $08
    clc
    adc #$40
    sta $0A
    lda $09
    adc #$00
    sta $0B
    lda $02
    pha
    and #$07
    tax
    inx
    pla
    lsr a
    lsr a
    lsr a
    tay
    lda ($0A),y
    ldy #$85
b11_loc_B6A8:
    asl a
    dex
    bne b11_loc_B6A8
    bcc b11_loc_B6B0
    ldy #$89
b11_loc_B6B0:
    sty $0D
    ldy $02
    lda ($08),y
    sta $0C
    lda #$00
    asl $0C
    rol a
    asl $0C
    rol a
    clc
    adc $0D
    sta $0D
    rts
b11_loc_B6C6:
    lda prg_bank_8000
    pha
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b11_sub_B91C
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    lda $0300
    beq b11_loc_B6E1
    jsr b11_sub_B784
b11_loc_B6E1:
    lda $0345
    beq b11_sub_B6E9
    jsr b11_sub_B784

b11_sub_B6E9:
    lda #$00
    sta $3C
    sta $3E
    sta $3D
    sta $3F
    sta $40
    sta $44
    lda $1C
    lsr a
    bcs b11_loc_B744
    lda $19
    sta $41
b11_loc_B700:
    ldx #$00
    jsr b11_sub_B547
    jsr b11_sub_B7A0
    jsr b11_sub_B4FF
    jsr b11_sub_B784
    ldx #$00
    jsr b11_sub_B547
    jsr b11_sub_B7A0
    jsr b11_sub_B784
    lda $3C
    bne b11_loc_B700
    lda $1C
    bne b11_loc_B75A
    jsr b11_sub_B4E1
b11_loc_B724:
    ldx #$01
    jsr b11_sub_B547
    jsr b11_sub_B7A0
    lda #$08
    jsr b11_sub_B501
    jsr b11_sub_B784
    ldx #$01
    jsr b11_sub_B547
    jsr b11_sub_B7A0
    jsr b11_sub_B784
    lda $3C
    bne b11_loc_B724
    rts
b11_loc_B744:
    lda $1B
    sta $41
b11_loc_B748:
    jsr b11_sub_B75B
    lda $3C
    cmp #$1C
    bne b11_loc_B748
    dec $41
    jsr b11_sub_B75B
    lda #$1B
    sta $3C
b11_loc_B75A:
    rts

b11_sub_B75B:
    jsr b11_sub_B59A
    jsr b11_sub_B7B2
    jsr b11_sub_B52A
    jsr b11_sub_B76D
    jsr b11_sub_B59A
    jsr b11_sub_B7B2

b11_sub_B76D:
    lda ppuctrl_shadow
    bpl b11_loc_B77A
    jsr wait_frame
    jsr wait_frame
    jmp b11_loc_B780
b11_loc_B77A:
    jsr sub_C668
    jsr sub_C6BA
b11_loc_B780:
    jsr b11_sub_B425
    rts

b11_sub_B784:
    lda ppuctrl_shadow
    bpl b11_loc_B791
    jsr wait_frame
    jsr wait_frame
    jmp b11_loc_B797
b11_loc_B791:
    jsr sub_C668
    jsr sub_C6BA
b11_loc_B797:
    inc $3C
    lda $3C
    and #$1F
    sta $3C
    rts

b11_sub_B7A0:
    jsr b11_sub_B913
    lda $41
    and #$03
    sta $07
    jmp b11_loc_B7B9

b11_sub_B7AC:
    jsr b11_sub_B913
    jmp b11_loc_B7B5

b11_sub_B7B2:
    jsr b11_sub_B90A
b11_loc_B7B5:
    lda $41
    sta $07
b11_loc_B7B9:
    ldy $3B
    lda $3C
    and #$FE
    asl a
    asl a
    asl a
    sta $02
b11_loc_B7C4:
    lda $1C
    bne b11_loc_B7EF
    lda ($0A),y
    and #$03
    cmp $07
    bcc b11_loc_B80B
    bne b11_loc_B816
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B80B
    bne b11_loc_B816
    lda $41
    and #$04
    lsr a
    lsr a
    sta $01
    lda $07A0,y
    and #$0F
    cmp $01
    bne b11_loc_B80B
    beq b11_loc_B803
b11_loc_B7EF:
    lda ($0A),y
    and #$0F
    cmp $07
    bcc b11_loc_B80B
    bne b11_loc_B816
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B80B
    bne b11_loc_B816
b11_loc_B803:
    lda $07C0,y
    bpl b11_loc_B80B
    jsr b11_sub_B88C
b11_loc_B80B:
    iny
    sty $3A
    cpy #$20
    bne b11_loc_B7C4
    ldy #$1F
    sty $3A
b11_loc_B816:
    rts

b11_sub_B817:
    jsr b11_sub_B913
    lda $41
    and #$03
    sta $07
    jmp b11_loc_B830

b11_sub_B823:
    jsr b11_sub_B913
    jmp b11_loc_B82C

b11_sub_B829:
    jsr b11_sub_B90A
b11_loc_B82C:
    lda $41
    sta $07
b11_loc_B830:
    ldy $3A
    lda $3C
    and #$FE
    asl a
    asl a
    asl a
    sta $02
b11_loc_B83B:
    lda $1C
    bne b11_loc_B866
    lda ($0A),y
    and #$03
    cmp $07
    bcc b11_loc_B88B
    bne b11_loc_B882
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B88B
    bne b11_loc_B882
    lda $41
    and #$04
    lsr a
    lsr a
    sta $01
    lda $07A0,y
    and #$0F
    cmp $01
    bne b11_loc_B882
    beq b11_loc_B87A
b11_loc_B866:
    lda ($0A),y
    and #$0F
    cmp $07
    bcc b11_loc_B88B
    bne b11_loc_B882
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B88B
    bne b11_loc_B882
b11_loc_B87A:
    lda $07C0,y
    bpl b11_loc_B882
    jsr b11_sub_B88C
b11_loc_B882:
    dey
    sty $3B
    bpl b11_loc_B83B
    ldy #$00
    sty $3B
b11_loc_B88B:
    rts

b11_sub_B88C:
    lda planet
    asl a
    asl a
    asl a
    sta $01
    tya
    pha
    lda $07C0,y
    and #$0F
    clc
    adc $01
    tay
    lda b11_dat_B9AC,y
    sta $00
    pla
    tay
    lda $3E
    eor #$22
    sta $06
    lda $1C
    and #$01
    eor #$01
    clc
    adc #$01
    sta $04
    lda $3C
    and #$01
    sta $05
    sta $03
    ldx $0780,y
    lda $1C
    and #$01
    bne b11_loc_B8CC
    sta $03
    ldx $07A0,y
b11_loc_B8CC:
    txa
    lsr a
    lsr a
    lsr a
    adc $06
    tax
    lda area
    cmp #$0F
    beq b11_loc_B8E9
    lda $00
    sec
    sbc $03
    sbc $05
    sta $0303,x
    sbc $04
    sta $0304,x
    rts
b11_loc_B8E9:
    lda $3C
    and #$01
    bne b11_loc_B8FB
    lda $00
    sta $0303,x
    clc
    adc #$10
    sta $0304,x
    rts
b11_loc_B8FB:
    clc
    lda $00
    adc #$01
    sta $0303,x
    clc
    adc #$10
    sta $0304,x
    rts

b11_sub_B90A:
    lda #$A0
    sta $0A
    lda #$07
    sta $0B
    rts

b11_sub_B913:
    lda #$80
    sta $0A
    lda #$07
    sta $0B
    rts

b11_sub_B91C:
    lda #$00
    sta $08
    lda stage_in_planet
    lsr a
    ror $08
    lsr a
    ror $08
    clc
    lda #$00
    adc $08
    sta $08
    lda #$9D
    adc #$00
    sta $09
    lda $08
    adc #$20
    sta $0A
    lda $09
    adc #$00
    sta $0B
    ldy #$00
b11_loc_B943:
    lda ($0A),y
    pha
    and #$F0
    sta $0780,y
    pla
    and #$0F
    asl a
    asl a
    asl a
    asl a
    sta $07A0,y
    lda ($08),y
    pha
    and #$80
    sta $00
    pla
    pha
    and #$70
    lsr a
    lsr a
    lsr a
    lsr a
    sta $07C0,y
    ora $00
    sta $07C0,y
    pla
    and #$0F
    sta $00
    lda $1C
    lsr a
    bcc b11_loc_B981
    lda $07A0,y
    ora $00
    sta $07A0,y
    jmp b11_loc_B9A6
b11_loc_B981:
    beq b11_loc_B98E
    lda $0780,y
    ora $00
    sta $0780,y
    jmp b11_loc_B9A6
b11_loc_B98E:
    lda $00
    and #$03
    ora $0780,y
    sta $0780,y
    lda $00
    and #$04
    beq b11_loc_B9A6
    lda $07A0,y
    ora #$01
    sta $07A0,y
b11_loc_B9A6:
    iny
    cpy #$20
    bne b11_loc_B943
    rts
b11_dat_B9AC:
    .byte $7F,$00,$00,$00,$00,$00,$00,$00,$7F,$7B,$FF,$00,$00,$00,$00,$00
    .byte $7F,$FF,$00,$00,$00,$00,$00,$00,$7F,$A5,$85,$95,$EE,$8E,$AE,$CE
    .byte $FF,$FB,$F7,$F3,$EF,$EB,$DF,$00,$00,$00,$00,$00,$00,$00,$00,$00
b11_loc_B9DC:
    ldx #$01
b11_loc_B9DE:
    lda $48,x
    bne b11_loc_B9E8
    jsr b11_sub_B9EE
    jmp b11_loc_B9EA
b11_loc_B9E8:
    dec $48,x
b11_loc_B9EA:
    dex
    bpl b11_loc_B9DE
    rts

b11_sub_B9EE:
    stx $00
    lda stage_in_planet
    asl a
    clc
    adc $00
    tay
    lda b10_loc_9F8E+14,y
    tay
    lda $9FA4,y
    beq b11_loc_BA2A
    inc $46,x
    lda $46,x
    cmp $9FA4,y
    bcc b11_loc_BA0D
    lda #$00
    sta $46,x
b11_loc_BA0D:
    lda $46,x
    asl a
    sta $01
    tya
    clc
    adc $01
    tay
    lda $9FA5,y
    sta $48
    iny
    lda $9FA5,y
    sta $0100,x
    txa
    pha
    jsr restore_mmc3_regs
    pla
    tax
b11_loc_BA2A:
    rts
    .byte $0A,$0A,$0A,$0A,$99,$A0,$07,$B1,$08,$48,$29,$80,$85,$00,$68,$48
    .byte $29,$70,$4A,$4A,$4A,$4A,$99,$C0,$07,$05,$00,$99,$C0,$07,$68,$29
    .byte $0F,$85,$00,$A5,$1C,$4A,$90,$0B,$B9,$A0,$07,$05,$00,$99,$A0,$07
    .byte $4C,$83,$BA,$F0,$0B,$B9,$80,$07,$05,$00,$99,$80,$07,$4C,$83,$BA
    .byte $A5,$00,$29,$03,$19,$80,$07,$99,$80,$07,$A5,$00,$29,$04,$F0,$08
    .byte $B9,$A0,$07,$09,$01,$99,$A0,$07,$C8,$C0,$20,$D0,$98,$60,$7F,$00
    .byte $00,$00,$00,$00,$00,$00,$7F,$7B,$FF,$00,$00,$00,$00,$00,$7F,$FF
    .byte $00,$00,$00,$00,$00,$00,$7F,$A5,$85,$95,$EE,$8E,$AE,$CE,$FF,$FB
    .byte $F7,$F3,$EF,$EB,$DF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2,$01
    .byte $B5,$48,$D0,$06,$20,$CB,$BA,$4C,$C7,$BA,$D6,$48,$CA,$10,$F1,$60
    .byte $86,$00,$A5,$A9,$0A,$18,$65,$00,$A8,$B9,$9C,$9F,$A8,$B9,$A4,$9F
    .byte $F0,$2A,$F6,$46,$B5,$46,$D9,$A4,$9F,$90,$04,$A9,$00,$95,$46,$B5
    .byte $46,$0A,$85,$01,$98,$18,$65,$01,$A8,$B9,$A5,$9F,$85,$48,$C8,$B9
    .byte $A5,$9F,$9D,$00,$01,$8A,$48,$20,$32,$C0,$68,$AA,$60,$FF,$FF,$BF
    .byte $FF,$FF,$FF,$FF,$FF,$E7,$FF,$FF,$FF,$AB,$FF,$FE,$FF,$FF,$FF,$FB
    .byte $FF,$FE,$FF,$EF,$FF,$FF,$FF,$EF,$FF,$FF,$FF,$FF,$FE,$FF,$FF,$FF
    .byte $FF,$FE,$FF,$FF,$FF,$FF,$FF,$BF,$FF,$EF,$FF,$FB,$FF,$F2,$FF,$FF
    .byte $FF,$FF,$FF,$BB,$FF,$EE,$FF,$FF,$FF,$AB,$FF,$9F,$FF,$FF,$FF,$BB
    .byte $FF,$FE,$FF,$FE,$FF,$FE,$FF,$FF,$FF,$DA,$FF,$FF,$FF,$AB,$FF,$FA
    .byte $FF,$FA,$FF,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$FF,$FA,$FF,$FF
    .byte $FF,$BF,$FF,$BF,$FF,$FB,$FF,$FF,$FF,$FF,$FF,$FD,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$EB,$FF,$EA,$FF,$BE,$FF,$FB,$FF,$FF,$F7,$EF,$FF,$BE
    .byte $7F,$FF,$FF,$FF,$FF,$EF,$FF,$EE,$FF,$FE,$FF,$FE,$FF,$FF,$FF,$EF
    .byte $FF,$FF,$FF,$BB,$FF,$EF,$FF,$FF,$FF,$FF,$FF,$BE,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FF,$FE
    .byte $FF,$EF,$FF,$EF,$FF,$EF,$FF,$BF,$FF,$FF,$FF,$FB,$FF,$FF,$FF,$FF
    .byte $FF,$EB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$FF,$AF,$FF,$FF,$FF,$FF
    .byte $FF,$EB,$FF,$EF,$FF,$FF,$FF,$FF,$FF,$EF,$FF,$EF,$FF,$BF,$FF,$EB
    .byte $FF,$BF,$FF,$EB,$FF,$BA,$FF,$BB,$FF,$BE,$FF,$AF,$FF,$FF,$FF,$FF
    .byte $FF,$FB,$FF,$EB,$FF,$FF,$55,$7F,$5F,$FF,$5D,$FF,$75,$FF,$55,$FF
    .byte $75,$FF,$B7,$FF,$75,$FF,$FD,$FF,$D7,$FF,$7D,$FD,$5D,$FB,$57,$FF
    .byte $75,$FF,$55,$DF,$57,$37,$55,$77,$D4,$DF,$54,$CD,$41,$BA,$19,$A3
    .byte $00,$FC,$14,$38,$01,$73,$04,$96,$55,$80,$51,$81,$50,$F4,$11,$51
    .byte $40,$51,$41,$33,$01,$59,$74,$FF,$7B,$9B,$41,$EC,$92,$FB,$05,$FF
    .byte $1D,$BC,$81,$BE,$DF,$D7,$41,$F1,$17,$EE,$54,$F2,$DC,$9D,$05,$F6
    .byte $44,$CC,$54,$53,$12,$4A,$74,$BB,$54,$75,$95,$1E,$14,$AE,$15,$C1
    .byte $5C,$C5,$41,$EC,$46,$D3,$15,$1A,$41,$B7,$01,$61,$51,$D5,$15,$15
    .byte $14,$00,$44,$CF,$49,$FF,$F4,$7F,$74,$CF,$57,$C5,$15,$DB,$5D,$FF
    .byte $0F,$BF,$75,$BB,$FC,$AF,$5D,$FB,$5D,$FF,$75,$BE,$DD,$5F,$9D,$DF
    .byte $51,$DE,$E6,$AF,$7B,$2D,$51,$57,$94,$EC,$51,$69,$00,$9A,$50,$3F
    .byte $54,$14,$01,$49,$15,$C1,$04,$9E,$14,$D1,$15,$57,$44,$38,$04,$0E
    .byte $41,$28,$00,$00,$04,$AA,$71,$74,$05,$6B,$85,$69,$05,$DE,$15,$BE
    .byte $44,$76,$54,$C9,$11,$B0,$10,$61,$81,$FD,$55,$F8,$51,$4D,$21,$ED
    .byte $41,$92,$0D,$DF,$09,$BD,$54,$BD,$51,$0E,$15,$ED,$41,$6E,$51,$7D
    .byte $50,$2E,$C5,$DE,$14,$0E,$41,$F7,$41,$29,$11,$81,$40,$90,$44,$1D
    .byte $00,$4F,$51,$02,$54,$3F,$35,$7F,$D5,$3F,$15,$7D,$75,$FD,$F3,$FB
    .byte $15,$FF,$5A,$FE,$77,$7F,$5F,$9F,$F4,$FF,$75,$FF,$57,$3F,$5F,$EF
    .byte $47,$FF,$53,$DF,$75,$5A,$15,$56,$54,$0D,$55,$F4,$75,$2C,$14,$D5
    .byte $44,$E5,$15,$61,$04,$94,$41,$84,$14,$21,$05,$0C,$41,$CC,$11,$2E
    .byte $40,$9D,$10,$B2,$54,$BA,$55,$FF,$55,$DE,$44,$C3,$45,$BE,$11,$D5
    .byte $5C,$FF,$54,$BC,$75,$A7,$13,$76,$14,$5A,$4C,$F2,$2C,$FE,$75,$46
    .byte $78,$FA,$34,$5D,$09,$7F,$40,$57,$01,$B4,$59,$63,$15,$A1,$45,$39
    .byte $04,$9B,$10,$A6,$44,$DE,$01,$FD,$55,$B0,$05,$25,$14,$15,$05,$00
    .byte $04,$06,$44,$52,$41,$DB,$59,$9F,$F5,$EB,$05,$CF,$11,$D3,$1D,$F7
    .byte $55,$C7,$C5,$FD,$FF,$FF,$75,$FA,$75,$F3,$C4,$DF,$55,$3F,$71,$CC
    .byte $59,$DF,$56,$9F,$49,$32,$05,$66,$40,$7B,$11,$34,$50,$EF,$00,$E3
    .byte $45,$B9,$05,$0F,$51,$7B,$05,$22,$51,$04,$41,$C2,$45,$93,$04,$B6
    .byte $04,$14,$11,$3C,$10,$39,$44,$34,$D0,$7F,$05,$72,$04,$F9,$51,$9F
    .byte $45,$73,$16,$72,$50,$68,$00,$65,$00,$F4,$14,$39,$44,$6A,$41,$83
    .byte $44,$CF,$15,$CC,$10,$5A,$04,$5F,$41,$4C,$14,$67,$01,$5F,$25,$6F
    .byte $01,$3F,$55,$97,$41,$DA,$05,$45,$14,$61,$51,$58,$01,$13,$81,$0E
    .byte $11,$03,$01,$F1,$00,$7F,$77,$F6,$75,$BC,$7D,$F7,$5C,$FE,$F5,$FF
    .byte $73,$BF,$5C,$FF,$DD,$FF,$D5,$BF,$53,$FF,$DD,$FF,$55,$FF,$DD,$FB
    .byte $D7,$FF,$D5,$FF,$5E,$3F,$45,$EF,$75,$93,$D5,$79,$65,$DE,$54,$AD
    .byte $01,$56,$54,$9E,$94,$F2,$04,$2B,$45,$42,$81,$CA,$01,$93,$10,$C6
    .byte $04,$F4,$55,$4C,$01,$7E,$11,$FD,$17,$4F,$D1,$7D,$4D,$B9,$D1,$A6
    .byte $01,$F7,$00,$4D,$11,$E1,$70,$3F,$D4,$C7,$51,$F2,$18,$47,$10,$DF
    .byte $65,$B7,$DD,$BD,$55,$83,$55,$D4,$04,$F7,$54,$0F,$44,$36,$55,$93
    .byte $55,$0E,$45,$E9,$40,$29,$00,$E8,$01,$12,$55,$FC,$04,$14,$04,$04
    .byte $54,$02,$45,$BC,$04,$B7,$3D,$BF,$55,$F9,$FD,$FE,$54,$FF,$51,$FF
    .byte $DD,$3F,$57,$FB,$55,$F7,$CC,$FB,$55,$7B,$75,$FF,$55,$FD,$54,$FE
    .byte $77,$DB,$93,$BE,$5F,$79,$05,$14,$04,$EE,$5D,$1D,$75,$39,$40,$CF
    .byte $15,$1A,$45,$4F,$14,$B6,$05,$21,$01,$7F,$10,$E1,$00,$C8,$55,$A0
    .byte $55,$4D,$01,$8B,$50,$7B,$14,$9D,$57,$0F,$74,$E5,$55,$4D,$44,$87
    .byte $41,$35,$C5,$5F,$05,$F5,$05,$EA,$10,$17,$75,$EF,$24,$91,$10,$6A
    .byte $55,$03,$56,$F3,$11,$E5,$45,$76,$41,$FB,$54,$4D,$51,$EE,$44,$2E
    .byte $05,$E1,$15,$52,$05,$FC,$01,$CF,$14,$A6,$45,$C0,$51,$B5,$14,$C1
    .byte $11,$8A,$14,$15,$00,$FF,$7D,$FD,$B5,$FF,$4D,$76,$E0,$FF,$47,$DF
    .byte $47,$7F,$15,$FF,$7F,$FF,$75,$FD,$E5,$7F,$DF,$FD,$15,$FF,$57,$BF
    .byte $C5,$FB,$D5,$FA,$05,$3D,$94,$C7,$56,$E3,$25,$D1,$17,$1A,$01,$8D
    .byte $0C,$AD,$05,$0F,$50,$03,$15,$5F,$54,$15,$44,$88,$05,$09,$40,$4E
    .byte $50,$8F,$00,$95,$10,$BC,$F4,$FF,$71,$5C,$41,$6F,$54,$7F,$55,$D9
    .byte $09,$D7,$15,$9C,$D7,$9B,$7C,$8F,$45,$F9,$41,$72,$11,$FE,$55,$3F
    .byte $4D,$D5,$13,$DB,$55,$6F,$44,$6F,$51,$81,$4D,$95,$15,$24,$15,$BD
    .byte $55,$9C,$04,$6B,$01,$33,$50,$F3,$51,$76,$04,$0E,$51,$13,$50,$88
    .byte $01,$61,$10,$88,$00,$DE,$E6,$FB,$75,$CB,$7D,$7D,$D5,$FF,$C1,$FF
    .byte $D5,$F8,$45,$FF,$D1,$EE,$B6,$CE,$33,$D7,$50,$FE,$D5,$BC,$65,$FA
    .byte $75,$3B,$F5,$3F,$36,$7F,$14,$35,$55,$CC,$05,$3B,$11,$76,$44,$0F
    .byte $15,$10,$05,$69,$54,$5C,$10,$02,$41,$3E,$05,$20,$10,$CB,$10,$0F
    .byte $00,$84,$40,$A9,$14,$53,$55,$B9,$04,$FD,$14,$65,$50,$0B,$15,$7F
    .byte $00,$39,$04,$D7,$14,$54,$14,$D4,$21,$08,$44,$79,$07,$20,$0D,$C3
    .byte $D4,$ED,$00,$3E,$4C,$E1,$B4,$4C,$47,$B5,$4C,$A0,$B7,$4C,$FF,$B4
    .byte $4C,$01,$B5

b11_sub_BFEE:
    jmp b11_loc_B9DC

b11_sub_BFF1:
    jmp b11_loc_B6C6

b11_sub_BFF4:
    jmp b11_sub_B454

b11_sub_BFF7:
    jmp b11_loc_B3CD

b11_sub_BFFA:
    jmp b11_loc_B316

b11_sub_BFFD:
    jmp b11_loc_B267
