; Paint -- bank $1C6, file $38C000-$38DFFF, CPU $C000-$DFFF
; code 2659 bytes, CPU data 3078, graphics 96, untouched 3470
.segment "BANK_1C6"

; data region $38C000-$38C000 (unused): bank 1C6 $C000: bank ID byte ($0C, the bank's offset in the module in 4 KB units, see $380000); nothing reads it
    .byte $0C
LC001:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03,$01,$03
    .byte $01,$03,$01,$03,$01,$03,$01,$03,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$03,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $03,$03,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$03,$00,$00
    .byte $00,$00,$03,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03
    .byte $00,$00,$03,$03,$03,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03,$03,$03
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$03,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$03,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$03,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00
    .byte $01,$03,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$03,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03
    .byte $00,$00,$03,$03,$03,$01,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01
    .byte $01,$03,$01,$01,$01,$01,$01,$03,$03,$01,$01,$01,$01,$03,$03,$03
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$03,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $03,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC3C1:
; data region $38C3C1-$38C3C4 (unused): bank 1C6 $C3C1-$C3C4: entry 0 of the 4-byte round table $C3C1 (timer digits and stage number, read at $B96F-$B981 with RoundNumber * 4); RoundNumber starts at 1 (STA at $B909) and only counts up (INC at $B88D), so entry 0 is never read
    .byte $03
LC3C2:
    .byte $00
LC3C3:
    .byte $00
LC3C4:
    .byte $00,$02,$00,$00,$00,$01,$08,$02,$00,$01,$07,$03,$00,$01,$07,$04
    .byte $00,$01,$06,$05,$00,$01,$06,$06,$00,$01,$05,$07,$00,$01,$09,$01
    .byte $00,$01,$05,$08,$00,$01,$04,$09,$00,$01,$04,$0A,$00,$01,$03,$0B
    .byte $00,$01,$03,$0C,$00,$01,$03,$00,$00,$01,$02,$01,$00,$01,$02,$02
    .byte $00,$01,$02,$03,$00,$01,$01,$04,$00,$01,$01,$05,$00,$01,$01,$06
    .byte $00,$01,$00,$07,$00,$01,$00,$08,$00,$01,$00,$09,$00,$00,$09,$0A
    .byte $05,$00,$09,$0B,$05,$00,$09,$0C,$00,$00,$09,$02,$00,$00,$08,$05
    .byte $05,$00,$08,$00,$05,$00,$08,$01,$00
; data region $38C43D-$38C440 (unused): bank 1C6 $C43D-$C440: entry $1F of the round table $C3C1; State41 returns to the menu when RoundNumber reaches $1F (CMP #$1F / JMP ReturnToMenu at $B92B-$B92F) before it reads the table at $B96F, so only entries 1-$1E are read
    .byte $00,$08,$07,$00
DrawScore:
; seven digits $05C1-$05C7 drawn down one column (PPU $00C4, $0104, ... by $40) with QueueDigitTile
    LDA ScoreDigits             ; C441
    ASL A                       ; C444
    TAY                         ; C445
    LDA #$C4                    ; C446
    STA $02                     ; C448
    LDA #$00                    ; C44A
    STA $03                     ; C44C
    JSR QueueDigitTile          ; C44E
    LDA ScoreDigits+1           ; C451
    ASL A                       ; C454
    TAY                         ; C455
    LDA #$04                    ; C456
    STA $02                     ; C458
    LDA #$01                    ; C45A
    STA $03                     ; C45C
    JSR QueueDigitTile          ; C45E
    LDA ScoreDigits+2           ; C461
    ASL A                       ; C464
    TAY                         ; C465
    LDA #$44                    ; C466
    STA $02                     ; C468
    LDA #$01                    ; C46A
    STA $03                     ; C46C
    JSR QueueDigitTile          ; C46E
    LDA ScoreDigits+3           ; C471
    ASL A                       ; C474
    TAY                         ; C475
    LDA #$84                    ; C476
    STA $02                     ; C478
    LDA #$01                    ; C47A
    STA $03                     ; C47C
    JSR QueueDigitTile          ; C47E
    LDA ScoreDigits+4           ; C481
    ASL A                       ; C484
    TAY                         ; C485
    LDA #$C4                    ; C486
    STA $02                     ; C488
    LDA #$01                    ; C48A
    STA $03                     ; C48C
    JSR QueueDigitTile          ; C48E
    LDA ScoreDigits+5           ; C491
    ASL A                       ; C494
    TAY                         ; C495
    LDA #$04                    ; C496
    STA $02                     ; C498
    LDA #$02                    ; C49A
    STA $03                     ; C49C
    JSR QueueDigitTile          ; C49E
    LDA ScoreDigits+6           ; C4A1
    ASL A                       ; C4A4
    TAY                         ; C4A5
    LDA #$44                    ; C4A6
    STA $02                     ; C4A8
    LDA #$02                    ; C4AA
    STA $03                     ; C4AC
    JSR QueueDigitTile          ; C4AE
    RTS                         ; C4B1
LC4B2:
; data region $38C4B2-$38C4B2 (table): bank 1C6 $C4B2: the low byte of entry 0 (digit 0) of the digit tile table (10 words), read by LDA $C4B2,Y at $C4C6 in QueueDigitTile with Y = 2 x digit (every caller does ASL A / TAY before the JSR). Recordings read its high byte $C4B3, which only LDA $C4B3,Y at $C4CB with Y = 0 reaches (Y is even), so the load before it read $C4B2. Its own read flag is also the dummy read after the RTS at $C4B1
    .byte $00
LC4B3:
    .byte $08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08,$0C,$08,$0E,$08,$10
    .byte $08,$12,$08
QueueDigitTile:
; digit Y/2: tile pair from table $C4B2 (1 x 1 block) queued to PPU ($02) with QueueScreenBlockX2
    LDA LC4B2,Y                 ; C4C6
    STA $04                     ; C4C9
    LDA LC4B3,Y                 ; C4CB
    STA $05                     ; C4CE
    LDA #$01                    ; C4D0
    STA $06                     ; C4D2
    LDA #$01                    ; C4D4
    STA $07                     ; C4D6
    JSR QueueScreenBlockX2      ; C4D8
    RTS                         ; C4DB
AddBonusToScore:
; adds the bonus digits $05BC-$05BF to the score digits $05C4-$05C7 with carries; 9,999,999 is the cap
    LDA #$00                    ; C4DC
    STA BonusCarry              ; C4DE
    LDA ScoreDigits+6           ; C4E1
    CLC                         ; C4E4
    ADC BonusDigits+3           ; C4E5
    STA ScoreDigits+6           ; C4E8
    LDA ScoreDigits+6           ; C4EB
    CMP #$0A                    ; C4EE
    BCC LC4F7                   ; C4F0
    LDA #$01                    ; C4F2
    STA BonusCarry              ; C4F4
LC4F7:
    LDA ScoreDigits+5           ; C4F7
    CLC                         ; C4FA
    ADC BonusDigits+2           ; C4FB
    STA ScoreDigits+5           ; C4FE
    JSR SetScoreCarryBit1       ; C501
    LDA ScoreDigits+4           ; C504
    CLC                         ; C507
    ADC BonusDigits+1           ; C508
    STA ScoreDigits+4           ; C50B
    JSR SetScoreCarryBit2       ; C50E
    LDA ScoreDigits+3           ; C511
    CLC                         ; C514
    ADC BonusDigits             ; C515
    STA ScoreDigits+3           ; C518
    JSR SetScoreCarryBit3       ; C51B
    LDA BonusCarry              ; C51E
    AND #$01                    ; C521
    BEQ LC53B                   ; C523
    LDA ScoreDigits+6           ; C525
    SEC                         ; C528
    SBC #$0A                    ; C529
    STA ScoreDigits+6           ; C52B
    INC ScoreDigits+5           ; C52E
    LDA ScoreDigits+5           ; C531
    CMP #$0A                    ; C534
    BNE LC53B                   ; C536
    JSR SetScoreCarryBit1       ; C538
LC53B:
    LDA BonusCarry              ; C53B
    AND #$02                    ; C53E
    LSR A                       ; C540
    BEQ LC559                   ; C541
    LDA ScoreDigits+5           ; C543
    SEC                         ; C546
    SBC #$0A                    ; C547
    STA ScoreDigits+5           ; C549
    INC ScoreDigits+4           ; C54C
    LDA ScoreDigits+4           ; C54F
    CMP #$0A                    ; C552
    BNE LC559                   ; C554
    JSR SetScoreCarryBit2       ; C556
LC559:
    LDA BonusCarry              ; C559
    AND #$04                    ; C55C
    LSR A                       ; C55E
    LSR A                       ; C55F
    BEQ LC578                   ; C560
    LDA ScoreDigits+4           ; C562
    SEC                         ; C565
    SBC #$0A                    ; C566
    STA ScoreDigits+4           ; C568
    INC ScoreDigits+3           ; C56B
    LDA ScoreDigits+3           ; C56E
    CMP #$0A                    ; C571
    BNE LC578                   ; C573
    JSR SetScoreCarryBit3       ; C575
LC578:
    LDA BonusCarry              ; C578
    AND #$08                    ; C57B
    LSR A                       ; C57D
    LSR A                       ; C57E
    LSR A                       ; C57F
    BEQ LC5AF                   ; C580
    LDA ScoreDigits+3           ; C582
    SEC                         ; C585
    SBC #$0A                    ; C586
    STA ScoreDigits+3           ; C588
    LDA ScoreDigits+2           ; C58B
    CMP #$09                    ; C58E
    BNE LC5B0                   ; C590
    LDA #$00                    ; C592
    STA ScoreDigits+2           ; C594
    LDA ScoreDigits+1           ; C597
    CMP #$09                    ; C59A
    BNE LC5B6                   ; C59C
    LDA #$00                    ; C59E
    STA ScoreDigits+1           ; C5A0
    LDA ScoreDigits             ; C5A3
    CMP #$09                    ; C5A6
    BNE LC5BA                   ; C5A8
    LDA #$09                    ; C5AA
    JSR FillScoreDigits         ; C5AC
LC5AF:
    RTS                         ; C5AF
LC5B0:
    INC ScoreDigits+2           ; C5B0
    LDA #$00                    ; C5B3
    RTS                         ; C5B5
LC5B6:
    INC ScoreDigits+1           ; C5B6
    RTS                         ; C5B9
LC5BA:
    INC ScoreDigits             ; C5BA
    RTS                         ; C5BD
    .incbin "baserom.bin", $38C5BE, $0400   ; 6% drawn as graphics, 9% read by CPU
LC9BE:
    .addr LC9D8                 ; C9BE
    .addr LCA64                 ; C9C0
    .addr LCAF0                 ; C9C2
    .addr LCB7C                 ; C9C4
    .addr LCC08                 ; C9C6
    .addr LCC94                 ; C9C8
    .addr LCD20                 ; C9CA
    .addr LCDAC                 ; C9CC
    .addr LCE38                 ; C9CE
    .addr LCEC4                 ; C9D0
    .addr LCF50                 ; C9D2
    .addr LCFDC                 ; C9D4
    .addr LD068                 ; C9D6
LC9D8:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC9E4                 ; C9E2
LC9E4:
    .byte $0E,$00,$07,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCA64:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCA70                 ; CA6E
LCA70:
    .byte $0E,$00,$09,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$07,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00
LCABE:
    .byte $0E
LCABF:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00
LCAF0:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCAFC                 ; CAFA
LCAFC:
    .byte $0E,$00,$02,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$07,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$09,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCB7C:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCB88                 ; CB86
LCB88:
    .byte $0E,$00,$19,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$07,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCC08:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCC14                 ; CC12
LCC14:
    .byte $0E,$00,$12,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$07,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCC94:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCCA0                 ; CC9E
LCCA0:
    .byte $0E,$00,$26,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$08,$00,$07,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCD20:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCD2C                 ; CD2A
LCD2C:
    .byte $0E,$00,$0E,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$08,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCDAC:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCDB8                 ; CDB6
LCDB8:
    .byte $0E,$00,$10,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCE38:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCE44                 ; CE42
LCE44:
    .byte $0E,$00,$13,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCEC4:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCED0                 ; CECE
LCED0:
    .byte $0E,$00,$14,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCF50:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCF5C                 ; CF5A
LCF5C:
    .byte $0E,$00,$04,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LCFDC:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LCFE8                 ; CFE6
LCFE8:
    .byte $0E,$00,$18,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LD068:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LD074                 ; D072
LD074:
    .byte $0E,$00,$17,$00,$16,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $37,$00,$09,$00,$19,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$02,$00,$12,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$07,$00,$26,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LD0F4:
    LDA #$00                    ; D0F4
    STA MapSpeedY               ; D0F6
    LDA #$00                    ; D0F8
    STA MapSpeedX               ; D0FA
    LDA #$80                    ; D0FC
    STA MapScrollRequest        ; D0FE
    LDA PadHeld                 ; D100
    AND #$01                    ; D102
    BEQ LD10A                   ; D104
    LDA #$02                    ; D106
    STA MapSpeedX               ; D108
LD10A:
    LDA PadHeld                 ; D10A
    AND #$02                    ; D10C
    BEQ LD114                   ; D10E
    LDA #$FE                    ; D110
    STA MapSpeedX               ; D112
LD114:
    LDA PadHeld                 ; D114
    AND #$04                    ; D116
    BEQ LD11E                   ; D118
    LDA #$02                    ; D11A
    STA MapSpeedY               ; D11C
LD11E:
    LDA PadHeld                 ; D11E
    AND #$08                    ; D120
    BEQ LD128                   ; D122
    LDA #$FE                    ; D124
    STA MapSpeedY               ; D126
LD128:
    RTS                         ; D128
RunStateMachine:
    JSR RandomNext              ; D129
    LDA PadHeld                 ; D12C
    BEQ LD133                   ; D12E
    JSR RandomNext              ; D130
LD133:
    LDA StateMajor              ; D133
    LSR A                       ; D135
    LSR A                       ; D136
    LSR A                       ; D137
    LSR A                       ; D138
    JSR JumpTableA              ; D139
    .word StateMajor0           ; D13C
    .word StateMajor1           ; D13E
    .word StateMajor2           ; D140
    .word StateMajor3           ; D142
    .word StateMajor4           ; D144
; data region $38D146-$38D149 (unused): bank 1C6 $D146-$D149: entries 5 and 6 (StateMajor5, StateMajor6, two RTS at $D195/$D196) of the StateMajor JumpTableA table at $D13C; SetStateMajor is given only $10, $20, $40, $41, $42 in the module and NextStateMajor/IncStateMajor are never called, so they are never read
    .word StateMajor5           ; D146
    .word StateMajor6           ; D148
StateMajor0:
    LDA #$A0                    ; D14A
    STA PPUCTRL_Shadow          ; D14C
    LDA PPUMASK_Shadow          ; D14E
    ORA #$1E                    ; D150
    STA PPUMASK_Shadow          ; D152
    LDA #$40                    ; D154
    STA Reg2010_Shadow          ; D156
    JSR ClearAllObjects         ; D158
    LDA #$10                    ; D15B
    JSR SetStateMajor           ; D15D
    LDA #$FE                    ; D160
    STA SndRequest              ; D162
    RTS                         ; D165
StateMajor1:
    LDA #$20                    ; D166
    JSR SetStateMajor           ; D168
    RTS                         ; D16B
StateMajor2:
    LDA #$40                    ; D16C
    JSR SetStateMajor           ; D16E
    RTS                         ; D171
StateMajor3:
    LDA #$40                    ; D172
    JSR SetStateMajor           ; D174
    RTS                         ; D177
; data region $38D178-$38D178 (unused): bank 1C6 $D178: a lone RTS after the RTS of StateMajor3 ($D172-$D177); nothing jumps to $D178
    .byte $60
StateMajor4:
    LDY PlayModeIndex           ; D179
    LDA LD192,Y                 ; D17C
    STA AddrA000Bank            ; D17F
    JSR MapRomA000              ; D181
    LDA PlayModeIndex           ; D184
    AND #$0F                    ; D187
    JSR JumpTableA              ; D189
    .addr B1C1_B8E4             ; D18C
; data region $38D18E-$38D191 (unused): bank 1C6 $D18E-$D191: entries 1 and 2 of the JumpTableA table of StateMajor4 (PlayModeIndex & $0F at $D184), both $B8E4 like entry 0; PlayModeIndex ($0512) is only cleared by ProMain and never written by the game, so only entry 0 is read
    .addr B1C1_B8E4             ; D18E
    .addr B1C1_B8E4             ; D190
LD192:
    .byte $02
; data region $38D193-$38D194 (unused): bank 1C6 $D193-$D194: entries 1 and 2 of the $A000 bank table $D192 (LDA $D192,Y at $D17C with Y = PlayModeIndex), never read since PlayModeIndex is always 0 (see $38D18E)
    .byte $02,$02
StateMajor5:
    RTS                         ; D195
StateMajor6:
    RTS                         ; D196
LoadStage:
    LDA #$00                    ; D197
    STA MapScrollRequest        ; D199
    LDA PPUCTRL_Shadow          ; D19B
    AND #$7F                    ; D19D
    STA PPUCTRL                 ; D19F
    LDA PPUMASK_Shadow          ; D1A2
    AND #$F7                    ; D1A4
    AND #$EF                    ; D1A6
    STA PPUMASK                 ; D1A8
    JSR ClearPaletteBuffer      ; D1AB
    JSR WaitVBlankStart         ; D1AE
    JSR UploadPalette           ; D1B1
    LDA Reg4106_Shadow          ; D1B4
    STA VT_4106                 ; D1B6
    LDA StageNumber             ; D1B9
    ASL A                       ; D1BB
    TAY                         ; D1BC
    LDA LC9BE,Y                 ; D1BD
    STA $04                     ; D1C0
    LDA LC9BE+1,Y               ; D1C2
    STA $05                     ; D1C5
    BCC LD1D3                   ; D1C7
    LDA LCABE,Y                 ; D1C9
    STA $04                     ; D1CC
    LDA LCABF,Y                 ; D1CE
    STA $05                     ; D1D1
LD1D3:
    LDY #$00                    ; D1D3
    LDA ($04),Y                 ; D1D5
    STA StageLayout             ; D1D7
    INY                         ; D1D9
    LDA ($04),Y                 ; D1DA
    STA StageGfxBits            ; D1DC
    INY                         ; D1DE
    LDA ($04),Y                 ; D1DF
    STA StageRecordByte2        ; D1E1
    INY                         ; D1E3
    LDA ($04),Y                 ; D1E4
    STA StageRecordByte3        ; D1E6
    INY                         ; D1E8
    LDA ($04),Y                 ; D1E9
    STA StageChrBank0           ; D1EB
    INY                         ; D1ED
    LDA ($04),Y                 ; D1EE
    STA StageChrBank1           ; D1F0
    INY                         ; D1F2
LD1F3:
    LDA ($04),Y                 ; D1F3
LD1F5:
    STA StageChrHiBits          ; D1F5
    INY                         ; D1F7
    LDA ($04),Y                 ; D1F8
    STA StageRecordByte7        ; D1FA
    INY                         ; D1FC
    LDA ($04),Y                 ; D1FD
    STA StageFirstScreen        ; D1FF
    INY                         ; D201
    LDA ($04),Y                 ; D202
    STA StageFirstScreen+1      ; D204
    INY                         ; D206
    LDA ($04),Y                 ; D207
    STA StagePalettePtr         ; D209
    INY                         ; D20B
    LDA ($04),Y                 ; D20C
    STA StagePalettePtr+1       ; D20E
    LDA Reg2010_Shadow          ; D210
    AND #$6D                    ; D212
    ORA #$04                    ; D214
    ORA StageGfxBits            ; D216
    STA Reg2010_Shadow          ; D218
    STA VT_GFXCTRL1             ; D21A
    LDA Reg2010_Shadow          ; D21D
    AND #$10                    ; D21F
    BEQ LD239                   ; D221
    LDA LaunchChrBase           ; D223
    CLC                         ; D225
    ADC #$01                    ; D226
    ASL A                       ; D228
    CLC                         ; D229
    ADC StageChrBank0           ; D22A
    STA StageChrBank0           ; D22C
    LDA LaunchChrBase           ; D22E
    CLC                         ; D230
    ADC #$01                    ; D231
    ASL A                       ; D233
    CLC                         ; D234
    ADC StageChrBank1           ; D235
    STA StageChrBank1           ; D237
LD239:
    LDA Reg2010_Shadow          ; D239
    AND #$10                    ; D23B
    BNE LD25B                   ; D23D
    LDA LaunchChrBase           ; D23F
    CLC                         ; D241
    ADC #$01                    ; D242
    ASL A                       ; D244
    ASL A                       ; D245
    ASL A                       ; D246
    ASL A                       ; D247
    CLC                         ; D248
    ADC StageChrBank0           ; D249
    STA StageChrBank0           ; D24B
    LDA LaunchChrBase           ; D24D
    CLC                         ; D24F
    ADC #$01                    ; D250
    ASL A                       ; D252
    ASL A                       ; D253
    ASL A                       ; D254
    ASL A                       ; D255
    CLC                         ; D256
    ADC StageChrBank1           ; D257
    STA StageChrBank1           ; D259
LD25B:
    LDA StageChrBank0           ; D25B
    STA ChrBank0000             ; D25D
    LDA StageChrBank1           ; D25F
    STA ChrBank0800             ; D261
    JSR WriteChrBanks           ; D263
    LDA Reg2018_Shadow          ; D266
    AND #$F7                    ; D268
    ORA StageChrHiBits          ; D26A
    STA Reg2018_Shadow          ; D26C
    STA VT_CHR_VA18             ; D26E
    JSR DrawStageNametables     ; D271
    LDA StagePalettePtr         ; D274
    STA $04                     ; D276
    LDA StagePalettePtr+1       ; D278
    STA $05                     ; D27A
    LDY #$00                    ; D27C
    LDX #$00                    ; D27E
LD280:
    LDA ($04),Y                 ; D280
    STA PaletteBuffer,X         ; D282
    INY                         ; D285
    LDA ($04),Y                 ; D286
    STA PaletteBytes+128,X      ; D288
    INY                         ; D28B
    INX                         ; D28C
    CPX #$10                    ; D28D
    BNE LD280                   ; D28F
    LDX #$00                    ; D291
LD293:
    LDA ($04),Y                 ; D293
    STA PaletteBytes+32,X       ; D295
    INY                         ; D298
    LDA ($04),Y                 ; D299
    STA PaletteBytes+160,X      ; D29B
    INY                         ; D29E
    INX                         ; D29F
    CPX #$10                    ; D2A0
    BNE LD293                   ; D2A2
    LDX #$00                    ; D2A4
LD2A6:
    LDA ($04),Y                 ; D2A6
    STA PaletteBytes+64,X       ; D2A8
    INY                         ; D2AB
    LDA ($04),Y                 ; D2AC
    STA PaletteBytes+192,X      ; D2AE
    INY                         ; D2B1
    INX                         ; D2B2
    CPX #$10                    ; D2B3
    BNE LD2A6                   ; D2B5
    LDX #$00                    ; D2B7
LD2B9:
    LDA ($04),Y                 ; D2B9
    STA PaletteBytes+96,X       ; D2BB
    INY                         ; D2BE
    LDA ($04),Y                 ; D2BF
    STA PaletteBytes+224,X      ; D2C1
    INY                         ; D2C4
    INX                         ; D2C5
    CPX #$10                    ; D2C6
    BNE LD2B9                   ; D2C8
    LDA PaletteBuffer           ; D2CA
    STA PaletteBytes+8          ; D2CD
    STA PaletteBytes+16         ; D2D0
    STA PaletteBytes+24         ; D2D3
    LDA StageStartNametable     ; D2D6
    AND #$03                    ; D2D8
    STA $0F                     ; D2DA
    LDA PPUCTRL_Shadow          ; D2DC
    AND #$FC                    ; D2DE
    ORA $0F                     ; D2E0
    STA PPUCTRL_Shadow          ; D2E2
    LDA StageStartScrollY       ; D2E4
    AND #$0F                    ; D2E6
    ASL A                       ; D2E8
    ASL A                       ; D2E9
    ASL A                       ; D2EA
    ASL A                       ; D2EB
    STA ScrollY                 ; D2EC
    LDA StageStartScrollX       ; D2EE
    AND #$0F                    ; D2F0
    ASL A                       ; D2F2
    ASL A                       ; D2F3
    ASL A                       ; D2F4
    ASL A                       ; D2F5
    STA ScrollX                 ; D2F6
    LDA StageStartScrollY       ; D2F8
    AND #$10                    ; D2FA
    LSR A                       ; D2FC
    LSR A                       ; D2FD
    LSR A                       ; D2FE
    STA $0F                     ; D2FF
    LDA StageStartScrollX       ; D301
    AND #$10                    ; D303
    LSR A                       ; D305
    LSR A                       ; D306
    LSR A                       ; D307
    LSR A                       ; D308
    ORA $0F                     ; D309
    CLC                         ; D30B
    ADC #$00                    ; D30C
    AND #$03                    ; D30E
    STA $0F                     ; D310
    LDA PPUCTRL_Shadow          ; D312
    AND #$FC                    ; D314
    ORA $0F                     ; D316
    STA PPUCTRL_Shadow          ; D318
    JSR WaitVBlankStart         ; D31A
    JSR UploadPalette           ; D31D
    LDA ScrollX                 ; D320
    STA PPUSCROLL               ; D322
    LDA ScrollY                 ; D325
    STA PPUSCROLL               ; D327
    LDA Reg2010_Shadow          ; D32A
    STA VT_GFXCTRL1             ; D32C
    LDA PPUCTRL_Shadow          ; D32F
    STA PPUCTRL                 ; D331
    LDA PPUMASK_Shadow          ; D334
    STA PPUMASK                 ; D336
    RTS                         ; D339
DrawStageNametables:
    LDA StageLayout             ; D33A
    AND #$03                    ; D33C
    JSR JumpTableA              ; D33E
; data region $38D341-$38D342 (unused): bank 1C6 $D341-$D342: entry 0 (DrawNametablesLayout0) of the JumpTableA table of DrawStageNametables (StageLayout & 3); all 13 stage records of the table $C9BE (stages 0-12, the only ones the round table gives) have layout byte 1, so entry 0 is never read
    .word DrawNametablesLayout0 ; D341
    .word DrawNametablesLayout1 ; D343
; data region $38D345-$38D348 (unused): bank 1C6 $D345-$D348: entries 2 and 3 (DrawNametablesLayout2/3) of the JumpTableA table of DrawStageNametables; every stage record has layout 1 (see $38D341)
    .word DrawNametablesLayout2 ; D345
    .word DrawNametablesLayout3 ; D347
DrawNametablesLayout0:
    LDA #$00                    ; D349
    STA ScreenOffset            ; D34B
    LDA #$00                    ; D34D
    STA $00                     ; D34F
    LDA #$20                    ; D351
    STA $01                     ; D353
    JSR DrawNametable           ; D355
    RTS                         ; D358
DrawNametablesLayout1:
    LDA #$00                    ; D359
    STA ScreenOffset            ; D35B
    LDA #$00                    ; D35D
    STA $00                     ; D35F
    LDA #$20                    ; D361
    STA $01                     ; D363
    JSR DrawNametable           ; D365
    LDA #$01                    ; D368
    STA ScreenOffset            ; D36A
    LDA #$00                    ; D36C
    STA $00                     ; D36E
    LDA #$2C                    ; D370
    STA $01                     ; D372
    JSR DrawNametable           ; D374
    RTS                         ; D377
DrawNametablesLayout2:
    LDA #$00                    ; D378
    STA ScreenOffset            ; D37A
    LDA #$00                    ; D37C
    STA $00                     ; D37E
    LDA #$20                    ; D380
    STA $01                     ; D382
    JSR DrawNametable           ; D384
    LDA #$01                    ; D387
    STA ScreenOffset            ; D389
    LDA #$00                    ; D38B
    STA $00                     ; D38D
    LDA #$2C                    ; D38F
    STA $01                     ; D391
    JSR DrawNametable           ; D393
    RTS                         ; D396
DrawNametablesLayout3:
    LDA #$00                    ; D397
    STA ScreenOffset            ; D399
    LDA #$00                    ; D39B
    STA $00                     ; D39D
    LDA #$20                    ; D39F
    STA $01                     ; D3A1
    JSR DrawNametable           ; D3A3
    RTS                         ; D3A6
DrawNametable:
    LDA StageFirstScreen        ; D3A7
    CLC                         ; D3A9
    ADC ScreenOffset            ; D3AA
    STA $06                     ; D3AC
    LDA StageFirstScreen+1      ; D3AE
    ADC #$00                    ; D3B0
    STA $07                     ; D3B2
    LSR $06                     ; D3B4
    ROR $07                     ; D3B6
    LSR $06                     ; D3B8
    ROR $07                     ; D3BA
    LSR $06                     ; D3BC
    ROR $07                     ; D3BE
    LDA #$05                    ; D3C0
    CLC                         ; D3C2
    ADC $06                     ; D3C3
    STA $02                     ; D3C5
    LDA #$00                    ; D3C7
    CLC                         ; D3C9
    ADC $07                     ; D3CA
    STA $03                     ; D3CC
    LDA $02                     ; D3CE
    ASL A                       ; D3D0
    STA Addr8000Bank            ; D3D1
    JSR MapRom8000              ; D3D3
    LDA StageFirstScreen        ; D3D6
    CLC                         ; D3D8
    ADC ScreenOffset            ; D3D9
    AND #$07                    ; D3DB
    STA $07                     ; D3DD
    LDA StageFirstScreen+1      ; D3DF
    ADC #$00                    ; D3E1
    STA $06                     ; D3E3
    ASL $07                     ; D3E5
    ASL $07                     ; D3E7
    LDA $07                     ; D3E9
    CLC                         ; D3EB
    ADC #$80                    ; D3EC
    STA $05                     ; D3EE
    LDA $06                     ; D3F0
    STA $04                     ; D3F2
    LDA $01                     ; D3F4
    STA PPUADDR                 ; D3F6
    LDA $00                     ; D3F9
    STA PPUADDR                 ; D3FB
    LDA #$00                    ; D3FE
    STA $06                     ; D400
    LDA #$04                    ; D402
    STA $07                     ; D404
    LDY #$00                    ; D406
LD408:
    LDA ($04),Y                 ; D408
    STA PPUDATA                 ; D40A
    LDA $04                     ; D40D
    CLC                         ; D40F
    ADC #$01                    ; D410
    STA $04                     ; D412
    LDA $05                     ; D414
    ADC #$00                    ; D416
    STA $05                     ; D418
    LDA $06                     ; D41A
    SEC                         ; D41C
    SBC #$01                    ; D41D
    STA $06                     ; D41F
    LDA $07                     ; D421
    SBC #$00                    ; D423
    STA $07                     ; D425
    LDA $06                     ; D427
    ORA $07                     ; D429
    BNE LD408                   ; D42B
    LDA $04                     ; D42D
    SEC                         ; D42F
    SBC #$40                    ; D430
    STA $04                     ; D432
    LDA $05                     ; D434
    SBC #$00                    ; D436
    STA $05                     ; D438
    LDA $01                     ; D43A
    AND #$04                    ; D43C
    STA $00                     ; D43E
    LDA $01                     ; D440
    AND #$08                    ; D442
    LSR A                       ; D444
    ORA $00                     ; D445
    ASL A                       ; D447
    ASL A                       ; D448
    ASL A                       ; D449
    ASL A                       ; D44A
    TAX                         ; D44B
    LDY #$00                    ; D44C
LD44E:
    LDA ($04),Y                 ; D44E
    STA AttrTableCopy,X         ; D450
    INX                         ; D453
    INY                         ; D454
    CPY #$40                    ; D455
    BNE LD44E                   ; D457
    RTS                         ; D459
QueueScreenBlockX2:
    TYA                         ; D45A
    PHA                         ; D45B
    TXA                         ; D45C
    PHA                         ; D45D
    LSR $05                     ; D45E
    ROR $04                     ; D460
    LSR $03                     ; D462
    ROR $02                     ; D464
    LDA $05                     ; D466
    LSR A                       ; D468
    LSR A                       ; D469
    CLC                         ; D46A
    ADC StageFirstScreen        ; D46B
    LSR A                       ; D46D
    LSR A                       ; D46E
    LSR A                       ; D46F
    CLC                         ; D470
    ADC #$05                    ; D471
    ASL A                       ; D473
    STA Addr8000Bank            ; D474
    JSR MapRom8000              ; D476
    LDA $05                     ; D479
    AND #$03                    ; D47B
    STA $01                     ; D47D
    LDA $05                     ; D47F
    LSR A                       ; D481
    LSR A                       ; D482
    CLC                         ; D483
    ADC StageFirstScreen        ; D484
    AND #$07                    ; D486
    ASL A                       ; D488
    ASL A                       ; D489
    CLC                         ; D48A
    ADC $01                     ; D48B
    CLC                         ; D48D
    ADC #$80                    ; D48E
    STA $05                     ; D490
    LDA $03                     ; D492
    CLC                         ; D494
    AND #$0F                    ; D495
    ADC #$20                    ; D497
    STA $03                     ; D499
    LDX #$00                    ; D49B
LD49D:
    LDY #$00                    ; D49D
    TXA                         ; D49F
    PHA                         ; D4A0
    LDX VramQueueWrite          ; D4A1
    LDA $03                     ; D4A3
    STA VramQueue,X             ; D4A5
    INX                         ; D4A8
    LDA $02                     ; D4A9
    STA VramQueue,X             ; D4AB
    INX                         ; D4AE
    LDA $06                     ; D4AF
    SEC                         ; D4B1
    SBC #$01                    ; D4B2
    ORA #$40                    ; D4B4
    STA VramQueue,X             ; D4B6
    INX                         ; D4B9
LD4BA:
    LDA ($04),Y                 ; D4BA
    STA VramQueue,X             ; D4BC
    INX                         ; D4BF
    INY                         ; D4C0
    CPY $06                     ; D4C1
    BNE LD4BA                   ; D4C3
    STX VramQueueWrite          ; D4C5
    PLA                         ; D4C7
    TAX                         ; D4C8
    LDA $04                     ; D4C9
    CLC                         ; D4CB
    ADC #$20                    ; D4CC
    STA $04                     ; D4CE
    LDA $05                     ; D4D0
    ADC #$00                    ; D4D2
    STA $05                     ; D4D4
    LDA $02                     ; D4D6
    CLC                         ; D4D8
    ADC #$20                    ; D4D9
    STA $02                     ; D4DB
    LDA $03                     ; D4DD
    ADC #$00                    ; D4DF
    STA $03                     ; D4E1
    INX                         ; D4E3
    CPX $07                     ; D4E4
    BNE LD49D                   ; D4E6
    PLA                         ; D4E8
    TAX                         ; D4E9
    PLA                         ; D4EA
    TAY                         ; D4EB
    RTS                         ; D4EC
QueueScreenBlockX2_2:
    TYA                         ; D4ED
    PHA                         ; D4EE
    TXA                         ; D4EF
    PHA                         ; D4F0
    LSR $05                     ; D4F1
    ROR $04                     ; D4F3
    LSR $03                     ; D4F5
    ROR $02                     ; D4F7
    LDA $05                     ; D4F9
    LSR A                       ; D4FB
    LSR A                       ; D4FC
    CLC                         ; D4FD
    ADC StageFirstScreen        ; D4FE
    LSR A                       ; D500
    LSR A                       ; D501
    LSR A                       ; D502
    CLC                         ; D503
    ADC #$05                    ; D504
    ASL A                       ; D506
    STA Addr8000Bank            ; D507
    JSR MapRom8000              ; D509
    LDX #$00                    ; D50C
CopyScreenAttributeRow:
    LDY #$00                    ; D50E
CopyScreenAttribute:
    TYA                         ; D510
    PHA                         ; D511
    STA ScreenOffset            ; D512
    CLC                         ; D514
    ADC $04                     ; D515
    STA $00                     ; D517
    LDA $05                     ; D519
    ADC #$00                    ; D51B
    AND #$03                    ; D51D
    STA $01                     ; D51F
    LSR $01                     ; D521
    ROR $00                     ; D523
    LSR $01                     ; D525
    ROR $00                     ; D527
    LSR $01                     ; D529
    ROR $00                     ; D52B
    LSR $01                     ; D52D
    ROR $00                     ; D52F
    LSR $01                     ; D531
    ROR $00                     ; D533
    LSR $01                     ; D535
    ROR $00                     ; D537
    LSR $01                     ; D539
    ROR $00                     ; D53B
    ASL $00                     ; D53D
    ASL $00                     ; D53F
    ASL $00                     ; D541
    LDA $04                     ; D543
    CLC                         ; D545
    ADC ScreenOffset            ; D546
    AND #$1F                    ; D548
    LSR A                       ; D54A
    LSR A                       ; D54B
    CLC                         ; D54C
    ADC $00                     ; D54D
    CLC                         ; D54F
    ADC #$C0                    ; D550
    STA $00                     ; D552
    LDA #$03                    ; D554
    STA $01                     ; D556
    LDA $05                     ; D558
    LSR A                       ; D55A
    LSR A                       ; D55B
    CLC                         ; D55C
    ADC StageFirstScreen        ; D55D
    AND #$07                    ; D55F
    ASL A                       ; D561
    ASL A                       ; D562
    CLC                         ; D563
    ADC $01                     ; D564
    CLC                         ; D566
    ADC #$80                    ; D567
    STA $01                     ; D569
    LDY #$00                    ; D56B
    LDA ($00),Y                 ; D56D
    STA $0E                     ; D56F
    LDA $04                     ; D571
    CLC                         ; D573
    ADC ScreenOffset            ; D574
    AND #$40                    ; D576
    LSR A                       ; D578
    LSR A                       ; D579
    LSR A                       ; D57A
    LSR A                       ; D57B
    LSR A                       ; D57C
    STA $0F                     ; D57D
    LDA $04                     ; D57F
    CLC                         ; D581
    ADC ScreenOffset            ; D582
    AND #$02                    ; D584
    LSR A                       ; D586
    CLC                         ; D587
    ADC $0F                     ; D588
    TAY                         ; D58A
    LDA $0E                     ; D58B
    AND LD67F,Y                 ; D58D
CopyScreenAttributeShift:
    CPY #$00                    ; D590
    BEQ LD59A                   ; D592
    LSR A                       ; D594
    LSR A                       ; D595
    DEY                         ; D596
    JMP CopyScreenAttributeShift; D597
LD59A:
    STA $0F                     ; D59A
    PLA                         ; D59C
    TAY                         ; D59D
    CLC                         ; D59E
    ADC $02                     ; D59F
    STA $00                     ; D5A1
    LDA $03                     ; D5A3
    ADC #$00                    ; D5A5
    AND #$03                    ; D5A7
    STA $01                     ; D5A9
    TXA                         ; D5AB
    PHA                         ; D5AC
    TYA                         ; D5AD
    PHA                         ; D5AE
    LSR $01                     ; D5AF
    ROR $00                     ; D5B1
    LSR $01                     ; D5B3
    ROR $00                     ; D5B5
    LSR $01                     ; D5B7
    ROR $00                     ; D5B9
    LSR $01                     ; D5BB
    ROR $00                     ; D5BD
    LSR $01                     ; D5BF
    ROR $00                     ; D5C1
    LSR $01                     ; D5C3
    ROR $00                     ; D5C5
    LSR $01                     ; D5C7
    ROR $00                     ; D5C9
    ASL $00                     ; D5CB
    ASL $00                     ; D5CD
    ASL $00                     ; D5CF
    LDA $02                     ; D5D1
    CLC                         ; D5D3
    ADC ScreenOffset            ; D5D4
    AND #$1F                    ; D5D6
    LSR A                       ; D5D8
    LSR A                       ; D5D9
    CLC                         ; D5DA
    ADC $00                     ; D5DB
    STA $00                     ; D5DD
    LDA $03                     ; D5DF
    AND #$04                    ; D5E1
    ASL A                       ; D5E3
    ASL A                       ; D5E4
    ASL A                       ; D5E5
    ASL A                       ; D5E6
    CLC                         ; D5E7
    ADC $00                     ; D5E8
    TAX                         ; D5EA
    LDA $03                     ; D5EB
    AND #$FC                    ; D5ED
    CLC                         ; D5EF
    ADC #$03                    ; D5F0
    CLC                         ; D5F2
    ADC #$20                    ; D5F3
    STA $01                     ; D5F5
    LDA $00                     ; D5F7
    CLC                         ; D5F9
    ADC #$C0                    ; D5FA
    STA $00                     ; D5FC
    LDA $02                     ; D5FE
    CLC                         ; D600
    ADC ScreenOffset            ; D601
    AND #$40                    ; D603
    LSR A                       ; D605
    LSR A                       ; D606
    LSR A                       ; D607
    LSR A                       ; D608
    LSR A                       ; D609
    STA $0E                     ; D60A
    LDA $02                     ; D60C
    CLC                         ; D60E
    ADC ScreenOffset            ; D60F
    AND #$02                    ; D611
    LSR A                       ; D613
    CLC                         ; D614
    ADC $0E                     ; D615
    ASL A                       ; D617
    ASL A                       ; D618
    CLC                         ; D619
    ADC $0F                     ; D61A
    TAY                         ; D61C
    LDA AttrTableCopy,X         ; D61D
    AND LD693,Y                 ; D620
    ORA LD683,Y                 ; D623
    STA AttrTableCopy,X         ; D626
    LDA AttrTableCopy,X         ; D629
    STA $0E                     ; D62C
    LDX VramQueueWrite          ; D62E
    LDA $01                     ; D630
    STA VramQueue,X             ; D632
    INX                         ; D635
    LDA $00                     ; D636
    STA VramQueue,X             ; D638
    INX                         ; D63B
    LDA #$40                    ; D63C
    STA VramQueue,X             ; D63E
    INX                         ; D641
    LDA $0E                     ; D642
    STA VramQueue,X             ; D644
    INX                         ; D647
    STX VramQueueWrite          ; D648
    PLA                         ; D64A
    TAY                         ; D64B
    PLA                         ; D64C
    TAX                         ; D64D
    INY                         ; D64E
    INY                         ; D64F
    CPY $06                     ; D650
    BEQ LD657                   ; D652
    JMP CopyScreenAttribute     ; D654
LD657:
    LDA $04                     ; D657
    CLC                         ; D659
    ADC #$40                    ; D65A
    STA $04                     ; D65C
    LDA $05                     ; D65E
    ADC #$00                    ; D660
    STA $05                     ; D662
    LDA $02                     ; D664
    CLC                         ; D666
    ADC #$40                    ; D667
    STA $02                     ; D669
    LDA $03                     ; D66B
    ADC #$00                    ; D66D
    STA $03                     ; D66F
    INX                         ; D671
    INX                         ; D672
    CPX $07                     ; D673
    BEQ LD67A                   ; D675
    JMP CopyScreenAttributeRow  ; D677
LD67A:
    PLA                         ; D67A
    TAX                         ; D67B
    PLA                         ; D67C
    TAY                         ; D67D
    RTS                         ; D67E
LD67F:
; data region $38D67F-$38D67F (table): bank 1C6 $D67F: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $D67F,Y at $D58D with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $D571-$D58A); the rest of the table is counted as a copy of the same table in other games. No recording ran this copy of the routine (decoded statically)
    .byte $03,$0C,$30,$C0
LD683:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD693:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD6A3:
    RTS                         ; D6A3
SpawnMapObjects:
; only while $87 = $80: map bank $81, object list of map $5C; spawns the records at the camera position (SpawnMapObjectByClass)
    LDA MapScrollRequest        ; D6A4
    CMP #$80                    ; D6A6
    BNE LD6A3                   ; D6A8
    LDA MapBank                 ; D6AA
    STA Addr8000Bank            ; D6AC
    JSR MapRom8000              ; D6AE
LD6B1:
    LDA MapNumber               ; D6B1
    ASL A                       ; D6B3
    TAY                         ; D6B4
    LDA LD0F4,Y                 ; D6B5
    STA $02                     ; D6B8
    LDA LD0F4+1,Y               ; D6BA
    STA $03                     ; D6BD
    BCC LD6CB                   ; D6BF
    LDA LD1F3+1,Y               ; D6C1
    STA $02                     ; D6C4
    LDA LD1F5,Y                 ; D6C6
    STA $03                     ; D6C9
LD6CB:
    LDY #$04                    ; D6CB
    LDA ($02),Y                 ; D6CD
    STA $04                     ; D6CF
    INY                         ; D6D1
    LDA ($02),Y                 ; D6D2
    STA $05                     ; D6D4
    LDA MapObjectIndex          ; D6D6
    STA $00                     ; D6D9
    LDA #$00                    ; D6DB
    STA $01                     ; D6DD
    ASL $00                     ; D6DF
    ROL $01                     ; D6E1
    ASL $00                     ; D6E3
    ROL $01                     ; D6E5
    ASL $00                     ; D6E7
    ROL $01                     ; D6E9
    ASL $00                     ; D6EB
    ROL $01                     ; D6ED
    LDA $04                     ; D6EF
    CLC                         ; D6F1
    ADC $00                     ; D6F2
    STA $02                     ; D6F4
    LDA $05                     ; D6F6
    ADC $01                     ; D6F8
    STA $03                     ; D6FA
    LDY #$00                    ; D6FC
    LDA ($02),Y                 ; D6FE
    CMP #$FF                    ; D700
    BNE LD705                   ; D702
    RTS                         ; D704
LD705:
    STA SpawnType               ; D705
    INY                         ; D708
    LDA ($02),Y                 ; D709
    STA SpawnAction             ; D70B
    INY                         ; D70E
    LDA ($02),Y                 ; D70F
    STA SpawnAnimSet            ; D711
    INY                         ; D714
    LDA ($02),Y                 ; D715
    STA SpawnAngle              ; D717
    INY                         ; D71A
    LDA ($02),Y                 ; D71B
    STA SpawnY                  ; D71D
    INY                         ; D720
    LDA ($02),Y                 ; D721
    STA SpawnYHi                ; D723
    INY                         ; D726
    LDA ($02),Y                 ; D727
    STA SpawnX                  ; D729
    INY                         ; D72C
    LDA ($02),Y                 ; D72D
    STA SpawnXHi                ; D72F
    INY                         ; D732
    LDA ($02),Y                 ; D733
    STA SpawnHitClass           ; D735
    INY                         ; D738
    LDA ($02),Y                 ; D739
    STA SpawnFlags              ; D73B
    INY                         ; D73E
    LDA ($02),Y                 ; D73F
    STA SpawnHealth             ; D741
    INY                         ; D744
    LDA ($02),Y                 ; D745
    STA SpawnDamage             ; D747
    INY                         ; D74A
    LDA ($02),Y                 ; D74B
    STA SpawnProBank            ; D74D
    INY                         ; D750
    LDA ($02),Y                 ; D751
    STA SpawnFrameBank          ; D753
    INY                         ; D756
    LDA ($02),Y                 ; D757
    STA SpawnSpriteAttr         ; D759
    INY                         ; D75C
    LDA ($02),Y                 ; D75D
    STA SpawnByte15             ; D75F
    LDA SpawnY                  ; D762
    SEC                         ; D765
    SBC CameraY                 ; D766
    LDA SpawnYHi                ; D768
    SBC CameraY+1               ; D76B
    BNE LD78D                   ; D76D
    LDA SpawnX                  ; D76F
    SEC                         ; D772
    SBC CameraX                 ; D773
    LDA SpawnXHi                ; D775
    SBC CameraX+1               ; D778
    BNE LD78D                   ; D77A
    LDA SpawnHitClass           ; D77C
    AND #$3F                    ; D77F
    STA SpawnHitClass           ; D781
    JSR SpawnMapObjectByClass   ; D784
    INC MapObjectIndex          ; D787
    JMP LD6B1                   ; D78A
LD78D:
    RTS                         ; D78D
SpawnMapObjectByClass:
; JumpTableA on bits 4-5 of $050A: 0 SpawnMapObjectSlots1to11, 1 and 2 SpawnMapObjectSlot15, 3 SpawnMapObjectSlot12
    LDA SpawnHitClass           ; D78E
    AND #$30                    ; D791
    LSR A                       ; D793
    LSR A                       ; D794
    LSR A                       ; D795
    LSR A                       ; D796
    JSR JumpTableA              ; D797
; data region $38D79A-$38D7A1 (table): bank 1C6: JumpTableA word table after JSR at $D797; index ($050A & $30) >> 4 = 0-3, 4 words
    .word SpawnMapObjectSlots1to11; D79A
    .word SpawnMapObjectSlot15  ; D79C
    .word SpawnMapObjectSlot15  ; D79E
    .word SpawnMapObjectSlot12  ; D7A0
SpawnMapObjectSlots1to11:
; $050A &= $0F, record at $0502, SpawnObjectSlots1to11
; data region $38D7A2-$38D7E6 (code): bank 1C6 $D7A2-$D7E7: reached from the not-taken side of BNE $D6A8
    LDA SpawnHitClass           ; D7A2
    AND #$0F                    ; D7A5
    STA SpawnHitClass           ; D7A7
    LDA #$02                    ; D7AA
    STA $04                     ; D7AC
    LDA #$05                    ; D7AE
    STA $05                     ; D7B0
    JSR EmptyRoutine            ; D7B2
    JSR SpawnObjectSlots1to11   ; D7B5
    RTS                         ; D7B8
SpawnMapObjectSlot15:
; $050A &= $3F, record at $0502, SpawnObjectSlot15
    LDA SpawnHitClass           ; D7B9
    AND #$3F                    ; D7BC
    STA SpawnHitClass           ; D7BE
    LDA #$02                    ; D7C1
    STA $04                     ; D7C3
    LDA #$05                    ; D7C5
    STA $05                     ; D7C7
    JSR EmptyRoutine            ; D7C9
    JSR SpawnObjectSlot15       ; D7CC
    RTS                         ; D7CF
SpawnMapObjectSlot12:
; $050A &= $0F, record at $0502, SpawnObjectSlot12
    LDA SpawnHitClass           ; D7D0
    AND #$0F                    ; D7D3
    STA SpawnHitClass           ; D7D5
    LDA #$02                    ; D7D8
    STA $04                     ; D7DA
    LDA #$05                    ; D7DC
    STA $05                     ; D7DE
    JSR EmptyRoutine            ; D7E0
    JSR SpawnObjectSlot12       ; D7E3
    RTS                         ; D7E6
HitCenterOfX:
    JSR HitCenterYOfX           ; D7E7
    JSR HitCenterXOfX           ; D7EA
    RTS                         ; D7ED
HitCenterYOfX:
    LDA ObjHitBottom,X          ; D7EE
    CLC                         ; D7F1
    ADC ObjHitTop,X             ; D7F2
    LSR A                       ; D7F5
    STA $0E                     ; D7F6
    LDA EVTYPosiL,X             ; D7F8
    SEC                         ; D7FB
    SBC ObjHitTop,X             ; D7FC
    STA PointY                  ; D7FF
    LDA ObjYHi,X                ; D801
    SBC #$00                    ; D804
    STA PointY+1                ; D806
    LDA PointY                  ; D808
    CLC                         ; D80A
    ADC $0E                     ; D80B
    STA PointY                  ; D80D
    LDA PointY+1                ; D80F
    ADC #$00                    ; D811
    STA PointY+1                ; D813
    RTS                         ; D815
HitCenterXOfX:
    LDA ObjHitRight,X           ; D816
    CLC                         ; D819
    ADC ObjHitLeft,X            ; D81A
    LSR A                       ; D81D
    STA Work10                  ; D81E
    LDA EVTXPosiL,X             ; D820
    SEC                         ; D823
    SBC ObjHitLeft,X            ; D824
    STA PointX                  ; D827
    LDA ObjXHi,X                ; D829
    SBC #$00                    ; D82C
    STA PointX+1                ; D82E
    LDA PointX                  ; D830
    CLC                         ; D832
    ADC Work10                  ; D833
    STA PointX                  ; D835
    LDA PointX+1                ; D837
    ADC #$00                    ; D839
    STA PointX+1                ; D83B
    RTS                         ; D83D
HitCenterOfY:
    JSR HitCenterYOfY           ; D83E
    JSR HitCenterXOfY           ; D841
    RTS                         ; D844
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D845
    CLC                         ; D848
    ADC ObjHitTop,Y             ; D849
    LSR A                       ; D84C
    STA $00                     ; D84D
    LDA EVTYPosiL,Y             ; D84F
    SEC                         ; D852
    SBC ObjHitTop,Y             ; D853
    STA $06                     ; D856
    LDA ObjYHi,Y                ; D858
    SBC #$00                    ; D85B
    STA $07                     ; D85D
    LDA $06                     ; D85F
    CLC                         ; D861
    ADC $00                     ; D862
    STA $06                     ; D864
    LDA $07                     ; D866
    ADC #$00                    ; D868
    STA $07                     ; D86A
    RTS                         ; D86C
HitCenterXOfY:
    LDA ObjHitRight,Y           ; D86D
    CLC                         ; D870
    ADC ObjHitLeft,Y            ; D871
    LSR A                       ; D874
    STA $04                     ; D875
    LDA EVTXPosiL,Y             ; D877
    SEC                         ; D87A
    SBC ObjHitLeft,Y            ; D87B
    STA $02                     ; D87E
    LDA ObjXHi,Y                ; D880
    SBC #$00                    ; D883
    STA $03                     ; D885
    LDA $02                     ; D887
    CLC                         ; D889
    ADC $04                     ; D88A
    STA $02                     ; D88C
    LDA $03                     ; D88E
    ADC #$00                    ; D890
    STA $03                     ; D892
    RTS                         ; D894
TestHitOverlap:
    LDA $0E                     ; D895
    CLC                         ; D897
    ADC $00                     ; D898
    STA $00                     ; D89A
    LDA Work10                  ; D89C
    CLC                         ; D89E
    ADC $04                     ; D89F
    STA $04                     ; D8A1
    LDA PointY                  ; D8A3
    SEC                         ; D8A5
    SBC $06                     ; D8A6
    STA $06                     ; D8A8
    LDA PointY+1                ; D8AA
    SBC $07                     ; D8AC
    STA $07                     ; D8AE
    BPL LD8C3                   ; D8B0
    LDA $06                     ; D8B2
    EOR #$FF                    ; D8B4
    CLC                         ; D8B6
    ADC #$01                    ; D8B7
    STA $06                     ; D8B9
    LDA $07                     ; D8BB
    EOR #$FF                    ; D8BD
    ADC #$00                    ; D8BF
    STA $07                     ; D8C1
LD8C3:
    LDA PointX                  ; D8C3
    SEC                         ; D8C5
    SBC $02                     ; D8C6
    STA $02                     ; D8C8
    LDA PointX+1                ; D8CA
    SBC $03                     ; D8CC
    STA $03                     ; D8CE
    BPL LD8E3                   ; D8D0
    LDA $02                     ; D8D2
    EOR #$FF                    ; D8D4
    CLC                         ; D8D6
    ADC #$01                    ; D8D7
    STA $02                     ; D8D9
    LDA $03                     ; D8DB
    EOR #$FF                    ; D8DD
    ADC #$00                    ; D8DF
    STA $03                     ; D8E1
LD8E3:
    LDA $07                     ; D8E3
    BNE LD8F6                   ; D8E5
    LDA $03                     ; D8E7
    BNE LD8F6                   ; D8E9
    LDA $00                     ; D8EB
    CMP $06                     ; D8ED
    BCC LD8F7                   ; D8EF
    LDA $04                     ; D8F1
    CMP $02                     ; D8F3
    RTS                         ; D8F5
LD8F6:
    CLC                         ; D8F6
LD8F7:
    RTS                         ; D8F7
RecordHit:
    TXA                         ; D8F8
    ORA #$40                    ; D8F9
    STA ObjHitBy,Y              ; D8FB
    TYA                         ; D8FE
    ORA #$40                    ; D8FF
    STA ObjHitBy,X              ; D901
    LDA ObjHealth,X             ; D904
    CMP #$FF                    ; D907
    BEQ LD916                   ; D909
    SEC                         ; D90B
; data region $38D90C-$38D915 (code): bank 1C6 $D90C-$D916: reached from the not-taken side of BEQ $D909
    SBC ObjDamage,Y             ; D90C
    BCS LD913                   ; D90F
    LDA #$00                    ; D911
LD913:
    STA ObjHealth,X             ; D913
LD916:
    LDA ObjHealth,Y             ; D916
    CMP #$FF                    ; D919
    BEQ LD928                   ; D91B
    SEC                         ; D91D
; data region $38D91E-$38D927 (code): bank 1C6 $D91E-$D928: reached from the not-taken side of BEQ $D91B
    SBC ObjDamage,X             ; D91E
    BCS LD925                   ; D921
    LDA #$00                    ; D923
LD925:
    STA ObjHealth,Y             ; D925
LD928:
    RTS                         ; D928
    LDX #$00                    ; D929
LD92B:
    LDA ObjHitClass,X           ; D92B
    AND #$0F                    ; D92E
    BEQ LD955                   ; D930
    JSR HitCenterOfX            ; D932
    LDY #$0E                    ; D935
LD937:
    TYA                         ; D937
    EOR FrameCounter            ; D938
    AND #$01                    ; D93A
    BNE LD950                   ; D93C
    LDA ObjHitClass,Y           ; D93E
    AND #$0F                    ; D941
    BEQ LD950                   ; D943
    JSR HitCenterOfY            ; D945
    JSR TestHitOverlap          ; D948
    BCC LD950                   ; D94B
    JSR RecordHit               ; D94D
LD950:
    INY                         ; D950
    CPY #$0F                    ; D951
    BNE LD937                   ; D953
LD955:
    INX                         ; D955
    CPX #$01                    ; D956
    BNE LD92B                   ; D958
    RTS                         ; D95A
CheckPlayerHitsSlots1to11:
; object 0 against objects 1-11 on alternate frames (TestHitOverlap, RecordHit); called from the frame loop
    LDX #$00                    ; D95B
LD95D:
    LDA ObjHitClass,X           ; D95D
    AND #$0F                    ; D960
    BEQ LD987                   ; D962
    JSR HitCenterOfX            ; D964
    LDY #$01                    ; D967
LD969:
    TYA                         ; D969
    EOR FrameCounter            ; D96A
    AND #$01                    ; D96C
    BNE LD982                   ; D96E
    LDA ObjHitClass,Y           ; D970
    AND #$0F                    ; D973
    BEQ LD982                   ; D975
    JSR HitCenterOfY            ; D977
    JSR TestHitOverlap          ; D97A
    BCC LD982                   ; D97D
    JSR RecordHit               ; D97F
LD982:
    INY                         ; D982
    CPY #$0C                    ; D983
    BNE LD969                   ; D985
LD987:
    INX                         ; D987
    CPX #$01                    ; D988
    BNE LD95D                   ; D98A
    RTS                         ; D98C
    LDX #$00                    ; D98D
LD98F:
    LDA ObjHitClass,X           ; D98F
    AND #$0F                    ; D992
    BEQ LD9B9                   ; D994
    JSR HitCenterOfX            ; D996
    LDY #$0C                    ; D999
LD99B:
    TYA                         ; D99B
    EOR FrameCounter            ; D99C
    AND #$01                    ; D99E
    BNE LD9B4                   ; D9A0
    LDA ObjHitClass,Y           ; D9A2
    AND #$0F                    ; D9A5
    BEQ LD9B4                   ; D9A7
    JSR HitCenterOfY            ; D9A9
    JSR TestHitOverlap          ; D9AC
    BCC LD9B4                   ; D9AF
    JSR RecordHit               ; D9B1
LD9B4:
    INY                         ; D9B4
    CPY #$0D                    ; D9B5
    BNE LD99B                   ; D9B7
LD9B9:
    INX                         ; D9B9
    CPX #$01                    ; D9BA
    BNE LD98F                   ; D9BC
    RTS                         ; D9BE
CheckSlots1to11HitSlot13:
; objects 1-11 against object 13 on alternate frames; the end of the test cannot run or was not settled (data/neverrun)
    LDX #$01                    ; D9BF
LD9C1:
    LDA ObjHitClass,X           ; D9C1
    AND #$0F                    ; D9C4
    BEQ LD9EB                   ; D9C6
    JSR HitCenterOfX            ; D9C8
    LDY #$0D                    ; D9CB
LD9CD:
    TYA                         ; D9CD
    EOR FrameCounter            ; D9CE
    AND #$01                    ; D9D0
    BNE LD9E6                   ; D9D2
    LDA ObjHitClass,Y           ; D9D4
    AND #$0F                    ; D9D7
    BEQ LD9E6                   ; D9D9
    JSR HitCenterOfY            ; D9DB
    JSR TestHitOverlap          ; D9DE
    BCC LD9E6                   ; D9E1
    JSR RecordHit               ; D9E3
LD9E6:
    INY                         ; D9E6
    CPY #$0E                    ; D9E7
    BNE LD9CD                   ; D9E9
LD9EB:
    INX                         ; D9EB
    CPX #$0C                    ; D9EC
    BNE LD9C1                   ; D9EE
    RTS                         ; D9F0
    LDX #$01                    ; D9F1
LD9F3:
    LDA ObjHitClass,X           ; D9F3
    AND #$0F                    ; D9F6
    BEQ LDA1D                   ; D9F8
    JSR HitCenterOfX            ; D9FA
    LDY #$0C                    ; D9FD
LD9FF:
    TYA                         ; D9FF
    EOR FrameCounter            ; DA00
    AND #$01                    ; DA02
    BNE LDA18                   ; DA04
    LDA ObjHitClass,Y           ; DA06
    AND #$0F                    ; DA09
    BEQ LDA18                   ; DA0B
    JSR HitCenterOfY            ; DA0D
    JSR TestHitOverlap          ; DA10
    BCC LDA18                   ; DA13
    JSR RecordHit               ; DA15
LDA18:
    INY                         ; DA18
    CPY #$0D                    ; DA19
    BNE LD9FF                   ; DA1B
LDA1D:
    INX                         ; DA1D
    CPX #$0C                    ; DA1E
    BNE LD9F3                   ; DA20
    RTS                         ; DA22
; data region $38DA23-$38DA5C (unused): bank 1C6 $DA23-$DA5C: a hit-check loop at $DA23 that decodes cleanly to RTS at $DA5F: for object 0 when its hit class ($09D0 & $0F) is set, mark $0BE0,X = $FF and test it against object 15 (HitCenterOfX $D7E7, HitCenterOfY $D83E, TestHitOverlap $D895, RecordHit $D8F8, partners into $0BE0), between the RTS of CheckPlayerHitsSlots1to11 and ClearHitFlags; no JSR/JMP operand, word or immediate pair gives $DA23 (Chuck Holes $D98E)
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$E7
    .byte $D7,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $3E,$D8,$20,$95,$D8,$90,$0B,$20,$F8,$D8,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $38DA5D-$38DA5F (unused): bank 1C6 $DA5D-$DA5F: BNE $DA25 / RTS, the last 3 bytes of the uncalled hit-check loop at $DA23 that the line before identifies (it names the RTS at $DA5F); they follow CPX #$01 at $DA5B on its instruction boundary, and no operand, word or immediate pair in banks 1C0-1C7 gives $DA5D or $DA5F
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; DA60
LDA62:
    LDA ObjHitBy,X              ; DA62
    AND #$40                    ; DA65
    BEQ LDA71                   ; DA67
    LDA ObjHitBy,X              ; DA69
    AND #$BF                    ; DA6C
    STA ObjHitBy,X              ; DA6E
LDA71:
    INX                         ; DA71
    CPX #$10                    ; DA72
    BNE LDA62                   ; DA74
    RTS                         ; DA76
    .incbin "baserom.bin", $38DA77, $0589   ; 0% read by CPU
