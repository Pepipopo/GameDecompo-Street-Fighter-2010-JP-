; ========================================================================
; PRG bank 12 (8 KB)  file offset $18010  runs at $8000-$9FFF
; ========================================================================
.segment "PRG12"

b12_loc_8000:
    lda #$08
    sta ppuctrl_shadow
    jsr sub_C11F
    lda #$00
    sta $B4
    sta $B3
b12_loc_800D:
    lda #$04
    sta lives
    lda #$0A
    sta $B1
b12_loc_8015:
    lda #$08
    sta ppuctrl_shadow
    ldx stage_step
    lda stage_order_table,x
    php
    and #$7F
    sta area
    pha
    and #$03
    sta stage_in_planet
    pla
    lsr a
    lsr a
    sta planet
    plp
    bpl b12_loc_8037
    jsr sub_C128
    lda #$0A
    sta $B1
b12_loc_8037:
    jsr sub_C16A
b12_loc_803A:
    jsr sub_C1ED
    lda #$00
    sta $B8
    ldx stage_step
    lda b12_dat_8212,x
    pha
    and #$0F
    sta $B9
    pla
    lsr a
    lsr a
    lsr a
    lsr a
    sta $BA
    jsr sub_CFD0
    jsr sub_CFD9
b12_loc_8058:
    jsr b12_sub_819D
    ldx stage_step
    cpx #$1E
    beq b12_loc_8067
    lda b12_dat_81F2,x
    jsr queue_sound
b12_loc_8067:
    jsr sub_CA07
    jsr b12_sub_9182
    lda #$00
    sta $5D
    sta $5E
    lda $6A
    bne b12_loc_807A
    jsr sub_C177
b12_loc_807A:
    jsr b13_sub_BA59
    jsr b12_sub_8237
    lda pad1_pressed
    and #$08
    beq b12_loc_809D
    lda $2B
    eor #$01
    sta $2B
    and #$01
    beq b12_loc_8098
    lda #$F3
    jsr queue_sound
    jmp b12_loc_809D
b12_loc_8098:
    lda #$F4
    jsr queue_sound
b12_loc_809D:
    lda $2B
    bne b12_loc_80AA
    jsr sub_E401
    jsr sub_E5F6
    jsr sub_C1F8
b12_loc_80AA:
    jsr sub_C08A
    jsr sub_C0AB
    jsr sub_C06C
    lda $2B
    bpl b12_loc_80C2
    cmp #$FF
    beq b12_loc_8109
    cmp #$FE
    bne b12_loc_80C2
    jmp b12_loc_8144
b12_loc_80C2:
    lda $70
    bmi b12_loc_80C9
    jmp b12_loc_8067
b12_loc_80C9:
    inc $2B
    lda #$00
    sta $2A
    jsr b12_sub_8170
    lda #$08
    sta ppuctrl_shadow
    jsr sub_C1ED
    lda stage_in_planet
    cmp #$02
    bne b12_loc_80E7
    inc stage_step
    inc area
    inc stage_in_planet
    bne b12_loc_80ED
b12_loc_80E7:
    dec stage_in_planet
    dec stage_step
    dec area
b12_loc_80ED:
    jsr sub_CFD0
    lda stage_in_planet
    cmp #$02
    bne b12_loc_8103
    lda $04C0
    ora #$02
    sta $04C0
    lda #$80
    sta $0520
b12_loc_8103:
    jsr sub_CFD9
    jmp b12_loc_8058
b12_loc_8109:
    lda #$28
    jsr queue_sound
    lda #$00
    sta $B2
    sta $B3
    sta $B4
    sta $2A
b12_loc_8118:
    jsr b12_sub_81C7
    dec $2A
    bne b12_loc_8118
    jsr b12_sub_8170
    lda $B8
    ora $B9
    ora $BA
    bne b12_loc_8130
    jsr sub_C14C
    jsr b12_sub_8184
b12_loc_8130:
    lda #$0A
    sta $B1
    dec lives
    bpl b12_loc_8141
    jsr sub_C143
    jsr b12_sub_8184
    jmp b12_loc_800D
b12_loc_8141:
    jmp b12_loc_803A
b12_loc_8144:
    lda #$00
    sta $2A
    jsr b12_sub_8170
    ldx stage_step
    cpx #$19
    bne b12_loc_8154
    inc stage_step
    inx
b12_loc_8154:
    lda b12_dat_81D2,x
    bpl b12_loc_8166
    cmp #$FF
    bne b12_loc_8163
    jsr sub_C13A
    jmp reset
b12_loc_8163:
    jsr sub_C131
b12_loc_8166:
    inc stage_step
    lda #$00
    sta $0102
    jmp b12_loc_8015

b12_sub_8170:
    jsr sub_D2AA
    jsr b12_sub_81C7
    lda $2A
    cmp #$04
    bne b12_sub_8170
    lda #$F0
    jsr queue_sound
    jsr sub_C06C

b12_sub_8184:
    ldy #$00
    sty $A6
    sty $5B
    sty $5C
    sty $56
    sty $2B
    sty $0102
    sta MMC3_IRQ_DISABLE,y
    jsr sub_C24D
    jsr sub_C261
    rts

b12_sub_819D:
    lda #$00
    sta pad1_held
    sta pad1_pressed
    jsr sub_CA07
    jsr b12_sub_9182
    jsr b12_sub_8237
    jsr sub_E401
    jsr sub_E5F6
    jsr b12_sub_81C7
    lda $0400
    cmp #$0F
    beq b12_sub_819D
    jsr sub_C17D
    lda $B4
    beq b12_loc_81C6
    jsr sub_EA63
b12_loc_81C6:
    rts

b12_sub_81C7:
    jsr sub_C08A
    jsr sub_C0AB
    jsr sub_C06C
    rts
; Stage order: one byte per step of the game ($AB indexes it). Low 7 bits = area
; ($AA; planet = area>>2, stage = area&3; $14/$15 = transition areas), bit 7 = first stage of a planet.
; $FF ends the list.
stage_order_table:
    .byte $80
b12_dat_81D2:
    .byte $01,$14,$02,$15,$03,$8C,$14,$0D,$15,$0E,$15,$0F,$88,$15,$09,$15
    .byte $08,$14,$0A,$0B,$84,$14,$05,$15,$06,$07,$90,$14,$11,$15,$13,$FF
b12_dat_81F2:
    .byte $05,$04,$2D,$0A,$2D,$0D,$04,$2D,$06,$2D,$01,$2D,$09,$02,$2D,$01
    .byte $2D,$0C,$2D,$06,$2E,$03,$2D,$07,$2D,$09,$0B,$00,$2D,$08,$2B,$2E
b12_dat_8212:
    .byte $12,$09,$09,$15,$09,$12,$12,$09,$15,$09,$09,$09,$12,$15,$09,$12
    .byte $09,$09,$09,$15,$12,$09,$09,$20,$09,$20,$20,$12,$09,$12,$09,$20
    .byte $00,$15,$0D,$06,$1B

b12_sub_8237:
    lda $0440
    and #$DF
    sta $0440
    lda $2B
    and #$01
    beq b12_loc_8246
    rts
b12_loc_8246:
    lda $60
    beq b12_loc_8262
    pha
    lda $0420
    and #$DF
    sta $0420
    dec $60
    pla
    and #$02
    beq b12_loc_8262
    lda $0420
    ora #$20
    sta $0420
b12_loc_8262:
    lda $0400
    cmp #$0E
    beq b12_loc_82A0
    sec
    lda $04C0
    sbc $18
    sta $00
    lda $04E0
    sbc $19
    bne b12_loc_8293
    lda $00
    cmp #$0C
    bcc b12_loc_8293
    cmp #$F8
    bcs b12_loc_8293
    sec
    lda $0520
    sbc $1A
    sta $01
    lda $0540
    sbc $1B
    bmi b12_loc_82A0
    beq b12_loc_82A0
b12_loc_8293:
    jsr sub_D4FA
    lda $0440
    bmi b12_loc_829F
    lda #$FF
    sta $2B
b12_loc_829F:
    rts
b12_loc_82A0:
    ldx $0400
    lda b12_tbl_9142,x
    sta $08
    lda b12_tbl_9162,x
    sta $09
    jmp ($08)
b12_loc_82B0:
    jsr b12_sub_8985
    jsr b12_sub_89BA
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    lda $0400
    cmp #$0A
    beq b12_loc_830E
    jsr b12_sub_8927
    bcc b12_loc_82C9
    rts
b12_loc_82C9:
    jsr b12_sub_88C5
    bcc b12_loc_82CF
    rts
b12_loc_82CF:
    lda pad1_held
    and #$C0
    beq b12_loc_82DB
    lda #$02
    jsr sub_DABB
    rts
b12_loc_82DB:
    jsr b12_sub_887D
    rts
b12_loc_82DF:
    lda $0460
    cmp #$03
    bne b12_loc_82EB
    lda #$01
    jsr sub_DABB
b12_loc_82EB:
    jsr b12_sub_8985
    jsr b12_sub_89BA
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    lda $0400
    cmp #$0A
    beq b12_loc_8308
    jsr b12_sub_8927
    bcs b12_loc_8308
    jsr b12_sub_88C5
    bcc b12_loc_8309
b12_loc_8308:
    rts
b12_loc_8309:
    jsr b12_sub_887D
    bcs b12_loc_8308
b12_loc_830E:
    lda pad1_held
    and #$C0
    bne b12_loc_8319
    lda #$00
    jsr sub_DABB
b12_loc_8319:
    rts
b12_loc_831A:
    lda #$00
    beq b12_loc_8320
b12_loc_831E:
    lda #$10
b12_loc_8320:
    pha
    jsr b12_sub_8985
    jsr b12_sub_89BA
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    jsr b12_sub_8927
    bcc b12_loc_8334
    pla
    rts
b12_loc_8334:
    pla
    sta $00
b12_loc_8337:
    lda pad1_pressed
    and #$03
    beq b12_loc_8358
    jsr b12_sub_88C5
    bcc b12_loc_8343
    rts
b12_loc_8343:
    lda $0460
    cmp #$04
    bcc b12_loc_834E
    cmp #$06
    bcc b12_loc_8358
b12_loc_834E:
    lda #$04
    sta $0460
    lda #$00
    sta $0480
b12_loc_8358:
    lda $0400
    cmp #$0C
    beq b12_loc_837B
    ldx #$00
    lda $0460
    cmp #$0E
    beq b12_loc_8376
    lda pad1_held
    and #$F0
    cmp $00
    beq b12_loc_837A
    and #$C0
    beq b12_loc_8376
    ldx #$02
b12_loc_8376:
    txa
    jsr sub_DABB
b12_loc_837A:
    rts
b12_loc_837B:
    lda #$00
    jsr b12_sub_8493
    ldx #$0A
    lda $0460
    cmp #$0E
    beq b12_loc_8376
    lda pad1_held
    and #$30
    bne b12_loc_8376
    rts
b12_loc_8390:
    jsr b12_sub_8985
    jsr b12_sub_89BA
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    jsr b12_sub_8927
    bcs b12_loc_83A6
    jsr b12_sub_88C5
    bcc b12_loc_83A7
b12_loc_83A6:
    rts
b12_loc_83A7:
    lda pad1_pressed
    and #$02
    beq b12_loc_83B3
    lda $1F
    ora #$80
    sta $1F
b12_loc_83B3:
    lda $1F
    and #$7E
    sta $00
    lda pad1_held
    lsr a
    lsr a
    lsr a
    lsr a
    beq b12_loc_8408
    cmp #$01
    beq b12_loc_840E
    tax
    lda b12_dat_88B5,x
    cmp $00
    beq b12_loc_83D4
    lda $1F
    bpl b12_loc_8402
    jsr b12_sub_889D
b12_loc_83D4:
    ldx $0400
    lda $0460
    cmp b12_dat_8410,x
    beq b12_sub_83E0
    rts

b12_sub_83E0:
    lda $1F
    bpl b12_loc_8402
    and #$7F
    sta $1F
    tax
    lda $20
    cmp b12_dat_841E,x
    bne b12_loc_83F4
    lda #$00
    sta $20
b12_loc_83F4:
    inc $20
    clc
    adc b12_dat_841A,x
    tax
    lda b12_dat_841A,x
    jsr sub_DABB
    rts
b12_loc_8402:
    lda #$00
    jsr sub_DABB
    rts
b12_loc_8408:
    lda #$03
    jsr sub_DABB
    rts
b12_loc_840E:
    lda #$09
b12_dat_8410:
    jsr sub_DABB
    rts
    .byte $06,$06,$04,$04,$06,$03
b12_dat_841A:
    .byte $08,$0E,$14,$18
b12_dat_841E:
    .byte $06,$06,$04,$04,$04,$05,$04,$05,$06,$08,$05,$04,$05,$04,$06,$08
    .byte $06,$07,$05,$04,$07,$06,$05,$04
b12_loc_8436:
    lda pad1_held
    and #$01
    beq b12_loc_8477
    lda pad1_held
    and #$F0
    beq b12_loc_8477
    and #$10
    bne b12_loc_8477
    lda pad1_held
    and #$C0
    beq b12_loc_8453
    eor $0420
    and #$40
    beq b12_loc_8477
b12_loc_8453:
    jsr b12_sub_890A
    lda #$01
    sta $0460
    lda pad1_held
    and #$20
    bne b12_loc_8476
    inc $0460
    inc $0460
    lda #$0F
    sta $0480
    lda #$03
    sta $05C0
    lda #$B1
    sta $05A0
b12_loc_8476:
    rts
b12_loc_8477:
    lda pad1_held
    and #$30
    bne b12_loc_849B
    lda pad1_pressed
    and #$02
    beq b12_loc_8489
    lda #$0C
    jsr sub_DABB
    rts
b12_loc_8489:
    lda #$08
    sta $0480
    lda #$00
    sta $0460

b12_sub_8493:
    sta $05C0
    sta $05A0
    beq b12_loc_84E6
b12_loc_849B:
    and #$10
    beq b12_loc_84DC
    lda $0540
    bmi b12_loc_84B1
    sec
    lda $0520
    sbc $1A
    lda $0540
    sbc $1B
    bcs b12_loc_84C2
b12_loc_84B1:
    lda $1A
    sta $0520
    lda $1B
    sta $0540
    lda #$00
    sta $05C0
    beq b12_loc_84C9
b12_loc_84C2:
    lda #$01
    sta $05C0
    lda #$33
b12_loc_84C9:
    sta $05A0
    jsr b12_sub_852F
    ldy $35
    lda dat_DA01,y
    bmi b12_loc_84F9
    lda #$16
    jsr sub_DABB
    rts
b12_loc_84DC:
    lda #$FE
    sta $05C0
    lda #$CD
    sta $05A0
b12_loc_84E6:
    jsr b12_sub_852F
    ldy $35
    lda dat_DA01,y
    bmi b12_loc_84F9
    lda #$10
    jsr sub_DABB
    inc $0460
    rts
b12_loc_84F9:
    lda $35
    cmp #$0F
    beq b12_loc_8503
    cmp #$04
    bne b12_loc_852E
b12_loc_8503:
    lda pad1_held
    and #$C0
    beq b12_loc_8518
    eor $0420
    and #$40
    bne b12_loc_8518
    inc $59
    lda $59
    cmp #$14
    bcs b12_loc_8525
b12_loc_8518:
    lda pad1_pressed
    and #$C0
    beq b12_loc_852E
    eor $0420
    and #$40
    bne b12_loc_852E
b12_loc_8525:
    lda #$00
    sta $59
    lda #$18
    jsr sub_DABB
b12_loc_852E:
    rts

b12_sub_852F:
    lda $0420
    and #$02
    beq b12_loc_8547
    sec
    lda $05A0
    sbc #$80
    sta $05A0
    lda $05C0
    sbc #$00
    sta $05C0
b12_loc_8547:
    jsr b12_sub_8BA3
    lda $0420
    and #$40
    beq b12_loc_8563
    sec
    lda $04C0
    sbc #$08
    sta $08
    lda $04E0
    sbc #$00
    sta $09
    jmp b12_loc_8572
b12_loc_8563:
    clc
    lda $04C0
    adc #$08
    sta $08
    lda $04E0
    adc #$00
    sta $09
b12_loc_8572:
    jsr sub_DACC
    lda $0420
    and #$FD
    ldy $35
    cpy #$04
    bne b12_loc_8582
    ora #$02
b12_loc_8582:
    sta $0420
    sec
    lda $04C0
    sbc $18
    cmp #$14
    bcc b12_loc_8593
    cmp #$F0
    bcc b12_loc_8599
b12_loc_8593:
    lda #$00
    sta $34
    sta $35
b12_loc_8599:
    rts
b12_loc_859A:
    lda pad1_pressed
    and #$01
    beq b12_loc_85C4
b12_loc_85A0:
    jsr b12_sub_890A
    lda #$01
    sta $0460
    lda pad1_held
    and #$D0
    beq b12_loc_85C3
    inc $0460
    inc $0460
    lda #$0F
    sta $0480
    lda #$03
    sta $05C0
    lda #$B1
    sta $05A0
b12_loc_85C3:
    rts
b12_loc_85C4:
    lda pad1_pressed
    and #$10
    bne b12_loc_85D5
    lda $0460
    beq b12_loc_85DB
    lda pad1_held
    and #$10
    beq b12_loc_85DB
b12_loc_85D5:
    lda #$17
    jsr sub_DABB
    rts
b12_loc_85DB:
    ldx $0540
    stx $30
    ldy $0520
    sty $2F
    jsr b12_sub_8C53
    sec
    lda $04C0
    sbc $18
    cmp #$10
    bcc b12_loc_85F6
    cmp #$F0
    bcc b12_loc_85F9
b12_loc_85F6:
    jmp b12_loc_85A0
b12_loc_85F9:
    rts
b12_loc_85FA:
    jsr b12_sub_8985
    jsr b12_sub_89BA
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    lda $0460
    cmp #$02
    bne b12_loc_8610
    jsr b12_sub_8927
b12_loc_8610:
    rts
b12_loc_8611:
    ldx $0460
    cpx #$02
    bcs b12_loc_8639
    inc $0480
    lda $0480
    cmp b12_dat_86C0,x
    bcc b12_loc_862B
    lda #$00
    sta $0480
    inc $0460
b12_loc_862B:
    lda #$4C
    sta $0A
    lda #$00
    sta $0B
    ldx #$00
    jsr sub_E0C9
    rts
b12_loc_8639:
    lda $0460
    cmp #$0E
    bne b12_loc_864A
    lda #$FF
    sta $2B
    lda #$00
    sta $0420
    rts
b12_loc_864A:
    inc $0480
    lda $0480
    cmp #$05
    bcc b12_loc_8671
    lda #$00
    sta $0480
    inc $0460
    lda $0460
    cmp #$0A
    beq b12_loc_8672
    bcc b12_loc_8671
    inc $046C
    inc $046D
    inc $046E
    inc $046F
b12_loc_8671:
    rts
b12_loc_8672:
    ldx #$0C
b12_loc_8674:
    lda $04C0
    sta $04C0,x
    lda $04E0
    sta $04E0,x
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda #$2D
    sta $0400,x
    lda #$00
    sta $0560,x
    sta $05A0,x
    jsr sub_EDF0
    lda $0420
    eor $86B6,x
    sta $0420,x
    lda b12_dat_86C2,x
    sta $0440,x
    lda b12_dat_86BA,x
    sta $0580,x
    lda b12_dat_86BA+4,x
    sta $05C0,x
    jsr sub_DEBF
b12_dat_86BA:
    inx
    cpx #$10
    bne b12_loc_8674
    rts
b12_dat_86C0:
    .byte $28,$3C
b12_dat_86C2:
    .byte $00,$40,$40,$40,$06,$06,$06,$12,$00,$F4,$0C,$00,$80,$80,$C0,$C0
b12_loc_86D2:
    lda $0420
    bmi b12_loc_86DD
    lda #$00
    sta $0460
    rts
b12_loc_86DD:
    lda $0460
    cmp #$07
    bne b12_loc_86EC
    lda #$00
    sta $0480
    jsr b12_sub_8BA3
b12_loc_86EC:
    rts
b12_loc_86ED:
    lda $0460
    beq b12_loc_86FC
    cmp #$03
    bcc b12_loc_86F7
    rts
b12_loc_86F7:
    lda #$00
    sta $0480
b12_loc_86FC:
    lda pad1_pressed
    and #$02
    beq b12_loc_8713
    lda #$11
    sta $00
    lda pad1_held
    and #$20
    beq b12_loc_870E
    inc $00
b12_loc_870E:
    lda $00
    jsr sub_DABB
b12_loc_8713:
    lda #$01
    sta $0580
    lda #$66
    sta $0560
    lda pad1_held
    and #$C0
    bne b12_loc_8730
    lda $0420
    ldx #$00
    stx $0580
    stx $0560
    beq b12_loc_875C
b12_loc_8730:
    lda $0400
    cmp #$10
    bne b12_loc_8756
    lda $1D
    bne b12_loc_8753
    lda $05C0
    bmi b12_loc_8753
    lda pad1_held
    and #$40
    eor $0420
    and #$40
    beq b12_loc_8753
    lda #$13
    jsr sub_DABB
    jmp b12_loc_8756
b12_loc_8753:
    jsr b12_sub_8985
b12_loc_8756:
    lda pad1_held
    and #$C0
    sta $1D
b12_loc_875C:
    and #$40
    pha
    ldx $04E0
    stx $30
    ldy $04C0
    sty $2F
    lda $04A0
    sta $04A0
    lda #$00
    sta $00
    lda $0420
    sta $21
    lda #$80
    sta $0420
    pla
    beq b12_loc_8785
    lda #$C0
    sta $0420
b12_loc_8785:
    jsr b12_sub_8A55
    jmp b12_sub_8BA3
b12_loc_878B:
    lda $0460
    cmp #$05
    bne b12_loc_8797
    lda #$00
    sta $0480
b12_loc_8797:
    jmp b12_loc_8713
b12_loc_879A:
    lda $0460
    cmp #$08
    bne b12_loc_87A4
    dec $0400
b12_loc_87A4:
    lda pad1_pressed
    and #$02
    beq b12_loc_87C9
    lda $0400
    cmp #$14
    beq b12_loc_87C9
    lda $0460
    cmp #$04
    bcs b12_loc_87C9
    cmp #$02
    bcc b12_loc_87C1
    lda #$01
    sta $0460
b12_loc_87C1:
    lda #$00
    sta $0480
    inc $0400
b12_loc_87C9:
    jmp b12_loc_8713
b12_loc_87CC:
    lda $0460
    cmp #$04
    bcc b12_loc_87E1
    lda #$10
    jsr sub_DABB
    jsr b12_sub_8902
    lda #$01
    sta $0460
    rts
b12_loc_87E1:
    jsr b12_sub_89EA
    jsr b12_sub_8BA3
    rts
b12_loc_87E8:
    lda $0460
    cmp #$02
    bcs b12_loc_87FD
    lda #$00
    sta $05A0
    lda #$02
    sta $05C0
    jsr b12_sub_8BA3
    rts
b12_loc_87FD:
    cmp #$04
    beq b12_loc_880F
    lda #$00
    sta $0560
    lda #$01
    sta $0580
    jsr b12_sub_89EA
    rts
b12_loc_880F:
    lda #$FF
    sta $05C0
    lda #$00
    sta $05A0
    jsr sub_DABB
    rts
b12_loc_881D:
    lda $0460
    cmp #$03
    beq b12_loc_880F
    lda #$01
    sta $05C0
    lda #$60
    sta $05A0
    jsr b12_sub_8BA3
    rts
b12_loc_8832:
    lda $0460
    pha
    cmp #$02
    bne b12_loc_8847
    lda $0480
    bne b12_loc_8847
    lda $0440
    eor #$40
    sta $0440
b12_loc_8847:
    pla
    cmp #$04
    bne b12_loc_885A
    lda $0420
    eor #$40
    sta $0420
    lda #$0A
    jsr sub_DABB
    rts
b12_loc_885A:
    lda #$02
    sta $0580
    lda #$00
    sta $0560
    jsr b12_sub_89EA
    rts
b12_loc_8868:
    lda $0460
    cmp #$07
    bne b12_loc_887B
    lsr $0420
    lda $0429
    bmi b12_loc_887B
    lda #$FE
    sta $2B
b12_loc_887B:
    rts
    .byte $60

b12_sub_887D:
    lda pad1_pressed
    and #$02
    bne b12_loc_8885
    clc
    rts
b12_loc_8885:
    lda pad1_held
    lsr a
    lsr a
    lsr a
    lsr a
    beq b12_loc_8895
    cmp #$01
    bne b12_loc_889C
    lda #$09
    bne b12_loc_8897
b12_loc_8895:
    lda #$03
b12_loc_8897:
    jsr sub_DABB
    sec
    rts
b12_loc_889C:
    tax

b12_sub_889D:
    lda frame_counter
    and #$01
    clc
    adc b12_dat_88B5,x
    ora #$80
    sta $1F
    lda #$00
    sta $20
    jsr b12_sub_83E0
    jsr b12_sub_8985
    sec
    rts
b12_dat_88B5:
    .byte $00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

b12_sub_88C5:
    lda pad1_pressed
    and #$01
    bne b12_loc_88D9
    lda pad1_held
    and #$01
    beq b12_loc_88D7
    lda pad1_held
    and #$20
    bne b12_loc_88DF
b12_loc_88D7:
    clc
    rts
b12_loc_88D9:
    lda pad1_held
    and #$20
    beq b12_loc_88F5
b12_loc_88DF:
    lda $0420
    and #$01
    bne b12_loc_8908
    lda #$15
    jsr sub_DABB
    lda #$FF
    sta $05C0
    sta $05A0
    bne b12_sub_8902
b12_loc_88F5:
    jsr b12_sub_890A
    lda #$04
    sta $05C0
    lda #$44
    sta $05A0

b12_sub_8902:
    lda pad1_held
    and #$C0
    sta $1D
b12_loc_8908:
    sec
    rts

b12_sub_890A:
    lda $0520
    sta $59
    lda $0540
    sta $5A
    lda #$12
    jsr queue_sound
    lda #$10
    jsr sub_DABB
    lda #$FF
    sta $05A0
    sta $05C0
    rts

b12_sub_8927:
    lda $34
    cmp #$05
    beq b12_loc_8933
    lda $35
    cmp #$05
    bne b12_loc_8945
b12_loc_8933:
    lda area
    cmp #$0A
    beq b12_loc_8945
    cmp #$0B
    beq b12_loc_8945
    lda $60
    bne b12_loc_8945
    jsr sub_D68F
    rts
b12_loc_8945:
    lda $34
    ora $35
    beq b12_loc_8967
    lda $0420
    and #$FE
    sta $0420
    ldx $34
    lda b12_dat_8975,x
    ldx $35
    ora b12_dat_8975,x
    and #$01
    ora $0420
    sta $0420
    clc
    rts
b12_loc_8967:
    lda #$10
    jsr sub_DABB
    lda #$01
    sta $0460
    sec
    jmp b12_sub_8902
b12_dat_8975:
    .byte $00,$00,$03,$00,$01,$03,$00,$03,$03,$03,$03,$03,$03,$03,$01,$03

b12_sub_8985:
    lda pad1_held
    and #$C0
    beq b12_loc_89B9
    lda $0420
    and #$BF
    sta $0420
    lda $0440
    and #$BF
    sta $0440
    lda $21
    and #$BF
    sta $21
    lda pad1_held
    and #$40
    pha
    ora $0420
    sta $0420
    pla
    pha
    ora $0440
    sta $0440
    pla
    ora $21
    sta $21
b12_loc_89B9:
    rts

b12_sub_89BA:
    ldx $0400
    lda b12_dat_89CA,x
    sta $0560
    lda b12_dat_89DA,x
    sta $0580
    rts
b12_dat_89CA:
    .byte $00,$66,$1C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00
b12_dat_89DA:
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00

b12_sub_89EA:
    lda $0420
    sta $21
    ldx $04E0
    stx $30
    ldy $04C0
    sty $2F
    lda $04A0
    sta $04A0
    lda #$00
    sta $00
    lda $62
    ora $63
    beq b12_sub_8A55
    lda $61
    eor $0420
    and #$40
    beq b12_loc_8A44
    sec
    lda $0560
    sbc $62
    sta $0560
    lda $0580
    sbc $63
    sta $0580
    bcs b12_sub_8A55
    lda $0560
    eor #$FF
    adc #$01
    sta $0560
    lda $0580
    eor #$FF
    adc #$00
    sta $0580
    lda $0420
    eor #$40
    sta $0420
    jmp b12_sub_8A55
b12_loc_8A44:
    clc
    lda $0560
    adc $62
    sta $0560
    lda $0580
    adc $63
    sta $0580

b12_sub_8A55:
    sec
    lda $04C0
    sbc $18
    sta $00
    lda $6D
    beq b12_loc_8A98
    and #$40
    bne b12_loc_8A6D
    lda $00
    cmp #$14
    bcs b12_loc_8A98
    bcc b12_loc_8A73
b12_loc_8A6D:
    lda $00
    cmp #$F0
    bcc b12_loc_8A98
b12_loc_8A73:
    lda $6D
    eor $0420
    and #$40
    bne b12_loc_8A89
    sec
    lda $0560
    sbc $6B
    lda $0580
    sbc $6C
    bcs b12_loc_8A98
b12_loc_8A89:
    lda $6D
    sta $0420
    lda $6B
    sta $0560
    lda $6C
    sta $0580
b12_loc_8A98:
    lda $0420
    and #$40
    beq b12_loc_8AF5
    txa
    bne b12_loc_8AA6
    cpy #$14
    bcc b12_loc_8AB7
b12_loc_8AA6:
    lda $56
    and #$01
    beq b12_loc_8AB2
    lda $00
    cmp #$14
    bcc b12_loc_8AB7
b12_loc_8AB2:
    ldx #$00
    jsr sub_DFFA
b12_loc_8AB7:
    sec
    lda $04C0
    sbc #$07
    sta $08
    lda $04E0
    sbc #$00
    sta $09
    jsr sub_D971
    jsr b12_sub_910C
    lda $00
    beq b12_loc_8AE5
    lda $08
    and #$07
    eor #$07
    sec
    adc $04C0
    sta $04C0
    lda $04E0
    adc #$00
    sta $04E0
b12_loc_8AE5:
    sec
    lda $2F
    sbc $04C0
    bpl b12_loc_8B51
    clc
    eor #$FF
    adc #$01
    jmp b12_loc_8B7A
b12_loc_8AF5:
    lda $1C
    and #$01
    bne b12_loc_8AFF
    cpx $42
    bne b12_loc_8B03
b12_loc_8AFF:
    cpy #$F0
    bcs b12_loc_8B14
b12_loc_8B03:
    lda $56
    and #$01
    beq b12_loc_8B0F
    lda $00
    cmp #$F0
    bcs b12_loc_8B14
b12_loc_8B0F:
    ldx #$00
    jsr sub_E018
b12_loc_8B14:
    clc
    lda $04C0
    adc #$07
    sta $08
    lda $04E0
    adc #$00
    sta $09
    jsr sub_D971
    jsr b12_sub_910C
    lda $00
    beq b12_loc_8B44
    lda $08
    and #$07
    sta $00
    sec
    lda $04C0
    sbc $00
    sta $04C0
    lda $04E0
    sbc #$00
    sta $04E0
b12_loc_8B44:
    sec
    lda $04C0
    sbc $2F
    bpl b12_loc_8B7A
    clc
    eor #$FF
    adc #$01
b12_loc_8B51:
    sta $00
    beq b12_loc_8B70
    lda $1C
    and #$01
    bne b12_loc_8B74
    lda $56
    and #$01
    bne b12_loc_8B70
    sec
    lda $04C0
    sbc $18
    cmp #$80
    bcs b12_loc_8B70
    lda $00
    jsr sub_C0EA
b12_loc_8B70:
    lda #$01
    sta $5F
b12_loc_8B74:
    lda $21
    sta $0420
    rts
b12_loc_8B7A:
    sta $00
    beq b12_loc_8B99
    lda $1C
    and #$01
    bne b12_loc_8B9D
    lda $56
    and #$01
    bne b12_loc_8B99
    sec
    lda $04C0
    sbc $18
    cmp #$80
    bcc b12_loc_8B99
    lda $00
    jsr sub_C0F3
b12_loc_8B99:
    lda #$00
    sta $5F
b12_loc_8B9D:
    lda $21
    sta $0420
    rts

b12_sub_8BA3:
    lda #$00
    sta $62
    sta $63
    sta $64
    ldx $0540
    stx $30
    ldy $0520
    sty $2F
    lda #$00
    sta $00
    sta $01
    lda $05C0
    bpl b12_loc_8BC2
    dec $01
b12_loc_8BC2:
    lda $05A0
    pha
    lda $05C0
    pha
    bmi b12_loc_8BDA
    cmp #$04
    bcc b12_loc_8BDA
    lda #$04
    sta $05C0
    lda #$00
    sta $05A0
b12_loc_8BDA:
    sec
    lda $0500
    sbc $05A0
    sta $0500
    lda $0520
    sbc $05C0
    sta $0520
    lda $0540
    sbc $01
    sta $0540
    pla
    sta $05C0
    pla
    sta $05A0
    ldx #$00
    lda $05C0
    bmi b12_sub_8C53
    jsr b12_sub_8D7B
    jsr sub_D876
    jsr b12_sub_90E9
    lda $00
    beq b12_loc_8C32
    lda #$00
    sta $05C0
    sta $05A0
    lda $0A
    and #$07
    eor #$07
    sec
    adc $0520
    sta $0520
    cmp #$F0
    bcc b12_loc_8C32
    adc #$10
    sta $0520
    inc $0540
b12_loc_8C32:
    sec
    lda $2F
    sbc $0520
    php
    bpl b12_loc_8C40
    clc
    eor #$FF
    adc #$01
b12_loc_8C40:
    ldy $30
    cpy $0540
    beq b12_loc_8C4A
    sec
    sbc #$10
b12_loc_8C4A:
    plp
    bpl b12_loc_8C50
    jmp b12_loc_8D2F
b12_loc_8C50:
    jmp b12_loc_8CE8

b12_sub_8C53:
    lda $0520
    cmp #$F0
    bcc b12_loc_8C67
    adc #$0F
    sta $0520
    lda $0540
    adc #$00
    sta $0540
b12_loc_8C67:
    ldx #$00
    lda #$10
    jsr b12_sub_8DAA
    jsr sub_D876
    jsr b12_sub_8DD9
    bcs b12_loc_8CCD
    jsr b12_sub_8E71
    bcs b12_loc_8CCD
    lda $00
    bne b12_loc_8C88
    jsr b12_sub_8E43
    bcs b12_loc_8CCD
    lda $00
    beq b12_loc_8CAB
b12_loc_8C88:
    jsr b12_sub_8DCB
    lda $0400
    cmp #$0A
    bcc b12_loc_8CA1
    cmp #$0E
    beq b12_loc_8CA1
    lda pad1_held
    and #$C0
    beq b12_loc_8C9E
    lda #$01
b12_loc_8C9E:
    jsr sub_DABB
b12_loc_8CA1:
    lda #$00
    sta $05A0
    sta $05C0
    beq b12_loc_8CCD
b12_loc_8CAB:
    lda pad1_held
    and #$10
    beq b12_loc_8CCD
    lda area
    cmp #$0A
    beq b12_loc_8CCD
    jsr b12_sub_8D7B
    jsr sub_DB22
    lda $00
    beq b12_loc_8CCD
    cmp #$0E
    beq b12_loc_8CCD
    jsr b12_sub_8DCB
    lda #$0B
    jsr sub_DABB
b12_loc_8CCD:
    sec
    lda $0520
    sbc $2F
    php
    bpl b12_loc_8CDB
    clc
    eor #$FF
    adc #$01
b12_loc_8CDB:
    ldy $0540
    cpy $30
    beq b12_loc_8CE5
    sec
    sbc #$10
b12_loc_8CE5:
    plp
    bpl b12_loc_8D2F
b12_loc_8CE8:
    sta $00
    lda $1C
    cmp #$02
    beq b12_loc_8D2C
    lda $0540
    bmi b12_loc_8D22
    lda #$00
    sta $01
    lda $0540
    cmp $1B
    beq b12_loc_8D04
    lda #$10
    sta $01
b12_loc_8D04:
    lda $1C
    cmp #$02
    beq b12_loc_8D22
    lda $56
    and #$02
    bne b12_loc_8D22
    sec
    lda $0520
    sbc $1A
    sec
    sbc $01
    cmp #$60
    bcs b12_loc_8D22
    lda $00
    jsr sub_C0FC
b12_loc_8D22:
    lda $1C
    and #$01
    beq b12_loc_8D2C
    lda #$01
    sta $5F
b12_loc_8D2C:
    jmp b12_loc_8D5B
b12_loc_8D2F:
    sta $00
    lda $1C
    cmp #$02
    beq b12_loc_8D5B
    lda $56
    and #$02
    bne b12_loc_8D51
    lda $0540
    bmi b12_loc_8D51
    sec
    lda $0520
    sbc $1A
    cmp #$60
    bcc b12_loc_8D51
    lda $00
    jsr sub_C105
b12_loc_8D51:
    lda $1C
    and #$01
    beq b12_loc_8D5B
    lda #$00
    sta $5F
b12_loc_8D5B:
    sec
    lda $05A0
    sbc $32
    sta $05A0
    lda $05C0
    sbc $33
    sta $05C0
    cmp #$FB
    bne b12_loc_8D7A
    lda #$FC
    sta $05C0
    lda #$00
    sta $05A0
b12_loc_8D7A:
    rts

b12_sub_8D7B:
    lda $0520
    cmp #$F0
    bcc b12_loc_8D87
    sbc #$10
    sta $0520
b12_loc_8D87:
    ldx #$00
    lda #$10

b12_sub_8D8B:
    sta $0A
    sec
    lda $0520,x
    sbc $0A
    bcs b12_loc_8D98
    sbc #$0F
    clc
b12_loc_8D98:
    sta $0A
    lda $0540,x
    sbc #$00
    sta $0B
    bpl b12_loc_8DA9
    lda #$00
    sta $0A
    sta $0B
b12_loc_8DA9:
    rts

b12_sub_8DAA:
    sta $0A
    clc
    lda $0520,x
    adc $0A
    cmp #$F0
    bcc b12_loc_8DB9
    adc #$0F
    sec
b12_loc_8DB9:
    sta $0A
    lda $0540,x
    adc #$00
    sta $0B
    bpl b12_loc_8DCA
    lda #$00
    sta $0A
    sta $0B
b12_loc_8DCA:
    rts

b12_sub_8DCB:
    lda $0520
    and #$F8
    sta $0520
    lda #$00
    sta $0500
    rts

b12_sub_8DD9:
    lda $5D
    beq b12_loc_8E32
    ldx #$0F
b12_loc_8DDF:
    ldy $0166,x
    beq b12_loc_8E2F
    lda $0176,x
    cmp b12_dat_8E38,y
    bcc b12_loc_8E2F
    sec
    lda $0530,x
    sbc $0520
    bcs b12_loc_8DF8
    sec
    sbc #$10
b12_loc_8DF8:
    cmp b12_dat_8E33,y
    beq b12_loc_8DFF
    bcs b12_loc_8E2F
b12_loc_8DFF:
    sec
    lda $0530,x
    sbc b12_dat_8E33,y
    bcs b12_loc_8E0B
    sbc #$0F
    clc
b12_loc_8E0B:
    sta $01
    sta $0520
    lda $0550,x
    sbc #$00
    sta $0540
    lda $0570,x
    sta $62
    lda $0590,x
    sta $63
    lda $0430,x
    sta $61
    txa
    ora #$10
    sta $64
    jmp b12_loc_8EF5
b12_loc_8E2F:
    dex
    bpl b12_loc_8DDF
b12_loc_8E32:
    clc
b12_dat_8E33:
    rts
    .byte $20,$1A,$1F,$22
b12_dat_8E38:
    .byte $1E,$1C,$16,$1B,$1E
b12_dat_8E3D:
    .byte $1A,$22,$2C,$21,$24,$20

b12_sub_8E43:
    lda $5E
    beq b12_loc_8E6F
    ldx #$0F
b12_loc_8E49:
    ldy $0166,x
    beq b12_loc_8E6C
    lda $0176,x
    cmp b12_dat_8E33,y
    bcc b12_loc_8E6C
    sec
    lda $0530,x
    sbc $0520
    bcs b12_loc_8E62
    sec
    sbc #$10
b12_loc_8E62:
    cmp b12_dat_8E3D,y
    beq b12_loc_8E69
    bcs b12_loc_8E6C
b12_loc_8E69:
    jmp b12_loc_8DFF
b12_loc_8E6C:
    dex
    bpl b12_loc_8E49
b12_loc_8E6F:
    clc
    rts

b12_sub_8E71:
    ldx area
    lda b12_dat_8EA2,x
    bne b12_loc_8E94
    lda $34
    cmp #$0E
    bne b12_loc_8E82
    lda #$00
    sta $34
b12_loc_8E82:
    lda $35
    cmp #$0E
    bne b12_loc_8E8C
    lda #$00
    sta $35
b12_loc_8E8C:
    ora $34
    bne b12_loc_8E92
    sta $00
b12_loc_8E92:
    clc
    rts
b12_loc_8E94:
    tax
    lda b12_tbl_8EB9,x
    sta $0C
    lda b12_tbl_8EC2,x
    sta $0D
    jmp ($0C)
b12_dat_8EA2:
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$01,$00,$04,$09,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
b12_tbl_8EB9:
    .byte <loc_CC00,<b12_loc_8ECC,<b12_loc_8F2C,<b12_loc_8FA5,<b12_loc_8FBE,<b12_loc_9071,<b12_loc_906C,<b12_loc_908F
    .byte <b12_loc_908F
b12_tbl_8EC2:
    .byte >loc_CC00,>b12_loc_8ECC,>b12_loc_8F2C,>b12_loc_8FA5,>b12_loc_8FBE,>b12_loc_9071,>b12_loc_906C,>b12_loc_908F
    .byte >b12_loc_908F
    .byte $90
b12_loc_8ECC:
    lda $4E
    lsr a
    and #$0F
    sta $01
    lda $4E
    and #$20
    bne b12_loc_8EE2
    clc
    lda $01
    eor #$0F
    adc #$01
    sta $01
b12_loc_8EE2:
    clc
    lda #$81
    adc $01
    sta $01
    lda $0540
    bmi b12_loc_8F2A
    lda $0520
    cmp #$80
    bcc b12_loc_8F2A
b12_loc_8EF5:
    lda $0400
    cmp #$0A
    bcc b12_loc_8F12
    cmp #$0E
    beq b12_loc_8F12
    lda $0520
    cmp $01
    bcc b12_loc_8F2A
    lda pad1_held
    and #$C0
    beq b12_loc_8F0F
    lda #$01
b12_loc_8F0F:
    jsr sub_DABB
b12_loc_8F12:
    lda $01
    sta $0520
    lda #$02
    sta $35
    sta $34
    lda #$00
    sta $05A0
    sta $05C0
    sta $0500
    sec
    rts
b12_loc_8F2A:
    clc
    rts
b12_loc_8F2C:
    sec
    lda $0520
    sbc $1A
    sta $01
    lda $0540
    beq b12_loc_8FA3
    cmp $1B
    bcc b12_loc_8FA3
    beq b12_loc_8F46
    sec
    lda $01
    sbc #$10
    sta $01
b12_loc_8F46:
    lda $01
    cmp #$81
    bcc b12_loc_8FA3
    ldy #$00
    sty $00
    cmp #$90
    bcc b12_loc_8F93
    ldy $0400
    cpy #$0A
    bcc b12_loc_8F5F
    cmp #$98
    bcc b12_loc_8F93
b12_loc_8F5F:
    lda $70
    bne b12_loc_8F93
    clc
    lda $04C0
    adc #$08
    and #$F0
    lsr a
    lsr a
    lsr a
    tay
    lda dat_F538,y
    and $6E
    bne b12_loc_8F7D
    lda dat_F539,y
    and $6F
    beq b12_loc_8F81
b12_loc_8F7D:
    lda #$01
    sta $70
b12_loc_8F81:
    sec
    lda $01
    sbc #$98
    sta $01
    sec
    lda $0520
    sbc $01
    sta $01
    jmp b12_loc_8EF5
b12_loc_8F93:
    lda $01
    cmp #$B0
    bcc b12_loc_8F9D
    lda #$80
    sta $70
b12_loc_8F9D:
    lda #$00
    sta $34
    sta $35
b12_loc_8FA3:
    clc
    rts
b12_loc_8FA5:
    lda $0540
    cmp #$01
    bne b12_loc_8FBB
    lda $0620
    cmp #$81
    bcc b12_loc_8FBB
    lda #$00
    sta $00
    sta $34
    sta $35
b12_loc_8FBB:
    rts
b12_loc_8FBC:
    clc
    rts
b12_loc_8FBE:
    lda #$00
    sta $042B
    lda $34
    ora $35
    beq b12_loc_8FBC
    lda $34
    beq b12_loc_8FE3
    cmp #$0E
    beq b12_loc_8FE3
    cmp #$05
    bne b12_loc_8FBC
    lda $35
    beq b12_loc_8FF3
    cmp #$0E
    beq b12_loc_8FF3
    cmp #$05
    beq b12_loc_8FF3
    bne b12_loc_8FBC
b12_loc_8FE3:
    lda $35
    beq b12_loc_8FEF
    cmp #$05
    beq b12_loc_8FF3
    cmp #$0E
    bne b12_loc_8FBC
b12_loc_8FEF:
    ldx #$80
    bne b12_loc_8FF5
b12_loc_8FF3:
    ldx #$1A
b12_loc_8FF5:
    lda $0400
    cmp #$0A
    bcc b12_loc_9009
    sec
    lda $0520
    sbc $59
    lda $0540
    sbc $5A
    bcc b12_loc_906C
b12_loc_9009:
    stx $05A0
    lda #$FF
    sta $05C0
    lda $0400
    cmp #$0A
    bcc b12_loc_9021
    cmp #$0E
    beq b12_loc_9021
    lda #$00
    jsr sub_DABB
b12_loc_9021:
    lda $0420
    and #$40
    sta $044B
    lda #$80
    sta $042B
    lda #$AE
    sta $040B
    lda $04C0
    sta $04CB
    lda $04E0
    sta $04EB
    lda $0520
    sta $052B
    lda $0540
    sta $054B
    ldx #$0B
    lda #$0E
    sta $0B
    clc
    jsr sub_E0AF
    lda $046B
    cmp #$03
    bcc b12_loc_9064
    lda #$00
    sta $046B
    sta $048B
b12_loc_9064:
    lda #$02
    sta $35
    sta $34
    sec
    rts
b12_loc_906C:
    lda #$00
    sta $042B
b12_loc_9071:
    ldx #$01
b12_loc_9073:
    lda $34,x
    cmp #$0E
    beq b12_loc_907D
    cmp #$05
    bne b12_loc_9081
b12_loc_907D:
    lda #$00
    sta $34,x
b12_loc_9081:
    dex
    bpl b12_loc_9073
    lda $34
    ora $35
    bne b12_loc_908E
    lda #$00
    sta $00
b12_loc_908E:
    rts
b12_loc_908F:
    lda $0440
    bpl b12_loc_90CB
    lda $0620
    cmp #$30
    bcs b12_loc_90CB
    ldx area
    cpx #$05
    beq b12_loc_90C3
    cmp #$28
    bcs b12_loc_90AA
    lda #$80
    sta $70
    rts
b12_loc_90AA:
    lda $04E0
    bne b12_loc_90BA
    lda $04C0
    and #$E0
    cmp #$80
    beq b12_loc_90CB
    bne b12_loc_90C3
b12_loc_90BA:
    lda $04C0
    and #$E0
    cmp #$40
    beq b12_loc_90CB
b12_loc_90C3:
    lda #$FF
    sta $05A0
    sta $05C0
b12_loc_90CB:
    rts
b12_loc_90CC:
    lda $0540
    bmi b12_loc_90D8
    lda $0520
    cmp #$80
    bcs b12_loc_90E1
b12_loc_90D8:
    lda #$00
    sta $59
    sta $5A
    jmp b12_loc_8FBE
b12_loc_90E1:
    lda #$00
    sta $042B
    jmp b12_loc_8ECC

b12_sub_90E9:
    ldx area
    lda b12_dat_90F4,x
    bne b12_loc_90F1
    rts
b12_loc_90F1:
    jmp b12_loc_911C
b12_dat_90F4:
    .byte $00,$00,$00,$00,$00,$07,$00,$08,$00,$00,$06,$06,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00

b12_sub_910C:
    lda $0560
    ora $0580
    beq b12_loc_9114
b12_loc_9114:
    ldx area
    lda b12_dat_912A,x
    bne b12_loc_911C
    rts
b12_loc_911C:
    tax
    lda b12_tbl_8EB9,x
    sta $0C
    lda b12_tbl_8EC2,x
    sta $0D
    jmp ($0C)
b12_dat_912A:
    .byte $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$05,$05,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
b12_tbl_9142:
    .byte <b12_loc_82B0,<b12_loc_82EB,<b12_loc_82DF,<b12_loc_831A,<b12_loc_8390,<b12_loc_8390,<b12_loc_8390,<b12_loc_8390
    .byte <b12_loc_8390,<b12_loc_831E,<b12_loc_8436,<b12_loc_859A,<b12_loc_8337,<b12_loc_85FA,<b12_loc_8611,<b12_loc_86D2
    .byte <b12_loc_86ED,<b12_loc_878B,<b12_loc_878B,<b12_loc_87A4,<b12_loc_879A,<b12_loc_87CC,<b12_loc_87E8,<b12_loc_881D
    .byte <b12_loc_8832,<b12_loc_8868
    .byte $7C,$7C,$7C,$7C,$7C,$7C
b12_tbl_9162:
    .byte >b12_loc_82B0,>b12_loc_82EB,>b12_loc_82DF,>b12_loc_831A,>b12_loc_8390,>b12_loc_8390,>b12_loc_8390,>b12_loc_8390
    .byte >b12_loc_8390,>b12_loc_831E,>b12_loc_8436,>b12_loc_859A,>b12_loc_8337,>b12_loc_85FA,>b12_loc_8611,>b12_loc_86D2
    .byte >b12_loc_86ED,>b12_loc_878B,>b12_loc_878B,>b12_loc_87A4,>b12_loc_879A,>b12_loc_87CC,>b12_loc_87E8,>b12_loc_881D
    .byte >b12_loc_8832,>b12_loc_8868
    .byte $88,$88,$88,$88,$88,$88

b12_sub_9182:
    lda $1C
    cmp #$01
    beq b12_loc_91BD
    sec
    lda $18
    sbc #$80
    and #$F0
    sta $08
    lda $19
    sbc #$00
    sta $09
    bpl b12_loc_919F
    lda #$00
    sta $08
    sta $09
b12_loc_919F:
    ldy #$00
b12_loc_91A1:
    lda $0780,y
    and #$0F
    cmp $09
    bcc b12_loc_91B5
    bne b12_loc_91BA
    lda $0780,y
    and #$F0
    cmp $08
    bcs b12_loc_91BA
b12_loc_91B5:
    iny
    cpy #$20
    bne b12_loc_91A1
b12_loc_91BA:
    sty $4C
    rts
b12_loc_91BD:
    sec
    lda $1A
    sbc #$80
    and #$F0
    sta $08
    lda $1B
    sbc #$00
    sta $09
    bpl b12_loc_91D4
    lda #$00
    sta $08
    sta $09
b12_loc_91D4:
    ldy #$00
b12_loc_91D6:
    lda $07A0,y
    and #$0F
    cmp $09
    bcc b12_loc_91EA
    bne b12_loc_91EF
    lda $07A0,y
    and #$F0
    cmp $08
    bcs b12_loc_91EF
b12_loc_91EA:
    iny
    cpy #$20
    bne b12_loc_91D6
b12_loc_91EF:
    sty $4C
    rts
    .byte $BD,$E0,$05,$10,$10,$A9,$40,$9D,$00,$04,$20,$E8,$E0,$A9,$01,$9D
    .byte $21,$04,$4C,$74,$E3,$BC,$40,$06,$D0,$45,$BD,$40,$05,$10,$0B,$A9
    .byte $02,$9D,$40,$06,$A9,$32,$9D,$06,$01,$60,$BD,$06,$01,$D0,$19,$9D
    .byte $60,$05,$9D,$C0,$05,$A9,$03,$9D,$80,$05,$A9,$40,$9D,$06,$01,$A5
    .byte $B0,$29,$7F,$69,$7E,$9D,$A0,$05,$20,$E2,$99,$D0,$11,$A9,$48,$9D
    .byte $A0,$05,$A5,$B0,$29,$1F,$69,$01,$9D,$06,$01,$FE,$40,$06,$60,$88
    .byte $D0,$0C,$20,$F6,$DE,$DE,$06,$01,$D0,$F4,$DE,$40,$06,$60,$88,$D0
    .byte $31,$DE,$06,$01,$D0,$2B,$BD,$16,$01,$C9,$06,$90,$05,$A9,$00,$9D
    .byte $16,$01,$A8,$B9,$CB,$92,$9D,$C0,$04,$A9,$00,$9D,$E0,$04,$9D,$20
    .byte $05,$9D,$40,$05,$A9,$80,$9D,$A0,$05,$A9,$FE,$9D,$C0,$05,$FE,$40
    .byte $06,$60,$20,$FC,$DE,$20,$34,$E0,$BC,$16,$01,$B9,$D1,$92,$DD,$20
    .byte $05,$B0,$EE,$9D,$20,$05,$FE,$16,$01,$A9,$41,$20,$29,$E2,$A9,$00
    .byte $9D,$40,$06,$E8,$8A,$29,$0F,$AA,$A0,$43,$20,$AF,$DE,$A6,$00,$A9
    .byte $08,$85,$0B,$20,$D2,$E0,$4C,$80,$E2,$C8,$10,$48,$E4,$20,$88,$50
    .byte $60,$78,$80,$A0,$A0,$20,$FC,$DE,$BD,$E0,$05,$10,$03,$4C,$F7,$91
    .byte $A9,$00,$9D,$80,$04,$9D,$A0,$05,$9D,$60,$05,$BD,$20,$04,$29,$08
    .byte $F0,$19,$AD,$40,$05,$D0,$13,$AD,$20,$05,$C9,$C8,$B0,$0C,$A9,$83
    .byte $9D,$20,$04,$DE,$00,$04,$E8,$5E,$20,$04,$60,$BD,$40,$05,$D0,$07
    .byte $BD,$20,$05,$C9,$B8,$B0,$EC,$BD,$36,$01,$A8,$2A,$2A,$2A,$29,$03
    .byte $9D,$60,$04,$98,$29,$0F,$A8,$BD,$C1,$04,$9D,$C0,$04,$BD,$E1,$04
    .byte $9D,$E0,$04,$BD,$21,$05,$9D,$20,$05,$BD,$41,$05,$9D,$40,$05,$B9
    .byte $60,$93,$9D,$C0,$05,$B9,$6B,$93,$A8,$29,$3F,$9D,$80,$05,$98,$29
    .byte $40,$5D,$41,$04,$29,$40,$09,$83,$9D,$20,$04,$4C,$BF,$DE,$FE,$06
    .byte $0E,$16,$16,$12,$1A,$12,$11,$0E,$16,$00,$00,$00,$00,$42,$00,$00
    .byte $4C,$00,$05,$44,$A9,$01,$85,$6A,$BD,$40,$04,$30,$01,$60,$5E,$20
    .byte $04,$A2,$0E,$A0,$41,$4C,$AF,$DE,$20,$FC,$DE,$BD,$E0,$05,$10,$03
    .byte $4C,$12,$95,$BC,$60,$04,$B9,$B0,$93,$9D,$35,$01,$BD,$60,$04,$C9
    .byte $02,$B0,$01,$60,$A9,$00,$9D,$40,$06,$A9,$46,$4C,$29,$E2,$00,$01
    .byte $03,$20,$FC,$DE,$BD,$E0,$05,$10,$03,$4C,$12,$95,$BC,$60,$04,$B9
    .byte $FE,$93,$9D,$35,$01,$BD,$60,$04,$C9,$03,$F0,$09,$C9,$05,$D0,$11
    .byte $A9,$46,$4C,$29,$E2,$BD,$80,$04,$D0,$07,$A0,$49,$20,$93,$DE,$90
    .byte $01,$60,$BD,$20,$04,$A6,$00,$29,$40,$1D,$20,$04,$9D,$20,$04,$A9
    .byte $08,$9D,$C0,$05,$A9,$14,$9D,$80,$05,$4C,$BF,$DE,$03,$04,$04,$05
    .byte $05,$03,$20,$FC,$DE,$BD,$E0,$05,$10,$03,$4C,$12,$95,$BC,$60,$04
    .byte $B9,$32,$94,$9D,$35,$01,$BD,$60,$04,$C9,$05,$F0,$09,$C9,$06,$D0
    .byte $0A,$A9,$46,$4C,$29,$E2,$BD,$80,$04,$F0,$01,$60,$E8,$4C,$39,$95
    .byte $03,$42,$42,$42,$03,$86,$03,$20,$FC,$DE,$BD,$E0,$05,$10,$03,$4C
    .byte $12,$95,$BC,$60,$04,$B9,$07,$95,$9D,$35,$01,$BC,$60,$04,$C0,$03
    .byte $90,$57,$D0,$56,$BD,$80,$04,$D0,$40,$9D,$60,$05,$9D,$80,$05,$9D
    .byte $A0,$05,$A9,$05,$9D,$C0,$05,$20,$80,$E2,$A5,$0A,$20,$1F,$E3,$C9
    .byte $20,$B0,$0D,$20,$C2,$E1,$E6,$09,$D0,$06,$A5,$08,$C9,$E0,$90,$0B
    .byte $DE,$C0,$05,$FE,$80,$05,$A9,$5E,$9D,$60,$05,$A9,$10,$85,$0B,$20
    .byte $D2,$E0,$46,$B0,$D0,$13,$4C,$B1,$E2,$A9,$01,$9D,$80,$04,$20,$34
    .byte $E0,$BD,$C0,$05,$10,$03,$FE,$60,$04,$60,$C0,$04,$D0,$1B,$A9,$00
    .byte $9D,$80,$04,$A9,$10,$85,$30,$A9,$08,$85,$2F,$20,$2F,$DF,$A5,$06
    .byte $F0,$06,$FE,$60,$04,$FE,$40,$06,$60,$C0,$07,$90,$FB,$BD,$40,$06
    .byte $C9,$02,$F0,$0B,$C9,$05,$F0,$07,$C9,$08,$D0,$CD,$4C,$12,$95,$20
    .byte $80,$E2,$A9,$18,$85,$0C,$85,$0D,$A9,$01,$85,$0E,$A9,$30,$85,$0F
    .byte $20,$2F,$E3,$A0,$45,$90,$07,$A5,$B0,$29,$0E,$F0,$01,$88,$98,$FE
    .byte $40,$06,$4C,$29,$E2,$03,$42,$42,$05,$08,$09,$09,$42,$42,$03,$60
    .byte $BD,$40,$04,$29,$C0,$9D,$40,$04,$A9,$47,$20,$29,$E2,$CA,$A9,$40
    .byte $4C,$29,$E2,$FE,$40,$06,$10,$09,$BD,$40,$04,$30,$04,$5E,$20,$04
    .byte $60,$20,$56,$D4,$4C,$BF,$DE,$A5,$4A,$48,$A9,$1E,$85,$4A,$A9,$03
    .byte $85,$03,$A0,$48,$20,$93,$DE,$B0,$15,$A6,$00,$A4,$03,$B9,$64,$95
    .byte $9D,$20,$04,$B9,$68,$95,$A8,$20,$51,$D3,$C6,$03,$10,$E4,$68,$85
    .byte $4A,$60,$99,$D9,$99,$D9,$0E,$0F,$0F,$0E,$20,$56,$D4,$FE,$40,$06
    .byte $BD,$40,$06,$C9,$0C,$90,$03,$5E,$20,$04,$60
b12_loc_957D:
    dec $0126,x
    beq b12_loc_9583
    rts
b12_loc_9583:
    lda #$00
    sta $09
    lda #$A0
    sta $08
b12_loc_958B:
    lda $04C0
    sta $0A
    lda $04E0
    sta $0B
    lda $0640,x
    inc $0640,x
    and #$03
    pha
    tay
    lda b12_dat_95CC,y
    sta $0126,x
    lda #$00
    sta $0136,x
    ldy #$4C
    jsr sub_DE67
    pla
    bcs b12_loc_95CB
    ldx $00
    tay
    lda b12_dat_95D0,y
    sta $0580,x
    tya
    ldy #$9B
    lsr a
    bcc b12_loc_95C3
    ldy #$DB
b12_loc_95C3:
    tya
    sta $0420,x
    jsr sub_DFF3
    clc
b12_loc_95CB:
    rts
b12_dat_95CC:
    .byte $6A,$88,$6A,$88
b12_dat_95D0:
    .byte $30,$48,$48,$30,$BD,$20,$04,$29,$08,$D0,$08,$FE,$26,$01,$A9,$A0
    .byte $9D,$20,$04,$AD,$40,$05,$C9,$03,$F0,$05,$C9,$04,$F0,$08,$60,$AC
    .byte $20,$05,$C0,$30,$90,$F8,$DE,$26,$01,$D0,$F3,$AD,$20,$05,$85,$08
    .byte $AD,$40,$05,$85,$09,$20,$8B,$95,$B0,$E4,$A9,$44,$85,$0B,$4C,$A6
    .byte $E0
b12_loc_9611:
    lda $0420,x
    and #$08
    beq b12_loc_9637
    lda #$93
    sta $0420,x
    lda #$A7
    sta $05A0,x
    lda #$04
    sta $05C0,x
    lda #$B8
    sta $0560,x
    lda #$00
    sta $0580,x
    jsr sub_E280
    jmp b12_loc_96F3
b12_loc_9637:
    jsr sub_D54A
    bcs b12_loc_9672
    lda $0640,x
    bmi b12_loc_965F
    jsr sub_D456
    bcc b12_loc_965F
    jsr sub_E277
    lda $0460,x
    sta $0106,x
    lda $0480,x
    sta $0116,x
    lda #$14
    sta $0640,x
    lda #$4D
    jmp sub_E229
b12_loc_965F:
    jsr sub_DEBF
    lda $0460,x
    cmp #$11
    bne b12_loc_9671
    lda $0480,x
    bne b12_loc_9671
    jmp b12_loc_96F3
b12_loc_9671:
    rts
b12_loc_9672:
    lsr $0420,x
    jmp sub_E0E8
b12_loc_9678:
    jsr sub_D54A
    bcs b12_loc_9672
    dec $0640,x
    bpl b12_loc_9691
    dec $0400,x
    lda $0106,x
    sta $0460,x
    lda $0116,x
    sta $0480,x
b12_loc_9691:
    rts
b12_loc_9692:
    lda $0420,x
    and #$08
    beq b12_loc_96A1
    lda #$A0
    sta $0420,x
    inc $0126,x
b12_loc_96A1:
    ldy $04E0
    dey
    bne b12_loc_96B2
    lda $04C0
    cmp #$10
    bcc b12_loc_96B2
    cmp #$A8
    bcc b12_loc_96B3
b12_loc_96B2:
    rts
b12_loc_96B3:
    dec $0126,x
    bne b12_loc_96B2
    lda #$A8
    sta $08
    lda #$01
    sta $09
    jmp b12_loc_958B
    .byte $BD,$40,$04,$10,$09,$20,$E9,$E1,$A5,$0A,$C9,$C0,$B0,$01,$60,$A9
    .byte $01,$85,$6A,$05,$56,$85,$56,$A0,$0F,$B9,$10,$04,$C9,$50,$F0,$05
    .byte $A9,$00,$99,$30,$04,$88,$10,$F1,$A9,$72,$4C,$29,$E2
b12_loc_96F0:
    jmp sub_DEBF
b12_loc_96F3:
    ldy #$03
b12_loc_96F5:
    sty $02
    ldy #$51
    jsr sub_DE93
    bcs b12_loc_9722
    ldy $02
    ldx $00
    lda b12_dat_9723,y
    sta $0420,x
    lda b12_dat_9727,y
    sta $0560,x
    lda #$00
    sta $0580,x
    lda #$22
    sta $05A0,x
    lda #$02
    sta $05C0,x
    ldx $4A
    dey
    bpl b12_loc_96F5
b12_loc_9722:
    rts
b12_dat_9723:
    .byte $90,$D0,$90,$D0
b12_dat_9727:
    .byte $59,$59,$B3,$B3
b12_loc_972B:
    lda $0420,x
    and #$08
    beq b12_loc_9741
    lda #$A0
    sta $0420,x
    lda #$B0
    sta $0106,x
    lda #$04
    sta $0116,x
b12_loc_9741:
    ldy $0640,x
    beq b12_loc_9756
    dey
    beq b12_loc_9764
    dey
    beq b12_loc_977F
    dey
    beq b12_loc_9756
    dey
    beq b12_loc_9764
    dey
    beq b12_loc_9764
    rts
b12_loc_9756:
    dec $0106,x
    bne b12_loc_9763
    dec $0116,x
    bpl b12_loc_9763
    inc $0640,x
b12_loc_9763:
    rts
b12_loc_9764:
    ldy $0126,x
    jsr b12_sub_979A
    bcs b12_loc_9763
    sta $0136,x
    inc $0126,x
    inc $0640,x
    lda planet
    bne b12_loc_977E
    lda #$06
    sta $0640,x
b12_loc_977E:
    rts
b12_loc_977F:
    ldy $0136,x
    lda $0420,y
    bpl b12_loc_9791
    lda $0400,y
    sec
    sbc #$53
    cmp #$05
    bcc b12_loc_9763
b12_loc_9791:
    lda #$3C
    sta $0106,x
    inc $0640,x
    rts

b12_sub_979A:
    lda $1A
    sta $08
    lda $1B
    sta $09
    clc
    lda $18
    adc b12_dat_97C7,y
    sta $0A
    lda $19
    adc #$00
    sta $0B
    ldy #$53
    jsr sub_DE67
    bcs b12_loc_97C6
    ldy $00
    lsr $B0
    lda #$20
    bcs b12_loc_97C1
    lda #$38
b12_loc_97C1:
    sta $0106,y
    tya
    clc
b12_loc_97C6:
    rts
b12_dat_97C7:
    .byte $B0,$40,$D0
b12_loc_97CA:
    jsr sub_E280
    jsr sub_DEFC
    lsr $00
    bne b12_loc_9809
    lda $0420,x
    and #$08
    beq b12_loc_980E
    lda #$FD
    sta $05C0,x
    jsr sub_DEBF
    lda $0440,x
    bpl b12_loc_9808
    lda $0620,x
    cmp $0106,x
    bcc b12_loc_9808
    lda #$3C
    sta $0106,x
    lda $0420,x
    and #$F3
    sta $0420,x
    lda $B0
    and #$03
    tay
    lda b12_dat_98CE,y
    sta $0116,x
b12_loc_9808:
    rts
b12_loc_9809:
    lda #$56
    jmp sub_E229
b12_loc_980E:
    lda $0440,x
    bpl b12_loc_9836
    dec $0106,x
    bne b12_loc_9808
    lda $0126,x
    cmp #$03
    bcc b12_loc_9836
    lda #$00
    sta $0126,x
    sta $0136,x
    lda $0420,x
    ora #$04
    eor #$40
    sta $0420,x
    lda #$55
    jmp sub_E229
b12_loc_9836:
    ldy #$02
    lda $0540,x
    bmi b12_loc_985C
    cmp $1B
    bcc b12_loc_985C
    bne b12_loc_984A
    lda $0520,x
    cmp $1A
    bcc b12_loc_985C
b12_loc_984A:
    lda $0440,x
    bpl b12_loc_985A
    lda $0620,x
    cmp #$10
    bcc b12_loc_985C
    cmp #$58
    bcc b12_loc_9867
b12_loc_985A:
    ldy #$00
b12_loc_985C:
    sty $00
    lda $0440,x
    bpl b12_loc_988A
    tya
    jmp b12_loc_986B
b12_loc_9867:
    lda $B0
    and #$03
b12_loc_986B:
    sta $00
    lsr $0116,x
    bcc b12_loc_9876
    adc #$03
    sta $00
b12_loc_9876:
    lda $0116,x
    cmp #$0F
    bne b12_loc_988A
    lsr $B0
    lda $B0
    and #$03
    tay
    lda b12_dat_98CE,y
    sta $0116,x
b12_loc_988A:
    ldy $00
    lda b12_dat_98AE,y
    sta $0560,x
    lda b12_dat_98B6,y
    sta $0580,x
    lda b12_dat_98BE,y
    sta $05A0,x
    lda b12_dat_98C6,y
    sta $05C0,x
    lda b12_dat_98D2,y
    sta $0106,x
    inc $0400,x
    rts
b12_dat_98AE:
    .byte $9E,$00,$9E,$9E,$EC,$00,$EC,$EC
b12_dat_98B6:
    .byte $02,$03,$02,$02,$00,$01,$00,$00
b12_dat_98BE:
    .byte $76,$00,$8A,$8A,$61,$00,$9F,$9F
b12_dat_98C6:
    .byte $01,$00,$FE,$FE,$00,$00,$FF,$FF
b12_dat_98CE:
    .byte $F1,$F2,$F4,$F8
b12_dat_98D2:
    .byte $16,$16,$16,$16,$40,$40,$40,$40
b12_loc_98DA:
    lda $0136,x
    bne b12_loc_98FE
    jsr sub_DEF6
    lsr $00
    bne b12_loc_98F9
    dec $0106,x
    beq b12_loc_98EC
    rts
b12_loc_98EC:
    inc $0126,x
    lda #$3C
    sta $0106,x
    lda #$53
    jmp sub_E229
b12_loc_98F9:
    lda #$56
    jmp sub_E229
b12_loc_98FE:
    ldy $0136,x
    lda b12_tbl_990E,y
    sta $08
    lda b12_tbl_9913,y
    sta $09
    jmp ($08)
b12_tbl_990E:
    .byte <b12_loc_9918,<b12_loc_9969,<b12_loc_996F,<b12_loc_99BF,<b12_loc_99D3
b12_tbl_9913:
    .byte >b12_loc_9918,>b12_loc_9969,>b12_loc_996F,>b12_loc_99BF,>b12_loc_99D3
b12_loc_9918:
    jsr sub_DEFC
    lda $0460,x
    cmp #$04
    bcc b12_loc_9968
    lda $0440,x
    ora #$20
    sta $0440,x
    lda #$00
    sta $05C0,x
    jsr sub_E1C2
    lda $08
    jsr sub_E31F
    asl a
    rol $05C0,x
    asl a
    rol $05C0,x
    sta $05A0,x
    ldy $09
    bmi b12_loc_9956
    clc
    eor #$FF
    adc #$01
    sta $05A0,x
    lda $05C0,x
    eor #$FF
    sta $05C0,x
b12_loc_9956:
    lda #$00
    sta $0560,x
    lda #$03
    sta $0580,x
    lda #$40
    sta $0106,x
b12_loc_9965:
    inc $0136,x
b12_loc_9968:
    rts
b12_loc_9969:
    jsr b12_sub_99E2
    beq b12_loc_9965
    rts
b12_loc_996F:
    jsr sub_DEFC
    jsr sub_DFF3
    jsr sub_E1E9
    lda $0420,x
    asl a
    bmi b12_loc_998B
    lda $0B
    bpl b12_loc_99BE
    lda $0A
    cmp #$E0
    bcs b12_loc_99BE
    jmp b12_loc_9995
b12_loc_998B:
    lda $0B
    bmi b12_loc_99BE
    lda $0A
    cmp #$20
    bcc b12_loc_99BE
b12_loc_9995:
    clc
    lda $05A0,x
    eor #$FF
    adc #$01
    sta $05A0,x
    lda $05C0,x
    eor #$FF
    sta $05C0,x
    lda $0420,x
    sta $0420,x
    lda $0440,x
    eor #$64
    sta $0440,x
    lda #$40
    sta $0106,x
    inc $0136,x
b12_loc_99BE:
    rts
b12_loc_99BF:
    lda $0460,x
    cmp #$08
    bne b12_loc_9969
    lda $0420,x
    and #$FB
    sta $0420,x
    lda #$54
    jmp sub_E229
b12_loc_99D3:
    lda #$00
    sta $0136,x
    lda #$3C
    sta $0106,x
    lda #$53
    jmp sub_E229

b12_sub_99E2:
    jsr sub_DEF6
    lda $0106,x
    cmp #$21
    php
    bne b12_loc_99F5
    lda $0420,x
    eor #$40
    sta $0420,x
b12_loc_99F5:
    plp
    bcc b12_loc_9A08
    lda $0560,x
    sbc #$18
    sta $0560,x
    lda $0580,x
    sbc #$00
    jmp b12_loc_9A15
b12_loc_9A08:
    lda $0560,x
    adc #$18
    sta $0560,x
    lda $0580,x
    adc #$00
b12_loc_9A15:
    sta $0580,x
    dec $0106,x
    rts
    .byte $20,$FC,$DE,$BD,$60,$04,$F0,$12,$BD,$E0,$05,$30,$0E,$A9,$01,$9D
    .byte $06,$01,$FE,$26,$01,$A9,$53,$4C,$29,$E2,$60,$BD,$20,$04,$09,$10
    .byte $9D,$20,$04,$FE,$00,$04,$A9,$1C,$9D,$06,$01,$A0,$00,$20,$51,$D3
    .byte $E6,$6A,$A0,$0F,$B9,$10,$04,$C9,$7A,$D0,$05,$A9,$00,$99,$30,$04
    .byte $88,$10,$F1,$4C,$52,$A4,$BD,$40,$04,$29,$EF,$9D,$40,$04,$20,$34
    .byte $E0,$20,$BA,$E2,$A5,$A8,$C9,$02,$D0,$09,$BD,$20,$05,$C9,$92,$90
    .byte $12,$B0,$05,$DE,$06,$01,$D0,$0B,$20,$E8,$E0,$5E,$20,$04,$A9,$00
    .byte $20,$74,$E3,$60
b12_loc_9A90:
    lda $0420,x
    and #$28
    bne b12_loc_9A9F
    lda $0440,x
    bmi b12_loc_9AB9
    jmp b12_loc_9B75
b12_loc_9A9F:
    eor $0420,x
    sta $0420,x
    lda $0440,x
    ora #$20
    sta $0440,x
    lda #$00
    lsr $B0
    bcc b12_loc_9AB5
    lda #$3C
b12_loc_9AB5:
    sta $0106,x
    rts
b12_loc_9AB9:
    lda $0106,x
    beq b12_loc_9AC2
    dec $0106,x
    rts
b12_loc_9AC2:
    lda $0440,x
    and #$DF
    sta $0440,x
    lda $0460,x
    beq b12_loc_9ADE
    jsr sub_D456
    jsr sub_D54A
    bcs b12_loc_9ADF
    lda $0460,x
    cmp #$02
    bcs b12_loc_9AE2
b12_loc_9ADE:
    rts
b12_loc_9ADF:
    inc $0400,x
b12_loc_9AE2:
    jsr sub_E280
b12_loc_9AE5:
    ldy $0400,x
    iny
    tya
    jmp sub_E229
b12_loc_9AED:
    jmp b12_loc_9B75
b12_loc_9AF0:
    lda $0440,x
    bpl b12_loc_9AED
    jsr sub_D456
    jsr sub_D54A
    bcs b12_loc_9AE5
    lda $0460,x
    cmp #$03
    bcs b12_loc_9B07
    jmp sub_E280
b12_loc_9B07:
    cmp #$04
    bne b12_loc_9B13
    lda $0480,x
    bne b12_loc_9B13
    jmp b12_loc_9BB1
b12_loc_9B13:
    rts
b12_loc_9B14:
    lda $0420,x
    and #$20
    beq b12_loc_9B2A
    dec $0106,x
    bne b12_loc_9B29
    ldy $0400,x
    dey
b12_loc_9B24:
    dey
    tya
    jmp sub_E229
b12_loc_9B29:
    rts
b12_loc_9B2A:
    lda $05E0,x
    bmi b12_loc_9B53
    jsr sub_E2BA
    jsr sub_D456
    jsr sub_D54A
    bcc b12_loc_9B3F
    lda #$00
    sta $0116,x
b12_loc_9B3F:
    inc $0116,x
    lda $0116,x
    cmp #$20
    bcc b12_loc_9B29
    lda #$00
    sta $0116,x
    ldy $0400,x
    bne b12_loc_9B24
b12_loc_9B53:
    lda $0440,x
    and #$EF
    sta $0440,x
    lda #$03
    sta $05E0,x
    lda #$B4
    sta $0106,x
    lda $0420,x
    ora #$20
    sta $0420,x
    jsr sub_E0E8
    ldy #$60
    jmp sub_DE93
b12_loc_9B75:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
    bpl b12_loc_9B8F
    cpy #$C0
    bcs b12_loc_9B8F
    lda #$00
    sta $0420,x
    sta a:$F6,x
b12_loc_9B8F:
    rts
b12_loc_9B90:
    lda $0420,x
    and #$08
    beq b12_loc_9B9E
    eor $0420,x
    sta $0420,x
    rts
b12_loc_9B9E:
    lda $0440,x
    bpl b12_loc_9BAA
    jsr sub_DEF6
    lsr $00
    beq b12_loc_9BB0
b12_loc_9BAA:
    jsr sub_E0E8
    lsr $0420,x
b12_loc_9BB0:
    rts
b12_loc_9BB1:
    ldy $0400,x
    clc
    lda $0520,x
    adc $9BCD,y
    sta $08
    lda $0540,x
    adc #$00
    sta $09
    lda $0420,x
    asl a
    bpl b12_loc_9BDB
    sec
    lda $04C0,x
b12_dat_9BCE:
    sbc b12_dat_9BCE,y
    sta $0A
    lda $04E0,x
b12_dat_9BD6:
    sbc #$00
b12_dat_9BD8:
    jmp b12_loc_9BE8
b12_loc_9BDB:
    lda $04C0,x
    adc b12_dat_9BCE,y
    sta $0A
    lda $04E0,x
    adc #$00
b12_loc_9BE8:
    sta $0B
    lda b12_dat_9BCE+1,y
    tay
    jsr sub_DE67
    bcc b12_loc_9BF4
    rts
b12_loc_9BF4:
    ldy $0400,x
    lda $0420,x
    and #$40
    ldx $00
    ora $0420,x
    sta $0420,x
    and #$40
    sta $0440,x
    lda b12_dat_9BCE+7,y
    sta $0560,x
    lda b12_dat_9BD6,y
    sta $0580,x
    lda b12_dat_9BD6+1,y
    sta $05A0,x
    lda b12_dat_9BD8,y
    sta $05C0,x
    lda #$1A
    jmp queue_sound
    .byte $01,$0E,$5B,$00,$0D,$0F,$5F,$00,$00,$01,$00,$00,$B5,$00,$4B,$FF
b12_loc_9C36:
    lda $0460,x
    cmp #$03
    bne b12_loc_9C67
    lda #$40
    sta $0560,x
    lda #$80
    sta $05A0,x
    lda #$00
    sta $05C0,x
    sta $0580,x
    jsr sub_DEF0
    lda #$00
    sta $0480,x
    lda $0440,x
    bpl b12_loc_9C63
    lda $0620,x
    cmp #$28
    bcs b12_loc_9C67
b12_loc_9C63:
    lsr $0420,x
    rts
b12_loc_9C67:
    inc $0640,x
    lda $0640,x
    and #$0F
    bne b12_loc_9C79
    lda $0420,x
    eor #$40
    sta $0420,x
b12_loc_9C79:
    rts
b12_loc_9C7A:
    jsr sub_E277
    lda $0106,x
    beq b12_loc_9C92
    dec $0106,x
    jsr b12_sub_9D1D
    lsr $00
    bne b12_loc_9C8D
    rts
b12_loc_9C8D:
    lda #$65
    jmp sub_E229
b12_loc_9C92:
    ldy $0640,x
    dey
    beq b12_loc_9CC3
    dey
    beq b12_loc_9CC3
    dey
    bne b12_loc_9CA1
    jmp b12_loc_9CED
b12_loc_9CA1:
    jsr sub_E1C2
    lda $08
    jsr sub_E31F
    cmp #$11
    bcs b12_loc_9CB6
    ldy #$00
    lsr $B0
    bcs b12_loc_9CBD
    iny
    bcc b12_loc_9CBD
b12_loc_9CB6:
    ldy #$02
    lda $09
    bmi b12_loc_9CBD
    iny
b12_loc_9CBD:
    tya
    asl a
    asl a
    sta $0136,x
b12_loc_9CC3:
    lda $B0
    and #$03
    clc
    adc $0136,x
    tay
    lda b12_dat_9CDD,y
    ora #$08
    jsr sub_E3C6
    lda #$1E
    sta $0106,x
    inc $0640,x
    rts
b12_dat_9CDD:
    .byte $01,$02,$03,$02,$05,$06,$07,$06,$07,$00,$01,$00,$03,$04,$05,$04
b12_loc_9CED:
    lda #$00
    sta $0640,x
    sta $05A0,x
    sta $05C0,x
    jsr sub_E280
    lda #$10
    sta $0C
    sta $0D
    lda #$00
    sta $0E
    lda #$30
    sta $0F
    jsr sub_E32F
    bcc b12_loc_9D13
    lda #$64
    jmp sub_E229
b12_loc_9D13:
    lda #$00
    sta $0136,x
    lda #$63
    jmp sub_E229

b12_sub_9D1D:
    jsr sub_DEF6
    lda $05E0,x
    bmi b12_loc_9D7C
    lda stage_in_planet
    lsr a
    tay
    lda b12_dat_9D88,y
    cmp $0520,x
    bcs b12_loc_9D39
    lda b12_dat_9D8A,y
    cmp $0520,x
    bcs b12_loc_9D3C
b12_loc_9D39:
    sta $0520,x
b12_loc_9D3C:
    jsr sub_E312
    pha
    lda $0420,x
    asl a
    bmi b12_loc_9D60
    pla
    bmi b12_loc_9D69
    bne b12_loc_9D50
    cpy #$F5
    bcs b12_loc_9D50
    rts
b12_loc_9D50:
    lda $18
    adc #$F4
    sta $04C0,x
    lda $19
    adc #$00
    sta $04E0,x
    sec
    rts
b12_loc_9D60:
    pla
    bmi b12_loc_9D6B
    bne b12_loc_9D69
    cpy #$10
    bcc b12_loc_9D6B
b12_loc_9D69:
    clc
    rts
b12_loc_9D6B:
    clc
    lda $18
    adc #$10
    sta $04C0,x
    lda $19
    adc #$00
b12_dat_9D77:
    sta $04E0,x
    sec
    rts
b12_loc_9D7C:
    pla
    pla
    lda #$65
    jsr sub_E229
    ldy #$60
    jmp sub_DE93
b12_dat_9D88:
    .byte $28,$02
b12_dat_9D8A:
    .byte $98,$84
b12_loc_9D8C:
    lda $0420,x
    and #$08
    bne b12_loc_9E04
    lda $0420,x
    ora #$04
    sta $0420,x
    lda #$06
    sta $0146,x
    lda #$00
    sta $0560,x
    lda #$02
    sta $0580,x
    lda $0460,x
    ora $0480,x
    bne b12_loc_9DC6
    ldy #$61
    jsr sub_DE93
    lda $0136,x
    inc $0136,x
    and #$07
    bne b12_loc_9DC6
    lda #$25
    jsr queue_sound
b12_loc_9DC6:
    ldy $0640,x
    bmi b12_loc_9E1E
    jsr b12_sub_9D1D
    bcs b12_loc_9DEF
    jsr sub_E1E9
    lda $0420,x
    asl a
    bmi b12_loc_9DE4
    lda $0B
    bpl b12_loc_9DEE
    lda $0A
    cmp #$C8
    bcc b12_loc_9DEF
    rts
b12_loc_9DE4:
    lda $0B
    bmi b12_loc_9DEE
    lda $0A
    cmp #$38
    bcs b12_loc_9DEF
b12_loc_9DEE:
    rts
b12_loc_9DEF:
    dec $0146,x
    lda $0420,x
    and #$DB
    sta $0420,x
    ldy #$60
    jsr sub_DE93
    lda #$62
    jmp sub_E229
b12_loc_9E04:
    eor $0420,x
    sta $0420,x
    lda #$FC
    sta $0640,x
    lda stage_in_planet
    lsr a
    bne b12_loc_9E18
    lda #$01
    bne b12_loc_9E1A
b12_loc_9E18:
    lda #$78
b12_loc_9E1A:
    sta $0106,x
    rts
b12_loc_9E1E:
    jsr sub_DEF6
    dec $0106,x
    lda stage_in_planet
    lsr a
    bne b12_loc_9E46
    lda $0106,x
    bne b12_loc_9E45
    inc $0640,x
    ldy $0640,x
    beq b12_loc_9DEF
    lda b12_loc_9D6B+9,y
    sta $0106,x
    lda b12_dat_9D77,y
    sta $0520,x
    jsr sub_E2A9
b12_loc_9E45:
    rts
b12_loc_9E46:
    lda $0420,x
    ora #$20
    sta $0420,x
    lda $0106,x
    bne b12_loc_9E45
    lda $18
    adc #$10
    sta $04C0,x
    lda $19
    adc #$01
    sta $04E0,x
    lda #$00
    sta $0640,x
    lda $0420,x
    and #$DF
    sta $0420,x
    jmp sub_E280
    .byte $E0,$C0,$40,$98,$28,$50,$20,$FC,$DE,$A0,$65,$BD,$E0,$05,$30,$2F
    .byte $BC,$60,$04,$C0,$06,$B0,$1E,$88,$D0,$05,$BD,$80,$04,$F0,$01,$60
    .byte $A0,$6F,$20,$93,$DE,$B0,$F8,$BD,$20,$04,$29,$40,$A6,$00,$1D,$20
    .byte $04,$9D,$20,$04,$60,$A5,$B0,$4A,$90,$05,$A9,$62,$4C,$29,$E2,$A9
    .byte $00,$9D,$36,$01,$A9,$63,$4C,$29,$E2,$BD,$E0,$05,$30,$2A,$BD,$20
    .byte $04,$09,$04,$9D,$20,$04,$BD,$60,$04,$D0,$03,$4C,$1D,$9D,$BD,$20
    .byte $04,$29,$FB,$9D,$20,$04,$BD,$06,$01,$38,$E9,$08,$B0,$02,$A9,$00
    .byte $9D,$06,$01,$A9,$62,$4C,$29,$E2,$BD,$40,$04,$29,$EF,$9D,$40,$04
    .byte $A9,$80,$9D,$A0,$05,$A9,$FF,$9D,$C0,$05,$20,$34,$E0,$FE,$16,$01
    .byte $BD,$16,$01,$C9,$40,$B0,$01,$60,$A0,$60,$20,$93,$DE,$20,$E8,$E0
    .byte $A9,$00,$4C,$74,$E3
b12_loc_9F16:
    lda $0440,x
    bmi b12_loc_9F1E
    jmp b12_loc_9B75
b12_loc_9F1E:
    lda $0460,x
    cmp #$0D
    bne b12_loc_9F2A
    lda $0480,x
    beq b12_loc_9F2B
b12_loc_9F2A:
    rts
b12_loc_9F2B:
    ldy #$61
    jmp sub_DE93
b12_loc_9F30:
    lda $0420,x
    and #$08
    beq b12_loc_9F45
    lda #$A0
    sta $0420,x
    clc
    lda stage_in_planet
    adc #$69
    tay
    jmp sub_D338
b12_loc_9F45:
    jsr sub_E2DE
    bcc b12_loc_9F4E
    lsr $0420,x
b12_loc_9F4D:
    rts
b12_loc_9F4E:
    lda $0640,x
    inc $0640,x
    and #$7F
    bne b12_loc_9F4D
    lda #$68
    ldy #$03
    jsr sub_E256
    cmp #$02
    bcs b12_loc_9F4D
    inc $0116,x
    lda $0116,x
    and #$03
    sta $00
    jsr sub_EFBD
    lda $0520
    sbc #$20
    and #$F8
    sta $08
    lda $0540
    sbc #$00
    sta $09
    ldy #$68
    jmp sub_DE67
b12_loc_9F85:
    jsr sub_E2CF
    bcc b12_loc_9F8E
    lsr $0420,x
b12_loc_9F8D:
    rts
b12_loc_9F8E:
    lda $0420,x
    and #$20
    beq b12_loc_9FC5
    lda #$B3
    sta $0420,x
    lda #$FC
    sta $05C0,x
    lda #$01
    sta $2F
    lda #$10
    sta $30
    jsr sub_DF2F
    lda $06
    beq b12_loc_9F8D
    cmp #$01
    beq b12_loc_9FBD
    cmp #$07
    beq b12_loc_9FBD
    lda #$04
    sta $0B
    jmp sub_E0AF
b12_loc_9FBD:
    lda #$93
    sta $0420,x
    jmp sub_E280
b12_loc_9FC5:
    ldy $0460,x
    cpy #$0A
    bne b12_loc_9F8D
    lda #$6A
    jmp sub_E229
b12_loc_9FD1:
    lda $0440,x
    bmi b12_loc_9FDA
    lsr $0420,x
    rts
b12_loc_9FDA:
    jsr sub_DEFC
    lsr $00
    beq b12_loc_9FE9
b12_loc_9FE1:
    inc $0400,x
    lda #$21
    jmp queue_sound
b12_loc_9FE9:
    ldy $0460,x
    lda b13_dat_A056,y
    sta $0560,x
    lda $0136,x
    beq b12_loc_9FFC
    dec $0136,x
    bpl $A012
b12_loc_9FFC:
    lda $0116,x
    .byte $D0   ; bne $A052  (continues in bank 13)
