; ========================================================================
; PRG bank 15 (8 KB)  file offset $1E010  runs at $E000-$FFFF  [fixed]
; ========================================================================
.segment "PRG15"

    .byte $05   ; operand bytes of the instruction at $DFFE (end of bank 14)
dat_E001:
    sta $04A0,x
    lda $04C0,x
    sbc $0580,x
    sta $04C0,x
    lda $04E0,x
    sbc #$00
    sta $04E0,x
    jmp loc_E033

sub_E018:
    clc
    lda $04A0,x
    adc $0560,x
    sta $04A0,x
    lda $04C0,x
    adc $0580,x
    sta $04C0,x
    lda $04E0,x
    adc #$00
    sta $04E0,x
loc_E033:
    rts

sub_E034:
    lda #$00
    sta $00
    lda $05C0,x
    bpl loc_E03F
    dec $00
loc_E03F:
    sec
    lda $0500,x
    sbc $05A0,x
    sta $0500,x
    lda $0520,x
    sbc $05C0,x
    sta $0520,x
    tay
    lda $0540,x
    sta $01
    sbc $00
    sta $0540,x
    cmp $01
    bne loc_E065
    cpy #$F0
    bcc loc_E08D
loc_E065:
    lda $05C0,x
    bpl loc_E074
    lda #$F0
    sta $00
    lda #$FF
    sta $01
    bne loc_E07C
loc_E074:
    lda #$10
    sta $00
    lda #$00
    sta $01
loc_E07C:
    sec
    lda $0520,x
    sbc $00
    sta $0520,x
    lda $0540,x
    sbc $01
    sta $0540,x
loc_E08D:
    lda $0420,x
    and #$10
    beq loc_E0A5
    sec
    lda $05A0,x
    sbc $32
    sta $05A0,x
    lda $05C0,x
    sbc $33
    sta $05C0,x
loc_E0A5:
    rts
    .byte $18,$BD,$00,$05,$65,$0A,$9D,$00,$05

sub_E0AF:
    lda $0520,x
    adc $0B
    bcs loc_E0BA
    cmp #$F0
    bcc loc_E0BD
loc_E0BA:
    adc #$10
    sec
loc_E0BD:
    sta $0520,x
    lda $0540,x
    adc #$00
    sta $0540,x
    rts

sub_E0C9:
    sec
    lda $0500,x
    sbc $0A
    sta $0500,x

sub_E0D2:
    lda $0520,x
    sbc $0B
    bcs loc_E0DC
    sbc #$0F
    clc
loc_E0DC:
    sta $0520,x
    lda $0540,x
    sbc #$00
    sta $0540,x
    rts

sub_E0E8:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9192
    jmp loc_D348

sub_E0FB:
    lda $0540
    sta $09
    lda $0520
    sta $08
    lda $04E0
    sta $0B
    lda $04C0
    sta $0A

sub_E10F:
    lda $0540,x
    sta $0D
    lda $0520,x
    sta $0C
    lda $04E0,x
    sta $0F
    lda $04C0,x
    sta $0E
    inc $09
    inc $0B
    inc $0D
    inc $0F
    ldy #$00
    lda $08
    sec
    sbc $0C
    sta $0C
    lda $09
    sbc $0D
    sta $0D
    bcs loc_E14B
    eor #$FF
    sta $0D
    clc
    lda $0C
    eor #$FF
    adc #$01
    sta $0C
    ldy #$04
loc_E14B:
    lda $0A
    sec
    sbc $0E
    sta $0E
    lda $0B
    sbc $0F
    sta $0F
    bcs loc_E169
    eor #$FF
    sta $0F
    clc
    lda $0E
    eor #$FF
    adc #$01
    sta $0E
    iny
    iny
loc_E169:
    tya
    asl a
    tay
    sec
    lda $0E
    sbc $0C
    lda $0F
    sbc $0D
    bcc loc_E192
    cpy #$04
    beq loc_E17F
    cpy #$0C
    bne loc_E181
loc_E17F:
    iny
    iny
loc_E181:
    lsr $0F
    ror $0E
    sec
    lda $0E
    sbc $0C
    lda $0F
    sbc $0D
    bcs loc_E1AB
    bcc loc_E1AA
loc_E192:
    tya
    beq loc_E199
    cpy #$08
    bne loc_E19B
loc_E199:
    iny
    iny
loc_E19B:
    lsr $0D
    ror $0C
    sec
    lda $0C
    sbc $0E
    lda $0D
    sbc $0F
    bcs loc_E1AB
loc_E1AA:
    iny
loc_E1AB:
    lda dat_E1AF,y
    rts
dat_E1AF:
    .byte $02,$03,$04,$03,$04,$05,$06,$05,$02,$01,$00,$01,$00,$07,$06,$07

sub_E1BF:
    jsr sub_E1E9

sub_E1C2:
    sec
    lda $0520
    sbc $0520,x
    sta $08
    lda $0540
    sbc $0540,x
    sta $09
    lda $0540
    cmp $0540,x
    beq loc_E1E8
    sec
    lda $08
    sbc #$10
    sta $08
    lda $09
    sbc #$00
    sta $09
loc_E1E8:
    rts

sub_E1E9:
    sec
    lda $04C0
    sbc $04C0,x
    sta $0A
    lda $04E0
    sbc $04E0,x
    sta $0B
    rts

sub_E1FB:
    jsr sub_E1BF
    lda $09
    bpl loc_E213
    clc
    lda $08
    eor #$FF
    adc #$01
    sta $08
    lda $09
    eor #$FF
    adc #$00
    sta $09
loc_E213:
    lda $0B
    bpl loc_E228
    clc
    lda $0A
    eor #$FF
    adc #$01
    sta $0A
    lda $0B
    eor #$FF
    adc #$00
    sta $0B
loc_E228:
    rts

sub_E229:
    cmp $0400,x
    beq loc_E239
    sta $0400,x
    lda #$00
    sta $0480,x
    sta $0460,x
loc_E239:
    rts

sub_E23A:
    sta $01
    ldy #$00
    sty $00
    ldy #$0F
loc_E242:
    lda $0430,y
    bpl loc_E250
    lda $0410,y
    cmp $01
    bne loc_E250
    inc $00
loc_E250:
    dey
    bpl loc_E242
    lda $00
    rts

sub_E256:
    sta $01
    sty $02
    lda #$00
    sta $00
    ldy #$0F
loc_E260:
    lda $0430,y
    bpl loc_E271
    sec
    lda $0410,y
    sbc $01
    cmp $02
    bcs loc_E271
    inc $00
loc_E271:
    dey
    bpl loc_E260
    lda $00
    rts

sub_E277:
    jsr sub_E1E9
    lda $0B
    bpl loc_E28F
    bmi loc_E2A0

sub_E280:
    jsr sub_E1E9
    lda $0B
    bmi sub_E298
    lda $0420,x
    and #$BF
    sta $0420,x
loc_E28F:
    lda $0440,x
    and #$BF
    sta $0440,x
    rts

sub_E298:
    lda $0420,x
    ora #$40
    sta $0420,x
loc_E2A0:
    lda $0440,x
    ora #$40
    sta $0440,x
    rts

sub_E2A9:
    lda $0440,x
    eor #$40
    sta $0440,x

sub_E2B1:
    lda $0420,x
    eor #$40
    sta $0420,x
    rts

sub_E2BA:
    lda $0460,x
    and #$01
    beq loc_E2CE
    lda $0480,x
    bne loc_E2CE
    lda $0440,x
    eor #$40
    sta $0440,x
loc_E2CE:
    rts

sub_E2CF:
    clc
    lda $0420,x
    and #$08
    bne loc_E2DD
    lda $0440,x
    bmi loc_E2DD
    sec
loc_E2DD:
    rts

sub_E2DE:
    lda $1C
    lsr a
    bcc loc_E2F2
    sec
    lda $0520,x
    sbc $1A,x
    tay
    lda $0540,x
    sbc $1B
    jmp loc_E2FE
loc_E2F2:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
loc_E2FE:
    beq loc_E30E
    cmp #$FF
    beq loc_E30B
    cmp #$01
    bne loc_E310
    cpy #$88
    rts
loc_E30B:
    tya
    bpl loc_E310
loc_E30E:
    clc
    rts
loc_E310:
    sec
    rts

sub_E312:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
    rts

sub_E31F:
    ora #$00
    bpl loc_E328
    clc
    eor #$FF
    adc #$01
loc_E328:
    rts

sub_E329:
    jsr sub_E1E9
    jmp loc_E347

sub_E32F:
    jsr sub_E1BF
    ldy $09
    beq loc_E341
    iny
    bne loc_E372
    lda $08
    adc $0C
    bcc loc_E372
    bcs loc_E347
loc_E341:
    lda $0D
    cmp $08
    bcc loc_E372
loc_E347:
    ldy $0B
    beq loc_E35F
    iny
    bne loc_E372
    lda $0420,x
    and #$40
    bne loc_E35A
    lda $0E
    adc $0A
    rts
loc_E35A:
    lda $0F
    adc $0A
    rts
loc_E35F:
    lda $0420,x
    and #$40
    bne loc_E36B
    lda $0F
    cmp $0A
    rts
loc_E36B:
    lda $0E
    cmp $0A
    rts
    .byte $38,$60
loc_E372:
    clc
    rts

; (not executed during recorded play)
sub_E374:
    sta $0640,x
    lda #$A8
    sta $0420,x
    lda #$6C
    jmp sub_E229

sub_E381:
    lda $0136,x
    and #$07
    tay
    clc
    lda $B0
    and #$01
    adc dat_E3AE,y
    tay
    lda $1A
    adc dat_E3B6,y
    sta $08
    lda $1B
    adc #$00
    sta $09
    lda $18
    adc dat_E3BE,y
    sta $0A
    lda $19
    adc #$00
    sta $0B
    inc $0136,x
    rts
dat_E3AE:
    .byte $02,$00,$06,$04,$00,$02,$06,$00
dat_E3B6:
    .byte $00,$00,$50,$A0,$D0,$D0,$A0,$50
dat_E3BE:
    .byte $40,$C0,$FF,$FF,$C0,$40,$00,$00

sub_E3C6:
    pha
    and #$07
    cmp #$04
    lda $0420,x
    and #$BF
    bcc loc_E3D4
    ora #$40
loc_E3D4:
    sta $0420,x
    pla
    tay
    lda dat_E3E0,y
    tay
    jmp sub_D351
dat_E3E0:
    .byte $11,$12,$13,$14,$15,$14,$13,$12,$16,$17,$18,$19,$1A,$19,$18,$17
    .byte $2C,$2D,$2E,$2F,$30,$2F,$2E,$2D,$09,$0A,$0B,$0C,$0D,$0C,$0B,$0A
loc_E400:
    rts

sub_E401:
    ldx $0400
    lda $0460
    cmp dat_E53E,x
    bne loc_E400
    lda $0480
    bne loc_E400
    lda $0400
    cmp #$13
    bne sub_E420
    lda $B3
    beq loc_E400
    ldy #$05
    bne loc_E42B

sub_E420:
    ldy #$04
loc_E422:
    lda $0420,y
    bpl loc_E42B
    dey
    bne loc_E422
    rts
loc_E42B:
    lda $0420
    and #$40
    pha
    sta $0440,y
    ora #$80
    sta $0420,y
    ldx $0400
    lda dat_E55E,x
    sta $0400,y
    tax
    cpx #$22
    bne loc_E459
    clc
    lda #$2A
    adc $1E
    tax
    inc $1E
    lda $1E
    cmp #$03
    bcc loc_E459
    lda #$00
    sta $1E
loc_E459:
    lda dat_E55E,x
    pha
    and #$7F
    sta $01
    pla
    lsr a
    sta $00
    pla
    eor $00
    and #$40
    beq loc_E480
    sec
    lda $04C0
    sbc $01
    sta $04C0,y
    lda $04E0
    sbc #$00
    sta $04E0,y
    jmp loc_E491
loc_E480:
    clc
    lda $04C0
    adc $01
    sta $04C0,y
    lda $04E0
    adc #$00
    sta $04E0,y
loc_E491:
    ldx $0400,y
    cpx #$21
    beq loc_E4AC
    cpx #$24
    bne loc_E4C5
    lda $0420,y
    eor #$40
    sta $0420,y
    lda $0440,y
    eor #$40
    sta $0440,y
loc_E4AC:
    clc
    lda #$2A
    adc $1E
    cpx #$24
    bne loc_E4B8
    clc
    adc #$03
loc_E4B8:
    tax
    inc $1E
    lda $1E
    cmp #$03
    bcc loc_E4C5
    lda #$00
    sta $1E
loc_E4C5:
    lda dat_E56B,x
    php
    and #$7F
    sta $01
    plp
    bpl loc_E4E9
    sec
    lda $0520
    sbc $01
    bcs loc_E4DB
    sbc #$0F
    clc
loc_E4DB:
    sta $0520,y
    lda $0540
    sbc #$00
    sta $0540,y
    jmp sub_E503
loc_E4E9:
    clc
    lda $0520
    adc $01
    bcs loc_E4F5
    cmp #$F0
    bcc loc_E4F8
loc_E4F5:
    adc #$10
    sec
loc_E4F8:
    sta $0520,y
    lda $0540
    adc #$00
    sta $0540,y

sub_E503:
    ldx $0400,y
    lda dat_E58B,x
    sta $0560,y
    lda dat_E59A,x
    sta $0580,y
    lda dat_E5A9,x
    sta $05A0,y
    lda dat_E5B8,x
    sta $05C0,y
    lda dat_E5C7,x
    sta $05E0,y
    lda #$00
    sta $0640,y
    sta $04A0,y
    sta $0500,y
    sta $0460,y
    sta $0480,y
    lda dat_E57B,x
    beq loc_E53D
    jsr queue_sound
loc_E53D:
    rts
dat_E53E:
    .byte $FF,$FF,$FF,$04,$03,$03,$02,$02,$03,$04,$FF,$FF,$04,$FF,$FF,$FF
    .byte $FF,$01,$01,$00,$02,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
dat_E55E:
    .byte $FF,$FF,$FF,$21,$20,$25,$23,$23,$26,$22,$FF,$FF,$24
dat_E56B:
    .byte $2C,$FF,$FF,$FF,$28,$27,$2A,$29,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
dat_E57B:
    .byte $FF,$FF,$FF,$0E,$08,$86,$0E,$89,$0E,$10,$08,$0A,$8B,$86,$83,$89
dat_E58B:
    .byte $87,$89,$92,$04,$07,$88,$00,$04,$83,$04,$89,$86,$8C,$03,$00
dat_E59A:
    .byte $06,$16,$14,$14,$16,$14,$16,$16,$14,$14,$16,$13,$00,$00,$1D
dat_E5A9:
    .byte $1E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
dat_E5B8:
    .byte $00,$00,$04,$02,$00,$04,$02,$04,$04,$02,$02,$00,$00,$00,$00
dat_E5C7:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$02,$04,$00,$00,$04,$00,$00,$FE,$00,$00,$00,$00,$00
    .byte $02,$01,$01,$02,$01,$02,$02,$02,$02,$02,$02,$00,$00,$00,$00

sub_E5F6:
    ldx #$01
loc_E5F8:
    stx $4A
    lda $0420,x
    bpl loc_E619
    ldy $0400,x
    cpy #$20
    bcc loc_E619
    lda loc_ED04+16,y
    sta $08
    lda dat_ED34,y
    sta $09
    lda #$E6
    pha
    lda #$18
    pha
    jmp ($08)
loc_E619:
    ldx $4A
    inx
    cpx #$0B
    bne loc_E5F8
    rts
loc_E621:
    lda $B2
    lsr a
    tay
    lda $0640,x
    beq loc_E63B
    cpy #$05
    beq loc_E633
    cmp dat_E767,y
    bcs loc_E638
loc_E633:
    lda $0440,x
    bmi loc_E63B
loc_E638:
    lsr $0420,x
loc_E63B:
    ldy $0400,x
    lda dat_E731,y
    tay
    clc
    lda $0560,x
    adc dat_E75B,y
    sta $0560,x
    lda $0580,x
    adc dat_E75E,y
    sta $0580,x
    clc
    lda $05A0,x
    adc dat_E761,y
    sta $05A0,x
    lda $05C0,x
    adc dat_E764,y
    sta $05C0,x
    inc $0640,x
loc_E66B:
    jsr sub_DEBF
    lda $04C0,x
    and #$F0
    sta $08
    lda $04E0,x
    sta $09
    lda $0520,x
    and #$F0
    sta $0A
    lda $0540,x
    sta $0B
    lda #$00
    sta $00
    jsr sub_DC56
    lda $00
    bne loc_E692
    rts
loc_E692:
    sty $01
    lda area
    and #$FC
    asl a
    sta $02
    lda $07C0,y
    and #$07
    ora $02
    tax
    lda dat_E76C,x
    beq loc_E6C9
    cmp stage_in_planet
    beq loc_E6C9
    tya
    pha
    ldx $4A
    stx $02
    lda #$2D
    jsr sub_D63C
    pla
    tay
    ldx $4A
    clc
    lda $05E0,x
    adc $07E0,y
    cmp #$02
    bcs loc_E6CA
    sta $07E0,y
loc_E6C9:
    rts
loc_E6CA:
    lda #$00
    sta $07E0,y
    lda $07C0,y
    and #$7F
    sta $07C0,y
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    sty $00
    lda stage_in_planet
    asl a
    asl a
    asl a
    asl a
    asl a
    ora $00
    tax
    lda $987E,x
    beq loc_E736
    tax
    cmp #$02
    bne loc_E6FA
    lda $B2
    cmp #$08
    bcs loc_E736
loc_E6FA:
    lda dat_E793,x
    sta $00
    ldx #$07
    lda $0420,x
    bpl loc_E70C
    inx
    lda $0420,x
    bmi loc_E736
loc_E70C:
    lda $00
    sta $0400,x
    lda #$00
    sta $0440,x
    jsr sub_EDF0
    lda #$88
    sta $0420,x
    lda $08
    ora #$08
    sta $04C0,x
    lda $09
    sta $04E0,x
    lda $0A
    ora #$08
    sta $0520,x
dat_E731:
    lda $0B
    sta $0540,x
loc_E736:
    jsr sub_ED8F
    jsr select_game_banks
    lda #$89
    sta $02
    lda #$03
    sta $01
    lda #$00
    sta $03
    jsr b13_sub_AD9A
    lda #$2A
    jsr queue_sound
    rts
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$02
dat_E75B:
    .byte $40,$00,$00
dat_E75E:
    .byte $00,$00,$00
dat_E761:
    .byte $00,$40,$C0
dat_E764:
    .byte $00,$00,$FF
dat_E767:
    .byte $08,$0C,$10,$14,$1E
dat_E76C:
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$FF,$FF,$FF,$FF
    .byte $FF,$03,$00,$00,$00,$00,$00
dat_E793:
    .byte $00,$30,$30,$31,$32,$BD,$60,$04,$C9,$02,$D0,$05,$A9,$03,$9D,$60
    .byte $04,$C9,$05,$D0,$05,$A9,$03,$9D,$60,$04,$60
loc_E7AE:
    lda $B2
    lsr a
    tay
    lda $0640,x
    beq loc_E7C4
    cpy #$05
    beq loc_E7C4
    cmp dat_E767,y
    bcc loc_E7C4
    lsr $0420,x
    rts
loc_E7C4:
    lda $0460,x
    cmp #$03
    bne loc_E7D0
    lda #$00
    sta $0480,x
loc_E7D0:
    ldy $0400,x
    lda $0640,x
    pha
    cmp loc_E83A+14,y
    bne loc_E7E4
    lda $0420,x
    eor #$40
    sta $0420,x
loc_E7E4:
    cpy #$23
    bne loc_E7F6
    pla
    pha
    cmp #$2D
    bne loc_E7F6
    lda $0420,x
    eor #$40
    sta $0420,x
loc_E7F6:
    lda loc_E83A+5,y
    sta $00
    lda $E836,y
    tay
    pla
loc_E800:
    cmp dat_E871,y
    bcc loc_E80A
    iny
    cpy $00
    bne loc_E800
loc_E80A:
    lda $0640,x
    beq loc_E81A
    pha
    lda $0440,x
    bpl loc_E851
    pla
    cmp #$FF
    beq loc_E81D
loc_E81A:
    inc $0640,x
loc_E81D:
    clc
    lda $0560,x
    adc dat_E881,y
    sta $0560,x
    lda $0580,x
    adc dat_E891,y
    sta $0580,x
    bpl loc_E83A
    lda #$00
    sta $0560,x
    sta $0580,x
loc_E83A:
    clc
    lda $05A0,x
    adc dat_E8A1,y
    sta $05A0,x
    lda $05C0,x
    adc dat_E8B1,y
    sta $05C0,x
    jmp loc_E66B
    .byte $60
loc_E851:
    pla
    lsr $0420,x
    rts
    .byte $00,$FF,$FF,$0A,$FF,$05,$0A,$05,$00,$04,$FF,$FF,$0F,$FF,$09,$0F
    .byte $09,$04,$1B,$FF,$FF,$0F,$FF,$1B,$0F,$1B,$1B
dat_E871:
    .byte $0D,$1B,$23,$25,$FF,$0D,$1B,$23,$25,$FF,$0F,$18,$22,$26,$2D,$FF
dat_E881:
    .byte $0C,$B4,$CC,$00,$CD,$0C,$B4,$CC,$00,$CD,$C0,$40,$33,$CD,$CD,$80
dat_E891:
    .byte $00,$FF,$01,$FC,$FF,$00,$FF,$01,$FC,$FF,$FF,$00,$00,$FF,$FF,$00
dat_E8A1:
    .byte $E7,$80,$00,$00,$33,$19,$80,$00,$00,$CD,$19,$00,$5A,$CD,$34,$80
dat_E8B1:
    .byte $FF,$FF,$02,$00,$00,$00,$00,$FE,$00,$FF,$00,$00,$FF,$FE,$FF,$FF
    .byte $AD,$00,$04,$C9,$13,$D0,$59,$AD,$60,$04,$C9,$06,$B0,$52,$9D,$60
    .byte $04,$A8,$A9,$00,$9D,$80,$04
loc_E8D8:
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda dat_E925,y
    php
    and #$7F
    sta $0B
    plp
    bpl loc_E8F6
    sec
    jsr sub_E0D2
    jmp loc_E8FA
loc_E8F6:
    clc
    jsr sub_E0AF
loc_E8FA:
    lda #$00
    sta $00
    lda $0420
    and #$40
    beq loc_E90A
    tya
    clc
    adc #$07
    tay
loc_E90A:
    lda dat_E92C,y
    bpl loc_E911
    dec $00
loc_E911:
    clc
    adc $04C0
    sta $04C0,x
    lda $04E0
    adc $00
    sta $04E0,x
    rts
    .byte $5E,$20,$04,$60
dat_E925:
    .byte $09,$97,$9C,$9C,$8F,$02,$88
dat_E92C:
    .byte $08,$09,$01,$01,$F0,$EC,$F4,$F8,$F7,$FF,$FF,$10,$14,$0C
loc_E93A:
    lda $0460,x
    cmp #$03
    bcc loc_E98C
    bne loc_E946
    inc $0460,x
loc_E946:
    lda $0460,x
    cmp #$09
    bcs loc_E98C
    cmp #$08
    bne loc_E956
    lda #$04
    sta $0460,x
loc_E956:
    lda $0640,x
    cmp #$60
    bcc loc_E971
    bne loc_E974
    lda #$80
    sta $0420
    lda #$FF
    sta $05A0
    sta $05C0
    lda #$18
    jsr queue_sound
loc_E971:
    inc $0640,x
loc_E974:
    lda $0460
    cmp #$07
    beq loc_E987
    lda $0420
    bpl loc_E98C
    lda $0400
    cmp #$0F
    beq loc_E98C
loc_E987:
    lda #$09
    sta $0460,x
loc_E98C:
    lda #$80
    sta $0420,x
    lda frame_counter
    and #$03
    bne loc_E99C
    lda #$A0
    sta $0420,x
loc_E99C:
    rts
loc_E99D:
    ldy #$06
    jmp loc_E8D8
    .byte $60,$AD,$E8,$03,$9D,$C0,$04,$AD,$EE,$03,$9D,$E0,$04,$AD,$F4,$03
    .byte $9D,$20,$05,$AD,$FA,$03,$9D,$40,$05,$A0,$00,$B9,$E9,$03,$99,$E8
    .byte $03,$B9,$EF,$03,$99,$EE,$03,$B9,$F5,$03,$99,$F4,$03,$B9,$FB,$03
    .byte $99,$FA,$03,$C8,$C0,$06,$D0,$E3

; (not executed during recorded play)
sub_E9DA:
    lda $0520
    sta $03F9
    lda $0540
    sta $03FF
    lda $0420
    and #$40
    bne loc_E9FF
    sec
    lda $04C0
    sbc #$10
    sta $03ED
    lda $04E0
    sbc #$00
    sta $03F3
    rts
loc_E9FF:
    clc
    lda $04C0
    adc #$10
    sta $03ED
    lda $04E0
    adc #$00
    sta $03F3
    rts
loc_EA11:
    jsr sub_EA93
    bcs loc_EA17
    rts
loc_EA17:
    lda $B2
    cmp #$0A
    bcs loc_EA2E
    inc $B2
    lda $B6
    ora #$08
    sta $B6
    lda $B2
    and #$01
    bne loc_EA2E
    jmp loc_EAD5
loc_EA2E:
    lda #$29
    jsr queue_sound
    rts
loc_EA34:
    jsr sub_EA93
    bcs loc_EA3A
    rts
loc_EA3A:
    lda #$29
    jsr queue_sound
    lda $B3
    bne loc_EA4B
    lda $B6
    ora #$10
    sta $B6
    inc $B3
loc_EA4B:
    rts
    .byte $20,$93,$EA,$B0,$01,$60,$A9,$29,$20,$A1,$C1,$A5,$B4,$D0,$37,$A5
    .byte $B6,$09,$20,$85,$B6,$E6,$B4

; (not executed during recorded play)
sub_EA63:
    jsr sub_E9DA
    ldy #$05
loc_EA68:
    lda $03E8,y
    sta $03E7,y
    lda $03EE,y
    sta $03ED,y
    lda $03F4,y
    sta $03F3,y
    lda $03FA,y
    sta $03F9,y
    dey
    bne loc_EA68
    lda #$80
    sta $0426
    lda #$2F
    sta $0406
    lda #$02
    sta $05E6
    rts

sub_EA93:
    lda $0420,x
    and #$08
    beq loc_EAA4
    lda $0420,x
    and #$F7
    sta $0420,x
    clc
    rts
loc_EAA4:
    lda $0440,x
    bpl loc_EAD0
    sec
    lda $0620,x
    sbc $0620
    bcs loc_EAB6
    eor #$FF
    adc #$01
loc_EAB6:
    cmp #$14
    bcs loc_EAD3
    sec
    lda $0600,x
    sbc $0600
    bcs loc_EAC7
    eor #$FF
    adc #$01
loc_EAC7:
    cmp #$0C
    bcs loc_EAD3
    lsr $0420,x
    sec
    rts
loc_EAD0:
    lsr $0420,x
loc_EAD3:
    clc
    rts
loc_EAD5:
    lda $4A
    sta $84
    lda #$3F
    sta $83
    ldy $84
    lda $0400
    sta $0400,y
    lda $0460
    sta $0460,y
    lda $0480
    sta $0480,y
    ldx #$00
    jsr sub_D664
    lda #$34
    jsr queue_sound
    inc $2B
loc_EAFD:
    ldx $84
    lda $83
    sta $00
    and #$20
    beq loc_EB0E
    sec
    lda #$20
    sbc $00
    sta $00
loc_EB0E:
    lda $00
    and #$1F
    lsr a
    php
    lsr a
    sta $01
    plp
    bcc loc_EB2A
    lda $04C0
    sbc $01
    sta $04C0,x
    lda $04E0
    sbc #$00
    jmp loc_EB37
loc_EB2A:
    lda $04C0
    adc $01
    sta $04C0,x
    lda $04E0
    adc #$00
loc_EB37:
    sta $04E0,x
    jsr sub_CA07
    jsr b12_sub_9182
    lda #$00
    sta $5D
    sta $5E
    jsr sub_C177
    jsr b13_sub_BA59
    jsr b12_sub_8237
    jsr sub_C08A
    jsr sub_C06C
    dec $83
    bne loc_EAFD
    dec $2B
    ldx $84
    stx $4A
    lda #$00
    sta $0420,x
    rts
loc_EB65:
    lda $0429
    and #$08
    beq loc_EB92
    dec $05E9
    bne loc_EB91
    lda #$40
    sta $05E9
    sta $B7
    lda #$01
    sta $B9
    lda #$00
    sta $B8
    sta $BA
    lda #$80
    sta $0429
    lda #$19
    jsr queue_sound
    lda #$32
    jsr queue_sound
loc_EB91:
    rts
loc_EB92:
    jsr sub_EA93
    lda #$80
    sta $0429
    bcc loc_EBE1
    lda $0649
    bpl loc_EBA9
    lda $0460
    cmp #$04
    bcc loc_EC17
    rts
loc_EBA9:
    lda #$19
    jsr sub_DABB
    lda #$18
    jsr queue_sound
    lda #$F0
    jsr queue_sound
    lda #$00
    sta $5B
    sta $0426
    lda $04C9
    sta $04C0
    lda $04E9
    sta $04E0
    lda $0529
    sta $0520
    lda $0549
    sta $0540
    lda #$FF
    sta $0649
    lda #$01
    sta $85
    rts
loc_EBE1:
    dec $05E9
    bne loc_EBFE
    lda #$40
    sta $05E9
    dec $0649
    bne loc_EBFE
    lda #$00
    sta $0649
    sta $7D
    lda #$04
    sta $B6
    ldx #$09
    rts
loc_EBFE:
    lda frame_counter
    and #$0F
    bne loc_EC17
    ldy #$00
    lda frame_counter
    and #$10
    bne loc_EC0F
    ldy $0649
loc_EC0F:
    sty $7D
    lda $B6
    ora #$04
    sta $B6
loc_EC17:
    lda $0469
    cmp #$09
    bcs loc_EC27
    cmp #$08
    bne loc_EC27
    lda #$04
    sta $0469
loc_EC27:
    rts
loc_EC28:
    lda #$00
    sta $044A
    lda $0429
    and #$A0
    sta $00
    lda frame_counter
    and #$08
    bne loc_EC40
    lda $00
    ora #$20
    sta $00
loc_EC40:
    lda $00
    sta $042A
    clc
    lda $18
    adc #$84
    sta $04CA
    lda $19
    adc #$00
    sta $04EA
    lda $1A
    sta $052A
    lda $1B
    sta $054A
    ldx #$0A
    clc
    lda #$60
    sta $0B
    jsr sub_E0AF
    rts
loc_EC69:
    jsr sub_EA93
    bcs loc_EC8D
    lda $0640,x
    bne loc_EC7B
    lda $05C0,x
    bmi loc_EC7C
    jsr sub_DEBF
loc_EC7B:
    rts
loc_EC7C:
    lda #$04
    sta $2F
    sta $30
    jsr sub_DF2F
    lda $06
    beq loc_EC7B
    inc $0640,x
    rts
loc_EC8D:
    lda #$29
    jsr queue_sound
    ldy #$01
    lda $0400,x
    cmp #$39
    beq loc_ECA1
    cmp #$3A
    bne loc_ECB4
    ldy #$04
loc_ECA1:
    tya
    clc
    adc $B1
    cmp #$0B
    bcc loc_ECAB
    lda #$0A
loc_ECAB:
    sta $B1
    lda $B6
    ora #$02
    sta $B6
    rts
loc_ECB4:
    lda $B6
    ora #$40
    sta $B6
    inc lives
    lda lives
    cmp #$0A
    bcc loc_ECC6
    lda #$09
    sta lives
loc_ECC6:
    rts
loc_ECC7:
    lda $0420,x
    pha
    jsr sub_EA93
    pla
    sta $0420,x
    bcs loc_ED04
    lda frame_counter
    and #$0F
    bne loc_ECF0
    jsr sub_E0FB
    tay
    and #$04
    asl a
    asl a
    asl a
    asl a
    ora #$80
    sta $0420,x
    lda dat_ED2C,y
    tay
    jsr sub_D351
loc_ECF0:
    lda $0400,x
    cmp #$3B
    bne loc_ECFD
    lda frame_counter
    and #$01
    bne loc_ED03
loc_ECFD:
    jsr sub_F73D
    jsr sub_DEBF
loc_ED03:
    rts
loc_ED04:
    lsr $0420,x
    lda #$31
    jsr queue_sound
    lda $B6
    ora #$04
    sta $B6
    clc
    lda $0640,x
    adc $7D
    sta $7D
    cmp #$0A
    bcs sub_ED1F
    rts

sub_ED1F:
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9198
    jmp select_game_banks
dat_ED2C:
    .byte $16,$17,$18,$19,$1A,$19,$18,$17
dat_ED34:
    .byte $AE,$21,$21,$AE,$21,$AE,$AE,$21,$21,$21,$C1,$3A,$9D,$A2,$A2,$A3
    .byte $11,$34,$4C,$65,$65,$65,$28,$28,$28,$69,$69,$C7,$C7,$C7,$C7,$69
    .byte $E7,$E6,$E6,$E7,$E6,$E7,$E7,$E6,$E6,$E6,$E8,$E9,$E9,$E9,$E9,$E9
    .byte $EA,$EA,$EA,$EB,$EB,$EB,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC

sub_ED74:
    lda $0780,y
    pha
    and #$F0
    sta $08
    pla
    and #$0F
    sta $09
    lda $07A0,y
    pha
    and #$F0
    sta $0A
    pla
    and #$0F
    sta $0B
    rts

sub_ED8F:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_DDA5
    ldx $68
    lda #$00
    sta $0C
    lda #$83
    sta $0D
loc_EDA3:
    lda ($0C),y
    sta $D9,x
    inx
    dec $0D
    bmi loc_EDA3
    stx $68
    lda #$00
    sta $00

sub_EDB2:
    lda $08
    and #$F0
    lsr a
    lsr a
    lsr a
    sta $0C
    lda #$08
    sta $0D
    lda $0A
    and #$F0
    asl a
    rol $0D
    asl a
    rol $0D
    ora $0C
    sta $0C
    lda $1C
    bne loc_EDDB
    lda $0B
    beq loc_EDDB
    lda $0D
    ora #$08
    sta $0D
loc_EDDB:
    txa
    pha
    ldx $68
    lda $0C
    sta $D9,x
    inc $68
    lda $0D
    ora $00
    sta $DA,x
    inc $68
    pla
    tax
    rts

sub_EDF0:
    sta $0460,x
    lda #$00
    sta $0480,x
    rts
loc_EDF9:
    lda $0640,x
    beq loc_EDFF
    rts
loc_EDFF:
    lda planet
    cmp #$03
    bcs loc_EE2B
    ldy #$00
    lda stage_step
    cmp #$0D
    beq loc_EE0F
    ldy #$03
loc_EE0F:
    sty $03
    lda dat_EE23,y
    beq loc_EE1F
    tay
    jsr sub_DE93
    ldy $03
    iny
    bne loc_EE0F
loc_EE1F:
    inc $0640,x
    rts
dat_EE23:
    .byte $52,$4A,$00,$A7,$00,$9D,$7B,$00
loc_EE2B:
    bne loc_EE2E
    rts
loc_EE2E:
    ldy #$05
    bne loc_EE0F
    rts
loc_EE33:
    inc $6A
    ldy stage_step
    lda dat_EEDA,y
    bne loc_EE45
loc_EE3C:
    jsr sub_ED1F
    ldx $4A
    lsr $0420,x
    rts
loc_EE45:
    cmp #$40
    bcc loc_EE51
    tay
    jsr sub_DE93
    lsr $0420,x
    rts
loc_EE51:
    cmp #$04
    bcs loc_EE81
    asl a
    asl a
    tax
    ldy #$01
loc_EE5A:
    lda #$30
    sta $0407,y
    lda #$88
    sta $0427,y
    lda #$00
    sta $04E7,y
    sta $0547,y
    lda dat_EEF6,x
    sta $04C7,y
    inx
    lda dat_EEF6,x
    sta $0527,y
    inx
    dey
    bpl loc_EE5A
    ldx $4A
    bne loc_EE3C
loc_EE81:
    bne loc_EEA9
    lda #$00
    sta $09
    sta $0B
    lda #$88
    sta $08
    lda #$B8
    sta $0A
    lda #$02
    sta $03
loc_EE95:
    ldy #$82
    jsr sub_DE67
    sec
    lda $0A
    sbc #$28
    sta $0A
    dec $03
    bpl loc_EE95
    lsr $0420,x
    rts
loc_EEA9:
    lda #$10
    sta $04C0,x
    lda #$80
    sta $0520,x
    ldy #$8C
    jsr sub_DE93
    lda #$70
    sta $04C0,x
    lda #$38
    sta $0520,x
    ldy #$8E
    jsr sub_DE93
    jsr sub_ED1F
    lda #$20
    sta $0529
    lda #$B0
    sta $04C9
    ldx $4A
    lsr $0420,x
    rts
dat_EEDA:
    .byte $FF,$FF,$00,$FF,$C4,$FF,$FF,$01,$FF,$00,$FF,$7A,$FF,$FF,$02,$FF
    .byte $05,$FF,$67,$FF,$FF,$FF,$04,$FF,$72,$FF,$FF,$FF
dat_EEF6:
    .byte $7B,$FF,$03,$FF,$60,$50,$98,$78,$38,$50,$B0,$60,$38,$58,$90,$48
    .byte $DE,$16,$01,$D0,$03,$4C,$81,$AD,$4C,$12,$AD

sub_EF11:
    lda #$00
    sta $0156,x
    lda $0440,x
    bpl loc_EF55
    lda $0620,x
    cmp #$30
    bcc loc_EF55
    sec
    lda $0520
    sbc $0520,x
    lda $0540
    sbc $0540,x
    bcs loc_EF55
    cmp #$FF
    bne loc_EF55
    jsr sub_E1FB
    ldy $0B
    bne loc_EF55
    ldy $0A
    cpy $00
    bcs loc_EF55
    lda $01
    sta $0156,x
    lda $08
    sta $0166,x
    ldy #$01
    lda $05C0,x
    bmi loc_EF56
    sty $5D
loc_EF55:
    rts
loc_EF56:
    sty $5E
    rts
loc_EF59:
    lda #$00
    sta $00
    lda #$21
    sta $01
    jsr sub_EFA6
    lda #$21
    jsr sub_F049
    jmp loc_EF8F
    .byte $A9,$04,$85,$00,$A9,$21,$85,$01,$20,$A6,$EF,$A9,$21,$20,$57,$F0
    .byte $4C,$8F,$EF
loc_EF7F:
    lda #$04
    sta $00
    lda #$32
    sta $01
    jsr sub_EFA6
    lda #$32
    jsr sub_F057
loc_EF8F:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF11
    jsr sub_DEF6
    lda $05E0,x
    bpl loc_EFA5
    jmp $AD81                   ; target in a switchable bank
loc_EFA5:
    rts

sub_EFA6:
    lda $0420,x
    and #$08
    beq loc_EFBC
    lda #$83
    sta $0420,x
    lda $00
    sta $0640,x
    lda $01
    sta $0106,x
loc_EFBC:
    rts

sub_EFBD:
    lda $04C0
    sta $0A
    lda $04E0
    sta $0B
    lda $B0
    and #$07
    tay
    lda dat_F00A,y
    pha
    lda $B0
    and #$03
    tay
    pla
    eor $0420
    and #$40
    beq loc_EFEB
loc_EFDD:
    sec
    lda $0A
    sbc dat_F006,y
    pha
    lda $0B
    sbc #$00
    bcs loc_F000
    pla
loc_EFEB:
    clc
    lda $0A
    adc dat_F006,y
    pha
    lda $0B
    adc #$00
    cmp $42
    bcc loc_F000
    beq loc_F000
    pla
    jmp loc_EFDD
loc_F000:
    sta $0B
    pla
    sta $0A
    rts
dat_F006:
    .byte $18,$30,$40,$30
dat_F00A:
    .byte $00,$00,$00,$00,$00,$40,$40,$40
loc_F012:
    lda $0460,x
    cmp #$04
    bcc loc_F01E
    lda #$00
    sta $0480,x
loc_F01E:
    lda $0520,x
    cmp #$A0
    bcc loc_F035
    lsr $0420,x
    rts
    .byte $BD,$C0,$05,$C9,$FE,$D0,$05,$A9,$80,$9D,$A0,$05
loc_F035:
    jsr sub_E2CF
    bcs loc_F045
    lda $0420,x
    and #$F7
    sta $0420,x
    jmp sub_DEF6
loc_F045:
    lsr $0420,x
    rts

sub_F049:
    sta $00
    dec $0106,x
    bne loc_F06D
    ldy $0640,x
    iny
    jmp loc_F062

sub_F057:
    sta $00
    dec $0106,x
    bne loc_F06D
    ldy $0640,x
    dey
loc_F062:
    tya
    and #$07
    sta $0640,x
    lda $00
    sta $0106,x
loc_F06D:
    lda $0640,x
    tay
    and #$04
    asl a
    asl a
    asl a
    asl a
    ora #$83
    sta $0420,x
    lda dat_F084,y
    tay
    jsr sub_D351
    rts
dat_F084:
    .byte $16,$17,$18,$19,$1A,$19,$18,$17,$BD,$20,$04,$29,$08,$F0,$0B,$A9
    .byte $A0,$9D,$20,$04,$A9,$A0,$9D,$06,$01,$60,$A5,$4D,$C9,$0A,$B0,$29
    .byte $DE,$06,$01,$D0,$23,$A9,$A0,$9D,$06,$01,$A9,$28,$85,$0A,$A9,$02
    .byte $85,$0B,$A9,$A0,$85,$08,$A9,$01,$85,$09,$A0,$7E,$20,$67,$DE,$B0
    .byte $07,$A4,$00,$A9,$90,$99,$16,$01,$60,$A0,$00,$20,$DB,$F0,$A0,$03
    .byte $20,$DB,$F0,$5E,$20,$04,$60,$A9,$00,$85,$09,$A9,$30,$85,$08,$B9
    .byte $F5,$F0,$85,$0B,$B9,$F6,$F0,$85,$0A,$B9,$F7,$F0,$A8,$20,$67,$DE
    .byte $60,$02,$60,$72,$01,$F0,$76
loc_F0FB:
    lda $05E0,x
    bpl loc_F10D
    lda #$01
loc_F102:
    pha
    jsr sub_E0E8
    ldx $4A
    pla
    jsr sub_E374
    rts
loc_F10D:
    lda $0420,x
    and #$08
    beq loc_F16C
    inc $0106,x
    lda $0106,x
    cmp #$40
    bne loc_F13E
    lda $0420,x
    and #$D0
    ora #$13
    sta $0420,x
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$B4
    sta $0106,x
    jsr sub_F2C2
    lda #$01
    inc $0460,x
    rts
loc_F13E:
    ldy #$60
    lda $0106,x
    pha
    and #$04
    bne loc_F14A
    ldy #$70
loc_F14A:
    sty $00
    lda $0440,x
    and #$EF
    ora $00
    sta $0440,x
    ldy #$00
    pla
    and #$01
    bne loc_F15F
    ldy #$20
loc_F15F:
    sty $00
    lda $0420,x
    and #$C8
    ora $00
    sta $0420,x
    rts
loc_F16C:
    lda #$07
    sta $2F
    lda #$13
    sta $30
    lda $0106,x
    beq loc_F17C
    dec $0106,x
loc_F17C:
    lda $0640,x
    bne loc_F1B7
    ldy #$04
    jsr sub_D351
    lda $0460,x
    cmp #$04
    bcc loc_F192
    lda #$01
    sta $0460,x
loc_F192:
    jsr sub_DF23
    lda $05
    bne loc_F1A0
    lda $06
    beq loc_F1A0
    jmp loc_F267
loc_F1A0:
    lda #$01
    sta $0640,x
    ldy #$00
loc_F1A7:
    lda dat_F2BB,y
    tay
    jsr sub_D351
    lda #$06
    jsr sub_EDF0
    jsr sub_E280
    rts
loc_F1B7:
    cmp #$02
    bcs loc_F1E2
    lda $05C0,x
    php
    jsr sub_DF23
    plp
    bpl loc_F1D7
    lda $06
    beq loc_F1D7
    lda #$00
    sta $0580,x
    sta $0560,x
    jsr sub_EDF0
    jmp loc_F267
loc_F1D7:
    lda #$00
    sta $0480,x
    lda #$0A
    sta $0116,x
    rts
loc_F1E2:
    bne loc_F1FC
    inc $0126,x
    lda $0126,x
    cmp #$10
    bcc loc_F1F3
    lda #$01
    sta $0640,x
loc_F1F3:
    jsr sub_DEF6
    lda #$00
    sta $0480,x
    rts
loc_F1FC:
    lda $0460,x
    cmp #$09
    bne loc_F239
    lda $0480,x
    bne loc_F239
    lda #$7A
    sta $0116,x
    lda $0420,x
    and #$40
    sta $02
    ldy #$95
    jsr sub_DE93
    bcs loc_F239
    ldx $00
    lda $0420,x
    ora $02
    sta $0420,x
    lda #$96
    sta $0116,x
    lda #$0F
    sta $0B
    clc
    jsr sub_E0AF
    ldy #$05
    jsr sub_D351
    ldx $4A
loc_F239:
    lda $0460,x
    beq loc_F242
    jsr sub_DEFC
    rts
loc_F242:
    sta $0480,x
    lda #$B4
    sta $0106,x
    lda $0116,x
    cmp #$01
    bne loc_F264
    ldy #$00
    jsr sub_D351
    lda #$FF
    sta $05C0,x
    sta $05A0,x
    jsr sub_DF23
    jmp loc_F267
loc_F264:
    jsr sub_DEFC
loc_F267:
    lda $0106,x
    bne loc_F278
    ldy #$00
    jsr sub_D351
    jsr sub_E280
    lda #$03
    bne loc_F27D
loc_F278:
    jsr sub_F2C2
    bcc loc_F2BA
loc_F27D:
    sta $0640,x
    tay
    lda dat_F2BE,y
    jsr sub_EDF0
    lda #$00
    sta $0126,x
    cpy #$01
    bcc loc_F2B2
    bne loc_F29A
    lda $B0
    and #$01
    tay
    jmp loc_F1A7
loc_F29A:
    cpy #$02
    bne loc_F2BA
    ldy $06
    lda $8975,y
    and #$01
    bne loc_F2B2
    lda $06
    cmp #$03
    beq loc_F2B2
    ldy #$02
    jmp loc_F1A7
loc_F2B2:
    lda #$00
    sta $0640,x
    jsr sub_E280
loc_F2BA:
    rts
dat_F2BB:
    .byte $02,$03,$00
dat_F2BE:
    .byte $01,$06,$06,$07

sub_F2C2:
    lda $0116,x
    beq loc_F2CC
    dec $0116,x
    bne loc_F2E0
loc_F2CC:
    lda #$3C
    sta $0116,x
    jsr sub_E0FB
    tay
    lda dat_F2E2,y
    bpl loc_F2DE
    lda $B0
    and #$01
loc_F2DE:
    sec
    rts
loc_F2E0:
    clc
    rts
dat_F2E2:
    .byte $00,$80,$00,$02,$00,$02,$00,$80,$60
loc_F2EB:
    dec $0116,x
    bne loc_F2F4
    lsr $0420,x
    rts
loc_F2F4:
    ldy #$00
    jsr sub_D351
    lda #$99
    sta $0560,x
    lda #$01
    sta $0580,x
    ldy #$07
    lda $04C0,x
    and #$F0
    sta $08
    lda $04E0,x
    sta $09
    lda $0520,x
    and #$F0
    sta $0A
    lda $0540,x
    sta $0B
loc_F31D:
    lda $09
    cmp dat_F3AC,y
    bne loc_F34D
    lda $08
    cmp dat_F3A4,y
    bne loc_F34D
    cpy #$03
    bne loc_F333
    lda $0A
    beq loc_F346
loc_F333:
    lda $0B
    cmp dat_F3BC,y
    bne loc_F34D
    sec
    lda $0A
    sbc dat_F3B4,y
    bcc loc_F34D
    cmp #$30
    bcs loc_F34D
loc_F346:
    jsr sub_F354
    lsr $0420,x
    rts
loc_F34D:
    dey
    bpl loc_F31D
    jsr sub_DEF6
    rts

sub_F354:
    lda dat_F3A4,y
    ora #$08
    sta $0A
    lda $04E0,x
    sta $0B
    lda dat_F3B4,y
    sta $08
    lda dat_F3BC,y
    sta $09
    ldy #$02
loc_F36C:
    sty $02
    lda dat_F398,y
    tay
    jsr sub_DE67
    bcs loc_F395
    ldx $00
    ldy $02
    lda dat_F39B,y
    sta $0580,x
    lda dat_F39E,y
    sta $05C0,x
    lda dat_F3A1,y
    sta $0420,x
    lda #$3C
    sta $0640,x
    dey
    bpl loc_F36C
loc_F395:
    ldx $4A
    rts
dat_F398:
    .byte $96,$97,$97
dat_F39B:
    .byte $00,$20,$20
dat_F39E:
    .byte $18,$00,$00
dat_F3A1:
    .byte $88,$88,$C8
dat_F3A4:
    .byte $90,$B0,$C0,$F0,$00,$20,$50,$70
dat_F3AC:
    .byte $00,$00,$00,$00,$01,$01,$01,$01
dat_F3B4:
    .byte $00,$80,$80,$D0,$40,$60,$10,$A0
dat_F3BC:
    .byte $01,$01,$00,$00,$01,$00,$01,$00
loc_F3C4:
    lda $0420,x
    and #$08
    beq loc_F3D6
    jsr sub_DFF3
    jsr sub_E034
    lda #$81
    sta $0420,x
loc_F3D6:
    dec $0640,x
    bne loc_F3DF
    lsr $0420,x
    rts
loc_F3DF:
    jsr sub_DEFC
    rts

sub_F3E3:
    jsr sub_DE93
    ldy $00
    txa
    sta $0640,y
    rts
loc_F3ED:
    lda $0420,x
    and #$08
    beq loc_F40E
    lda #$A0
    sta $0420,x
    lda #$20
    sta $0440,x
    lda #$F0
    sta $0106,x
    ldy #$99
    jsr sub_F3E3
    ldy #$9B
    jsr sub_F3E3
    rts
loc_F40E:
    lda $0106,x
    bne loc_F468
    dec $0116,x
    php
    ldy $0640,x
    bne loc_F44F
    lda $0116,x
    cmp #$1E
    bcc loc_F42A
    bne loc_F438
    lda #$01
    sta $0460,x
loc_F42A:
    cmp #$0F
    bne loc_F433
    lda #$00
    sta $0460,x
loc_F433:
    lda #$97
    sta $0420,x
loc_F438:
    plp
    bne loc_F464
    inc $0640,x
    ldy #$08
    jsr sub_D351
    lda #$2C
    sta $0116,x
    lda #$87
    sta $0420,x
    bne loc_F464
loc_F44F:
    plp
    bne loc_F464
    lda $0126,x
    and #$03
    tay
    lda dat_F525,y
    sta $0106,x
    lda #$A0
    sta $0420,x
    rts
loc_F464:
    jsr sub_DEF0
loc_F467:
    rts
loc_F468:
    dec $0106,x
    bne loc_F467
    clc
    lda $1A
    adc #$A8
    sta $0520,x
    lda $1B
    adc #$00
    sta $0540,x
    ldy $0126,x
    lda dat_F516,y
    sta $04C0,x
    sta $00
    lda $0136,x
    bne loc_F4D2
    lda dat_F529,y
    tay
    ldx $68
loc_F492:
    lda dat_C35C,y
    sta $D9,x
    inx
    iny
    tya
    and #$0F
    bne loc_F492
    stx $68
    lda $00
    pha
    sec
    lda $00
    sbc #$10
    sta $08
    lda #$00
    sta $09
    lda #$A0
    sta $0A
    lda #$01
    sta $0B
    lda #$80
    sta $00
    jsr sub_EDB2
    pla
    lsr a
    lsr a
    lsr a
    tax
    lda dat_F538,x
    ora $6E
    sta $6E
    lda dat_F539,x
    ora $6F
    sta $6F
    ldx $4A
loc_F4D2:
    ldy $0126,x
    iny
    cpy #$0F
    bne loc_F4E1
    lda #$01
    sta $0136,x
    ldy #$00
loc_F4E1:
    tya
    sta $0126,x
    lda #$87
    sta $0420,x
    ldy #$07
    jsr sub_D351
    lda #$4A
    sta $0116,x
    lda #$00
    sta $0640,x
    lda #$9A
    sta $02
    lda #$03
    sta $01
    lda #$00
    sta $03
    jsr b13_sub_AD9A
    clc
    lda #$30
    sta $0B
    jsr sub_E0AF
    lda #$23
    jsr queue_sound
    rts
dat_F516:
    .byte $50,$90,$E0,$30,$C0,$80,$10,$60,$F0,$70,$B0,$20,$A0,$40,$D0
dat_F525:
    .byte $F0,$96,$32,$96
dat_F529:
    .byte $00,$00,$00,$00,$00,$10,$00,$20,$20,$30,$30,$30,$30,$30,$30
dat_F538:
    .byte $80
dat_F539:
    .byte $00,$40,$00,$20,$00,$10,$00,$08,$00,$04,$00,$02,$00,$01,$00,$00
    .byte $80,$00,$40,$00,$20,$00,$10,$00,$08,$00,$04,$00,$02,$00,$01
loc_F558:
    lda #$38
    sta $08
    lda #$00
    sta $09
    jsr sub_F56E
    bcc loc_F56D
    jsr sub_DEFC
    lda #$87
    sta $0420,x
loc_F56D:
    rts

sub_F56E:
    ldy $0640,x
    lda $0420,y
    and #$20
    beq loc_F57F
    lda #$A0
    sta $0420,x
    clc
    rts
loc_F57F:
    clc
    lda $0520,y
    adc $08
    sta $0520,x
    lda $0540,y
    adc $09
    sta $0540,x
    lda $04C0,y
    sta $04C0,x
    sec
    rts
loc_F598:
    lda #$E4
    sta $08
    lda #$FF
    sta $09
    jsr sub_F56E
    bcs loc_F5A6
    rts
loc_F5A6:
    lda $0640,y
    bne loc_F5B2
    lda $0116,y
    cmp #$10
    bcs loc_F5B8
loc_F5B2:
    lda #$A0
    sta $0420,x
    rts
loc_F5B8:
    jsr sub_DEFC
    lda #$A7
    sta $0420,x
    lda $00
    and #$01
    bne loc_F5C7
    rts
loc_F5C7:
    ldy $0640,x
    lda #$01
    sta $0460,y
    lsr $0420,x
    lda $0640,x
    pha
loc_F5D6:
    jsr sub_CA07
    jsr sub_F60B
    pla
    pha
    tay
    lda $04C0,y
    sta $04C0
    lda $0520,y
    sbc #$20
    sta $0520
    lda $0620
    cmp #$A8
    bcs loc_F601
    jsr sub_F618
    lda $2B
    bpl loc_F5D6
    pla
    ldx #$10
    stx $4A
    rts
loc_F601:
    pla
    lda #$80
    sta $70
    ldx #$10
    stx $4A
    rts

; (not executed during recorded play)
sub_F60B:
    lda #$00
    sta $5D
    sta $5E
    jsr sub_C177
    jsr b13_sub_BA59
    rts

; (not executed during recorded play)
sub_F618:
    jsr sub_E401
    jsr sub_E5F6
    jsr sub_C08A
    jsr sub_C0AB
    jsr sub_C06C
    rts
loc_F628:
    lda area
    cmp #$0A
    bne sub_F65A
    ldy $0640,x
    cpy #$06
    beq loc_F659
    sec
    lda $1A
    sbc dat_F69C,y
    lda $1B
    sbc dat_F6A2,y
    bcc loc_F659
    lda $1A
    sta $0520,x
    lda $1B
    sta $0540,x
    inc $0540,x
    jsr sub_F65A
    bcs loc_F659
    ldx $4A
    inc $0640,x
loc_F659:
    rts

sub_F65A:
    lda #$00
    sta $04

sub_F65E:
    ldy #$05
loc_F660:
    lda $0430,y
    bpl loc_F667
    sec
    rts
loc_F667:
    dey
    bpl loc_F660
    lda #$01
    sta $02
    ldx #$05
loc_F670:
    stx $03
    ldy dat_F696,x
    jsr sub_DEAF
    ldx $03
    lda $02
    sta $0136,x
    clc
    adc #$09
    sta $02
    lda #$0A
    sta $0126,x
    lda $04
    sta $0650,x
    sta $0116,x
    dex
    bpl loc_F670
    clc
    rts
dat_F696:
    .byte $A0,$9F,$9F,$9F,$9F,$9E
dat_F69C:
    .byte $A0,$D0,$80,$50,$50,$60
dat_F6A2:
    .byte $00,$01,$03,$04,$06,$06
loc_F6A8:
    jsr sub_DEFC
    lda $00
    pha
    jsr sub_F6FC
    jsr sub_DEBF
    pla
    and #$02
    bne sub_F6BA
    rts

sub_F6BA:
    ldy #$10
loc_F6BC:
    lda $0420,y
    bpl loc_F6E7
    lda $0400,y
    cmp #$9F
    beq loc_F6CC
    cmp #$A0
    bne loc_F6E7
loc_F6CC:
    lda #$A1
    sta $0400,y
    lda #$00
    sta $0480,y
    sta $0460,y
loc_F6D9:
    lda $0440,y
    ora #$10
    sta $0440,y
    iny
    cpy #$16
    bne loc_F6D9
    rts
loc_F6E7:
    iny
    tya
    cpy #$15
    bne loc_F6BC
    .byte $20,$E8,$E0,$A0,$15,$D0,$D8
dat_F6F4:
    .byte $09,$0A,$0B,$0C,$0D,$0C,$0B,$0A

sub_F6FC:
    dec $0116,x
    bne loc_F70C
    jsr sub_E0FB
    sta $0106,x
    lda #$1E
    sta $0116,x
loc_F70C:
    dec $0126,x
    bne sub_F73D
    lda #$12
    sta $0126,x
    sec
    lda $0640,x
    tay
    sbc $0106,x
    beq loc_F732
    and #$04
    beq loc_F72D
    iny
    cpy #$08
    bne loc_F732
    ldy #$00
    beq loc_F732
loc_F72D:
    dey
    bpl loc_F732
    ldy #$07
loc_F732:
    jsr sub_F772
    lda $0440,x
    and #$DF
    sta $0440,x

sub_F73D:
    lda $04E0,x
    bne loc_F758
    lda $0420,x
    and #$40
    beq loc_F758
    lda $04C0,x
    cmp #$10
    bcs loc_F758
    lda #$00
    sta $0560,x
    sta $0580,x
loc_F758:
    lda $05C0,x
    bmi loc_F771
    lda $0540,x
    bne loc_F771
    lda $0520,x
    cmp #$10
    bcs loc_F771
    lda #$00
    sta $05C0,x
    sta $05A0,x
loc_F771:
    rts

sub_F772:
    tya
    sta $0640,x
    and #$04
    asl a
    asl a
    asl a
    asl a
    pha
    ora #$83
    sta $0420,x
    pla
    ora #$A0
    sta $0440,x
    lda dat_F6F4,y
    tay
    jsr sub_D351
    rts
loc_F790:
    jsr sub_F73D
    jsr sub_DEF6
    lda $00
    and #$02
    beq loc_F7A7
    jsr sub_F6BA
    ldx $4A
    lda $0420,x
    bmi loc_F7A7
    rts
loc_F7A7:
    dec $0126,x
    bne loc_F7C3
    lda #$09
    sta $0126,x
    ldy $0106,x
    lda $0641,x
    sta $0106,x
    lda dat_F7C4,y
    sta $0460,x
    jsr sub_F772
loc_F7C3:
    rts
dat_F7C4:
    .byte $00,$01,$02,$03,$04,$03,$02,$01
loc_F7CC:
    lda #$80
    sta $0440,x
    rts
loc_F7D2:
    sec
    lda #$C2
    sbc $38
    sta $0520,x
    lda #$01
    sbc #$00
    sta $0540,x
    lda $05E0,x
    beq loc_F828
    jsr sub_DEFC
    lda $05E0,x
    cmp #$0A
    bcs loc_F839
    lda #$00
    sta $02
    lda #$44
    sta $04
    ldx #$04
loc_F7FA:
    stx $03
    ldy dat_F886,x
    jsr sub_DEAF
    ldx $03
    lda $02
    sta $0116,x
    clc
    adc #$0F
    sta $02
    lda $04
    sta $0126,x
    sec
    sbc #$0F
    sta $04
    dex
    bpl loc_F7FA
    ldx $4A
    lda #$00
    sta $05E0,x
    lda #$A0
    sta $0420,x
    rts
loc_F828:
    lda $0434
    bpl loc_F834
    lda $0414
    cmp #$A3
    beq loc_F839
loc_F834:
    lda #$02
    jmp loc_F102
loc_F839:
    inc $0640,x
    lda $0640,x
    cmp #$40
    bne loc_F885
    lda #$00
    sta $0640,x
    ldy $0106,x
    sty $02
    inc $0106,x
    cpy #$04
    bne loc_F859
    lda #$00
    sta $0106,x
loc_F859:
    lda dat_F88B,y
    sta $0A
    lda dat_F890,y
    sta $0B
    lda #$00
    sta $09
    sta $08
    ldy #$A5
    jsr sub_DE67
    bcs loc_F885
    ldx $00
    ldy $02
    lda dat_F895,y
    sta $0116,x
    lda #$40
    sta $0106,x
    tya
    sta $0126,x
    ldx $4A
loc_F885:
    rts
dat_F886:
    .byte $A4,$A4,$A4,$A4,$A3
dat_F88B:
    .byte $B8,$18,$D8,$68,$48
dat_F890:
    .byte $00,$01,$00,$01,$01
dat_F895:
    .byte $B0,$CC,$B0,$B0,$B0,$BD,$40,$06,$C9,$01,$B0,$03,$4C,$4C,$F9,$F0
    .byte $03,$4C,$41,$F9,$DE,$36,$01,$D0,$22,$20,$FB,$E0,$85,$00,$BD,$40
    .byte $04,$10,$0E,$BD,$20,$06,$C9,$30,$90,$07,$38,$A9,$04,$E5,$00,$85
    .byte $00

sub_F8C6:
    lda $00
    sta $0116,x
    lda #$21
    sta $0136,x

sub_F8D0:
    dec $0126,x
    bne loc_F8FA
    lda #$08
    sta $0126,x
    sec
    lda $0106,x
    tay
    sbc $0116,x
    beq loc_F8F6
    and #$04
    beq loc_F8F1
    iny
    cpy #$08
    bne loc_F8F6
    ldy #$00
    beq loc_F8F6
loc_F8F1:
    dey
    bpl loc_F8F6
    ldy #$07
loc_F8F6:
    tya
    sta $0106,x
loc_F8FA:
    jsr sub_DEFC
    lda $05E0,x
    bpl loc_F940
    inc $0640,x
    ldy #$04
    lda #$21
    sta $00
loc_F90B:
    lda #$02
    sta $0650,y
    lda $00
    sta $0116,y
    sec
    sbc #$08
    sta $00
    dey
    bpl loc_F90B
    inc $6A
    ldx #$0F
loc_F921:
    lda $0410,x
    cmp #$7A
    bne loc_F92E
    lsr $0430,x
    jmp loc_F93B
loc_F92E:
    cmp #$B0
    bcc loc_F93B
    cmp #$B5
    bcs loc_F93B
    lda #$FF
    sta $05F0,x
loc_F93B:
    dex
    bpl loc_F921
    ldx $4A
loc_F940:
    rts
    .byte $DE,$06,$01,$D0,$05,$A9,$00,$4C,$02,$F1,$60,$BD,$06,$01,$F0,$05
    .byte $DE,$06,$01,$D0,$26,$BD,$16,$01,$D0,$19,$FE,$40,$06,$A9,$04,$9D
    .byte $06,$01,$9D,$16,$01,$A9,$10,$9D,$26,$01,$A9,$40,$9D,$36,$01,$A0
    .byte $00,$F0,$05,$DE,$16,$01,$A0,$10,$20,$51,$D3,$20,$F0,$DE,$60,$BD
    .byte $40,$06,$C9,$01,$B0,$03,$4C,$4C,$F9,$D0,$7C
loc_F98C:
    dec $0126,x
    bne loc_F9A2
    lda #$08
    sta $0126,x
    lda $0116,x
    sta $0106,x
    lda $0107,x
    sta $0116,x
loc_F9A2:
    txa
    and #$07
    beq loc_F9AB
    jsr sub_DEFC
    rts
loc_F9AB:
    jsr sub_DEF0
loc_F9AE:
    ldy $0106,x
    lda $0520,x
    sta $0521,x
    lda $0540,x
    sta $0541,x
    lda $0400,x
    cmp #$D0
    beq loc_F9D1
    lda dat_FA1D,y
    sta $0B
    lda dat_FA35,y
    sta $08
    jmp loc_F9DB
loc_F9D1:
    lda dat_FA25,y
    sta $0B
    lda dat_FA3D,y
    sta $08
loc_F9DB:
    inx
    lda dat_FA2D,y
    bne loc_F9E8
    clc
    jsr sub_E0AF
    jmp loc_F9EC
loc_F9E8:
    sec
    jsr sub_E0D2
loc_F9EC:
    dex
    clc
    lda $04C0,x
    adc $08
    sta $04C1,x
    lda $04E0,x
    adc dat_FA45,y
    sta $04E1,x
    inx
    txa
    and #$03
    bne loc_F9AE
    ldx $4A
    rts
    .byte $DE,$06,$01,$D0,$0F,$A9,$A6,$85,$02,$A9,$03,$85,$01,$A9,$00,$85
    .byte $03,$20,$92,$AD,$60
dat_FA1D:
    .byte $0C,$08,$00,$0A,$0C,$0A,$00,$08
dat_FA25:
    .byte $08,$05,$00,$05,$08,$05,$00,$05
dat_FA2D:
    .byte $FF,$FF,$00,$00,$00,$00,$00,$FF
dat_FA35:
    .byte $00,$0A,$0E,$08,$00,$F8,$F2,$F6
dat_FA3D:
    .byte $00,$05,$08,$05,$00,$FB,$F8,$FB
dat_FA45:
    .byte $00,$00,$00,$00,$00,$FF,$FF,$FF
loc_FA4D:
    lda $0106,x
    beq loc_FA7D
    dec $0106,x
    cmp #$20
    bcs loc_FA60
    lda #$03
    jsr sub_EDF0
    beq loc_FA6C
loc_FA60:
    lda $0460,x
    cmp #$02
    bne loc_FA6C
    lda #$00
    sta $0460,x
loc_FA6C:
    sec
    lda $0116,x
    sbc $38
    sta $0520,x
    lda #$01
    sbc #$00
    sta $0540,x
    rts
loc_FA7D:
    lda #$91
    sta $0420,x
    lda #$04
    jsr sub_EDF0
    lda #$04
    sta $2F
    sta $30
    jsr sub_DEF6
    ldy $0540,x
    beq loc_FAA4
    lda $0520,x
    cmp #$A0
    bcc loc_FAA4
    lsr $0420,x
    lda $0440,x
    bmi loc_FAA5
loc_FAA4:
    rts
loc_FAA5:
    ldy $0126,x
    lda dat_FAFA,y
    tay
    ldx #$05
loc_FAAE:
    lda $07C0,y
    bmi loc_FAB7
    iny
    dex
    bne loc_FAAE
loc_FAB7:
    dey
    cpx #$05
    beq loc_FAC9
    stx $01
    txa
    asl a
    tax
    beq loc_FAC6
    jsr sub_FACA
loc_FAC6:
    jsr sub_FACA
loc_FAC9:
    rts

sub_FACA:
    jsr sub_ED74
    tya
    pha
    lda dat_FAFF,x
    sta $07C0,y
    and #$03
    asl a
    asl a
    tay
    txa
    pha
    ldx $68
loc_FADE:
    lda dat_FB09,y
    sta $D9,x
    inx
    iny
    tya
    and #$03
    bne loc_FADE
    stx $68
    lda #$00
    sta $00
    jsr sub_EDB2
    pla
    tax
    pla
    tay
    inx
    iny
    rts
dat_FAFA:
    .byte $00,$0A,$05,$14,$0F
dat_FAFF:
    .byte $84,$00,$85,$87,$85,$86,$85,$86,$85,$86
dat_FB09:
    .byte $FF,$FE,$EF,$EE,$9F,$9E,$8F,$8E,$BF,$BE,$AF,$AE,$DF,$DE,$CF,$CE
loc_FB19:
    lda $05E0,x
    bpl loc_FB32
    lda $0640,x
    cmp #$02
    bcc loc_FB2D
    ldy $0126,x
    lda #$00
    sta $0420,y
loc_FB2D:
    lda #$00
    jmp loc_F102
loc_FB32:
    lda $0420,x
    and #$08
    beq loc_FB54
    clc
    lda $18
    adc #$FF
    sta $04C0,x
    lda $19
    adc #$00
    sta $04E0,x
loc_FB48:
    lda #$9A
    sta $0520,x
    lda #$83
    sta $0420,x
    bne loc_FB9A
loc_FB54:
    lda $0640,x
    cmp #$01
    bcs loc_FB93
    lda $0106,x
    bpl loc_FB78
    jsr sub_E1FB
    lda $0B
    bne loc_FB8A
    lda $0A
    cmp #$08
    bcs loc_FB8A
    lda $B0
    and #$01
    tay
    lda dat_FCC3,y
    sta $0106,x
loc_FB78:
    dec $0106,x
    bne loc_FB8A
    inc $0640,x
    lda #$28
    sta $0106,x
    ldy #$00
    jsr sub_D351
loc_FB8A:
    lda #$00
    jsr sub_EDF0
    jsr sub_DEF6
    rts
loc_FB93:
    bne loc_FBE4
    dec $0106,x
    bne loc_FB8A
loc_FB9A:
    jsr sub_E280
    lda $0116,x
    cmp #$02
    bcs loc_FBB7
loc_FBA4:
    lda #$FF
    sta $0106,x
    ldy #$1B
    jsr sub_D351
    lda #$00
    sta $0640,x
    inc $0116,x
    rts
loc_FBB7:
    ldy #$A8
    jsr sub_DE93
    bcs loc_FBA4
    lda $00
    sta $0126,x
    tay
    lda $0420,x
    and #$FD
    sta $0420,y
    and #$40
    sta $0440,y
    inc $0640,x
    lda #$01
    jsr sub_EDF0
    lda #$00
    sta $0116,x
    lda #$54
    sta $0106,x
    rts
loc_FBE4:
    lda $0640,x
    cmp #$03
    bcs loc_FC59
    dec $0106,x
    bne loc_FC0C
loc_FBF0:
    lda #$04
    sta $0640,x
    ldy $0126,x
    lda #$0B
    sta $0460,y
    lda #$20
    sta $0106,x
    lda #$00
    sta $0480,x
    sta $0480,y
    bne loc_FC55
loc_FC0C:
    lda $0460,x
    cmp #$04
    bcc loc_FC49
    lda #$70
    sta $0F
    lda #$30
    sta $0E
    jsr sub_E329
    bcc loc_FC49
    ldy #$09
loc_FC22:
    lda $0430,y
    bmi loc_FC49
    dey
    bpl loc_FC22
    inc $0640,x
    lda #$20
    sta $0106,x
    lda #$08
    sta $0460,x
    ldy $0126,x
    lda #$07
    sta $0460,y
    lda #$00
    sta $0480,x
    sta $0480,y
    beq loc_FC55
loc_FC49:
    jsr sub_FCC5
    cmp #$07
    bcc loc_FC55
    lda #$04
    sta $0480,x
loc_FC55:
    jsr sub_DEF6
    rts
loc_FC59:
    bne loc_FC9E
    dec $0106,x
    beq loc_FBF0
    jsr sub_FCC5
    pha
    cmp #$0A
    bne loc_FC92
    lda $0480,x
    bne loc_FC92
    lda $0420,x
    and #$40
    lsr a
    lsr a
    lsr a
    lsr a
    ora #$02
    sta $04
    clc
    lda #$08
    sta $0B
    jsr sub_E0AF
    jsr sub_F65E
    lda #$26
    jsr queue_sound
    ldx $4A
    sec
    lda #$08
    jsr sub_E0D2
loc_FC92:
    pla
    cmp #$0B
    bne loc_FC55
    lda #$00
    sta $0480,x
    beq loc_FC55
loc_FC9E:
    lda $0106,x
    beq loc_FCA8
    dec $0106,x
    bne loc_FCBA
loc_FCA8:
    lda $0420,x
    ora #$10
    sta $0420,x
    lda $0520,x
    cmp #$9A
    bcc loc_FCBA
    jmp loc_FB48
loc_FCBA:
    lda #$00
    jsr sub_EDF0
    jsr sub_DEF6
    rts
dat_FCC3:
    .byte $11,$22

sub_FCC5:
    lda $0460,x
    pha
    tay
    lda dat_FCD2,y
    sta $0520,x
    pla
    rts
dat_FCD2:
    .byte $9A,$86,$7E,$76,$66,$67,$68,$66,$66,$67,$68,$66,$A5,$A0,$48,$A5
    .byte $A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$8C,$91,$4C,$01,$FD,$A5
    .byte $A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$80,$91,$68
    .byte $85,$A1,$68,$85,$A0,$4C,$00,$C0,$A5,$A0,$48,$A5,$A1,$48,$A9,$04
    .byte $85,$A0,$20,$00,$C0,$20,$83,$91,$4C,$01,$FD,$A5,$A0,$48,$A5,$A1
    .byte $48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$86,$91,$4C,$01,$FD,$A5,$A0
    .byte $48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$89,$91,$4C,$01
    .byte $FD,$A9,$01,$85,$85,$BC,$06,$01,$C0,$A0,$F0,$32,$C8,$C0,$A0,$D0
    .byte $28,$8A,$48,$A2,$10,$86,$4A,$A9,$01,$8D,$50,$05,$A9,$40,$8D,$30
    .byte $05,$A9,$80,$8D,$D0,$04,$8D,$30,$04,$A9,$03,$8D,$F0,$04,$A9,$02
    .byte $20,$74,$E3,$68,$85,$4A,$AA,$A0,$A0,$98,$9D,$06,$01,$60,$BD,$16
    .byte $01,$C9,$FF,$F0,$1D,$FE,$16,$01,$BD,$16,$01,$29,$0F,$D0,$12,$A0
    .byte $03,$38,$B9,$7C,$03,$E9,$10,$B0,$02,$A9,$0F,$99,$7C,$03,$88,$10
    .byte $FA,$60,$A9,$00,$8D,$30,$04,$FE,$26,$01,$10,$F5,$A9,$FE,$85,$2B
    .byte $60,$60,$8D,$30,$04,$A9,$03,$8D,$F0,$04,$A9,$02,$20,$C0,$E3,$68
    .byte $85,$4A,$AA,$A0,$A0,$98,$9D,$06,$01,$60,$BD,$16,$01,$C9,$FF,$F0
    .byte $1D,$FE,$16,$01,$BD,$16,$01,$29,$0F,$D0,$12,$A0,$03,$38,$B9,$7C
    .byte $03,$E9,$10,$B0,$02,$A9,$0F,$99,$7C,$03,$88,$10,$FA,$60,$A9,$00
    .byte $8D,$30,$04,$FE,$26,$01,$10,$F5,$A9,$FE,$85,$2B,$60,$60,$FB,$51
    .byte $9B,$45,$62,$14,$12,$04,$D2,$45,$33,$04,$A0,$44,$41,$00,$51,$00
    .byte $04,$54,$55,$05,$50,$00,$3F,$05,$04,$44,$04,$05,$25,$15,$E0,$53
    .byte $CF,$04,$A6,$15,$F7,$45,$DF,$15,$A9,$54,$C4,$15,$6F,$40,$E2,$05
    .byte $1C,$44,$7F,$43,$FB,$14,$59,$40,$D6,$41,$69,$50,$ED,$44,$8C,$10
    .byte $9D,$14,$96,$40,$AA,$15,$BC,$54,$05,$54,$67,$15,$59,$00,$C3,$55
    .byte $13,$01,$5F,$51,$8A,$10,$6B,$41,$29,$15,$5F,$44,$82,$05,$A3,$54
    .byte $FE,$45,$FF,$45,$BF,$51,$7F,$55,$EF,$45,$E6,$15,$C5,$51,$FD,$11
    .byte $3F,$34,$EE,$05,$7D,$54,$DA,$51,$2A,$01,$D9,$15,$6D,$05,$AA,$10
    .byte $76,$15,$6B,$01,$D4,$41,$3E,$14,$A6,$10,$32,$44,$0E,$00,$91,$15
    .byte $04,$50,$20,$41,$0D,$40,$A2,$40,$E7,$01,$A1,$00,$EA,$04,$FC,$01
    .byte $69,$94,$BC,$55,$DC,$01,$7F,$44,$3D,$44,$3B,$04,$7F,$55,$FE,$15
    .byte $EE,$51,$A7,$11,$EB,$51,$F8,$11,$BB,$14,$37,$54,$A5,$15,$62,$45
    .byte $4F,$54,$C7,$15,$0F,$15,$09,$54,$20,$01,$E8,$51,$5D,$41,$0E,$45
    .byte $12,$40,$57,$54,$5D,$14,$63,$51,$14,$45,$2B,$55,$68,$05,$BB,$51
    .byte $3F,$75,$BF,$50,$2F,$15,$F9,$15,$FD,$15,$CB,$55,$F9,$06,$CF,$54
    .byte $F7,$55,$FD,$45,$8F,$41,$B5,$11,$E9,$55,$B9,$51,$FF,$51,$CA,$45
    .byte $07,$51,$CF,$45,$F7,$01,$40,$05,$E8,$00,$E0,$01,$1D,$05,$04,$14
    .byte $8C,$54,$12,$15,$19,$10,$1C,$40,$11,$01,$4E,$50,$1F,$44,$55,$55
    .byte $F7,$45,$AF,$00,$58,$14,$73,$45,$F2,$40,$61,$44,$C3,$10,$FF,$04
    .byte $F5,$40,$F4,$44,$E5,$51,$17,$05,$35,$55,$BD,$44,$C3,$04,$7E,$11
    .byte $EC,$70,$BC,$40,$D0,$55,$9F,$11,$49,$44,$42,$11,$21,$50,$4B,$00
    .byte $02,$44,$10,$45,$CB,$55,$42,$54,$AA,$50,$01,$11,$1A,$58,$DD,$14
    .byte $FF,$5D,$FE,$54,$D4,$51,$CD,$55,$7B,$45,$FD,$51,$3F,$15,$31,$11
    .byte $4A,$15,$F5,$05,$AA,$55,$E0,$55,$AF,$54,$48,$54,$49,$55

; Power-on / reset: PPU and APU off, wait two vblanks, MMC3 init.
reset:
    cld
    sei
    lda #$00
    sta PPUCTRL
    sta PPUMASK
    sta DMC_FREQ
    sta SND_CHN
    lda #$40
    sta JOY2_FRAMECTR
    ldx #$FF
    txs
    ldx #$02
loc_FF9A:
    lda PPUSTATUS
    bpl loc_FF9A
loc_FF9F:
    lda PPUSTATUS
    bmi loc_FF9F
    dex
    bpl loc_FF9A
    lda #$00
    sta MMC3_BANK_SELECT
    sta MMC3_BANK_DATA
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$10
    tax
loc_FFB8:
    sta PPUADDR
    sta PPUADDR
    eor #$10
    dex
    bne loc_FFB8
    lda #$07
    sta $09
    ldy #$00
    sty $08
    tya
loc_FFCC:
    sta ($08),y
    iny
    bne loc_FFCC
    dec $09
    bpl loc_FFCC
    ldx #$0C
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    jmp $8000                   ; target in a switchable bank
    .byte $FF,$15,$FF,$00,$51,$55,$DE,$55,$BD,$45,$75,$41,$BB,$55,$9D,$CE
    .byte $17,$C3,$33,$04,$00,$00,$D8,$2D,$75,$C2,$80,$FF,$BD,$C3
