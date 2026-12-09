; ========================================================================
; PRG bank 13 (8 KB)  file offset $1A010  runs at $A000-$BFFF
; ========================================================================
.segment "PRG13"

    .byte $51   ; operand bytes of the instruction at $9FFF (end of bank 12)
    inc $0106,x
    lda $0106,x
    cmp #$5A
    bcs b13_loc_A03B
    lda $0106,x
    and #$03
    beq b13_loc_A015
b13_loc_A012:
    jmp sub_DFF3
b13_loc_A015:
    lda #$10
    sta $30
    lda #$08
    sta $2F
    jsr sub_DF37
    lda $05
    bne b13_loc_A02E
    lda $06
    cmp #$01
    beq b13_loc_A055
    cmp #$07
    beq b13_loc_A055
b13_loc_A02E:
    lda #$3C
    sta $0116,x
    lda #$10
    sta $0136,x
    jmp sub_E2A9
b13_loc_A03B:
    inc $0640,x
    lda $0640,x
    cmp #$03
    beq $9FE1
    lda #$00
    sta $0106,x
    lda #$3C
    sta $0116,x
    jmp sub_E280
b13_loc_A052:
    dec $0116,x
b13_loc_A055:
    rts
b13_dat_A056:
    .byte $80,$34,$80,$CC
b13_loc_A05A:
    lda $0440,x
    bmi b13_loc_A063
    lsr $0420,x
    rts
b13_loc_A063:
    lda $05E0,x
    bmi b13_loc_A093
    jsr sub_DEFC
    lsr $00
    beq b13_loc_A079
    lda #$00
    sta $0126,x
    lda #$21
    jmp queue_sound
b13_loc_A079:
    inc $0126,x
    lda $0126,x
    cmp #$3C
    bcc b13_loc_A092
    lda $0640,x
    cmp #$03
    bcs b13_loc_A096
    lda #$00
    sta $0126,x
    dec $0400,x
b13_loc_A092:
    rts
b13_loc_A093:
    jsr sub_E0E8
b13_loc_A096:
    lda #$08
    sta $0B
    jsr sub_E0D2
    lsr $0420,x
    lda #$07
    sta $07
b13_loc_A0A4:
    ldy #$6B
    jsr sub_DE93
    bcs b13_loc_A0B9
    ldy $07
    ldx $00
    lda b13_dat_A0BA,y
    jsr sub_E3C6
    dec $07
    bpl b13_loc_A0A4
b13_loc_A0B9:
    rts
b13_dat_A0BA:
    .byte $02,$06,$00,$04,$01,$07,$03,$05,$BD,$20,$04,$29,$08,$F0,$19,$A9
    .byte $A0,$9D,$20,$04,$A9,$FF,$9D,$06,$01,$BC,$40,$06,$B9,$43,$A1,$9D
    .byte $16,$01,$B9,$46,$A1,$9D,$26,$01,$FE,$06,$01,$BD,$06,$01,$29,$07
    .byte $D0,$48,$BC,$16,$01,$B9,$49,$A1,$A0,$6D,$20,$93,$DE,$B0,$3B,$A9
    .byte $33,$20,$A1,$C1,$BC,$16,$01,$A6,$00,$B9,$49,$A1,$9D,$C0,$05,$B9
    .byte $56,$A1,$9D,$80,$05,$4A,$A9,$80,$90,$02,$A9,$C0,$9D,$20,$04,$9D
    .byte $40,$04,$20,$BF,$DE,$A6,$4A,$FE,$16,$01,$BD,$16,$01,$DD,$26,$01
    .byte $D0,$08,$BC,$40,$06,$D0,$04,$5E,$20,$04,$60,$C0,$01,$D0,$03,$DE
    .byte $40,$06,$B9,$43,$A1,$9D,$16,$01,$60,$00,$00,$05,$05,$05,$0D,$10
    .byte $00,$F0,$00,$00,$10,$10,$F8,$F8,$10,$F8,$F0,$08,$00,$10,$00,$11
    .byte $00,$11,$20,$08,$19,$00,$18,$09,$10,$60,$BD,$20,$04,$29,$08,$F0
    .byte $13,$5D,$20,$04,$9D,$20,$04,$A9,$12,$9D,$40,$06,$A9,$0A,$9D,$80
    .byte $05,$4C,$F3,$DF,$DE,$40,$06,$F0,$03,$4C,$56,$D4,$5E,$20,$04,$60
b13_loc_A18A:
    rts
    .byte $BD,$20,$04,$29,$08,$F0,$01,$60,$BD,$40,$06,$0A,$0A,$A8,$30,$28
    .byte $FE,$06,$01,$BD,$06,$01,$29,$0F,$D0,$ED,$FE,$40,$06,$BD,$40,$06
    .byte $29,$03,$9D,$40,$06,$B9,$E9,$A1,$8D,$7D,$03,$B9,$EA,$A1,$8D,$7E
    .byte $03,$B9,$EB,$A1,$8D,$7F,$03,$60,$FE,$06,$01,$BD,$06,$01,$29,$1F
    .byte $D0,$C5,$FE,$40,$06,$B9,$ED,$A0,$8D,$7D,$03,$B9,$EE,$A0,$8D,$7E
    .byte $03,$B9,$EF,$A0,$60,$0F,$08,$0F,$0F,$0F,$17,$0F,$08,$0F,$26,$08
    .byte $17,$0F,$17,$26,$08,$0F,$08,$17,$26,$0F,$17,$26,$08
b13_loc_A1F8:
    lda #$83
    sta $0420,x
    lda $05E0,x
    bpl b13_loc_A207
b13_loc_A202:
    lda #$76
    jmp sub_E229
b13_loc_A207:
    jsr sub_E280
    lda $0460,x
    cmp #$02
    bcs b13_loc_A212
    rts
b13_loc_A212:
    cmp #$06
    bcs b13_loc_A219
    jmp sub_DEFC
b13_loc_A219:
    inc $0400,x
    lda $0440,x
    bpl b13_loc_A248
    lda #$75
    jsr sub_E229
b13_loc_A226:
    lda $05E0,x
    bmi b13_loc_A202
    lda $0460,x
    beq b13_loc_A235
    cmp #$03
    bcs b13_loc_A23D
    rts
b13_loc_A235:
    lda #$5A
    sta $0106,x
    jmp sub_DEFC
b13_loc_A23D:
    lda #$A3
    sta $0420,x
    dec $0106,x
    beq b13_loc_A248
    rts
b13_loc_A248:
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda $04C0
    sta $04C0,x
    lda $04E0
    sta $04E0,x
    lda #$30
    ldy $0540
    bne b13_loc_A26E
    ldy $0520,x
    bmi b13_loc_A26E
    lda #$D0
b13_loc_A26E:
    sta $05C0,x
    lda #$40
    sta $0580,x
    lsr $B0
    bcs b13_loc_A27F
    lda #$E3
    sta $0420,x
b13_loc_A27F:
    jsr sub_DEBF
    lda #$72
    jmp sub_E229
b13_loc_A287:
    lda $0440,x
    bmi b13_loc_A291
    lda #$73
    jmp sub_E229
b13_loc_A291:
    jsr sub_E277
    lda $0116,x
    inc $0116,x
    and #$0F
    beq b13_loc_A2B8
    jsr sub_DEF6
    lsr $00
    beq b13_loc_A2AA
    lda #$76
    jmp sub_E229
b13_loc_A2AA:
    inc $0106,x
    beq b13_loc_A2B0
    rts
b13_loc_A2B0:
    jsr sub_E280
    lda #$75
    jmp sub_E229
b13_loc_A2B8:
    lda #$00
    sta $00
    ldy #$40
    lda $0136,x
    bpl b13_loc_A2C7
    dec $00
    ldy #$C0
b13_loc_A2C7:
    tya
    clc
    adc $04C0
    sta $0A
    lda $04E0
    adc $00
    sta $0B
    lda $0520
    sbc #$30
    sta $08
    lda $0540
    sbc #$00
    sta $09
    bmi b13_loc_A2EA
    jsr sub_E10F
    bpl b13_loc_A2ED
b13_loc_A2EA:
    jsr sub_E0FB
b13_loc_A2ED:
    ora #$18
    jmp sub_E3C6
b13_loc_A2F2:
    jsr sub_DEFC
    lda $05E0,x
    bpl b13_loc_A2FF
    lda #$76
    jmp sub_E229
b13_loc_A2FF:
    lda $0460,x
    cmp #$08
    beq b13_loc_A32D
    cmp #$05
    bne b13_loc_A32C
    lda $0480,x
    bne b13_loc_A32C
    lda #$6C
    ldy #$02
    jsr sub_E256
    bne b13_loc_A32C
    ldy #$77
    jsr sub_DE93
    bcs b13_loc_A32C
    ldy $00
    lda $0420,x
    and #$40
    ora $0420,y
    sta $0420,y
b13_loc_A32C:
    rts
b13_loc_A32D:
    lda $0420,x
    asl a
    sta $0136,x
    lda #$00
    sta $0116,x
    lda #$73
    lsr $B0
    bcs b13_loc_A341
    lda #$74
b13_loc_A341:
    jmp sub_E229
    .byte $BD,$20,$04,$29,$08,$F0,$0A,$DE,$06,$01,$D0,$0D,$A9,$72,$4C,$29
    .byte $E2,$20,$FC,$DE,$BD,$60,$04,$D0,$01,$60,$BD,$E0,$05,$30,$17,$BD
    .byte $20,$04,$0A,$9D,$36,$01,$A9,$00,$9D,$16,$01,$A9,$73,$46,$B0,$B0
    .byte $02,$A9,$74,$4C,$29,$E2,$20,$E8,$E0,$A0,$0F,$B9,$10,$04,$38,$E9
    .byte $77,$C9,$02,$B0,$03,$99,$30,$04,$88,$10,$F0,$A9,$00,$4C,$74,$E3
b13_loc_A394:
    lda $0420,x
    and #$08
    beq b13_loc_A3BE
    eor $0420,x
    sta $0420,x
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda #$20
    sta $0B
    jsr sub_E0D2
    lda #$26
    sta $0580,x
    lda #$03
    sta $0640,x
b13_loc_A3BE:
    dec $0106,x
    bpl b13_loc_A3D8
    ldy #$78
    jsr sub_DE93
    jsr sub_DFF3
    lda #$28
    sta $0106,x
    dec $0640,x
    bpl b13_loc_A3D8
    lsr $0420,x
b13_loc_A3D8:
    rts
b13_loc_A3D9:
    lda $0420,x
    and #$08
    beq b13_loc_A3EB
    lda #$B1
    sta $0420,x
    lda #$FC
    sta $05C0,x
b13_loc_A3EA:
    rts
b13_loc_A3EB:
    lda $0440,x
    bpl b13_loc_A41E
    lda $0640,x
    bne b13_loc_A410
    lda #$08
    sta $2F
    lda #$14
    sta $30
    jsr sub_DF2F
    lda $06
    bne b13_loc_A405
    rts
b13_loc_A405:
    lda $0420,x
    and #$D7
    sta $0420,x
    inc $0640,x
b13_loc_A410:
    lda $0460,x
    cmp #$02
    bcc b13_loc_A3EA
    cmp #$0B
    beq b13_loc_A3EA
    jmp sub_D456
b13_loc_A41E:
    lsr $0420,x
    rts
b13_loc_A422:
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$50
    sta $0560,x
    lda #$00
    sta $0580,x
    jmp sub_DFF3
b13_loc_A437:
    lda $0420,x
    and #$08
    beq b13_loc_A448
    lda #$A0
    sta $0420,x
    lda #$04
    sta $0136,x
b13_loc_A448:
    jsr b13_sub_A485
    bcs b13_loc_A467
    lda $0420,x
    bmi b13_loc_A466
    ldy #$0F
b13_loc_A454:
    sec
    lda $0410,y
    sbc #$B0
    cmp #$05
    bcs b13_loc_A463
    lda #$79
    sta $0410,y
b13_loc_A463:
    dey
    bpl b13_loc_A454
b13_loc_A466:
    rts
b13_loc_A467:
    lda #$B0
    ldy #$05
    jsr sub_E256
    lda planet
    cmp stage_in_planet
    bne b13_loc_A479
    lda $00
    beq b13_loc_A47D
    rts
b13_loc_A479:
    lsr $00
    bne b13_loc_A466
b13_loc_A47D:
    jsr sub_E381
    ldy #$B0
    jmp sub_DE67

b13_sub_A485:
    jsr sub_E2DE
    bcc b13_loc_A48E
    lsr $0420,x
    rts
b13_loc_A48E:
    inc $0106,x
    lda $0106,x
    and #$7F
    beq b13_loc_A49A
    clc
    rts
b13_loc_A49A:
    sec
    rts
b13_loc_A49C:
    jsr b13_sub_A485
    bcs b13_loc_A4BB
    lda $0420,x
    bmi b13_loc_A4BA
    ldy #$0F
b13_loc_A4A8:
    sec
    lda $0410,y
    sbc #$BA
    cmp #$04
    bcs b13_loc_A4B7
    lda #$79
    sta $0410,y
b13_loc_A4B7:
    dey
    bpl b13_loc_A4A8
b13_loc_A4BA:
    rts
b13_loc_A4BB:
    lda #$BA
    ldy #$04
    jsr sub_E256
    lsr a
    bne b13_loc_A4BA
    jsr sub_E381
    ldy #$BC
    jmp sub_DE67
b13_loc_A4CD:
    lda planet
    cmp #$05
    bne b13_loc_A4D6
    lsr $0420,x
b13_loc_A4D6:
    rts
b13_loc_A4D7:
    lda $0420,x
    and #$08
    beq b13_loc_A522
    lda #$83
    sta $0420,x
    jsr sub_E0FB
    sta $0116,x
b13_loc_A4E9:
    lda #$00
    sta $0640,x
    lda #$14
    sta $0106,x
b13_loc_A4F3:
    lda $0116,x
    and #$07
    sta $0116,x
    tay
    lda b13_dat_A598,y
    sta $0400,x
    tya
    ora #$10
    tay
    jsr sub_E3C6
    lda $0116,x
    and #$03
    beq b13_loc_A521
    lda $0420,x
    and #$40
    sta $00
    lda $0440,x
    and #$BF
    ora $00
    sta $0440,x
b13_loc_A521:
    rts
b13_loc_A522:
    lda $0440,x
    bmi b13_loc_A52B
    lsr $0420,x
    rts
b13_loc_A52B:
    jsr sub_DEFC
    lsr $00
    bcs b13_loc_A53F
    lda $05E0,x
    bpl b13_loc_A544
    lda #$B0
    sta $0400,x
    jsr sub_E0E8
b13_loc_A53F:
    lda #$79
    jmp sub_E229
b13_loc_A544:
    ldy $0640,x
    bne b13_loc_A575
    dec $0106,x
    beq b13_loc_A55D
    jsr sub_DEBF
    lda $0460,x
    lsr a
    bne b13_loc_A55C
    lda #$02
    sta $0460,x
b13_loc_A55C:
    rts
b13_loc_A55D:
    inc $0640,x
    jsr sub_E0FB
    sec
    sbc $0116,x
    beq b13_loc_A55C
    and #$04
    bne b13_loc_A571
    inc $0116,x
    rts
b13_loc_A571:
    dec $0116,x
    rts
b13_loc_A575:
    jsr b13_sub_A58C
    inc $0106,x
    lda $0106,x
    cmp #$28
    beq b13_loc_A589
    cmp #$10
    bne b13_loc_A55C
    jmp b13_loc_A4F3
b13_loc_A589:
    jmp b13_loc_A4E9

b13_sub_A58C:
    lda $0460,x
    lsr a
    beq b13_loc_A597
    lda #$00
    sta $0460,x
b13_loc_A597:
    rts
b13_dat_A598:
    .byte $B0,$B1,$B2,$B3,$B4,$B3,$B2,$B1
b13_loc_A5A0:
    jsr sub_DEC6
    lda $0420,x
    and #$08
    beq b13_loc_A5CF
    jsr sub_DEFC
    lda #$80
    sta $05A0,x
    lda #$FF
    sta $05C0,x
    lda $0440,x
    bpl b13_loc_A5CE
    lda $0620,x
    cmp #$20
    bcc b13_loc_A5CE
    lda #$87
    sta $0420,x
    inc $0116,x
    inc $0126,x
b13_loc_A5CE:
    rts
b13_loc_A5CF:
    jsr b13_sub_A68E
    lda $05E0,x
    bpl b13_loc_A5DF
    jsr sub_E0E8
    lda #$01
    jmp sub_E374
b13_loc_A5DF:
    lda $0460,x
    cmp #$1E
    bcc b13_loc_A623
    cmp #$21
    beq b13_loc_A5F3
    cmp #$22
    bcs b13_loc_A623
    ldy #$00
    jmp sub_D351
b13_loc_A5F3:
    lda $0480,x
    bne b13_loc_A622
    lda #$1A
    sta $0B
    jsr sub_E0AF
    ldy #$B6
    jsr sub_DE93
    bcs b13_loc_A61B
    ldy $00
    lda #$8B
    sta $0420,y
    ldy #$B6
    jsr sub_DE93
    bcs b13_loc_A61B
    ldy $00
    lda #$CB
    sta $0420,y
b13_loc_A61B:
    lda #$1A
    sta $0B
    jsr sub_E0D2
b13_loc_A622:
    rts
b13_loc_A623:
    lda $0136,x
    beq b13_loc_A64A
    dec $0136,x
    lda #$32
    sta $0116,x
    sta $0126,x
    lda $B0
    and #$03
    sec
    sbc #$02
    and #$07
    cmp #$02
    bne b13_loc_A642
    lda #$00
b13_loc_A642:
    sta $0640,x
    ora #$08
    jmp sub_E3C6
b13_loc_A64A:
    jsr sub_F6FC
    lda $0640,x
    ora #$08
    jsr sub_E3C6
    ldy $0620,x
    lda $05C0,x
    bmi b13_loc_A663
    cpy #$04
    bcc b13_loc_A66A
    bcs b13_loc_A672
b13_loc_A663:
    cpy #$68
    bcc b13_loc_A672
    inc $0136,x
b13_loc_A66A:
    lda #$00
    sta $05A0,x
    sta $05C0,x
b13_loc_A672:
    ldy $0600,x
    lda $0420,x
    asl a
    bpl b13_loc_A681
    cpy #$18
    bcc b13_loc_A685
    bcs b13_loc_A68D
b13_loc_A681:
    cpy #$D8
    bcc b13_loc_A68D
b13_loc_A685:
    lda #$00
    sta $0560,x
    sta $0580,x
b13_loc_A68D:
    rts

b13_sub_A68E:
    lda $0420,x
    pha
    lda $0460,x
    cmp #$14
    bcc b13_loc_A6B7
    lda #$83
    sta $0420,x
    lda #$15
    sta $0146,x
    lda $0620,x
    pha
    adc #$05
    sta $0620,x
    jsr sub_DEFC
    pla
    sta $0620,x
    lda #$16
    bne b13_loc_A6B9
b13_loc_A6B7:
    lda #$14
b13_loc_A6B9:
    sta $0146,x
    pla
    ora #$07
    sta $0420,x
    jmp sub_DEFC
b13_loc_A6C5:
    lda $0420,x
    and #$08
    beq b13_loc_A6E3
    eor $0420,x
    sta $0420,x
    ldy #$03
    asl a
    bpl b13_loc_A6D9
    ldy #$05
b13_loc_A6D9:
    tya
    jsr sub_E3C6
    lda #$1E
    sta $0640,x
b13_loc_A6E2:
    rts
b13_loc_A6E3:
    jsr sub_DEF0
    lda $0440,x
    bpl b13_loc_A701
    lda $05E0,x
    bmi b13_loc_A6FE
    lda $0640,x
    beq b13_loc_A705
    dec $0640,x
    lda #$00
    sta $0480,x
    rts
b13_loc_A6FE:
    jsr sub_E0E8
b13_loc_A701:
    lsr $0420,x
    rts
b13_loc_A705:
    tay
    jsr sub_D351
    lda $0460,x
    cmp #$07
    bne b13_loc_A6E2
    jsr sub_E1C2
    ldy #$01
    lda $09
    bpl b13_loc_A71B
    ldy #$05
b13_loc_A71B:
    sty $03
    lsr $0420,x
    jsr b13_sub_A723

b13_sub_A723:
    ldy #$B7
    jsr sub_DE93
    bcs b13_loc_A737
    lda $03
    adc #$02
    and #$07
    sta $03
    ldx $00
    jsr sub_E3C6
b13_loc_A737:
    rts
b13_loc_A738:
    ldy $05E0,x
    bpl b13_loc_A750
    lda $0440,x
    and #$C0
    sta $0440,x
    lda #$06
    cmp $0460,x
    bcc b13_loc_A74F
    sta $0460,x
b13_loc_A74F:
    rts
b13_loc_A750:
    lda $0460,x
    beq b13_loc_A770
    ldy $0440,x
    bmi b13_loc_A75D
    lsr $0420,x
b13_loc_A75D:
    ldy $0620,x
    cpy #$A0
    bcc b13_loc_A767
    ror $05E0,x
b13_loc_A767:
    cmp #$05
    bcc b13_loc_A770
    lda #$02
    sta $0460,x
b13_loc_A770:
    jsr sub_D456
    jsr sub_D54A
    bcc b13_loc_A77B
    jmp sub_E0E8
b13_loc_A77B:
    jmp sub_DEBF
b13_loc_A77E:
    lda $0420,x
    and #$08
    beq b13_loc_A7B2
    lda #$00
    sta $0460,x
    ldy $0440,x
    bpl b13_loc_A7FE
    ldy #$91
    jsr sub_D338
    ldx $4A
    lda #$83
    sta $0420,x
    lda #$3C
    sta $0106,x
    ldy #$10
    jsr sub_D351
    lda $04C0,x
    lsr a
    bcc b13_loc_A7FE
    asl a
    sta $04C0,x
    jmp sub_E298
b13_loc_A7B2:
    lda $05E0,x
    bpl b13_loc_A7BA
    jmp b13_loc_A856
b13_loc_A7BA:
    lda $0440,x
    bmi b13_loc_A7C3
    lsr $0420,x
    rts
b13_loc_A7C3:
    jsr sub_DEFC
    lsr $00
    bcc b13_loc_A7CF
    lda #$3C
    sta $0106,x
b13_loc_A7CF:
    ldy $0640,x
    bne b13_loc_A816
    lda $0106,x
    beq b13_loc_A7E3
    dec $0106,x
b13_loc_A7DC:
    lda #$00
    sta $0480,x
    beq b13_loc_A7FE
b13_loc_A7E3:
    jsr b13_sub_A88A
    bcc b13_loc_A7DC
    lda $0116,x
    bne b13_loc_A7FF
    lda $0A
    jsr sub_E31F
    cmp #$10
    bcc b13_loc_A7FF
    inc $0640,x
    lda #$00
    sta $0460,x
b13_loc_A7FE:
    rts
b13_loc_A7FF:
    lda $0116,x
    beq b13_loc_A807
    dec $0116,x
b13_loc_A807:
    lda $0460,x
    cmp #$03
    bcc b13_loc_A813
    lda #$00
    sta $0460,x
b13_loc_A813:
    jmp sub_E034
b13_loc_A816:
    lda $0480,x
    bne b13_loc_A7FE
    lda $0460,x
    cmp #$03
    bcc b13_loc_A7FE
    pha
    tay
    lda $A84C,y
    sta $0580,x
    bne b13_loc_A834
    lda $0440,x
    eor #$40
    sta $0440,x
b13_loc_A834:
    jsr sub_DFF3
    pla
    cmp #$09
    bcc b13_loc_A7FE
    lda #$00
    sta $0640,x
    lda #$3C
    sta $0116,x
    lda $0420,x
    eor #$40
    sta $0420,x
    rts
    .byte $02,$08,$04,$00,$04,$08,$02
b13_loc_A856:
    lda #$02
    sta $02
    lda $0420,x
    and #$40
    sta $03
b13_loc_A861:
    ldy #$B9
    jsr sub_DE93
    bcs b13_loc_A87F
    ldx $00
    lda $02
    sta $0460,x
    tay
    lda $0420,x
    ora $03
    eor b13_dat_A887,y
    sta $0420,x
    dec $02
    bpl b13_loc_A861
b13_loc_A87F:
    ldx $4A
    lsr $0420,x
    jmp sub_E0E8
b13_dat_A887:
    .byte $00,$40,$40

b13_sub_A88A:
    lda #$08
    sta $0E
    lda #$28
    sta $0F
    jsr sub_E329
    bcc b13_loc_A8A0
    jsr sub_E1C2
    sec
    lda $09
    beq b13_loc_A8A0
    clc
b13_loc_A8A0:
    rts
    .byte $BD,$20,$04,$29,$08,$F0,$1C,$5D,$20,$04,$9D,$20,$04,$BC,$60,$04
    .byte $B9,$D5,$A8,$9D,$60,$05,$B9,$D8,$A8,$9D,$A0,$05,$B9,$DB,$A8,$9D
    .byte $C0,$05,$60,$A9,$00,$9D,$80,$04,$20,$BF,$DE,$BD,$40,$04,$30,$03
    .byte $5E,$20,$04,$60,$DE,$DE,$36,$9D,$9D,$60,$02,$02,$03
b13_loc_A8DE:
    lda $0420,x
    and #$08
    beq b13_loc_A8F8
    lda #$C3
    sta $0420,x
    jsr sub_E0FB
    sta $0640,x
    inc $0116,x
    inc $0126,x
    bne b13_loc_A904
b13_loc_A8F8:
    jsr sub_E2CF
    bcc b13_loc_A901
    lsr $0420,x
    rts
b13_loc_A901:
    jsr sub_F6FC
b13_loc_A904:
    lda $0640,x
    ora #$08
    jsr sub_E3C6
    jsr sub_E277
    jsr sub_DEF6
    lsr $00
    bcs b13_loc_A923
    lda $05E0,x
    bpl b13_loc_A928
b13_loc_A91B:
    lda #$BC
    sta $0400,x
    jsr sub_E0E8
b13_loc_A923:
    lda #$79
    jmp sub_E229
b13_loc_A928:
    lda $0460,x
    ora $0480,x
    bne b13_loc_A958
    sta $0E
    lda #$0A
    sta $0C
    sta $0D
    lda #$F0
    sta $0F
    jsr sub_E32F
    bcc b13_loc_A958
    inc $0136,x
    lda $0136,x
    cmp #$03
    bcc b13_loc_A958
    lda #$00
    sta $0136,x
    jsr sub_E280
    lda #$BD
    jmp sub_E229
b13_loc_A958:
    rts
b13_loc_A959:
    jsr sub_DEFC
    lsr $00
    bcs b13_loc_A923
    lda $05E0,x
    bmi b13_loc_A91B
    lda $0460,x
    cmp #$0B
    bne b13_loc_A996
    lda $0480,x
    bne b13_loc_A995
    ldy #$BE
    jsr sub_DE93
    bcs b13_loc_A995
    lda $0420,x
    and #$40
    ldx $00
    sta $0440,x
    ora $0420,x
    sta $0420,x
    lda #$08
    sta $0580,x
    lda #$0B
    sta $05C0,x
    jmp sub_DEBF
b13_loc_A995:
    rts
b13_loc_A996:
    lda $0460,x
    cmp #$14
    bne b13_loc_A995
    lda #$BC
    jmp sub_E229
b13_loc_A9A2:
    lda $0420,x
    and #$08
    beq b13_loc_A9B5
    eor $0420,x
    sta $0420,x
    lda #$02
    sta $0580,x
b13_loc_A9B4:
    rts
b13_loc_A9B5:
    lda $0440,x
    bmi b13_loc_A9BE
    lsr $0420,x
    rts
b13_loc_A9BE:
    lda $0460,x
    cmp #$03
    bcc b13_loc_A9B4
    lda #$00
    sta $0480,x
    jsr sub_DFF3
    jmp sub_D456
b13_loc_A9D0:
    lda $0420,x
    and #$08
    beq b13_loc_A9F6
    lda $0440,x
    bpl b13_loc_A9F5
    lda #$D3
    sta $0420,x
    and #$C0
    sta $0440,x
    ldy #$C0
    lda planet
    bne b13_loc_A9F2
    ldy #$8A
    cmp #$02
    beq b13_loc_A9F5
b13_loc_A9F2:
    jmp sub_D338
b13_loc_A9F5:
    rts
b13_loc_A9F6:
    jsr sub_DEFC
    lda $0640,x
    bne b13_loc_AA1F
    sta $0480,x
    lda $00
    bne b13_loc_AA12
    jsr sub_E1E9
    lda $0B
    bpl b13_loc_A9F5
    lda $0A
    cmp #$A0
    bcc b13_loc_A9F5
b13_loc_AA12:
    lda #$D7
    sta $0420,x
    inc $0640,x
    ldy #$1E
    jmp sub_D351
b13_loc_AA1F:
    lda $0460,x
    cmp #$04
    bcc b13_loc_A9F5
    cmp #$07
    bcc b13_loc_AA2F
    lda #$04
    sta $0460,x
b13_loc_AA2F:
    lda $0440,x
    bpl b13_loc_AA48
    lda $0106,x
    cmp #$28
    bcs b13_loc_AA3F
    inc $0106,x
    rts
b13_loc_AA3F:
    lda #$0A
    sta $2F
    sta $30
    jmp sub_DF2F
b13_loc_AA48:
    lsr $0420,x
    rts
b13_loc_AA4C:
    inc $0640,x
    lda $0640,x
    and #$7F
    bne b13_loc_AA85
    lda #$C5
    ldy #$02
    jsr sub_E256
    lsr a
    bne b13_loc_AA85
    inc $0136,x
    lda $0136,x
    and #$03
    sta $00
    jsr sub_EFBD
    ldy #$00
    lda $0540
    beq b13_loc_AA79
    lsr $B0
    bcc b13_loc_AA79
    iny
b13_loc_AA79:
    lda b13_dat_AA86,y
    sta $08
    sty $09
    ldy #$C5
    jmp sub_DE67
b13_loc_AA85:
    rts
b13_dat_AA86:
    .byte $00,$D0
b13_loc_AA88:
    lda $0420,x
    and #$08
    beq b13_loc_AABA
    lda #$93
    sta $0420,x
    jsr sub_E280
    lda $0540,x
    bne b13_loc_AAAA
    jsr sub_E2A9
    lda #$04
    sta $0460,x
    lda #$02
    sta $0640,x
    rts
b13_loc_AAAA:
    ldy #$26
    jsr sub_D351
    lda #$00
    sta $0560,x
    lda #$03
    sta $0640,x
    rts
b13_loc_AABA:
    lda $0540,x
    lsr a
    beq b13_loc_AAC4
b13_loc_AAC0:
    lsr $0420,x
    rts
b13_loc_AAC4:
    jsr sub_DEFC
    lda $05E0,x
    bpl b13_loc_AAD0
    inc $0400,x
    rts
b13_loc_AAD0:
    ldy $0640,x
    bne b13_loc_AB21
    lda $0440,x
    bpl b13_loc_AAC0
    lda $0460,x
    cmp #$02
    beq b13_loc_AAE2
    rts
b13_loc_AAE2:
    inc $0116,x
    lda $0116,x
    cmp #$03
    beq b13_loc_AB07
    cmp #$07
    beq b13_loc_AB07
    cmp #$09
    beq b13_loc_AB0F
    inc $0640,x
    ldy #$38
    jsr sub_D351
    jsr sub_E280
    lsr $B0
    bcc b13_loc_AB06
    jsr sub_E2B1
b13_loc_AB06:
    rts
b13_loc_AB07:
    jsr sub_E280
    lda #$C6
    jmp sub_E229
b13_loc_AB0F:
    jsr sub_E280
    lda #$04
    sta $0640,x
    lda #$03
    sta $0460,x
    ldy #$20
    jmp sub_D351
b13_loc_AB21:
    dey
    bne b13_loc_AB55
    lda #$03
    sta $0460,x
    lda $05C0,x
    bmi b13_loc_AB31
    jmp sub_DEBF
b13_loc_AB31:
    lda $0540,x
    beq b13_loc_AB3E
    lda $0520,x
    bpl b13_loc_AB3E
    jmp b13_loc_ABE7
b13_loc_AB3E:
    lda #$08
    sta $2F
    asl a
    sta $30
    jsr sub_DF2F
    lda $06
    beq b13_loc_AB54
    lda #$00
    sta $0460,x
    sta $0640,x
b13_loc_AB54:
    rts
b13_loc_AB55:
    dey
    bne b13_loc_ABA6
    jsr sub_E034
    lda $0520,x
    cmp #$60
    bcs b13_loc_AB7F
    ldy stage_in_planet
    cmp #$05
    beq b13_loc_AB79
    cmp #$4C
    bcc b13_loc_AB79
    lda $0106,x
    bne b13_loc_AB79
    ldy #$7F
    jsr sub_DE93
    inc $0106,x
b13_loc_AB79:
    lda #$00
    sta $0480,x
    rts
b13_loc_AB7F:
    lda #$FE
    sta $05A0,x
    sta $05C0,x
    lda $0460,x
    cmp #$08
    bne b13_loc_AB94
    lda #$01
    sta $0640,x
    rts
b13_loc_AB94:
    cmp #$06
    bne b13_loc_ABA5
    lda $0480,x
    bne b13_loc_ABA5
    lda $0440,x
    eor #$40
    sta $0440,x
b13_loc_ABA5:
    rts
b13_loc_ABA6:
    dey
    bne b13_loc_ABE7
    lda $05C0,x
    bmi b13_loc_ABCB
    ldy $0136,x
    bne b13_loc_ABC8
    ldy $0540,x
    dey
    bne b13_loc_ABC8
    lda $0520,x
    cmp #$A8
    bcs b13_loc_ABC8
    inc $0136,x
    ldy #$7F
    jsr sub_DE93
b13_loc_ABC8:
    jmp sub_E034
b13_loc_ABCB:
    lda $0520,x
    bmi b13_loc_ABE7
    lda #$08
    sta $2F
    asl a
    sta $30
    jsr sub_DF2F
    lda $06
    beq b13_loc_ABE6
    lda #$00
    sta $0460,x
    sta $0640,x
b13_loc_ABE6:
    rts
b13_loc_ABE7:
    lda #$03
    sta $0460,x
    jsr b13_sub_ACAB
    jmp sub_DEBF
b13_loc_ABF2:
    lda $05E0,x
    bmi b13_loc_AC21
    jsr sub_DEFC
    lda $0460,x
    cmp #$07
    beq b13_loc_AC1C
    cmp #$03
    bne b13_loc_AC3D
    lda $0480,x
    bne b13_loc_AC3D
    ldy #$C7
    jsr sub_DE93
    bcs b13_loc_AC3D
    ldy $00
    lda $0420,x
    ora #$A9
    sta $0420,y
    rts
b13_loc_AC1C:
    lda #$C5
    jmp sub_E229
b13_loc_AC21:
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$08
    cmp $0460,x
    bcc b13_loc_AC33
    sta $0460,x
b13_loc_AC33:
    lda $0460,x
    cmp #$0C
    bne b13_loc_AC3D
    jmp sub_E0E8
b13_loc_AC3D:
    rts
b13_loc_AC3E:
    lda $0420,x
    and #$08
    beq b13_loc_AC58
    eor $0420,x
    sta $0420,x
    lda #$12
    sta $0640,x
    lda #$18
    sta $0580,x
    jmp sub_DFF3
b13_loc_AC58:
    dec $0640,x
    beq b13_loc_AC60
    jmp sub_D456
b13_loc_AC60:
    lsr $0420,x
    rts
    .byte $BD,$36,$01,$D0,$33,$BD,$20,$04,$29,$08,$F0,$1C,$BD,$40,$04,$10
    .byte $26,$85,$0D,$85,$0F,$A9,$00,$85,$0C,$85,$0E,$9D,$60,$04,$20,$2F
    .byte $E3,$90,$14,$A9,$81,$9D,$20,$04,$BD,$60,$04,$C9,$07,$90,$08,$A9
    .byte $88,$9D,$20,$04,$FE,$36,$01,$60,$BD,$20,$04,$09,$01,$9D,$20,$04
    .byte $20,$56,$D4,$4C,$C2,$A0,$60

b13_sub_ACAB:
    lda $0136,x
    beq b13_loc_ACC5
    ldy $0540,x
    dey
    bne b13_loc_ACC5
    lda $0520,x
    cmp #$A0
    bcc b13_loc_ACC5
    dec $0136,x
    ldy #$7F
    jmp sub_DE93
b13_loc_ACC5:
    rts
    .byte $A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$8F,$91
    .byte $4C,$01,$FD,$A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0
    .byte $20,$92,$91,$4C,$01,$FD,$A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0
    .byte $20,$00,$C0,$20,$95,$91,$4C,$01,$FD,$A5,$A0,$48,$A5,$A1,$48,$A9
    .byte $04,$85,$A0,$20,$00,$C0,$20,$98,$91,$4C,$01,$FD
b13_loc_AD12:
    jsr sub_E2CF
    bcc b13_loc_AD20
    lsr $0420,x
    lda #$00
    sta $0156,x
    rts
b13_loc_AD20:
    lda $0420,x
    and #$F7
    sta $0420,x
    lda $0640,x
    bne b13_loc_AD42
    ldy $0460,x
    lda b13_dat_ADCE,y
    pha
    and #$F0
    sta $05A0,x
    pla
    and #$0F
    sta $05C0,x
    jmp b13_loc_AD5D
b13_loc_AD42:
    lda #$00
    sta $05A0,x
    lda #$F8
    ldy $0106,x
    cpy #$04
    bcs b13_loc_AD52
    lda #$08
b13_loc_AD52:
    sta $05C0,x
    dec $0106,x
    bne b13_loc_AD5D
    dec $0640,x
b13_loc_AD5D:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF11
    jsr sub_DEF6
    lda $00
    and #$02
    beq b13_loc_AD80
    lda #$01
    sta $0640,x
    lda #$08
    sta $0106,x
    lda $05E0,x
    bmi b13_loc_AD81
b13_loc_AD80:
    rts
b13_loc_AD81:
    jsr sub_E0E8
    ldx $4A
    lda #$84
b13_loc_AD88:
    sta $02
    lda #$06
    sta $01
    lda #$20
    sta $03
    lsr $0420,x
    lda #$00
    sta $0156,x

b13_sub_AD9A:
    ldy $02
    jsr sub_DE93
    bcs b13_loc_ADCB
    ldy $01
    ldx $00
    lda b13_dat_ADE5,y
    sta $0420,x
    and #$40
    ora $03
    sta $0440,x
    lda b13_dat_ADDE,y
    sta $0580,x
    lda b13_dat_ADD7,y
    sta $05C0,x
    cpy #$04
    bcc b13_loc_ADC5
    inc $0460,x
b13_loc_ADC5:
    ldx $4A
    dec $01
    bpl b13_sub_AD9A
b13_loc_ADCB:
    ldx $4A
    rts
b13_dat_ADCE:
    .byte $60,$60,$01,$01,$01,$01,$01,$60,$60
b13_dat_ADD7:
    .byte $03,$03,$02,$02,$00,$00,$00
b13_dat_ADDE:
    .byte $01,$01,$02,$02,$02,$00,$02
b13_dat_ADE5:
    .byte $D8,$98,$D8,$98,$D8,$D8,$98,$A5,$A8,$C9,$03,$D0,$0A,$A5,$1B,$C9
    .byte $04,$B0,$04,$5E,$20,$04,$60,$A9,$90,$9D,$26,$01,$A9,$02,$85,$03
    .byte $D0,$0A
b13_loc_AE07:
    rts
b13_loc_AE08:
    lda #$80
    sta $0126,x
    lda #$02
    sta $03
    inc $0640,x
    lda $0640,x
    cmp #$82
    bcc b13_loc_AE07
    lda #$00
    sta $0640,x
    lda $0106,x
    cmp #$08
    bne b13_loc_AE2C
    lda #$00
    sta $0106,x
b13_loc_AE2C:
    inc $0106,x
    pha
    lda $0126,x
    jsr sub_E23A
    pla
    tay
    lda $00
    cmp $03
    bcs b13_loc_AE07
    lda b13_dat_AEAC,y
    sta $00
    lda $B0
    and #$07
    ora $00
    tay
    lda b13_dat_AEB4,y
    tay
    cpy #$05
    bcs b13_loc_AE65
    sec
    lda $04C0
    sbc b13_dat_AECC,y
    sta $08
    lda $04E0
    sbc #$00
    bcc b13_loc_AEAB
    jmp b13_loc_AE73
b13_loc_AE65:
    clc
    lda $04C0
    adc b13_dat_AECC,y
    sta $08
    lda $04E0
    adc #$00
b13_loc_AE73:
    sta $09
    lda $0520
    sta $0A
    lda $0540
    sta $0B
    jsr sub_DC01
    ldx $4A
    lda $00
    ldy #$04
b13_loc_AE88:
    cmp b13_dat_AED5,y
    beq b13_loc_AEAB
    dey
    bpl b13_loc_AE88
    lda $08
    sta $0A
    lda $09
    sta $0B
    clc
    lda $1A
    adc #$D8
    sta $08
    lda $1B
    adc #$00
    sta $09
    ldy $0126,x
    jsr sub_DE67
b13_loc_AEAB:
    rts
b13_dat_AEAC:
    .byte $10,$00,$08,$10,$08,$00,$08,$10
b13_dat_AEB4:
    .byte $01,$02,$03,$01,$02,$03,$02,$03,$04,$05,$06,$04,$05,$06,$06,$04
    .byte $07,$08,$09,$07,$08,$09,$07,$08
b13_dat_AECC:
    .byte $70,$60,$40,$20,$00,$20,$40,$60,$70
b13_dat_AED5:
    .byte $01,$02,$0A,$0B,$0F
b13_loc_AEDA:
    jsr sub_E2DE
    bcc b13_loc_AEE3
    lsr $0420,x
    rts
b13_loc_AEE3:
    lda #$83
    sta $0420,x
    lda $0460,x
    bne b13_loc_AEF0
    sta $0480,x
b13_loc_AEF0:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF11
    jsr sub_DEFC
    lda $00
    and #$03
    beq b13_loc_AF1B
    lda $05E0,x
    bpl b13_loc_AF13
    jsr sub_E0E8
    ldx $4A
    lda #$85
    jmp b13_loc_AD88
b13_loc_AF13:
    lda $0460,x
    bne b13_loc_AF1B
    inc $0460,x
b13_loc_AF1B:
    rts
b13_loc_AF1C:
    jsr sub_E2DE
    bcc b13_loc_AF2A
    lsr $0420,x
    lda #$00
    sta $0156,x
    rts
b13_loc_AF2A:
    lda $0420,x
    and #$F7
    sta $0420,x
    ldy $0116,x
    cpy #$03
    bne b13_loc_AF57
    lda $0460,x
    cmp #$14
    bcc b13_loc_AF95
    beq b13_loc_AF51
    jsr sub_E0E8
    ldx $4A
    lda #$27
    jsr queue_sound
    lda #$88
    jmp b13_loc_AD88
b13_loc_AF51:
    lda #$00
    sta $0156,x
    rts
b13_loc_AF57:
    lda $0460,x
    and #$FC
    sta $00
    lda $0460,x
    and #$03
    beq b13_loc_AF69
    cmp #$03
    bcc b13_loc_AF73
b13_loc_AF69:
    lda #$00
    sta $0480,x
    lda $00
    sta $0460,x
b13_loc_AF73:
    lda $00
    beq b13_loc_AF95
    dec $0126,x
    bpl b13_loc_AF95
    sec
    lda $00
    sbc #$04
    sta $0460,x
    dec $0116,x
    ldy $0116,x
    lda b13_dat_B00E,y
    sta $05E0,x
    lda #$32
    sta $0126,x
b13_loc_AF95:
    jsr sub_DEF6
    lda $00
    and #$02
    bne b13_loc_AFC1
    cpx $64
    beq b13_loc_AFA9
    lda #$00
    sta $0136,x
    beq b13_loc_AFFB
b13_loc_AFA9:
    inc $0136,x
    lda $0136,x
    cmp #$28
    bcc b13_loc_AFFB
    ldy $0116,x
    lda b13_dat_B00F,y
    sta $05E0,x
    lda #$00
    sta $0136,x
b13_loc_AFC1:
    lda $0460,x
    and #$FC
    ora #$01
    jsr sub_EDF0
    lda #$32
    sta $0126,x
    ldy $0116,x
    lda $05E0,x
    cmp b13_dat_B00B,y
    bcs b13_loc_AFFB
    inc $0116,x
    clc
    lda $0460,x
    adc #$04
    sta $0460,x
    cpy #$02
    bne b13_loc_AFFB
    lda $0420,x
    and #$FC
    sta $0420,x
    lda $0440,x
    and #$C0
    sta $0440,x
b13_loc_AFFB:
    ldy $0116,x
    lda b13_dat_B012,y
    sta $00
    lda #$02
    sta $01
    jsr sub_EF11
    rts
b13_dat_B00B:
    .byte $09,$05,$01
b13_dat_B00E:
    .byte $0A
b13_dat_B00F:
    .byte $08,$04,$00
b13_dat_B012:
    .byte $10,$14,$14,$14,$20,$BF,$DE,$60,$20,$CF,$E2,$90,$09,$5E,$20,$04
    .byte $A9,$00,$9D,$56,$01,$60,$BD,$20,$04,$29,$F7,$9D,$20,$04,$A9,$0A
    .byte $9D,$46,$01,$BD,$40,$06,$30,$DC,$C9,$02,$90,$03,$4C,$C3,$B0,$DE
    .byte $06,$01,$10,$2D,$A0,$00,$A5,$B0,$29,$07,$C9,$05,$90,$01,$C8,$98
    .byte $9D,$40,$06,$9D,$60,$04,$B9,$31,$B1,$9D,$06,$01,$B9,$2B,$B1,$9D
    .byte $A0,$05,$B9,$2D,$B1,$9D,$C0,$05,$B9,$2F,$B1,$9D,$60,$05,$20,$80
    .byte $E2,$E4,$64,$D0,$0C,$A9,$02,$9D,$40,$06,$A9,$1E,$9D,$06,$01,$D0
    .byte $27,$BD,$40,$06,$F0,$22,$38,$BD,$A0,$05,$E9,$05,$9D,$A0,$05,$BD
    .byte $C0,$05,$E9,$00,$9D,$C0,$05,$38,$BD,$60,$05,$E9,$01,$9D,$60,$05
    .byte $BD,$80,$05,$E9,$00,$9D,$80,$05,$A9,$00,$9D,$80,$04,$A9,$10,$85
    .byte $00,$A9,$05,$85,$01,$20,$11,$EF,$20,$F6,$DE,$BD,$E0,$05,$30,$3B
    .byte $60,$BD,$40,$06,$C9,$02,$D0,$17,$DE,$06,$01,$F0,$0C,$A0,$01,$20
    .byte $51,$D3,$A9,$02,$9D,$60,$04,$D0,$CF,$FE,$40,$06,$FE,$60,$04,$BD
    .byte $60,$04,$C9,$09,$F0,$0B,$C9,$06,$90,$C3,$A9,$0B,$9D,$46,$01,$D0
    .byte $BC,$A9,$00,$9D,$40,$06,$20,$F0,$ED,$F0,$AD,$A9,$0A,$9D,$60,$04
    .byte $BD,$20,$04,$29,$C0,$09,$10,$9D,$20,$04,$BD,$40,$04,$29,$C0,$09
    .byte $20,$9D,$40,$04,$A0,$92,$20,$93,$DE,$A9,$00,$9D,$56,$01,$A9,$80
    .byte $9D,$40,$06,$A0,$00,$20,$51,$D3,$60,$99,$62,$00,$01,$00,$92,$1E
    .byte $32
b13_loc_B133:
    cpx $64
    bne b13_loc_B144
    sec
    lda $0600,x
    sbc $0600
    bcc b13_loc_B151
    cmp #$08
    bcc b13_loc_B151
b13_loc_B144:
    lda $0460,x
    bne b13_loc_B16C
    sta $0480,x
    sta $0640,x
    beq b13_loc_B16C
b13_loc_B151:
    lda $0460,x
    cmp #$02
    bne b13_loc_B16C
    lda $0480,x
    bne b13_loc_B16C
    jsr b12_sub_890A
    lda #$E0
    sta $05A0
    lda #$04
    sta $05C0
    ldx $4A
b13_loc_B16C:
    lda #$27
    sta $00
    lda #$04
    sta $01
    jsr sub_EF11
    rts
b13_loc_B178:
    lda $0460,x
    cmp #$06
    bne b13_loc_B186
    lda #$03
    sta $0460,x
    beq b13_loc_B186
b13_loc_B186:
    jsr sub_DEF6
    rts
b13_loc_B18A:
    lda $05E0,x
    bpl b13_loc_B1A7
    ldx #$0F
b13_loc_B191:
    lda $0410,x
    cmp #$AA
    bne b13_loc_B19D
    lda #$00
    sta $0430,x
b13_loc_B19D:
    dex
    bpl b13_loc_B191
    ldx $4A
    lda #$01
    jmp loc_F102
b13_loc_B1A7:
    lda $0420,x
    and #$08
    beq b13_loc_B1ED
    inc $0640,x
    lda $0640,x
    cmp #$60
    bne b13_loc_B1EC
    lda $18
    sta $04C0,x
    lda $19
    sta $04E0,x
    inc $04E0,x
    lda #$30
    sta $0520,x
    lda #$00
    sta $0640,x
    lda #$C3
    sta $0420,x
    lda #$06
    sta $04
    jsr sub_F65E
    ldx $4A
    lda #$00
b13_loc_B1DF:
    jsr sub_EDF0
    lda #$00
    sta $0640,x
    lda #$F0
    sta $0106,x
b13_loc_B1EC:
    rts
b13_loc_B1ED:
    lda $0640,x
    cmp #$01
    bcc b13_loc_B1F7
    jmp b13_loc_B292
b13_loc_B1F7:
    dec $0106,x
    lda $0106,x
    bne b13_loc_B213
b13_loc_B1FF:
    lda #$03
    jsr sub_EDF0
    lda #$93
    sta $0420,x
    jsr sub_E280
    lda #$01
    sta $0640,x
    bne b13_loc_B28E
b13_loc_B213:
    cmp #$60
    bne b13_loc_B21C
    lda #$01
    jsr sub_EDF0
b13_loc_B21C:
    lda $0414
    cmp #$9F
    bne b13_loc_B1FF
    lda $0434
    bpl b13_loc_B1FF
    and #$40
    ora #$83
    sta $0420,x
    and #$40
    ora #$80
    sta $0440,x
    lda $04D4
    sta $04C0,x
    lda $04F4
    sta $04E0,x
    lda $0534
    sta $0520,x
    lda $0554
    sta $0540,x
    sec
    lda #$14
    sta $0B
    jsr sub_E0D2
    lda $0460,x
    beq b13_loc_B288
    cmp #$03
    bne b13_loc_B28E
    ldy #$03
    sty $02
b13_loc_B263:
    ldy #$AB
    jsr sub_DE93
    bcs b13_loc_B286
    ldx $00
    ldy $02
    lda b13_dat_B3D8,y
    sta $0420,x
    and #$40
    sta $0440,x
    lda b13_dat_B3DC,y
    tay
    jsr sub_D351
    ldx $4A
    dec $02
    bpl b13_loc_B263
b13_loc_B286:
    lda #$00
b13_loc_B288:
    sta $0460,x
    sta $0480,x
b13_loc_B28E:
    jsr sub_DEFC
    rts
b13_loc_B292:
    bne b13_loc_B2D6
    lda $0460,x
    cmp #$04
    bne b13_loc_B2A0
    lda #$00
    sta $0480,x
b13_loc_B2A0:
    lda $0540,x
    bmi b13_loc_B2D2
    bne b13_loc_B2AE
    lda $0520,x
    cmp #$90
    bcc b13_loc_B2D2
b13_loc_B2AE:
    lda #$00
    sta $0540,x
    lda #$90
    sta $0520,x
    lda #$83
    sta $0420,x
    jsr sub_E280
    inc $0640,x
    ldy #$00
    jsr sub_D351
    lda #$1E
    sta $0106,x
    lda #$1A
    jsr sub_EDF0
b13_loc_B2D2:
    jsr sub_DEF6
    rts
b13_loc_B2D6:
    lda $0640,x
    cmp #$03
    bcs b13_loc_B353
    lda $0460,x
    bne b13_loc_B2E5
    sta $0480,x
b13_loc_B2E5:
    dec $0106,x
    bne b13_loc_B310
    jsr sub_E280
    inc $0116,x
    lda #$2E
    sta $0106,x
    lda $0116,x
    and #$01
    bne b13_loc_B30B
    lda #$0A
    jsr sub_EDF0
    lda #$FF
    sta $0106,x
    inc $0640,x
    bne b13_loc_B34F
b13_loc_B30B:
    lda #$05
    jsr sub_EDF0
b13_loc_B310:
    lda $0460,x
    cmp #$07
    bne b13_loc_B346
    lda $0480,x
    bne b13_loc_B34F
    jsr sub_E280
    jsr sub_E0FB
    sta $02
    ldy #$AA
    jsr sub_DE93
    bcs b13_loc_B34A
    ldx $00
    ldy $02
    tya
    asl a
    asl a
    asl a
    asl a
    and #$40
    ora #$89
    sta $0420,x
    lda b13_dat_B3E0,y
    tay
    jsr sub_D351
    ldx $4A
    bne b13_loc_B34F
b13_loc_B346:
    cmp #$09
    bne b13_loc_B34F
b13_loc_B34A:
    lda #$00
    jsr sub_EDF0
b13_loc_B34F:
    jsr sub_DEFC
    rts
b13_loc_B353:
    ldy $0460,x
    cpy #$0C
    bcc b13_loc_B35F
    lda #$88
    sta $0520,x
b13_loc_B35F:
    lda $0420,x
    ora #$04
    sta $0420,x
    eor b13_dat_B3DF,y
    and #$C0
    sta $0440,x
    cpy #$18
    bcc b13_loc_B378
    lda #$14
    sta $0460,x
b13_loc_B378:
    cpy #$14
    bcc b13_loc_B381
    ldy #$1E
    jsr sub_D351
b13_loc_B381:
    lda $0106,x
    bpl b13_loc_B398
    jsr sub_E1FB
    lda $0B
    bne b13_loc_B3B6
    lda $0A
    cmp #$08
    bcs b13_loc_B3B6
    lda #$40
    sta $0106,x
b13_loc_B398:
    dec $0106,x
    bne b13_loc_B3B6
b13_loc_B39D:
    lda $0116,x
    and #$04
    beq b13_loc_B3AE
    lda $0434
    bpl b13_loc_B3AE
    lda #$15
    jmp b13_loc_B1DF
b13_loc_B3AE:
    ldy #$00
    jsr sub_D351
    jmp b13_loc_B1FF
b13_loc_B3B6:
    ldy $04C0,x
    lda $0420,x
    and #$40
    bne b13_loc_B3CB
    lda $04E0,x
    beq b13_loc_B3D4
    cpy #$80
    bcc b13_loc_B3D4
    bcs b13_loc_B39D
b13_loc_B3CB:
    lda $04E0,x
    bne b13_loc_B3D4
    cpy #$80
    bcc b13_loc_B39D
b13_loc_B3D4:
    jsr sub_DEF6
    rts
b13_dat_B3D8:
    .byte $99,$99,$D9,$D9
b13_dat_B3DC:
    .byte $1C,$1D,$1C
b13_dat_B3DF:
    .byte $1D
b13_dat_B3E0:
    .byte $09,$0A,$0B,$0C,$0D,$0C,$0B,$0A,$00,$00,$00,$40,$00,$40,$00,$40
    .byte $00,$40,$00,$00,$00,$00,$00,$00,$00
b13_loc_B3F9:
    lda $0420,x
    and #$08
    beq b13_loc_B463
    lda #$01
    sta $0540,x
    ldx #$04
b13_loc_B407:
    stx $03
    lda b13_dat_B45E,x
    pha
    tay
    jsr sub_DEAF
    pla
    tay
    lda $03
    ora #$08
    tax
    jsr sub_DEAF
    clc
    lda #$08
    sta $0B
    jsr sub_E0AF
    ldx $03
    lda #$87
    sta $0430,x
    sta $0438,x
    lda #$20
    sta $0450,x
    sta $0458,x
    lda #$01
    sta $0136,x
    sta $013E,x
    sta $0146,x
    sta $014E,x
    lda #$70
    sta $04D0,x
    lda #$D0
    sta $04D8,x
    lda #$01
    sta $04F0,x
    sta $04F8,x
    dex
    bpl b13_loc_B407
    ldx $4A
    lsr $0420,x
    rts
b13_dat_B45E:
    .byte $D0,$D0,$D0,$D0,$AF
b13_loc_B463:
    dec $0136,x
    bne b13_loc_B489
    jsr sub_E0FB
    sta $00
    ldy $0580,x
    tya
    clc
    adc $00
    and #$07
    sta $00
    iny
    cpy #$02
    bne b13_loc_B47F
    ldy #$FF
b13_loc_B47F:
    tya
    sta $0580,x
    jsr sub_F8C6
    jmp b13_loc_B48C
b13_loc_B489:
    jsr sub_F8D0
b13_loc_B48C:
    ldx $4A
    lda #$A0
    ldy $0106,x
    cpy #$04
    bcc b13_loc_B499
    ora #$40
b13_loc_B499:
    sta $0440,x
    rts
    .byte $A9,$1B,$85,$00,$A9,$02,$85,$01,$20,$11,$EF,$4C,$35,$F0,$A5,$19
    .byte $C9,$06,$D0,$0D,$A5,$18,$C9,$F0,$90,$07,$5E,$20,$04,$20,$1F,$ED
    .byte $60,$FE,$06,$01,$BC,$40,$06,$BD,$06,$01,$D9,$0B,$B5,$D0,$38,$A9
    .byte $00,$9D,$06,$01,$FE,$40,$06,$C0,$05,$D0,$03,$9D,$40,$06,$B9,$05
    .byte $B5,$85,$08,$A9,$00,$85,$09,$A5,$18,$85,$0A,$A5,$19,$85,$0B,$E6
    .byte $0B,$84,$02,$A0,$D1,$20,$67,$DE,$B0,$0D,$A6,$00,$A4,$02,$B9,$11
    .byte $B5,$A8,$20,$51,$D3,$A6,$4A,$60,$90,$60,$90,$48,$60,$30,$3C,$5A
    .byte $32,$1E,$28,$14,$23,$23,$22,$23,$22,$22,$BD,$E0,$05,$10,$36,$BD
    .byte $26,$01,$D0,$1C,$48,$A9,$80,$9D,$40,$04,$20,$80,$E2,$BD,$20,$04
    .byte $49,$40,$9D,$20,$04,$A0,$36,$20,$51,$D3,$A9,$09,$20,$F0,$ED,$68
    .byte $C9,$25,$F0,$0C,$FE,$26,$01,$A9,$00,$9D,$80,$04,$20,$BF,$DE,$60
    .byte $A9,$00,$4C,$02,$F1,$BD,$20,$04,$29,$08,$F0,$20,$A5,$19,$C9,$0A
    .byte $D0,$19,$A9,$D3,$9D,$20,$04,$A9,$40,$9D,$40,$04,$A9,$13,$9D,$16
    .byte $01,$A9,$3C,$9D,$06,$01,$A9,$02,$20,$F0,$ED,$60,$BD,$40,$06,$C9
    .byte $01,$B0,$53,$BD,$60,$04,$C9,$02,$D0,$44,$A9,$00,$9D,$80,$04,$BD
    .byte $C0,$05,$10,$3E,$BD,$40,$05,$D0,$39,$BC,$16,$01,$B9,$A8,$B6,$A8
    .byte $BD,$20,$05,$D9,$C5,$B6,$90,$2A,$B9,$C5,$B6,$9D,$20,$05,$B9,$D7
    .byte $B6,$9D,$C0,$04,$A9,$03,$20,$F0,$ED,$A9,$01,$9D,$06,$01,$FE,$16
    .byte $01,$B9,$A9,$B6,$10,$05,$A9,$30,$9D,$06,$01,$FE,$40,$06,$20,$FC
    .byte $DE,$60,$20,$F6,$DE,$60,$F0,$03,$4C,$8D,$B6,$20,$FC,$DE,$BD,$60
    .byte $04,$F0,$06,$C9,$04,$90,$05,$A9,$00,$20,$F0,$ED,$20,$80,$E2,$DE
    .byte $06,$01,$F0,$01,$60,$BC,$16,$01,$B9,$A8,$B6,$10,$74,$FE,$16,$01
    .byte $C9,$FF,$D0,$05,$A9,$00,$9D,$16,$01,$A0,$00,$A9,$05,$85,$03,$A9
    .byte $01,$85,$04,$BD,$20,$04,$29,$40,$F0,$06,$A0,$04,$A9,$09,$85,$03
    .byte $A9,$00,$85,$09,$85,$08,$A9,$0A,$85,$0B,$84,$02,$A9,$00,$85,$05
    .byte $B9,$D6,$B6,$85,$0A,$DD,$C0,$04,$D0,$02,$E6,$05,$A0,$D4,$20,$67
    .byte $DE,$B0,$2E,$A6,$00,$18,$A5,$04,$9D,$06,$01,$69,$1E,$85,$04,$A4
    .byte $02,$B9,$CD,$B6,$9D,$16,$01,$A5,$05,$9D,$26,$01,$A5,$4A,$9D,$36
    .byte $01,$A6,$4A,$C8,$C4,$03,$D0,$C2,$FE,$40,$06,$A9,$05,$20,$F0,$ED
    .byte $60,$BC,$16,$01,$B9,$A8,$B6,$A8,$B9,$DF,$B6,$9D,$20,$04,$B9,$BD
    .byte $B6,$A8,$20,$51,$D3,$A9,$01,$20,$F0,$ED,$A9,$00,$9D,$40,$06,$60
    .byte $20,$80,$E2,$BD,$06,$01,$F0,$0A,$BD,$60,$04,$C9,$08,$D0,$08,$4C
    .byte $6E,$B6,$A9,$00,$9D,$80,$04,$20,$FC,$DE,$60,$05,$06,$07,$80,$00
    .byte $80,$01,$80,$02,$03,$80,$04,$05,$06,$07,$80,$00,$01,$80,$02,$FF
    .byte $24,$25,$26,$27,$28,$29,$2A,$2B,$64,$94,$44,$94,$44,$94,$64,$94
    .byte $98,$68,$98,$48,$98,$48,$98,$68,$88,$28,$58,$78,$A8,$D8,$A8,$78
    .byte $58,$28,$93,$93,$93,$93,$D3,$D3,$D3,$D3,$BD,$20,$04,$29,$08,$F0
    .byte $10,$DE,$06,$01,$D0,$05,$A9,$91,$9D,$20,$04,$A9,$00,$9D,$80,$04
    .byte $60,$BD,$40,$06,$C9,$01,$B0,$57,$BD,$20,$05,$DD,$16,$01,$90,$17
    .byte $BD,$60,$04,$C9,$02,$D0,$0F,$A9,$D5,$85,$02,$A9,$03,$85,$01,$A9
    .byte $00,$85,$03,$20,$92,$AD,$60,$BD,$26,$01,$F0,$2A,$BC,$36,$01,$38
    .byte $B9,$20,$05,$FD,$20,$05,$C9,$20,$B0,$1C,$A9,$01,$99,$06,$01,$A9
    .byte $06,$99,$60,$04,$A0,$00,$20,$51,$D3,$A9,$81,$9D,$20,$04,$A9,$0A
    .byte $9D,$06,$01,$FE,$40,$06,$20,$F6,$DE,$A9,$00,$20,$F0,$ED,$60,$D0
    .byte $28,$DE,$06,$01,$D0,$F0,$20,$80,$E2,$A0,$02,$BD,$20,$05,$C9,$58
    .byte $B0,$04,$20,$FB,$E0,$A8,$B9,$A3,$B7,$A8,$20,$51,$D3,$18,$A9,$10
    .byte $85,$0B,$20,$AF,$E0,$FE,$40,$06,$60,$BD,$40,$04,$30,$04,$5E,$20
    .byte $04,$60,$BD,$C0,$04,$C9,$E0,$B0,$0A,$BD,$20,$05,$C9,$98,$B0,$03
    .byte $4C,$53,$B7,$4C,$0D,$B7,$31,$32,$33,$34,$35,$34,$33,$32,$60
b13_loc_B7AC:
    lda $05E0,x
    bpl b13_loc_B7CE
    lda planet
    beq b13_loc_B7BA
    ldy #$8F
    jsr sub_DE93
b13_loc_B7BA:
    ldy $0126,x
    lda $0400,y
    cmp #$DC
    bne b13_loc_B7C9
    lda #$00
    sta $0420,y
b13_loc_B7C9:
    lda #$00
    jmp loc_F102
b13_loc_B7CE:
    lda $0420,x
    and #$08
    beq b13_loc_B7FA
    lda #$40
    sta $0440,x
    inc $0640,x
    lda $0640,x
    cmp #$5A
    bne b13_loc_B7F4
    lda #$93
    sta $0420,x
    lda #$00
    sta $0640,x
    lda #$11
    jsr sub_EDF0
    rts
b13_loc_B7F4:
    lda #$09
    jsr sub_EDF0
    rts
b13_loc_B7FA:
    lda #$14
    sta $30
    lda #$08
    sta $2F
    lda $0640,x
    cmp #$01
    bcs b13_loc_B862
    jsr sub_DF29
    lda $06
    beq b13_loc_B85C
b13_loc_B810:
    jsr sub_E280
    jsr sub_E1FB
    lda $B0
    and #$01
    beq b13_loc_B831
    lda #$40
    sta $0106,x
    lda #$00
    jsr sub_EDF0
    lda #$01
    sta $0640,x
    ldy #$37
    jsr sub_D351
    rts
b13_loc_B831:
    lda $B0
    lsr a
    and #$03
    sta $00
    lda $0A
    cmp #$30
    bcc b13_loc_B844
    lda $00
    ora #$04
    sta $00
b13_loc_B844:
    ldy $00
    lda b13_dat_B9E4,y
    sta $0640,x
    tay
    lda b13_dat_B9EA,y
    jsr sub_EDF0
    lda #$00
    sta $0106,x
    sta $0116,x
    rts
b13_loc_B85C:
    lda #$11
    jsr sub_EDF0
    rts
b13_loc_B862:
    bne b13_loc_B887
    dec $0106,x
    bne b13_loc_B877
    ldy #$00
    jsr sub_D351
    jsr sub_E280
    jsr sub_E1FB
    jmp b13_loc_B831
b13_loc_B877:
    lda $0460,x
    cmp #$04
    bne b13_loc_B883
    lda #$00
    sta $0460,x
b13_loc_B883:
    jsr sub_DF29
    rts
b13_loc_B887:
    lda $0640,x
    cmp #$03
    bcs b13_loc_B8A3
b13_loc_B88E:
    jsr b13_sub_B97C
    bcs b13_loc_B8A0
    lda $0116,x
    beq b13_loc_B8AF
    ldy $0126,x
    lda #$00
    sta $0420,y
b13_loc_B8A0:
    jmp b13_loc_B810
b13_loc_B8A3:
    bne b13_loc_B8CE
    jsr b13_sub_B97C
    bcs b13_loc_B8A0
    lda $0116,x
    bne b13_loc_B8B3
b13_loc_B8AF:
    jsr sub_DEFC
    rts
b13_loc_B8B3:
    inc $0460,x
    lda #$18
    sta $0106,x
    lda #$06
    sta $0640,x
    lda $0420,x
    and #$EF
    sta $0420,x
    ldy #$2C
    jsr sub_D351
    rts
b13_loc_B8CE:
    lda $0640,x
    cmp #$05
    bcs b13_loc_B906
    jsr b13_sub_B97C
    bcs b13_loc_B8A0
    lda $0116,x
    beq b13_loc_B8AF
    lda $0420,x
    and #$EF
    sta $0420,x
    ldy #$2C
    jsr sub_D351
    ldy $0126,x
    sec
    lda $0520,x
    sbc $0520,y
    cmp #$1C
    bcs b13_loc_B8FD
    jmp b13_loc_B963
b13_loc_B8FD:
    lda #$0D
    jsr sub_EDF0
    jsr sub_DEF6
    rts
b13_loc_B906:
    bne b13_loc_B90B
    jmp b13_loc_B88E
b13_loc_B90B:
    lda $0106,x
    beq b13_loc_B91F
    dec $0106,x
    bne b13_loc_B942
    ldy #$2E
    jsr sub_D351
    lda #$FD
    sta $05C0,x
b13_loc_B91F:
    lda $05A0,x
    ora $05C0,x
    beq b13_loc_B942
    clc
    lda $05A0,x
    adc #$28
    sta $05A0,x
    lda $05C0,x
    adc #$00
    sta $05C0,x
    bcc b13_loc_B942
    ldy #$2E
    jsr sub_D351
    inc $0460,x
b13_loc_B942:
    lda #$00
    sta $0480,x
    jsr sub_DF29
    ldy $0126,x
    lda $05
    bne b13_loc_B963
    sec
    lda $04C0,x
    sbc $04C0,y
    bcs b13_loc_B95E
    eor #$FF
    adc #$01
b13_loc_B95E:
    cmp #$04
    bcc b13_loc_B963
    rts
b13_loc_B963:
    lda #$00
    sta $0420,y
    lda #$00
    sta $0640,x
    sta $05A0,x
    sta $05C0,x
    lda $0420,x
    ora #$10
    sta $0420,x
    rts

b13_sub_B97C:
    ldy $0640,x
    lda $0460,x
    cmp b13_dat_B9EE,y
    bcc b13_loc_B9E0
    bne b13_loc_B9DB
    lda $0480,x
    bne b13_loc_B9E0
    lda $0420,x
    and #$C1
    sta $02
    ldy #$DC
    jsr sub_DE93
    bcs b13_loc_B9E2
    lda $00
    sta $0126,x
    ldy $0640,x
    tax
    lda $02
    sta $0420,x
    lda $4A
    sta $0106,x
    lda b13_dat_B9F2,y
    sta $0640,x
    lda b13_dat_B9F6,y
    pha
    lda b13_dat_B9FA,y
    sta $0116,x
    sta $0126,x
    lda b13_dat_B9FE,y
    sta $0580,x
    lda b13_dat_BA02,y
    sta $05C0,x
    jsr sub_DEBF
    pla
    tay
    jsr sub_D351
    ldx $4A
    inc $0460,x
b13_loc_B9DB:
    lda #$00
    sta $0480,x
b13_loc_B9E0:
    clc
    rts
b13_loc_B9E2:
    sec
    rts
b13_dat_B9E4:
    .byte $03,$04,$04,$05,$02,$03
b13_dat_B9EA:
    .byte $02,$03,$0E,$05
b13_dat_B9EE:
    .byte $0A,$0E,$0F,$06
b13_dat_B9F2:
    .byte $0B,$0F,$00,$01
b13_dat_B9F6:
    .byte $01,$00,$33,$32
b13_dat_B9FA:
    .byte $31,$33,$20,$00
b13_dat_B9FE:
    .byte $00,$08,$1C,$20
b13_dat_BA02:
    .byte $06,$1C,$04,$20,$20,$04
b13_loc_BA08:
    lda $0640,x
    cmp #$01
    bcs b13_loc_BA36
    jsr sub_DEF6
    lda $0116,x
    beq b13_loc_BA25
    dec $0116,x
    bne b13_loc_BA24
    lda $0420,x
    eor #$40
    sta $0420,x
b13_loc_BA24:
    rts
b13_loc_BA25:
    dec $0126,x
    bne b13_loc_BA35
    ldy $0106,x
    lda #$01
    sta $0116,y
    lsr $0420,x
b13_loc_BA35:
    rts
b13_loc_BA36:
    bne b13_loc_BA57
    lda #$04
    sta $2F
    sta $30
    jsr sub_DF29
    lda $05
    ora $06
b13_dat_BA45:
    beq b13_loc_BA57
    inc $0640,x
    ldy #$00
    jsr sub_D351
    ldy $0106,x
    lda #$01
    sta $0116,y
b13_loc_BA57:
    rts
    .byte $60

b13_sub_BA59:
    lda $2B
    bne b13_loc_BA84
    ldx #$1F
    stx $4A
b13_loc_BA61:
    lda $0420,x
    bpl b13_loc_BA7C
    lda #$BA
    pha
    lda #$7B
    pha
    ldy $0400,x
    lda b13_dat_BA45,y
    sta $08
    lda b13_dat_BAF5,y
    sta $09
    jmp ($08)
b13_loc_BA7C:
    dec $4A
    ldx $4A
    cpx #$10
    bcs b13_loc_BA61
b13_loc_BA84:
    rts
    .byte $F2,$D7,$76,$8A,$B3,$04,$39,$11,$25,$6C,$7D,$D4,$11,$78,$92,$92
    .byte $C3,$F0,$2B,$CA,$DA,$FE,$1C,$62,$90,$F0,$14,$90,$90,$F0,$14,$90
    .byte $36,$79,$7A,$8C,$77,$BA,$16,$30,$85,$D1,$5A,$F0,$C2,$63,$63,$64
    .byte $8A,$8B,$F8,$26,$87,$F2,$44,$94,$D9,$22,$37,$9C,$F9,$33,$06,$CD
    .byte $12,$08,$DA,$BD,$35,$35,$2A,$8C,$35,$35,$1C,$49,$59,$6C,$7F,$8C
    .byte $1A,$EC,$29,$FB,$FB,$EB,$C4,$C4,$ED,$58,$35,$98,$33,$28,$A8,$90
    .byte $90,$CC,$D2,$9A,$80,$4D,$35,$19,$78,$8A,$35,$12,$F9,$35,$F9,$F9
b13_dat_BAF5:
    .byte $D7,$D7,$D7,$D7,$D7,$A0,$C5,$38,$7E,$A1,$DE,$59,$DE,$59,$A2,$D0
    .byte $D0,$D0,$D0,$D0,$4C,$88,$F2,$3E,$64,$AA,$AA,$AA,$AA,$AA,$AA,$EC
    .byte $8C,$9D,$AB,$17,$E7,$35,$AB,$AC,$AC,$AC,$AC,$AC,$08,$DE,$C6,$D9
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$58,$58,$F1,$0A,$1D,$30,$43,$58,$58,$58
    .byte $91,$92,$93,$93,$93,$94,$94,$95,$95,$95,$95,$95,$96,$96,$96,$96
    .byte $96,$96,$97,$97,$98,$98,$9A,$9A,$9A,$9A,$9B,$9B,$9A,$9A,$9B,$9B
    .byte $9C,$9C,$9C,$9D,$9E,$9E,$9F,$9F,$9F,$9F,$A0,$96,$A0,$A1,$A1,$A1
    .byte $A1,$A1,$A1,$A2,$A2,$A2,$A3,$A3,$A3,$A4,$A4,$A4,$ED,$EE,$EF,$A4
    .byte $AD,$AE,$AE,$EF,$F0,$F0,$AF,$F0,$F0,$F0,$AF,$F0,$EF,$EF,$EF,$F0
    .byte $B0,$AD,$F0,$F0,$F0,$F2,$F3,$F3,$F3,$F5,$F0,$F5,$B1,$F6,$F6,$F7
    .byte $F7,$F7,$F7,$F8,$F9,$FA,$F0,$FB,$B1,$B1,$F0,$F0,$B3,$F0,$B3,$B3
    .byte $A4,$A4,$A4,$A4,$A4,$A5,$A6,$A7,$A7,$A8,$A8,$A9,$A8,$A9,$A9,$A9
    .byte $A9,$A9,$A9,$A9,$AA,$AA,$AB,$AC,$AC,$AC,$AC,$AC,$AC,$AC,$AC,$AC
    .byte $F9,$B4,$B4,$B5,$B6,$F0,$B7,$B7,$B7,$B7,$B7,$B7,$BA,$FC,$AC,$AC
    .byte $AC,$AC,$AC,$AC,$AC,$AC,$BA,$BA,$FC,$FD,$FD,$FD,$FD,$BA,$BA,$BA
    .byte $FF,$AA,$FF,$AE,$FF,$A8,$FF,$BA,$FF,$EE,$FF,$BA,$FF,$AE,$FF,$AB
    .byte $FF,$EA,$FF,$BE,$FF,$BF,$FF,$BB,$FF,$BE,$FF,$7F,$05,$56,$15,$85
    .byte $15,$22,$40,$4E,$41,$4A,$44,$88,$01,$B0,$40,$51,$51,$24,$00,$26
    .byte $15,$DE,$54,$8B,$54,$C7,$00,$7B,$14,$08,$50,$CA,$54,$37,$04,$37
    .byte $45,$F7,$04,$F8,$55,$87,$41,$E7,$15,$FF,$50,$43,$51,$FF,$40,$94
    .byte $55,$AF,$54,$B9,$55,$31,$40,$CE,$44,$31,$45,$54,$54,$6B,$44,$FC
    .byte $41,$BB,$55,$67,$10,$95,$44,$36,$05,$AC,$40,$29,$05,$8D,$04,$A2
    .byte $51,$4D,$50,$68,$44,$CC,$51,$36,$51,$C6,$54,$BF,$44,$BE,$41,$0F
    .byte $55,$55,$54,$87,$55,$3E,$55,$EF,$05,$EF,$5D,$AE,$55,$CE,$45,$5F
    .byte $50,$DD,$05,$FD,$51,$2B,$05,$EF,$40,$D5,$91,$7C,$45,$7B,$50,$B8
    .byte $05,$D0,$05,$9E,$51,$A0,$54,$34,$15,$C6,$01,$40,$45,$A7,$10,$25
    .byte $05,$45,$04,$6B,$50,$12,$00,$03,$04,$2C,$00,$ED,$52,$79,$40,$FE
    .byte $51,$E5,$51,$55,$41,$F7,$55,$8D,$55,$FC,$D0,$CC,$15,$B6,$15,$FE
    .byte $15,$56,$15,$D0,$55,$71,$05,$44,$55,$FF,$55,$B8,$55,$95,$04,$6D
    .byte $55,$6F,$05,$E5,$04,$9E,$55,$01,$15,$E2,$00,$42,$00,$1B,$05,$29
    .byte $05,$7F,$14,$2F,$45,$13,$55,$35,$11,$73,$41,$FF,$07,$FB,$15,$3F
    .byte $50,$B6,$55,$9E,$11,$BF,$55,$FD,$55,$FD,$15,$D7,$51,$AF,$45,$FF
    .byte $51,$FE,$55,$E6,$55,$3D,$05,$7C,$54,$15,$54,$82,$D5,$36,$45,$9D
    .byte $51,$86,$51,$C8,$15,$1D,$00,$FC,$14,$83,$10,$A6,$10,$CC,$44,$28
    .byte $10,$56,$40,$40,$11,$2B,$51,$83,$40,$4D,$15,$D6,$05,$FC,$50,$36
    .byte $14,$9D,$15,$EB,$50,$5C,$05,$DD,$41,$4E,$40,$BD,$44,$DE,$50,$F3
    .byte $55,$85,$45,$56,$10,$B2,$05,$3C,$41,$AC,$51,$6B,$50,$7F,$51,$C3
    .byte $44,$4F,$54,$8C,$05,$7F,$50,$22,$41,$C8,$45,$8D,$51,$24,$41,$AE
    .byte $04,$CE,$41,$F0,$14,$1E,$00,$C8,$15,$9E,$44,$3F,$57,$9D,$15,$77
    .byte $55,$F7,$55,$BD,$54,$5D,$51,$E9,$15,$3F,$15,$FF,$55,$FA,$59,$CF
    .byte $55,$31,$55,$A3,$10,$FF,$45,$FF,$05,$5D,$0C,$22,$54,$C2,$01,$F5
    .byte $51,$D4,$01,$42,$50,$67,$01,$E9,$10,$01,$00,$F2,$11,$1D,$01,$11
    .byte $11,$39,$44,$EC,$40,$9C,$41,$1B,$01,$F2,$45,$FE,$14,$D3,$01,$A7
    .byte $55,$CC,$55,$A8,$04,$9D,$05,$77,$51,$41,$41,$7E,$55,$F9,$40,$7E
    .byte $55,$F4,$50,$C3,$11,$4B,$51,$F3,$55,$D1,$54,$BF,$14,$5A,$15,$BA
    .byte $C4,$35,$13,$B9,$05,$52,$04,$93,$18,$CA,$15,$FF,$51,$BA,$44,$04
    .byte $00,$41,$50,$48,$54,$60,$55,$EA,$00,$13,$51,$DC,$55,$BF,$35,$FF
    .byte $54,$BF,$55,$FF,$55,$D9,$55,$F6,$40,$EF,$15,$CA,$15,$37,$55,$67
    .byte $55,$5D,$51,$5F,$05,$F7,$10,$FB,$54,$DD,$05,$FB,$45,$E3,$51,$4C
    .byte $15,$0A,$54,$92,$15,$AC,$11,$1A,$54,$42,$10,$17,$04,$09,$44,$01
    .byte $04,$70,$14,$8B,$00,$33,$54,$55,$51,$58,$00,$D5,$50,$D9,$44,$6E
    .byte $50,$09,$45,$DC,$50,$08,$40,$CD,$55,$1D,$44,$0A,$54,$BA,$10,$F9
    .byte $55,$E3,$55,$D8,$54,$88,$15,$6B,$55,$67,$50,$AC,$45,$80,$14,$70
    .byte $00,$A9,$45,$4A,$51,$C8,$40,$68,$51,$70,$40,$43,$14,$D6,$41,$11
    .byte $01,$14,$40,$72,$00,$46,$11,$E2,$40,$9B,$41,$FA,$55,$FF,$55,$8C
    .byte $55,$7F,$14,$DF,$D5,$BF,$50,$2A,$15,$A6,$15,$C7,$57,$BF,$55,$3F
    .byte $45,$7D,$55,$DD,$57,$FF,$55,$FF,$55,$9F,$15,$DA,$00,$9A,$41,$2C
    .byte $04,$25,$50,$94,$15,$F4,$50,$CC,$01,$5C,$11,$E8,$40,$0D,$05,$C1
    .byte $01,$14,$54,$E2,$50,$09,$40,$1E,$01,$90,$11,$6D,$55,$F5,$51,$5E
    .byte $14,$FE,$51,$75,$41,$9F,$40,$72,$05,$7D,$44,$2E,$51,$32,$40,$1C
    .byte $71,$09,$51,$FE,$55,$A6,$10,$34,$11,$7B,$55,$A9,$41,$FF,$01,$93
    .byte $45,$2E,$54,$86,$01,$48,$55,$F6,$14,$39,$80,$00,$54,$72,$45,$AE
    .byte $15,$47,$11,$6B,$11,$7B,$44,$9B,$50,$89,$14,$FF,$54,$FD,$55,$BE
    .byte $15,$F7,$41,$FB,$5D,$EF,$31,$DA,$54,$C9,$55,$FF,$51,$B4,$05,$D7
    .byte $51,$D3,$51,$6E,$54,$DE,$15,$D7,$51,$79,$01,$5D,$54,$B5,$45,$EC
    .byte $45,$9C,$15,$EB,$50,$42,$10,$E8,$14,$0B,$11,$C1,$00,$32,$10,$B7
    .byte $14,$4F,$01,$40,$04,$A4,$44,$4D,$01,$48,$14,$DE,$54,$9D,$14,$AD
    .byte $14,$BB,$41,$3F,$41,$62,$4C,$FF,$10,$4F,$10,$C3,$41,$2E,$04,$57
    .byte $15,$FC,$44,$C6,$45,$B7,$41,$9A,$15,$78,$45,$0E,$54,$E2,$44,$FD
    .byte $41,$D1,$51,$D7,$50,$04,$01,$27,$01,$10,$41,$A0,$50,$62,$11,$D4
    .byte $00,$43,$14,$40,$55,$0C,$10,$03,$41,$E0,$55,$73,$45,$FE,$15,$E5
    .byte $55,$D7,$50,$FB,$14,$DF,$55,$99,$45,$C5,$45,$AD,$55,$6F,$11,$9F
    .byte $54,$F9,$54,$7D,$51,$A8,$44,$58,$55,$F4,$05,$65,$01,$B6,$11,$34
    .byte $45,$3C,$55,$A2,$54,$25,$10,$23,$11,$3C,$50,$03,$10,$0B,$10,$BA
    .byte $40,$21,$05,$BC,$44,$55,$40,$49,$14,$32,$04,$E4,$51,$EB,$51,$4E
    .byte $55,$5B,$51,$FF,$45,$FE,$55,$69,$04,$8B,$14,$FB,$84,$E7,$44,$BD
    .byte $01,$85,$11,$43,$15,$FC,$95,$F9,$54,$4D,$51,$7B,$55,$E2,$14,$E5
    .byte $45,$73,$40,$E4,$00,$B9,$54,$5C,$10,$5D,$01,$E0,$40,$2A,$00,$3C
    .byte $45,$E8,$46,$87,$44,$84,$40,$BF,$45,$77,$10,$FB,$51,$FB,$14,$D3
    .byte $11,$FD,$55,$7D,$12,$E5,$55,$A6,$15,$FF,$51,$DD,$55,$94,$51,$B7
    .byte $55,$F9,$15,$79,$15,$69,$55,$94,$51,$CF,$53
