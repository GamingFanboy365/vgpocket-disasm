; Ricochet -- bank $157, file $2AE000-$2AFFFF, CPU $E000-$FFFF
; code 6341 bytes, CPU data 37, graphics 0, untouched 5651
.segment "BANK_157"

; data region $2AE000-$2AE000 (unused): bank 157 $E000: bank number byte $07 (like $04-$06 at the start of banks 154-156), just before the sine table at $E001; no instruction operand reads $E000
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
; data region $2AE181-$2AE182 (unused): entry 192 ($0100) of the kernel's 256-word sine table at $E001 (the same bytes as Bounce's table at $E001, all other entries match identified copies), which no code in Ricochet reads (no absolute operand into $E001-$E528 in banks 154-157; the $01 $E0 at $94D4 is sound period data)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $2AE201-$2AE202 (unused): entry 0 ($0100) of the 256-word cosine table at $E201 that follows the sine table (the rest match identified copies); nothing in Ricochet refers to it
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
; data region $2AE401-$2AE501 (unused): arctangent table ($E401-$E501, 257 bytes rising from $00 to $20), the same bytes as Earth'sstarfighter's table at $8E28 that its GetAimAngle reads; no code in Ricochet reads it (no absolute operand into $E001-$E528 in banks 154-157; the $01 $E4 at $9A29 is sound stream data)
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
; data region $2AE502-$2AE528 (unused): five stack helpers on a byte stack at $0600 with its pointer in $0D ($E502 init, $E507 push, $E510 pop, $E518 push with Y, $E521 pop with Y), byte-identical to Bounce's $E502-$E528; no JSR/JMP operand, word or immediate pair for them in banks 154-157 (the $07 $E5 at $E92B is LDA $07 and the next opcode)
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
; PPU $3F00, $4034 = 1, $4014 = 4: DMA of the palette buffer $0400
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
; data region $2AE67B-$2AE68A (unused): three tiny state helpers that nothing calls ($E67B STA StateMinor, $E67E StateMinor = (StateMinor AND #$F0) + $10, $E688 INC StateMinor; RTS each), byte-identical to Bounce's $E67B-$E68A; no JSR/JMP operand, word or immediate pair for them in banks 154-157
    .byte $85,$2E,$60,$A5,$2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
MapRom8000:
    LDA Addr8000Bank            ; E68B
    STA VT_PRG_8000             ; E68D
    RTS                         ; E690
MapRomA000:
    LDA AddrA000Bank            ; E691
    STA VT_PRG_A000             ; E693
    RTS                         ; E696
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
; data region $2AE6B6-$2AE6B6 (unused): bank 157 $E6B6: first byte (JSR opcode) of the routine at $E6B6 (JSR $E6BA / RTS), a kernel wrapper around ReadPadsTwice ($E6BA); nothing reaches it: it follows the RTS at $E6B5, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 150-157 gives $E6B6; the read flag in the log is only the discarded read after the RTS at $E6B5; the bytes after it are noted at $E6B7
    .byte $20
; data region $2AE6B7-$2AE6B9 (unused): rest of $E6B6 (JSR ReadPadsTwice / RTS) that nothing calls; no JSR/JMP operand, word or immediate pair for it in banks 154-157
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
; NMI: if $87 bit 5 is set, pushes a buffered column to the PPU with +32 increment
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
    STA PPUDATA                 ; E7FA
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
; data region $2AE965-$2AE96E (unused): place values 10000, 1000, 100, 10, 1 (low bytes $E965, high bytes $E96A), read only by LDA $E965,Y / LDA $E96A,Y at $E94D/$E952 in the decimal conversion $E93D, which is library code that never runs (no caller)
    .byte $10,$E8,$64,$0A,$01
LE96A:
    .byte $27,$03,$00,$00,$00
; data region $2AE96F-$2AE984 (unused): routine at $E96F that nothing calls: adds $0E/$0F to the word $009C + 2 * $96 (Bounce's $E96F, the same bytes); decodes cleanly to RTS; no JSR/JMP operand, word or immediate pair for it in banks 154-157
    .byte $A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E,$99,$9C,$00,$B9,$9D,$00
    .byte $65,$0F,$99,$9D,$00,$60
RestartIrqTimer:
; if IRQEnable, writes PortC000Val ($1F) to $4101/$4102 (bytes undecoded here); then writes to $4103 + IRQEnable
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
; data region $2AE9D1-$2AE9D3 (unused): a JMP $F4A1 after the RTS at $E9D0 that nothing reaches: no branch, call or word for $E9D1
    .byte $4C,$A1,$F4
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
; data region $2AE9F5-$2AE9FE (unused): two tiny routines that nothing calls: $E9F5 LDA #$FE / STA $05CD / RTS (request $FE, stop sound) and $E9FA STA $05CD / RTS (sound request A); no JSR/JMP operand, word or immediate pair for them in banks 154-157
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
    LDA $04                     ; EA1F
    STA $00                     ; EA21
    LDA $05                     ; EA23
    STA $01                     ; EA25
    LDA $02                     ; EA27
    STA JumpTablePtr+1          ; EA29
    LDA $03                     ; EA2B
    STA JumpTarget+1            ; EA2D
    LDA $06                     ; EA2F
    STA JumpTarget              ; EA31
    LDA $07                     ; EA33
    STA BlockCountSave          ; EA35
    JSR QueueScreenBlock        ; EA37
    LDA $01                     ; EA3A
    STA $05                     ; EA3C
    LDA $00                     ; EA3E
    STA $04                     ; EA40
    LDA JumpTablePtr+1          ; EA42
    STA $02                     ; EA44
    LDA JumpTarget+1            ; EA46
    STA $03                     ; EA48
    LDA JumpTarget              ; EA4A
    STA $07                     ; EA4C
    LDA BlockCountSave          ; EA4E
    STA $06                     ; EA50
    JSR QueueScreenBlock_2      ; EA52
    RTS                         ; EA55
LoadStage:
    LDA #$00                    ; EA56
    STA MapScrollRequest        ; EA58
    LDA PPUCTRL_Shadow          ; EA5A
    AND #$7F                    ; EA5C
    STA PPUCTRL                 ; EA5E
    LDA PPUMASK_Shadow          ; EA61
    AND #$F7                    ; EA63
    AND #$EF                    ; EA65
    STA PPUMASK                 ; EA67
    JSR ClearPaletteBuffer      ; EA6A
    JSR WaitVBlankStart         ; EA6D
    JSR UploadPalette           ; EA70
    LDA Reg4106_Shadow          ; EA73
    STA VT_4106                 ; EA75
    LDA StageNumber             ; EA78
    ASL A                       ; EA7A
    TAY                         ; EA7B
    LDA LC001,Y                 ; EA7C
    STA $04                     ; EA7F
    LDA LC001+1,Y               ; EA81
    STA $05                     ; EA84
    BCC LEA92                   ; EA86
    LDA LC101,Y                 ; EA88
    STA $04                     ; EA8B
    LDA LC102,Y                 ; EA8D
    STA $05                     ; EA90
LEA92:
    LDY #$00                    ; EA92
    LDA ($04),Y                 ; EA94
    STA StageLayout             ; EA96
    INY                         ; EA98
    LDA ($04),Y                 ; EA99
    STA StageGfxBits            ; EA9B
    INY                         ; EA9D
    LDA ($04),Y                 ; EA9E
    STA StageRecordByte2        ; EAA0
    INY                         ; EAA2
    LDA ($04),Y                 ; EAA3
    STA StageRecordByte3        ; EAA5
    INY                         ; EAA7
    LDA ($04),Y                 ; EAA8
    STA StageChrBank0           ; EAAA
    INY                         ; EAAC
    LDA ($04),Y                 ; EAAD
    STA StageChrBank1           ; EAAF
    INY                         ; EAB1
    LDA ($04),Y                 ; EAB2
    STA StageChrHiBits          ; EAB4
    INY                         ; EAB6
    LDA ($04),Y                 ; EAB7
    STA StageRecordByte7        ; EAB9
    INY                         ; EABB
    LDA ($04),Y                 ; EABC
    STA StageFirstScreen        ; EABE
    INY                         ; EAC0
    LDA ($04),Y                 ; EAC1
    STA StageFirstScreen+1      ; EAC3
    INY                         ; EAC5
    LDA ($04),Y                 ; EAC6
    STA StagePalettePtr         ; EAC8
    INY                         ; EACA
    LDA ($04),Y                 ; EACB
    STA StagePalettePtr+1       ; EACD
    LDA Reg2010_Shadow          ; EACF
    AND #$6D                    ; EAD1
    ORA #$04                    ; EAD3
    ORA StageGfxBits            ; EAD5
    STA Reg2010_Shadow          ; EAD7
    STA VT_GFXCTRL1             ; EAD9
    LDA Reg2010_Shadow          ; EADC
    AND #$10                    ; EADE
    BEQ LEAF8                   ; EAE0
    LDA LaunchChrBase           ; EAE2
    CLC                         ; EAE4
    ADC #$00                    ; EAE5
    ASL A                       ; EAE7
    CLC                         ; EAE8
    ADC StageChrBank0           ; EAE9
    STA StageChrBank0           ; EAEB
    LDA LaunchChrBase           ; EAED
    CLC                         ; EAEF
    ADC #$00                    ; EAF0
    ASL A                       ; EAF2
    CLC                         ; EAF3
    ADC StageChrBank1           ; EAF4
    STA StageChrBank1           ; EAF6
LEAF8:
    LDA Reg2010_Shadow          ; EAF8
    AND #$10                    ; EAFA
    BNE LEB1A                   ; EAFC
    LDA LaunchChrBase           ; EAFE
    CLC                         ; EB00
    ADC #$00                    ; EB01
    ASL A                       ; EB03
    ASL A                       ; EB04
    ASL A                       ; EB05
    ASL A                       ; EB06
    CLC                         ; EB07
    ADC StageChrBank0           ; EB08
    STA StageChrBank0           ; EB0A
    LDA LaunchChrBase           ; EB0C
    CLC                         ; EB0E
    ADC #$00                    ; EB0F
    ASL A                       ; EB11
    ASL A                       ; EB12
    ASL A                       ; EB13
    ASL A                       ; EB14
    CLC                         ; EB15
    ADC StageChrBank1           ; EB16
    STA StageChrBank1           ; EB18
LEB1A:
    LDA StageChrBank0           ; EB1A
    STA ChrBank0000             ; EB1C
    LDA StageChrBank1           ; EB1E
    STA ChrBank0800             ; EB20
    JSR WriteChrBanks           ; EB22
    LDA Reg2018_Shadow          ; EB25
    AND #$F7                    ; EB27
    ORA StageChrHiBits          ; EB29
    STA Reg2018_Shadow          ; EB2B
    STA VT_CHR_VA18             ; EB2D
    JSR DrawStageNametables     ; EB30
    LDA StagePalettePtr         ; EB33
    STA $04                     ; EB35
    LDA StagePalettePtr+1       ; EB37
    STA $05                     ; EB39
    LDY #$00                    ; EB3B
    LDX #$00                    ; EB3D
LEB3F:
    LDA ($04),Y                 ; EB3F
    STA PaletteBuffer,X         ; EB41
    INY                         ; EB44
    LDA ($04),Y                 ; EB45
    STA PaletteBytes+128,X      ; EB47
    INY                         ; EB4A
    INX                         ; EB4B
    CPX #$10                    ; EB4C
    BNE LEB3F                   ; EB4E
    LDX #$00                    ; EB50
LEB52:
    LDA ($04),Y                 ; EB52
    STA PaletteBytes+32,X       ; EB54
    INY                         ; EB57
    LDA ($04),Y                 ; EB58
    STA PaletteBytes+160,X      ; EB5A
    INY                         ; EB5D
    INX                         ; EB5E
    CPX #$10                    ; EB5F
    BNE LEB52                   ; EB61
    LDX #$00                    ; EB63
LEB65:
    LDA ($04),Y                 ; EB65
    STA PaletteBytes+64,X       ; EB67
    INY                         ; EB6A
    LDA ($04),Y                 ; EB6B
    STA PaletteBytes+192,X      ; EB6D
    INY                         ; EB70
    INX                         ; EB71
    CPX #$10                    ; EB72
    BNE LEB65                   ; EB74
    LDX #$00                    ; EB76
LEB78:
    LDA ($04),Y                 ; EB78
    STA PaletteBytes+96,X       ; EB7A
    INY                         ; EB7D
    LDA ($04),Y                 ; EB7E
    STA PaletteBytes+224,X      ; EB80
    INY                         ; EB83
    INX                         ; EB84
    CPX #$10                    ; EB85
    BNE LEB78                   ; EB87
    LDA PaletteBuffer           ; EB89
    STA PaletteBytes+8          ; EB8C
    STA PaletteBytes+16         ; EB8F
    STA PaletteBytes+24         ; EB92
    LDA StageStartNametable     ; EB95
    AND #$03                    ; EB97
    STA $0F                     ; EB99
    LDA PPUCTRL_Shadow          ; EB9B
    AND #$FC                    ; EB9D
    ORA $0F                     ; EB9F
    STA PPUCTRL_Shadow          ; EBA1
    LDA StageStartScrollY       ; EBA3
    AND #$0F                    ; EBA5
    ASL A                       ; EBA7
    ASL A                       ; EBA8
    ASL A                       ; EBA9
    ASL A                       ; EBAA
    STA ScrollY                 ; EBAB
    LDA StageStartScrollX       ; EBAD
    AND #$0F                    ; EBAF
    ASL A                       ; EBB1
    ASL A                       ; EBB2
    ASL A                       ; EBB3
    ASL A                       ; EBB4
    STA ScrollX                 ; EBB5
    LDA StageStartScrollY       ; EBB7
    AND #$10                    ; EBB9
    LSR A                       ; EBBB
    LSR A                       ; EBBC
    LSR A                       ; EBBD
    STA $0F                     ; EBBE
    LDA StageStartScrollX       ; EBC0
    AND #$10                    ; EBC2
    LSR A                       ; EBC4
    LSR A                       ; EBC5
    LSR A                       ; EBC6
    LSR A                       ; EBC7
    ORA $0F                     ; EBC8
    CLC                         ; EBCA
    ADC #$00                    ; EBCB
    AND #$03                    ; EBCD
    STA $0F                     ; EBCF
    LDA PPUCTRL_Shadow          ; EBD1
    AND #$FC                    ; EBD3
    ORA $0F                     ; EBD5
    STA PPUCTRL_Shadow          ; EBD7
    JSR WaitVBlankStart         ; EBD9
    JSR UploadPalette           ; EBDC
    LDA ScrollX                 ; EBDF
    STA PPUSCROLL               ; EBE1
    LDA ScrollY                 ; EBE4
    STA PPUSCROLL               ; EBE6
    LDA Reg2010_Shadow          ; EBE9
    STA VT_GFXCTRL1             ; EBEB
    LDA PPUCTRL_Shadow          ; EBEE
    STA PPUCTRL                 ; EBF0
    LDA PPUMASK_Shadow          ; EBF3
    STA PPUMASK                 ; EBF5
    RTS                         ; EBF8
DrawStageNametables:
    LDA StageLayout             ; EBF9
    AND #$03                    ; EBFB
    JSR JumpTableA              ; EBFD
    .word DrawNametablesLayout0 ; EC00
    .word DrawNametablesLayout1 ; EC02
    .word DrawNametablesLayout2 ; EC04
    .word DrawNametablesLayout3 ; EC06
DrawNametablesLayout0:
    LDA #$00                    ; EC08
    STA ScreenOffset            ; EC0A
    LDA #$00                    ; EC0C
    STA $00                     ; EC0E
    LDA #$20                    ; EC10
    STA $01                     ; EC12
    JSR DrawNametable           ; EC14
    RTS                         ; EC17
DrawNametablesLayout1:
    LDA #$00                    ; EC18
    STA ScreenOffset            ; EC1A
    LDA #$00                    ; EC1C
    STA $00                     ; EC1E
    LDA #$20                    ; EC20
    STA $01                     ; EC22
    JSR DrawNametable           ; EC24
    LDA #$01                    ; EC27
    STA ScreenOffset            ; EC29
    LDA #$00                    ; EC2B
    STA $00                     ; EC2D
    LDA #$2C                    ; EC2F
    STA $01                     ; EC31
    JSR DrawNametable           ; EC33
    RTS                         ; EC36
DrawNametablesLayout2:
    LDA #$00                    ; EC37
    STA ScreenOffset            ; EC39
    LDA #$00                    ; EC3B
    STA $00                     ; EC3D
    LDA #$20                    ; EC3F
    STA $01                     ; EC41
    JSR DrawNametable           ; EC43
    LDA #$01                    ; EC46
    STA ScreenOffset            ; EC48
    LDA #$00                    ; EC4A
    STA $00                     ; EC4C
    LDA #$2C                    ; EC4E
    STA $01                     ; EC50
    JSR DrawNametable           ; EC52
    RTS                         ; EC55
DrawNametablesLayout3:
    LDA #$00                    ; EC56
    STA ScreenOffset            ; EC58
    LDA #$00                    ; EC5A
    STA $00                     ; EC5C
    LDA #$20                    ; EC5E
    STA $01                     ; EC60
    JSR DrawNametable           ; EC62
    RTS                         ; EC65
DrawNametable:
    LDA StageFirstScreen        ; EC66
    CLC                         ; EC68
    ADC ScreenOffset            ; EC69
    STA $06                     ; EC6B
    LDA StageFirstScreen+1      ; EC6D
    ADC #$00                    ; EC6F
    STA $07                     ; EC71
    LSR $06                     ; EC73
    ROR $07                     ; EC75
    LSR $06                     ; EC77
    ROR $07                     ; EC79
    LSR $06                     ; EC7B
    ROR $07                     ; EC7D
    LDA #$03                    ; EC7F
    CLC                         ; EC81
    ADC $06                     ; EC82
    STA $02                     ; EC84
    LDA #$00                    ; EC86
    CLC                         ; EC88
    ADC $07                     ; EC89
    STA $03                     ; EC8B
    LDA $02                     ; EC8D
    STA Addr8000Bank            ; EC8F
    JSR MapRom8000              ; EC91
    LDA StageFirstScreen        ; EC94
    CLC                         ; EC96
    ADC ScreenOffset            ; EC97
    AND #$07                    ; EC99
    STA $07                     ; EC9B
    LDA StageFirstScreen+1      ; EC9D
    ADC #$00                    ; EC9F
    STA $06                     ; ECA1
    ASL $07                     ; ECA3
    ASL $07                     ; ECA5
    LDA $07                     ; ECA7
    CLC                         ; ECA9
    ADC #$80                    ; ECAA
    STA $05                     ; ECAC
    LDA $06                     ; ECAE
    STA $04                     ; ECB0
    LDA $01                     ; ECB2
    STA PPUADDR                 ; ECB4
    LDA $00                     ; ECB7
    STA PPUADDR                 ; ECB9
    LDA #$00                    ; ECBC
    STA $06                     ; ECBE
    LDA #$04                    ; ECC0
    STA $07                     ; ECC2
    LDY #$00                    ; ECC4
LECC6:
    LDA ($04),Y                 ; ECC6
    STA PPUDATA                 ; ECC8
    LDA $04                     ; ECCB
    CLC                         ; ECCD
    ADC #$01                    ; ECCE
    STA $04                     ; ECD0
    LDA $05                     ; ECD2
    ADC #$00                    ; ECD4
    STA $05                     ; ECD6
    LDA $06                     ; ECD8
    SEC                         ; ECDA
    SBC #$01                    ; ECDB
    STA $06                     ; ECDD
    LDA $07                     ; ECDF
    SBC #$00                    ; ECE1
    STA $07                     ; ECE3
    LDA $06                     ; ECE5
    ORA $07                     ; ECE7
    BNE LECC6                   ; ECE9
    LDA $04                     ; ECEB
    SEC                         ; ECED
    SBC #$40                    ; ECEE
    STA $04                     ; ECF0
    LDA $05                     ; ECF2
    SBC #$00                    ; ECF4
    STA $05                     ; ECF6
    LDA $01                     ; ECF8
    AND #$04                    ; ECFA
    STA $00                     ; ECFC
    LDA $01                     ; ECFE
    AND #$08                    ; ED00
    LSR A                       ; ED02
    ORA $00                     ; ED03
    ASL A                       ; ED05
    ASL A                       ; ED06
    ASL A                       ; ED07
    ASL A                       ; ED08
    TAX                         ; ED09
    LDY #$00                    ; ED0A
LED0C:
    LDA ($04),Y                 ; ED0C
    STA AttrTableCopy,X         ; ED0E
    INX                         ; ED11
    INY                         ; ED12
    CPY #$40                    ; ED13
    BNE LED0C                   ; ED15
    RTS                         ; ED17
QueueScreenBlock:
    TYA                         ; ED18
    PHA                         ; ED19
    TXA                         ; ED1A
    PHA                         ; ED1B
    LDA Addr8000Bank            ; ED1C
    PHA                         ; ED1E
    LDA $05                     ; ED1F
    LSR A                       ; ED21
    LSR A                       ; ED22
    CLC                         ; ED23
    ADC StageFirstScreen        ; ED24
    LSR A                       ; ED26
    LSR A                       ; ED27
    LSR A                       ; ED28
    CLC                         ; ED29
    ADC #$03                    ; ED2A
    STA Addr8000Bank            ; ED2C
    JSR MapRom8000              ; ED2E
    LDA $05                     ; ED31
    AND #$03                    ; ED33
    STA $01                     ; ED35
    LDA $05                     ; ED37
    LSR A                       ; ED39
    LSR A                       ; ED3A
    CLC                         ; ED3B
    ADC StageFirstScreen        ; ED3C
    AND #$07                    ; ED3E
    ASL A                       ; ED40
    ASL A                       ; ED41
    CLC                         ; ED42
    ADC $01                     ; ED43
    CLC                         ; ED45
    ADC #$80                    ; ED46
    STA $05                     ; ED48
    LDA $03                     ; ED4A
    CLC                         ; ED4C
    AND #$0F                    ; ED4D
    ADC #$20                    ; ED4F
    STA $03                     ; ED51
    LDX #$00                    ; ED53
LED55:
    LDY #$00                    ; ED55
    TXA                         ; ED57
    PHA                         ; ED58
    LDX VramQueueWrite          ; ED59
    LDA $03                     ; ED5B
    STA VramQueue,X             ; ED5D
    INX                         ; ED60
    LDA $02                     ; ED61
    STA VramQueue,X             ; ED63
    INX                         ; ED66
    LDA $06                     ; ED67
    SEC                         ; ED69
    SBC #$01                    ; ED6A
    ORA #$40                    ; ED6C
    STA VramQueue,X             ; ED6E
    INX                         ; ED71
LED72:
    LDA ($04),Y                 ; ED72
    STA VramQueue,X             ; ED74
    INX                         ; ED77
    INY                         ; ED78
    CPY $06                     ; ED79
    BNE LED72                   ; ED7B
    STX VramQueueWrite          ; ED7D
    PLA                         ; ED7F
    TAX                         ; ED80
    LDA $04                     ; ED81
    CLC                         ; ED83
    ADC #$20                    ; ED84
    STA $04                     ; ED86
    LDA $05                     ; ED88
    ADC #$00                    ; ED8A
    STA $05                     ; ED8C
    LDA $02                     ; ED8E
    CLC                         ; ED90
    ADC #$20                    ; ED91
    STA $02                     ; ED93
    LDA $03                     ; ED95
    ADC #$00                    ; ED97
    STA $03                     ; ED99
    INX                         ; ED9B
    CPX $07                     ; ED9C
    BNE LED55                   ; ED9E
    PLA                         ; EDA0
    STA Addr8000Bank            ; EDA1
    JSR MapRom8000              ; EDA3
    PLA                         ; EDA6
    TAX                         ; EDA7
    PLA                         ; EDA8
    TAY                         ; EDA9
    RTS                         ; EDAA
QueueScreenBlock_2:
    TYA                         ; EDAB
    PHA                         ; EDAC
    TXA                         ; EDAD
    PHA                         ; EDAE
    LDA Addr8000Bank            ; EDAF
    PHA                         ; EDB1
    LDA $05                     ; EDB2
    LSR A                       ; EDB4
    LSR A                       ; EDB5
    CLC                         ; EDB6
    ADC StageFirstScreen        ; EDB7
    LSR A                       ; EDB9
    LSR A                       ; EDBA
    LSR A                       ; EDBB
    CLC                         ; EDBC
    ADC #$03                    ; EDBD
    STA Addr8000Bank            ; EDBF
    JSR MapRom8000              ; EDC1
    LDX #$00                    ; EDC4
CopyScreenAttributeRow:
    LDY #$00                    ; EDC6
CopyScreenAttribute:
    TYA                         ; EDC8
    PHA                         ; EDC9
    STA ScreenOffset            ; EDCA
    CLC                         ; EDCC
    ADC $04                     ; EDCD
    STA $00                     ; EDCF
    LDA $05                     ; EDD1
    ADC #$00                    ; EDD3
    AND #$03                    ; EDD5
    STA $01                     ; EDD7
    LSR $01                     ; EDD9
    ROR $00                     ; EDDB
    LSR $01                     ; EDDD
    ROR $00                     ; EDDF
    LSR $01                     ; EDE1
    ROR $00                     ; EDE3
    LSR $01                     ; EDE5
    ROR $00                     ; EDE7
    LSR $01                     ; EDE9
    ROR $00                     ; EDEB
    LSR $01                     ; EDED
    ROR $00                     ; EDEF
    LSR $01                     ; EDF1
    ROR $00                     ; EDF3
    ASL $00                     ; EDF5
    ASL $00                     ; EDF7
    ASL $00                     ; EDF9
    LDA $04                     ; EDFB
    CLC                         ; EDFD
    ADC ScreenOffset            ; EDFE
    AND #$1F                    ; EE00
    LSR A                       ; EE02
    LSR A                       ; EE03
    CLC                         ; EE04
    ADC $00                     ; EE05
    CLC                         ; EE07
    ADC #$C0                    ; EE08
    STA $00                     ; EE0A
    LDA #$03                    ; EE0C
    STA $01                     ; EE0E
    LDA $05                     ; EE10
    LSR A                       ; EE12
    LSR A                       ; EE13
    CLC                         ; EE14
    ADC StageFirstScreen        ; EE15
    AND #$07                    ; EE17
    ASL A                       ; EE19
    ASL A                       ; EE1A
    CLC                         ; EE1B
    ADC $01                     ; EE1C
    CLC                         ; EE1E
    ADC #$80                    ; EE1F
    STA $01                     ; EE21
    LDY #$00                    ; EE23
    LDA ($00),Y                 ; EE25
    STA $0E                     ; EE27
    LDA $04                     ; EE29
    CLC                         ; EE2B
    ADC ScreenOffset            ; EE2C
    AND #$40                    ; EE2E
    LSR A                       ; EE30
    LSR A                       ; EE31
    LSR A                       ; EE32
    LSR A                       ; EE33
    LSR A                       ; EE34
    STA $0F                     ; EE35
    LDA $04                     ; EE37
    CLC                         ; EE39
    ADC ScreenOffset            ; EE3A
    AND #$02                    ; EE3C
    LSR A                       ; EE3E
    CLC                         ; EE3F
    ADC $0F                     ; EE40
    TAY                         ; EE42
    LDA $0E                     ; EE43
    AND LEF3D,Y                 ; EE45
CopyScreenAttributeShift:
    CPY #$00                    ; EE48
    BEQ LEE52                   ; EE4A
    LSR A                       ; EE4C
    LSR A                       ; EE4D
    DEY                         ; EE4E
    JMP CopyScreenAttributeShift; EE4F
LEE52:
    STA $0F                     ; EE52
    PLA                         ; EE54
    TAY                         ; EE55
    CLC                         ; EE56
    ADC $02                     ; EE57
    STA $00                     ; EE59
    LDA $03                     ; EE5B
    ADC #$00                    ; EE5D
    AND #$03                    ; EE5F
    STA $01                     ; EE61
    TXA                         ; EE63
    PHA                         ; EE64
    TYA                         ; EE65
    PHA                         ; EE66
    LSR $01                     ; EE67
    ROR $00                     ; EE69
    LSR $01                     ; EE6B
    ROR $00                     ; EE6D
    LSR $01                     ; EE6F
    ROR $00                     ; EE71
    LSR $01                     ; EE73
    ROR $00                     ; EE75
    LSR $01                     ; EE77
    ROR $00                     ; EE79
    LSR $01                     ; EE7B
    ROR $00                     ; EE7D
    LSR $01                     ; EE7F
    ROR $00                     ; EE81
    ASL $00                     ; EE83
    ASL $00                     ; EE85
    ASL $00                     ; EE87
    LDA $02                     ; EE89
    CLC                         ; EE8B
    ADC ScreenOffset            ; EE8C
    AND #$1F                    ; EE8E
    LSR A                       ; EE90
    LSR A                       ; EE91
    CLC                         ; EE92
    ADC $00                     ; EE93
    STA $00                     ; EE95
    LDA $03                     ; EE97
    AND #$04                    ; EE99
    ASL A                       ; EE9B
    ASL A                       ; EE9C
    ASL A                       ; EE9D
    ASL A                       ; EE9E
    CLC                         ; EE9F
    ADC $00                     ; EEA0
    TAX                         ; EEA2
    LDA $03                     ; EEA3
    AND #$FC                    ; EEA5
    CLC                         ; EEA7
    ADC #$03                    ; EEA8
    CLC                         ; EEAA
    ADC #$20                    ; EEAB
    STA $01                     ; EEAD
    LDA $00                     ; EEAF
    CLC                         ; EEB1
    ADC #$C0                    ; EEB2
    STA $00                     ; EEB4
    LDA $02                     ; EEB6
    CLC                         ; EEB8
    ADC ScreenOffset            ; EEB9
    AND #$40                    ; EEBB
    LSR A                       ; EEBD
    LSR A                       ; EEBE
    LSR A                       ; EEBF
    LSR A                       ; EEC0
    LSR A                       ; EEC1
    STA $0E                     ; EEC2
    LDA $02                     ; EEC4
    CLC                         ; EEC6
    ADC ScreenOffset            ; EEC7
    AND #$02                    ; EEC9
    LSR A                       ; EECB
    CLC                         ; EECC
    ADC $0E                     ; EECD
    ASL A                       ; EECF
    ASL A                       ; EED0
    CLC                         ; EED1
    ADC $0F                     ; EED2
    TAY                         ; EED4
    LDA AttrTableCopy,X         ; EED5
    AND LEF51,Y                 ; EED8
    ORA LEF41,Y                 ; EEDB
    STA AttrTableCopy,X         ; EEDE
    LDA AttrTableCopy,X         ; EEE1
    STA $0E                     ; EEE4
    LDX VramQueueWrite          ; EEE6
    LDA $01                     ; EEE8
    STA VramQueue,X             ; EEEA
    INX                         ; EEED
    LDA $00                     ; EEEE
    STA VramQueue,X             ; EEF0
    INX                         ; EEF3
    LDA #$40                    ; EEF4
    STA VramQueue,X             ; EEF6
    INX                         ; EEF9
    LDA $0E                     ; EEFA
    STA VramQueue,X             ; EEFC
    INX                         ; EEFF
    STX VramQueueWrite          ; EF00
    PLA                         ; EF02
    TAY                         ; EF03
    PLA                         ; EF04
    TAX                         ; EF05
    INY                         ; EF06
    INY                         ; EF07
    CPY $06                     ; EF08
    BEQ LEF0F                   ; EF0A
    JMP CopyScreenAttribute     ; EF0C
LEF0F:
    LDA $04                     ; EF0F
    CLC                         ; EF11
    ADC #$40                    ; EF12
    STA $04                     ; EF14
    LDA $05                     ; EF16
    ADC #$00                    ; EF18
    STA $05                     ; EF1A
    LDA $02                     ; EF1C
    CLC                         ; EF1E
    ADC #$40                    ; EF1F
    STA $02                     ; EF21
    LDA $03                     ; EF23
    ADC #$00                    ; EF25
    STA $03                     ; EF27
    INX                         ; EF29
    INX                         ; EF2A
    CPX $07                     ; EF2B
    BEQ LEF32                   ; EF2D
    JMP CopyScreenAttributeRow  ; EF2F
LEF32:
    PLA                         ; EF32
    STA Addr8000Bank            ; EF33
    JSR MapRom8000              ; EF35
    PLA                         ; EF38
    TAX                         ; EF39
    PLA                         ; EF3A
    TAY                         ; EF3B
    RTS                         ; EF3C
LEF3D:
; data region $2AEF3D-$2AEF3D (table): bank 157 $EF3D: entry 0 ($03) of the 4-byte attribute mask table at $EF3D ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EF3D,Y at $EE45 in the attribute part of the kernel's screen block routine $EDAB-$EF3C with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EE2E, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EE3C): Y = 0 is the top-left quadrant; the routine runs in this game (JSR $EDAB at 155:$AA2C is executed in the recordings, and entries 1-3 at $EF3E have real read flags), so this entry is read by the same instruction whenever a copied cell is a top-left quadrant; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $EF3C sets it too
    .byte $03,$0C,$30,$C0
LEF41:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEF51:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; EF61
    AND #$7F                    ; EF63
    STA PPUCTRL                 ; EF65
    LDA PPUMASK_Shadow          ; EF68
    AND #$F7                    ; EF6A
    AND #$EF                    ; EF6C
    STA PPUMASK                 ; EF6E
    JSR ClearPaletteBuffer      ; EF71
    JSR WaitVBlankStart         ; EF74
    JSR UploadPalette           ; EF77
    LDA Reg4106_Shadow          ; EF7A
    STA VT_4106                 ; EF7C
    LDA MapNumber               ; EF7F
    ASL A                       ; EF81
    TAY                         ; EF82
    LDA LC11D,Y                 ; EF83
    STA $04                     ; EF86
    LDA LC11D+1,Y               ; EF88
    STA $05                     ; EF8B
    BCC LEF99                   ; EF8D
    LDA LC21D,Y                 ; EF8F
    STA $04                     ; EF92
    LDA LC21E,Y                 ; EF94
    STA $05                     ; EF97
LEF99:
    LDY #$00                    ; EF99
    LDA ($04),Y                 ; EF9B
    STA MapBank                 ; EF9D
    INY                         ; EF9F
    LDA ($04),Y                 ; EFA0
    STA MapGfxBits              ; EFA2
    INY                         ; EFA4
    LDA ($04),Y                 ; EFA5
    STA $00                     ; EFA7
    INY                         ; EFA9
    LDA ($04),Y                 ; EFAA
    STA $01                     ; EFAC
    LDA MapBank                 ; EFAE
    STA Addr8000Bank            ; EFB0
    JSR MapRom8000              ; EFB2
    LDY #$00                    ; EFB5
    LDA ($00),Y                 ; EFB7
    STA MapHeight               ; EFB9
    INY                         ; EFBB
    LDA ($00),Y                 ; EFBC
    STA MapWidth                ; EFBE
    INY                         ; EFC0
    LDA ($00),Y                 ; EFC1
    STA MapBottomLimit          ; EFC3
    INY                         ; EFC5
    LDA ($00),Y                 ; EFC6
    STA MapBottomLimit+1        ; EFC8
    INY                         ; EFCA
    LDA ($00),Y                 ; EFCB
    STA MapRightLimit           ; EFCD
    INY                         ; EFCF
    LDA ($00),Y                 ; EFD0
    STA MapRightLimit+1         ; EFD2
    INY                         ; EFD4
    LDA ($00),Y                 ; EFD5
    STA MapChrBank0             ; EFD7
    INY                         ; EFD9
    LDA ($00),Y                 ; EFDA
    STA MapChrBank1             ; EFDC
    INY                         ; EFDE
    LDA ($00),Y                 ; EFDF
    STA MapChrHiBits            ; EFE1
    INY                         ; EFE3
    LDA ($00),Y                 ; EFE4
    STA MapHeaderByte           ; EFE6
    INY                         ; EFE8
    LDA ($00),Y                 ; EFE9
    STA MapScreenTable          ; EFEB
    INY                         ; EFED
    LDA ($00),Y                 ; EFEE
    STA MapScreenTable+1        ; EFF0
    INY                         ; EFF2
    LDA ($00),Y                 ; EFF3
    STA MapMetatileTable        ; EFF5
    INY                         ; EFF7
    LDA ($00),Y                 ; EFF8
    STA MapMetatileTable+1      ; EFFA
    INY                         ; EFFC
    LDA ($00),Y                 ; EFFD
    STA MapPalettePtr           ; EFFF
    INY                         ; F001
    LDA ($00),Y                 ; F002
    STA MapPalettePtr+1         ; F004
    INY                         ; F006
    LDA ($00),Y                 ; F007
    STA MapScreenInfoTable      ; F009
    INY                         ; F00B
    LDA ($00),Y                 ; F00C
    STA MapScreenInfoTable+1    ; F00E
    INY                         ; F010
    LDA ($00),Y                 ; F011
    STA MapHeaderWord78         ; F013
    INY                         ; F015
    LDA ($00),Y                 ; F016
    STA MapHeaderWord78+1       ; F018
    INY                         ; F01A
    LDA ($00),Y                 ; F01B
    STA MapHeaderWord7C         ; F01D
    INY                         ; F01F
    LDA ($00),Y                 ; F020
    STA MapHeaderWord7C+1       ; F022
    LDA #$00                    ; F024
    STA ScrollY                 ; F026
    STA ScrollX                 ; F028
    STA CamTileRow              ; F02A
    STA CamTileCol              ; F02C
    LDA #$00                    ; F02E
    STA MapClearedWord          ; F030
    STA MapClearedWord+1        ; F032
    STA MapScrollRequest        ; F034
    LDA Reg2010_Shadow          ; F036
    AND #$6D                    ; F038
    ORA #$04                    ; F03A
    ORA MapGfxBits              ; F03C
    STA Reg2010_Shadow          ; F03E
    STA VT_GFXCTRL1             ; F040
    LDA Reg2010_Shadow          ; F043
    AND #$10                    ; F045
    BEQ LF05F                   ; F047
    LDA LaunchChrBase           ; F049
    CLC                         ; F04B
    ADC #$00                    ; F04C
    ASL A                       ; F04E
    CLC                         ; F04F
    ADC MapChrBank0             ; F050
    STA MapChrBank0             ; F052
    LDA LaunchChrBase           ; F054
    CLC                         ; F056
    ADC #$00                    ; F057
    ASL A                       ; F059
    CLC                         ; F05A
    ADC MapChrBank1             ; F05B
    STA MapChrBank1             ; F05D
LF05F:
    LDA Reg2010_Shadow          ; F05F
    AND #$10                    ; F061
    BNE LF081                   ; F063
    LDA LaunchChrBase           ; F065
    CLC                         ; F067
    ADC #$00                    ; F068
    ASL A                       ; F06A
    ASL A                       ; F06B
    ASL A                       ; F06C
    ASL A                       ; F06D
    CLC                         ; F06E
    ADC MapChrBank0             ; F06F
    STA MapChrBank0             ; F071
    LDA LaunchChrBase           ; F073
    CLC                         ; F075
    ADC #$00                    ; F076
    ASL A                       ; F078
    ASL A                       ; F079
    ASL A                       ; F07A
    ASL A                       ; F07B
    CLC                         ; F07C
    ADC MapChrBank1             ; F07D
    STA MapChrBank1             ; F07F
LF081:
    LDA MapChrBank0             ; F081
    STA ChrBank0000             ; F083
    LDA MapChrBank1             ; F085
    STA ChrBank0800             ; F087
    JSR WriteChrBanks           ; F089
    LDA Reg2018_Shadow          ; F08C
    AND #$F7                    ; F08E
    ORA MapChrHiBits            ; F090
    STA Reg2018_Shadow          ; F092
    STA VT_CHR_VA18             ; F094
    JSR DrawMapScreen           ; F097
    LDA CamScreenRow            ; F09A
    STA MapScreenRow            ; F09C
    LDA CamScreenCol            ; F09E
    STA MapScreenCol            ; F0A0
    LDA CamMetaRow              ; F0A2
    STA MapMetaRow              ; F0A4
    LDA CamMetaCol              ; F0A6
    STA MapMetaCol              ; F0A8
    LDA CamTileRow              ; F0AA
    STA MapTileRow              ; F0AC
    LDA CamTileCol              ; F0AE
    STA MapTileCol              ; F0B0
    JSR GetMapScreenInfo        ; F0B2
    STA MapScrollFlags          ; F0B5
    LDA MapPalettePtr           ; F0B7
    STA $04                     ; F0B9
    LDA MapPalettePtr+1         ; F0BB
    STA $05                     ; F0BD
    LDY #$00                    ; F0BF
    LDX #$00                    ; F0C1
LF0C3:
    LDA ($04),Y                 ; F0C3
    STA PaletteBuffer,X         ; F0C5
    INY                         ; F0C8
    LDA ($04),Y                 ; F0C9
    STA PaletteBytes+128,X      ; F0CB
    INY                         ; F0CE
    INX                         ; F0CF
    CPX #$10                    ; F0D0
    BNE LF0C3                   ; F0D2
    LDX #$00                    ; F0D4
LF0D6:
    LDA ($04),Y                 ; F0D6
    STA PaletteBytes+32,X       ; F0D8
    INY                         ; F0DB
    LDA ($04),Y                 ; F0DC
    STA PaletteBytes+160,X      ; F0DE
    INY                         ; F0E1
    INX                         ; F0E2
    CPX #$10                    ; F0E3
    BNE LF0D6                   ; F0E5
    LDX #$00                    ; F0E7
LF0E9:
    LDA ($04),Y                 ; F0E9
    STA PaletteBytes+64,X       ; F0EB
    INY                         ; F0EE
    LDA ($04),Y                 ; F0EF
    STA PaletteBytes+192,X      ; F0F1
    INY                         ; F0F4
    INX                         ; F0F5
    CPX #$10                    ; F0F6
    BNE LF0E9                   ; F0F8
    LDX #$00                    ; F0FA
LF0FC:
    LDA ($04),Y                 ; F0FC
    STA PaletteBytes+96,X       ; F0FE
    INY                         ; F101
    LDA ($04),Y                 ; F102
    STA PaletteBytes+224,X      ; F104
    INY                         ; F107
    INX                         ; F108
    CPX #$10                    ; F109
    BNE LF0FC                   ; F10B
    LDA PaletteBuffer           ; F10D
    STA PaletteBytes+8          ; F110
    STA PaletteBytes+16         ; F113
    STA PaletteBytes+24         ; F116
    JSR WaitVBlankStart         ; F119
    JSR UploadPalette           ; F11C
    LDA ScrollX                 ; F11F
    STA PPUSCROLL               ; F121
    LDA ScrollY                 ; F124
    STA PPUSCROLL               ; F126
    LDA Reg2010_Shadow          ; F129
    STA VT_GFXCTRL1             ; F12B
    LDA PPUCTRL_Shadow          ; F12E
    STA PPUCTRL                 ; F130
    LDA PPUMASK_Shadow          ; F133
    STA PPUMASK                 ; F135
    RTS                         ; F138
; data region $2AF139-$2AF146 (unused): bank 157 $F139-$F146: the first 14 bytes of the kernel map routine at $F139, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $F147-$F180 (PHA, column position, JSR $F1CA, wait for the frame, next row, BNE $F147 at $F17F) and RTS at $F181; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 150-157 gives $F139 (not counted: the byte pair at 152:$8697: pattern data in a graphics bank), and the loop at $F147 is entered only by its own BNE; no recording runs it (the loop is decoded statically)
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LF147:
    PHA                         ; F147
    LDA CamScreenCol            ; F148
    STA MapScreenCol            ; F14A
    LDA CamMetaCol              ; F14C
    STA MapMetaCol              ; F14E
    LDA CamTileCol              ; F150
    STA MapTileCol              ; F152
    JSR BuildMapRow             ; F154
    JSR WaitVBlankStart         ; F157
    JSR NmiVramBurst            ; F15A
    INC MapTileRow              ; F15D
    LDA MapTileRow              ; F15F
    CMP #$1E                    ; F161
    BNE LF167                   ; F163
    LDA #$00                    ; F165
LF167:
    STA MapTileRow              ; F167
    AND #$01                    ; F169
    BNE LF17B                   ; F16B
    INC MapMetaRow              ; F16D
    LDA MapMetaRow              ; F16F
    CMP #$10                    ; F171
    BCC LF17B                   ; F173
    LDA #$00                    ; F175
    STA MapMetaRow              ; F177
    INC MapScreenRow            ; F179
LF17B:
    PLA                         ; F17B
    SEC                         ; F17C
    SBC #$01                    ; F17D
    BNE LF147                   ; F17F
    RTS                         ; F181
DrawMapScreen:
    LDA CamScreenCol            ; F182
    STA MapScreenCol            ; F184
    LDA CamMetaCol              ; F186
    STA MapMetaCol              ; F188
    LDA CamTileCol              ; F18A
    STA MapTileCol              ; F18C
    LDA #$20                    ; F18E
LF190:
    PHA                         ; F190
    LDA CamScreenRow            ; F191
    STA MapScreenRow            ; F193
    LDA CamMetaRow              ; F195
    STA MapMetaRow              ; F197
    LDA CamTileRow              ; F199
    STA MapTileRow              ; F19B
    JSR BuildMapColumn          ; F19D
    JSR WaitVBlankStart         ; F1A0
    JSR NmiVramBurstColumn      ; F1A3
    JSR FlushVramQueue          ; F1A6
    INC MapTileCol              ; F1A9
    LDA MapTileCol              ; F1AB
    AND #$3F                    ; F1AD
    STA MapTileCol              ; F1AF
    AND #$01                    ; F1B1
    BNE LF1C3                   ; F1B3
    INC MapMetaCol              ; F1B5
    LDA MapMetaCol              ; F1B7
    CMP #$10                    ; F1B9
    BCC LF1C3                   ; F1BB
    LDA #$00                    ; F1BD
    STA MapMetaCol              ; F1BF
    INC MapScreenCol            ; F1C1
LF1C3:
    PLA                         ; F1C3
    SEC                         ; F1C4
    SBC #$01                    ; F1C5
    BNE LF190                   ; F1C7
    RTS                         ; F1C9
BuildMapRow:
    JSR MapRowOffset            ; F1CA
    LDA #$10                    ; F1CD
    STA JumpTablePtr            ; F1CF
LF1D1:
    JSR MapScreenIndex          ; F1D1
    JSR MapMetatileOffset       ; F1D4
    JSR GetMapMetatile          ; F1D7
    LDA MapTileCol              ; F1DA
    AND #$1F                    ; F1DC
    TAX                         ; F1DE
    LDA ($04),Y                 ; F1DF
    STA MapRowStrip,X           ; F1E1
    INY                         ; F1E4
    INX                         ; F1E5
    LDA ($04),Y                 ; F1E6
    STA MapRowStrip,X           ; F1E8
    JSR SetMetatileAttribute    ; F1EB
    INC MapTileCol              ; F1EE
    INC MapTileCol              ; F1F0
    LDA MapTileCol              ; F1F2
    AND #$1F                    ; F1F4
    STA MapTileCol              ; F1F6
    AND #$01                    ; F1F8
    BNE LF20A                   ; F1FA
    INC MapMetaCol              ; F1FC
    LDA MapMetaCol              ; F1FE
    CMP #$10                    ; F200
    BCC LF20A                   ; F202
    LDA #$00                    ; F204
    STA MapMetaCol              ; F206
    INC MapScreenCol            ; F208
LF20A:
    DEC JumpTablePtr            ; F20A
    BNE LF1D1                   ; F20C
    LDA MapScrollRequest        ; F20E
    ORA #$10                    ; F210
    STA MapScrollRequest        ; F212
    LDA MapTileRow              ; F214
    STA MapRowPpuAddr           ; F216
    LDA #$00                    ; F218
    STA MapRowPpuAddr+1         ; F21A
    ASL MapRowPpuAddr           ; F21C
    ROL MapRowPpuAddr+1         ; F21E
    ASL MapRowPpuAddr           ; F220
    ROL MapRowPpuAddr+1         ; F222
    ASL MapRowPpuAddr           ; F224
    ROL MapRowPpuAddr+1         ; F226
    ASL MapRowPpuAddr           ; F228
    ROL MapRowPpuAddr+1         ; F22A
    ASL MapRowPpuAddr           ; F22C
    ROL MapRowPpuAddr+1         ; F22E
    LDA MapRowPpuAddr+1         ; F230
    CLC                         ; F232
    ADC #$20                    ; F233
    STA MapRowPpuAddr+1         ; F235
    LDA #$23                    ; F237
    STA $01                     ; F239
    LDA MapTileCol              ; F23B
    LSR A                       ; F23D
    LSR A                       ; F23E
    CLC                         ; F23F
    ADC #$C0                    ; F240
    STA $00                     ; F242
    LDA MapTileRow              ; F244
    AND #$1C                    ; F246
    ASL A                       ; F248
    CLC                         ; F249
    ADC $00                     ; F24A
    STA $00                     ; F24C
    LDA #$08                    ; F24E
    STA $0F                     ; F250
    LDA $00                     ; F252
    AND #$3F                    ; F254
    TAY                         ; F256
    LDX VramQueueWrite          ; F257
LF259:
    LDA $01                     ; F259
    STA VramQueue,X             ; F25B
    INX                         ; F25E
    LDA $00                     ; F25F
    STA VramQueue,X             ; F261
    INX                         ; F264
    LDA #$00                    ; F265
    STA VramQueue,X             ; F267
    INX                         ; F26A
    LDA AttrTableCopy,Y         ; F26B
    STA VramQueue,X             ; F26E
    INX                         ; F271
    LDA $00                     ; F272
    CLC                         ; F274
    ADC #$01                    ; F275
    STA $00                     ; F277
    TYA                         ; F279
    CLC                         ; F27A
    ADC #$01                    ; F27B
    TAY                         ; F27D
    DEC $0F                     ; F27E
    BNE LF259                   ; F280
    STX VramQueueWrite          ; F282
    RTS                         ; F284
BuildMapColumn:
    JSR MapRowOffset            ; F285
    LDA #$0F                    ; F288
    STA JumpTablePtr            ; F28A
LF28C:
    JSR MapScreenIndex          ; F28C
    JSR MapMetatileOffset       ; F28F
    JSR GetMapMetatile          ; F292
    LDA MapTileRow              ; F295
    AND #$1F                    ; F297
    TAX                         ; F299
    LDA ($04),Y                 ; F29A
    STA MapColumnStrip,X        ; F29C
    INY                         ; F29F
    INY                         ; F2A0
    INX                         ; F2A1
    LDA ($04),Y                 ; F2A2
    STA MapColumnStrip,X        ; F2A4
    JSR SetMetatileAttribute_2  ; F2A7
    INC MapTileRow              ; F2AA
    INC MapTileRow              ; F2AC
    LDA MapTileRow              ; F2AE
    CMP #$1E                    ; F2B0
    BNE LF2B6                   ; F2B2
    LDA #$00                    ; F2B4
LF2B6:
    STA MapTileRow              ; F2B6
    AND #$01                    ; F2B8
    BNE LF2CA                   ; F2BA
    INC MapMetaRow              ; F2BC
    LDA MapMetaRow              ; F2BE
    CMP #$10                    ; F2C0
    BCC LF2CA                   ; F2C2
    LDA #$00                    ; F2C4
    STA MapMetaRow              ; F2C6
    INC MapScreenRow            ; F2C8
LF2CA:
    DEC JumpTablePtr            ; F2CA
    BNE LF28C                   ; F2CC
    LDA MapScrollRequest        ; F2CE
    ORA #$20                    ; F2D0
    STA MapScrollRequest        ; F2D2
    LDA MapTileCol              ; F2D4
    STA MapColPpuAddr           ; F2D6
    LDA #$20                    ; F2D8
    STA MapColPpuAddr+1         ; F2DA
    LDA #$23                    ; F2DC
    STA $01                     ; F2DE
    LDA MapTileCol              ; F2E0
    LSR A                       ; F2E2
    LSR A                       ; F2E3
    CLC                         ; F2E4
    ADC #$C0                    ; F2E5
    STA $00                     ; F2E7
    LDA #$08                    ; F2E9
    STA $0F                     ; F2EB
    LDA MapTileCol              ; F2ED
    LSR A                       ; F2EF
    LSR A                       ; F2F0
    TAY                         ; F2F1
    LDX VramQueueWrite          ; F2F2
LF2F4:
    LDA $01                     ; F2F4
    STA VramQueue,X             ; F2F6
    INX                         ; F2F9
    LDA $00                     ; F2FA
    STA VramQueue,X             ; F2FC
    INX                         ; F2FF
    LDA #$00                    ; F300
    STA VramQueue,X             ; F302
    INX                         ; F305
    LDA AttrTableCopy,Y         ; F306
    STA VramQueue,X             ; F309
    INX                         ; F30C
    LDA $00                     ; F30D
    CLC                         ; F30F
    ADC #$08                    ; F310
    STA $00                     ; F312
    TYA                         ; F314
    CLC                         ; F315
    ADC #$08                    ; F316
    TAY                         ; F318
    DEC $0F                     ; F319
    BNE LF2F4                   ; F31B
    STX VramQueueWrite          ; F31D
    RTS                         ; F31F
MapRowOffset:
    LDA MapScreenRow            ; F320
    STA $00                     ; F322
    LDA MapWidth                ; F324
    ASL A                       ; F326
    STA $01                     ; F327
    JSR Multiply8x8             ; F329
    LDA MapScreenRow            ; F32C
    STA $03                     ; F32E
    RTS                         ; F330
MapScreenIndex:
    LDA $02                     ; F331
    STA ScreenOffset            ; F333
    LDA MapScreenRow            ; F335
    CMP $03                     ; F337
    BEQ MapScreenIndexAddX      ; F339
    BCC LF34B                   ; F33B
    LDA ScreenOffset            ; F33D
    CLC                         ; F33F
    ADC MapWidth                ; F340
    CLC                         ; F342
    ADC MapWidth                ; F343
    STA ScreenOffset            ; F345
    JSR MapScreenIndexAddX      ; F347
    RTS                         ; F34A
LF34B:
    LDA ScreenOffset            ; F34B
    SEC                         ; F34D
    SBC MapWidth                ; F34E
    SEC                         ; F350
    SBC MapWidth                ; F351
    STA ScreenOffset            ; F353
    JSR MapScreenIndexAddX      ; F355
    RTS                         ; F358
MapScreenIndexAddX:
    LDA MapScreenCol            ; F359
    ASL A                       ; F35B
    CLC                         ; F35C
    ADC ScreenOffset            ; F35D
    STA ScreenOffset            ; F35F
    RTS                         ; F361
MapMetatileOffset:
    LDA MapMetaRow              ; F362
    ASL A                       ; F364
    ASL A                       ; F365
    ASL A                       ; F366
    ASL A                       ; F367
    CLC                         ; F368
    ADC MapMetaCol              ; F369
    STA CurObjSlot              ; F36B
    RTS                         ; F36D
GetMapMetatile:
    LDA ScreenOffset            ; F36E
    TAY                         ; F370
    LDA (MapScreenTable),Y      ; F371
    STA $04                     ; F373
    INY                         ; F375
    LDA (MapScreenTable),Y      ; F376
    STA $05                     ; F378
    LDY CurObjSlot              ; F37A
    LDA ($04),Y                 ; F37C
    STA $04                     ; F37E
    STA $00                     ; F380
    LDA #$00                    ; F382
    STA $05                     ; F384
    STA $01                     ; F386
    ASL $04                     ; F388
    ROL $05                     ; F38A
    ASL $04                     ; F38C
    ROL $05                     ; F38E
    LDA $04                     ; F390
    CLC                         ; F392
    ADC $00                     ; F393
    STA $04                     ; F395
    LDA $05                     ; F397
    ADC $01                     ; F399
    STA $05                     ; F39B
    LDA $04                     ; F39D
    CLC                         ; F39F
    ADC MapMetatileTable        ; F3A0
    STA $04                     ; F3A2
    LDA $05                     ; F3A4
    ADC MapMetatileTable+1      ; F3A6
    STA $05                     ; F3A8
    LDA MapTileRow              ; F3AA
    AND #$01                    ; F3AC
    ASL A                       ; F3AE
    TAY                         ; F3AF
    LDA MapTileCol              ; F3B0
    AND #$01                    ; F3B2
    BEQ LF3B7                   ; F3B4
    INY                         ; F3B6
LF3B7:
    RTS                         ; F3B7
; data region $2AF3B8-$2AF3C5 (unused): start of the map routine at $F3B8 (LDA $17 / TAY / LDA ($78),Y ...: reads a metatile through the map pointer table at ($78) and stores two tile bytes into the $7C00 buffer at a position from $68/$69), which nothing calls; byte-identical to Bounce's $F381-$F469 block; its middle $F3C6-$F3E3 is identified as a copy; no JSR/JMP operand, word or immediate pair for $F3B8 in banks 154-157
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2AF3E4-$2AF439 (unused): rest of the map routine $F3B8 (ends RTS at $F42B) and the start of a second one at $F42C (the same, storing the two bytes 32 apart), which nothing calls; decode cleanly; no JSR/JMP operand, word or immediate pair for $F42C in banks 154-157
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $2AF458-$2AF4A0 (unused): rest of the map routine at $F42C (ends RTS at $F4A0), which nothing calls; decodes cleanly
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA MapScrollRequest        ; F4A1
    CMP #$00                    ; F4A3
    BEQ LF503                   ; F4A5
    CMP #$FF                    ; F4A7
    BEQ LF503                   ; F4A9
    CMP #$80                    ; F4AB
    BNE LF503                   ; F4AD
    LDA MapBank                 ; F4AF
    STA Addr8000Bank            ; F4B1
    JSR MapRom8000              ; F4B3
    JSR UpdateScreenScrollFlags ; F4B6
    JSR LimitMapScrollX         ; F4B9
    JSR LimitMapScrollX_2       ; F4BC
    JSR ApplyMapScroll          ; F4BF
    JSR DrawMapEdgeRight        ; F4C2
    JSR DrawMapEdgeLeft         ; F4C5
    JSR DrawMapEdgeBottom       ; F4C8
    JSR DrawMapEdgeTop          ; F4CB
    JSR MoveMapCamera           ; F4CE
    LDA #$00                    ; F4D1
    STA $01                     ; F4D3
    LDA MapSpeedY               ; F4D5
    BPL LF4DD                   ; F4D7
    LDA #$FF                    ; F4D9
    STA $01                     ; F4DB
LF4DD:
    LDA CameraY                 ; F4DD
    CLC                         ; F4DF
    ADC MapSpeedY               ; F4E0
    STA CameraY                 ; F4E2
    LDA CameraY+1               ; F4E4
    ADC $01                     ; F4E6
    STA CameraY+1               ; F4E8
    LDA #$00                    ; F4EA
    STA $01                     ; F4EC
    LDA MapSpeedX               ; F4EE
    BPL LF4F6                   ; F4F0
    LDA #$FF                    ; F4F2
    STA $01                     ; F4F4
LF4F6:
    LDA CameraX                 ; F4F6
    CLC                         ; F4F8
    ADC MapSpeedX               ; F4F9
    STA CameraX                 ; F4FB
    LDA CameraX+1               ; F4FD
    ADC $01                     ; F4FF
    STA CameraX+1               ; F501
LF503:
    RTS                         ; F503
ApplyMapScroll:
    LDA MapScrollFlags          ; F504
    AND #$01                    ; F506
    BEQ LF524                   ; F508
    LDA MapSpeedX               ; F50A
    CMP #$80                    ; F50C
    BCS LF524                   ; F50E
    LDA ScrollX                 ; F510
    CLC                         ; F512
    ADC MapSpeedX               ; F513
    STA ScrollX                 ; F515
    LSR A                       ; F517
    LSR A                       ; F518
    LSR A                       ; F519
    CMP CamTileCol              ; F51A
    BEQ LF524                   ; F51C
    LDA MapScrollRequest        ; F51E
    ORA #$01                    ; F520
    STA MapScrollRequest        ; F522
LF524:
    LDA MapScrollFlags          ; F524
    AND #$02                    ; F526
    BEQ LF544                   ; F528
    LDA MapSpeedX               ; F52A
    CMP #$80                    ; F52C
    BCC LF544                   ; F52E
    LDA ScrollX                 ; F530
    CLC                         ; F532
    ADC MapSpeedX               ; F533
    STA ScrollX                 ; F535
    LSR A                       ; F537
    LSR A                       ; F538
    LSR A                       ; F539
    CMP CamTileCol              ; F53A
    BEQ LF544                   ; F53C
    LDA MapScrollRequest        ; F53E
    ORA #$02                    ; F540
    STA MapScrollRequest        ; F542
LF544:
    LDA MapScrollFlags          ; F544
    AND #$04                    ; F546
    BEQ LF56A                   ; F548
    LDA MapSpeedY               ; F54A
    CMP #$80                    ; F54C
    BCS LF56A                   ; F54E
    LDA ScrollY                 ; F550
    CLC                         ; F552
    ADC MapSpeedY               ; F553
    CMP #$F0                    ; F555
    BCC LF55B                   ; F557
    LDA #$00                    ; F559
LF55B:
    STA ScrollY                 ; F55B
    LSR A                       ; F55D
    LSR A                       ; F55E
    LSR A                       ; F55F
    CMP CamTileRow              ; F560
    BEQ LF56A                   ; F562
    LDA MapScrollRequest        ; F564
    ORA #$04                    ; F566
    STA MapScrollRequest        ; F568
LF56A:
    LDA MapScrollFlags          ; F56A
    AND #$08                    ; F56C
    BEQ LF58F                   ; F56E
    LDA MapSpeedY               ; F570
    CMP #$80                    ; F572
    BCC LF58F                   ; F574
    LDA ScrollY                 ; F576
    CLC                         ; F578
    ADC MapSpeedY               ; F579
    BCS LF580                   ; F57B
    SEC                         ; F57D
    SBC #$10                    ; F57E
LF580:
    STA ScrollY                 ; F580
    LSR A                       ; F582
    LSR A                       ; F583
    LSR A                       ; F584
    CMP CamTileRow              ; F585
    BEQ LF58F                   ; F587
    LDA MapScrollRequest        ; F589
    ORA #$08                    ; F58B
    STA MapScrollRequest        ; F58D
LF58F:
    RTS                         ; F58F
MoveMapCamera:
    LDA MapScrollRequest        ; F590
    AND #$01                    ; F592
    BEQ LF5C0                   ; F594
    INC CamTileCol              ; F596
    LDA CamTileCol              ; F598
    AND #$1F                    ; F59A
    STA CamTileCol              ; F59C
    AND #$01                    ; F59E
    BNE LF5C0                   ; F5A0
    INC CamMetaCol              ; F5A2
    LDA CamMetaCol              ; F5A4
    CMP #$10                    ; F5A6
    BCC LF5C0                   ; F5A8
    LDA #$00                    ; F5AA
    STA CamMetaCol              ; F5AC
    INC CamScreenCol            ; F5AE
    LDA MapInfoBank             ; F5B0
    AND #$40                    ; F5B2
    BEQ LF5C0                   ; F5B4
    LDA CamScreenCol            ; F5B6
    CMP MapWidth                ; F5B8
    BNE LF5C0                   ; F5BA
    LDA #$00                    ; F5BC
    STA CamScreenCol            ; F5BE
LF5C0:
    LDA MapScrollRequest        ; F5C0
    AND #$02                    ; F5C2
    BEQ LF5F3                   ; F5C4
    DEC CamTileCol              ; F5C6
    LDA CamTileCol              ; F5C8
    AND #$1F                    ; F5CA
    STA CamTileCol              ; F5CC
    AND #$01                    ; F5CE
    BEQ LF5F3                   ; F5D0
    DEC CamMetaCol              ; F5D2
    LDA CamMetaCol              ; F5D4
    CMP #$FF                    ; F5D6
    BCC LF5F3                   ; F5D8
    LDA #$0F                    ; F5DA
    STA CamMetaCol              ; F5DC
    DEC CamScreenCol            ; F5DE
    LDA MapInfoBank             ; F5E0
    AND #$40                    ; F5E2
    BEQ LF5F3                   ; F5E4
    LDA CamScreenCol            ; F5E6
    CMP #$FF                    ; F5E8
    BNE LF5F3                   ; F5EA
    LDA MapWidth                ; F5EC
    SEC                         ; F5EE
    SBC #$01                    ; F5EF
    STA CamScreenCol            ; F5F1
LF5F3:
    LDA MapScrollRequest        ; F5F3
    AND #$04                    ; F5F5
    BEQ LF627                   ; F5F7
    INC CamTileRow              ; F5F9
    LDA CamTileRow              ; F5FB
    CMP #$1E                    ; F5FD
    BNE LF603                   ; F5FF
    LDA #$00                    ; F601
LF603:
    STA CamTileRow              ; F603
    AND #$01                    ; F605
    BNE LF627                   ; F607
    INC CamMetaRow              ; F609
    LDA CamMetaRow              ; F60B
    CMP #$10                    ; F60D
    BCC LF627                   ; F60F
    LDA #$00                    ; F611
    STA CamMetaRow              ; F613
    INC CamScreenRow            ; F615
    LDA MapInfoBank             ; F617
    AND #$80                    ; F619
    BEQ LF627                   ; F61B
    LDA CamScreenRow            ; F61D
    CMP MapHeight               ; F61F
    BNE LF627                   ; F621
    LDA #$00                    ; F623
    STA CamScreenRow            ; F625
LF627:
    LDA MapScrollRequest        ; F627
    AND #$08                    ; F629
    BEQ LF65E                   ; F62B
    DEC CamTileRow              ; F62D
    LDA CamTileRow              ; F62F
    CMP #$FF                    ; F631
    BNE LF637                   ; F633
    LDA #$1D                    ; F635
LF637:
    STA CamTileRow              ; F637
    AND #$01                    ; F639
    BEQ LF65E                   ; F63B
    DEC CamMetaRow              ; F63D
    LDA CamMetaRow              ; F63F
    CMP #$FF                    ; F641
    BCC LF65E                   ; F643
    LDA #$0F                    ; F645
    STA CamMetaRow              ; F647
    DEC CamScreenRow            ; F649
    LDA MapInfoBank             ; F64B
    AND #$80                    ; F64D
    BEQ LF65E                   ; F64F
    LDA CamScreenRow            ; F651
    CMP #$FF                    ; F653
    BNE LF65E                   ; F655
    LDA MapHeight               ; F657
    SEC                         ; F659
    SBC #$01                    ; F65A
    STA CamScreenRow            ; F65C
LF65E:
    RTS                         ; F65E
DrawMapEdgeRight:
    LDA MapScrollRequest        ; F65F
    AND #$01                    ; F661
    BEQ LF69D                   ; F663
    LDA CamScreenRow            ; F665
    STA MapScreenRow            ; F667
    LDA CamScreenCol            ; F669
    STA MapScreenCol            ; F66B
    LDA CamMetaRow              ; F66D
    STA MapMetaRow              ; F66F
    LDA CamMetaCol              ; F671
    CLC                         ; F673
    ADC #$10                    ; F674
    CMP #$10                    ; F676
    BCC LF68B                   ; F678
    INC MapScreenCol            ; F67A
    PHA                         ; F67C
    LDA MapScreenCol            ; F67D
    CMP MapWidth                ; F67F
    BNE LF687                   ; F681
    LDA #$00                    ; F683
    STA MapScreenCol            ; F685
LF687:
    PLA                         ; F687
    SEC                         ; F688
    SBC #$10                    ; F689
LF68B:
    STA MapMetaCol              ; F68B
    LDA CamTileRow              ; F68D
    STA MapTileRow              ; F68F
    LDA CamTileCol              ; F691
    CLC                         ; F693
    ADC #$20                    ; F694
    AND #$1F                    ; F696
    STA MapTileCol              ; F698
    JSR BuildMapColumn          ; F69A
LF69D:
    RTS                         ; F69D
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; F69E
    AND #$02                    ; F6A0
    BEQ LF6BF                   ; F6A2
    LDA CamScreenRow            ; F6A4
    STA MapScreenRow            ; F6A6
    LDA CamScreenCol            ; F6A8
    STA MapScreenCol            ; F6AA
    LDA CamMetaRow              ; F6AC
    STA MapMetaRow              ; F6AE
    LDA CamMetaCol              ; F6B0
    STA MapMetaCol              ; F6B2
    LDA CamTileRow              ; F6B4
    STA MapTileRow              ; F6B6
    LDA CamTileCol              ; F6B8
    STA MapTileCol              ; F6BA
    JSR BuildMapColumn          ; F6BC
LF6BF:
    RTS                         ; F6BF
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; F6C0
    AND #$04                    ; F6C2
    BEQ LF703                   ; F6C4
    LDA CamScreenRow            ; F6C6
    STA MapScreenRow            ; F6C8
    LDA CamScreenCol            ; F6CA
    STA MapScreenCol            ; F6CC
    LDA CamMetaRow              ; F6CE
    CLC                         ; F6D0
    ADC #$0F                    ; F6D1
    CMP #$10                    ; F6D3
    BCC LF6E8                   ; F6D5
    INC MapScreenRow            ; F6D7
    PHA                         ; F6D9
    LDA MapScreenRow            ; F6DA
    CMP MapHeight               ; F6DC
    BNE LF6E4                   ; F6DE
    LDA #$00                    ; F6E0
    STA MapScreenRow            ; F6E2
LF6E4:
    PLA                         ; F6E4
    SEC                         ; F6E5
    SBC #$10                    ; F6E6
LF6E8:
    STA MapMetaRow              ; F6E8
    LDA CamMetaCol              ; F6EA
    STA MapMetaCol              ; F6EC
    LDA CamTileRow              ; F6EE
    CLC                         ; F6F0
    ADC #$1E                    ; F6F1
    CMP #$1E                    ; F6F3
    BCC LF6FA                   ; F6F5
    SEC                         ; F6F7
    SBC #$1E                    ; F6F8
LF6FA:
    STA MapTileRow              ; F6FA
    LDA CamTileCol              ; F6FC
    STA MapTileCol              ; F6FE
    JSR BuildMapRow             ; F700
LF703:
    RTS                         ; F703
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F704
    AND #$08                    ; F706
    BEQ LF725                   ; F708
    LDA CamScreenRow            ; F70A
    STA MapScreenRow            ; F70C
    LDA CamScreenCol            ; F70E
    STA MapScreenCol            ; F710
    LDA CamMetaRow              ; F712
    STA MapMetaRow              ; F714
    LDA CamMetaCol              ; F716
    STA MapMetaCol              ; F718
    LDA CamTileRow              ; F71A
    STA MapTileRow              ; F71C
    LDA CamTileCol              ; F71E
    STA MapTileCol              ; F720
    JSR BuildMapRow             ; F722
LF725:
    RTS                         ; F725
LimitMapScrollX:
    LDA MapInfoBank             ; F726
    AND #$40                    ; F728
    BNE LF769                   ; F72A
    LDA MapSpeedX               ; F72C
    CMP #$80                    ; F72E
    BCS LF74B                   ; F730
    LDA #$10                    ; F732
    STA $0F                     ; F734
    JSR CheckMapRightEdge       ; F736
    BCC LF74B                   ; F739
    LDA ScrollX                 ; F73B
    AND #$0F                    ; F73D
    BEQ LF747                   ; F73F
    LDA MapScrollFlags          ; F741
    AND #$01                    ; F743
    BNE LF74B                   ; F745
LF747:
    LDA #$00                    ; F747
    STA MapSpeedX               ; F749
LF74B:
    LDA MapSpeedX               ; F74B
    CMP #$80                    ; F74D
    BCC LF769                   ; F74F
    LDA CamScreenCol            ; F751
    BNE LF769                   ; F753
    LDA CamMetaCol              ; F755
    BNE LF769                   ; F757
    LDA ScrollX                 ; F759
    AND #$0F                    ; F75B
    BEQ LF765                   ; F75D
    LDA MapScrollFlags          ; F75F
    AND #$02                    ; F761
    BNE LF769                   ; F763
LF765:
    LDA #$00                    ; F765
    STA MapSpeedX               ; F767
LF769:
    LDA MapInfoBank             ; F769
    AND #$80                    ; F76B
    BNE LF7AC                   ; F76D
    LDA MapSpeedY               ; F76F
    CMP #$80                    ; F771
    BCS LF78E                   ; F773
    LDA #$0F                    ; F775
    STA $0F                     ; F777
    JSR CheckMapBottomEdge      ; F779
    BCC LF78E                   ; F77C
    LDA ScrollY                 ; F77E
    AND #$0F                    ; F780
    BEQ LF78A                   ; F782
    LDA MapScrollFlags          ; F784
    AND #$04                    ; F786
    BNE LF78E                   ; F788
LF78A:
    LDA #$00                    ; F78A
    STA MapSpeedY               ; F78C
LF78E:
    LDA MapSpeedY               ; F78E
    CMP #$80                    ; F790
    BCC LF7AC                   ; F792
    LDA CamScreenRow            ; F794
    BNE LF7AC                   ; F796
    LDA CamMetaRow              ; F798
    BNE LF7AC                   ; F79A
    LDA ScrollY                 ; F79C
    AND #$0F                    ; F79E
    BEQ LF7A8                   ; F7A0
    LDA MapScrollFlags          ; F7A2
    AND #$08                    ; F7A4
    BNE LF7AC                   ; F7A6
LF7A8:
    LDA #$00                    ; F7A8
    STA MapSpeedY               ; F7AA
LF7AC:
    RTS                         ; F7AC
GetMapScreenInfo:
    LDA MapScreenRow            ; F7AD
    STA $00                     ; F7AF
    LDA MapWidth                ; F7B1
    STA $01                     ; F7B3
    JSR Multiply8x8             ; F7B5
    LDA $02                     ; F7B8
    CLC                         ; F7BA
    ADC MapScreenCol            ; F7BB
    TAY                         ; F7BD
    LDA (MapScreenInfoTable),Y  ; F7BE
    RTS                         ; F7C0
LimitMapScrollX_2:
    LDA MapInfoBank             ; F7C1
    AND #$40                    ; F7C3
    BNE LF836                   ; F7C5
    LDA MapSpeedX               ; F7C7
    CMP #$80                    ; F7C9
    BCS LF800                   ; F7CB
    LDA MapTileCol              ; F7CD
    AND #$01                    ; F7CF
    BEQ LF800                   ; F7D1
    LDA ScrollX                 ; F7D3
    CLC                         ; F7D5
    ADC MapSpeedX               ; F7D6
    LSR A                       ; F7D8
    LSR A                       ; F7D9
    LSR A                       ; F7DA
    CMP MapTileCol              ; F7DB
    BEQ LF800                   ; F7DD
    LDA #$11                    ; F7DF
    STA $0F                     ; F7E1
    JSR CheckMapRightEdge       ; F7E3
    BCS LF7F7                   ; F7E6
    LDA MapMetaCol              ; F7E8
    CMP #$0F                    ; F7EA
    BCC LF800                   ; F7EC
    INC MapScreenCol            ; F7EE
    JSR GetMapScreenInfo        ; F7F0
    AND #$01                    ; F7F3
    BNE LF800                   ; F7F5
LF7F7:
    LDA #$08                    ; F7F7
    SEC                         ; F7F9
    SBC ScrollX                 ; F7FA
    AND #$07                    ; F7FC
    STA MapSpeedX               ; F7FE
LF800:
    LDA MapSpeedX               ; F800
    CMP #$80                    ; F802
    BCC LF836                   ; F804
    LDA MapTileCol              ; F806
    AND #$01                    ; F808
    BNE LF836                   ; F80A
    LDA ScrollX                 ; F80C
    CLC                         ; F80E
    ADC MapSpeedX               ; F80F
    LSR A                       ; F811
    LSR A                       ; F812
    LSR A                       ; F813
    CMP MapTileCol              ; F814
    BEQ LF836                   ; F816
    LDA MapScreenCol            ; F818
    ORA MapMetaCol              ; F81A
    BEQ LF82B                   ; F81C
    LDA MapMetaCol              ; F81E
    BNE LF836                   ; F820
    DEC MapScreenCol            ; F822
    JSR GetMapScreenInfo        ; F824
    AND #$02                    ; F827
    BNE LF836                   ; F829
LF82B:
    LDA ScrollX                 ; F82B
    AND #$07                    ; F82D
    EOR #$FF                    ; F82F
    CLC                         ; F831
    ADC #$01                    ; F832
    STA MapSpeedX               ; F834
LF836:
    LDA MapInfoBank             ; F836
    AND #$80                    ; F838
    BNE LF8AB                   ; F83A
    LDA MapSpeedY               ; F83C
    CMP #$80                    ; F83E
    BCS LF875                   ; F840
    LDA MapTileRow              ; F842
    AND #$01                    ; F844
    BEQ LF875                   ; F846
    LDA ScrollY                 ; F848
    CLC                         ; F84A
    ADC MapSpeedY               ; F84B
    LSR A                       ; F84D
    LSR A                       ; F84E
    LSR A                       ; F84F
    CMP MapTileRow              ; F850
    BEQ LF875                   ; F852
    LDA #$10                    ; F854
    STA $0F                     ; F856
    JSR CheckMapBottomEdge      ; F858
    BCS LF86C                   ; F85B
    LDA MapMetaRow              ; F85D
    CMP #$0E                    ; F85F
    BCC LF875                   ; F861
    INC MapScreenRow            ; F863
    JSR GetMapScreenInfo        ; F865
    AND #$04                    ; F868
    BNE LF875                   ; F86A
LF86C:
    LDA #$08                    ; F86C
    SEC                         ; F86E
    SBC ScrollY                 ; F86F
    AND #$07                    ; F871
    STA MapSpeedY               ; F873
LF875:
    LDA MapSpeedY               ; F875
    CMP #$80                    ; F877
    BCC LF8AB                   ; F879
    LDA MapTileRow              ; F87B
    AND #$01                    ; F87D
    BNE LF8AB                   ; F87F
    LDA ScrollY                 ; F881
    CLC                         ; F883
    ADC MapSpeedY               ; F884
    LSR A                       ; F886
    LSR A                       ; F887
    LSR A                       ; F888
    CMP MapTileRow              ; F889
    BEQ LF8AB                   ; F88B
    LDA MapScreenRow            ; F88D
    ORA MapMetaRow              ; F88F
    BEQ LF8A0                   ; F891
    LDA MapMetaRow              ; F893
    BNE LF8AB                   ; F895
    DEC MapScreenRow            ; F897
    JSR GetMapScreenInfo        ; F899
    AND #$08                    ; F89C
    BNE LF8AB                   ; F89E
LF8A0:
    LDA ScrollY                 ; F8A0
    AND #$07                    ; F8A2
    EOR #$FF                    ; F8A4
    CLC                         ; F8A6
    ADC #$01                    ; F8A7
    STA MapSpeedY               ; F8A9
LF8AB:
    RTS                         ; F8AB
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F8AC
    STA MapScreenRow            ; F8AE
    LDA CamScreenCol            ; F8B0
    STA MapScreenCol            ; F8B2
    LDA CamMetaRow              ; F8B4
    STA MapMetaRow              ; F8B6
    LDA CamMetaCol              ; F8B8
    STA MapMetaCol              ; F8BA
    LDA CamTileRow              ; F8BC
    STA MapTileRow              ; F8BE
    LDA CamTileCol              ; F8C0
    STA MapTileCol              ; F8C2
    LDA MapScrollFlags          ; F8C4
    AND #$50                    ; F8C6
    BNE LF908                   ; F8C8
    LDA MapMetaRow              ; F8CA
    BNE LF8E9                   ; F8CC
    LDA MapTileRow              ; F8CE
    AND #$01                    ; F8D0
    BNE LF8E9                   ; F8D2
    LDA ScrollY                 ; F8D4
    AND #$07                    ; F8D6
    BNE LF8E9                   ; F8D8
    LDA MapScrollFlags          ; F8DA
    AND #$03                    ; F8DC
    STA MapScrollFlags          ; F8DE
    JSR GetMapScreenInfo        ; F8E0
    AND #$0C                    ; F8E3
    ORA MapScrollFlags          ; F8E5
    STA MapScrollFlags          ; F8E7
LF8E9:
    LDA MapMetaCol              ; F8E9
    BNE LF908                   ; F8EB
    LDA MapTileCol              ; F8ED
    AND #$01                    ; F8EF
    BNE LF908                   ; F8F1
    LDA ScrollX                 ; F8F3
    AND #$07                    ; F8F5
    BNE LF908                   ; F8F7
    LDA MapScrollFlags          ; F8F9
    AND #$0C                    ; F8FB
    STA MapScrollFlags          ; F8FD
    JSR GetMapScreenInfo        ; F8FF
    AND #$03                    ; F902
    ORA MapScrollFlags          ; F904
    STA MapScrollFlags          ; F906
LF908:
    RTS                         ; F908
CheckMapRightEdge:
    LDA CamScreenCol            ; F909
    STA $00                     ; F90B
    LDA #$00                    ; F90D
    STA $01                     ; F90F
    ASL $00                     ; F911
    ROL $01                     ; F913
    ASL $00                     ; F915
    ROL $01                     ; F917
    ASL $00                     ; F919
    ROL $01                     ; F91B
    ASL $00                     ; F91D
    ROL $01                     ; F91F
    LDA $00                     ; F921
    CLC                         ; F923
    ADC CamMetaCol              ; F924
    STA $00                     ; F926
    LDA $01                     ; F928
    ADC #$00                    ; F92A
    STA $01                     ; F92C
    LDA $00                     ; F92E
    CLC                         ; F930
    ADC $0F                     ; F931
    STA $00                     ; F933
    LDA $01                     ; F935
    ADC #$00                    ; F937
    STA $01                     ; F939
    LDA $00                     ; F93B
    SEC                         ; F93D
    SBC MapRightLimit           ; F93E
    LDA $01                     ; F940
    SBC MapRightLimit+1         ; F942
    RTS                         ; F944
CheckMapBottomEdge:
    LDA CamScreenRow            ; F945
    STA $00                     ; F947
    LDA #$00                    ; F949
    STA $01                     ; F94B
    ASL $00                     ; F94D
    ROL $01                     ; F94F
    ASL $00                     ; F951
    ROL $01                     ; F953
    ASL $00                     ; F955
    ROL $01                     ; F957
    ASL $00                     ; F959
    ROL $01                     ; F95B
    LDA $00                     ; F95D
    CLC                         ; F95F
    ADC CamMetaRow              ; F960
    STA $00                     ; F962
    LDA $01                     ; F964
    ADC #$00                    ; F966
    STA $01                     ; F968
    LDA $00                     ; F96A
    CLC                         ; F96C
    ADC $0F                     ; F96D
    STA $00                     ; F96F
    LDA $01                     ; F971
    ADC #$00                    ; F973
    STA $01                     ; F975
    LDA $00                     ; F977
    SEC                         ; F979
    SBC MapBottomLimit          ; F97A
    LDA $01                     ; F97C
    SBC MapBottomLimit+1        ; F97E
    RTS                         ; F980
SetMetatileAttribute:
    LDA MapTileRow              ; F981
    AND #$1C                    ; F983
    ASL A                       ; F985
    ASL A                       ; F986
    ASL A                       ; F987
    ORA MapTileCol              ; F988
    LSR A                       ; F98A
    LSR A                       ; F98B
    TAX                         ; F98C
    LDA MapTileCol              ; F98D
    AND #$02                    ; F98F
    LSR A                       ; F991
    LSR A                       ; F992
    PHP                         ; F993
    LDA MapTileRow              ; F994
    AND #$02                    ; F996
    LSR A                       ; F998
    PLP                         ; F999
    ROL A                       ; F99A
    ASL A                       ; F99B
    ASL A                       ; F99C
    LDY #$04                    ; F99D
    CLC                         ; F99F
    ADC ($04),Y                 ; F9A0
    TAY                         ; F9A2
    LDA AttrTableCopy,X         ; F9A3
    AND LF9EF,Y                 ; F9A6
    ORA LF9DF,Y                 ; F9A9
    STA AttrTableCopy,X         ; F9AC
    RTS                         ; F9AF
SetMetatileAttribute_2:
    LDA MapTileRow              ; F9B0
    AND #$1C                    ; F9B2
    ASL A                       ; F9B4
    ASL A                       ; F9B5
    ASL A                       ; F9B6
    ORA MapTileCol              ; F9B7
    LSR A                       ; F9B9
    LSR A                       ; F9BA
    TAX                         ; F9BB
    LDA MapTileCol              ; F9BC
    AND #$02                    ; F9BE
    LSR A                       ; F9C0
    LSR A                       ; F9C1
    PHP                         ; F9C2
    LDA MapTileRow              ; F9C3
    AND #$02                    ; F9C5
    LSR A                       ; F9C7
    PLP                         ; F9C8
    ROL A                       ; F9C9
    ASL A                       ; F9CA
    ASL A                       ; F9CB
    LDY #$04                    ; F9CC
    CLC                         ; F9CE
    ADC ($04),Y                 ; F9CF
    TAY                         ; F9D1
    LDA AttrTableCopy,X         ; F9D2
    AND LF9EF,Y                 ; F9D5
    ORA LF9DF,Y                 ; F9D8
    STA AttrTableCopy,X         ; F9DB
    RTS                         ; F9DE
LF9DF:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF9EF:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
DrawObjects:
    LDA NMIFlag                 ; F9FF
    ORA #$20                    ; FA01
    STA NMIFlag                 ; FA03
    LDX #$00                    ; FA05
    STX CurObjSlot              ; FA07
LFA09:
    LDX CurObjSlot              ; FA09
    LDA $60B8,X                 ; FA0B
    AND #$C0                    ; FA0E
    BEQ LFA5F                   ; FA10
    LDA $6058,X                 ; FA12
    CMP #$FF                    ; FA15
    BEQ LFA5F                   ; FA17
    LDA $60C8,X                 ; FA19
    AND #$80                    ; FA1C
    BNE LFA40                   ; FA1E
    LDA $6020,X                 ; FA20
    SEC                         ; FA23
    SBC CameraY                 ; FA24
    STA $6048,X                 ; FA26
    LDA $6028,X                 ; FA29
    SBC CameraY+1               ; FA2C
    BNE LFA5F                   ; FA2E
    LDA $6038,X                 ; FA30
    SEC                         ; FA33
    SBC CameraX                 ; FA34
    STA $6050,X                 ; FA36
    LDA $6040,X                 ; FA39
    SBC CameraX+1               ; FA3C
    BNE LFA5F                   ; FA3E
LFA40:
    LDA $6048,X                 ; FA40
    STA SprDrawY                ; FA43
    LDA $6050,X                 ; FA45
    STA SprDrawX                ; FA48
    LDA $6060,X                 ; FA4A
    STA SprDrawFlip             ; FA4D
    LDA $6160,X                 ; FA4F
    STA SprChrSetup             ; FA52
    LDA $6158,X                 ; FA54
    STA Addr8000Bank            ; FA57
    JSR MapRom8000              ; FA59
    JSR DrawObject              ; FA5C
LFA5F:
    LDX CurObjSlot              ; FA5F
    INX                         ; FA61
    STX CurObjSlot              ; FA62
    CPX #$08                    ; FA64
    BNE LFA09                   ; FA66
    LDA NMIFlag                 ; FA68
    AND #$DF                    ; FA6A
    STA NMIFlag                 ; FA6C
    RTS                         ; FA6E
DrawObject:
    LDA $6058,X                 ; FA6F
    ASL A                       ; FA72
    TAY                         ; FA73
    LDA $8001,Y                 ; FA74
    STA $04                     ; FA77
    LDA $8002,Y                 ; FA79
    STA $05                     ; FA7C
    BCC LFA8A                   ; FA7E
    LDA $8101,Y                 ; FA80
    STA $04                     ; FA83
    LDA $8102,Y                 ; FA85
    STA $05                     ; FA88
LFA8A:
    LDA $60E8,X                 ; FA8A
    AND #$80                    ; FA8D
    BEQ LFAA2                   ; FA8F
    JSR SetObjectChrBanks       ; FA91
    JSR SetObjectPalettes       ; FA94
    JSR SetObjectHitbox         ; FA97
    LDA $60E8,X                 ; FA9A
    AND #$7F                    ; FA9D
    STA $60E8,X                 ; FA9F
LFAA2:
    JSR DrawSpriteRecord        ; FAA2
    RTS                         ; FAA5
SetObjectHitbox:
    LDY #$0A                    ; FAA6
    LDA ($04),Y                 ; FAA8
    STA $6130,X                 ; FAAA
    INY                         ; FAAD
    LDA ($04),Y                 ; FAAE
    STA $6138,X                 ; FAB0
    INY                         ; FAB3
    LDA ($04),Y                 ; FAB4
    STA $6140,X                 ; FAB6
    INY                         ; FAB9
    LDA ($04),Y                 ; FABA
    STA $6148,X                 ; FABC
    INY                         ; FABF
    LDA ($04),Y                 ; FAC0
    STA $61D0,X                 ; FAC2
    INY                         ; FAC5
    LDA ($04),Y                 ; FAC6
    STA $61D8,X                 ; FAC8
    INY                         ; FACB
    LDA ($04),Y                 ; FACC
    STA $61E0,X                 ; FACE
    INY                         ; FAD1
    LDA ($04),Y                 ; FAD2
    STA $61E8,X                 ; FAD4
    RTS                         ; FAD7
SetObjectChrBanks:
    LDY #$00                    ; FAD8
    LDA ($04),Y                 ; FADA
    STA $00                     ; FADC
    INY                         ; FADE
    LDA ($04),Y                 ; FADF
    STA $01                     ; FAE1
SetSpriteChrBanks:
    LSR $01                     ; FAE3
    ROR $00                     ; FAE5
    LSR $01                     ; FAE7
    ROR $00                     ; FAE9
    LSR $01                     ; FAEB
    ROR $00                     ; FAED
    LSR $01                     ; FAEF
    ROR $00                     ; FAF1
    LSR $01                     ; FAF3
    ROR $00                     ; FAF5
    LSR $01                     ; FAF7
    ROR $00                     ; FAF9
    LDA Reg2010_Shadow          ; FAFB
    AND #$08                    ; FAFD
    BEQ LFB0C                   ; FAFF
    LDA LaunchChrBase           ; FB01
    ASL A                       ; FB03
    CLC                         ; FB04
    ADC #$01                    ; FB05
    CLC                         ; FB07
    ADC $00                     ; FB08
    STA $00                     ; FB0A
LFB0C:
    LDA Reg2010_Shadow          ; FB0C
    AND #$08                    ; FB0E
    BNE LFB20                   ; FB10
    LDA LaunchChrBase           ; FB12
    ASL A                       ; FB14
    CLC                         ; FB15
    ADC #$01                    ; FB16
    ASL A                       ; FB18
    ASL A                       ; FB19
    ASL A                       ; FB1A
    CLC                         ; FB1B
    ADC $00                     ; FB1C
    STA $00                     ; FB1E
LFB20:
    LDA SprChrSetup             ; FB20
    AND #$07                    ; FB22
    STA $01                     ; FB24
    LDA SprChrSetup             ; FB26
    AND #$F0                    ; FB28
    LSR A                       ; FB2A
    LSR A                       ; FB2B
    LSR A                       ; FB2C
    LSR A                       ; FB2D
    LSR A                       ; FB2E
    LSR A                       ; FB2F
    TAY                         ; FB30
LFB31:
    LDA $00                     ; FB31
    STA a:ChrBank1000,Y         ; FB33
    INY                         ; FB36
    TYA                         ; FB37
    AND #$03                    ; FB38
    TAY                         ; FB3A
    INC $00                     ; FB3B
    DEC $01                     ; FB3D
    BNE LFB31                   ; FB3F
    RTS                         ; FB41
SetObjectPalettes:
    LDX #$00                    ; FB42
    LDY #$02                    ; FB44
    STY $03                     ; FB46
SetObjectPalettesNext:
    LDY $03                     ; FB48
    LDA ($04),Y                 ; FB4A
    STA $00                     ; FB4C
    INY                         ; FB4E
    LDA ($04),Y                 ; FB4F
    STA $01                     ; FB51
    INY                         ; FB53
    STY $03                     ; FB54
    LDA $00                     ; FB56
    ORA $01                     ; FB58
    BNE LFB5F                   ; FB5A
    JMP LFBEE                   ; FB5C
LFB5F:
    LDA $03                     ; FB5F
    SEC                         ; FB61
    SBC #$04                    ; FB62
    ASL A                       ; FB64
    CLC                         ; FB65
    ADC #$10                    ; FB66
    TAX                         ; FB68
    LDY #$00                    ; FB69
    INY                         ; FB6B
    INX                         ; FB6C
    LDA ($00),Y                 ; FB6D
    INY                         ; FB6F
    STA PaletteBuffer,X         ; FB70
    INX                         ; FB73
    LDA ($00),Y                 ; FB74
    INY                         ; FB76
    STA PaletteBuffer,X         ; FB77
    INX                         ; FB7A
    LDA ($00),Y                 ; FB7B
    INY                         ; FB7D
    STA PaletteBuffer,X         ; FB7E
    INX                         ; FB81
    TXA                         ; FB82
    SEC                         ; FB83
    SBC #$04                    ; FB84
    CLC                         ; FB86
    ADC #$20                    ; FB87
    TAX                         ; FB89
    LDA ($00),Y                 ; FB8A
    INY                         ; FB8C
    STA PaletteBuffer,X         ; FB8D
    INX                         ; FB90
    LDA ($00),Y                 ; FB91
    INY                         ; FB93
    STA PaletteBuffer,X         ; FB94
    INX                         ; FB97
    LDA ($00),Y                 ; FB98
    INY                         ; FB9A
    STA PaletteBuffer,X         ; FB9B
    INX                         ; FB9E
    LDA ($00),Y                 ; FB9F
    INY                         ; FBA1
    STA PaletteBuffer,X         ; FBA2
    INX                         ; FBA5
    TXA                         ; FBA6
    SEC                         ; FBA7
    SBC #$04                    ; FBA8
    CLC                         ; FBAA
    ADC #$20                    ; FBAB
    TAX                         ; FBAD
    LDA ($00),Y                 ; FBAE
    INY                         ; FBB0
    STA PaletteBuffer,X         ; FBB1
    INX                         ; FBB4
    LDA ($00),Y                 ; FBB5
    INY                         ; FBB7
    STA PaletteBuffer,X         ; FBB8
    INX                         ; FBBB
    LDA ($00),Y                 ; FBBC
    INY                         ; FBBE
    STA PaletteBuffer,X         ; FBBF
    INX                         ; FBC2
    LDA ($00),Y                 ; FBC3
    INY                         ; FBC5
    STA PaletteBuffer,X         ; FBC6
    INX                         ; FBC9
    TXA                         ; FBCA
    SEC                         ; FBCB
    SBC #$04                    ; FBCC
    CLC                         ; FBCE
    ADC #$20                    ; FBCF
    TAX                         ; FBD1
    LDA ($00),Y                 ; FBD2
    INY                         ; FBD4
    STA PaletteBuffer,X         ; FBD5
    INX                         ; FBD8
    LDA ($00),Y                 ; FBD9
    INY                         ; FBDB
    STA PaletteBuffer,X         ; FBDC
    INX                         ; FBDF
    LDA ($00),Y                 ; FBE0
    INY                         ; FBE2
    STA PaletteBuffer,X         ; FBE3
    INX                         ; FBE6
    LDA ($00),Y                 ; FBE7
    INY                         ; FBE9
    STA PaletteBuffer,X         ; FBEA
    INX                         ; FBED
LFBEE:
    LDY $03                     ; FBEE
    CPY #$0A                    ; FBF0
    BEQ LFBF7                   ; FBF2
    JMP SetObjectPalettesNext   ; FBF4
LFBF7:
    LDX CurObjSlot              ; FBF7
    RTS                         ; FBF9
DrawSpriteRecord:
    LDY #$13                    ; FBFA
    LDA ($04),Y                 ; FBFC
    STA $06                     ; FBFE
    INY                         ; FC00
LFC01:
    LDX OAMRotate               ; FC01
    LDA ($04),Y                 ; FC03
    CLC                         ; FC05
    ADC SprDrawY                ; FC06
    STA OAMBuffer,X             ; FC08
    INY                         ; FC0B
    LDA ($04),Y                 ; FC0C
    CLC                         ; FC0E
    ADC SprDrawX                ; FC0F
    STA OAMSprites+3,X          ; FC11
    INY                         ; FC14
    LDA SprChrSetup             ; FC15
    AND #$F0                    ; FC17
    CLC                         ; FC19
    ADC ($04),Y                 ; FC1A
    STA OAMSprites+1,X          ; FC1C
    INY                         ; FC1F
    LDA SprDrawFlip             ; FC20
    AND #$21                    ; FC22
    EOR ($04),Y                 ; FC24
    STA OAMSprites+2,X          ; FC26
    INY                         ; FC29
    LDA SprDrawX                ; FC2A
    SEC                         ; FC2C
    SBC OAMSprites+3,X          ; FC2D
    BCS LFC34                   ; FC30
    EOR #$FF                    ; FC32
LFC34:
    CMP #$80                    ; FC34
    BCC LFC3D                   ; FC36
    LDA #$F4                    ; FC38
    STA OAMBuffer,X             ; FC3A
LFC3D:
    LDA OAMRotate               ; FC3D
    CLC                         ; FC3F
    ADC #$C4                    ; FC40
    STA OAMRotate               ; FC42
    DEC $06                     ; FC44
    BNE LFC01                   ; FC46
    RTS                         ; FC48
ClrACTFun:
    LDA #$F8                    ; FC49
    STA OAMBuffer               ; FC4B
    STA OAMSprites+4            ; FC4E
    STA OAMSprites+8            ; FC51
    STA OAMSprites+12           ; FC54
    STA OAMSprites+16           ; FC57
    STA OAMSprites+20           ; FC5A
    STA OAMSprites+24           ; FC5D
    STA OAMSprites+28           ; FC60
    STA OAMSprites+32           ; FC63
    STA OAMSprites+36           ; FC66
    STA OAMSprites+40           ; FC69
    STA OAMSprites+44           ; FC6C
    STA OAMSprites+48           ; FC6F
    STA OAMSprites+52           ; FC72
    STA OAMSprites+56           ; FC75
    STA OAMSprites+60           ; FC78
    STA OAMSprites+64           ; FC7B
    STA OAMSprites+68           ; FC7E
    STA OAMSprites+72           ; FC81
    STA OAMSprites+76           ; FC84
    STA OAMSprites+80           ; FC87
    STA OAMSprites+84           ; FC8A
    STA OAMSprites+88           ; FC8D
    STA OAMSprites+92           ; FC90
    STA OAMSprites+96           ; FC93
    STA OAMSprites+100          ; FC96
    STA OAMSprites+104          ; FC99
    STA OAMSprites+108          ; FC9C
    STA OAMSprites+112          ; FC9F
    STA OAMSprites+116          ; FCA2
    STA OAMSprites+120          ; FCA5
    STA OAMSprites+124          ; FCA8
    STA OAMSprites+128          ; FCAB
    STA OAMSprites+132          ; FCAE
    STA OAMSprites+136          ; FCB1
    STA OAMSprites+140          ; FCB4
    STA OAMSprites+144          ; FCB7
    STA OAMSprites+148          ; FCBA
    STA OAMSprites+152          ; FCBD
    STA OAMSprites+156          ; FCC0
    STA OAMSprites+160          ; FCC3
    STA OAMSprites+164          ; FCC6
    STA OAMSprites+168          ; FCC9
    STA OAMSprites+172          ; FCCC
    STA OAMSprites+176          ; FCCF
    STA OAMSprites+180          ; FCD2
    STA OAMSprites+184          ; FCD5
    STA OAMSprites+188          ; FCD8
    STA OAMSprites+192          ; FCDB
    STA OAMSprites+196          ; FCDE
    STA OAMSprites+200          ; FCE1
    STA OAMSprites+204          ; FCE4
    STA OAMSprites+208          ; FCE7
    STA OAMSprites+212          ; FCEA
    STA OAMSprites+216          ; FCED
    STA OAMSprites+220          ; FCF0
    STA OAMSprites+224          ; FCF3
    STA OAMSprites+228          ; FCF6
    STA OAMSprites+232          ; FCF9
    STA OAMSprites+236          ; FCFC
    STA OAMSprites+240          ; FCFF
    STA OAMSprites+244          ; FD02
    STA OAMSprites+248          ; FD05
    STA OAMSprites+252          ; FD08
    LDA OAMRotate               ; FD0B
    CLC                         ; FD0D
    ADC #$4C                    ; FD0E
    STA OAMRotate               ; FD10
    RTS                         ; FD12
DrawSpriteByIndex:
    ASL A                       ; FD13
    TAY                         ; FD14
    LDA B154_8001,Y             ; FD15
    STA $04                     ; FD18
    LDA B154_8001+1,Y           ; FD1A
    STA $05                     ; FD1D
    BCC LFD2B                   ; FD1F
    LDA B154_8101,Y             ; FD21
    STA $04                     ; FD24
    LDA B154_8102,Y             ; FD26
    STA $05                     ; FD29
LFD2B:
    JSR DrawSpriteRecord        ; FD2B
    RTS                         ; FD2E
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FD2F
    JSR LoadPaletteBlock1       ; FD32
    JSR LoadPaletteBlock2       ; FD35
    JSR LoadPaletteBlock3       ; FD38
    RTS                         ; FD3B
LoadPaletteBlock0:
    LDY #$00                    ; FD3C
    LDX #$00                    ; FD3E
    JSR CopyPaletteBlock        ; FD40
    RTS                         ; FD43
LoadPaletteBlock1:
    LDY #$10                    ; FD44
    LDX #$04                    ; FD46
    JSR CopyPaletteBlock        ; FD48
    RTS                         ; FD4B
LoadPaletteBlock2:
    LDY #$20                    ; FD4C
    LDX #$08                    ; FD4E
    JSR CopyPaletteBlock        ; FD50
    RTS                         ; FD53
LoadPaletteBlock3:
    LDY #$30                    ; FD54
    LDX #$0C                    ; FD56
    JSR CopyPaletteBlock        ; FD58
    RTS                         ; FD5B
CopyPaletteBlock:
    LDA ($04),Y                 ; FD5C
    STA PaletteBytes+16,X       ; FD5E
    INY                         ; FD61
    LDA ($04),Y                 ; FD62
    STA PaletteBytes+17,X       ; FD64
    INY                         ; FD67
    LDA ($04),Y                 ; FD68
    STA PaletteBytes+18,X       ; FD6A
    INY                         ; FD6D
    LDA ($04),Y                 ; FD6E
    STA PaletteBytes+19,X       ; FD70
    INY                         ; FD73
    LDA ($04),Y                 ; FD74
    STA PaletteBytes+48,X       ; FD76
    INY                         ; FD79
    LDA ($04),Y                 ; FD7A
    STA PaletteBytes+49,X       ; FD7C
    INY                         ; FD7F
    LDA ($04),Y                 ; FD80
    STA PaletteBytes+50,X       ; FD82
    INY                         ; FD85
    LDA ($04),Y                 ; FD86
    STA PaletteBytes+51,X       ; FD88
    INY                         ; FD8B
    LDA ($04),Y                 ; FD8C
    STA PaletteBytes+80,X       ; FD8E
    INY                         ; FD91
    LDA ($04),Y                 ; FD92
    STA PaletteBytes+81,X       ; FD94
    INY                         ; FD97
    LDA ($04),Y                 ; FD98
    STA PaletteBytes+82,X       ; FD9A
    INY                         ; FD9D
    LDA ($04),Y                 ; FD9E
    STA PaletteBytes+83,X       ; FDA0
    INY                         ; FDA3
    LDA ($04),Y                 ; FDA4
    STA PaletteBytes+112,X      ; FDA6
    INY                         ; FDA9
    LDA ($04),Y                 ; FDAA
    STA PaletteBytes+113,X      ; FDAC
    INY                         ; FDAF
    LDA ($04),Y                 ; FDB0
    STA PaletteBytes+114,X      ; FDB2
    INY                         ; FDB5
    LDA ($04),Y                 ; FDB6
    STA PaletteBytes+115,X      ; FDB8
    LDA PaletteBuffer,X         ; FDBB
    STA PaletteBytes+16,X       ; FDBE
    RTS                         ; FDC1
ProMain:
    CLD                         ; FDC2
    SEI                         ; FDC3
    LDX #$FF                    ; FDC4
    TXS                         ; FDC6
    LDA #$00                    ; FDC7
    STA PPUCTRL                 ; FDC9
    STA PPUMASK                 ; FDCC
    STA PPUSCROLL               ; FDCF
    STA PPUSCROLL               ; FDD2
    STA VT_TIMER_IRQOFF         ; FDD5
    LDX #$02                    ; FDD8
LFDDA:
    BIT PPUSTATUS               ; FDDA
    BPL LFDDA                   ; FDDD
LFDDF:
    BIT PPUSTATUS               ; FDDF
    BMI LFDDF                   ; FDE2
    DEX                         ; FDE4
    BNE LFDDA                   ; FDE5
    LDA #$C0                    ; FDE7
    STA JOY2                    ; FDE9
    LDX #$00                    ; FDEC
    LDA #$3F                    ; FDEE
    STA PPUADDR                 ; FDF0
    LDA #$00                    ; FDF3
    STA PPUADDR                 ; FDF5
LFDF8:
    LDA #$3F                    ; FDF8
    STA PPUDATA                 ; FDFA
    DEX                         ; FDFD
    BNE LFDF8                   ; FDFE
    LDA #$20                    ; FE00
    STA PPUADDR                 ; FE02
    LDA #$00                    ; FE05
    STA PPUADDR                 ; FE07
    LDX #$00                    ; FE0A
    LDY #$00                    ; FE0C
LFE0E:
    LDA #$00                    ; FE0E
    STA PPUDATA                 ; FE10
    INY                         ; FE13
    BNE LFE0E                   ; FE14
    INX                         ; FE16
    CPX #$10                    ; FE17
    BNE LFE0E                   ; FE19
    LDA #$00                    ; FE1B
    LDX #$00                    ; FE1D
LFE1F:
    STA $00,X                   ; FE1F
    STA OAMBuffer,X             ; FE21
    STA VramQueue,X             ; FE24
    STA PaletteBuffer,X         ; FE27
    STA SndMuteRequest,X        ; FE2A
    STA Level,X                 ; FE2D
    STA PaddleZones,X           ; FE30
    INX                         ; FE33
    BNE LFE1F                   ; FE34
    LDX #$00                    ; FE36
LFE38:
    LDA #$FF                    ; FE38
    STA OAMSprites+1,X          ; FE3A
    TXA                         ; FE3D
    CLC                         ; FE3E
    ADC #$04                    ; FE3F
    TAX                         ; FE41
    BNE LFE38                   ; FE42
    LDA MenuArg2018             ; FE44
    STA Reg2018_Shadow          ; FE47
    LDA MenuArgChrBase          ; FE49
    STA LaunchChrBase           ; FE4C
    LDA MenuArgSubGame          ; FE4E
    STA LaunchSubGame           ; FE51
    LDA #$00                    ; FE53
    STA SND_CHN                 ; FE55
    LDA #<NMIAPPFun             ; FE58
    STA NMIFunPtr               ; FE5A
    LDA #>NMIAPPFun             ; FE5C
    STA NMIFunPtrHi             ; FE5E
    LDA #<LFF56                 ; FE60
    STA IRQFunPtr               ; FE62
    LDA #>LFF56                 ; FE64
    STA IRQFunPtrHi             ; FE66
    LDA #$00                    ; FE68
    STA IRQEnable               ; FE6A
    LDA #$FF                    ; FE6C
    STA PortC000Val             ; FE6E
    LDA #$80                    ; FE70
    STA PPUCTRL                 ; FE72
    LDA #$1E                    ; FE75
    STA PPUMASK                 ; FE77
    CLI                         ; FE7A
LFE7B:
    LDA #$80                    ; FE7B
    STA NMIFlag                 ; FE7D
    LDA #$88                    ; FE7F
    STA PPUCTRL_Shadow          ; FE81
    LDA #$00                    ; FE83
    STA PPUMASK_Shadow          ; FE85
    LDA #$00                    ; FE87
    STA Reg4106_Shadow          ; FE89
    LDA #$FE                    ; FE8B
    STA SndRequest              ; FE8D
    JSR ClrACTFun               ; FE90
    JSR RunGame                 ; FE93
    LDA NMIFlag                 ; FE96
    AND #$7F                    ; FE98
    STA NMIFlag                 ; FE9A
    JSR WaitNMI                 ; FE9C
    JMP LFE7B                   ; FE9F
NMI:
    PHP                         ; FEA2
    PHA                         ; FEA3
    TXA                         ; FEA4
    PHA                         ; FEA5
    TYA                         ; FEA6
    PHA                         ; FEA7
    JSR JmpNMIFunPtr            ; FEA8
    LDA Addr8000Bank            ; FEAB
    PHA                         ; FEAD
    LDA #$04                    ; FEAE
    STA Addr8000Bank            ; FEB0
    JSR MapRom8000              ; FEB2
    JSR UpdateSound             ; FEB5
    PLA                         ; FEB8
    STA Addr8000Bank            ; FEB9
    JSR MapRom8000              ; FEBB
    PLA                         ; FEBE
    TAY                         ; FEBF
    PLA                         ; FEC0
    TAX                         ; FEC1
    PLA                         ; FEC2
    PLP                         ; FEC3
    RTI                         ; FEC4
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FEC5
; data region $2AFEC8-$2AFEC8 (unused): a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr): no branch, call or word reaches $FEC8 (the $C8 $FE pairs at $8977/$8B22 are INY and the next opcode)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FEC9
    LDA #$00                    ; FECC
    STA NmiClearedBytes         ; FECE
    STA NmiClearedBytes+1       ; FED0
    STA NmiClearedBytes+2       ; FED2
    JSR RestartIrqTimer         ; FED4
    LDA PPUCTRL_Shadow          ; FED7
    AND #$7F                    ; FED9
    STA PPUCTRL                 ; FEDB
    LDA PPUMASK_Shadow          ; FEDE
    AND #$E7                    ; FEE0
    STA PPUMASK                 ; FEE2
    LDA NMIFlag                 ; FEE5
    AND #$80                    ; FEE7
    BNE LFF1C                   ; FEE9
    LDA FrameCounter            ; FEEB
    CLC                         ; FEED
    ADC #$01                    ; FEEE
    STA FrameCounter            ; FEF0
    LDA FrameCounterMid         ; FEF2
    ADC #$00                    ; FEF4
    STA FrameCounterMid         ; FEF6
    LDA FrameCounterHi          ; FEF8
    ADC #$00                    ; FEFA
    STA FrameCounterHi          ; FEFC
    JSR WriteChrBanks           ; FEFE
    JSR NmiVramBurst            ; FF01
    JSR NmiVramBurstColumn      ; FF04
    JSR FlushVramQueue          ; FF07
    JSR UploadPalette           ; FF0A
    LDA #$00                    ; FF0D
    STA VT_DMACTRL              ; FF0F
    LDA #$00                    ; FF12
    STA OAMADDR                 ; FF14
    LDA #$02                    ; FF17
    STA OAMDMA                  ; FF19
LFF1C:
    LDA ScrollX                 ; FF1C
    STA PPUSCROLL               ; FF1E
    LDA ScrollY                 ; FF21
    STA PPUSCROLL               ; FF23
    LDA Reg4106_Shadow          ; FF26
    STA VT_4106                 ; FF28
    LDA Reg2010_Shadow          ; FF2B
    STA VT_GFXCTRL1             ; FF2D
    LDA Reg2018_Shadow          ; FF30
    STA VT_CHR_VA18             ; FF32
    LDA PPUCTRL_Shadow          ; FF35
    ORA #$80                    ; FF37
    STA PPUCTRL                 ; FF39
    LDA PPUMASK_Shadow          ; FF3C
    STA PPUMASK                 ; FF3E
    RTS                         ; FF41
IRQ:
    PHP                         ; FF42
    PHA                         ; FF43
    TXA                         ; FF44
    PHA                         ; FF45
    TYA                         ; FF46
    PHA                         ; FF47
    JSR JmpIRQFunPtr            ; FF48
    PLA                         ; FF4B
    TAY                         ; FF4C
    PLA                         ; FF4D
    TAX                         ; FF4E
    PLA                         ; FF4F
    PLP                         ; FF50
    RTI                         ; FF51
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF52
    .byte $60
LFF56:
    LDY #$0A                    ; FF56
LFF58:
    DEY                         ; FF58
    BNE LFF58                   ; FF59
    LDA #$00                    ; FF5B
    STA VT_TIMER_IRQOFF         ; FF5D
    LDA IrqPpuAddrHi            ; FF60
    STA PPUADDR                 ; FF62
    LDA IrqPpuAddrLo            ; FF65
    STA PPUADDR                 ; FF67
    LDA IrqScrollX              ; FF6A
    STA PPUSCROLL               ; FF6C
    LDA IrqScrollY              ; FF6F
    STA PPUSCROLL               ; FF71
    LDA IrqPPUCTRL              ; FF74
    STA PPUCTRL                 ; FF76
    LDA IrqPPUMASK              ; FF79
    STA PPUMASK                 ; FF7B
    RTS                         ; FF7E
; data region $2AFF7F-$2AFFF9 (other): $00 fill between the last routine (RTS at $FF7E) and the NMI/reset/IRQ vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $2AFFFE-$2AFFFF (table): the 6502 IRQ/BRK vector at $FFFE (the word IRQ, after the NMI and reset vectors that the CPU read); the CPU fetches it only on an IRQ or BRK, which no recording had
    .addr IRQ                   ; FFFE
