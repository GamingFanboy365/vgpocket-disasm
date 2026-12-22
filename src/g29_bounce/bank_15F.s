; Bounce -- bank $15F, file $2BE000-$2BFFFF, CPU $E000-$FFFF
; code 6277 bytes, CPU data 58, graphics 0, untouched 5672
.segment "BANK_15F"

; data region $2BE000-$2BE000 (unused): bank 15F $E000: bank number byte $07 (the bank's place in the module, like $05 at 15D:$8000 and $06 at 15E:$C000), just before the sine table at $E001; no instruction operand reads $E000
    .byte $07,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5
    .byte $FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4
    .byte $FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78
    .byte $FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50
    .byte $FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F
    .byte $FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16
    .byte $FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07
    .byte $FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01
    .byte $FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04
    .byte $FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12
    .byte $FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28
    .byte $FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47
    .byte $FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D
    .byte $FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99
    .byte $FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8
    .byte $FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA
    .byte $FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B
    .byte $00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C
    .byte $00,$61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88
    .byte $00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0
    .byte $00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1
    .byte $00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA
    .byte $00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9
    .byte $00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF
    .byte $00
; data region $2BE181-$2BE182 (unused): two bytes of the kernel's 16-bit sine table at $E001-$E3FF (signed words at odd addresses running 0, -6, ... -256 ... +256, the peak word $0100 at $E181), which no code in Bounce reads (no absolute operand into $E001-$E528 in banks 15D-15F); the rest of the table is identified as copies of the same table in other games
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $2BE201-$2BE202 (unused): two bytes (the +256 word at $E201) of the second copy of the sine curve in the same unread table (see $E181)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $2BE401-$2BE501 (unused): arctangent table ($E400-$E501, rising from $00 to $20), the same table Earth's starfighter reads in GetAimAngle (LDA $8E28,Y at $D92B); no code in Bounce reads it (no absolute operand into $E001-$E528 in banks 15D-15F)
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02
    .byte $02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04
    .byte $05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07
    .byte $07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09
    .byte $09,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10
    .byte $10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12
    .byte $12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16
    .byte $16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
    .byte $18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A
    .byte $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B
    .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D
    .byte $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F
    .byte $20
; data region $2BE502-$2BE528 (unused): five stack helpers on a byte stack at $0600 with its pointer in $0D ($E502 init, $E507 push, $E510 pop, $E518 push with Y, $E521 pop with Y), byte-identical to Sea Destroyer's $E001-$E027; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F (the $07 $E5 at $E92B is LDA $07 and the next opcode)
    .byte $A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$06,$86,$0D,$60,$A6,$0D
    .byte $BD,$00,$06,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$06,$84,$0D,$60,$A4
    .byte $0D,$B9,$00,$06,$E6,$0D,$60
RandomNext:
    LDA RandomSeed              ; E529
    ASL A                       ; E52B
    ASL A                       ; E52C
    STA $0F                     ; E52D
    ASL A                       ; E52F
    ASL A                       ; E530
    CLC                         ; E531
    ADC $0F                     ; E532
    SEC                         ; E534
    ADC RandomSeed              ; E535
    STA RandomSeed              ; E537
    RTS                         ; E539
CopyMemory:
    LDY #$00                    ; E53A
LE53C:
    LDA ($04),Y                 ; E53C
    STA ($02),Y                 ; E53E
    LDA $04                     ; E540
    CLC                         ; E542
    ADC #$01                    ; E543
    STA $04                     ; E545
    LDA $05                     ; E547
    ADC #$00                    ; E549
    STA $05                     ; E54B
    LDA $02                     ; E54D
    CLC                         ; E54F
    ADC #$01                    ; E550
    STA $02                     ; E552
    LDA $03                     ; E554
    ADC #$00                    ; E556
    STA $03                     ; E558
    LDA $06                     ; E55A
    SEC                         ; E55C
    SBC #$01                    ; E55D
    STA $06                     ; E55F
    LDA $07                     ; E561
    SBC #$00                    ; E563
    STA $07                     ; E565
    LDA $06                     ; E567
    ORA $07                     ; E569
    BNE LE53C                   ; E56B
    RTS                         ; E56D
FillMemory:
    LDY #$00                    ; E56E
LE570:
    LDA $00                     ; E570
    STA ($02),Y                 ; E572
    LDA $02                     ; E574
    CLC                         ; E576
    ADC #$01                    ; E577
    STA $02                     ; E579
    LDA $03                     ; E57B
    ADC #$00                    ; E57D
    STA $03                     ; E57F
    LDA $06                     ; E581
    SEC                         ; E583
    SBC #$01                    ; E584
    STA $06                     ; E586
    LDA $07                     ; E588
    SBC #$00                    ; E58A
    STA $07                     ; E58C
    LDA $06                     ; E58E
    ORA $07                     ; E590
    BNE LE570                   ; E592
    RTS                         ; E594
WaitNMI:
    LDA FrameCounter            ; E595
LE597:
    CMP FrameCounter            ; E597
    BEQ LE597                   ; E599
    RTS                         ; E59B
WaitVBlankStart:
    LDA PPUSTATUS               ; E59C
    BMI WaitVBlankStart         ; E59F
LE5A1:
    LDA PPUSTATUS               ; E5A1
    BPL LE5A1                   ; E5A4
    RTS                         ; E5A6
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
; PPU address $3F00, $4034 = 1, $4014 = $04: DMA the palette buffer at $0400 (kernel UploadPalette)
    LDA PPUCTRL_Shadow          ; E5B2
    AND #$7F                    ; E5B4
    AND #$FB                    ; E5B6
    STA PPUCTRL                 ; E5B8
    LDA #$3F                    ; E5BB
    STA PPUADDR                 ; E5BD
    LDA #$00                    ; E5C0
    STA PPUADDR                 ; E5C2
    LDA #$01                    ; E5C5
    STA VT_DMACTRL              ; E5C7
    LDA #$04                    ; E5CA
    STA OAMDMA                  ; E5CC
    RTS                         ; E5CF
    LDA PPUCTRL_Shadow          ; E5D0
    AND #$7F                    ; E5D2
    AND #$FB                    ; E5D4
    STA PPUCTRL                 ; E5D6
    LDA #$3F                    ; E5D9
    STA PPUADDR                 ; E5DB
    LDA #$01                    ; E5DE
    STA PPUADDR                 ; E5E0
    LDA #$01                    ; E5E3
    STA VT_DMACTRL              ; E5E5
    LDA #$04                    ; E5E8
    STA OAMDMA                  ; E5EA
    LDA #$3F                    ; E5ED
    STA PPUADDR                 ; E5EF
    LDA #$FF                    ; E5F2
    STA PPUADDR                 ; E5F4
    LDA PaletteBytes+255        ; E5F7
    STA PPUDATA                 ; E5FA
    RTS                         ; E5FD
FlushVramQueue:
    LDY VramQueueRead           ; E5FE
    CPY VramQueueWrite          ; E600
    BEQ LE649                   ; E602
LE604:
    LDA VramQueue,Y             ; E604
    STA PPUADDR                 ; E607
    INY                         ; E60A
    LDA VramQueue,Y             ; E60B
    STA PPUADDR                 ; E60E
    INY                         ; E611
    LDA VramQueue,Y             ; E612
    AND #$80                    ; E615
    BEQ LE622                   ; E617
    LDA PPUCTRL_Shadow          ; E619
    AND #$7F                    ; E61B
    ORA #$04                    ; E61D
    STA PPUCTRL                 ; E61F
LE622:
    LDA VramQueue,Y             ; E622
    AND #$40                    ; E625
    BEQ LE632                   ; E627
    LDA PPUCTRL_Shadow          ; E629
    AND #$7F                    ; E62B
    AND #$FB                    ; E62D
    STA PPUCTRL                 ; E62F
LE632:
    LDA VramQueue,Y             ; E632
    AND #$3F                    ; E635
    TAX                         ; E637
    INY                         ; E638
LE639:
    LDA VramQueue,Y             ; E639
    STA PPUDATA                 ; E63C
    INY                         ; E63F
    DEX                         ; E640
    BPL LE639                   ; E641
    CPY VramQueueWrite          ; E643
    BNE LE604                   ; E645
    STY VramQueueRead           ; E647
LE649:
    RTS                         ; E649
JumpTableA:
    ASL A                       ; E64A
    TAY                         ; E64B
    INY                         ; E64C
    PLA                         ; E64D
    STA JumpTablePtr            ; E64E
    PLA                         ; E650
    STA JumpTablePtr+1          ; E651
    LDA (JumpTablePtr),Y        ; E653
    STA JumpTarget              ; E655
    INY                         ; E657
    LDA (JumpTablePtr),Y        ; E658
    STA JumpTarget+1            ; E65A
    JMP (JumpTarget)            ; E65C
SetStateMajor:
    STA StateMajor              ; E65F
    LDA #$00                    ; E661
    STA StateMinor              ; E663
    RTS                         ; E665
NextStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    LDA StateMajor              ; E666
    AND #$F0                    ; E668
    CLC                         ; E66A
    ADC #$10                    ; E66B
    STA StateMajor              ; E66D
    LDA #$00                    ; E66F
    STA StateMinor              ; E671
    RTS                         ; E673
IncStateMajor:
; library code that never runs (static decode, see tools/libcode.py)
    INC StateMajor              ; E674
    LDA #$00                    ; E676
    STA StateMinor              ; E678
    RTS                         ; E67A
; data region $2BE67B-$2BE68A (unused): three tiny state helpers that nothing calls ($E67B STA StateMinor, $E67E StateMinor = (StateMinor AND #$F0) + $10, $E688 INC StateMinor; RTS each), byte-identical to Sea Destroyer's $E17A-$E189; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E68B
    STA VT_PRG_8000             ; E68D
    RTS                         ; E690
    .byte $A5,$31,$8D,$08,$41,$60
WriteChrBanks:
    LDA ChrBank0000             ; E697
    STA VT_CHR_0000             ; E699
    LDA ChrBank0800             ; E69C
    STA VT_CHR_0800             ; E69E
    LDA ChrBank1000             ; E6A1
    STA VT_CHR_1000             ; E6A3
    LDA ChrBank1400             ; E6A6
    STA VT_CHR_1400             ; E6A8
    LDA ChrBank1800             ; E6AB
    STA VT_CHR_1800             ; E6AD
    LDA ChrBank1C00             ; E6B0
    STA VT_CHR_1C00             ; E6B2
    RTS                         ; E6B5
; data region $2BE6B6-$2BE6B6 (unused): bank 15F $E6B6: the opcode of JSR $E6BA that begins the 4-byte routine at $E6B6 (JSR ReadPadsTwice / RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 158-15F gives $E6B6. Its only read flag is the dummy read after the RTS at $E6B5
    .byte $20
; data region $2BE6B7-$2BE6B9 (unused): rest of $E6B6 (JSR ReadPadsTwice / RTS) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $BA,$E6,$60
ReadPadsTwice:
    LDX #$00                    ; E6BA
    JSR ReadPadsRaw             ; E6BC
    LDX #$02                    ; E6BF
    JSR ReadPadsRaw             ; E6C1
    LDA $00                     ; E6C4
    CMP $02                     ; E6C6
    BNE ClearPads               ; E6C8
    LDA $01                     ; E6CA
    CMP $03                     ; E6CC
    BNE ClearPads               ; E6CE
    LDX #$00                    ; E6D0
    JSR UpdatePadEdges          ; E6D2
    INX                         ; E6D5
UpdatePadEdges:
    LDA $00,X                   ; E6D6
    STA $0F                     ; E6D8
    EOR PadHeld,X               ; E6DA
    AND $00,X                   ; E6DC
    STA PadPressed,X            ; E6DE
    LDA $0F                     ; E6E0
    STA PadHeld,X               ; E6E2
    RTS                         ; E6E4
ClearPads:
    LDA #$00                    ; E6E5
    STA PadHeld                 ; E6E7
    STA PadHeld2                ; E6E9
    STA PadPressed              ; E6EB
    STA PadPressed2             ; E6ED
    RTS                         ; E6EF
ReadPadsRaw:
    LDA #$01                    ; E6F0
    STA JOY1                    ; E6F2
    LDA #$00                    ; E6F5
    STA JOY1                    ; E6F7
    LDY #$08                    ; E6FA
LE6FC:
    LDA JOY1                    ; E6FC
    AND #$01                    ; E6FF
    STA $04                     ; E701
    LSR A                       ; E703
    ORA $04                     ; E704
    LSR A                       ; E706
    ROL $00,X                   ; E707
    LDA JOY2                    ; E709
    AND #$01                    ; E70C
    STA $05                     ; E70E
    LSR A                       ; E710
    ORA $05                     ; E711
    LSR A                       ; E713
    ROL $01,X                   ; E714
    DEY                         ; E716
    BNE LE6FC                   ; E717
    RTS                         ; E719
LE71A:
    RTS                         ; E71A
NmiVramBurst:
    LDA MapScrollRequest        ; E71B
    AND #$10                    ; E71D
    BEQ LE71A                   ; E71F
    LDA MapScrollRequest        ; E721
    AND #$EF                    ; E723
    STA MapScrollRequest        ; E725
    LDA PPUCTRL_Shadow          ; E727
    AND #$7F                    ; E729
    AND #$FB                    ; E72B
    STA PPUCTRL                 ; E72D
    TSX                         ; E730
    STX NmiSavedSP              ; E731
    LDX #$FF                    ; E733
    TXS                         ; E735
    LDA MapRowPpuAddr+1         ; E736
    STA PPUADDR                 ; E738
    LDA MapRowPpuAddr           ; E73B
    STA PPUADDR                 ; E73D
    PLA                         ; E740
    STA PPUDATA                 ; E741
    PLA                         ; E744
    STA PPUDATA                 ; E745
    PLA                         ; E748
    STA PPUDATA                 ; E749
    PLA                         ; E74C
    STA PPUDATA                 ; E74D
    PLA                         ; E750
    STA PPUDATA                 ; E751
    PLA                         ; E754
    STA PPUDATA                 ; E755
    PLA                         ; E758
    STA PPUDATA                 ; E759
    PLA                         ; E75C
    STA PPUDATA                 ; E75D
    PLA                         ; E760
    STA PPUDATA                 ; E761
    PLA                         ; E764
    STA PPUDATA                 ; E765
    PLA                         ; E768
    STA PPUDATA                 ; E769
    PLA                         ; E76C
    STA PPUDATA                 ; E76D
    PLA                         ; E770
    STA PPUDATA                 ; E771
    PLA                         ; E774
    STA PPUDATA                 ; E775
    PLA                         ; E778
    STA PPUDATA                 ; E779
    PLA                         ; E77C
    STA PPUDATA                 ; E77D
    PLA                         ; E780
    STA PPUDATA                 ; E781
    PLA                         ; E784
    STA PPUDATA                 ; E785
    PLA                         ; E788
    STA PPUDATA                 ; E789
    PLA                         ; E78C
    STA PPUDATA                 ; E78D
    PLA                         ; E790
    STA PPUDATA                 ; E791
    PLA                         ; E794
    STA PPUDATA                 ; E795
    PLA                         ; E798
    STA PPUDATA                 ; E799
    PLA                         ; E79C
    STA PPUDATA                 ; E79D
    PLA                         ; E7A0
    STA PPUDATA                 ; E7A1
    PLA                         ; E7A4
    STA PPUDATA                 ; E7A5
    PLA                         ; E7A8
    STA PPUDATA                 ; E7A9
    PLA                         ; E7AC
    STA PPUDATA                 ; E7AD
    PLA                         ; E7B0
    STA PPUDATA                 ; E7B1
    PLA                         ; E7B4
    STA PPUDATA                 ; E7B5
    PLA                         ; E7B8
    STA PPUDATA                 ; E7B9
    PLA                         ; E7BC
    STA PPUDATA                 ; E7BD
    LDX NmiSavedSP              ; E7C0
    TXS                         ; E7C2
    RTS                         ; E7C3
LE7C4:
    RTS                         ; E7C4
NmiVramBurstColumn:
; NMI: if $87 bit 5, clear it, set VRAM increment 32 and pop 30 bytes from the stack page to the PPU at ($8B/$8A); column twin of NmiVramBurst (bit 4)
    LDA MapScrollRequest        ; E7C5
    AND #$20                    ; E7C7
    BEQ LE7C4                   ; E7C9
    LDA MapScrollRequest        ; E7CB
    AND #$DF                    ; E7CD
    STA MapScrollRequest        ; E7CF
    LDA PPUCTRL_Shadow          ; E7D1
    AND #$7F                    ; E7D3
    ORA #$04                    ; E7D5
    STA PPUCTRL                 ; E7D7
    TSX                         ; E7DA
    STX NmiSavedSP              ; E7DB
    LDX #$1F                    ; E7DD
    TXS                         ; E7DF
    LDA MapColPpuAddr+1         ; E7E0
    STA PPUADDR                 ; E7E2
    LDA MapColPpuAddr           ; E7E5
    CLC                         ; E7E7
    ADC #$00                    ; E7E8
    STA PPUADDR                 ; E7EA
    PLA                         ; E7ED
    STA PPUDATA                 ; E7EE
    PLA                         ; E7F1
    STA PPUDATA                 ; E7F2
    PLA                         ; E7F5
    STA PPUDATA                 ; E7F6
    PLA                         ; E7F9
; data region $2BE7FA-$2BE7FB (code): code reachable from executed code but not decoded: BEQ fall-through at $E7C9
    STA PPUDATA                 ; E7FA
; data region $2BE7FD-$2BE868 (code): code reachable from executed code but not decoded: STA fall-through at $E7FA, reached by BEQ fall-through at $E7C9
    PLA                         ; E7FD
    STA PPUDATA                 ; E7FE
    PLA                         ; E801
    STA PPUDATA                 ; E802
    PLA                         ; E805
    STA PPUDATA                 ; E806
    PLA                         ; E809
    STA PPUDATA                 ; E80A
    PLA                         ; E80D
    STA PPUDATA                 ; E80E
    PLA                         ; E811
    STA PPUDATA                 ; E812
    PLA                         ; E815
    STA PPUDATA                 ; E816
    PLA                         ; E819
    STA PPUDATA                 ; E81A
    PLA                         ; E81D
    STA PPUDATA                 ; E81E
    PLA                         ; E821
    STA PPUDATA                 ; E822
    PLA                         ; E825
    STA PPUDATA                 ; E826
    PLA                         ; E829
    STA PPUDATA                 ; E82A
    PLA                         ; E82D
    STA PPUDATA                 ; E82E
    PLA                         ; E831
    STA PPUDATA                 ; E832
    PLA                         ; E835
    STA PPUDATA                 ; E836
    PLA                         ; E839
    STA PPUDATA                 ; E83A
    PLA                         ; E83D
    STA PPUDATA                 ; E83E
    PLA                         ; E841
    STA PPUDATA                 ; E842
    PLA                         ; E845
    STA PPUDATA                 ; E846
    PLA                         ; E849
    STA PPUDATA                 ; E84A
    PLA                         ; E84D
    STA PPUDATA                 ; E84E
    PLA                         ; E851
    STA PPUDATA                 ; E852
    PLA                         ; E855
    STA PPUDATA                 ; E856
    PLA                         ; E859
    STA PPUDATA                 ; E85A
    PLA                         ; E85D
    STA PPUDATA                 ; E85E
    PLA                         ; E861
    STA PPUDATA                 ; E862
    LDX NmiSavedSP              ; E865
    TXS                         ; E867
    RTS                         ; E868
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E869
    CLC                         ; E86B
    ADC ScreenOffset            ; E86C
    LSR A                       ; E86E
    LSR A                       ; E86F
    LSR A                       ; E870
    AND #$1F                    ; E871
    STA $04                     ; E873
    LDA #$00                    ; E875
    STA $05                     ; E877
    ASL $04                     ; E879
    ROL $05                     ; E87B
    ASL $04                     ; E87D
    ROL $05                     ; E87F
    ASL $04                     ; E881
    ROL $05                     ; E883
    ASL $04                     ; E885
    ROL $05                     ; E887
    ASL $04                     ; E889
    ROL $05                     ; E88B
    ASL $04                     ; E88D
    ROL $05                     ; E88F
    LDA ScrollX                 ; E891
    CLC                         ; E893
    ADC CurObjSlot              ; E894
    LSR A                       ; E896
    LSR A                       ; E897
    LSR A                       ; E898
    AND #$1F                    ; E899
    ASL A                       ; E89B
    CLC                         ; E89C
    ADC $04                     ; E89D
    STA $04                     ; E89F
    LDA $05                     ; E8A1
    CLC                         ; E8A3
    ADC #$20                    ; E8A4
    STA $05                     ; E8A6
    RTS                         ; E8A8
; library code that never runs (static decode, see tools/libcode.py)
    JSR GetScrolledTileAddress  ; E8A9
    LDY VramQueueWrite          ; E8AC
    LDA $05                     ; E8AE
    STA VramQueue,Y             ; E8B0
    INY                         ; E8B3
    LDA $04                     ; E8B4
    STA VramQueue,Y             ; E8B6
    INY                         ; E8B9
    LDA #$01                    ; E8BA
    STA VramQueue,Y             ; E8BC
    INY                         ; E8BF
    LDA $00                     ; E8C0
    STA VramQueue,Y             ; E8C2
    INY                         ; E8C5
    LDA $01                     ; E8C6
    STA VramQueue,Y             ; E8C8
    INY                         ; E8CB
    STY VramQueueWrite          ; E8CC
    RTS                         ; E8CE
ClearPaletteBuffer:
    LDA #$0E                    ; E8CF
    STA $00                     ; E8D1
    LDA #$00                    ; E8D3
    STA $02                     ; E8D5
    LDA #$04                    ; E8D7
    STA $03                     ; E8D9
    LDA #$40                    ; E8DB
    STA $06                     ; E8DD
    LDA #$00                    ; E8DF
    STA $07                     ; E8E1
    JSR FillMemory              ; E8E3
    RTS                         ; E8E6
Multiply8x8:
    LDA #$00                    ; E8E7
    STA $02                     ; E8E9
    LDY #$08                    ; E8EB
LE8ED:
    LSR $00                     ; E8ED
    BCC LE8F4                   ; E8EF
    CLC                         ; E8F1
    ADC $01                     ; E8F2
LE8F4:
    ROR A                       ; E8F4
    ROR $02                     ; E8F5
    DEY                         ; E8F7
    BNE LE8ED                   ; E8F8
    STA $03                     ; E8FA
    RTS                         ; E8FC
Divide32by16:
    LDA #$00                    ; E8FD
    STA $06                     ; E8FF
    STA $07                     ; E901
    LDY #$20                    ; E903
    CLC                         ; E905
    ROL $00                     ; E906
    ROL $01                     ; E908
    ROL $02                     ; E90A
    ROL $03                     ; E90C
LE90E:
    ROL $06                     ; E90E
    ROL $07                     ; E910
    BCS LE924                   ; E912
    LDA $07                     ; E914
    CMP $05                     ; E916
    BEQ LE91E                   ; E918
    BCC LE931                   ; E91A
    BCS LE924                   ; E91C
LE91E:
    LDA $06                     ; E91E
    CMP $04                     ; E920
    BCC LE931                   ; E922
LE924:
    LDA $06                     ; E924
    SBC $04                     ; E926
    STA $06                     ; E928
    LDA $07                     ; E92A
    SBC $05                     ; E92C
    STA $07                     ; E92E
    SEC                         ; E930
LE931:
    ROL $00                     ; E931
    ROL $01                     ; E933
    ROL $02                     ; E935
    ROL $03                     ; E937
    DEY                         ; E939
    BNE LE90E                   ; E93A
    RTS                         ; E93C
; library code that never runs (static decode, see tools/libcode.py)
    LDY #$00                    ; E93D
LE93F:
    LDA $06                     ; E93F
    STA $00                     ; E941
    LDA $07                     ; E943
    STA $01                     ; E945
    LDA #$00                    ; E947
    STA $02                     ; E949
    STA $03                     ; E94B
    LDA LE965,Y                 ; E94D
    STA $04                     ; E950
    LDA LE96A,Y                 ; E952
    STA $05                     ; E955
    JSR Divide32by16            ; E957
    LDA $00                     ; E95A
    STA a:JumpTablePtr,Y        ; E95C
    INY                         ; E95F
    CPY #$05                    ; E960
    BNE LE93F                   ; E962
    RTS                         ; E964
LE965:
; data region $2BE965-$2BE96E (unused): place values 10000, 1000, 100, 10, 1 (low bytes $E965, high bytes $E96A), read only by LDA $E965,Y / LDA $E96A,Y at $E94D/$E952 in the decimal conversion $E93D, which is library code that never runs (no caller)
    .byte $10,$E8,$64,$0A,$01
LE96A:
    .byte $27,$03,$00,$00,$00
; data region $2BE96F-$2BE984 (unused): routine at $E96F that nothing calls: adds $0E/$0F to the word $009C + 2 * $96 (the same code as Sea Destroyer's $E486 with zero-page addresses); decodes cleanly to RTS; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E,$99,$9C,$00,$B9,$9D,$00
    .byte $65,$0F,$99,$9D,$00,$60
RestartIrqTimer:
; NMI: when IRQEnable is set, write PortC000Val to $4101/$4102; then write 0 to $4103+IRQEnable
    LDX IRQEnable               ; E985
    BEQ LE991                   ; E987
    LDA PortC000Val             ; E989
    STA VT_TIMER_PRELOAD        ; E98B
    STA VT_TIMER_RELOAD         ; E98E
LE991:
    LDA #$00                    ; E991
    STA VT_TIMER_IRQOFF,X       ; E993
    RTS                         ; E996
DrawSpriteAt:
    PHA                         ; E997
    STX SprDrawX                ; E998
    STY SprDrawY                ; E99A
    LDA #$00                    ; E99C
    STA SprDrawFlip             ; E99E
    LDA #$0C                    ; E9A0
    STA SprChrSetup             ; E9A2
    PLA                         ; E9A4
    JSR DrawSpriteByIndex       ; E9A5
    RTS                         ; E9A8
LoadStageNumber:
    STA StageNumber             ; E9A9
    LDA #$00                    ; E9AB
    STA StageStartNametable     ; E9AD
    JSR LoadStage               ; E9AF
    RTS                         ; E9B2
    STA MapNumber               ; E9B3
    LDA CameraY+1               ; E9B5
    STA CamScreenRow            ; E9B7
    LDA CameraY                 ; E9B9
    LSR A                       ; E9BB
    LSR A                       ; E9BC
    LSR A                       ; E9BD
    LSR A                       ; E9BE
    STA CamMetaRow              ; E9BF
    LDA CameraX+1               ; E9C1
    STA CamScreenCol            ; E9C3
    LDA CameraX                 ; E9C5
    LSR A                       ; E9C7
    LSR A                       ; E9C8
    LSR A                       ; E9C9
    LSR A                       ; E9CA
    STA CamMetaCol              ; E9CB
    JSR LoadMap                 ; E9CD
    RTS                         ; E9D0
; data region $2BE9D1-$2BE9D3 (unused): a JMP $F46A after the RTS at $E9D0 that nothing reaches: no branch, call or word for $E9D1
    .byte $4C,$6A,$F4
ScreenOn:
    LDA PPUMASK_Shadow          ; E9D4
    ORA #$1E                    ; E9D6
    STA PPUMASK_Shadow          ; E9D8
    RTS                         ; E9DA
ScreenOff:
    JSR ClearPaletteBuffer      ; E9DB
    LDA PPUMASK_Shadow          ; E9DE
    AND #$F7                    ; E9E0
    AND #$EF                    ; E9E2
    STA PPUMASK_Shadow          ; E9E4
    RTS                         ; E9E6
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E9E7
    ORA #$20                    ; E9E9
    STA PPUCTRL_Shadow          ; E9EB
    RTS                         ; E9ED
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E9EE
    AND #$DF                    ; E9F0
    STA PPUCTRL_Shadow          ; E9F2
    RTS                         ; E9F4
; data region $2BE9F5-$2BE9FE (unused): two tiny routines that nothing calls: $E9F5 LDA #$FE / STA $05CD / RTS (request $FE, stop sound) and $E9FA STA $05CD / RTS (sound request A); no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; JMP ClrACTFun
    JMP ClrACTFun               ; E9FF
JmpReadPadsTwice:
; JMP ReadPadsTwice
    JMP ReadPadsTwice           ; EA02
EndFrame:
    JSR RandomNext              ; EA05
    LDA PadPressed              ; EA08
    BEQ LEA0F                   ; EA0A
    JSR RandomNext              ; EA0C
LEA0F:
    LDA NMIFlag                 ; EA0F
    AND #$7F                    ; EA11
    STA NMIFlag                 ; EA13
    JSR WaitNMI                 ; EA15
    LDA NMIFlag                 ; EA18
    ORA #$80                    ; EA1A
    STA NMIFlag                 ; EA1C
    RTS                         ; EA1E
LoadStage:
    LDA #$00                    ; EA1F
    STA MapScrollRequest        ; EA21
    LDA PPUCTRL_Shadow          ; EA23
    AND #$7F                    ; EA25
    STA PPUCTRL                 ; EA27
    LDA PPUMASK_Shadow          ; EA2A
    AND #$F7                    ; EA2C
    AND #$EF                    ; EA2E
    STA PPUMASK                 ; EA30
    JSR ClearPaletteBuffer      ; EA33
    JSR WaitVBlankStart         ; EA36
    JSR UploadPalette           ; EA39
    LDA Reg4106_Shadow          ; EA3C
    STA VT_4106                 ; EA3E
    LDA StageNumber             ; EA41
    ASL A                       ; EA43
    TAY                         ; EA44
    LDA LC001,Y                 ; EA45
    STA $04                     ; EA48
    LDA LC001+1,Y               ; EA4A
    STA $05                     ; EA4D
    BCC LEA5B                   ; EA4F
    LDA LC0FF+2,Y               ; EA51
    STA $04                     ; EA54
    LDA LC102,Y                 ; EA56
    STA $05                     ; EA59
LEA5B:
    LDY #$00                    ; EA5B
    LDA ($04),Y                 ; EA5D
    STA StageLayout             ; EA5F
    INY                         ; EA61
    LDA ($04),Y                 ; EA62
    STA StageGfxBits            ; EA64
    INY                         ; EA66
    LDA ($04),Y                 ; EA67
    STA StageRecordByte2        ; EA69
    INY                         ; EA6B
    LDA ($04),Y                 ; EA6C
    STA StageRecordByte3        ; EA6E
    INY                         ; EA70
    LDA ($04),Y                 ; EA71
    STA StageChrBank0           ; EA73
    INY                         ; EA75
    LDA ($04),Y                 ; EA76
    STA StageChrBank1           ; EA78
    INY                         ; EA7A
    LDA ($04),Y                 ; EA7B
    STA StageChrHiBits          ; EA7D
    INY                         ; EA7F
    LDA ($04),Y                 ; EA80
    STA StageRecordByte7        ; EA82
    INY                         ; EA84
    LDA ($04),Y                 ; EA85
    STA StageFirstScreen        ; EA87
    INY                         ; EA89
    LDA ($04),Y                 ; EA8A
    STA StageFirstScreen+1      ; EA8C
    INY                         ; EA8E
    LDA ($04),Y                 ; EA8F
    STA StagePalettePtr         ; EA91
    INY                         ; EA93
    LDA ($04),Y                 ; EA94
    STA StagePalettePtr+1       ; EA96
    LDA Reg2010_Shadow          ; EA98
    AND #$6D                    ; EA9A
    ORA #$04                    ; EA9C
    ORA StageGfxBits            ; EA9E
    STA Reg2010_Shadow          ; EAA0
    STA VT_GFXCTRL1             ; EAA2
    LDA Reg2010_Shadow          ; EAA5
    AND #$10                    ; EAA7
    BEQ LEAC1                   ; EAA9
    LDA LaunchChrBase           ; EAAB
    CLC                         ; EAAD
    ADC #$00                    ; EAAE
    ASL A                       ; EAB0
    CLC                         ; EAB1
    ADC StageChrBank0           ; EAB2
    STA StageChrBank0           ; EAB4
    LDA LaunchChrBase           ; EAB6
    CLC                         ; EAB8
    ADC #$00                    ; EAB9
    ASL A                       ; EABB
    CLC                         ; EABC
    ADC StageChrBank1           ; EABD
    STA StageChrBank1           ; EABF
LEAC1:
    LDA Reg2010_Shadow          ; EAC1
    AND #$10                    ; EAC3
    BNE LEAE3                   ; EAC5
    LDA LaunchChrBase           ; EAC7
    CLC                         ; EAC9
    ADC #$00                    ; EACA
    ASL A                       ; EACC
    ASL A                       ; EACD
    ASL A                       ; EACE
    ASL A                       ; EACF
    CLC                         ; EAD0
    ADC StageChrBank0           ; EAD1
    STA StageChrBank0           ; EAD3
    LDA LaunchChrBase           ; EAD5
    CLC                         ; EAD7
    ADC #$00                    ; EAD8
    ASL A                       ; EADA
    ASL A                       ; EADB
    ASL A                       ; EADC
    ASL A                       ; EADD
    CLC                         ; EADE
    ADC StageChrBank1           ; EADF
    STA StageChrBank1           ; EAE1
LEAE3:
    LDA StageChrBank0           ; EAE3
    STA ChrBank0000             ; EAE5
    LDA StageChrBank1           ; EAE7
    STA ChrBank0800             ; EAE9
    JSR WriteChrBanks           ; EAEB
    LDA Reg2018_Shadow          ; EAEE
    AND #$F7                    ; EAF0
    ORA StageChrHiBits          ; EAF2
    STA Reg2018_Shadow          ; EAF4
    STA VT_CHR_VA18             ; EAF6
    JSR DrawStageNametables     ; EAF9
    LDA StagePalettePtr         ; EAFC
    STA $04                     ; EAFE
    LDA StagePalettePtr+1       ; EB00
    STA $05                     ; EB02
    LDY #$00                    ; EB04
    LDX #$00                    ; EB06
LEB08:
    LDA ($04),Y                 ; EB08
    STA PaletteBuffer,X         ; EB0A
    INY                         ; EB0D
    LDA ($04),Y                 ; EB0E
    STA PaletteBytes+128,X      ; EB10
    INY                         ; EB13
    INX                         ; EB14
    CPX #$10                    ; EB15
    BNE LEB08                   ; EB17
    LDX #$00                    ; EB19
LEB1B:
    LDA ($04),Y                 ; EB1B
    STA PaletteBytes+32,X       ; EB1D
    INY                         ; EB20
    LDA ($04),Y                 ; EB21
    STA PaletteBytes+160,X      ; EB23
    INY                         ; EB26
    INX                         ; EB27
    CPX #$10                    ; EB28
    BNE LEB1B                   ; EB2A
    LDX #$00                    ; EB2C
LEB2E:
    LDA ($04),Y                 ; EB2E
    STA PaletteBytes+64,X       ; EB30
    INY                         ; EB33
    LDA ($04),Y                 ; EB34
    STA PaletteBytes+192,X      ; EB36
    INY                         ; EB39
    INX                         ; EB3A
    CPX #$10                    ; EB3B
    BNE LEB2E                   ; EB3D
    LDX #$00                    ; EB3F
LEB41:
    LDA ($04),Y                 ; EB41
    STA PaletteBytes+96,X       ; EB43
    INY                         ; EB46
    LDA ($04),Y                 ; EB47
    STA PaletteBytes+224,X      ; EB49
    INY                         ; EB4C
    INX                         ; EB4D
    CPX #$10                    ; EB4E
    BNE LEB41                   ; EB50
    LDA PaletteBuffer           ; EB52
    STA PaletteBytes+8          ; EB55
    STA PaletteBytes+16         ; EB58
    STA PaletteBytes+24         ; EB5B
    LDA StageStartNametable     ; EB5E
    AND #$03                    ; EB60
    STA $0F                     ; EB62
    LDA PPUCTRL_Shadow          ; EB64
    AND #$FC                    ; EB66
    ORA $0F                     ; EB68
    STA PPUCTRL_Shadow          ; EB6A
    LDA StageStartScrollY       ; EB6C
    AND #$0F                    ; EB6E
    ASL A                       ; EB70
    ASL A                       ; EB71
    ASL A                       ; EB72
    ASL A                       ; EB73
    STA ScrollY                 ; EB74
    LDA StageStartScrollX       ; EB76
    AND #$0F                    ; EB78
    ASL A                       ; EB7A
    ASL A                       ; EB7B
    ASL A                       ; EB7C
    ASL A                       ; EB7D
    STA ScrollX                 ; EB7E
    LDA StageStartScrollY       ; EB80
    AND #$10                    ; EB82
    LSR A                       ; EB84
    LSR A                       ; EB85
    LSR A                       ; EB86
    STA $0F                     ; EB87
    LDA StageStartScrollX       ; EB89
    AND #$10                    ; EB8B
    LSR A                       ; EB8D
    LSR A                       ; EB8E
    LSR A                       ; EB8F
    LSR A                       ; EB90
    ORA $0F                     ; EB91
    CLC                         ; EB93
    ADC #$00                    ; EB94
    AND #$03                    ; EB96
    STA $0F                     ; EB98
    LDA PPUCTRL_Shadow          ; EB9A
    AND #$FC                    ; EB9C
    ORA $0F                     ; EB9E
    STA PPUCTRL_Shadow          ; EBA0
    JSR WaitVBlankStart         ; EBA2
    JSR UploadPalette           ; EBA5
    LDA ScrollX                 ; EBA8
    STA PPUSCROLL               ; EBAA
    LDA ScrollY                 ; EBAD
    STA PPUSCROLL               ; EBAF
    LDA Reg2010_Shadow          ; EBB2
    STA VT_GFXCTRL1             ; EBB4
    LDA PPUCTRL_Shadow          ; EBB7
    STA PPUCTRL                 ; EBB9
    LDA PPUMASK_Shadow          ; EBBC
    STA PPUMASK                 ; EBBE
    RTS                         ; EBC1
DrawStageNametables:
    LDA StageLayout             ; EBC2
    AND #$03                    ; EBC4
    JSR JumpTableA              ; EBC6
    .word DrawNametablesLayout0 ; EBC9
    .word DrawNametablesLayout1 ; EBCB
    .word DrawNametablesLayout2 ; EBCD
    .word DrawNametablesLayout3 ; EBCF
DrawNametablesLayout0:
    LDA #$00                    ; EBD1
    STA ScreenOffset            ; EBD3
    LDA #$00                    ; EBD5
    STA $00                     ; EBD7
    LDA #$20                    ; EBD9
    STA $01                     ; EBDB
    JSR DrawNametable           ; EBDD
    RTS                         ; EBE0
DrawNametablesLayout1:
    LDA #$00                    ; EBE1
    STA ScreenOffset            ; EBE3
    LDA #$00                    ; EBE5
    STA $00                     ; EBE7
    LDA #$20                    ; EBE9
    STA $01                     ; EBEB
    JSR DrawNametable           ; EBED
    LDA #$01                    ; EBF0
    STA ScreenOffset            ; EBF2
    LDA #$00                    ; EBF4
    STA $00                     ; EBF6
    LDA #$2C                    ; EBF8
    STA $01                     ; EBFA
    JSR DrawNametable           ; EBFC
    RTS                         ; EBFF
DrawNametablesLayout2:
    LDA #$00                    ; EC00
    STA ScreenOffset            ; EC02
    LDA #$00                    ; EC04
    STA $00                     ; EC06
    LDA #$20                    ; EC08
    STA $01                     ; EC0A
    JSR DrawNametable           ; EC0C
    LDA #$01                    ; EC0F
    STA ScreenOffset            ; EC11
    LDA #$00                    ; EC13
    STA $00                     ; EC15
    LDA #$2C                    ; EC17
    STA $01                     ; EC19
    JSR DrawNametable           ; EC1B
    RTS                         ; EC1E
DrawNametablesLayout3:
    LDA #$00                    ; EC1F
    STA ScreenOffset            ; EC21
    LDA #$00                    ; EC23
    STA $00                     ; EC25
    LDA #$20                    ; EC27
    STA $01                     ; EC29
    JSR DrawNametable           ; EC2B
    RTS                         ; EC2E
DrawNametable:
    LDA StageFirstScreen        ; EC2F
    CLC                         ; EC31
    ADC ScreenOffset            ; EC32
    STA $06                     ; EC34
    LDA StageFirstScreen+1      ; EC36
    ADC #$00                    ; EC38
    STA $07                     ; EC3A
    LSR $06                     ; EC3C
    ROR $07                     ; EC3E
    LSR $06                     ; EC40
    ROR $07                     ; EC42
    LSR $06                     ; EC44
    ROR $07                     ; EC46
    LDA #$03                    ; EC48
    CLC                         ; EC4A
    ADC $06                     ; EC4B
    STA $02                     ; EC4D
    LDA #$00                    ; EC4F
    CLC                         ; EC51
    ADC $07                     ; EC52
    STA $03                     ; EC54
    LDA $02                     ; EC56
    STA Addr8000Bank            ; EC58
    JSR MapRom8000              ; EC5A
    LDA StageFirstScreen        ; EC5D
    CLC                         ; EC5F
    ADC ScreenOffset            ; EC60
    AND #$07                    ; EC62
    STA $07                     ; EC64
    LDA StageFirstScreen+1      ; EC66
    ADC #$00                    ; EC68
    STA $06                     ; EC6A
    ASL $07                     ; EC6C
    ASL $07                     ; EC6E
    LDA $07                     ; EC70
    CLC                         ; EC72
    ADC #$80                    ; EC73
    STA $05                     ; EC75
    LDA $06                     ; EC77
    STA $04                     ; EC79
    LDA $01                     ; EC7B
    STA PPUADDR                 ; EC7D
    LDA $00                     ; EC80
    STA PPUADDR                 ; EC82
    LDA #$00                    ; EC85
    STA $06                     ; EC87
    LDA #$04                    ; EC89
    STA $07                     ; EC8B
    LDY #$00                    ; EC8D
LEC8F:
    LDA ($04),Y                 ; EC8F
    STA PPUDATA                 ; EC91
    LDA $04                     ; EC94
    CLC                         ; EC96
    ADC #$01                    ; EC97
    STA $04                     ; EC99
    LDA $05                     ; EC9B
    ADC #$00                    ; EC9D
    STA $05                     ; EC9F
    LDA $06                     ; ECA1
    SEC                         ; ECA3
    SBC #$01                    ; ECA4
    STA $06                     ; ECA6
    LDA $07                     ; ECA8
    SBC #$00                    ; ECAA
    STA $07                     ; ECAC
    LDA $06                     ; ECAE
    ORA $07                     ; ECB0
    BNE LEC8F                   ; ECB2
    LDA $04                     ; ECB4
    SEC                         ; ECB6
    SBC #$40                    ; ECB7
    STA $04                     ; ECB9
    LDA $05                     ; ECBB
    SBC #$00                    ; ECBD
    STA $05                     ; ECBF
    LDA $01                     ; ECC1
    AND #$04                    ; ECC3
    STA $00                     ; ECC5
    LDA $01                     ; ECC7
    AND #$08                    ; ECC9
    LSR A                       ; ECCB
    ORA $00                     ; ECCC
    ASL A                       ; ECCE
    ASL A                       ; ECCF
    ASL A                       ; ECD0
    ASL A                       ; ECD1
    TAX                         ; ECD2
    LDY #$00                    ; ECD3
LECD5:
    LDA ($04),Y                 ; ECD5
    STA AttrTableCopy,X         ; ECD7
    INX                         ; ECDA
    INY                         ; ECDB
    CPY #$40                    ; ECDC
    BNE LECD5                   ; ECDE
    RTS                         ; ECE0
QueueScreenBlock:
    TYA                         ; ECE1
    PHA                         ; ECE2
    TXA                         ; ECE3
    PHA                         ; ECE4
    LDA Addr8000Bank            ; ECE5
    PHA                         ; ECE7
    LDA $05                     ; ECE8
    LSR A                       ; ECEA
    LSR A                       ; ECEB
    CLC                         ; ECEC
    ADC StageFirstScreen        ; ECED
    LSR A                       ; ECEF
    LSR A                       ; ECF0
    LSR A                       ; ECF1
    CLC                         ; ECF2
    ADC #$03                    ; ECF3
    STA Addr8000Bank            ; ECF5
    JSR MapRom8000              ; ECF7
    LDA $05                     ; ECFA
    AND #$03                    ; ECFC
    STA $01                     ; ECFE
    LDA $05                     ; ED00
    LSR A                       ; ED02
    LSR A                       ; ED03
    CLC                         ; ED04
    ADC StageFirstScreen        ; ED05
    AND #$07                    ; ED07
    ASL A                       ; ED09
    ASL A                       ; ED0A
    CLC                         ; ED0B
    ADC $01                     ; ED0C
    CLC                         ; ED0E
    ADC #$80                    ; ED0F
    STA $05                     ; ED11
    LDA $03                     ; ED13
    CLC                         ; ED15
    AND #$0F                    ; ED16
    ADC #$20                    ; ED18
    STA $03                     ; ED1A
    LDX #$00                    ; ED1C
LED1E:
    LDY #$00                    ; ED1E
    TXA                         ; ED20
    PHA                         ; ED21
    LDX VramQueueWrite          ; ED22
    LDA $03                     ; ED24
    STA VramQueue,X             ; ED26
    INX                         ; ED29
    LDA $02                     ; ED2A
    STA VramQueue,X             ; ED2C
    INX                         ; ED2F
    LDA $06                     ; ED30
    SEC                         ; ED32
    SBC #$01                    ; ED33
    ORA #$40                    ; ED35
    STA VramQueue,X             ; ED37
    INX                         ; ED3A
LED3B:
    LDA ($04),Y                 ; ED3B
    STA VramQueue,X             ; ED3D
    INX                         ; ED40
    INY                         ; ED41
    CPY $06                     ; ED42
    BNE LED3B                   ; ED44
    STX VramQueueWrite          ; ED46
    PLA                         ; ED48
    TAX                         ; ED49
    LDA $04                     ; ED4A
    CLC                         ; ED4C
    ADC #$20                    ; ED4D
    STA $04                     ; ED4F
    LDA $05                     ; ED51
    ADC #$00                    ; ED53
    STA $05                     ; ED55
    LDA $02                     ; ED57
    CLC                         ; ED59
    ADC #$20                    ; ED5A
    STA $02                     ; ED5C
    LDA $03                     ; ED5E
    ADC #$00                    ; ED60
    STA $03                     ; ED62
    INX                         ; ED64
    CPX $07                     ; ED65
    BNE LED1E                   ; ED67
    PLA                         ; ED69
    STA Addr8000Bank            ; ED6A
    JSR MapRom8000              ; ED6C
    PLA                         ; ED6F
    TAX                         ; ED70
    PLA                         ; ED71
    TAY                         ; ED72
    RTS                         ; ED73
QueueScreenBlock_2:
    TYA                         ; ED74
    PHA                         ; ED75
    TXA                         ; ED76
    PHA                         ; ED77
    LDA Addr8000Bank            ; ED78
    PHA                         ; ED7A
    LDA $05                     ; ED7B
    LSR A                       ; ED7D
    LSR A                       ; ED7E
    CLC                         ; ED7F
    ADC StageFirstScreen        ; ED80
    LSR A                       ; ED82
    LSR A                       ; ED83
    LSR A                       ; ED84
    CLC                         ; ED85
    ADC #$03                    ; ED86
    STA Addr8000Bank            ; ED88
    JSR MapRom8000              ; ED8A
    LDX #$00                    ; ED8D
CopyScreenAttributeRow:
    LDY #$00                    ; ED8F
CopyScreenAttribute:
    TYA                         ; ED91
    PHA                         ; ED92
    STA ScreenOffset            ; ED93
    CLC                         ; ED95
    ADC $04                     ; ED96
    STA $00                     ; ED98
    LDA $05                     ; ED9A
    ADC #$00                    ; ED9C
    AND #$03                    ; ED9E
    STA $01                     ; EDA0
    LSR $01                     ; EDA2
    ROR $00                     ; EDA4
    LSR $01                     ; EDA6
    ROR $00                     ; EDA8
    LSR $01                     ; EDAA
    ROR $00                     ; EDAC
    LSR $01                     ; EDAE
    ROR $00                     ; EDB0
    LSR $01                     ; EDB2
    ROR $00                     ; EDB4
    LSR $01                     ; EDB6
    ROR $00                     ; EDB8
    LSR $01                     ; EDBA
    ROR $00                     ; EDBC
    ASL $00                     ; EDBE
    ASL $00                     ; EDC0
    ASL $00                     ; EDC2
    LDA $04                     ; EDC4
    CLC                         ; EDC6
    ADC ScreenOffset            ; EDC7
    AND #$1F                    ; EDC9
    LSR A                       ; EDCB
    LSR A                       ; EDCC
    CLC                         ; EDCD
    ADC $00                     ; EDCE
    CLC                         ; EDD0
    ADC #$C0                    ; EDD1
    STA $00                     ; EDD3
    LDA #$03                    ; EDD5
    STA $01                     ; EDD7
    LDA $05                     ; EDD9
    LSR A                       ; EDDB
    LSR A                       ; EDDC
    CLC                         ; EDDD
    ADC StageFirstScreen        ; EDDE
    AND #$07                    ; EDE0
    ASL A                       ; EDE2
    ASL A                       ; EDE3
    CLC                         ; EDE4
    ADC $01                     ; EDE5
    CLC                         ; EDE7
    ADC #$80                    ; EDE8
    STA $01                     ; EDEA
    LDY #$00                    ; EDEC
    LDA ($00),Y                 ; EDEE
    STA $0E                     ; EDF0
    LDA $04                     ; EDF2
    CLC                         ; EDF4
    ADC ScreenOffset            ; EDF5
    AND #$40                    ; EDF7
    LSR A                       ; EDF9
    LSR A                       ; EDFA
    LSR A                       ; EDFB
    LSR A                       ; EDFC
    LSR A                       ; EDFD
    STA $0F                     ; EDFE
    LDA $04                     ; EE00
    CLC                         ; EE02
    ADC ScreenOffset            ; EE03
    AND #$02                    ; EE05
    LSR A                       ; EE07
    CLC                         ; EE08
    ADC $0F                     ; EE09
    TAY                         ; EE0B
    LDA $0E                     ; EE0C
    AND LEF06,Y                 ; EE0E
CopyScreenAttributeShift:
    CPY #$00                    ; EE11
    BEQ LEE1B                   ; EE13
    LSR A                       ; EE15
    LSR A                       ; EE16
    DEY                         ; EE17
    JMP CopyScreenAttributeShift; EE18
LEE1B:
    STA $0F                     ; EE1B
    PLA                         ; EE1D
    TAY                         ; EE1E
    CLC                         ; EE1F
    ADC $02                     ; EE20
    STA $00                     ; EE22
    LDA $03                     ; EE24
    ADC #$00                    ; EE26
    AND #$03                    ; EE28
    STA $01                     ; EE2A
    TXA                         ; EE2C
    PHA                         ; EE2D
    TYA                         ; EE2E
    PHA                         ; EE2F
    LSR $01                     ; EE30
    ROR $00                     ; EE32
    LSR $01                     ; EE34
    ROR $00                     ; EE36
    LSR $01                     ; EE38
    ROR $00                     ; EE3A
    LSR $01                     ; EE3C
    ROR $00                     ; EE3E
    LSR $01                     ; EE40
    ROR $00                     ; EE42
    LSR $01                     ; EE44
    ROR $00                     ; EE46
    LSR $01                     ; EE48
    ROR $00                     ; EE4A
    ASL $00                     ; EE4C
    ASL $00                     ; EE4E
    ASL $00                     ; EE50
    LDA $02                     ; EE52
    CLC                         ; EE54
    ADC ScreenOffset            ; EE55
    AND #$1F                    ; EE57
    LSR A                       ; EE59
    LSR A                       ; EE5A
    CLC                         ; EE5B
    ADC $00                     ; EE5C
    STA $00                     ; EE5E
    LDA $03                     ; EE60
    AND #$04                    ; EE62
    ASL A                       ; EE64
    ASL A                       ; EE65
    ASL A                       ; EE66
    ASL A                       ; EE67
    CLC                         ; EE68
    ADC $00                     ; EE69
    TAX                         ; EE6B
    LDA $03                     ; EE6C
    AND #$FC                    ; EE6E
    CLC                         ; EE70
    ADC #$03                    ; EE71
    CLC                         ; EE73
    ADC #$20                    ; EE74
    STA $01                     ; EE76
    LDA $00                     ; EE78
    CLC                         ; EE7A
    ADC #$C0                    ; EE7B
    STA $00                     ; EE7D
    LDA $02                     ; EE7F
    CLC                         ; EE81
    ADC ScreenOffset            ; EE82
    AND #$40                    ; EE84
    LSR A                       ; EE86
    LSR A                       ; EE87
    LSR A                       ; EE88
    LSR A                       ; EE89
    LSR A                       ; EE8A
    STA $0E                     ; EE8B
    LDA $02                     ; EE8D
    CLC                         ; EE8F
    ADC ScreenOffset            ; EE90
    AND #$02                    ; EE92
    LSR A                       ; EE94
    CLC                         ; EE95
    ADC $0E                     ; EE96
    ASL A                       ; EE98
    ASL A                       ; EE99
    CLC                         ; EE9A
    ADC $0F                     ; EE9B
    TAY                         ; EE9D
    LDA AttrTableCopy,X         ; EE9E
    AND LEF1A,Y                 ; EEA1
    ORA LEF0A,Y                 ; EEA4
    STA AttrTableCopy,X         ; EEA7
    LDA AttrTableCopy,X         ; EEAA
    STA $0E                     ; EEAD
    LDX VramQueueWrite          ; EEAF
    LDA $01                     ; EEB1
    STA VramQueue,X             ; EEB3
    INX                         ; EEB6
    LDA $00                     ; EEB7
    STA VramQueue,X             ; EEB9
    INX                         ; EEBC
    LDA #$40                    ; EEBD
    STA VramQueue,X             ; EEBF
    INX                         ; EEC2
    LDA $0E                     ; EEC3
    STA VramQueue,X             ; EEC5
    INX                         ; EEC8
    STX VramQueueWrite          ; EEC9
    PLA                         ; EECB
    TAY                         ; EECC
    PLA                         ; EECD
    TAX                         ; EECE
    INY                         ; EECF
    INY                         ; EED0
    CPY $06                     ; EED1
    BEQ LEED8                   ; EED3
    JMP CopyScreenAttribute     ; EED5
LEED8:
    LDA $04                     ; EED8
    CLC                         ; EEDA
    ADC #$40                    ; EEDB
    STA $04                     ; EEDD
    LDA $05                     ; EEDF
    ADC #$00                    ; EEE1
    STA $05                     ; EEE3
    LDA $02                     ; EEE5
    CLC                         ; EEE7
    ADC #$40                    ; EEE8
    STA $02                     ; EEEA
    LDA $03                     ; EEEC
    ADC #$00                    ; EEEE
    STA $03                     ; EEF0
    INX                         ; EEF2
    INX                         ; EEF3
    CPX $07                     ; EEF4
    BEQ LEEFB                   ; EEF6
    JMP CopyScreenAttributeRow  ; EEF8
LEEFB:
    PLA                         ; EEFB
    STA Addr8000Bank            ; EEFC
    JSR MapRom8000              ; EEFE
    PLA                         ; EF01
    TAX                         ; EF02
    PLA                         ; EF03
    TAY                         ; EF04
    RTS                         ; EF05
LEF06:
; data region $2BEF06-$2BEF06 (table): bank 15F $EF06: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $EF06,Y at $EE0E with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $EDF2-$EE0B); entries 1-3 were read in recordings. Entry 0's own read flag is also the dummy read after the RTS at $EF05
    .byte $03,$0C,$30,$C0
LEF0A:
    .byte $00,$01,$02
; data region $2BEF0D-$2BEF17 (table): attribute ORA mask table, 16 entries, read by ORA $EF0A,Y at $EEA4 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEF1A:
    .byte $FC,$FC,$FC
; data region $2BEF1D-$2BEF27 (table): attribute AND mask table, 16 entries, read by AND $EF1A,Y at $EEA1 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; EF2A
    AND #$7F                    ; EF2C
    STA PPUCTRL                 ; EF2E
    LDA PPUMASK_Shadow          ; EF31
    AND #$F7                    ; EF33
    AND #$EF                    ; EF35
    STA PPUMASK                 ; EF37
    JSR ClearPaletteBuffer      ; EF3A
    JSR WaitVBlankStart         ; EF3D
    JSR UploadPalette           ; EF40
    LDA Reg4106_Shadow          ; EF43
    STA VT_4106                 ; EF45
    LDA MapNumber               ; EF48
    ASL A                       ; EF4A
    TAY                         ; EF4B
    LDA GameMain,Y              ; EF4C
    STA $04                     ; EF4F
    LDA GameMain+1,Y            ; EF51
    STA $05                     ; EF54
    BCC LEF62                   ; EF56
    LDA LC18F,Y                 ; EF58
    STA $04                     ; EF5B
    LDA LC18F+1,Y               ; EF5D
    STA $05                     ; EF60
LEF62:
    LDY #$00                    ; EF62
    LDA ($04),Y                 ; EF64
    STA MapBank                 ; EF66
    INY                         ; EF68
    LDA ($04),Y                 ; EF69
    STA MapGfxBits              ; EF6B
    INY                         ; EF6D
    LDA ($04),Y                 ; EF6E
    STA $00                     ; EF70
    INY                         ; EF72
    LDA ($04),Y                 ; EF73
    STA $01                     ; EF75
    LDA MapBank                 ; EF77
    STA Addr8000Bank            ; EF79
    JSR MapRom8000              ; EF7B
    LDY #$00                    ; EF7E
    LDA ($00),Y                 ; EF80
    STA MapHeight               ; EF82
    INY                         ; EF84
    LDA ($00),Y                 ; EF85
    STA MapWidth                ; EF87
    INY                         ; EF89
    LDA ($00),Y                 ; EF8A
    STA MapBottomLimit          ; EF8C
    INY                         ; EF8E
    LDA ($00),Y                 ; EF8F
    STA MapBottomLimit+1        ; EF91
    INY                         ; EF93
    LDA ($00),Y                 ; EF94
    STA MapRightLimit           ; EF96
    INY                         ; EF98
    LDA ($00),Y                 ; EF99
    STA MapRightLimit+1         ; EF9B
    INY                         ; EF9D
    LDA ($00),Y                 ; EF9E
    STA MapChrBank0             ; EFA0
    INY                         ; EFA2
    LDA ($00),Y                 ; EFA3
    STA MapChrBank1             ; EFA5
    INY                         ; EFA7
    LDA ($00),Y                 ; EFA8
    STA MapChrHiBits            ; EFAA
    INY                         ; EFAC
    LDA ($00),Y                 ; EFAD
    STA MapHeaderByte           ; EFAF
    INY                         ; EFB1
    LDA ($00),Y                 ; EFB2
    STA MapScreenTable          ; EFB4
    INY                         ; EFB6
    LDA ($00),Y                 ; EFB7
    STA MapScreenTable+1        ; EFB9
    INY                         ; EFBB
    LDA ($00),Y                 ; EFBC
    STA MapMetatileTable        ; EFBE
    INY                         ; EFC0
    LDA ($00),Y                 ; EFC1
    STA MapMetatileTable+1      ; EFC3
    INY                         ; EFC5
    LDA ($00),Y                 ; EFC6
    STA MapPalettePtr           ; EFC8
    INY                         ; EFCA
    LDA ($00),Y                 ; EFCB
    STA MapPalettePtr+1         ; EFCD
    INY                         ; EFCF
    LDA ($00),Y                 ; EFD0
    STA MapScreenInfoTable      ; EFD2
    INY                         ; EFD4
    LDA ($00),Y                 ; EFD5
    STA MapScreenInfoTable+1    ; EFD7
    INY                         ; EFD9
    LDA ($00),Y                 ; EFDA
    STA MapHeaderWord78         ; EFDC
    INY                         ; EFDE
    LDA ($00),Y                 ; EFDF
    STA MapHeaderWord78+1       ; EFE1
    INY                         ; EFE3
    LDA ($00),Y                 ; EFE4
    STA MapHeaderWord7C         ; EFE6
    INY                         ; EFE8
    LDA ($00),Y                 ; EFE9
    STA MapHeaderWord7C+1       ; EFEB
    LDA #$00                    ; EFED
    STA ScrollY                 ; EFEF
    STA ScrollX                 ; EFF1
    STA CamTileRow              ; EFF3
    STA CamTileCol              ; EFF5
    LDA #$00                    ; EFF7
    STA MapScrollUnused         ; EFF9
    STA MapScrollUnused+1       ; EFFB
    STA MapScrollRequest        ; EFFD
    LDA Reg2010_Shadow          ; EFFF
    AND #$6D                    ; F001
    ORA #$04                    ; F003
    ORA MapGfxBits              ; F005
    STA Reg2010_Shadow          ; F007
    STA VT_GFXCTRL1             ; F009
    LDA Reg2010_Shadow          ; F00C
    AND #$10                    ; F00E
    BEQ LF028                   ; F010
    LDA LaunchChrBase           ; F012
    CLC                         ; F014
    ADC #$00                    ; F015
    ASL A                       ; F017
    CLC                         ; F018
    ADC MapChrBank0             ; F019
    STA MapChrBank0             ; F01B
    LDA LaunchChrBase           ; F01D
    CLC                         ; F01F
    ADC #$00                    ; F020
    ASL A                       ; F022
    CLC                         ; F023
    ADC MapChrBank1             ; F024
    STA MapChrBank1             ; F026
LF028:
    LDA Reg2010_Shadow          ; F028
    AND #$10                    ; F02A
    BNE LF04A                   ; F02C
    LDA LaunchChrBase           ; F02E
    CLC                         ; F030
    ADC #$00                    ; F031
    ASL A                       ; F033
    ASL A                       ; F034
    ASL A                       ; F035
    ASL A                       ; F036
    CLC                         ; F037
    ADC MapChrBank0             ; F038
    STA MapChrBank0             ; F03A
    LDA LaunchChrBase           ; F03C
    CLC                         ; F03E
    ADC #$00                    ; F03F
    ASL A                       ; F041
    ASL A                       ; F042
    ASL A                       ; F043
    ASL A                       ; F044
    CLC                         ; F045
    ADC MapChrBank1             ; F046
    STA MapChrBank1             ; F048
LF04A:
    LDA MapChrBank0             ; F04A
    STA ChrBank0000             ; F04C
    LDA MapChrBank1             ; F04E
    STA ChrBank0800             ; F050
    JSR WriteChrBanks           ; F052
    LDA Reg2018_Shadow          ; F055
    AND #$F7                    ; F057
    ORA MapChrHiBits            ; F059
    STA Reg2018_Shadow          ; F05B
    STA VT_CHR_VA18             ; F05D
    JSR DrawMapScreen           ; F060
    LDA CamScreenRow            ; F063
    STA MapScreenRow            ; F065
    LDA CamScreenCol            ; F067
    STA MapScreenCol            ; F069
    LDA CamMetaRow              ; F06B
    STA MapMetaRow              ; F06D
    LDA CamMetaCol              ; F06F
    STA MapMetaCol              ; F071
    LDA CamTileRow              ; F073
    STA MapTileRow              ; F075
    LDA CamTileCol              ; F077
    STA MapTileCol              ; F079
    JSR GetMapScreenInfo        ; F07B
    STA MapScrollFlags          ; F07E
    LDA MapPalettePtr           ; F080
    STA $04                     ; F082
    LDA MapPalettePtr+1         ; F084
    STA $05                     ; F086
    LDY #$00                    ; F088
    LDX #$00                    ; F08A
LF08C:
    LDA ($04),Y                 ; F08C
    STA PaletteBuffer,X         ; F08E
    INY                         ; F091
    LDA ($04),Y                 ; F092
    STA PaletteBytes+128,X      ; F094
    INY                         ; F097
    INX                         ; F098
    CPX #$10                    ; F099
    BNE LF08C                   ; F09B
    LDX #$00                    ; F09D
LF09F:
    LDA ($04),Y                 ; F09F
    STA PaletteBytes+32,X       ; F0A1
    INY                         ; F0A4
    LDA ($04),Y                 ; F0A5
    STA PaletteBytes+160,X      ; F0A7
    INY                         ; F0AA
    INX                         ; F0AB
    CPX #$10                    ; F0AC
    BNE LF09F                   ; F0AE
    LDX #$00                    ; F0B0
LF0B2:
    LDA ($04),Y                 ; F0B2
    STA PaletteBytes+64,X       ; F0B4
    INY                         ; F0B7
    LDA ($04),Y                 ; F0B8
    STA PaletteBytes+192,X      ; F0BA
    INY                         ; F0BD
    INX                         ; F0BE
    CPX #$10                    ; F0BF
    BNE LF0B2                   ; F0C1
    LDX #$00                    ; F0C3
LF0C5:
    LDA ($04),Y                 ; F0C5
    STA PaletteBytes+96,X       ; F0C7
    INY                         ; F0CA
    LDA ($04),Y                 ; F0CB
    STA PaletteBytes+224,X      ; F0CD
    INY                         ; F0D0
    INX                         ; F0D1
    CPX #$10                    ; F0D2
    BNE LF0C5                   ; F0D4
    LDA PaletteBuffer           ; F0D6
    STA PaletteBytes+8          ; F0D9
    STA PaletteBytes+16         ; F0DC
    STA PaletteBytes+24         ; F0DF
    JSR WaitVBlankStart         ; F0E2
    JSR UploadPalette           ; F0E5
    LDA ScrollX                 ; F0E8
    STA PPUSCROLL               ; F0EA
    LDA ScrollY                 ; F0ED
    STA PPUSCROLL               ; F0EF
    LDA Reg2010_Shadow          ; F0F2
    STA VT_GFXCTRL1             ; F0F4
    LDA PPUCTRL_Shadow          ; F0F7
    STA PPUCTRL                 ; F0F9
    LDA PPUMASK_Shadow          ; F0FC
    STA PPUMASK                 ; F0FE
    RTS                         ; F101
; data region $2BF102-$2BF10F (unused): bank 15F $F102-$F10F: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $F110, decoded as library code: PHA and $1E times the map row build, the vblank wait, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $F101, and no operand, word or immediate pair in banks 158-15F gives $F102
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LF110:
    PHA                         ; F110
    LDA CamScreenCol            ; F111
    STA MapScreenCol            ; F113
    LDA CamMetaCol              ; F115
    STA MapMetaCol              ; F117
    LDA CamTileCol              ; F119
    STA MapTileCol              ; F11B
    JSR BuildMapRow             ; F11D
    JSR WaitVBlankStart         ; F120
    JSR NmiVramBurst            ; F123
    INC MapTileRow              ; F126
    LDA MapTileRow              ; F128
    CMP #$1E                    ; F12A
    BNE LF130                   ; F12C
    LDA #$00                    ; F12E
LF130:
    STA MapTileRow              ; F130
    AND #$01                    ; F132
    BNE LF144                   ; F134
    INC MapMetaRow              ; F136
    LDA MapMetaRow              ; F138
    CMP #$10                    ; F13A
    BCC LF144                   ; F13C
    LDA #$00                    ; F13E
    STA MapMetaRow              ; F140
    INC MapScreenRow            ; F142
LF144:
    PLA                         ; F144
    SEC                         ; F145
    SBC #$01                    ; F146
    BNE LF110                   ; F148
    RTS                         ; F14A
DrawMapScreen:
    LDA CamScreenCol            ; F14B
    STA MapScreenCol            ; F14D
    LDA CamMetaCol              ; F14F
    STA MapMetaCol              ; F151
    LDA CamTileCol              ; F153
    STA MapTileCol              ; F155
    LDA #$20                    ; F157
LF159:
    PHA                         ; F159
    LDA CamScreenRow            ; F15A
    STA MapScreenRow            ; F15C
    LDA CamMetaRow              ; F15E
    STA MapMetaRow              ; F160
    LDA CamTileRow              ; F162
    STA MapTileRow              ; F164
    JSR BuildMapColumn          ; F166
    JSR WaitVBlankStart         ; F169
    JSR NmiVramBurstColumn      ; F16C
    JSR FlushVramQueue          ; F16F
    INC MapTileCol              ; F172
    LDA MapTileCol              ; F174
    AND #$3F                    ; F176
    STA MapTileCol              ; F178
    AND #$01                    ; F17A
    BNE LF18C                   ; F17C
    INC MapMetaCol              ; F17E
    LDA MapMetaCol              ; F180
    CMP #$10                    ; F182
    BCC LF18C                   ; F184
    LDA #$00                    ; F186
    STA MapMetaCol              ; F188
    INC MapScreenCol            ; F18A
LF18C:
    PLA                         ; F18C
    SEC                         ; F18D
    SBC #$01                    ; F18E
    BNE LF159                   ; F190
    RTS                         ; F192
BuildMapRow:
    JSR MapRowOffset            ; F193
    LDA #$10                    ; F196
    STA JumpTablePtr            ; F198
LF19A:
    JSR MapScreenIndex          ; F19A
    JSR MapMetatileOffset       ; F19D
    JSR GetMapMetatile          ; F1A0
    LDA MapTileCol              ; F1A3
    AND #$1F                    ; F1A5
    TAX                         ; F1A7
    LDA ($04),Y                 ; F1A8
    STA MapRowStrip,X           ; F1AA
    INY                         ; F1AD
    INX                         ; F1AE
    LDA ($04),Y                 ; F1AF
    STA MapRowStrip,X           ; F1B1
    JSR SetMetatileAttribute    ; F1B4
    INC MapTileCol              ; F1B7
    INC MapTileCol              ; F1B9
    LDA MapTileCol              ; F1BB
    AND #$1F                    ; F1BD
    STA MapTileCol              ; F1BF
    AND #$01                    ; F1C1
    BNE LF1D3                   ; F1C3
    INC MapMetaCol              ; F1C5
    LDA MapMetaCol              ; F1C7
    CMP #$10                    ; F1C9
    BCC LF1D3                   ; F1CB
    LDA #$00                    ; F1CD
    STA MapMetaCol              ; F1CF
    INC MapScreenCol            ; F1D1
LF1D3:
    DEC JumpTablePtr            ; F1D3
    BNE LF19A                   ; F1D5
    LDA MapScrollRequest        ; F1D7
    ORA #$10                    ; F1D9
    STA MapScrollRequest        ; F1DB
    LDA MapTileRow              ; F1DD
    STA MapRowPpuAddr           ; F1DF
    LDA #$00                    ; F1E1
    STA MapRowPpuAddr+1         ; F1E3
    ASL MapRowPpuAddr           ; F1E5
    ROL MapRowPpuAddr+1         ; F1E7
    ASL MapRowPpuAddr           ; F1E9
    ROL MapRowPpuAddr+1         ; F1EB
    ASL MapRowPpuAddr           ; F1ED
    ROL MapRowPpuAddr+1         ; F1EF
    ASL MapRowPpuAddr           ; F1F1
    ROL MapRowPpuAddr+1         ; F1F3
    ASL MapRowPpuAddr           ; F1F5
    ROL MapRowPpuAddr+1         ; F1F7
    LDA MapRowPpuAddr+1         ; F1F9
    CLC                         ; F1FB
    ADC #$20                    ; F1FC
    STA MapRowPpuAddr+1         ; F1FE
    LDA #$23                    ; F200
    STA $01                     ; F202
    LDA MapTileCol              ; F204
    LSR A                       ; F206
    LSR A                       ; F207
    CLC                         ; F208
    ADC #$C0                    ; F209
    STA $00                     ; F20B
    LDA MapTileRow              ; F20D
    AND #$1C                    ; F20F
    ASL A                       ; F211
    CLC                         ; F212
    ADC $00                     ; F213
    STA $00                     ; F215
    LDA #$08                    ; F217
    STA $0F                     ; F219
    LDA $00                     ; F21B
    AND #$3F                    ; F21D
    TAY                         ; F21F
    LDX VramQueueWrite          ; F220
LF222:
    LDA $01                     ; F222
    STA VramQueue,X             ; F224
    INX                         ; F227
    LDA $00                     ; F228
    STA VramQueue,X             ; F22A
    INX                         ; F22D
    LDA #$00                    ; F22E
    STA VramQueue,X             ; F230
    INX                         ; F233
    LDA AttrTableCopy,Y         ; F234
    STA VramQueue,X             ; F237
    INX                         ; F23A
    LDA $00                     ; F23B
    CLC                         ; F23D
    ADC #$01                    ; F23E
    STA $00                     ; F240
    TYA                         ; F242
    CLC                         ; F243
    ADC #$01                    ; F244
    TAY                         ; F246
    DEC $0F                     ; F247
    BNE LF222                   ; F249
    STX VramQueueWrite          ; F24B
    RTS                         ; F24D
BuildMapColumn:
    JSR MapRowOffset            ; F24E
    LDA #$0F                    ; F251
    STA JumpTablePtr            ; F253
LF255:
    JSR MapScreenIndex          ; F255
    JSR MapMetatileOffset       ; F258
    JSR GetMapMetatile          ; F25B
    LDA MapTileRow              ; F25E
    AND #$1F                    ; F260
    TAX                         ; F262
    LDA ($04),Y                 ; F263
    STA MapColumnStrip,X        ; F265
    INY                         ; F268
    INY                         ; F269
    INX                         ; F26A
    LDA ($04),Y                 ; F26B
    STA MapColumnStrip,X        ; F26D
    JSR SetMetatileAttribute_2  ; F270
    INC MapTileRow              ; F273
    INC MapTileRow              ; F275
    LDA MapTileRow              ; F277
    CMP #$1E                    ; F279
    BNE LF27F                   ; F27B
    LDA #$00                    ; F27D
LF27F:
    STA MapTileRow              ; F27F
    AND #$01                    ; F281
    BNE LF293                   ; F283
    INC MapMetaRow              ; F285
    LDA MapMetaRow              ; F287
    CMP #$10                    ; F289
    BCC LF293                   ; F28B
    LDA #$00                    ; F28D
    STA MapMetaRow              ; F28F
    INC MapScreenRow            ; F291
LF293:
    DEC JumpTablePtr            ; F293
    BNE LF255                   ; F295
    LDA MapScrollRequest        ; F297
    ORA #$20                    ; F299
    STA MapScrollRequest        ; F29B
    LDA MapTileCol              ; F29D
    STA MapColPpuAddr           ; F29F
    LDA #$20                    ; F2A1
    STA MapColPpuAddr+1         ; F2A3
    LDA #$23                    ; F2A5
    STA $01                     ; F2A7
    LDA MapTileCol              ; F2A9
    LSR A                       ; F2AB
    LSR A                       ; F2AC
    CLC                         ; F2AD
    ADC #$C0                    ; F2AE
    STA $00                     ; F2B0
    LDA #$08                    ; F2B2
    STA $0F                     ; F2B4
    LDA MapTileCol              ; F2B6
    LSR A                       ; F2B8
    LSR A                       ; F2B9
    TAY                         ; F2BA
    LDX VramQueueWrite          ; F2BB
LF2BD:
    LDA $01                     ; F2BD
    STA VramQueue,X             ; F2BF
    INX                         ; F2C2
    LDA $00                     ; F2C3
    STA VramQueue,X             ; F2C5
    INX                         ; F2C8
    LDA #$00                    ; F2C9
    STA VramQueue,X             ; F2CB
    INX                         ; F2CE
    LDA AttrTableCopy,Y         ; F2CF
    STA VramQueue,X             ; F2D2
    INX                         ; F2D5
    LDA $00                     ; F2D6
    CLC                         ; F2D8
    ADC #$08                    ; F2D9
    STA $00                     ; F2DB
    TYA                         ; F2DD
    CLC                         ; F2DE
    ADC #$08                    ; F2DF
    TAY                         ; F2E1
    DEC $0F                     ; F2E2
    BNE LF2BD                   ; F2E4
    STX VramQueueWrite          ; F2E6
    RTS                         ; F2E8
MapRowOffset:
    LDA MapScreenRow            ; F2E9
    STA $00                     ; F2EB
    LDA MapWidth                ; F2ED
    ASL A                       ; F2EF
    STA $01                     ; F2F0
    JSR Multiply8x8             ; F2F2
    LDA MapScreenRow            ; F2F5
    STA $03                     ; F2F7
    RTS                         ; F2F9
MapScreenIndex:
    LDA $02                     ; F2FA
    STA ScreenOffset            ; F2FC
    LDA MapScreenRow            ; F2FE
    CMP $03                     ; F300
    BEQ MapScreenIndexAddX      ; F302
    BCC LF314                   ; F304
    LDA ScreenOffset            ; F306
    CLC                         ; F308
    ADC MapWidth                ; F309
    CLC                         ; F30B
    ADC MapWidth                ; F30C
    STA ScreenOffset            ; F30E
    JSR MapScreenIndexAddX      ; F310
    RTS                         ; F313
LF314:
    LDA ScreenOffset            ; F314
    SEC                         ; F316
    SBC MapWidth                ; F317
    SEC                         ; F319
    SBC MapWidth                ; F31A
    STA ScreenOffset            ; F31C
    JSR MapScreenIndexAddX      ; F31E
    RTS                         ; F321
MapScreenIndexAddX:
    LDA MapScreenCol            ; F322
    ASL A                       ; F324
    CLC                         ; F325
    ADC ScreenOffset            ; F326
    STA ScreenOffset            ; F328
    RTS                         ; F32A
MapMetatileOffset:
    LDA MapMetaRow              ; F32B
    ASL A                       ; F32D
    ASL A                       ; F32E
    ASL A                       ; F32F
    ASL A                       ; F330
    CLC                         ; F331
    ADC MapMetaCol              ; F332
    STA CurObjSlot              ; F334
    RTS                         ; F336
GetMapMetatile:
    LDA ScreenOffset            ; F337
    TAY                         ; F339
    LDA (MapScreenTable),Y      ; F33A
    STA $04                     ; F33C
    INY                         ; F33E
    LDA (MapScreenTable),Y      ; F33F
    STA $05                     ; F341
    LDY CurObjSlot              ; F343
    LDA ($04),Y                 ; F345
    STA $04                     ; F347
    STA $00                     ; F349
    LDA #$00                    ; F34B
    STA $05                     ; F34D
    STA $01                     ; F34F
    ASL $04                     ; F351
    ROL $05                     ; F353
    ASL $04                     ; F355
    ROL $05                     ; F357
    LDA $04                     ; F359
    CLC                         ; F35B
    ADC $00                     ; F35C
    STA $04                     ; F35E
    LDA $05                     ; F360
    ADC $01                     ; F362
    STA $05                     ; F364
    LDA $04                     ; F366
    CLC                         ; F368
    ADC MapMetatileTable        ; F369
    STA $04                     ; F36B
    LDA $05                     ; F36D
    ADC MapMetatileTable+1      ; F36F
    STA $05                     ; F371
    LDA MapTileRow              ; F373
    AND #$01                    ; F375
    ASL A                       ; F377
    TAY                         ; F378
    LDA MapTileCol              ; F379
    AND #$01                    ; F37B
    BEQ LF380                   ; F37D
    INY                         ; F37F
LF380:
    RTS                         ; F380
; data region $2BF381-$2BF38E (unused): start of the map routine at $F381 (LDA $17 / TAY / LDA ($78),Y ... reads a metatile through the map pointer table at ($78) and stores two tile bytes into the $7C00 buffer at a position from $68/$69), which nothing calls; its middle $F38F-$F3AC is identified as a copy elsewhere; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2BF3AD-$2BF402 (unused): rest of the map routine $F381 (ends RTS at $F3F4) and the start of a second one at $F3F5 (the same, storing the two bytes 32 apart), which nothing calls; decode cleanly; no JSR/JMP operand, word or immediate pair for it in banks 15D-15F
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $2BF421-$2BF469 (unused): rest of the map routine at $F3F5 (ends RTS at $F469), which nothing calls; decodes cleanly; no JSR/JMP operand, word or immediate pair for $F3F5 in banks 15D-15F
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA MapScrollRequest        ; F46A
    CMP #$00                    ; F46C
    BEQ LF4CC                   ; F46E
    CMP #$FF                    ; F470
    BEQ LF4CC                   ; F472
    CMP #$80                    ; F474
    BNE LF4CC                   ; F476
    LDA MapBank                 ; F478
    STA Addr8000Bank            ; F47A
    JSR MapRom8000              ; F47C
    JSR UpdateScreenScrollFlags ; F47F
    JSR LimitMapScrollX         ; F482
    JSR LimitMapScrollX_2       ; F485
    JSR ApplyMapScroll          ; F488
    JSR DrawMapEdgeRight        ; F48B
    JSR DrawMapEdgeLeft         ; F48E
    JSR DrawMapEdgeBottom       ; F491
    JSR DrawMapEdgeTop          ; F494
    JSR MoveMapCamera           ; F497
    LDA #$00                    ; F49A
    STA $01                     ; F49C
    LDA MapSpeedY               ; F49E
    BPL LF4A6                   ; F4A0
    LDA #$FF                    ; F4A2
    STA $01                     ; F4A4
LF4A6:
    LDA CameraY                 ; F4A6
    CLC                         ; F4A8
    ADC MapSpeedY               ; F4A9
    STA CameraY                 ; F4AB
    LDA CameraY+1               ; F4AD
    ADC $01                     ; F4AF
    STA CameraY+1               ; F4B1
    LDA #$00                    ; F4B3
    STA $01                     ; F4B5
    LDA MapSpeedX               ; F4B7
    BPL LF4BF                   ; F4B9
    LDA #$FF                    ; F4BB
    STA $01                     ; F4BD
LF4BF:
    LDA CameraX                 ; F4BF
    CLC                         ; F4C1
    ADC MapSpeedX               ; F4C2
    STA CameraX                 ; F4C4
    LDA CameraX+1               ; F4C6
    ADC $01                     ; F4C8
    STA CameraX+1               ; F4CA
LF4CC:
    RTS                         ; F4CC
ApplyMapScroll:
    LDA MapScrollFlags          ; F4CD
    AND #$01                    ; F4CF
    BEQ LF4ED                   ; F4D1
    LDA MapSpeedX               ; F4D3
    CMP #$80                    ; F4D5
    BCS LF4ED                   ; F4D7
    LDA ScrollX                 ; F4D9
    CLC                         ; F4DB
    ADC MapSpeedX               ; F4DC
    STA ScrollX                 ; F4DE
    LSR A                       ; F4E0
    LSR A                       ; F4E1
    LSR A                       ; F4E2
    CMP CamTileCol              ; F4E3
    BEQ LF4ED                   ; F4E5
    LDA MapScrollRequest        ; F4E7
    ORA #$01                    ; F4E9
    STA MapScrollRequest        ; F4EB
LF4ED:
    LDA MapScrollFlags          ; F4ED
    AND #$02                    ; F4EF
    BEQ LF50D                   ; F4F1
    LDA MapSpeedX               ; F4F3
    CMP #$80                    ; F4F5
    BCC LF50D                   ; F4F7
    LDA ScrollX                 ; F4F9
    CLC                         ; F4FB
    ADC MapSpeedX               ; F4FC
    STA ScrollX                 ; F4FE
    LSR A                       ; F500
    LSR A                       ; F501
    LSR A                       ; F502
    CMP CamTileCol              ; F503
    BEQ LF50D                   ; F505
    LDA MapScrollRequest        ; F507
    ORA #$02                    ; F509
    STA MapScrollRequest        ; F50B
LF50D:
    LDA MapScrollFlags          ; F50D
    AND #$04                    ; F50F
    BEQ LF533                   ; F511
    LDA MapSpeedY               ; F513
    CMP #$80                    ; F515
    BCS LF533                   ; F517
    LDA ScrollY                 ; F519
    CLC                         ; F51B
    ADC MapSpeedY               ; F51C
    CMP #$F0                    ; F51E
    BCC LF524                   ; F520
    LDA #$00                    ; F522
LF524:
    STA ScrollY                 ; F524
    LSR A                       ; F526
    LSR A                       ; F527
    LSR A                       ; F528
    CMP CamTileRow              ; F529
    BEQ LF533                   ; F52B
    LDA MapScrollRequest        ; F52D
    ORA #$04                    ; F52F
    STA MapScrollRequest        ; F531
LF533:
    LDA MapScrollFlags          ; F533
    AND #$08                    ; F535
    BEQ LF558                   ; F537
    LDA MapSpeedY               ; F539
    CMP #$80                    ; F53B
    BCC LF558                   ; F53D
    LDA ScrollY                 ; F53F
    CLC                         ; F541
    ADC MapSpeedY               ; F542
    BCS LF549                   ; F544
    SEC                         ; F546
    SBC #$10                    ; F547
LF549:
    STA ScrollY                 ; F549
    LSR A                       ; F54B
    LSR A                       ; F54C
    LSR A                       ; F54D
    CMP CamTileRow              ; F54E
    BEQ LF558                   ; F550
    LDA MapScrollRequest        ; F552
    ORA #$08                    ; F554
    STA MapScrollRequest        ; F556
LF558:
    RTS                         ; F558
MoveMapCamera:
    LDA MapScrollRequest        ; F559
    AND #$01                    ; F55B
    BEQ LF589                   ; F55D
    INC CamTileCol              ; F55F
    LDA CamTileCol              ; F561
    AND #$1F                    ; F563
    STA CamTileCol              ; F565
    AND #$01                    ; F567
    BNE LF589                   ; F569
    INC CamMetaCol              ; F56B
    LDA CamMetaCol              ; F56D
    CMP #$10                    ; F56F
    BCC LF589                   ; F571
    LDA #$00                    ; F573
    STA CamMetaCol              ; F575
    INC CamScreenCol            ; F577
    LDA MapWrap                 ; F579
    AND #$40                    ; F57B
    BEQ LF589                   ; F57D
    LDA CamScreenCol            ; F57F
    CMP MapWidth                ; F581
    BNE LF589                   ; F583
    LDA #$00                    ; F585
    STA CamScreenCol            ; F587
LF589:
    LDA MapScrollRequest        ; F589
    AND #$02                    ; F58B
    BEQ LF5BC                   ; F58D
    DEC CamTileCol              ; F58F
    LDA CamTileCol              ; F591
    AND #$1F                    ; F593
    STA CamTileCol              ; F595
    AND #$01                    ; F597
    BEQ LF5BC                   ; F599
    DEC CamMetaCol              ; F59B
    LDA CamMetaCol              ; F59D
    CMP #$FF                    ; F59F
    BCC LF5BC                   ; F5A1
    LDA #$0F                    ; F5A3
    STA CamMetaCol              ; F5A5
    DEC CamScreenCol            ; F5A7
    LDA MapWrap                 ; F5A9
    AND #$40                    ; F5AB
    BEQ LF5BC                   ; F5AD
    LDA CamScreenCol            ; F5AF
    CMP #$FF                    ; F5B1
    BNE LF5BC                   ; F5B3
    LDA MapWidth                ; F5B5
    SEC                         ; F5B7
    SBC #$01                    ; F5B8
    STA CamScreenCol            ; F5BA
LF5BC:
    LDA MapScrollRequest        ; F5BC
    AND #$04                    ; F5BE
    BEQ LF5F0                   ; F5C0
    INC CamTileRow              ; F5C2
    LDA CamTileRow              ; F5C4
    CMP #$1E                    ; F5C6
    BNE LF5CC                   ; F5C8
    LDA #$00                    ; F5CA
LF5CC:
    STA CamTileRow              ; F5CC
    AND #$01                    ; F5CE
    BNE LF5F0                   ; F5D0
    INC CamMetaRow              ; F5D2
    LDA CamMetaRow              ; F5D4
    CMP #$10                    ; F5D6
    BCC LF5F0                   ; F5D8
    LDA #$00                    ; F5DA
    STA CamMetaRow              ; F5DC
    INC CamScreenRow            ; F5DE
    LDA MapWrap                 ; F5E0
    AND #$80                    ; F5E2
    BEQ LF5F0                   ; F5E4
    LDA CamScreenRow            ; F5E6
    CMP MapHeight               ; F5E8
    BNE LF5F0                   ; F5EA
    LDA #$00                    ; F5EC
    STA CamScreenRow            ; F5EE
LF5F0:
    LDA MapScrollRequest        ; F5F0
    AND #$08                    ; F5F2
    BEQ LF627                   ; F5F4
    DEC CamTileRow              ; F5F6
    LDA CamTileRow              ; F5F8
    CMP #$FF                    ; F5FA
    BNE LF600                   ; F5FC
    LDA #$1D                    ; F5FE
LF600:
    STA CamTileRow              ; F600
    AND #$01                    ; F602
    BEQ LF627                   ; F604
    DEC CamMetaRow              ; F606
    LDA CamMetaRow              ; F608
    CMP #$FF                    ; F60A
    BCC LF627                   ; F60C
    LDA #$0F                    ; F60E
    STA CamMetaRow              ; F610
    DEC CamScreenRow            ; F612
    LDA MapWrap                 ; F614
    AND #$80                    ; F616
    BEQ LF627                   ; F618
    LDA CamScreenRow            ; F61A
    CMP #$FF                    ; F61C
    BNE LF627                   ; F61E
    LDA MapHeight               ; F620
    SEC                         ; F622
    SBC #$01                    ; F623
    STA CamScreenRow            ; F625
LF627:
    RTS                         ; F627
DrawMapEdgeRight:
    LDA MapScrollRequest        ; F628
    AND #$01                    ; F62A
    BEQ LF666                   ; F62C
    LDA CamScreenRow            ; F62E
    STA MapScreenRow            ; F630
    LDA CamScreenCol            ; F632
    STA MapScreenCol            ; F634
    LDA CamMetaRow              ; F636
    STA MapMetaRow              ; F638
    LDA CamMetaCol              ; F63A
    CLC                         ; F63C
    ADC #$10                    ; F63D
    CMP #$10                    ; F63F
    BCC LF654                   ; F641
    INC MapScreenCol            ; F643
    PHA                         ; F645
    LDA MapScreenCol            ; F646
    CMP MapWidth                ; F648
    BNE LF650                   ; F64A
    LDA #$00                    ; F64C
    STA MapScreenCol            ; F64E
LF650:
    PLA                         ; F650
    SEC                         ; F651
    SBC #$10                    ; F652
LF654:
    STA MapMetaCol              ; F654
    LDA CamTileRow              ; F656
    STA MapTileRow              ; F658
    LDA CamTileCol              ; F65A
    CLC                         ; F65C
    ADC #$20                    ; F65D
    AND #$1F                    ; F65F
    STA MapTileCol              ; F661
    JSR BuildMapColumn          ; F663
LF666:
    RTS                         ; F666
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; F667
    AND #$02                    ; F669
    BEQ LF688                   ; F66B
    LDA CamScreenRow            ; F66D
    STA MapScreenRow            ; F66F
    LDA CamScreenCol            ; F671
    STA MapScreenCol            ; F673
    LDA CamMetaRow              ; F675
    STA MapMetaRow              ; F677
    LDA CamMetaCol              ; F679
    STA MapMetaCol              ; F67B
    LDA CamTileRow              ; F67D
    STA MapTileRow              ; F67F
    LDA CamTileCol              ; F681
    STA MapTileCol              ; F683
    JSR BuildMapColumn          ; F685
LF688:
    RTS                         ; F688
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; F689
    AND #$04                    ; F68B
    BEQ LF6CC                   ; F68D
    LDA CamScreenRow            ; F68F
    STA MapScreenRow            ; F691
    LDA CamScreenCol            ; F693
    STA MapScreenCol            ; F695
    LDA CamMetaRow              ; F697
    CLC                         ; F699
    ADC #$0F                    ; F69A
    CMP #$10                    ; F69C
    BCC LF6B1                   ; F69E
    INC MapScreenRow            ; F6A0
    PHA                         ; F6A2
    LDA MapScreenRow            ; F6A3
    CMP MapHeight               ; F6A5
    BNE LF6AD                   ; F6A7
    LDA #$00                    ; F6A9
    STA MapScreenRow            ; F6AB
LF6AD:
    PLA                         ; F6AD
    SEC                         ; F6AE
    SBC #$10                    ; F6AF
LF6B1:
    STA MapMetaRow              ; F6B1
    LDA CamMetaCol              ; F6B3
    STA MapMetaCol              ; F6B5
    LDA CamTileRow              ; F6B7
    CLC                         ; F6B9
    ADC #$1E                    ; F6BA
    CMP #$1E                    ; F6BC
    BCC LF6C3                   ; F6BE
    SEC                         ; F6C0
    SBC #$1E                    ; F6C1
LF6C3:
    STA MapTileRow              ; F6C3
    LDA CamTileCol              ; F6C5
    STA MapTileCol              ; F6C7
    JSR BuildMapRow             ; F6C9
LF6CC:
    RTS                         ; F6CC
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F6CD
    AND #$08                    ; F6CF
    BEQ LF6EE                   ; F6D1
    LDA CamScreenRow            ; F6D3
    STA MapScreenRow            ; F6D5
    LDA CamScreenCol            ; F6D7
    STA MapScreenCol            ; F6D9
    LDA CamMetaRow              ; F6DB
    STA MapMetaRow              ; F6DD
    LDA CamMetaCol              ; F6DF
    STA MapMetaCol              ; F6E1
    LDA CamTileRow              ; F6E3
    STA MapTileRow              ; F6E5
    LDA CamTileCol              ; F6E7
    STA MapTileCol              ; F6E9
    JSR BuildMapRow             ; F6EB
LF6EE:
    RTS                         ; F6EE
LimitMapScrollX:
    LDA MapWrap                 ; F6EF
    AND #$40                    ; F6F1
    BNE LF732                   ; F6F3
    LDA MapSpeedX               ; F6F5
    CMP #$80                    ; F6F7
    BCS LF714                   ; F6F9
    LDA #$10                    ; F6FB
    STA $0F                     ; F6FD
    JSR CheckMapRightEdge       ; F6FF
    BCC LF714                   ; F702
    LDA ScrollX                 ; F704
    AND #$0F                    ; F706
    BEQ LF710                   ; F708
    LDA MapScrollFlags          ; F70A
    AND #$01                    ; F70C
    BNE LF714                   ; F70E
LF710:
    LDA #$00                    ; F710
    STA MapSpeedX               ; F712
LF714:
    LDA MapSpeedX               ; F714
    CMP #$80                    ; F716
    BCC LF732                   ; F718
    LDA CamScreenCol            ; F71A
    BNE LF732                   ; F71C
    LDA CamMetaCol              ; F71E
    BNE LF732                   ; F720
    LDA ScrollX                 ; F722
    AND #$0F                    ; F724
    BEQ LF72E                   ; F726
    LDA MapScrollFlags          ; F728
    AND #$02                    ; F72A
    BNE LF732                   ; F72C
LF72E:
    LDA #$00                    ; F72E
    STA MapSpeedX               ; F730
LF732:
    LDA MapWrap                 ; F732
    AND #$80                    ; F734
    BNE LF775                   ; F736
    LDA MapSpeedY               ; F738
    CMP #$80                    ; F73A
    BCS LF757                   ; F73C
    LDA #$0F                    ; F73E
    STA $0F                     ; F740
    JSR CheckMapBottomEdge      ; F742
    BCC LF757                   ; F745
    LDA ScrollY                 ; F747
    AND #$0F                    ; F749
    BEQ LF753                   ; F74B
    LDA MapScrollFlags          ; F74D
    AND #$04                    ; F74F
    BNE LF757                   ; F751
LF753:
    LDA #$00                    ; F753
    STA MapSpeedY               ; F755
LF757:
    LDA MapSpeedY               ; F757
    CMP #$80                    ; F759
    BCC LF775                   ; F75B
    LDA CamScreenRow            ; F75D
    BNE LF775                   ; F75F
    LDA CamMetaRow              ; F761
    BNE LF775                   ; F763
    LDA ScrollY                 ; F765
    AND #$0F                    ; F767
    BEQ LF771                   ; F769
    LDA MapScrollFlags          ; F76B
    AND #$08                    ; F76D
    BNE LF775                   ; F76F
LF771:
    LDA #$00                    ; F771
    STA MapSpeedY               ; F773
LF775:
    RTS                         ; F775
GetMapScreenInfo:
    LDA MapScreenRow            ; F776
    STA $00                     ; F778
    LDA MapWidth                ; F77A
    STA $01                     ; F77C
    JSR Multiply8x8             ; F77E
    LDA $02                     ; F781
    CLC                         ; F783
    ADC MapScreenCol            ; F784
    TAY                         ; F786
    LDA (MapScreenInfoTable),Y  ; F787
    RTS                         ; F789
LimitMapScrollX_2:
    LDA MapWrap                 ; F78A
    AND #$40                    ; F78C
    BNE LF7FF                   ; F78E
    LDA MapSpeedX               ; F790
    CMP #$80                    ; F792
    BCS LF7C9                   ; F794
    LDA MapTileCol              ; F796
    AND #$01                    ; F798
    BEQ LF7C9                   ; F79A
    LDA ScrollX                 ; F79C
    CLC                         ; F79E
    ADC MapSpeedX               ; F79F
    LSR A                       ; F7A1
    LSR A                       ; F7A2
    LSR A                       ; F7A3
    CMP MapTileCol              ; F7A4
    BEQ LF7C9                   ; F7A6
    LDA #$11                    ; F7A8
    STA $0F                     ; F7AA
    JSR CheckMapRightEdge       ; F7AC
    BCS LF7C0                   ; F7AF
    LDA MapMetaCol              ; F7B1
    CMP #$0F                    ; F7B3
    BCC LF7C9                   ; F7B5
    INC MapScreenCol            ; F7B7
    JSR GetMapScreenInfo        ; F7B9
    AND #$01                    ; F7BC
    BNE LF7C9                   ; F7BE
LF7C0:
    LDA #$08                    ; F7C0
    SEC                         ; F7C2
    SBC ScrollX                 ; F7C3
    AND #$07                    ; F7C5
    STA MapSpeedX               ; F7C7
LF7C9:
    LDA MapSpeedX               ; F7C9
    CMP #$80                    ; F7CB
    BCC LF7FF                   ; F7CD
    LDA MapTileCol              ; F7CF
    AND #$01                    ; F7D1
    BNE LF7FF                   ; F7D3
    LDA ScrollX                 ; F7D5
    CLC                         ; F7D7
    ADC MapSpeedX               ; F7D8
    LSR A                       ; F7DA
    LSR A                       ; F7DB
    LSR A                       ; F7DC
    CMP MapTileCol              ; F7DD
    BEQ LF7FF                   ; F7DF
    LDA MapScreenCol            ; F7E1
    ORA MapMetaCol              ; F7E3
    BEQ LF7F4                   ; F7E5
    LDA MapMetaCol              ; F7E7
    BNE LF7FF                   ; F7E9
    DEC MapScreenCol            ; F7EB
    JSR GetMapScreenInfo        ; F7ED
    AND #$02                    ; F7F0
    BNE LF7FF                   ; F7F2
LF7F4:
    LDA ScrollX                 ; F7F4
    AND #$07                    ; F7F6
    EOR #$FF                    ; F7F8
    CLC                         ; F7FA
    ADC #$01                    ; F7FB
    STA MapSpeedX               ; F7FD
LF7FF:
    LDA MapWrap                 ; F7FF
    AND #$80                    ; F801
    BNE LF874                   ; F803
    LDA MapSpeedY               ; F805
    CMP #$80                    ; F807
    BCS LF83E                   ; F809
    LDA MapTileRow              ; F80B
    AND #$01                    ; F80D
    BEQ LF83E                   ; F80F
    LDA ScrollY                 ; F811
    CLC                         ; F813
    ADC MapSpeedY               ; F814
    LSR A                       ; F816
    LSR A                       ; F817
    LSR A                       ; F818
    CMP MapTileRow              ; F819
    BEQ LF83E                   ; F81B
    LDA #$10                    ; F81D
    STA $0F                     ; F81F
    JSR CheckMapBottomEdge      ; F821
    BCS LF835                   ; F824
    LDA MapMetaRow              ; F826
    CMP #$0E                    ; F828
    BCC LF83E                   ; F82A
    INC MapScreenRow            ; F82C
    JSR GetMapScreenInfo        ; F82E
    AND #$04                    ; F831
    BNE LF83E                   ; F833
LF835:
    LDA #$08                    ; F835
    SEC                         ; F837
    SBC ScrollY                 ; F838
    AND #$07                    ; F83A
    STA MapSpeedY               ; F83C
LF83E:
    LDA MapSpeedY               ; F83E
    CMP #$80                    ; F840
    BCC LF874                   ; F842
    LDA MapTileRow              ; F844
    AND #$01                    ; F846
    BNE LF874                   ; F848
    LDA ScrollY                 ; F84A
    CLC                         ; F84C
    ADC MapSpeedY               ; F84D
    LSR A                       ; F84F
    LSR A                       ; F850
    LSR A                       ; F851
    CMP MapTileRow              ; F852
    BEQ LF874                   ; F854
    LDA MapScreenRow            ; F856
    ORA MapMetaRow              ; F858
    BEQ LF869                   ; F85A
    LDA MapMetaRow              ; F85C
    BNE LF874                   ; F85E
    DEC MapScreenRow            ; F860
    JSR GetMapScreenInfo        ; F862
    AND #$08                    ; F865
    BNE LF874                   ; F867
LF869:
    LDA ScrollY                 ; F869
    AND #$07                    ; F86B
    EOR #$FF                    ; F86D
    CLC                         ; F86F
    ADC #$01                    ; F870
    STA MapSpeedY               ; F872
LF874:
    RTS                         ; F874
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F875
    STA MapScreenRow            ; F877
    LDA CamScreenCol            ; F879
    STA MapScreenCol            ; F87B
    LDA CamMetaRow              ; F87D
    STA MapMetaRow              ; F87F
    LDA CamMetaCol              ; F881
    STA MapMetaCol              ; F883
    LDA CamTileRow              ; F885
    STA MapTileRow              ; F887
    LDA CamTileCol              ; F889
    STA MapTileCol              ; F88B
    LDA MapScrollFlags          ; F88D
    AND #$50                    ; F88F
    BNE LF8D1                   ; F891
    LDA MapMetaRow              ; F893
    BNE LF8B2                   ; F895
    LDA MapTileRow              ; F897
    AND #$01                    ; F899
    BNE LF8B2                   ; F89B
    LDA ScrollY                 ; F89D
    AND #$07                    ; F89F
    BNE LF8B2                   ; F8A1
    LDA MapScrollFlags          ; F8A3
    AND #$03                    ; F8A5
    STA MapScrollFlags          ; F8A7
    JSR GetMapScreenInfo        ; F8A9
    AND #$0C                    ; F8AC
    ORA MapScrollFlags          ; F8AE
    STA MapScrollFlags          ; F8B0
LF8B2:
    LDA MapMetaCol              ; F8B2
    BNE LF8D1                   ; F8B4
    LDA MapTileCol              ; F8B6
    AND #$01                    ; F8B8
    BNE LF8D1                   ; F8BA
    LDA ScrollX                 ; F8BC
    AND #$07                    ; F8BE
    BNE LF8D1                   ; F8C0
    LDA MapScrollFlags          ; F8C2
    AND #$0C                    ; F8C4
    STA MapScrollFlags          ; F8C6
    JSR GetMapScreenInfo        ; F8C8
    AND #$03                    ; F8CB
    ORA MapScrollFlags          ; F8CD
    STA MapScrollFlags          ; F8CF
LF8D1:
    RTS                         ; F8D1
CheckMapRightEdge:
    LDA CamScreenCol            ; F8D2
    STA $00                     ; F8D4
    LDA #$00                    ; F8D6
    STA $01                     ; F8D8
    ASL $00                     ; F8DA
    ROL $01                     ; F8DC
    ASL $00                     ; F8DE
    ROL $01                     ; F8E0
    ASL $00                     ; F8E2
    ROL $01                     ; F8E4
    ASL $00                     ; F8E6
    ROL $01                     ; F8E8
    LDA $00                     ; F8EA
    CLC                         ; F8EC
    ADC CamMetaCol              ; F8ED
    STA $00                     ; F8EF
    LDA $01                     ; F8F1
    ADC #$00                    ; F8F3
    STA $01                     ; F8F5
    LDA $00                     ; F8F7
    CLC                         ; F8F9
    ADC $0F                     ; F8FA
    STA $00                     ; F8FC
    LDA $01                     ; F8FE
    ADC #$00                    ; F900
    STA $01                     ; F902
    LDA $00                     ; F904
    SEC                         ; F906
    SBC MapRightLimit           ; F907
    LDA $01                     ; F909
    SBC MapRightLimit+1         ; F90B
    RTS                         ; F90D
CheckMapBottomEdge:
    LDA CamScreenRow            ; F90E
    STA $00                     ; F910
    LDA #$00                    ; F912
    STA $01                     ; F914
    ASL $00                     ; F916
    ROL $01                     ; F918
    ASL $00                     ; F91A
    ROL $01                     ; F91C
    ASL $00                     ; F91E
    ROL $01                     ; F920
    ASL $00                     ; F922
    ROL $01                     ; F924
    LDA $00                     ; F926
    CLC                         ; F928
    ADC CamMetaRow              ; F929
    STA $00                     ; F92B
    LDA $01                     ; F92D
    ADC #$00                    ; F92F
    STA $01                     ; F931
    LDA $00                     ; F933
    CLC                         ; F935
    ADC $0F                     ; F936
    STA $00                     ; F938
    LDA $01                     ; F93A
    ADC #$00                    ; F93C
    STA $01                     ; F93E
    LDA $00                     ; F940
    SEC                         ; F942
    SBC MapBottomLimit          ; F943
    LDA $01                     ; F945
    SBC MapBottomLimit+1        ; F947
    RTS                         ; F949
SetMetatileAttribute:
    LDA MapTileRow              ; F94A
    AND #$1C                    ; F94C
    ASL A                       ; F94E
    ASL A                       ; F94F
    ASL A                       ; F950
    ORA MapTileCol              ; F951
    LSR A                       ; F953
    LSR A                       ; F954
    TAX                         ; F955
    LDA MapTileCol              ; F956
    AND #$02                    ; F958
    LSR A                       ; F95A
    LSR A                       ; F95B
    PHP                         ; F95C
    LDA MapTileRow              ; F95D
    AND #$02                    ; F95F
    LSR A                       ; F961
    PLP                         ; F962
    ROL A                       ; F963
    ASL A                       ; F964
    ASL A                       ; F965
    LDY #$04                    ; F966
    CLC                         ; F968
    ADC ($04),Y                 ; F969
    TAY                         ; F96B
    LDA AttrTableCopy,X         ; F96C
    AND LF9B8,Y                 ; F96F
    ORA LF9A8,Y                 ; F972
    STA AttrTableCopy,X         ; F975
    RTS                         ; F978
SetMetatileAttribute_2:
    LDA MapTileRow              ; F979
    AND #$1C                    ; F97B
    ASL A                       ; F97D
    ASL A                       ; F97E
    ASL A                       ; F97F
    ORA MapTileCol              ; F980
    LSR A                       ; F982
    LSR A                       ; F983
    TAX                         ; F984
    LDA MapTileCol              ; F985
    AND #$02                    ; F987
    LSR A                       ; F989
    LSR A                       ; F98A
    PHP                         ; F98B
    LDA MapTileRow              ; F98C
    AND #$02                    ; F98E
    LSR A                       ; F990
    PLP                         ; F991
    ROL A                       ; F992
    ASL A                       ; F993
    ASL A                       ; F994
    LDY #$04                    ; F995
    CLC                         ; F997
    ADC ($04),Y                 ; F998
    TAY                         ; F99A
    LDA AttrTableCopy,X         ; F99B
    AND LF9B8,Y                 ; F99E
    ORA LF9A8,Y                 ; F9A1
    STA AttrTableCopy,X         ; F9A4
    RTS                         ; F9A7
LF9A8:
; data region $2BF9A8-$2BF9B7 (table): attribute ORA mask table, 16 entries, read by ORA $F9A8,Y at $F972 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF9B8:
; data region $2BF9B8-$2BF9C7 (table): attribute AND mask table, 16 entries, read by AND $F9B8,Y at $F96F with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
DrawObjects:
    LDA NMIFlag                 ; F9C8
    ORA #$20                    ; F9CA
    STA NMIFlag                 ; F9CC
    LDX #$00                    ; F9CE
    STX CurObjSlot              ; F9D0
LF9D2:
    LDX CurObjSlot              ; F9D2
    LDA $60B8,X                 ; F9D4
    AND #$C0                    ; F9D7
    BEQ LFA28                   ; F9D9
    LDA $6058,X                 ; F9DB
    CMP #$FF                    ; F9DE
    BEQ LFA28                   ; F9E0
    LDA $60C8,X                 ; F9E2
    AND #$80                    ; F9E5
    BNE LFA09                   ; F9E7
    LDA $6020,X                 ; F9E9
    SEC                         ; F9EC
    SBC CameraY                 ; F9ED
    STA $6048,X                 ; F9EF
    LDA $6028,X                 ; F9F2
    SBC CameraY+1               ; F9F5
    BNE LFA28                   ; F9F7
    LDA $6038,X                 ; F9F9
    SEC                         ; F9FC
    SBC CameraX                 ; F9FD
    STA $6050,X                 ; F9FF
    LDA $6040,X                 ; FA02
    SBC CameraX+1               ; FA05
    BNE LFA28                   ; FA07
LFA09:
    LDA $6048,X                 ; FA09
    STA SprDrawY                ; FA0C
    LDA $6050,X                 ; FA0E
    STA SprDrawX                ; FA11
    LDA $6060,X                 ; FA13
    STA SprDrawFlip             ; FA16
    LDA $6160,X                 ; FA18
    STA SprChrSetup             ; FA1B
    LDA $6158,X                 ; FA1D
    STA Addr8000Bank            ; FA20
    JSR MapRom8000              ; FA22
    JSR DrawObject              ; FA25
LFA28:
    LDX CurObjSlot              ; FA28
    INX                         ; FA2A
    STX CurObjSlot              ; FA2B
    CPX #$08                    ; FA2D
    BNE LF9D2                   ; FA2F
    LDA NMIFlag                 ; FA31
    AND #$DF                    ; FA33
    STA NMIFlag                 ; FA35
    RTS                         ; FA37
DrawObject:
    LDA $6058,X                 ; FA38
    ASL A                       ; FA3B
    TAY                         ; FA3C
    LDA $8001,Y                 ; FA3D
    STA $04                     ; FA40
    LDA $8002,Y                 ; FA42
    STA $05                     ; FA45
    BCC LFA53                   ; FA47
    LDA $8101,Y                 ; FA49
    STA $04                     ; FA4C
    LDA $8102,Y                 ; FA4E
    STA $05                     ; FA51
LFA53:
    LDA $60E8,X                 ; FA53
    AND #$80                    ; FA56
    BEQ LFA6B                   ; FA58
    JSR SetObjectChrBanks       ; FA5A
    JSR SetObjectPalettes       ; FA5D
    JSR SetObjectHitbox         ; FA60
    LDA $60E8,X                 ; FA63
    AND #$7F                    ; FA66
    STA $60E8,X                 ; FA68
LFA6B:
    JSR DrawSpriteRecord        ; FA6B
    RTS                         ; FA6E
SetObjectHitbox:
    LDY #$0A                    ; FA6F
    LDA ($04),Y                 ; FA71
    STA $6130,X                 ; FA73
    INY                         ; FA76
    LDA ($04),Y                 ; FA77
    STA $6138,X                 ; FA79
    INY                         ; FA7C
    LDA ($04),Y                 ; FA7D
    STA $6140,X                 ; FA7F
    INY                         ; FA82
    LDA ($04),Y                 ; FA83
    STA $6148,X                 ; FA85
    INY                         ; FA88
    LDA ($04),Y                 ; FA89
    STA $61D0,X                 ; FA8B
    INY                         ; FA8E
    LDA ($04),Y                 ; FA8F
    STA $61D8,X                 ; FA91
    INY                         ; FA94
    LDA ($04),Y                 ; FA95
    STA $61E0,X                 ; FA97
    INY                         ; FA9A
    LDA ($04),Y                 ; FA9B
    STA $61E8,X                 ; FA9D
    RTS                         ; FAA0
SetObjectChrBanks:
    LDY #$00                    ; FAA1
    LDA ($04),Y                 ; FAA3
    STA $00                     ; FAA5
    INY                         ; FAA7
    LDA ($04),Y                 ; FAA8
    STA $01                     ; FAAA
SetSpriteChrBanks:
    LSR $01                     ; FAAC
    ROR $00                     ; FAAE
    LSR $01                     ; FAB0
    ROR $00                     ; FAB2
    LSR $01                     ; FAB4
    ROR $00                     ; FAB6
    LSR $01                     ; FAB8
    ROR $00                     ; FABA
    LSR $01                     ; FABC
    ROR $00                     ; FABE
    LSR $01                     ; FAC0
    ROR $00                     ; FAC2
    LDA Reg2010_Shadow          ; FAC4
    AND #$08                    ; FAC6
    BEQ LFAD5                   ; FAC8
    LDA LaunchChrBase           ; FACA
    ASL A                       ; FACC
    CLC                         ; FACD
    ADC #$02                    ; FACE
    CLC                         ; FAD0
    ADC $00                     ; FAD1
    STA $00                     ; FAD3
LFAD5:
    LDA Reg2010_Shadow          ; FAD5
    AND #$08                    ; FAD7
    BNE LFAE9                   ; FAD9
    LDA LaunchChrBase           ; FADB
    ASL A                       ; FADD
    CLC                         ; FADE
    ADC #$02                    ; FADF
    ASL A                       ; FAE1
    ASL A                       ; FAE2
    ASL A                       ; FAE3
    CLC                         ; FAE4
    ADC $00                     ; FAE5
    STA $00                     ; FAE7
LFAE9:
    LDA SprChrSetup             ; FAE9
    AND #$07                    ; FAEB
    STA $01                     ; FAED
    LDA SprChrSetup             ; FAEF
    AND #$F0                    ; FAF1
    LSR A                       ; FAF3
    LSR A                       ; FAF4
    LSR A                       ; FAF5
    LSR A                       ; FAF6
    LSR A                       ; FAF7
    LSR A                       ; FAF8
    TAY                         ; FAF9
LFAFA:
    LDA $00                     ; FAFA
    STA a:ChrBank1000,Y         ; FAFC
    INY                         ; FAFF
    TYA                         ; FB00
    AND #$03                    ; FB01
    TAY                         ; FB03
    INC $00                     ; FB04
    DEC $01                     ; FB06
    BNE LFAFA                   ; FB08
    RTS                         ; FB0A
SetObjectPalettes:
    LDX #$00                    ; FB0B
    LDY #$02                    ; FB0D
    STY $03                     ; FB0F
SetObjectPalettesNext:
    LDY $03                     ; FB11
    LDA ($04),Y                 ; FB13
    STA $00                     ; FB15
    INY                         ; FB17
    LDA ($04),Y                 ; FB18
    STA $01                     ; FB1A
    INY                         ; FB1C
    STY $03                     ; FB1D
    LDA $00                     ; FB1F
    ORA $01                     ; FB21
    BNE LFB28                   ; FB23
    JMP SetObjectPalettesLoop   ; FB25
LFB28:
    LDA $03                     ; FB28
    SEC                         ; FB2A
    SBC #$04                    ; FB2B
    ASL A                       ; FB2D
    CLC                         ; FB2E
    ADC #$10                    ; FB2F
    TAX                         ; FB31
    LDY #$00                    ; FB32
    INY                         ; FB34
    INX                         ; FB35
    LDA ($00),Y                 ; FB36
    INY                         ; FB38
    STA PaletteBuffer,X         ; FB39
    INX                         ; FB3C
    LDA ($00),Y                 ; FB3D
    INY                         ; FB3F
    STA PaletteBuffer,X         ; FB40
    INX                         ; FB43
    LDA ($00),Y                 ; FB44
    INY                         ; FB46
    STA PaletteBuffer,X         ; FB47
    INX                         ; FB4A
    TXA                         ; FB4B
    SEC                         ; FB4C
    SBC #$04                    ; FB4D
    CLC                         ; FB4F
    ADC #$20                    ; FB50
    TAX                         ; FB52
    LDA ($00),Y                 ; FB53
    INY                         ; FB55
    STA PaletteBuffer,X         ; FB56
    INX                         ; FB59
    LDA ($00),Y                 ; FB5A
    INY                         ; FB5C
    STA PaletteBuffer,X         ; FB5D
    INX                         ; FB60
    LDA ($00),Y                 ; FB61
    INY                         ; FB63
    STA PaletteBuffer,X         ; FB64
    INX                         ; FB67
    LDA ($00),Y                 ; FB68
    INY                         ; FB6A
    STA PaletteBuffer,X         ; FB6B
    INX                         ; FB6E
    TXA                         ; FB6F
    SEC                         ; FB70
    SBC #$04                    ; FB71
    CLC                         ; FB73
    ADC #$20                    ; FB74
    TAX                         ; FB76
    LDA ($00),Y                 ; FB77
    INY                         ; FB79
    STA PaletteBuffer,X         ; FB7A
    INX                         ; FB7D
    LDA ($00),Y                 ; FB7E
    INY                         ; FB80
    STA PaletteBuffer,X         ; FB81
    INX                         ; FB84
    LDA ($00),Y                 ; FB85
    INY                         ; FB87
    STA PaletteBuffer,X         ; FB88
    INX                         ; FB8B
    LDA ($00),Y                 ; FB8C
    INY                         ; FB8E
    STA PaletteBuffer,X         ; FB8F
    INX                         ; FB92
    TXA                         ; FB93
    SEC                         ; FB94
    SBC #$04                    ; FB95
    CLC                         ; FB97
    ADC #$20                    ; FB98
    TAX                         ; FB9A
    LDA ($00),Y                 ; FB9B
    INY                         ; FB9D
    STA PaletteBuffer,X         ; FB9E
    INX                         ; FBA1
    LDA ($00),Y                 ; FBA2
    INY                         ; FBA4
    STA PaletteBuffer,X         ; FBA5
    INX                         ; FBA8
    LDA ($00),Y                 ; FBA9
    INY                         ; FBAB
    STA PaletteBuffer,X         ; FBAC
    INX                         ; FBAF
    LDA ($00),Y                 ; FBB0
    INY                         ; FBB2
    STA PaletteBuffer,X         ; FBB3
    INX                         ; FBB6
SetObjectPalettesLoop:
; loop test of SetObjectPalettes: back to SetObjectPalettesNext until $03 = $0A, then X = $16
    LDY $03                     ; FBB7
    CPY #$0A                    ; FBB9
    BEQ LFBC0                   ; FBBB
    JMP SetObjectPalettesNext   ; FBBD
LFBC0:
    LDX CurObjSlot              ; FBC0
    RTS                         ; FBC2
DrawSpriteRecord:
    LDY #$13                    ; FBC3
    LDA ($04),Y                 ; FBC5
    STA $06                     ; FBC7
    INY                         ; FBC9
LFBCA:
    LDX OAMRotate               ; FBCA
    LDA ($04),Y                 ; FBCC
    CLC                         ; FBCE
    ADC SprDrawY                ; FBCF
    STA OAMBuffer,X             ; FBD1
    INY                         ; FBD4
    LDA ($04),Y                 ; FBD5
    CLC                         ; FBD7
    ADC SprDrawX                ; FBD8
    STA OAMSprites+3,X          ; FBDA
    INY                         ; FBDD
    LDA SprChrSetup             ; FBDE
    AND #$F0                    ; FBE0
    CLC                         ; FBE2
    ADC ($04),Y                 ; FBE3
    STA OAMSprites+1,X          ; FBE5
    INY                         ; FBE8
    LDA SprDrawFlip             ; FBE9
    AND #$21                    ; FBEB
    EOR ($04),Y                 ; FBED
    STA OAMSprites+2,X          ; FBEF
    INY                         ; FBF2
    LDA SprDrawX                ; FBF3
    SEC                         ; FBF5
    SBC OAMSprites+3,X          ; FBF6
    BCS LFBFD                   ; FBF9
    EOR #$FF                    ; FBFB
LFBFD:
    CMP #$80                    ; FBFD
    BCC LFC06                   ; FBFF
    LDA #$F4                    ; FC01
    STA OAMBuffer,X             ; FC03
LFC06:
    LDA OAMRotate               ; FC06
    CLC                         ; FC08
    ADC #$04                    ; FC09
    STA OAMRotate               ; FC0B
    DEC $06                     ; FC0D
    BNE LFBCA                   ; FC0F
    RTS                         ; FC11
ClrACTFun:
    LDA #$F8                    ; FC12
    STA OAMBuffer               ; FC14
    STA OAMSprites+4            ; FC17
    STA OAMSprites+8            ; FC1A
    STA OAMSprites+12           ; FC1D
    STA OAMSprites+16           ; FC20
    STA OAMSprites+20           ; FC23
    STA OAMSprites+24           ; FC26
    STA OAMSprites+28           ; FC29
    STA OAMSprites+32           ; FC2C
    STA OAMSprites+36           ; FC2F
    STA OAMSprites+40           ; FC32
    STA OAMSprites+44           ; FC35
    STA OAMSprites+48           ; FC38
    STA OAMSprites+52           ; FC3B
    STA OAMSprites+56           ; FC3E
    STA OAMSprites+60           ; FC41
    STA OAMSprites+64           ; FC44
    STA OAMSprites+68           ; FC47
    STA OAMSprites+72           ; FC4A
    STA OAMSprites+76           ; FC4D
    STA OAMSprites+80           ; FC50
    STA OAMSprites+84           ; FC53
    STA OAMSprites+88           ; FC56
    STA OAMSprites+92           ; FC59
    STA OAMSprites+96           ; FC5C
    STA OAMSprites+100          ; FC5F
    STA OAMSprites+104          ; FC62
    STA OAMSprites+108          ; FC65
    STA OAMSprites+112          ; FC68
    STA OAMSprites+116          ; FC6B
    STA OAMSprites+120          ; FC6E
    STA OAMSprites+124          ; FC71
    STA OAMSprites+128          ; FC74
    STA OAMSprites+132          ; FC77
    STA OAMSprites+136          ; FC7A
    STA OAMSprites+140          ; FC7D
    STA OAMSprites+144          ; FC80
    STA OAMSprites+148          ; FC83
    STA OAMSprites+152          ; FC86
    STA OAMSprites+156          ; FC89
    STA OAMSprites+160          ; FC8C
    STA OAMSprites+164          ; FC8F
    STA OAMSprites+168          ; FC92
    STA OAMSprites+172          ; FC95
    STA OAMSprites+176          ; FC98
    STA OAMSprites+180          ; FC9B
    STA OAMSprites+184          ; FC9E
    STA OAMSprites+188          ; FCA1
    STA OAMSprites+192          ; FCA4
    STA OAMSprites+196          ; FCA7
    STA OAMSprites+200          ; FCAA
    STA OAMSprites+204          ; FCAD
    STA OAMSprites+208          ; FCB0
    STA OAMSprites+212          ; FCB3
    STA OAMSprites+216          ; FCB6
    STA OAMSprites+220          ; FCB9
    STA OAMSprites+224          ; FCBC
    STA OAMSprites+228          ; FCBF
    STA OAMSprites+232          ; FCC2
    STA OAMSprites+236          ; FCC5
    STA OAMSprites+240          ; FCC8
    STA OAMSprites+244          ; FCCB
    STA OAMSprites+248          ; FCCE
    STA OAMSprites+252          ; FCD1
    LDA #$00                    ; FCD4
    STA OAMRotate               ; FCD6
    RTS                         ; FCD8
DrawSpriteByIndex:
    ASL A                       ; FCD9
    TAY                         ; FCDA
    LDA B15D_8001,Y             ; FCDB
    STA $04                     ; FCDE
    LDA B15D_8001+1,Y           ; FCE0
    STA $05                     ; FCE3
    BCC LFCF1                   ; FCE5
    LDA B15D_8101,Y             ; FCE7
    STA $04                     ; FCEA
    LDA B15D_8102,Y             ; FCEC
    STA $05                     ; FCEF
LFCF1:
    JSR DrawSpriteRecord        ; FCF1
    RTS                         ; FCF4
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FCF5
    JSR LoadPaletteBlock1       ; FCF8
    JSR LoadPaletteBlock2       ; FCFB
    JSR LoadPaletteBlock3       ; FCFE
    RTS                         ; FD01
LoadPaletteBlock0:
    LDY #$00                    ; FD02
    LDX #$00                    ; FD04
    JSR CopyPaletteBlock        ; FD06
    RTS                         ; FD09
LoadPaletteBlock1:
    LDY #$10                    ; FD0A
    LDX #$04                    ; FD0C
    JSR CopyPaletteBlock        ; FD0E
    RTS                         ; FD11
LoadPaletteBlock2:
    LDY #$20                    ; FD12
    LDX #$08                    ; FD14
    JSR CopyPaletteBlock        ; FD16
    RTS                         ; FD19
LoadPaletteBlock3:
    LDY #$30                    ; FD1A
    LDX #$0C                    ; FD1C
    JSR CopyPaletteBlock        ; FD1E
    RTS                         ; FD21
CopyPaletteBlock:
    LDA ($04),Y                 ; FD22
    STA PaletteBytes+16,X       ; FD24
    INY                         ; FD27
    LDA ($04),Y                 ; FD28
    STA PaletteBytes+17,X       ; FD2A
    INY                         ; FD2D
    LDA ($04),Y                 ; FD2E
    STA PaletteBytes+18,X       ; FD30
    INY                         ; FD33
    LDA ($04),Y                 ; FD34
    STA PaletteBytes+19,X       ; FD36
    INY                         ; FD39
    LDA ($04),Y                 ; FD3A
    STA PaletteBytes+48,X       ; FD3C
    INY                         ; FD3F
    LDA ($04),Y                 ; FD40
    STA PaletteBytes+49,X       ; FD42
    INY                         ; FD45
    LDA ($04),Y                 ; FD46
    STA PaletteBytes+50,X       ; FD48
    INY                         ; FD4B
    LDA ($04),Y                 ; FD4C
    STA PaletteBytes+51,X       ; FD4E
    INY                         ; FD51
    LDA ($04),Y                 ; FD52
    STA PaletteBytes+80,X       ; FD54
    INY                         ; FD57
    LDA ($04),Y                 ; FD58
    STA PaletteBytes+81,X       ; FD5A
    INY                         ; FD5D
    LDA ($04),Y                 ; FD5E
    STA PaletteBytes+82,X       ; FD60
    INY                         ; FD63
    LDA ($04),Y                 ; FD64
    STA PaletteBytes+83,X       ; FD66
    INY                         ; FD69
    LDA ($04),Y                 ; FD6A
    STA PaletteBytes+112,X      ; FD6C
    INY                         ; FD6F
    LDA ($04),Y                 ; FD70
    STA PaletteBytes+113,X      ; FD72
    INY                         ; FD75
    LDA ($04),Y                 ; FD76
    STA PaletteBytes+114,X      ; FD78
    INY                         ; FD7B
    LDA ($04),Y                 ; FD7C
    STA PaletteBytes+115,X      ; FD7E
    LDA PaletteBuffer,X         ; FD81
    STA PaletteBytes+16,X       ; FD84
    RTS                         ; FD87
ProMain:
    CLD                         ; FD88
    SEI                         ; FD89
    LDX #$FF                    ; FD8A
    TXS                         ; FD8C
    LDA #$00                    ; FD8D
    STA PPUCTRL                 ; FD8F
    STA PPUMASK                 ; FD92
    STA PPUSCROLL               ; FD95
    STA PPUSCROLL               ; FD98
    STA VT_TIMER_IRQOFF         ; FD9B
    LDX #$02                    ; FD9E
LFDA0:
    BIT PPUSTATUS               ; FDA0
    BPL LFDA0                   ; FDA3
LFDA5:
    BIT PPUSTATUS               ; FDA5
    BMI LFDA5                   ; FDA8
    DEX                         ; FDAA
    BNE LFDA0                   ; FDAB
    LDA #$C0                    ; FDAD
    STA JOY2                    ; FDAF
    LDX #$00                    ; FDB2
    LDA #$3F                    ; FDB4
    STA PPUADDR                 ; FDB6
    LDA #$00                    ; FDB9
    STA PPUADDR                 ; FDBB
LFDBE:
    LDA #$3F                    ; FDBE
    STA PPUDATA                 ; FDC0
    DEX                         ; FDC3
    BNE LFDBE                   ; FDC4
    LDA #$20                    ; FDC6
    STA PPUADDR                 ; FDC8
    LDA #$00                    ; FDCB
    STA PPUADDR                 ; FDCD
    LDX #$00                    ; FDD0
    LDY #$00                    ; FDD2
LFDD4:
    LDA #$00                    ; FDD4
    STA PPUDATA                 ; FDD6
    INY                         ; FDD9
    BNE LFDD4                   ; FDDA
    INX                         ; FDDC
    CPX #$10                    ; FDDD
    BNE LFDD4                   ; FDDF
    LDA #$00                    ; FDE1
    LDX #$00                    ; FDE3
LFDE5:
    STA $00,X                   ; FDE5
    STA OAMBuffer,X             ; FDE7
    STA VramQueue,X             ; FDEA
    STA PaletteBuffer,X         ; FDED
    STA SndMuteRequest,X        ; FDF0
    STA BallSpeedX,X            ; FDF3
    STA $0700,X                 ; FDF6
    INX                         ; FDF9
    BNE LFDE5                   ; FDFA
    LDX #$00                    ; FDFC
LFDFE:
    LDA #$FF                    ; FDFE
    STA OAMSprites+1,X          ; FE00
    TXA                         ; FE03
    CLC                         ; FE04
    ADC #$04                    ; FE05
    TAX                         ; FE07
    BNE LFDFE                   ; FE08
    LDA MenuArg2018             ; FE0A
    STA Reg2018_Shadow          ; FE0D
    LDA MenuArgChrBase          ; FE0F
    STA LaunchChrBase           ; FE12
    LDA MenuArgSubGame          ; FE14
    STA LaunchSubGame           ; FE17
    LDA #$00                    ; FE19
    STA SND_CHN                 ; FE1B
    LDA #<NMIAPPFun             ; FE1E
    STA NMIFunPtr               ; FE20
    LDA #>NMIAPPFun             ; FE22
    STA NMIFunPtrHi             ; FE24
    LDA #<LFF1C                 ; FE26
    STA IRQFunPtr               ; FE28
    LDA #>LFF1C                 ; FE2A
    STA IRQFunPtrHi             ; FE2C
    LDA #$00                    ; FE2E
    STA IRQEnable               ; FE30
    LDA #$FF                    ; FE32
    STA PortC000Val             ; FE34
    LDA #$80                    ; FE36
    STA PPUCTRL                 ; FE38
    LDA #$1E                    ; FE3B
    STA PPUMASK                 ; FE3D
    CLI                         ; FE40
MainLoop:
; NMIFlag = $80, PPU shadows, sound request $05CD = $FE, ClrACTFun, GameMain, clear NMIFlag bit 7, WaitNMI, repeat
    LDA #$80                    ; FE41
    STA NMIFlag                 ; FE43
    LDA #$88                    ; FE45
    STA PPUCTRL_Shadow          ; FE47
    LDA #$00                    ; FE49
    STA PPUMASK_Shadow          ; FE4B
    LDA #$00                    ; FE4D
    STA Reg4106_Shadow          ; FE4F
    LDA #$FE                    ; FE51
    STA SndRequest              ; FE53
    JSR ClrACTFun               ; FE56
    JSR GameMain                ; FE59
    LDA NMIFlag                 ; FE5C
    AND #$7F                    ; FE5E
    STA NMIFlag                 ; FE60
    JSR WaitNMI                 ; FE62
    JMP MainLoop                ; FE65
NMI:
    PHP                         ; FE68
    PHA                         ; FE69
    TXA                         ; FE6A
    PHA                         ; FE6B
    TYA                         ; FE6C
    PHA                         ; FE6D
    JSR JmpNMIFunPtr            ; FE6E
    LDA Addr8000Bank            ; FE71
    PHA                         ; FE73
    LDA #$05                    ; FE74
    STA Addr8000Bank            ; FE76
    JSR MapRom8000              ; FE78
    JSR UpdateSound             ; FE7B
    PLA                         ; FE7E
    STA Addr8000Bank            ; FE7F
    JSR MapRom8000              ; FE81
    PLA                         ; FE84
    TAY                         ; FE85
    PLA                         ; FE86
    TAX                         ; FE87
    PLA                         ; FE88
    PLP                         ; FE89
    RTI                         ; FE8A
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE8B
; data region $2BFE8E-$2BFE8E (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $FE8E
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE8F
    LDA #$00                    ; FE92
    STA NmiClearedBytes         ; FE94
    STA NmiClearedBytes+1       ; FE96
    STA NmiClearedBytes+2       ; FE98
    JSR RestartIrqTimer         ; FE9A
    LDA PPUCTRL_Shadow          ; FE9D
    AND #$7F                    ; FE9F
    STA PPUCTRL                 ; FEA1
    LDA PPUMASK_Shadow          ; FEA4
    AND #$E7                    ; FEA6
    STA PPUMASK                 ; FEA8
    LDA NMIFlag                 ; FEAB
    AND #$80                    ; FEAD
    BNE LFEE2                   ; FEAF
    LDA FrameCounter            ; FEB1
    CLC                         ; FEB3
    ADC #$01                    ; FEB4
    STA FrameCounter            ; FEB6
    LDA FrameCounterMid         ; FEB8
    ADC #$00                    ; FEBA
    STA FrameCounterMid         ; FEBC
    LDA FrameCounterHi          ; FEBE
    ADC #$00                    ; FEC0
    STA FrameCounterHi          ; FEC2
    JSR WriteChrBanks           ; FEC4
    JSR NmiVramBurst            ; FEC7
    JSR NmiVramBurstColumn      ; FECA
    JSR FlushVramQueue          ; FECD
    JSR UploadPalette           ; FED0
    LDA #$00                    ; FED3
    STA VT_DMACTRL              ; FED5
    LDA #$00                    ; FED8
    STA OAMADDR                 ; FEDA
    LDA #$02                    ; FEDD
    STA OAMDMA                  ; FEDF
LFEE2:
    LDA ScrollX                 ; FEE2
    STA PPUSCROLL               ; FEE4
    LDA ScrollY                 ; FEE7
    STA PPUSCROLL               ; FEE9
    LDA Reg4106_Shadow          ; FEEC
    STA VT_4106                 ; FEEE
    LDA Reg2010_Shadow          ; FEF1
    STA VT_GFXCTRL1             ; FEF3
    LDA Reg2018_Shadow          ; FEF6
    STA VT_CHR_VA18             ; FEF8
    LDA PPUCTRL_Shadow          ; FEFB
    ORA #$80                    ; FEFD
    STA PPUCTRL                 ; FEFF
    LDA PPUMASK_Shadow          ; FF02
    STA PPUMASK                 ; FF04
    RTS                         ; FF07
IRQ:
    PHP                         ; FF08
    PHA                         ; FF09
    TXA                         ; FF0A
    PHA                         ; FF0B
    TYA                         ; FF0C
    PHA                         ; FF0D
    JSR JmpIRQFunPtr            ; FF0E
    PLA                         ; FF11
    TAY                         ; FF12
    PLA                         ; FF13
    TAX                         ; FF14
    PLA                         ; FF15
    PLP                         ; FF16
    RTI                         ; FF17
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF18
    .byte $60
LFF1C:
    LDY #$0A                    ; FF1C
LFF1E:
    DEY                         ; FF1E
    BNE LFF1E                   ; FF1F
    LDA #$00                    ; FF21
    STA VT_TIMER_IRQOFF         ; FF23
    LDA IrqPpuAddrHi            ; FF26
    STA PPUADDR                 ; FF28
    LDA IrqPpuAddrLo            ; FF2B
    STA PPUADDR                 ; FF2D
    LDA IrqScrollX              ; FF30
    STA PPUSCROLL               ; FF32
    LDA IrqScrollY              ; FF35
    STA PPUSCROLL               ; FF37
    LDA IrqPPUCTRL              ; FF3A
    STA PPUCTRL                 ; FF3C
    LDA IrqPPUMASK              ; FF3F
    STA PPUMASK                 ; FF41
    RTS                         ; FF44
; data region $2BFF45-$2BFFF9 (other): $00 fill between the last routine (RTS at $FF44) and the NMI/reset/IRQ vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
LFFFC:
    .addr ProMain               ; FFFC
; data region $2BFFFE-$2BFFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
