; ========================================================================
; PRG bank 14 (8 KB)  file offset $1C010  runs at $C000-$DFFF  [fixed]
; ========================================================================
.segment "PRG14"


; Map prg_bank_8000 ($A0) at $8000 (R6) and prg_bank_A000 ($A1) at $A000 (R7).
; $A2/$A3 handle an NMI that lands in the middle of a switch.
apply_prg_banks:
    inc $A2
loc_C002:
    lda #$06
    sta mmc3_select_shadow
    sta MMC3_BANK_SELECT
    lda prg_bank_8000
    sta MMC3_BANK_DATA
    lda #$07
    sta mmc3_select_shadow
    sta MMC3_BANK_SELECT
    lda prg_bank_A000
    sta MMC3_BANK_DATA
    lda $A3
    bne loc_C021
    dec $A2
    rts
loc_C021:
    txa
    pha
    tya
    pha
    jsr sub_C610
    pla
    tay
    pla
    tax
    lda #$00
    sta $A3
    beq loc_C002

; Rewrite MMC3 registers R0-R5 (CHR banks) from the copy at $0100-$0105.
restore_mmc3_regs:
    ldx #$00
loc_C034:
    stx MMC3_BANK_SELECT
    lda $0100,x
    sta MMC3_BANK_DATA
    inx
    cpx #$06
    bne loc_C034
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
    rts

; Wait for the next NMI, then read the pads: $10/$11 held, $12/$13 newly pressed, $14/$15 previous.
wait_frame:
    lda #$00
    sta nmi_done
loc_C04C:
    lda nmi_done
    beq loc_C04C
    lda pad1_held
    sta pad1_prev
    lda pad2_held
    sta pad2_prev
    jsr read_joypads
    lda pad1_held
    eor pad1_prev
    and pad1_held
    sta pad1_pressed
    lda pad2_held
    eor pad2_prev
    and pad2_held
    sta pad2_pressed
    rts

sub_C06C:
    jsr wait_frame
    lda $2B
    bne loc_C07C
    jsr sub_C155
    jsr sub_D2CB
    jsr $BFEE                   ; target in a switchable bank
loc_C07C:
    jmp select_game_banks

; Map banks 12/13 (main game logic) at $8000/$A000.
select_game_banks:
    ldx #$0C
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    rts

sub_C08A:
    jsr sub_D6AF
    jmp select_game_banks

sub_C090:
    jsr sub_D6AF
    lda #$05
    sta prg_bank_8000
    jmp apply_prg_banks
loc_C09A:
    ldx #$0A
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    rts

sub_C0A5:
    jsr sub_D6AF
    jmp loc_C09A

sub_C0AB:
    ldx area
    ldy dat_C0D0,x
    bne loc_C0B3
    rts
loc_C0B3:
    lda dat_C0E7,y
    sta $00
    ldx #$00
loc_C0BA:
    lda $0200,x
    cmp $00
    bcc loc_C0C9
    lda $0202,x
    ora #$20
    sta $0202,x
loc_C0C9:
    inx
    inx
    inx
    inx
    bne loc_C0BA
    rts
dat_C0D0:
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$01,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
dat_C0E7:
    .byte $00,$90,$A8

sub_C0EA:
    jsr sub_C155
    jsr $BFFA                   ; target in a switchable bank
    jmp select_game_banks

sub_C0F3:
    jsr sub_C155
    jsr $BFFD                   ; target in a switchable bank
    jmp select_game_banks

sub_C0FC:
    jsr sub_C155
    jsr b11_sub_BFF4
    jmp select_game_banks

sub_C105:
    jsr sub_C155
    jsr $BFF7                   ; target in a switchable bank
    jmp select_game_banks

sub_C10E:
    lda $A7
    sta prg_bank_8000
    lda #$0B
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b11_sub_BFF1
    jmp select_game_banks

sub_C11F:
    jsr sub_C155
    jsr b10_sub_9900
    jmp select_game_banks

sub_C128:
    jsr sub_C155
    jsr b10_sub_9903
    jmp select_game_banks

; (not executed during recorded play)
sub_C131:
    jsr sub_C155
    jsr $9906                   ; target in a switchable bank
    jmp select_game_banks

; (not executed during recorded play)
sub_C13A:
    jsr sub_C155
    jsr $9909                   ; target in a switchable bank
    jmp select_game_banks

; (not executed during recorded play)
sub_C143:
    jsr sub_C155
    jsr $990C                   ; target in a switchable bank
    jmp select_game_banks

sub_C14C:
    jsr sub_C155
    jsr b10_sub_990F
    jmp select_game_banks

sub_C155:
    pha
    txa
    pha
    tya
    pha
    ldx #$0A
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    pla
    tay
    pla
    tax
    pla
    rts

sub_C16A:
    lda #$05
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b05_sub_9300
    jmp select_game_banks

sub_C177:
    jsr sub_DE59
    jmp select_game_banks

sub_C17D:
    jsr sub_DE4B
    jmp select_game_banks

; Read both controllers (P2 into $11, P1 into $10). Bits: A=$01 B=$02 Select=$04 Start=$08
; Up=$10 Down=$20 Left=$40 Right=$80.
read_joypads:
    ldx #$01
    stx JOY1
    dex
    stx JOY1
    inx
loc_C18D:
    ldy #$08
loc_C18F:
    lda JOY1,x
    sta pad1_pressed
    lsr a
    ora pad1_pressed
    lsr a
    ror pad1_held,x
    dey
    bne loc_C18F
    dex
    bpl loc_C18D
    rts

; Queue sound/music id A (16-entry queue at $03D8, length in $4B).
queue_sound:
    ldy sound_queue_len
    cpy #$10
    beq loc_C1AC
    sta sound_queue,y
    inc sound_queue_len
loc_C1AC:
    rts
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

sub_C1ED:
    ldx #$00
    lda #$F8
loc_C1F1:
    sta $0200,x
    inx
    bne loc_C1F1
    rts

sub_C1F8:
    lda $B8
    ora $B9
    ora $BA
    bne loc_C203
    jmp sub_D4FA
loc_C203:
    lda $0429
    bpl loc_C20D
    and #$20
    beq loc_C20D
    rts
loc_C20D:
    lda $85
    bne loc_C24C
    sec
    lda $B7
    sbc #$01
    sta $B7
    bcs loc_C24C
    lda #$40
    sta $B7
    php
    lda $B9
    cmp #$01
    bne loc_C230
    lda $B8
    ora $BA
    bne loc_C230
    lda #$32
    jsr queue_sound
loc_C230:
    lda $B6
    ora #$80
    sta $B6
    ldx #$00
loc_C238:
    plp
    lda $B8,x
    sbc #$00
    sta $B8,x
    bcs loc_C24C
    lda #$09
    sta $B8,x
    php
    inx
    cpx #$03
    bne loc_C238
    plp
loc_C24C:
    rts

sub_C24D:
    lda ppuctrl_shadow
    and #$7F
    sta ppuctrl_shadow
    sta PPUCTRL
    rts

sub_C257:
    lda ppuctrl_shadow
    ora #$80
    sta ppuctrl_shadow
    sta PPUCTRL
    rts

sub_C261:
    lda ppumask_shadow
    and #$E1
    sta ppumask_shadow
    sta PPUMASK
    rts

sub_C26B:
    lda ppumask_shadow
    ora #$1E
    sta ppumask_shadow
    sta PPUMASK
    rts

; NMI: sprite DMA, PPU upload jobs, palette, scroll, then the MMC3 scanline IRQ setup
; (the HUD split). Game logic runs in the main loop, which syncs on wait_frame.
nmi:
    php
    pha
    txa
    pha
    tya
    pha
    lda ppumask_shadow
    and #$F9
    sta PPUMASK
    lda nmi_done
    beq loc_C29B
loc_C286:
    lda PPUSTATUS
    lda $37
    sta PPUSCROLL
    lda $38
    sta PPUSCROLL
    lda ppuctrl_shadow
    sta PPUCTRL
    jmp loc_C2F7
loc_C29B:
    lda PPUSTATUS
    lda #$00
    sta OAMADDR
    lda #$02
    sta OAMDMA
    lda $0300
    ora $44
    bne loc_C2BC
    ldx $68
    beq loc_C2B9
    jsr sub_C769
    jmp loc_C2BF
loc_C2B9:
    jsr sub_C7BD
loc_C2BC:
    jsr upload_palette
loc_C2BF:
    jsr nmi_ppu_jobs
    lda $56
    bpl loc_C2CD
    inc nmi_done
    inc frame_counter
    jmp loc_C286
loc_C2CD:
    lda $1C
    bne loc_C2E0
    lda ppuctrl_shadow
    and #$FD
    sta ppuctrl_shadow
    lda $1B
    and #$01
    asl a
    ora ppuctrl_shadow
    sta ppuctrl_shadow
loc_C2E0:
    lda $18
    sta PPUSCROLL
    sta $37
    lda $1A
    sta PPUSCROLL
    sta $38
    lda ppuctrl_shadow
    sta PPUCTRL
    inc frame_counter
    inc nmi_done
loc_C2F7:
    ldx $39
    lda dat_C3E4,x
    sta MMC3_IRQ_LATCH
    sta MMC3_IRQ_RELOAD
    ldy $A6
    sta MMC3_IRQ_DISABLE,y
    lda tbl_C3CE,x
    sta irq_vector
    lda tbl_C3D9,x
    sta $AF
    jsr restore_mmc3_regs
    tsx
    lda $0107,x
    sta $58
    lda $0106,x
    sta $57
    lda #$C3
    sta $0107,x
    lda #$30
    sta $0106,x
    pla
    tay
    pla
    tax
    pla
    plp
    rti
loc_C330:
    php
    php
    php
    pha
    txa
    pha
    tya
    pha
    tsx
    sec
    lda $57
    sbc #$01
    sta $0105,x
    lda $58
    sbc #$00
    sta $0106,x
    jsr sub_C60C
    lda $04A0
    eor $B0
    adc frame_counter
    lsr a
    sta $B0
    pla
    tay
    pla
    tax
    pla
    plp
    rts
dat_C35C:
    .byte $F3,$F2,$F1,$F0,$E7,$E6,$E5,$E4,$D7,$D6,$D5,$D4,$C7,$C6,$C5,$C4
    .byte $F1,$F2,$F1,$F0,$E5,$E6,$E5,$E4,$D5,$D6,$D5,$D4,$C5,$C6,$C5,$C4
    .byte $F3,$F2,$F1,$F2,$E7,$E6,$E5,$E6,$D7,$D6,$D5,$D6,$C7,$C6,$C5,$C6
    .byte $F1,$F2,$F1,$F2,$E5,$E6,$E5,$E6,$D5,$D6,$D5,$D6,$C5,$C6,$C5,$C6
dat_C39C:
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$04,$04,$04,$04,$04
    .byte $04

; MMC3 scanline IRQ. Dispatches through the pointer in $AE/$AF.
irq:
    pha
    txa
    pha
    tya
    pha
    sta MMC3_IRQ_DISABLE
    sta MMC3_IRQ_ENABLE
    jmp (irq_vector)

sub_C3CB:
    nop
    nop
    rts
tbl_C3CE:
    .byte <loc_C3EF,<loc_C43C,<loc_C49B,<loc_C4D4,<loc_C4F3,<loc_C51F
    .byte $34,$88,$AC,$E5,$4A
tbl_C3D9:
    .byte >loc_C3EF,>loc_C43C,>loc_C49B,>loc_C4D4,>loc_C4F3,>loc_C51F
    .byte $C5,$C5,$C5,$C5,$C5
dat_C3E4:
    .byte $BF,$8F,$17,$8F,$17,$3F,$71,$DF,$BA,$8F,$71
loc_C3EF:
    sta MMC3_IRQ_DISABLE
    ldx #$0B
    ldy #$02
    lda $1C
    and #$01
    beq loc_C400
    ldx #$07
    ldy #$01
loc_C400:
    lda PPUSTATUS
    stx PPUADDR
    lda #$00
    sta PPUADDR
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    tya
    ora ppuctrl_shadow
    sta PPUCTRL
    ldx #$00
loc_C41D:
    stx MMC3_BANK_SELECT
    lda dat_C436,x
    sta MMC3_BANK_DATA
    inx
    cpx #$06
    bne loc_C41D
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
loc_C430:
    pla
    tay
    pla
    tax
    pla
    rti
dat_C436:
    .byte $70,$72,$29,$29,$29,$29
loc_C43C:
    lda #$17
    sta MMC3_IRQ_LATCH
    jsr sub_C3CB
    lda PPUSTATUS
    lda #$02
    sta PPUADDR
    lda #$40
    sta PPUADDR
    lda $4E
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    lda $2B
    bne loc_C46C
    clc
    lda $4D
    adc #$90
    sta $4D
    lda $4E
    adc #$00
    sta $4E
loc_C46C:
    lda #<loc_C477
    sta irq_vector
    lda #>loc_C477
    sta $AF
    jmp loc_C430
loc_C477:
    lda #$17
    sta MMC3_IRQ_LATCH
    ldx #$02
loc_C47E:
    stx MMC3_BANK_SELECT
    lda #$29
    sta MMC3_BANK_DATA
    inx
    cpx #$06
    bne loc_C47E
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
loc_C490:
    lda #<loc_C3EF
    sta irq_vector
    lda #>loc_C3EF
    sta $AF
    jmp loc_C430
loc_C49B:
    lda $4F
    sta MMC3_IRQ_LATCH
    sec
    lda #$A8
    sbc $4F
    sta $50
    lda #<loc_C4B2
    sta irq_vector
    lda #>loc_C4B2
    sta $AF
    jmp loc_C430
loc_C4B2:
    lda $50
    sta MMC3_IRQ_LATCH
    jsr sub_C3CB
    lda PPUSTATUS
    lda #$08
    sta PPUADDR
    lda #$80
    sta PPUADDR
loc_C4C7:
    lda $18
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C490
loc_C4D4:
    lda #$2F
    sta MMC3_IRQ_LATCH
    jsr sub_C3CB
    lda #$0A
    sta PPUADDR
    lda #$40
    sta PPUADDR
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C490
loc_C4F3:
    lda $4E
    sta MMC3_IRQ_LATCH
    sec
    lda #$A8
    sbc $4E
    sta $4F
    lda #<loc_C50A
    sta irq_vector
    lda #>loc_C50A
    sta $AF
    jmp loc_C430
loc_C50A:
    lda $4F
    sta MMC3_IRQ_LATCH
    lda PPUSTATUS
    lda #$08
    sta PPUADDR
    lda #$00
    sta PPUADDR
    jmp loc_C4C7
loc_C51F:
    lda #$7F
    sta MMC3_IRQ_LATCH
    lda PPUSTATUS
    lda #$09
    sta PPUADDR
    lda #$00
    sta PPUADDR
    jmp loc_C4C7
    .byte $8D,$00,$E0,$A2,$00,$8E,$00,$80,$A9,$70,$8D,$01,$80,$E8,$8E,$00
    .byte $80,$A9,$72,$8D,$01,$80
loc_C54A:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda $4D
    sta PPUADDR
    lda $4E
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    ora #$01
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    ldx #$00
    stx MMC3_BANK_SELECT
    lda #$70
    sta MMC3_BANK_DATA
    inx
    stx MMC3_BANK_SELECT
    lda #$72
    sta MMC3_BANK_DATA
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
    jmp loc_C430
loc_C588:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$00
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C430
loc_C5AC:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$04
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    ora #$01
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    ldx #$00
    stx MMC3_BANK_SELECT
    lda #$70
    sta MMC3_BANK_DATA
    inx
    stx MMC3_BANK_SELECT
    lda #$72
    sta MMC3_BANK_DATA
    jmp loc_C430
    .byte $4C,$C7,$C4

upload_palette:
    ldy #$3F
    sty PPUADDR
    ldx #$00
    stx PPUADDR
loc_C5F2:
    lda $0378,x
    sta PPUDATA
    inx
    cpx #$20
    bne loc_C5F2
    sty PPUADDR
    lda #$00
    sta PPUADDR
    sta PPUADDR
    sta PPUADDR
    rts

sub_C60C:
    lda $A2
    bne loc_C64C

sub_C610:
    lda #$06
    sta MMC3_BANK_SELECT
    lda #$08
    sta MMC3_BANK_DATA
    lda #$07
    sta MMC3_BANK_SELECT
    lda #$09
    sta MMC3_BANK_DATA
    jsr $8000                   ; target in a switchable bank
    ldy #$10
loc_C629:
    ldx sound_queue_len
    beq loc_C637
    lda $03D7,x
    jsr b08_sub_8003
    dec sound_queue_len
    bne loc_C629
loc_C637:
    lda #$06
    sta MMC3_BANK_SELECT
    lda prg_bank_8000
    sta MMC3_BANK_DATA
    lda #$07
    sta MMC3_BANK_SELECT
    lda prg_bank_A000
    sta MMC3_BANK_DATA
    rts
loc_C64C:
    inc $A3
    rts

nmi_ppu_jobs:
    lda $0300
    bpl loc_C657
    jmp sub_C72B
loc_C657:
    lda $44
    bne loc_C662
    jsr sub_C668
    inc $44
    bne loc_C667
loc_C662:
    jsr sub_C6BA
    dec $44
loc_C667:
    rts

sub_C668:
    lda $0300
    beq loc_C6B9
loc_C66D:
    lda $1C
    lsr a
    lda ppuctrl_shadow
    ora #$04
    bcc loc_C678
    and #$FB
loc_C678:
    sta PPUCTRL
    dec $0300
    ldx $3D
    lda PPUSTATUS
    ldy #$1E
    lda $0301,x
    pha
    sta PPUADDR
    lda $0302,x
    sta PPUADDR
    pla
    and #$08
    beq loc_C69D
    lda $7F
    bne loc_C69D
    ldy #$18
loc_C69D:
    lda $1C
    lsr a
    bcc loc_C6A4
    ldy #$20
loc_C6A4:
    lda $0303,x
    sta PPUDATA
    inx
    dey
    bne loc_C6A4
    lda $3D
    eor #$22
    sta $3D
    lda $0300
    bne loc_C66D
loc_C6B9:
    rts

sub_C6BA:
    lda $0345
    beq loc_C72A
    dec $0345
    ldy #$01
    ldx #$08
    lda $1C
    lsr a
    bcs loc_C6D3
    ldy #$08
    lda $7F
    bne loc_C6D3
    ldx #$06
loc_C6D3:
    sty $00
    stx $01
    ldx $3F
    ldy $3F
    lda $0346,x
    sta $03
    and #$08
    bne loc_C6E8
    lda #$08
    sta $01
loc_C6E8:
    lda $0347,x
    sta $02
loc_C6ED:
    lda $03
    sta PPUADDR
    lda $02
    sta PPUADDR
    lda PPUDATA
    lda PPUDATA
    and $0348,x
    ora $0349,y
    pha
    lda $03
    sta PPUADDR
    lda $02
    sta PPUADDR
    pla
    sta PPUDATA
    lda $02
    clc
    adc $00
    sta $02
    lda $03
    adc #$00
    sta $03
    iny
    dec $01
    bne loc_C6ED
    lda $3F
    eor #$0B
    sta $3F
loc_C72A:
    rts

sub_C72B:
    lda PPUSTATUS
    ldx #$00
    stx $0300
loc_C733:
    lda $0301,x
    beq loc_C768
    sta PPUADDR
    inx
    lda $0301,x
    sta PPUADDR
    inx
    lda $0301,x
    and #$7F
    tay
    lda $0301,x
    bpl loc_C754
    lda ppuctrl_shadow
    ora #$04
    bne loc_C758
loc_C754:
    lda ppuctrl_shadow
    and #$FB
loc_C758:
    sta PPUCTRL
    inx
loc_C75C:
    lda $0301,x
    sta PPUDATA
    inx
    dey
    bne loc_C75C
    beq loc_C733
loc_C768:
    rts

sub_C769:
    lda PPUSTATUS
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
loc_C773:
    lda $D8,x
    php
    and #$7F
    sta $09
    dex
    lda $D8,x
    sta $08
    dex
    ldy #$02
    plp
    bpl loc_C787
    ldy #$04
loc_C787:
    sty $00
    sty $01
    sty $02
loc_C78D:
    lda $09
    sta PPUADDR
    lda $08
    sta PPUADDR
loc_C797:
    lda $D8,x
    sta PPUDATA
    dex
    dec $00
    bne loc_C797
    lda $08
    clc
    adc #$20
    sta $08
    lda $09
    adc #$00
    sta $09
    lda $02
    sta $00
    dec $01
    bne loc_C78D
    cpx #$00
    bne loc_C773
    stx $68
    rts

sub_C7BD:
    ldx #$00
    lda $B6
loc_C7C1:
    lsr a
    bcs loc_C7CA
    inx
    cpx #$08
    bne loc_C7C1
    rts
loc_C7CA:
    txa
    asl a
    tax
    lda dat_C9EE,x
    sta $08
    lda dat_C9EF,x
    sta $09
    lda tbl_C8FC,x
    sta $0A
    lda tbl_C8FC+1,x
    sta $0B
    ldy #$00
    ldx $1C
    lda dat_C9FE,x
    sta $0301
    lda ($08),y
    sta $0302
    iny
    lda ($08),y
    sta $0303
    iny
    ldx #$00
    lda #$C8
    pha
    lda #$01
    pha
    jmp ($0A)
loc_C802:
    jsr sub_C72B
    rts
loc_C806:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$08
    bne loc_C806
    ldy stage_step
    lda dat_C39C,y
    tay
    lda dat_CA01,y
    sta $0304,x
    inx
    lda #$FE
    jmp loc_C8ED
loc_C823:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$05
    bne loc_C823
    lda $B1
    jsr sub_C8CB
    lda #$FD
    jmp loc_C8ED
loc_C838:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$05
    bne loc_C838
    lda $7D
    jsr sub_C8CB
    lda #$FB
    jmp loc_C8ED
loc_C84D:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$04
    bne loc_C84D
    lda $B2
    jsr sub_C8CB
    lda #$F7
    jmp loc_C8ED
loc_C862:
    lda $B3
    beq loc_C868
    iny
    iny
loc_C868:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpx #$02
    bne loc_C868
    lda #$EF
    jmp loc_C8ED
loc_C878:
    lda $B4
    beq loc_C87E
    iny
    iny
loc_C87E:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpx #$02
    bne loc_C87E
    lda #$DF
    jmp loc_C8ED
    .byte $4C,$68,$C8
loc_C891:
    lda ($08),y
    sta $0304,x
    inx
    iny
    lda ($08),y
    sta $0304,x
    inx
    lda lives
    sta $0304,x
    inx
    lda #$BF
    jmp loc_C8ED
loc_C8A9:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$07
    bne loc_C8A9
    lda $BA
    sta $0304,x
    inx
    lda $B9
    sta $0304,x
    inx
    lda $B8
    sta $0304,x
    inx
    lda #$7F
    jmp loc_C8ED

sub_C8CB:
    sta $01
    asl a
    asl a
    clc
    adc $01
    clc
    adc $08
    sta $0C
    lda $09
    adc #$00
    sta $0D
    lda #$05
    sta $01
loc_C8E1:
    lda ($0C),y
    sta $0304,x
    iny
    inx
    dec $01
    bne loc_C8E1
    rts
loc_C8ED:
    and $B6
    sta $B6
    lda #$00
    sta $0304,x
    lda #$FF
    sta $0300
    rts
tbl_C8FC:
    .word loc_C806
    .word loc_C823
    .word loc_C838
    .word loc_C84D
    .word loc_C862
    .word loc_C878
    .word loc_C891
    .word loc_C8A9
    .byte $22,$07,$19,$15,$0A,$17,$0E,$1D,$24,$24,$24,$24,$24,$24,$2A,$08
    .byte $92,$93,$94,$24,$24,$24,$24,$24,$91,$24,$24,$24,$24,$90,$24,$24
    .byte $24,$24,$90,$91,$24,$24,$24,$90,$90,$24,$24,$24,$90,$90,$91,$24
    .byte $24,$90,$90,$90,$24,$24,$90,$90,$90,$91,$24,$90,$90,$90,$90,$24
    .byte $90,$90,$90,$90,$91,$90,$90,$90,$90,$90,$4A,$08,$A2,$A3,$A4,$A7
    .byte $A7,$A7,$A7,$A7,$A1,$A7,$A7,$A7,$A7,$A0,$A7,$A7,$A7,$A7,$A0,$A1
    .byte $A7,$A7,$A7,$A0,$A0,$A7,$A7,$A7,$A0,$A0,$A1,$A7,$A7,$A0,$A0,$A0
    .byte $A7,$A7,$A0,$A0,$A0,$A1,$A7,$A0,$A0,$A0,$A0,$A7,$A0,$A0,$A0,$A0
    .byte $A1,$A0,$A0,$A0,$A0,$A0,$24,$24,$24,$24,$24,$33,$07,$97,$98,$9A
    .byte $9A,$9A,$9A,$9A,$F9,$9A,$9A,$9A,$9A,$99,$9A,$9A,$9A,$9A,$99,$F9
    .byte $9A,$9A,$9A,$99,$99,$9A,$9A,$9A,$99,$99,$F9,$9A,$9A,$99,$99,$99
    .byte $9A,$9A,$99,$99,$99,$F9,$9A,$99,$99,$99,$99,$9A,$99,$99,$99,$99
    .byte $F9,$99,$99,$99,$99,$99,$24,$24,$24,$24,$24,$3A,$02,$24,$24,$95
    .byte $96,$3C,$02,$24,$24,$A5,$A6,$44,$03,$19,$C3,$54,$08,$1D,$12,$16
    .byte $0E,$C3
dat_C9EE:
    .byte $0C
dat_C9EF:
    .byte $C9,$1A,$C9,$56,$C9,$97,$C9,$D7,$C9,$DD,$C9,$E3,$C9,$E7,$C9
dat_C9FE:
    .byte $2B,$27,$2B
dat_CA01:
    .byte $9B,$9E,$9D,$9C,$9F,$24

sub_CA07:
    lda $2B
    bne loc_CA1A
    lda #$00
    sta $6B
    sta $6C
    sta $6D
    ldx area
    ldy dat_CA28,x
    bne loc_CA1B
loc_CA1A:
    rts
loc_CA1B:
    lda dat_CA3F,y
    sta $08
    lda dat_CA4A,y
    sta $09
    jmp ($08)
dat_CA28:
    .byte $00,$00,$07,$00,$00,$01,$02,$03,$00,$00,$00,$00,$00,$05,$08,$04
    .byte $00,$09,$0A,$0B,$00,$00,$00
dat_CA3F:
    .byte $00,$56,$36,$6E,$A5,$F7,$1C,$22,$57,$1C,$E9
dat_CA4A:
    .byte $E9,$CA,$CB,$CB,$CB,$CB,$CC,$CC,$CC,$CC,$CC,$CC
loc_CA56:
    lda $0440
    bpl loc_CA6D
    lda $0620
    cmp #$29
    bcs loc_CA6D
    lda $0400
    cmp #$0A
    bcs loc_CA6D
    jsr sub_D4FA
    rts
loc_CA6D:
    lda #$80
    sta $6D
    lda $1A
    bne loc_CA7B
    sta $1B
    lda #$EF
    sta $1A
loc_CA7B:
    lda #$C0
    sta $38
    sec
    lda $4E
    sbc #$40
    sta $4E
    lda $37
    sbc #$00
    sta $37
    lda $0420
    bpl loc_CA98
    lda $0400
    cmp #$0F
    bne loc_CA9B
loc_CA98:
    jmp loc_CB12
loc_CA9B:
    lda $4D
    php
    lda #$4C
    sta $00
    jsr sub_CF72
    plp
    bmi loc_CAB1
    lda $4D
    bpl loc_CAB1
    lda #$24
    jsr queue_sound
loc_CAB1:
    lda #$00
    sta $5F
    ldx $51
    cpx #$0E
    bcs loc_CB12
    sec
    lda $52
    sbc #$01
    sta $52
    lda $53
    sbc #$00
    sta $53
    bcs loc_CAD8
    lda dat_CB1C,x
    sta $52
    lda dat_CB29,x
    and #$0F
    sta $53
    inc $51
loc_CAD8:
    ldx $51
    cpx #$0E
    bcs loc_CB12
    lda dat_CB28,x
    and #$F0
    beq loc_CB12
    bpl loc_CAF8
    clc
    lda $16
    adc #$33
    sta $16
    bcc loc_CB0E
    lda #$01
    jsr sub_C0F3
    jmp loc_CB0E
loc_CAF8:
    lda #$C0
    sta $6D
    lda #$01
    sta $5F
    sec
    lda $16
    sbc #$33
    sta $16
    bcs loc_CB0E
    lda #$01
    jsr sub_C0EA
loc_CB0E:
    lda #$80
    sta $6B
loc_CB12:
    clc
    lda $1A
    eor #$FF
    sbc #$04
    sta $4F
    rts
dat_CB1C:
    .byte $18,$B4,$A8,$F0,$18,$78,$D8,$B4,$40,$78,$60,$B4
dat_CB28:
    .byte $60
dat_CB29:
    .byte $81,$00,$82,$00,$41,$00,$84,$00,$41,$00,$84,$00,$84
loc_CB36:
    lda $0420
    bpl loc_CB42
    lda $0400
    cmp #$0F
    bne loc_CB43
loc_CB42:
    rts
loc_CB43:
    sec
    lda $4E
    sbc #$01
    sta $4E
    lda $4F
    sbc #$00
    sta $4F
    bcs loc_CB66
    lda #$A9
    sta $4E
    lda #$04
    sta $4F
    lda $4D
    cmp #$01
    beq loc_CB64
    lda #$00
    sta $4D
loc_CB64:
    inc $4D
loc_CB66:
    lda #$4C
    sta $00
    jsr sub_CF72
    rts
loc_CB6E:
    lda #$03
    ora $4D
    sta $4D
    lda #$90
    sta $38
    lda $18
    sta $37
    lda $0420
    bpl loc_CB88
    lda $0400
    cmp #$0F
    bne loc_CB92
loc_CB88:
    lda #$C0
    sta $1A
    lda #$00
    sta $1B
    beq loc_CB99
loc_CB92:
    lda #$33
    sta $00
    jsr sub_CF72
loc_CB99:
    sec
    lda #$B0
    sbc $1A
    sta $00
    adc #$27
    sta $4E
    rts
loc_CBA5:
    lda $18
    sta $37
    lda $0420
    bpl loc_CBB5
    lda $0400
    cmp #$0F
    bne loc_CBBA
loc_CBB5:
    lda #$D0
    sta $38
    rts
loc_CBBA:
    lda $4D
    and #$01
    beq loc_CBDB
    lda #$80
    sta $65
    lda #$00
    sta $66
    clc
    lda $4E
    adc #$80
    sta $4E
    lda $38
    adc #$00
    sta $38
    cmp #$D0
    bne loc_CBF6
    beq loc_CBF4
loc_CBDB:
    lda #$80
    sta $65
    lda #$FF
    sta $66
    sec
    lda $4E
    sbc #$80
    sta $4E
    lda $38
    sbc #$00
    sta $38
    cmp #$90
    bne loc_CBF6
loc_CBF4:
    inc $4D
loc_CBF6:
    rts
loc_CBF7:
    lda #$01
    sta $5F
    lda $0420
    bpl loc_CC1B
loc_CC00:
    lda $0400
    cmp #$0F
    beq loc_CC1B
    lda $1B
    ora $1A
    beq loc_CC1B
    sec
    lda $17
    sbc #$66
    sta $17
    bcs loc_CC1B
    lda #$01
    jsr sub_C0FC
loc_CC1B:
    rts
loc_CC1C:
    lda #$80
    sta $00
    bne loc_CC26
loc_CC22:
    lda #$66
    sta $00
loc_CC26:
    lda #$00
    sta $5F
    lda #$80
    sta $6D
    lda #$80
    sta $6B
    lda #$00
    sta $6C
    lda $0420
    bpl loc_CC56
    lda $0400
    cmp #$0F
    beq loc_CC56
    lda $19
    cmp $42
    beq loc_CC56
    sec
    lda $16
    sbc $00
    sta $16
    bcs loc_CC56
    lda #$01
    jsr sub_C0F3
loc_CC56:
    rts
loc_CC57:
    ldy #$19
loc_CC59:
    lda $07E0,y
    beq loc_CCD5
    tya
    tax
    inc $07E0,x
    inc $07E0,x
    lda $07E0,y
    and #$3F
    bne loc_CCD5
    lda #$80
    sta $01
    lda $07E0,y
    lsr a
    lsr a
    lsr a
    lsr a
    sta $00
    cmp #$08
    bne loc_CC82
    lda #$00
    sta $01
loc_CC82:
    lda $07C0,y
    pha
    and #$0F
    ora $01
    sta $07C0,y
    pla
    and #$03
    ora $00
    tax
    lda dat_CCD9,x
    sta $00
    lda #$04
    sta $01
    sec
    lda $0780,y
    pha
    and #$F0
    sbc $18
    sta $02
    pla
    and #$0F
    sbc $19
    bcc loc_CCD5
    lda $02
    cmp #$10
    bcc loc_CCD5
    cmp #$F0
    bcs loc_CCD5
    ldx $68
    cpx #$22
    bcs loc_CCD5
loc_CCBE:
    lda $00
    sta $D9,x
    inx
    inc $00
    dec $01
    bne loc_CCBE
    stx $68
    jsr sub_ED74
    lda #$00
    sta $00
    jsr sub_EDB2
loc_CCD5:
    dey
    bpl loc_CC59
    rts
dat_CCD9:
    .byte $00,$A2,$82,$92,$00,$D2,$B2,$C2,$00,$B8,$AC,$BC,$00,$D2,$B2,$C2
loc_CCE9:
    ldx $4D
    cpx #$0E
    bcc loc_CCF2
    jmp loc_CE87
loc_CCF2:
    lda dat_CE29,x
    sta $56
    lda $0420
    bpl loc_CD03
    lda $0400
    cmp #$0F
    bne loc_CD04
loc_CD03:
    rts
loc_CD04:
    ldx $4D
    ldy dat_CDF8,x
    bmi loc_CD49
    lda dat_CE19,x
    pha
    and #$F0
    sta $08
    pla
    and #$0F
    sta $09
    cpy #$02
    beq loc_CD3C
    sec
    lda $0520
    sbc $08
    lda $0540
    bmi loc_CD49
    sbc $09
    php
    cpy #$01
    beq loc_CD33
    plp
    bcc loc_CD36
    bcs loc_CD49
loc_CD33:
    plp
    bcc loc_CD49
loc_CD36:
    inc $4D
    inc $4F
    bne loc_CD49
loc_CD3C:
    sec
    lda $04C0
    sbc $08
    lda $04E0
    sbc $09
    bcs loc_CD36
loc_CD49:
    ldx $4E
    cpx $4D
    bne loc_CD97
    inc $4E
    lda dat_CE08,x
    bmi loc_CD80
    sta $00
    asl a
    adc $00
    tay
    lda dat_CE3B,y
    pha
    and #$0F
    sta $09
    pla
    and #$F0
    sta $08
    lda dat_CE3A,y
    pha
    and #$0F
    sta $0B
    pla
    and #$F0
    sta $0A
    lda dat_CE39,y
    tay
    jsr sub_DE67
    jmp loc_CD97
loc_CD80:
    cmp #$FF
    beq loc_CD97
    and #$0F
    tay
    lda dat_CE45,y
    ldx #$0F
loc_CD8C:
    cmp $0410,x
    bne loc_CD94
    lsr $0430,x
loc_CD94:
    dex
    bpl loc_CD8C
loc_CD97:
    ldx $4F
    lda dat_CE47,x
    cmp #$FF
    beq loc_CDF7
    lda frame_counter
    and #$03
    bne loc_CDF1
    lda dat_CE47,x
    bpl loc_CDDD
    and #$7F
    tay
    lda $07C0,y
    pha
    ora #$80
    sta $07C0,y
    jsr sub_ED74
    pla
    tax
    lda #$04
    sta $00
    lda dat_CE80,x
    ldx $68
loc_CDC5:
    sta $D9,x
    clc
    adc #$01
    inx
    dec $00
    bne loc_CDC5
    stx $68
    lda #$00
    sta $00
    jsr sub_EDB2
    inc $4F
    jmp loc_CDF1
loc_CDDD:
    tay
    lda $07C0,y
    and #$7F
    sta $07C0,y
    jsr sub_ED74
    jsr sub_ED8F
    inc $4F
    jsr select_game_banks
loc_CDF1:
    jsr sub_C06C
    jmp loc_CD97
loc_CDF7:
    rts
dat_CDF8:
    .byte $FF,$00,$02,$01,$01,$02,$02,$FF,$00,$00,$FF,$FF,$02,$01,$FF,$FF
dat_CE08:
    .byte $00,$FF,$01,$80,$02,$81,$FF,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF
dat_CE19:
    .byte $00,$70,$51,$70,$41,$A1,$32,$00,$F0,$B0,$00,$00,$83,$B0,$00,$00
dat_CE29:
    .byte $03,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$01,$01
dat_CE39:
    .byte $B5
dat_CE3A:
    .byte $80
dat_CE3B:
    .byte $E0,$7B,$80,$40,$91,$81,$80,$DB,$42,$41
dat_CE45:
    .byte $7B,$91
dat_CE47:
    .byte $FF,$07,$06,$05,$04,$FF,$FF,$FF,$FF,$FF,$0C,$0B,$0A,$FF,$8A,$8B
    .byte $8C,$FF,$0E,$10,$13,$16,$11,$14,$17,$FF,$96,$93,$90,$8E,$0D,$0F
    .byte $12,$15,$FF,$95,$92,$8F,$8D,$FF,$FF,$18,$19,$1A,$1B,$FF,$1C,$1D
    .byte $1E,$1F,$FF,$9F,$9E,$9D,$9C,$FF,$FF
dat_CE80:
    .byte $FF,$F8,$F4,$F0,$EC,$E8,$DC
loc_CE87:
    beq loc_CE8A
    rts
loc_CE8A:
    ldy #$00
    jsr sub_CF14
loc_CE8F:
    jsr sub_F60B
    ldx #$00
    stx pad1_held
    stx pad1_pressed
    jsr sub_E298
    jsr b12_sub_8237
    jsr sub_F618
    lda $4D
    cmp #$0F
    bne loc_CE8F
    lda #$00
    sta $2A
    jsr b12_sub_8170
    lda #$00
    sta pad1_held
    sta pad1_pressed
    jsr sub_C131
    lda #$08
    sta ppuctrl_shadow
    lda #$13
    sta area
    lda #$03
    sta stage_in_planet
    lda #$04
    sta planet
    jsr sub_C1ED
    jsr sub_D091
    lda #$03
    sta $19
    sta $04E0
    lda #$01
    sta $1B
    sta $0540
    lda #$93
    sta $04C0
    lda #$90
    sta $0520
    jsr sub_D177
    jsr select_game_banks
    jsr sub_CFD9
    jsr b12_sub_819D
    ldx stage_step
    lda $81F2,x
    jsr queue_sound
    lda #$0F
    sta $4D
    lda #$01
    sta $56
    lda #$71
    sta $0410
    lda #$A8
    sta $0430
    ldy #$02
loc_CF0D:
    jsr sub_CF14
    dey
    bne loc_CF0D
    rts

; (not executed during recorded play)
sub_CF14:
    sty $02
    lda #$01
    sta $09
    lda dat_CF45,y
    sta $08
    lda #$03
    sta $0B
    lda tbl_CF4E,y
    sta $0A
    lda tbl_CF69,y
    tay
    jsr sub_DE67
    bcs loc_CF43
    ldx $00
    ldy $02
    lda dat_CF57,y
    sta $0640,x
    lda dat_CF60,y
    sta $0106,x
    clc
    rts
loc_CF43:
    sec
    rts
dat_CF45:
    .byte $8C,$00,$8C,$50,$30,$70,$10,$10,$10
tbl_CF4E:
    .byte <loc_DD20,<loc_DD50,<loc_DD50
    .byte $50,$A0,$50,$A0,$60,$A0
dat_CF57:
    .byte $00,$02,$01,$01,$00,$06,$02,$00,$00
dat_CF60:
    .byte $1E,$00,$2B,$56,$56,$10,$10,$00,$00
tbl_CF69:
    .byte >loc_DD20,>loc_DD50,>loc_DD50
    .byte $E9,$E9,$8C,$8C,$EA,$EA

sub_CF72:
    lda $4D
    bpl loc_CF9A
    lda #$00
    sta $66
    lda $00
    sta $65
    sec
    lda $17
    sbc $00
    sta $17
    bcs loc_CF8C
    lda #$01
    jsr sub_C0FC
loc_CF8C:
    lda $4D
    and #$0F
    tax
    lda $1A
    cmp dat_CFC8,x
    beq loc_CFC1
    bne loc_CFC7
loc_CF9A:
    lda #$FF
    sta $66
    lda $00
    eor #$FF
    clc
    adc #$01
    sta $65
    clc
    lda $17
    adc $00
    sta $17
    bcc loc_CFB5
    lda #$01
    jsr sub_C105
loc_CFB5:
    lda $4D
    and #$0F
    tax
    lda $1A
    cmp dat_CFCC,x
    bne loc_CFC7
loc_CFC1:
    lda $4D
    eor #$80
    sta $4D
loc_CFC7:
    rts
dat_CFC8:
    .byte $D0,$D0,$B0,$B0
dat_CFCC:
    .byte $EF,$00,$00,$C0

sub_CFD0:
    jsr sub_D091
    jsr sub_D177
    jmp select_game_banks

sub_CFD9:
    lda #$60
    sta $0B
    lda #$80
    sta $09
    lda $04C0
    pha
    and #$01
    beq loc_CFFD
    lda $04C0
    and #$F0
    sta $09
    lda $0520
    sta $0B
    lda #$00
    sta $0520
    sta $04C0
loc_CFFD:
    ldx #$00
    clc
    jsr sub_E0AF
    lda $0520
    sta $0521
    lda $0540
    sta $0541
    clc
    lda $04C0
    adc $09
    sta $04C0
    sta $04C1
    lda $19
    adc #$00
    sta $04E0
    sta $04E1
    lda #$80
    sta $0420
    lda #$0F
    sta $0400
    lda #$07
    sta $0460
    pla
    and #$02
    bne loc_D055
    lda #$0F
    sta $0400
    lda #$00
    sta $0420
    lda #$80
    sta $0421
    sta $0441
    lda #$2B
    sta $0401
    lda #$19
    jsr queue_sound
loc_D055:
    lda #$24
    sta $32
    lda #$00
    sta $33
    rts
dat_D05E:
    .byte $2B,$27,$2B
dat_D061:
    .byte $00,$00,$00,$00,$00,$02,$03,$04,$01,$00,$00,$01,$00,$00,$00,$05
    .byte $00,$00,$00,$00,$00,$00,$00,$00
dat_D079:
    .byte $00,$00,$01,$00,$00,$83,$03,$82,$00,$00,$00,$00,$00,$03,$00,$82
    .byte $00,$01,$01,$03,$00,$00,$00,$00

sub_D091:
    lda #$08
    sta ppuctrl_shadow
    ldx #$9F
    lda #$00
loc_D099:
    sta $00,x
    dex
    bne loc_D099
    lda #$03
    sta $09
    lda #$00
    sta $08
loc_D0A6:
    ldy #$00
    tya
loc_D0A9:
    sta ($08),y
    iny
    bne loc_D0A9
    inc $09
    lda $09
    cmp #$08
    bne loc_D0A6
    ldy #$86
    lda #$00
loc_D0BA:
    sta a:$FF,y
    dey
    bne loc_D0BA
    lda #$01
    sta MMC3_MIRRORING
    lda planet
    sta prg_bank_8000
    ldx area
    lda dat_D061,x
    sta $39
    lda dat_D21C,x
    sta $A7
    lda dat_D079,x
    sta $56
    jsr apply_prg_banks
    ldx stage_in_planet
    lda $9F64,x
    sta $1C
    and #$01
    eor #$01
    sta MMC3_MIRRORING
    lda $9F68,x
    sta $42
    lda $9F50,x
    sta $0100
    lda $9F54,x
    sta $0101
    jsr restore_mmc3_regs
    lda stage_in_planet
    asl a
    asl a
    sta $00
    asl a
    adc $00
    tax
    ldy #$00
loc_D10B:
    lda $9F6C,x
    sta $036C,y
    inx
    iny
    cpy #$0C
    bne loc_D10B
    ldx #$03
    lda #$00
loc_D11B:
    sta $22,x
    sta $26,x
    dex
    bpl loc_D11B
    ldx #$1F
    lda #$0F
loc_D126:
    sta $0378,x
    dex
    bpl loc_D126
    jsr upload_palette
    ldx stage_in_planet
    lda $1C
    beq loc_D14C
    and #$01
    bne loc_D162
    lda $9F60,x
    beq loc_D144
    pha
    lda #$01
    sta $43
    pla
loc_D144:
    sta $19
    sta $04E0
    jmp loc_D16A
loc_D14C:
    lda $9F60,x
    pha
    and #$03
    sta $19
    sta $04E0
    pla
    lsr a
    lsr a
    sta $1B
    sta $0540
    jmp loc_D16A
loc_D162:
    lda $9F60,x
    sta $1B
    sta $0540
loc_D16A:
    lda $9F58,x
    sta $04C0
    lda $9F5C,x
    sta $0520
    rts

sub_D177:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_C10E
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    ldx $1C
    lda dat_D05E,x
    sta PPUADDR
    pha
    lda #$00
    sta PPUADDR
    ldx #$C0
    lda #$24
loc_D19A:
    sta PPUDATA
    dex
    bne loc_D19A
    pla
    sta PPUADDR
    lda #$F0
    sta PPUADDR
    ldx #$10
    lda #$00
loc_D1AD:
    sta PPUDATA
    dex
    bne loc_D1AD
    lda #$FF
    sta $B6
    lda $04C0
    and #$01
    bne loc_D1FA
loc_D1BE:
    lda $1C
    and #$01
    bne loc_D1DC
    lda $19
    cmp $42
    beq loc_D1DC
    lda $18
    cmp $04C0
    beq loc_D1DC
    lda #$02
    jsr sub_C0F3
    jsr nmi_ppu_jobs
    jmp loc_D1BE
loc_D1DC:
    lda $1C
    cmp #$02
    beq loc_D1FA
    lda $1B
    cmp $42
    beq loc_D1FA
    lda $1A
    cmp $0520
    beq loc_D1FA
    lda #$02
    jsr sub_C105
    jsr nmi_ppu_jobs
    jmp loc_D1DC
loc_D1FA:
    lda #$30
    sta $2A
    lda #$F0
    jsr queue_sound
    jsr sub_C257
    cli
    lda #$01
    sta $A6
    jsr sub_C26B
loc_D20E:
    jsr sub_CA07
    jsr sub_D234
    jsr wait_frame
    lda $2A
    bpl loc_D20E
    rts
dat_D21C:
    .byte $00,$00,$05,$00,$01,$01,$01,$01,$02,$02,$02,$02,$03,$03,$03,$03
    .byte $04,$04,$04,$05,$04,$01,$0A,$0A

sub_D234:
    lda frame_counter
    and #$03
    bne loc_D27F
    lda $2A
    bmi loc_D27F
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    ldy #$00
loc_D247:
    jsr sub_D280
    cpy #$10
    bcc loc_D247
    lda stage_in_planet
    asl a
    asl a
    asl a
    asl a
    tax
loc_D255:
    lda $9E00,x
    sta $0378,y
    inx
    iny
    cpy #$20
    bcc loc_D255
    dey
loc_D262:
    sec
    lda $0378,y
    sbc $2A
    bpl loc_D26C
    lda #$0F
loc_D26C:
    sta $0378,y
    dey
    bpl loc_D262
    lda $0378
    sta $0388
    sec
    lda $2A
    sbc #$10
    sta $2A
loc_D27F:
    rts

sub_D280:
    tya
    clc
    adc stage_in_planet
    tax
    lda $9E40,x
    tax
    lda $9E52,x
    tax
    lda $9C00,x
    sta $0378,y
    iny
    lda $9C01,x
    sta $0378,y
    iny
    lda $9C02,x
    sta $0378,y
    iny
    lda $9C03,x
    sta $0378,y
    iny
    rts

sub_D2AA:
    lda frame_counter
    and #$03
    bne loc_D2CA
    lda $2A
    cmp #$04
    bcs loc_D2CA
    ldy #$1F
loc_D2B8:
    sec
    lda $0378,y
    sbc #$10
    bpl loc_D2C2
    lda #$0F
loc_D2C2:
    sta $0378,y
    dey
    bpl loc_D2B8
    inc $2A
loc_D2CA:
    rts

sub_D2CB:
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx #$03
loc_D2D4:
    txa
    pha
    asl a
    asl a
    adc stage_in_planet
    tay
    lda $9E40,y
    tay
    lda $9E50,y
    cmp #$01
    beq loc_D32C
    inc $26,x
    lda $26,x
    cmp $9E51,y
    bcc loc_D32C
    lda #$00
    sta $26,x
    inc $22,x
    lda $22,x
    cmp $9E50,y
    bcc loc_D300
    lda #$00
    sta $22,x
loc_D300:
    clc
    tya
    adc $22,x
    tay
    lda $9E52,y
    tay
    txa
    asl a
    asl a
    tax
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
loc_D32C:
    pla
    tax
    dex
    bpl loc_D2D4
    lda $0378
    sta $0388
    rts

sub_D338:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9180
loc_D348:
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jmp apply_prg_banks

sub_D351:
    lda dat_D36A,y
    sta $0560,x
    lda dat_D3A5,y
    sta $0580,x
    lda dat_D3E0,y
    sta $05A0,x
    lda dat_D41B,y
    sta $05C0,x
    rts
dat_D36A:
    .byte $00,$00,$11,$00,$4C,$99,$99,$00,$00,$00,$FD,$66,$FD,$00,$66,$80
    .byte $00,$00,$B5,$00,$B5,$00,$00,$90,$CC,$90,$00,$CC,$99,$C0,$80,$00
    .byte $CC,$00,$99,$E6,$B3,$96,$97,$BE,$BE,$97,$96,$B3,$00,$6A,$00,$6A
    .byte $00,$00,$1F,$00,$1F,$00,$4E,$80,$66,$27,$27
dat_D3A5:
    .byte $00,$00,$01,$00,$01,$01,$01,$00,$00,$00,$00,$01,$00,$00,$01,$00
    .byte $00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$01,$02
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$01
    .byte $00,$00,$02,$03,$02,$00,$01,$00,$00,$00,$00
dat_D3E0:
    .byte $00,$99,$44,$39,$00,$66,$99,$CC,$33,$66,$FD,$00,$03,$9A,$9D,$B2
    .byte $34,$00,$B5,$00,$4B,$00,$CC,$90,$00,$70,$34,$00,$22,$AA,$00,$00
    .byte $3A,$44,$00,$00,$0C,$A4,$BC,$67,$DA,$CD,$CD,$34,$00,$6A,$00,$96
    .byte $00,$00,$1F,$00,$E1,$00,$9C,$00,$80,$5E,$A2
dat_D41B:
    .byte $00,$00,$04,$05,$00,$FE,$01,$01,$FE,$01,$00,$00,$FF,$FE,$02,$03
    .byte $FF,$01,$00,$00,$FF,$FF,$00,$00,$00,$FF,$FF,$00,$02,$02,$00,$02
    .byte $04,$05,$00,$00,$05,$03,$06,$03,$05,$04,$04,$04,$02,$01,$00,$FE
    .byte $FE,$03,$02,$00,$FD,$FD,$02,$00,$01,$00,$FF

sub_D456:
    lda $0440,x
    bpl loc_D4C3
    ldy $0146,x
    lda $60
    bne loc_D4C3
    lda $0440
    bpl loc_D4C3
    lda $0400
    cmp #$13
    bcc loc_D479
    cmp #$15
    bcs loc_D4C3
    lda $0460
    cmp #$07
    bcc loc_D4C3
loc_D479:
    sec
    lda $0600
    sbc $0600,x
    bcs loc_D486
    eor #$FF
    adc #$01
loc_D486:
    cmp dat_D514,y
    bcs loc_D4C3
    sec
    lda $0620
    sbc $0620,x
    bcs loc_D498
    eor #$FF
    adc #$01
loc_D498:
    cmp dat_D52F,y
    bcs loc_D4C3
    lda #$00
    sta $0560
    sta $0580
    sta $20
    sta $1F
    lda $B6
    ora #$02
    sta $B6
    ldy $0400,x
    sec
    lda $B1
    sbc #$02
    sta $B1
    beq loc_D4BD
    bcs loc_D4C5
loc_D4BD:
    jsr sub_D4FA
    jmp loc_D4F6
loc_D4C3:
    clc
    rts
loc_D4C5:
    lda $B2
    cmp #$06
    bcc loc_D4D5
    sbc #$02
    sta $B2
    lda $B6
    ora #$08
    sta $B6
loc_D4D5:
    lda #$15
    jsr queue_sound
    lda #$02
    sta $05C0
    lda #$22
    sta $05A0
    lda #$0D
    jsr sub_DABB
    lda #$5C
    sta $60
    lda $00
    pha
    jsr sub_E420
    pla
    sta $00
loc_D4F6:
    ldx $4A
    sec
    rts

sub_D4FA:
    lda #$0E
    jsr sub_DABB
    lda #$80
    sta $2B
    lda #$17
    jsr queue_sound
    lda #$F0
    jsr queue_sound
    lda #$00
    sta $B1
    sta $5B
    rts
dat_D514:
    .byte $12,$14,$10,$0E,$0B,$11,$14,$18,$10,$10,$18,$18,$10,$0C,$20,$10
    .byte $0E,$12,$0C,$18,$12,$0C,$1A,$0D,$0A,$14,$0E
dat_D52F:
    .byte $18,$1E,$18,$13,$14,$1C,$18,$1C,$1E,$14,$18,$20,$22,$22,$18,$28
    .byte $1A,$1A,$14,$14,$22,$27,$22,$15,$18,$20,$16

sub_D54A:
    lda $0440,x
    bpl loc_D599
    txa
    eor frame_counter
    and #$01
    beq loc_D5A3
    ldy $0146,x
    lda $0600,x
    sta $01
    lda $0620,x
    sta $02
    ldx #$06
loc_D565:
    lda $0420,x
    bpl loc_D596
    lda $05E0,x
    beq loc_D596
    lda $0440,x
    bpl loc_D596
    sec
    lda $01
    sbc $0600,x
    bcs loc_D580
    eor #$FF
    adc #$01
loc_D580:
    cmp dat_D606,y
    bcs loc_D596
    sec
    lda $02
    sbc $0620,x
    bcs loc_D591
    eor #$FF
    adc #$01
loc_D591:
    cmp dat_D621,y
    bcc loc_D5A5
loc_D596:
    dex
    bne loc_D565
loc_D599:
    ldx $4A
    lda $0440,x
    and #$EF
    sta $0440,x
loc_D5A3:
    clc
    rts
loc_D5A5:
    lda $05E0,x
    sta $01
    ldy $4A
    lda $0400,y
    cmp #$AC
    bne loc_D5BE
    lda $0400,x
    cmp #$22
    beq loc_D5BE
    cmp #$29
    bne loc_D5C5
loc_D5BE:
    lda $0420,y
    and #$04
    beq loc_D5D0
loc_D5C5:
    cpx #$06
    beq loc_D5CC
    lsr $0420,x
loc_D5CC:
    lda #$00
    sta $01
loc_D5D0:
    stx $02
    ldx $4A
    lda $0440,x
    and #$10
    beq loc_D5DF
    lda #$00
    sta $01
loc_D5DF:
    sec
    lda $05E0,x
    sbc $01
    sta $05E0,x
    lda $01
    beq loc_D5FD
    lda $0440,x
    ora #$10
    sta $0440,x
    lda #$2D
    jsr sub_D63C
    ldx $4A
    sec
    rts
loc_D5FD:
    lda #$2E
    jsr sub_D63C
    ldx $4A
    clc
    rts
dat_D606:
    .byte $0E,$10,$0C,$0A,$07,$0D,$10,$14,$0C,$0C,$14,$14,$0C,$08,$1C,$0C
    .byte $0A,$0E,$08,$14,$0E,$08,$16,$09,$06,$10,$0A
dat_D621:
    .byte $0D,$13,$0D,$08,$09,$11,$0D,$11,$13,$09,$0D,$15,$17,$17,$0D,$1D
    .byte $0F,$0F,$09,$09,$17,$1C,$17,$0A,$0D,$15,$0B

sub_D63C:
    sta $01
    ldy #$0F
loc_D640:
    lda $0420,y
    bpl loc_D64B
    dey
    cpy #$0C
    bne loc_D640
    rts
loc_D64B:
    ldx $02
    jsr sub_D664
    lda $05E0,x
    cmp #$01
    bne loc_D65A
    lsr $0420,x
loc_D65A:
    ldx $01
    txa
    sta $0400,y
    jsr sub_E503
    rts

sub_D664:
    lda $04C0,x
    sta $04C0,y
    lda $04E0,x
    sta $04E0,y
    lda $0520,x
    sta $0520,y
    lda $0540,x
    sta $0540,y
    lda $0420,x
    and #$40
    ora #$80
    sta $0420,y
    sta $0440,y
    rts
    .byte $A5,$60,$F0,$01,$60

sub_D68F:
    lda $B6
    ora #$02
    sta $B6
    dec $B1
    beq loc_D69B
    bpl loc_D6A2
loc_D69B:
    lda #$00
    sta $B1
    jmp sub_D4FA
loc_D6A2:
    jmp loc_D4C5
    .byte $A9,$00,$85,$A0,$20,$00,$C0,$4C,$BD,$D6

sub_D6AF:
    lda #$00
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFE0
    ldx #$1F
loc_D6BF:
    lda $0420,x
    bpl loc_D70E
    and #$20
    bne loc_D70E
loc_D6C8:
    ldy $0400,x
    lda $9000,y
    sta $08
    lda $9100,y
    sta $09
    lda $0460,x
    sta $06
    lda $0440,x
    and #$20
    bne loc_D703
    ldy $2B
    bne loc_D703
    iny
    inc $0480,x
    lda $0480,x
    cmp ($08),y
    bcc loc_D703
    dey
    tya
    sta $0480,x
    inc $0460,x
    lda ($08),y
    cmp $0460,x
    bcs loc_D703
    tya
    sta $0460,x
loc_D703:
    ldy $06
    iny
    iny
    lda ($08),y
    bne loc_D710
    sta $0420,x
loc_D70E:
    lda #$00
loc_D710:
    sta $0660,x
    dex
    beq loc_D6C8
    bpl loc_D6BF
    ldx #$02
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    ldx #$1F
loc_D724:
    ldy $0660,x
    beq loc_D772
    lda $0400,x
    cmp #$90
    bcs loc_D741
    lda $9400,y
    sta $0660,x
    lda $9500,y
    sta $0680,x
    lda $B600,y
    bcc loc_D765
loc_D741:
    cmp #$DB
    bcs loc_D756
    lda $9600,y
    sta $0660,x
    lda $9700,y
    sta $0680,x
    lda b09_dat_B700,y
    bcc loc_D765
loc_D756:
    lda $9340,y
    sta $0660,x
    lda $93A0,y
    sta $0680,x
    lda b07_dat_B3A0,y
loc_D765:
    tay
    lda $B400,y
    sta $06A0,x
    lda $B500,y
    sta $06C0,x
loc_D772:
    dex
    bpl loc_D724
    ldx #$06
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    lda #$00
    sta $07
    lda frame_counter
    and #$01
    bne loc_D79E
    sta $4A
loc_D78B:
    jsr sub_D7BD
    lda $07
    and #$01
    bne loc_D7BC
    inc $4A
    lda $4A
    cmp #$20
    bcc loc_D78B
    bcs loc_D7AF
loc_D79E:
    lda #$1F
    sta $4A
loc_D7A2:
    jsr sub_D7BD
    lda $07
    and #$01
    bne loc_D7BC
    dec $4A
    bpl loc_D7A2
loc_D7AF:
    ldx $07
    lda #$F8
loc_D7B3:
    sta $0200,x
    inx
    inx
    inx
    inx
    bne loc_D7B3
loc_D7BC:
    rts

sub_D7BD:
    ldx $4A
    lda $0420,x
    bpl loc_D7CD
    and #$20
    bne loc_D7CD
    lda $0440,x
    bmi loc_D7CE
loc_D7CD:
    rts
loc_D7CE:
    tay
    and #$40
    sta $03
    tya
    and #$10
    sta $02
    lda $0620,x
    sta $05
    lda $0600,x
    sta $04
    lda $0660,x
    sta $08
    lda $0680,x
    sta $09
    lda $06A0,x
    sta $0A
    lda $06C0,x
    sta $0B
    ldy #$00
    lda ($08),y
    bmi loc_D7FF
    sta $0102
loc_D7FF:
    iny
    lda ($08),y
    bmi loc_D807
    sta $0103
loc_D807:
    iny
    lda ($08),y
    bmi loc_D80F
    sta $0104
loc_D80F:
    iny
    lda ($08),y
    bmi loc_D817
    sta $0105
loc_D817:
    iny
    lda ($08),y
    sta $06
    iny
    ldx $07
loc_D81F:
    lda ($08),y
    sta $0201,x
    clc
    lda ($0A),y
    iny
    adc $05
    cmp #$C0
    bcs loc_D86B
    sta $0200,x
    lda $02
    beq loc_D83D
    lda ($08),y
    and #$FC
    ora #$01
    bne loc_D83F
loc_D83D:
    lda ($08),y
loc_D83F:
    eor $03
    sta $0202,x
    lda $03
    beq loc_D852
    lda ($0A),y
    eor #$FF
    clc
    adc #$F9
    jmp loc_D854
loc_D852:
    lda ($0A),y
loc_D854:
    clc
    bmi loc_D85D
    adc $04
    bcc loc_D861
    bcs loc_D86B
loc_D85D:
    adc $04
    bcc loc_D86B
loc_D861:
    sta $0203,x
    txa
    clc
    adc #$04
    bcs loc_D873
    tax
loc_D86B:
    iny
    dec $06
    bne loc_D81F
    stx $07
    rts
loc_D873:
    rol $07
    rts

sub_D876:
    lda $0400
    cmp #$15
    bcc loc_D886
loc_D87D:
    lda #$00
    sta $00
    sta $34
    sta $35
    rts
loc_D886:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    inc $69
    ldx #$00
    lda #$06
    sta $04
    jsr sub_D8E3
    jsr sub_D909
    sta $35
    jsr sub_D8F6
    jsr sub_D909
    sta $34
    jsr select_game_banks
    lda $05C0
    bmi loc_D8C3
    lda $0400
    cmp #$0A
    beq loc_D8CC
    ldy $34
    lda dat_D961,y
    bne loc_D8C0
    ldy $35
    lda dat_D961,y
loc_D8C0:
    sta $00
    rts
loc_D8C3:
    lda $34
    bne loc_D8C9
    lda $35
loc_D8C9:
    sta $00
    rts
loc_D8CC:
    ldy $34
    lda $8975,y
    and #$02
    bne loc_D8E0
    ldy $35
    lda $8975,y
    and #$02
    bne loc_D8E0
    ldy #$00
loc_D8E0:
    sty $00
    rts

sub_D8E3:
    clc
    lda $04C0,x
    adc $04
    sta $08
    lda $04E0,x
    adc #$00
    sta $09
    jsr sub_DC0E
    rts

sub_D8F6:
    sec
    lda $04C0,x
    sbc $04
    sta $08
    lda $04E0,x
    sbc #$00
    sta $09
    jsr sub_DC0E
    rts

sub_D909:
    lda $05C0,x
    bpl loc_D918
    lda $00
    cmp #$0E
    beq loc_D918
    cmp #$05
    bne loc_D91B
loc_D918:
    lda $00
    rts
loc_D91B:
    lda $00
    pha
    lda $0B
    pha
    lda $0A
    pha
    and #$07
    sta $00
    clc
    lda $05C0,x
    eor #$FF
    adc #$01
    cmp $00
    bcs loc_D941
    stx $00
    tsx
    lda $0103,x
    ldx $00
    sta $00
    jmp loc_D953
loc_D941:
    clc
    lda $0A
    sbc $00
    sta $0A
    bcs loc_D950
    sbc #$0F
    sta $0A
    dec $0B
loc_D950:
    jsr sub_DC0E
loc_D953:
    pla
    sta $0A
    pla
    sta $0B
    pla
    cmp $00
    bne loc_D960
    lda #$00
loc_D960:
    rts
dat_D961:
    .byte $00,$00,$02,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00

sub_D971:
    lda $0400
    cmp #$16
    bcc loc_D97B
    jmp loc_D87D
loc_D97B:
    lda #$00
    sta $69
    jsr sub_DACC
    ldy $35
    lda dat_DA01,y
    beq loc_D9EB
    bpl loc_D9FE
    jsr sub_DA11
    bcc loc_D9EB
    lda $0400
    cmp #$10
    bcc loc_D9CE
    lda pad1_held
    and #$C0
    beq loc_D9A3
    lda pad1_held
    and #$01
    bne loc_D9A8
loc_D9A3:
    lda dat_DA01,y
    bne loc_D9FC
loc_D9A8:
    lda $0540
    bmi loc_D9A3
    lda $0400
    cmp #$11
    bcc loc_D9B7
    jsr b12_sub_8985
loc_D9B7:
    lda #$0A
    jsr sub_DABB
    ldx #$00
    stx $05A0
    stx $05C0
    stx $59
    lda dat_DA01,y
    and #$0F
    jmp loc_D9FE
loc_D9CE:
    ldy $34
    lda dat_DA01,y
    bpl loc_D9FE
    jsr sub_DA11
    bcc loc_D9FA
    lda pad1_held
    and #$C0
    beq loc_D9E6
    lda pad1_held
    and #$10
    bne loc_D9A8
loc_D9E6:
    lda dat_DA01,y
    bne loc_D9FC
loc_D9EB:
    ldy $34
    lda dat_DA01,y
    bpl loc_D9FE
    jsr sub_DA11
    lda dat_DA01,y
    bcs loc_D9FC
loc_D9FA:
    lda #$00
loc_D9FC:
    and #$0F
loc_D9FE:
    sta $00
    rts
dat_DA01:
    .byte $00,$00,$82,$00,$84,$05,$00,$02,$88,$89,$0A,$0B,$00,$00,$00,$8F

sub_DA11:
    lda #$40
    sta $01
    ldx #$00
    lda $0400
    cmp #$11
    bcc sub_DA30
    cmp #$15
    bcs sub_DA30
    lda pad1_held
    and #$C0
    bne loc_DA33
    lda $0420
    eor #$40
    jmp loc_DA33

sub_DA30:
    lda $0420,x
loc_DA33:
    and #$40
    beq loc_DA7E
    lda dat_DA01,y
    cmp #$89
    beq loc_DAB9
    pha
    clc
    lda $04A0,x
    adc $0560,x
    lda $08
    adc $0580,x
    sta $02
    eor $08
    sta $00
    pla
    cmp #$8F
    beq loc_DA6A
    lda $00
    and #$08
    bne loc_DAB7
    lda $01
    beq loc_DAB9
    lda $02
    and #$07
    eor #$07
    beq loc_DAB7
    bne loc_DAB9
loc_DA6A:
    lda $00
    and #$10
    bne loc_DAB7
    lda $01
    beq loc_DAB9
    lda $02
    and #$0F
    eor #$0F
    beq loc_DAB7
    bne loc_DAB9
loc_DA7E:
    lda dat_DA01,y
    cmp #$88
    beq loc_DAB9
    pha
    sec
    lda $04A0,x
    sbc $0560,x
    lda $08
    sbc $0580,x
    sta $00
    pla
    cmp #$8F
    beq loc_DAA9
    lda $00
    and #$07
    beq loc_DAB7
    lda $00
    eor $08
    and #$08
    beq loc_DAB9
    bne loc_DAB7
loc_DAA9:
    lda $00
    and #$0F
    beq loc_DAB7
    lda $00
    eor $08
    and #$10
    beq loc_DAB9
loc_DAB7:
    sec
    rts
loc_DAB9:
    clc
    rts

sub_DABB:
    cmp $0400
    beq loc_DACB
    sta $0400
    lda #$00
    sta $0460
    sta $0480
loc_DACB:
    rts

sub_DACC:
    lda #$0F
    sta $04
    ldx #$00

sub_DAD2:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    clc
    lda $0520,x
    adc $04
    bcs loc_DAE5
    cmp #$F0
    bcc loc_DAE8
loc_DAE5:
    adc #$0F
    sec
loc_DAE8:
    sta $0A
    lda $0540,x
    adc #$00
    bpl loc_DAF5
    lda #$00
    sta $0A
loc_DAF5:
    sta $0B
    jsr sub_DC0E
    lda $00
    sta $34
    sec
    lda $0520,x
    sbc $04
    bcs loc_DB09
    sbc #$0F
    clc
loc_DB09:
    sta $0A
    lda $0540,x
    sbc #$00
    bpl loc_DB16
    lda #$00
    sta $0A
loc_DB16:
    sta $0B
    jsr sub_DC0E
    lda $00
    sta $35
    jmp select_game_banks

sub_DB22:
    lda $0400
    cmp #$15
    bcc loc_DB2F
    lda #$00
    sta $00
    beq loc_DB2F
loc_DB2F:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx #$00
    lda #$06
    sta $04
    lda $0420
    and #$40
    beq loc_DB49
    jsr sub_D8F6
    jmp loc_DB4C
loc_DB49:
    jsr sub_D8E3
loc_DB4C:
    lda $00
    beq loc_DB55
    jsr sub_D909
    sta $00
loc_DB55:
    jmp select_game_banks

sub_DB58:
    lda $06
    beq loc_DB77
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    lda $04C0,x
    sta $08
    lda $04E0,x
    sta $09
    lda #$00
    sta $35
    jsr sub_DC0E
    jmp loc_DB8F
loc_DB77:
    lda $2F
    sta $04
    dec $04
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_D8E3
    jsr sub_D909
    sta $35
    jsr sub_D8F6
loc_DB8F:
    jsr sub_D909
    sta $34
    jsr select_game_banks
    ldx $4A
    lda $05C0,x
    bmi loc_DBAD
    ldy $34
    lda dat_D961,y
    bne loc_DBAA
    ldy $35
    lda dat_D961,y
loc_DBAA:
    sta $06
    rts
loc_DBAD:
    lda $34
    bne loc_DBB3
    lda $35
loc_DBB3:
    sta $06
    rts

sub_DBB6:
    lda $05
    beq loc_DBD3
    sec
    lda $30
    sbc #$04
    bcs loc_DBC3
    lda #$00
loc_DBC3:
    sta $0A
    jsr b12_sub_8DAA
    jsr sub_DC01
    lda $00
    sta $34
    ldx $4A
    bne loc_DBE7
loc_DBD3:
    lda $30
    sta $04
    dec $04
    jsr sub_DAD2
    ldx $4A
    ldy $35
    lda dat_DA01,y
    beq loc_DBE7
    bpl loc_DBFE
loc_DBE7:
    ldy $34
    lda dat_DA01,y
    bpl loc_DBFC
    lda #$40
    sta $01
    jsr sub_DA30
    lda dat_DA01,y
    bcs loc_DBFC
    lda #$00
loc_DBFC:
    and #$0F
loc_DBFE:
    sta $05
    rts

sub_DC01:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_DC0E
    jmp select_game_banks

sub_DC0E:
    ldy #$01
    lda $1C
    beq loc_DC1B
    dey
    cmp #$01
    bne loc_DC1B
    ldy $42
loc_DC1B:
    cpy $0B
    bcs loc_DC25
    sty $0B
    lda #$EF
    sta $0A
loc_DC25:
    jsr sub_DDA5
    lda $8400,y
    lsr a
    lsr a
    lsr a
    lsr a
    sta $00
    cmp #$06
    bcc loc_DC52
    cmp #$0E
    bcs loc_DC52
    sbc #$05
    asl a
    asl a
    tay
    lda $08
    and #$08
    beq loc_DC45
    iny
loc_DC45:
    lda $0A
    and #$08
    beq loc_DC4D
    iny
    iny
loc_DC4D:
    lda dat_DD00,y
    sta $00
loc_DC52:
    lda $00
    bne loc_DC70

sub_DC56:
    lda $08
    and #$F0
    sta $01
    lda $0A
    and #$F0
    sta $02
    lda $1C
    beq loc_DC71
    cmp #$01
    beq loc_DC6D
    jmp loc_DCCE
loc_DC6D:
    jmp loc_DCA4
loc_DC70:
    rts
loc_DC71:
    ldy $4C
loc_DC73:
    cpy #$20
    beq loc_DCA3
    lda $0780,y
    and #$0F
    cmp $09
    beq loc_DC85
loc_DC80:
    bcs loc_DCA3
    iny
    bne loc_DC73
loc_DC85:
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DC80
    lda $07A0,y
    and #$0F
    cmp $0B
    bne loc_DC80
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DC80
    jmp loc_DD20
loc_DCA3:
    rts
loc_DCA4:
    ldy $4C
loc_DCA6:
    cpy #$20
    beq loc_DCCD
    lda $07A0,y
    and #$0F
    cmp $0B
    beq loc_DCB8
loc_DCB3:
    bcs loc_DCCD
    iny
    bne loc_DCA6
loc_DCB8:
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DCB3
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DCB3
    jmp loc_DD20
loc_DCCD:
    rts
loc_DCCE:
    ldy $4C
loc_DCD0:
    cpy #$20
    beq loc_DCF7
    lda $0780,y
    and #$0F
    cmp $09
    beq loc_DCE2
loc_DCDD:
    bcs loc_DCF7
    iny
    bne loc_DCD0
loc_DCE2:
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DCDD
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DCDD
    jmp loc_DD20
loc_DCF7:
    rts
dat_DCF8:
    .byte $01,$02,$04,$08,$10,$20,$40,$80
dat_DD00:
    .byte $00,$00,$01,$01,$00,$00,$07,$07,$08,$00,$08,$00,$00,$09,$00,$09
    .byte $08,$00,$08,$03,$00,$09,$03,$09,$00,$00,$08,$00,$00,$00,$00,$09
loc_DD20:
    lda $07C0,y
    bpl loc_DD3C
    sty $00
    ldy planet
    lda dat_DD97,y
    tay
    lda tbl_DD9D,y
    sta $0C
    lda tbl_DDA1,y
    sta $0D
    ldy $00
    jmp ($0C)
loc_DD3C:
    rts
loc_DD3D:
    lda #$03
    sta $00
    rts
loc_DD42:
    lda $07C0,y
    and #$01
    beq loc_DD4E
    lda #$0F
    sta $00
    rts
loc_DD4E:
    lda #$03
loc_DD50:
    sta $00
    rts
loc_DD53:
    lda $07C0,y
    beq loc_DD63
    and #$07
    cmp #$04
    bcc loc_DD68
    lda #$0F
    sta $00
    rts
loc_DD63:
    lda #$03
    sta $00
    rts
loc_DD68:
    txa
    bne loc_DD63
    lda $69
    beq loc_DD63
    lda $05C0
    bpl loc_DD63
    lda $07E0,y
    bne loc_DD63
    lda #$02
    sta $07E0,y
    bne loc_DD63
loc_DD80:
    lda stage_in_planet
    cmp #$03
    bne loc_DD92
    lda $07C0,y
    and #$0F
    beq loc_DD92
    lda #$02
    sta $00
    rts
loc_DD92:
    lda #$03
    sta $00
    rts
dat_DD97:
    .byte $00,$01,$00,$02,$03,$00
tbl_DD9D:
    .byte <loc_DD3D,<loc_DD42,<loc_DD53,<loc_DD80
tbl_DDA1:
    .byte >loc_DD3D,>loc_DD42,>loc_DD53,>loc_DD80

sub_DDA5:
    lda $09
    sta $00
    lda $1C
    and #$01
    php
    lda $0B
    plp
    bne loc_DDB7
    asl a
    asl a
    ora $00
loc_DDB7:
    sta $00
    tay
    lda $036C,y
    sta $00
    lda $0A
    and #$E0
    sta $01
    lda $08
    lsr a
    lsr a
    lsr a
    ora $01
    lsr a
    lsr a
    sta $0C
    lsr a
    lsr a
    lsr a
    sta $0D
    lda $00
    sta $01
    lda #$00
    lsr $01
    ror a
    lsr $01
    ror a
    sta $0E
    ldy $01
    sty $0F
    lsr $01
    ror a
    lsr $01
    ror a
    lsr $01
    ror a
    clc
    adc $0E
    sta $0E
    lda $0F
    adc $01
    sta $0F
    clc
    lda $0F
    adc #$8D
    sta $0F
    lda $0C
    pha
    tay
    lda ($0E),y
    sta $0C
    clc
    lda #$40
    adc $0D
    tay
    lda ($0E),y
    sta $01
    pla
    and #$07
    eor #$07
    tay
    lda dat_DCF8,y
    and $01
    php
    lda #$00
    plp
    beq loc_DE27
    lda #$01
loc_DE27:
    asl $0C
    rol a
    asl $0C
    rol a
    sta $0D
    clc
    lda $0D
    adc #$85
    sta $0D
    ldy #$00
    lda $08
    and #$10
    beq loc_DE3F
    iny
loc_DE3F:
    lda $0A
    and #$10
    beq loc_DE47
    iny
    iny
loc_DE47:
    lda ($0C),y
    tay
    rts

sub_DE4B:
    lda planet
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jmp b09_loc_BFFD

sub_DE59:
    lda planet
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jmp b09_loc_BFFA

sub_DE67:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFF7
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx $4A
    rts
    .byte $A9,$09,$85,$A1,$20,$00,$C0,$20,$F4,$BF,$20,$7F,$C0,$A6,$4A,$60

sub_DE93:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFF1
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx $4A
    rts

sub_DEAF:
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFEE
    jsr select_game_banks
    ldx $4A
    rts

sub_DEBF:
    jsr sub_DFF3
    jsr sub_E034
    rts

sub_DEC6:
    jsr sub_DFF3
    lda $05A0,x
    pha
    lda $05C0,x
    pha
    clc
    lda $05A0,x
    adc $65
    sta $05A0,x
    lda $05C0,x
    adc $66
    sta $05C0,x
    jsr sub_E034
    pla
    sta $05C0,x
    pla
    sta $05A0,x
    jmp loc_E08D

sub_DEF0:
    jsr sub_DEC6
    jmp sub_DEFC

sub_DEF6:
    jsr sub_DFF3
    jsr sub_E034

sub_DEFC:
    lda #$00
    sta $00
    lda $0420,x
    and #$01
    beq loc_DF10
    jsr sub_D456
    bcc loc_DF10
    lda #$01
    sta $00
loc_DF10:
    lda $0420,x
    and #$02
    beq loc_DF22
    jsr sub_D54A
    bcc loc_DF22
    lda #$02
    ora $00
    sta $00
loc_DF22:
    rts

sub_DF23:
    jsr sub_DF37
    jmp sub_DEFC

sub_DF29:
    jsr sub_DF2F
    jmp sub_DEFC

sub_DF2F:
    lda #$01
    sta $05
    sta $06
    bne loc_DF3D

sub_DF37:
    lda #$00
    sta $05
    sta $06
loc_DF3D:
    jsr sub_DFF3
    lda $0420,x
    and #$40
    beq loc_DF75
    sec
    lda $04C0,x
    sbc $2F
    sta $08
    lda $04E0,x
    sbc #$00
    sta $09
    jsr sub_DBB6
    lda $05
    beq loc_DFA2
    lda $08
    and #$07
    eor #$07
    sec
    adc $04C0,x
    sta $04C0,x
    lda $04E0,x
    adc #$00
    sta $04E0,x
    jmp loc_DFA2
loc_DF75:
    clc
    lda $04C0,x
    adc $2F
    sta $08
    lda $04E0,x
    adc #$00
    sta $09
    jsr sub_DBB6
    lda $05
    beq loc_DFA2
    lda $08
    and #$07
    sta $00
    sec
    lda $04C0,x
    sbc $00
    sta $04C0,x
    lda $04E0,x
    sbc #$00
    sta $04E0,x
loc_DFA2:
    jsr sub_E034
    lda $05C0,x
    bpl loc_DFD2
    lda $30
    jsr b12_sub_8DAA
    jsr sub_DB58
    lda $06
    beq loc_DFF2
    lda $0A
    and #$07
    sec
    sta $0B
    jsr sub_E0D2
    lda $0420,x
    and #$10
    beq loc_DFF2
    lda #$FF
    sta $05A0,x
    sta $05C0,x
    jmp loc_DFF2
loc_DFD2:
    lda $30
    jsr b12_sub_8D8B
    jsr sub_DB58
    lda $06
    beq loc_DFF2
    lda #$00
    sta $05C0,x
    sta $05A0,x
    lda $0A
    and #$07
    eor #$07
    sec
    sta $0B
    jsr sub_E0AF
loc_DFF2:
    rts

sub_DFF3:
    lda $0420,x
    and #$40
    beq $E018

sub_DFFA:
    sec
    lda $04A0,x
    .byte $FD,$60   ; sbc $0560,x  (continues in bank 15)
