; Pool Pro -- bank $10F, file $21E000-$21FFFF, CPU $E000-$FFFF
; code 6190 bytes, CPU data 1092, graphics 0, untouched 4567
.segment "BANK_10F"

; data region $21E000-$21E000 (unused): bank 10F $E000: bank ID byte ($0F, the bank's number in the module in 8 KB units, see $218000); nothing reads it
    .byte $0F
LE001:
    .byte $00
LE002:
    .byte $00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF,$CF
    .byte $FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF,$9F
    .byte $FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF,$72
    .byte $FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF,$4B
    .byte $FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF,$2C
    .byte $FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF,$14
    .byte $FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF,$05
    .byte $FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF,$00
    .byte $FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF,$05
    .byte $FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF,$14
    .byte $FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF,$2C
    .byte $FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF,$4B
    .byte $FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF,$72
    .byte $FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF,$9F
    .byte $FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF,$CF
    .byte $FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
LE101:
    .byte $00
LE102:
    .byte $00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00,$31
    .byte $00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00,$61
    .byte $00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00,$8E
    .byte $00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00,$B5
    .byte $00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00,$D4
    .byte $00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00,$EC
    .byte $00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00,$FB
    .byte $00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00,$FF
    .byte $00,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00,$FB
    .byte $00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00,$EC
    .byte $00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00,$D4
    .byte $00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00,$B5
    .byte $00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00,$8E
    .byte $00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00,$61
    .byte $00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00,$31
    .byte $00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
LE201:
    .byte $FF
LE202:
    .byte $00,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00,$FB
    .byte $00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00,$EC
    .byte $00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00,$D4
    .byte $00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00,$B5
    .byte $00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00,$8E
    .byte $00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00,$61
    .byte $00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00,$31
    .byte $00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00,$00
    .byte $00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF,$CF
    .byte $FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF,$9F
    .byte $FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF,$72
    .byte $FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF,$4B
    .byte $FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF,$2C
    .byte $FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF,$14
    .byte $FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF,$05
    .byte $FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
LE301:
    .byte $00
LE302:
    .byte $FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF,$05
    .byte $FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF,$14
    .byte $FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF,$2C
    .byte $FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF,$4B
    .byte $FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF,$72
    .byte $FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF,$9F
    .byte $FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF,$CF
    .byte $FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF,$00
    .byte $00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00,$31
    .byte $00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00,$61
    .byte $00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00,$8E
    .byte $00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00,$B5
    .byte $00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00,$D4
    .byte $00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00,$EC
    .byte $00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00,$FB
    .byte $00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $21E401-$21E501 (unused): bank 10F $E401-$E501: arctangent table, 257 bytes rising from 0 to $20 for the ratio smaller/larger x 256; the same bytes as the aim-angle table at $8E28 of bank 040 (file $080E28), which GetAimAngle ($D929) reads in that game, and as Smart Monkey's $E401; nothing in Pool Pro refers to $E3F0-$E52F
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
; data region $21E502-$21E528 (unused): bank 10F $E502-$E528: five routines on a byte stack at $0600 indexed by $0D, each ending RTS (init, push A, pop, push and pop through Y), the same bytes as the unread ones at $E001 in Fun Moves; no JSR/JMP or pointer to $E502-$E528 in the module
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
    LDA PPUCTRL_Shadow          ; E5B2
    AND #$7F                    ; E5B4
    AND #$FB                    ; E5B6
    STA PPUCTRL                 ; E5B8
    LDA #$3F                    ; E5BB
    STA PPUADDR                 ; E5BD
    LDA #$00                    ; E5C0
    STA PPUADDR                 ; E5C2
    LDA #$0F                    ; E5C5
    STA VT_DMACTRL              ; E5C7
    LDA #$04                    ; E5CA
    STA OAMDMA                  ; E5CC
    RTS                         ; E5CF
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; E5D0
    AND #$7F                    ; E5D2
    AND #$FB                    ; E5D4
    STA PPUCTRL                 ; E5D6
    LDA #$3F                    ; E5D9
    STA PPUADDR                 ; E5DB
    LDA #$01                    ; E5DE
    STA PPUADDR                 ; E5E0
    LDA #$0F                    ; E5E3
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
; data region $21E67B-$21E68A (unused): bank 10F $E67B-$E68A: SetStateMinor ($E67B STA $2E / RTS), NextStateMinor ($E67E) and IncStateMinor ($E688), the kernel routines of docs/kernel.md; nothing in Pool Pro calls them (the same bytes as Smart Monkey $E67B)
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
; data region $21E6B6-$21E6B6 (unused): bank 10F $E6B6: first byte (JSR opcode) of the routine at $E6B6 (JSR $E6CA / LDA $36 / ORA $37 / STA $36 / STA $37 / LDA $34 / ORA $35 / STA $34 / STA $35 / RTS), a kernel wrapper that reads the pads (JSR $E6CA) and merges the two players ($36 = $37 = $36 | $37, $34 = $35 = $34 | $35); nothing reaches it: it follows the RTS at $E6B5, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 100-10F gives $E6B6; the read flag in the log is only the discarded read after the RTS at $E6B5; the bytes after it are noted at $E6B7
    .byte $20
; data region $21E6B7-$21E6C9 (unused): bank 10F $E6B7-$E6C9: the rest of library routine $E6B6 (JSR ReadPadsTwice $E6CA, then $36 = $37 = $36 | $37 and $34 = $35 = $34 | $35, RTS; its first byte is identified); no JSR/JMP operand, word or immediate pair gives $E6B6
    .byte $CA,$E6,$A5,$36,$05,$37,$85,$36,$85,$37,$A5,$34,$05,$35,$85,$34
    .byte $85,$35,$60
ReadPadsTwice:
    LDX #$00                    ; E6CA
    JSR ReadPadsRaw             ; E6CC
    LDX #$02                    ; E6CF
    JSR ReadPadsRaw             ; E6D1
    LDA $00                     ; E6D4
    CMP $02                     ; E6D6
    BNE ClearPads               ; E6D8
    LDA $01                     ; E6DA
    CMP $03                     ; E6DC
    BNE ClearPads               ; E6DE
    LDX #$00                    ; E6E0
    JSR UpdatePadEdges          ; E6E2
    INX                         ; E6E5
UpdatePadEdges:
    LDA $00,X                   ; E6E6
    STA $0F                     ; E6E8
    EOR PadHeld,X               ; E6EA
    AND $00,X                   ; E6EC
    STA PadPressed,X            ; E6EE
    LDA $0F                     ; E6F0
    STA PadHeld,X               ; E6F2
    RTS                         ; E6F4
ClearPads:
    LDA #$00                    ; E6F5
    STA PadHeld                 ; E6F7
    STA PadHeld2                ; E6F9
    STA PadPressed              ; E6FB
    STA PadPressed2             ; E6FD
    RTS                         ; E6FF
ReadPadsRaw:
    LDA #$01                    ; E700
    STA JOY1                    ; E702
    LDA #$00                    ; E705
    STA JOY1                    ; E707
    LDY #$08                    ; E70A
LE70C:
    LDA JOY1                    ; E70C
    AND #$01                    ; E70F
    STA $04                     ; E711
    LSR A                       ; E713
    ORA $04                     ; E714
    LSR A                       ; E716
    ROL $00,X                   ; E717
    LDA JOY2                    ; E719
    AND #$01                    ; E71C
    STA $05                     ; E71E
    LSR A                       ; E720
    ORA $05                     ; E721
    LSR A                       ; E723
    ROL $01,X                   ; E724
    DEY                         ; E726
    BNE LE70C                   ; E727
    RTS                         ; E729
LE72A:
    RTS                         ; E72A
NmiVramBurst:
    LDA MapScrollRequest        ; E72B
    AND #$10                    ; E72D
    BEQ LE72A                   ; E72F
    LDA MapScrollRequest        ; E731
    AND #$EF                    ; E733
    STA MapScrollRequest        ; E735
    LDA PPUCTRL_Shadow          ; E737
    AND #$7F                    ; E739
    AND #$FB                    ; E73B
    STA PPUCTRL                 ; E73D
    TSX                         ; E740
    STX NmiSavedSP              ; E741
    LDX #$FF                    ; E743
    TXS                         ; E745
    LDA MapRowPpuAddr+1         ; E746
    STA PPUADDR                 ; E748
    LDA MapRowPpuAddr           ; E74B
    STA PPUADDR                 ; E74D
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
    PLA                         ; E7C0
    STA PPUDATA                 ; E7C1
    PLA                         ; E7C4
    STA PPUDATA                 ; E7C5
    PLA                         ; E7C8
    STA PPUDATA                 ; E7C9
    PLA                         ; E7CC
    STA PPUDATA                 ; E7CD
    LDX NmiSavedSP              ; E7D0
    TXS                         ; E7D2
    RTS                         ; E7D3
LE7D4:
    RTS                         ; E7D4
NmiVramBurstColumn:
; NMI: if $87 bit 5 is set, pushes a buffered column to the PPU with +32 increment (the column twin of NmiVramBurst)
    LDA MapScrollRequest        ; E7D5
    AND #$20                    ; E7D7
    BEQ LE7D4                   ; E7D9
    LDA MapScrollRequest        ; E7DB
    AND #$DF                    ; E7DD
    STA MapScrollRequest        ; E7DF
    LDA PPUCTRL_Shadow          ; E7E1
    AND #$7F                    ; E7E3
    ORA #$04                    ; E7E5
    STA PPUCTRL                 ; E7E7
    TSX                         ; E7EA
    STX NmiSavedSP              ; E7EB
    LDX #$1F                    ; E7ED
    TXS                         ; E7EF
    LDA MapColPpuAddr+1         ; E7F0
    STA PPUADDR                 ; E7F2
    LDA MapColPpuAddr           ; E7F5
    CLC                         ; E7F7
    ADC #$00                    ; E7F8
    STA PPUADDR                 ; E7FA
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
    PLA                         ; E865
    STA PPUDATA                 ; E866
    PLA                         ; E869
    STA PPUDATA                 ; E86A
    PLA                         ; E86D
    STA PPUDATA                 ; E86E
    PLA                         ; E871
    STA PPUDATA                 ; E872
    LDX NmiSavedSP              ; E875
    TXS                         ; E877
    RTS                         ; E878
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E879
    CLC                         ; E87B
    ADC ScreenOffset            ; E87C
    LSR A                       ; E87E
    LSR A                       ; E87F
    LSR A                       ; E880
    AND #$1F                    ; E881
    STA $04                     ; E883
    LDA #$00                    ; E885
    STA $05                     ; E887
    ASL $04                     ; E889
    ROL $05                     ; E88B
    ASL $04                     ; E88D
    ROL $05                     ; E88F
    ASL $04                     ; E891
    ROL $05                     ; E893
    ASL $04                     ; E895
    ROL $05                     ; E897
    ASL $04                     ; E899
    ROL $05                     ; E89B
    ASL $04                     ; E89D
    ROL $05                     ; E89F
    LDA ScrollX                 ; E8A1
    CLC                         ; E8A3
    ADC CurObjSlot              ; E8A4
    LSR A                       ; E8A6
    LSR A                       ; E8A7
    LSR A                       ; E8A8
    AND #$1F                    ; E8A9
    ASL A                       ; E8AB
    CLC                         ; E8AC
    ADC $04                     ; E8AD
    STA $04                     ; E8AF
    LDA $05                     ; E8B1
    CLC                         ; E8B3
    ADC #$20                    ; E8B4
    STA $05                     ; E8B6
    RTS                         ; E8B8
; data region $21E8B9-$21E8DE (unused): bank 10F $E8B9-$E8DE: library routine $E8B9 (JSR $E879 for the nametable address under the scroll, then a VRAM queue entry at $0300 + $2D: address, count 1, bytes $00/$01; RTS); $E879 is library code that never runs and no JSR/JMP operand, word or immediate pair gives $E8B9
    .byte $20,$79,$E8,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60
ClearPaletteBuffer:
    LDA #$0E                    ; E8DF
    STA $00                     ; E8E1
    LDA #$00                    ; E8E3
    STA $02                     ; E8E5
    LDA #$04                    ; E8E7
    STA $03                     ; E8E9
    LDA #$40                    ; E8EB
    STA $06                     ; E8ED
    LDA #$00                    ; E8EF
    STA $07                     ; E8F1
    JSR FillMemory              ; E8F3
    RTS                         ; E8F6
Multiply8x8:
    LDA #$00                    ; E8F7
    STA $02                     ; E8F9
    LDY #$08                    ; E8FB
LE8FD:
    LSR $00                     ; E8FD
    BCC LE904                   ; E8FF
    CLC                         ; E901
    ADC $01                     ; E902
LE904:
    ROR A                       ; E904
    ROR $02                     ; E905
    DEY                         ; E907
    BNE LE8FD                   ; E908
    STA $03                     ; E90A
    RTS                         ; E90C
Divide32by16:
    LDA #$00                    ; E90D
    STA $06                     ; E90F
    STA $07                     ; E911
    LDY #$20                    ; E913
    CLC                         ; E915
    ROL $00                     ; E916
    ROL $01                     ; E918
    ROL $02                     ; E91A
    ROL $03                     ; E91C
LE91E:
    ROL $06                     ; E91E
    ROL $07                     ; E920
    BCS LE934                   ; E922
    LDA $07                     ; E924
    CMP $05                     ; E926
    BEQ LE92E                   ; E928
    BCC LE941                   ; E92A
    BCS LE934                   ; E92C
LE92E:
    LDA $06                     ; E92E
    CMP $04                     ; E930
    BCC LE941                   ; E932
LE934:
    LDA $06                     ; E934
    SBC $04                     ; E936
    STA $06                     ; E938
    LDA $07                     ; E93A
    SBC $05                     ; E93C
    STA $07                     ; E93E
    SEC                         ; E940
LE941:
    ROL $00                     ; E941
    ROL $01                     ; E943
    ROL $02                     ; E945
    ROL $03                     ; E947
    DEY                         ; E949
    BNE LE91E                   ; E94A
    RTS                         ; E94C
; data region $21E94D-$21E974 (unused): bank 10F $E94D-$E974: library routine $E94D (the word $06/$07 to five decimal digits at $10-$14, dividing by each power of ten with Divide32by16 $E90D), decoding cleanly to RTS; no JSR/JMP operand, word or immediate pair gives $E94D
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$75,$E9,$85,$04,$B9,$7A,$E9,$85,$05,$20,$0D,$E9,$A5,$00,$99
    .byte $10,$00,$C8,$C0,$05,$D0,$DB,$60
; data region $21E975-$21E97E (table): bank 10F $E975-$E97E: low bytes ($E975) and high bytes ($E97A) of 10000, 1000, 100, 10, 1, read by the library routine $E94D (LDA $E975,Y / LDA $E97A,Y, Y = 0-4), which itself never runs (see $21E94D)
    .byte $10,$E8,$64,$0A,$01,$27,$03,$00,$00,$00
; data region $21E97F-$21E994 (unused): bank 10F $E97F-$E994: library routine $E97F (add $0E/$0F to the word at $9C + 2 * $96 / RTS), the same code as $E96F in Smart Monkey; no JSR/JMP or pointer to $E97F
    .byte $A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E,$99,$9C,$00,$B9,$9D,$00
    .byte $65,$0F,$99,$9D,$00,$60
RestartIrqTimer:
; if IRQEnable, writes PortC000Val ($1F) to $4101/$4102; then writes to $4103 + IRQEnable (IRQ off or on)
    LDX IRQEnable               ; E995
    BEQ LE9A1                   ; E997
    LDA PortC000Val             ; E999
    STA VT_TIMER_PRELOAD        ; E99B
    STA VT_TIMER_RELOAD         ; E99E
LE9A1:
    LDA #$00                    ; E9A1
    STA VT_TIMER_IRQOFF,X       ; E9A3
    RTS                         ; E9A6
DrawSpriteAt:
    PHA                         ; E9A7
    STX SprDrawX                ; E9A8
    STY SprDrawY                ; E9AA
    LDA #$0C                    ; E9AC
    STA SprChrSetup             ; E9AE
    PLA                         ; E9B0
    JSR DrawSpriteByIndex       ; E9B1
    RTS                         ; E9B4
LoadStageNumber:
    STA StageNumber             ; E9B5
    LDA #$00                    ; E9B7
    STA StageStartNametable     ; E9B9
    JSR LoadStage               ; E9BB
    RTS                         ; E9BE
    STA MapNumber               ; E9BF
    LDA CameraY+1               ; E9C1
    STA CamScreenRow            ; E9C3
    LDA CameraY                 ; E9C5
    LSR A                       ; E9C7
    LSR A                       ; E9C8
    LSR A                       ; E9C9
    LSR A                       ; E9CA
    STA CamMetaRow              ; E9CB
    LDA CameraX+1               ; E9CD
    STA CamScreenCol            ; E9CF
    LDA CameraX                 ; E9D1
    LSR A                       ; E9D3
    LSR A                       ; E9D4
    LSR A                       ; E9D5
    LSR A                       ; E9D6
    STA CamMetaCol              ; E9D7
    JSR LoadMap                 ; E9D9
    RTS                         ; E9DC
; data region $21E9DD-$21E9DF (unused): bank 10F $E9DD-$E9DF: a JMP $F476 after the RTS of the map loader at $E9BF; no JSR/JMP operand, word or immediate pair gives $E9DD (Smart Monkey $E9D1)
    .byte $4C,$76,$F4
ScreenOn:
    LDA PPUMASK_Shadow          ; E9E0
    ORA #$1E                    ; E9E2
    STA PPUMASK_Shadow          ; E9E4
    RTS                         ; E9E6
ScreenOff:
    JSR ClearPaletteBuffer      ; E9E7
    LDA PPUMASK_Shadow          ; E9EA
    AND #$F7                    ; E9EC
    AND #$EF                    ; E9EE
    STA PPUMASK_Shadow          ; E9F0
    RTS                         ; E9F2
SetSprites8x16:
    LDA PPUCTRL_Shadow          ; E9F3
    ORA #$20                    ; E9F5
    STA PPUCTRL_Shadow          ; E9F7
    RTS                         ; E9F9
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; E9FA
    AND #$DF                    ; E9FC
    STA PPUCTRL_Shadow          ; E9FE
    RTS                         ; EA00
; data region $21EA01-$21EA0A (unused): bank 10F $EA01-$EA0A: library routines $EA01 (LDA #$FE / STA $05CD / RTS) and $EA07 (STA $05CD / RTS); nothing calls them (Smart Monkey $E9F5)
    .byte $A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
JmpClrACTFun:
; JMP ClrACTFun
    JMP ClrACTFun               ; EA0B
JmpReadPadsTwice:
; JMP ReadPadsTwice
    JMP ReadPadsTwice           ; EA0E
EndFrame:
    JSR RandomNext              ; EA11
    LDA PadPressed              ; EA14
    BEQ LEA1B                   ; EA16
    JSR RandomNext              ; EA18
LEA1B:
    LDA NMIFlag                 ; EA1B
    AND #$7F                    ; EA1D
    STA NMIFlag                 ; EA1F
    JSR WaitNMI                 ; EA21
    LDA NMIFlag                 ; EA24
    ORA #$80                    ; EA26
    STA NMIFlag                 ; EA28
    RTS                         ; EA2A
LoadStage:
    LDA #$00                    ; EA2B
    STA MapScrollRequest        ; EA2D
    LDA PPUCTRL_Shadow          ; EA2F
    AND #$7F                    ; EA31
    STA PPUCTRL                 ; EA33
    LDA PPUMASK_Shadow          ; EA36
    AND #$F7                    ; EA38
    AND #$EF                    ; EA3A
    STA PPUMASK                 ; EA3C
    JSR ClearPaletteBuffer      ; EA3F
    JSR WaitVBlankStart         ; EA42
    JSR UploadPalette           ; EA45
    LDA Reg4106_Shadow          ; EA48
    STA VT_4106                 ; EA4A
    LDA StageNumber             ; EA4D
    ASL A                       ; EA4F
    TAY                         ; EA50
    LDA LC001,Y                 ; EA51
    STA $04                     ; EA54
    LDA LC001+1,Y               ; EA56
    STA $05                     ; EA59
    BCC LEA67                   ; EA5B
    LDA LC101,Y                 ; EA5D
    STA $04                     ; EA60
    LDA LC102,Y                 ; EA62
    STA $05                     ; EA65
LEA67:
    LDY #$00                    ; EA67
    LDA ($04),Y                 ; EA69
    STA StageLayout             ; EA6B
    INY                         ; EA6D
    LDA ($04),Y                 ; EA6E
    STA StageGfxBits            ; EA70
    INY                         ; EA72
    LDA ($04),Y                 ; EA73
    STA StageRecordByte2        ; EA75
    INY                         ; EA77
    LDA ($04),Y                 ; EA78
    STA StageRecordByte3        ; EA7A
    INY                         ; EA7C
    LDA ($04),Y                 ; EA7D
    STA StageChrBank0           ; EA7F
    INY                         ; EA81
    LDA ($04),Y                 ; EA82
    STA StageChrBank1           ; EA84
    INY                         ; EA86
    LDA ($04),Y                 ; EA87
    STA StageChrHiBits          ; EA89
    INY                         ; EA8B
    LDA ($04),Y                 ; EA8C
    STA StageRecordByte7        ; EA8E
    INY                         ; EA90
    LDA ($04),Y                 ; EA91
    STA StageFirstScreen        ; EA93
    INY                         ; EA95
    LDA ($04),Y                 ; EA96
    STA StageFirstScreen+1      ; EA98
    INY                         ; EA9A
    LDA ($04),Y                 ; EA9B
    STA StagePalettePtr         ; EA9D
    INY                         ; EA9F
    LDA ($04),Y                 ; EAA0
    STA StagePalettePtr+1       ; EAA2
    LDA Reg2010_Shadow          ; EAA4
    AND #$6D                    ; EAA6
    ORA #$04                    ; EAA8
    ORA StageGfxBits            ; EAAA
    STA Reg2010_Shadow          ; EAAC
    STA VT_GFXCTRL1             ; EAAE
    LDA Reg2010_Shadow          ; EAB1
    AND #$10                    ; EAB3
    BEQ LEACD                   ; EAB5
    LDA LaunchChrBase           ; EAB7
    CLC                         ; EAB9
    ADC #$00                    ; EABA
    ASL A                       ; EABC
    CLC                         ; EABD
    ADC StageChrBank0           ; EABE
    STA StageChrBank0           ; EAC0
    LDA LaunchChrBase           ; EAC2
    CLC                         ; EAC4
    ADC #$00                    ; EAC5
    ASL A                       ; EAC7
    CLC                         ; EAC8
    ADC StageChrBank1           ; EAC9
    STA StageChrBank1           ; EACB
LEACD:
    LDA Reg2010_Shadow          ; EACD
    AND #$10                    ; EACF
    BNE LEAEF                   ; EAD1
    LDA LaunchChrBase           ; EAD3
    CLC                         ; EAD5
    ADC #$00                    ; EAD6
    ASL A                       ; EAD8
    ASL A                       ; EAD9
    ASL A                       ; EADA
    ASL A                       ; EADB
    CLC                         ; EADC
    ADC StageChrBank0           ; EADD
    STA StageChrBank0           ; EADF
    LDA LaunchChrBase           ; EAE1
    CLC                         ; EAE3
    ADC #$00                    ; EAE4
    ASL A                       ; EAE6
    ASL A                       ; EAE7
    ASL A                       ; EAE8
    ASL A                       ; EAE9
    CLC                         ; EAEA
    ADC StageChrBank1           ; EAEB
    STA StageChrBank1           ; EAED
LEAEF:
    LDA StageChrBank0           ; EAEF
    STA ChrBank0000             ; EAF1
    LDA StageChrBank1           ; EAF3
    STA ChrBank0800             ; EAF5
    JSR WriteChrBanks           ; EAF7
    LDA Reg2018_Shadow          ; EAFA
    AND #$F7                    ; EAFC
    ORA StageChrHiBits          ; EAFE
    STA Reg2018_Shadow          ; EB00
    STA VT_CHR_VA18             ; EB02
    JSR DrawStageNametables     ; EB05
    LDA StagePalettePtr         ; EB08
    STA $04                     ; EB0A
    LDA StagePalettePtr+1       ; EB0C
    STA $05                     ; EB0E
    LDY #$00                    ; EB10
    LDX #$00                    ; EB12
LEB14:
    LDA ($04),Y                 ; EB14
    STA PaletteBuffer,X         ; EB16
    INY                         ; EB19
    LDA ($04),Y                 ; EB1A
    STA PaletteBytes+128,X      ; EB1C
    INY                         ; EB1F
    INX                         ; EB20
    CPX #$10                    ; EB21
    BNE LEB14                   ; EB23
    LDX #$00                    ; EB25
LEB27:
    LDA ($04),Y                 ; EB27
    STA PaletteBytes+32,X       ; EB29
    INY                         ; EB2C
    LDA ($04),Y                 ; EB2D
    STA PaletteBytes+160,X      ; EB2F
    INY                         ; EB32
    INX                         ; EB33
    CPX #$10                    ; EB34
    BNE LEB27                   ; EB36
    LDX #$00                    ; EB38
LEB3A:
    LDA ($04),Y                 ; EB3A
    STA PaletteBytes+64,X       ; EB3C
    INY                         ; EB3F
    LDA ($04),Y                 ; EB40
    STA PaletteBytes+192,X      ; EB42
    INY                         ; EB45
    INX                         ; EB46
    CPX #$10                    ; EB47
    BNE LEB3A                   ; EB49
    LDX #$00                    ; EB4B
LEB4D:
    LDA ($04),Y                 ; EB4D
    STA PaletteBytes+96,X       ; EB4F
    INY                         ; EB52
    LDA ($04),Y                 ; EB53
    STA PaletteBytes+224,X      ; EB55
    INY                         ; EB58
    INX                         ; EB59
    CPX #$10                    ; EB5A
    BNE LEB4D                   ; EB5C
    LDA PaletteBuffer           ; EB5E
    STA PaletteBytes+8          ; EB61
    STA PaletteBytes+16         ; EB64
    STA PaletteBytes+24         ; EB67
    LDA StageStartNametable     ; EB6A
    AND #$03                    ; EB6C
    STA $0F                     ; EB6E
    LDA PPUCTRL_Shadow          ; EB70
    AND #$FC                    ; EB72
    ORA $0F                     ; EB74
    STA PPUCTRL_Shadow          ; EB76
    LDA StageStartScrollY       ; EB78
    AND #$0F                    ; EB7A
    ASL A                       ; EB7C
    ASL A                       ; EB7D
    ASL A                       ; EB7E
    ASL A                       ; EB7F
    STA ScrollY                 ; EB80
    LDA StageStartScrollX       ; EB82
    AND #$0F                    ; EB84
    ASL A                       ; EB86
    ASL A                       ; EB87
    ASL A                       ; EB88
    ASL A                       ; EB89
    STA ScrollX                 ; EB8A
    LDA StageStartScrollY       ; EB8C
    AND #$10                    ; EB8E
    LSR A                       ; EB90
    LSR A                       ; EB91
    LSR A                       ; EB92
    STA $0F                     ; EB93
    LDA StageStartScrollX       ; EB95
    AND #$10                    ; EB97
    LSR A                       ; EB99
    LSR A                       ; EB9A
    LSR A                       ; EB9B
    LSR A                       ; EB9C
    ORA $0F                     ; EB9D
    CLC                         ; EB9F
    ADC #$00                    ; EBA0
    AND #$03                    ; EBA2
    STA $0F                     ; EBA4
    LDA PPUCTRL_Shadow          ; EBA6
    AND #$FC                    ; EBA8
    ORA $0F                     ; EBAA
    STA PPUCTRL_Shadow          ; EBAC
    JSR WaitVBlankStart         ; EBAE
    JSR UploadPalette           ; EBB1
    LDA ScrollX                 ; EBB4
    STA PPUSCROLL               ; EBB6
    LDA ScrollY                 ; EBB9
    STA PPUSCROLL               ; EBBB
    LDA Reg2010_Shadow          ; EBBE
    STA VT_GFXCTRL1             ; EBC0
    LDA PPUCTRL_Shadow          ; EBC3
    STA PPUCTRL                 ; EBC5
    LDA PPUMASK_Shadow          ; EBC8
    STA PPUMASK                 ; EBCA
    RTS                         ; EBCD
DrawStageNametables:
    LDA StageLayout             ; EBCE
    AND #$03                    ; EBD0
    JSR JumpTableA              ; EBD2
    .word DrawNametablesLayout0 ; EBD5
    .word DrawNametablesLayout1 ; EBD7
; data region $21EBD9-$21EBDC (table): jump table of 4 words after JSR JumpTableA at $EBD2 (bank 10F), entries 2,3 not taken in recorded play; their targets $EC0C, $EC2B decoded as code
    .word DrawNametablesLayout2 ; EBD9
    .word DrawNametablesLayout3 ; EBDB
DrawNametablesLayout0:
    LDA #$00                    ; EBDD
    STA ScreenOffset            ; EBDF
    LDA #$00                    ; EBE1
    STA $00                     ; EBE3
    LDA #$20                    ; EBE5
    STA $01                     ; EBE7
    JSR DrawNametable           ; EBE9
    RTS                         ; EBEC
DrawNametablesLayout1:
    LDA #$00                    ; EBED
    STA ScreenOffset            ; EBEF
    LDA #$00                    ; EBF1
    STA $00                     ; EBF3
    LDA #$20                    ; EBF5
    STA $01                     ; EBF7
    JSR DrawNametable           ; EBF9
    LDA #$01                    ; EBFC
    STA ScreenOffset            ; EBFE
    LDA #$00                    ; EC00
    STA $00                     ; EC02
    LDA #$2C                    ; EC04
    STA $01                     ; EC06
    JSR DrawNametable           ; EC08
    RTS                         ; EC0B
DrawNametablesLayout2:
    LDA #$00                    ; EC0C
    STA ScreenOffset            ; EC0E
    LDA #$00                    ; EC10
    STA $00                     ; EC12
    LDA #$20                    ; EC14
    STA $01                     ; EC16
    JSR DrawNametable           ; EC18
    LDA #$01                    ; EC1B
    STA ScreenOffset            ; EC1D
    LDA #$00                    ; EC1F
    STA $00                     ; EC21
    LDA #$2C                    ; EC23
    STA $01                     ; EC25
    JSR DrawNametable           ; EC27
    RTS                         ; EC2A
DrawNametablesLayout3:
    LDA #$00                    ; EC2B
    STA ScreenOffset            ; EC2D
    LDA #$00                    ; EC2F
    STA $00                     ; EC31
    LDA #$20                    ; EC33
    STA $01                     ; EC35
    JSR DrawNametable           ; EC37
    RTS                         ; EC3A
DrawNametable:
    LDA StageFirstScreen        ; EC3B
    CLC                         ; EC3D
    ADC ScreenOffset            ; EC3E
    STA $06                     ; EC40
    LDA StageFirstScreen+1      ; EC42
    ADC #$00                    ; EC44
    STA $07                     ; EC46
    LSR $06                     ; EC48
    ROR $07                     ; EC4A
    LSR $06                     ; EC4C
    ROR $07                     ; EC4E
    LSR $06                     ; EC50
    ROR $07                     ; EC52
    LDA #$09                    ; EC54
    CLC                         ; EC56
    ADC $06                     ; EC57
    STA $02                     ; EC59
    LDA #$00                    ; EC5B
    CLC                         ; EC5D
    ADC $07                     ; EC5E
    STA $03                     ; EC60
    LDA $02                     ; EC62
    STA Addr8000Bank            ; EC64
    JSR MapRom8000              ; EC66
    LDA StageFirstScreen        ; EC69
    CLC                         ; EC6B
    ADC ScreenOffset            ; EC6C
    AND #$07                    ; EC6E
    STA $07                     ; EC70
    LDA StageFirstScreen+1      ; EC72
    ADC #$00                    ; EC74
    STA $06                     ; EC76
    ASL $07                     ; EC78
    ASL $07                     ; EC7A
    LDA $07                     ; EC7C
    CLC                         ; EC7E
    ADC #$80                    ; EC7F
    STA $05                     ; EC81
    LDA $06                     ; EC83
    STA $04                     ; EC85
    LDA $01                     ; EC87
    STA PPUADDR                 ; EC89
    LDA $00                     ; EC8C
    STA PPUADDR                 ; EC8E
    LDA #$00                    ; EC91
    STA $06                     ; EC93
    LDA #$04                    ; EC95
    STA $07                     ; EC97
    LDY #$00                    ; EC99
LEC9B:
    LDA ($04),Y                 ; EC9B
    STA PPUDATA                 ; EC9D
    LDA $04                     ; ECA0
    CLC                         ; ECA2
    ADC #$01                    ; ECA3
    STA $04                     ; ECA5
    LDA $05                     ; ECA7
    ADC #$00                    ; ECA9
    STA $05                     ; ECAB
    LDA $06                     ; ECAD
    SEC                         ; ECAF
    SBC #$01                    ; ECB0
    STA $06                     ; ECB2
    LDA $07                     ; ECB4
    SBC #$00                    ; ECB6
    STA $07                     ; ECB8
    LDA $06                     ; ECBA
    ORA $07                     ; ECBC
    BNE LEC9B                   ; ECBE
    LDA $04                     ; ECC0
    SEC                         ; ECC2
    SBC #$40                    ; ECC3
    STA $04                     ; ECC5
    LDA $05                     ; ECC7
    SBC #$00                    ; ECC9
    STA $05                     ; ECCB
    LDA $01                     ; ECCD
    AND #$04                    ; ECCF
    STA $00                     ; ECD1
    LDA $01                     ; ECD3
    AND #$08                    ; ECD5
    LSR A                       ; ECD7
    ORA $00                     ; ECD8
    ASL A                       ; ECDA
    ASL A                       ; ECDB
    ASL A                       ; ECDC
    ASL A                       ; ECDD
    TAX                         ; ECDE
    LDY #$00                    ; ECDF
LECE1:
    LDA ($04),Y                 ; ECE1
    STA AttrTableCopy,X         ; ECE3
    INX                         ; ECE6
    INY                         ; ECE7
    CPY #$40                    ; ECE8
    BNE LECE1                   ; ECEA
    RTS                         ; ECEC
QueueScreenBlock:
    TYA                         ; ECED
    PHA                         ; ECEE
    TXA                         ; ECEF
    PHA                         ; ECF0
    LDA Addr8000Bank            ; ECF1
    PHA                         ; ECF3
    LDA $05                     ; ECF4
    LSR A                       ; ECF6
    LSR A                       ; ECF7
    CLC                         ; ECF8
    ADC StageFirstScreen        ; ECF9
    LSR A                       ; ECFB
    LSR A                       ; ECFC
    LSR A                       ; ECFD
    CLC                         ; ECFE
    ADC #$09                    ; ECFF
    STA Addr8000Bank            ; ED01
    JSR MapRom8000              ; ED03
    LDA $05                     ; ED06
    AND #$03                    ; ED08
    STA $01                     ; ED0A
    LDA $05                     ; ED0C
    LSR A                       ; ED0E
    LSR A                       ; ED0F
    CLC                         ; ED10
    ADC StageFirstScreen        ; ED11
    AND #$07                    ; ED13
    ASL A                       ; ED15
    ASL A                       ; ED16
    CLC                         ; ED17
    ADC $01                     ; ED18
    CLC                         ; ED1A
    ADC #$80                    ; ED1B
    STA $05                     ; ED1D
    LDA $03                     ; ED1F
    CLC                         ; ED21
    AND #$0F                    ; ED22
    ADC #$20                    ; ED24
    STA $03                     ; ED26
    LDX #$00                    ; ED28
LED2A:
    LDY #$00                    ; ED2A
    TXA                         ; ED2C
    PHA                         ; ED2D
    LDX VramQueueWrite          ; ED2E
    LDA $03                     ; ED30
    STA VramQueue,X             ; ED32
    INX                         ; ED35
    LDA $02                     ; ED36
    STA VramQueue,X             ; ED38
    INX                         ; ED3B
    LDA $06                     ; ED3C
    SEC                         ; ED3E
    SBC #$01                    ; ED3F
    ORA #$40                    ; ED41
    STA VramQueue,X             ; ED43
    INX                         ; ED46
LED47:
    LDA ($04),Y                 ; ED47
    STA VramQueue,X             ; ED49
    INX                         ; ED4C
    INY                         ; ED4D
    CPY $06                     ; ED4E
    BNE LED47                   ; ED50
    STX VramQueueWrite          ; ED52
    PLA                         ; ED54
    TAX                         ; ED55
    LDA $04                     ; ED56
    CLC                         ; ED58
    ADC #$20                    ; ED59
    STA $04                     ; ED5B
    LDA $05                     ; ED5D
    ADC #$00                    ; ED5F
    STA $05                     ; ED61
    LDA $02                     ; ED63
    CLC                         ; ED65
    ADC #$20                    ; ED66
    STA $02                     ; ED68
    LDA $03                     ; ED6A
    ADC #$00                    ; ED6C
    STA $03                     ; ED6E
    INX                         ; ED70
    CPX $07                     ; ED71
    BNE LED2A                   ; ED73
    PLA                         ; ED75
    STA Addr8000Bank            ; ED76
    JSR MapRom8000              ; ED78
    PLA                         ; ED7B
    TAX                         ; ED7C
    PLA                         ; ED7D
    TAY                         ; ED7E
    RTS                         ; ED7F
QueueScreenBlock_2:
    TYA                         ; ED80
    PHA                         ; ED81
    TXA                         ; ED82
    PHA                         ; ED83
    LDA Addr8000Bank            ; ED84
    PHA                         ; ED86
    LDA $05                     ; ED87
    LSR A                       ; ED89
    LSR A                       ; ED8A
    CLC                         ; ED8B
    ADC StageFirstScreen        ; ED8C
    LSR A                       ; ED8E
    LSR A                       ; ED8F
    LSR A                       ; ED90
    CLC                         ; ED91
    ADC #$09                    ; ED92
    STA Addr8000Bank            ; ED94
    JSR MapRom8000              ; ED96
    LDX #$00                    ; ED99
CopyScreenAttributeRow:
    LDY #$00                    ; ED9B
CopyScreenAttribute:
    TYA                         ; ED9D
    PHA                         ; ED9E
    STA ScreenOffset            ; ED9F
    CLC                         ; EDA1
    ADC $04                     ; EDA2
    STA $00                     ; EDA4
    LDA $05                     ; EDA6
    ADC #$00                    ; EDA8
    AND #$03                    ; EDAA
    STA $01                     ; EDAC
    LSR $01                     ; EDAE
    ROR $00                     ; EDB0
    LSR $01                     ; EDB2
    ROR $00                     ; EDB4
    LSR $01                     ; EDB6
    ROR $00                     ; EDB8
    LSR $01                     ; EDBA
    ROR $00                     ; EDBC
    LSR $01                     ; EDBE
    ROR $00                     ; EDC0
    LSR $01                     ; EDC2
    ROR $00                     ; EDC4
    LSR $01                     ; EDC6
    ROR $00                     ; EDC8
    ASL $00                     ; EDCA
    ASL $00                     ; EDCC
    ASL $00                     ; EDCE
    LDA $04                     ; EDD0
    CLC                         ; EDD2
    ADC ScreenOffset            ; EDD3
    AND #$1F                    ; EDD5
    LSR A                       ; EDD7
    LSR A                       ; EDD8
    CLC                         ; EDD9
    ADC $00                     ; EDDA
    CLC                         ; EDDC
    ADC #$C0                    ; EDDD
    STA $00                     ; EDDF
    LDA #$03                    ; EDE1
    STA $01                     ; EDE3
    LDA $05                     ; EDE5
    LSR A                       ; EDE7
    LSR A                       ; EDE8
    CLC                         ; EDE9
    ADC StageFirstScreen        ; EDEA
    AND #$07                    ; EDEC
    ASL A                       ; EDEE
    ASL A                       ; EDEF
    CLC                         ; EDF0
    ADC $01                     ; EDF1
    CLC                         ; EDF3
    ADC #$80                    ; EDF4
    STA $01                     ; EDF6
    LDY #$00                    ; EDF8
    LDA ($00),Y                 ; EDFA
    STA $0E                     ; EDFC
    LDA $04                     ; EDFE
    CLC                         ; EE00
    ADC ScreenOffset            ; EE01
    AND #$40                    ; EE03
    LSR A                       ; EE05
    LSR A                       ; EE06
    LSR A                       ; EE07
    LSR A                       ; EE08
    LSR A                       ; EE09
    STA $0F                     ; EE0A
    LDA $04                     ; EE0C
    CLC                         ; EE0E
    ADC ScreenOffset            ; EE0F
    AND #$02                    ; EE11
    LSR A                       ; EE13
    CLC                         ; EE14
    ADC $0F                     ; EE15
    TAY                         ; EE17
    LDA $0E                     ; EE18
    AND LEF12,Y                 ; EE1A
CopyScreenAttributeShift:
    CPY #$00                    ; EE1D
    BEQ LEE27                   ; EE1F
    LSR A                       ; EE21
    LSR A                       ; EE22
    DEY                         ; EE23
    JMP CopyScreenAttributeShift; EE24
LEE27:
    STA $0F                     ; EE27
    PLA                         ; EE29
    TAY                         ; EE2A
    CLC                         ; EE2B
    ADC $02                     ; EE2C
    STA $00                     ; EE2E
    LDA $03                     ; EE30
    ADC #$00                    ; EE32
    AND #$03                    ; EE34
    STA $01                     ; EE36
    TXA                         ; EE38
    PHA                         ; EE39
    TYA                         ; EE3A
    PHA                         ; EE3B
    LSR $01                     ; EE3C
    ROR $00                     ; EE3E
    LSR $01                     ; EE40
    ROR $00                     ; EE42
    LSR $01                     ; EE44
    ROR $00                     ; EE46
    LSR $01                     ; EE48
    ROR $00                     ; EE4A
    LSR $01                     ; EE4C
    ROR $00                     ; EE4E
    LSR $01                     ; EE50
    ROR $00                     ; EE52
    LSR $01                     ; EE54
    ROR $00                     ; EE56
    ASL $00                     ; EE58
    ASL $00                     ; EE5A
    ASL $00                     ; EE5C
    LDA $02                     ; EE5E
    CLC                         ; EE60
    ADC ScreenOffset            ; EE61
    AND #$1F                    ; EE63
    LSR A                       ; EE65
    LSR A                       ; EE66
    CLC                         ; EE67
    ADC $00                     ; EE68
    STA $00                     ; EE6A
    LDA $03                     ; EE6C
    AND #$04                    ; EE6E
    ASL A                       ; EE70
    ASL A                       ; EE71
    ASL A                       ; EE72
    ASL A                       ; EE73
    CLC                         ; EE74
    ADC $00                     ; EE75
    TAX                         ; EE77
    LDA $03                     ; EE78
    AND #$FC                    ; EE7A
    CLC                         ; EE7C
    ADC #$03                    ; EE7D
    CLC                         ; EE7F
    ADC #$20                    ; EE80
    STA $01                     ; EE82
    LDA $00                     ; EE84
    CLC                         ; EE86
    ADC #$C0                    ; EE87
    STA $00                     ; EE89
    LDA $02                     ; EE8B
    CLC                         ; EE8D
    ADC ScreenOffset            ; EE8E
    AND #$40                    ; EE90
    LSR A                       ; EE92
    LSR A                       ; EE93
    LSR A                       ; EE94
    LSR A                       ; EE95
    LSR A                       ; EE96
    STA $0E                     ; EE97
    LDA $02                     ; EE99
    CLC                         ; EE9B
    ADC ScreenOffset            ; EE9C
    AND #$02                    ; EE9E
    LSR A                       ; EEA0
    CLC                         ; EEA1
    ADC $0E                     ; EEA2
    ASL A                       ; EEA4
    ASL A                       ; EEA5
    CLC                         ; EEA6
    ADC $0F                     ; EEA7
    TAY                         ; EEA9
    LDA AttrTableCopy,X         ; EEAA
    AND LEF26,Y                 ; EEAD
    ORA LEF16,Y                 ; EEB0
    STA AttrTableCopy,X         ; EEB3
    LDA AttrTableCopy,X         ; EEB6
    STA $0E                     ; EEB9
    LDX VramQueueWrite          ; EEBB
    LDA $01                     ; EEBD
    STA VramQueue,X             ; EEBF
    INX                         ; EEC2
    LDA $00                     ; EEC3
    STA VramQueue,X             ; EEC5
    INX                         ; EEC8
    LDA #$40                    ; EEC9
    STA VramQueue,X             ; EECB
    INX                         ; EECE
    LDA $0E                     ; EECF
    STA VramQueue,X             ; EED1
    INX                         ; EED4
    STX VramQueueWrite          ; EED5
    PLA                         ; EED7
    TAY                         ; EED8
    PLA                         ; EED9
    TAX                         ; EEDA
    INY                         ; EEDB
    INY                         ; EEDC
    CPY $06                     ; EEDD
    BEQ LEEE4                   ; EEDF
    JMP CopyScreenAttribute     ; EEE1
LEEE4:
    LDA $04                     ; EEE4
    CLC                         ; EEE6
    ADC #$40                    ; EEE7
    STA $04                     ; EEE9
    LDA $05                     ; EEEB
    ADC #$00                    ; EEED
    STA $05                     ; EEEF
    LDA $02                     ; EEF1
    CLC                         ; EEF3
    ADC #$40                    ; EEF4
    STA $02                     ; EEF6
    LDA $03                     ; EEF8
    ADC #$00                    ; EEFA
    STA $03                     ; EEFC
    INX                         ; EEFE
    INX                         ; EEFF
    CPX $07                     ; EF00
    BEQ LEF07                   ; EF02
    JMP CopyScreenAttributeRow  ; EF04
LEF07:
    PLA                         ; EF07
    STA Addr8000Bank            ; EF08
    JSR MapRom8000              ; EF0A
    PLA                         ; EF0D
    TAX                         ; EF0E
    PLA                         ; EF0F
    TAY                         ; EF10
    RTS                         ; EF11
LEF12:
; data region $21EF12-$21EF12 (table): bank 10F $EF12: entry 0 ($03) of the 4-byte attribute mask table at $EF12 ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EF12,Y at $EE1A in the attribute part of the kernel's screen block routine $ED80-$EF11 with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EE03, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EE11): Y = 0 is the top-left quadrant; the routine runs in this game (JSR $ED80 at 10D:$A4FB, 10D:$A534, 10D:$B211 and 9 more is executed in the recordings, and entries 1-3 at $EF13 have real read flags), so this entry is read by the same instruction whenever a copied cell is a top-left quadrant; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $EF11 sets it too
    .byte $03,$0C,$30,$C0
LEF16:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10
; data region $21EF20-$21EF24 (table): attribute ORA mask table, 16 entries, read by ORA $EF16,Y at $EEB0 with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $20,$30,$00,$40,$80,$C0
LEF26:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF
; data region $21EF30-$21EF34 (table): attribute AND mask table, 16 entries, read by AND $EF26,Y at $EEAD with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; EF36
    AND #$7F                    ; EF38
    STA PPUCTRL                 ; EF3A
    LDA PPUMASK_Shadow          ; EF3D
    AND #$F7                    ; EF3F
    AND #$EF                    ; EF41
    STA PPUMASK                 ; EF43
    JSR ClearPaletteBuffer      ; EF46
    JSR WaitVBlankStart         ; EF49
    JSR UploadPalette           ; EF4C
    LDA Reg4106_Shadow          ; EF4F
    STA VT_4106                 ; EF51
    LDA MapNumber               ; EF54
    ASL A                       ; EF56
    TAY                         ; EF57
    LDA StartGameBank,Y         ; EF58
    STA $04                     ; EF5B
    LDA StartGameBank+1,Y       ; EF5D
    STA $05                     ; EF60
    BCC LEF6E                   ; EF62
    LDA LC453+2,Y               ; EF64
    STA $04                     ; EF67
    LDA LC456,Y                 ; EF69
    STA $05                     ; EF6C
LEF6E:
    LDY #$00                    ; EF6E
    LDA ($04),Y                 ; EF70
    STA MapBank                 ; EF72
    INY                         ; EF74
    LDA ($04),Y                 ; EF75
    STA MapGfxBits              ; EF77
    INY                         ; EF79
    LDA ($04),Y                 ; EF7A
    STA $00                     ; EF7C
    INY                         ; EF7E
    LDA ($04),Y                 ; EF7F
    STA $01                     ; EF81
    LDA MapBank                 ; EF83
    STA Addr8000Bank            ; EF85
    JSR MapRom8000              ; EF87
    LDY #$00                    ; EF8A
    LDA ($00),Y                 ; EF8C
    STA MapHeight               ; EF8E
    INY                         ; EF90
    LDA ($00),Y                 ; EF91
    STA MapWidth                ; EF93
    INY                         ; EF95
    LDA ($00),Y                 ; EF96
    STA MapBottomLimit          ; EF98
    INY                         ; EF9A
    LDA ($00),Y                 ; EF9B
    STA MapBottomLimit+1        ; EF9D
    INY                         ; EF9F
    LDA ($00),Y                 ; EFA0
    STA MapRightLimit           ; EFA2
    INY                         ; EFA4
    LDA ($00),Y                 ; EFA5
    STA MapRightLimit+1         ; EFA7
    INY                         ; EFA9
    LDA ($00),Y                 ; EFAA
    STA MapChrBank0             ; EFAC
    INY                         ; EFAE
    LDA ($00),Y                 ; EFAF
    STA MapChrBank1             ; EFB1
    INY                         ; EFB3
    LDA ($00),Y                 ; EFB4
    STA MapChrHiBits            ; EFB6
    INY                         ; EFB8
    LDA ($00),Y                 ; EFB9
    STA MapHeaderByte           ; EFBB
    INY                         ; EFBD
    LDA ($00),Y                 ; EFBE
    STA MapScreenTable          ; EFC0
    INY                         ; EFC2
    LDA ($00),Y                 ; EFC3
    STA MapScreenTable+1        ; EFC5
    INY                         ; EFC7
    LDA ($00),Y                 ; EFC8
    STA MapMetatileTable        ; EFCA
    INY                         ; EFCC
    LDA ($00),Y                 ; EFCD
    STA MapMetatileTable+1      ; EFCF
    INY                         ; EFD1
    LDA ($00),Y                 ; EFD2
    STA MapPalettePtr           ; EFD4
    INY                         ; EFD6
    LDA ($00),Y                 ; EFD7
    STA MapPalettePtr+1         ; EFD9
    INY                         ; EFDB
    LDA ($00),Y                 ; EFDC
    STA MapScreenInfoTable      ; EFDE
    INY                         ; EFE0
    LDA ($00),Y                 ; EFE1
    STA MapScreenInfoTable+1    ; EFE3
    INY                         ; EFE5
    LDA ($00),Y                 ; EFE6
    STA MapHeaderWord78         ; EFE8
    INY                         ; EFEA
    LDA ($00),Y                 ; EFEB
    STA MapHeaderWord78+1       ; EFED
    INY                         ; EFEF
    LDA ($00),Y                 ; EFF0
    STA MapHeaderWord7C         ; EFF2
    INY                         ; EFF4
    LDA ($00),Y                 ; EFF5
    STA MapHeaderWord7C+1       ; EFF7
    LDA #$00                    ; EFF9
    STA ScrollY                 ; EFFB
    STA ScrollX                 ; EFFD
    STA CamTileRow              ; EFFF
    STA CamTileCol              ; F001
    LDA #$00                    ; F003
    STA MapScrollUnused         ; F005
    STA MapScrollUnused2        ; F007
    STA MapScrollRequest        ; F009
    LDA Reg2010_Shadow          ; F00B
    AND #$6D                    ; F00D
    ORA #$04                    ; F00F
    ORA MapGfxBits              ; F011
    STA Reg2010_Shadow          ; F013
    STA VT_GFXCTRL1             ; F015
    LDA Reg2010_Shadow          ; F018
    AND #$10                    ; F01A
    BEQ LF034                   ; F01C
    LDA LaunchChrBase           ; F01E
    CLC                         ; F020
    ADC #$02                    ; F021
    ASL A                       ; F023
    CLC                         ; F024
    ADC MapChrBank0             ; F025
    STA MapChrBank0             ; F027
    LDA LaunchChrBase           ; F029
    CLC                         ; F02B
    ADC #$02                    ; F02C
    ASL A                       ; F02E
    CLC                         ; F02F
    ADC MapChrBank1             ; F030
    STA MapChrBank1             ; F032
LF034:
    LDA Reg2010_Shadow          ; F034
    AND #$10                    ; F036
    BNE LF056                   ; F038
    LDA LaunchChrBase           ; F03A
    CLC                         ; F03C
    ADC #$02                    ; F03D
    ASL A                       ; F03F
    ASL A                       ; F040
    ASL A                       ; F041
    ASL A                       ; F042
    CLC                         ; F043
    ADC MapChrBank0             ; F044
    STA MapChrBank0             ; F046
    LDA LaunchChrBase           ; F048
    CLC                         ; F04A
    ADC #$02                    ; F04B
    ASL A                       ; F04D
    ASL A                       ; F04E
    ASL A                       ; F04F
    ASL A                       ; F050
    CLC                         ; F051
    ADC MapChrBank1             ; F052
    STA MapChrBank1             ; F054
LF056:
    LDA MapChrBank0             ; F056
    STA ChrBank0000             ; F058
    LDA MapChrBank1             ; F05A
    STA ChrBank0800             ; F05C
    JSR WriteChrBanks           ; F05E
    LDA Reg2018_Shadow          ; F061
    AND #$F7                    ; F063
    ORA MapChrHiBits            ; F065
    STA Reg2018_Shadow          ; F067
    STA VT_CHR_VA18             ; F069
    JSR DrawMapScreen           ; F06C
    LDA CamScreenRow            ; F06F
    STA MapScreenRow            ; F071
    LDA CamScreenCol            ; F073
    STA MapScreenCol            ; F075
    LDA CamMetaRow              ; F077
    STA MapMetaRow              ; F079
    LDA CamMetaCol              ; F07B
    STA MapMetaCol              ; F07D
    LDA CamTileRow              ; F07F
    STA MapTileRow              ; F081
    LDA CamTileCol              ; F083
    STA MapTileCol              ; F085
    JSR GetMapScreenInfo        ; F087
    STA MapScrollFlags          ; F08A
    LDA MapPalettePtr           ; F08C
    STA $04                     ; F08E
    LDA MapPalettePtr+1         ; F090
    STA $05                     ; F092
    LDY #$00                    ; F094
    LDX #$00                    ; F096
LF098:
    LDA ($04),Y                 ; F098
    STA PaletteBuffer,X         ; F09A
    INY                         ; F09D
    LDA ($04),Y                 ; F09E
    STA PaletteBytes+128,X      ; F0A0
    INY                         ; F0A3
    INX                         ; F0A4
    CPX #$10                    ; F0A5
    BNE LF098                   ; F0A7
    LDX #$00                    ; F0A9
LF0AB:
    LDA ($04),Y                 ; F0AB
    STA PaletteBytes+32,X       ; F0AD
    INY                         ; F0B0
    LDA ($04),Y                 ; F0B1
    STA PaletteBytes+160,X      ; F0B3
    INY                         ; F0B6
    INX                         ; F0B7
    CPX #$10                    ; F0B8
    BNE LF0AB                   ; F0BA
    LDX #$00                    ; F0BC
LF0BE:
    LDA ($04),Y                 ; F0BE
    STA PaletteBytes+64,X       ; F0C0
    INY                         ; F0C3
    LDA ($04),Y                 ; F0C4
    STA PaletteBytes+192,X      ; F0C6
    INY                         ; F0C9
    INX                         ; F0CA
    CPX #$10                    ; F0CB
    BNE LF0BE                   ; F0CD
    LDX #$00                    ; F0CF
LF0D1:
    LDA ($04),Y                 ; F0D1
    STA PaletteBytes+96,X       ; F0D3
    INY                         ; F0D6
    LDA ($04),Y                 ; F0D7
    STA PaletteBytes+224,X      ; F0D9
    INY                         ; F0DC
    INX                         ; F0DD
    CPX #$10                    ; F0DE
    BNE LF0D1                   ; F0E0
    LDA PaletteBuffer           ; F0E2
    STA PaletteBytes+8          ; F0E5
    STA PaletteBytes+16         ; F0E8
    STA PaletteBytes+24         ; F0EB
    JSR WaitVBlankStart         ; F0EE
    JSR UploadPalette           ; F0F1
    LDA ScrollX                 ; F0F4
    STA PPUSCROLL               ; F0F6
    LDA ScrollY                 ; F0F9
    STA PPUSCROLL               ; F0FB
    LDA Reg2010_Shadow          ; F0FE
    STA VT_GFXCTRL1             ; F100
    LDA PPUCTRL_Shadow          ; F103
    STA PPUCTRL                 ; F105
    LDA PPUMASK_Shadow          ; F108
    STA PPUMASK                 ; F10A
    RTS                         ; F10D
; data region $21F10E-$21F11B (unused): bank 10F $F10E-$F11B: the first 14 bytes of the kernel map routine at $F10E, a redraw of the whole map screen from the camera position: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 (camera row to draw row), LDA #$1E (30 tile rows), then the row loop $F11C-$F155 (PHA, column position, JSR $F19F, wait for the frame, next row, BNE $F11C at $F154) and RTS at $F156; nothing calls it: no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 100-10F gives $F10E, and the loop at $F11C is entered only by its own BNE; no recording runs it (the loop is decoded statically)
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LF11C:
    PHA                         ; F11C
    LDA CamScreenCol            ; F11D
    STA MapScreenCol            ; F11F
    LDA CamMetaCol              ; F121
    STA MapMetaCol              ; F123
    LDA CamTileCol              ; F125
    STA MapTileCol              ; F127
    JSR BuildMapRow             ; F129
    JSR WaitVBlankStart         ; F12C
    JSR NmiVramBurst            ; F12F
    INC MapTileRow              ; F132
    LDA MapTileRow              ; F134
    CMP #$1E                    ; F136
    BNE LF13C                   ; F138
    LDA #$00                    ; F13A
LF13C:
    STA MapTileRow              ; F13C
    AND #$01                    ; F13E
    BNE LF150                   ; F140
    INC MapMetaRow              ; F142
    LDA MapMetaRow              ; F144
    CMP #$10                    ; F146
    BCC LF150                   ; F148
    LDA #$00                    ; F14A
    STA MapMetaRow              ; F14C
    INC MapScreenRow            ; F14E
LF150:
    PLA                         ; F150
    SEC                         ; F151
    SBC #$01                    ; F152
    BNE LF11C                   ; F154
    RTS                         ; F156
DrawMapScreen:
    LDA CamScreenCol            ; F157
    STA MapScreenCol            ; F159
    LDA CamMetaCol              ; F15B
    STA MapMetaCol              ; F15D
    LDA CamTileCol              ; F15F
    STA MapTileCol              ; F161
    LDA #$20                    ; F163
LF165:
    PHA                         ; F165
    LDA CamScreenRow            ; F166
    STA MapScreenRow            ; F168
    LDA CamMetaRow              ; F16A
    STA MapMetaRow              ; F16C
    LDA CamTileRow              ; F16E
    STA MapTileRow              ; F170
    JSR BuildMapColumn          ; F172
    JSR WaitVBlankStart         ; F175
    JSR NmiVramBurstColumn      ; F178
    JSR FlushVramQueue          ; F17B
    INC MapTileCol              ; F17E
    LDA MapTileCol              ; F180
    AND #$3F                    ; F182
    STA MapTileCol              ; F184
    AND #$01                    ; F186
    BNE LF198                   ; F188
    INC MapMetaCol              ; F18A
    LDA MapMetaCol              ; F18C
    CMP #$10                    ; F18E
    BCC LF198                   ; F190
    LDA #$00                    ; F192
    STA MapMetaCol              ; F194
    INC MapScreenCol            ; F196
LF198:
    PLA                         ; F198
    SEC                         ; F199
    SBC #$01                    ; F19A
    BNE LF165                   ; F19C
    RTS                         ; F19E
BuildMapRow:
    JSR MapRowOffset            ; F19F
    LDA #$10                    ; F1A2
    STA JumpTablePtr            ; F1A4
LF1A6:
    JSR MapScreenIndex          ; F1A6
    JSR MapMetatileOffset       ; F1A9
    JSR GetMapMetatile          ; F1AC
    LDA MapTileCol              ; F1AF
    AND #$1F                    ; F1B1
    TAX                         ; F1B3
    LDA ($04),Y                 ; F1B4
    STA MapRowStrip,X           ; F1B6
    INY                         ; F1B9
    INX                         ; F1BA
    LDA ($04),Y                 ; F1BB
    STA MapRowStrip,X           ; F1BD
    JSR SetMetatileAttribute    ; F1C0
    INC MapTileCol              ; F1C3
    INC MapTileCol              ; F1C5
    LDA MapTileCol              ; F1C7
    AND #$1F                    ; F1C9
    STA MapTileCol              ; F1CB
    AND #$01                    ; F1CD
    BNE LF1DF                   ; F1CF
    INC MapMetaCol              ; F1D1
    LDA MapMetaCol              ; F1D3
    CMP #$10                    ; F1D5
    BCC LF1DF                   ; F1D7
    LDA #$00                    ; F1D9
    STA MapMetaCol              ; F1DB
    INC MapScreenCol            ; F1DD
LF1DF:
    DEC JumpTablePtr            ; F1DF
    BNE LF1A6                   ; F1E1
    LDA MapScrollRequest        ; F1E3
    ORA #$10                    ; F1E5
    STA MapScrollRequest        ; F1E7
    LDA MapTileRow              ; F1E9
    STA MapRowPpuAddr           ; F1EB
    LDA #$00                    ; F1ED
    STA MapRowPpuAddr+1         ; F1EF
    ASL MapRowPpuAddr           ; F1F1
    ROL MapRowPpuAddr+1         ; F1F3
    ASL MapRowPpuAddr           ; F1F5
    ROL MapRowPpuAddr+1         ; F1F7
    ASL MapRowPpuAddr           ; F1F9
    ROL MapRowPpuAddr+1         ; F1FB
    ASL MapRowPpuAddr           ; F1FD
    ROL MapRowPpuAddr+1         ; F1FF
    ASL MapRowPpuAddr           ; F201
    ROL MapRowPpuAddr+1         ; F203
    LDA MapRowPpuAddr+1         ; F205
    CLC                         ; F207
    ADC #$20                    ; F208
    STA MapRowPpuAddr+1         ; F20A
    LDA #$23                    ; F20C
    STA $01                     ; F20E
    LDA MapTileCol              ; F210
    LSR A                       ; F212
    LSR A                       ; F213
    CLC                         ; F214
    ADC #$C0                    ; F215
    STA $00                     ; F217
    LDA MapTileRow              ; F219
    AND #$1C                    ; F21B
    ASL A                       ; F21D
    CLC                         ; F21E
    ADC $00                     ; F21F
    STA $00                     ; F221
    LDA #$08                    ; F223
    STA $0F                     ; F225
    LDA $00                     ; F227
    AND #$3F                    ; F229
    TAY                         ; F22B
    LDX VramQueueWrite          ; F22C
LF22E:
    LDA $01                     ; F22E
    STA VramQueue,X             ; F230
    INX                         ; F233
    LDA $00                     ; F234
    STA VramQueue,X             ; F236
    INX                         ; F239
    LDA #$00                    ; F23A
    STA VramQueue,X             ; F23C
    INX                         ; F23F
    LDA AttrTableCopy,Y         ; F240
    STA VramQueue,X             ; F243
    INX                         ; F246
    LDA $00                     ; F247
    CLC                         ; F249
    ADC #$01                    ; F24A
    STA $00                     ; F24C
    TYA                         ; F24E
    CLC                         ; F24F
    ADC #$01                    ; F250
    TAY                         ; F252
    DEC $0F                     ; F253
    BNE LF22E                   ; F255
    STX VramQueueWrite          ; F257
    RTS                         ; F259
BuildMapColumn:
    JSR MapRowOffset            ; F25A
    LDA #$0F                    ; F25D
    STA JumpTablePtr            ; F25F
LF261:
    JSR MapScreenIndex          ; F261
    JSR MapMetatileOffset       ; F264
    JSR GetMapMetatile          ; F267
    LDA MapTileRow              ; F26A
    AND #$1F                    ; F26C
    TAX                         ; F26E
    LDA ($04),Y                 ; F26F
    STA MapColumnStrip,X        ; F271
    INY                         ; F274
    INY                         ; F275
    INX                         ; F276
    LDA ($04),Y                 ; F277
    STA MapColumnStrip,X        ; F279
    JSR SetMetatileAttribute_2  ; F27C
    INC MapTileRow              ; F27F
    INC MapTileRow              ; F281
    LDA MapTileRow              ; F283
    CMP #$1E                    ; F285
    BNE LF28B                   ; F287
    LDA #$00                    ; F289
LF28B:
    STA MapTileRow              ; F28B
    AND #$01                    ; F28D
    BNE LF29F                   ; F28F
    INC MapMetaRow              ; F291
    LDA MapMetaRow              ; F293
    CMP #$10                    ; F295
    BCC LF29F                   ; F297
    LDA #$00                    ; F299
    STA MapMetaRow              ; F29B
    INC MapScreenRow            ; F29D
LF29F:
    DEC JumpTablePtr            ; F29F
    BNE LF261                   ; F2A1
    LDA MapScrollRequest        ; F2A3
    ORA #$20                    ; F2A5
    STA MapScrollRequest        ; F2A7
    LDA MapTileCol              ; F2A9
    STA MapColPpuAddr           ; F2AB
    LDA #$20                    ; F2AD
    STA MapColPpuAddr+1         ; F2AF
    LDA #$23                    ; F2B1
    STA $01                     ; F2B3
    LDA MapTileCol              ; F2B5
    LSR A                       ; F2B7
    LSR A                       ; F2B8
    CLC                         ; F2B9
    ADC #$C0                    ; F2BA
    STA $00                     ; F2BC
    LDA #$08                    ; F2BE
    STA $0F                     ; F2C0
    LDA MapTileCol              ; F2C2
    LSR A                       ; F2C4
    LSR A                       ; F2C5
    TAY                         ; F2C6
    LDX VramQueueWrite          ; F2C7
LF2C9:
    LDA $01                     ; F2C9
    STA VramQueue,X             ; F2CB
    INX                         ; F2CE
    LDA $00                     ; F2CF
    STA VramQueue,X             ; F2D1
    INX                         ; F2D4
    LDA #$00                    ; F2D5
    STA VramQueue,X             ; F2D7
    INX                         ; F2DA
    LDA AttrTableCopy,Y         ; F2DB
    STA VramQueue,X             ; F2DE
    INX                         ; F2E1
    LDA $00                     ; F2E2
    CLC                         ; F2E4
    ADC #$08                    ; F2E5
    STA $00                     ; F2E7
    TYA                         ; F2E9
    CLC                         ; F2EA
    ADC #$08                    ; F2EB
    TAY                         ; F2ED
    DEC $0F                     ; F2EE
    BNE LF2C9                   ; F2F0
    STX VramQueueWrite          ; F2F2
    RTS                         ; F2F4
MapRowOffset:
    LDA MapScreenRow            ; F2F5
    STA $00                     ; F2F7
    LDA MapWidth                ; F2F9
    ASL A                       ; F2FB
    STA $01                     ; F2FC
    JSR Multiply8x8             ; F2FE
    LDA MapScreenRow            ; F301
    STA $03                     ; F303
    RTS                         ; F305
MapScreenIndex:
    LDA $02                     ; F306
    STA ScreenOffset            ; F308
    LDA MapScreenRow            ; F30A
    CMP $03                     ; F30C
    BEQ MapScreenIndexAddX      ; F30E
    BCC LF320                   ; F310
    LDA ScreenOffset            ; F312
    CLC                         ; F314
    ADC MapWidth                ; F315
    CLC                         ; F317
    ADC MapWidth                ; F318
    STA ScreenOffset            ; F31A
    JSR MapScreenIndexAddX      ; F31C
    RTS                         ; F31F
LF320:
    LDA ScreenOffset            ; F320
    SEC                         ; F322
    SBC MapWidth                ; F323
    SEC                         ; F325
    SBC MapWidth                ; F326
    STA ScreenOffset            ; F328
    JSR MapScreenIndexAddX      ; F32A
    RTS                         ; F32D
MapScreenIndexAddX:
    LDA MapScreenCol            ; F32E
    ASL A                       ; F330
    CLC                         ; F331
    ADC ScreenOffset            ; F332
    STA ScreenOffset            ; F334
    RTS                         ; F336
MapMetatileOffset:
    LDA MapMetaRow              ; F337
    ASL A                       ; F339
    ASL A                       ; F33A
    ASL A                       ; F33B
    ASL A                       ; F33C
    CLC                         ; F33D
    ADC MapMetaCol              ; F33E
    STA CurObjSlot              ; F340
    RTS                         ; F342
GetMapMetatile:
    LDA ScreenOffset            ; F343
    TAY                         ; F345
    LDA (MapScreenTable),Y      ; F346
    STA $04                     ; F348
    INY                         ; F34A
    LDA (MapScreenTable),Y      ; F34B
    STA $05                     ; F34D
    LDY CurObjSlot              ; F34F
    LDA ($04),Y                 ; F351
    STA $04                     ; F353
    STA $00                     ; F355
    LDA #$00                    ; F357
    STA $05                     ; F359
    STA $01                     ; F35B
    ASL $04                     ; F35D
    ROL $05                     ; F35F
    ASL $04                     ; F361
    ROL $05                     ; F363
    LDA $04                     ; F365
    CLC                         ; F367
    ADC $00                     ; F368
    STA $04                     ; F36A
    LDA $05                     ; F36C
    ADC $01                     ; F36E
    STA $05                     ; F370
    LDA $04                     ; F372
    CLC                         ; F374
    ADC MapMetatileTable        ; F375
    STA $04                     ; F377
    LDA $05                     ; F379
    ADC MapMetatileTable+1      ; F37B
    STA $05                     ; F37D
    LDA MapTileRow              ; F37F
    AND #$01                    ; F381
    ASL A                       ; F383
    TAY                         ; F384
    LDA MapTileCol              ; F385
    AND #$01                    ; F387
    BEQ LF38C                   ; F389
    INY                         ; F38B
LF38C:
    RTS                         ; F38C
; data region $21F38D-$21F39A (unused): bank 10F $F38D-$F39A: library routine $F38D (a map metatile from the map at ($78) by $16/$17, two of its tiles from ($7C) written into the $7Cxx row buffer horizontally), decoding cleanly to RTS at $F400, the same 233 bytes as Smart Monkey's $F381-$F469; nothing calls it; the bytes between are identified as copies
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $21F3B9-$21F40E (unused): bank 10F $F3B9-$F40E: the rest of $F38D and the start of library routine $F401, its vertical twin (RTS at $F475); nothing calls $F401
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $21F42D-$21F475 (unused): bank 10F $F42D-$F475: the rest of the unused library routine $F401 (see $21F3B9)
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA MapScrollRequest        ; F476
    CMP #$00                    ; F478
    BEQ LF4D8                   ; F47A
    CMP #$FF                    ; F47C
    BEQ LF4D8                   ; F47E
    CMP #$80                    ; F480
    BNE LF4D8                   ; F482
    LDA MapBank                 ; F484
    STA Addr8000Bank            ; F486
    JSR MapRom8000              ; F488
    JSR UpdateScreenScrollFlags ; F48B
    JSR LimitMapScrollX         ; F48E
    JSR LimitMapScrollX_2       ; F491
    JSR ApplyMapScroll          ; F494
    JSR DrawMapEdgeRight        ; F497
    JSR DrawMapEdgeLeft         ; F49A
    JSR DrawMapEdgeBottom       ; F49D
    JSR DrawMapEdgeTop          ; F4A0
    JSR MoveMapCamera           ; F4A3
    LDA #$00                    ; F4A6
    STA $01                     ; F4A8
    LDA MapSpeedY               ; F4AA
    BPL LF4B2                   ; F4AC
    LDA #$FF                    ; F4AE
    STA $01                     ; F4B0
LF4B2:
    LDA CameraY                 ; F4B2
    CLC                         ; F4B4
    ADC MapSpeedY               ; F4B5
    STA CameraY                 ; F4B7
    LDA CameraY+1               ; F4B9
    ADC $01                     ; F4BB
    STA CameraY+1               ; F4BD
    LDA #$00                    ; F4BF
    STA $01                     ; F4C1
    LDA MapSpeedX               ; F4C3
    BPL LF4CB                   ; F4C5
    LDA #$FF                    ; F4C7
    STA $01                     ; F4C9
LF4CB:
    LDA CameraX                 ; F4CB
    CLC                         ; F4CD
    ADC MapSpeedX               ; F4CE
    STA CameraX                 ; F4D0
    LDA CameraX+1               ; F4D2
    ADC $01                     ; F4D4
    STA CameraX+1               ; F4D6
LF4D8:
    RTS                         ; F4D8
ApplyMapScroll:
    LDA MapScrollFlags          ; F4D9
    AND #$01                    ; F4DB
    BEQ LF4F9                   ; F4DD
    LDA MapSpeedX               ; F4DF
    CMP #$80                    ; F4E1
    BCS LF4F9                   ; F4E3
    LDA ScrollX                 ; F4E5
    CLC                         ; F4E7
    ADC MapSpeedX               ; F4E8
    STA ScrollX                 ; F4EA
    LSR A                       ; F4EC
    LSR A                       ; F4ED
    LSR A                       ; F4EE
    CMP CamTileCol              ; F4EF
    BEQ LF4F9                   ; F4F1
    LDA MapScrollRequest        ; F4F3
    ORA #$01                    ; F4F5
    STA MapScrollRequest        ; F4F7
LF4F9:
    LDA MapScrollFlags          ; F4F9
    AND #$02                    ; F4FB
    BEQ LF519                   ; F4FD
    LDA MapSpeedX               ; F4FF
    CMP #$80                    ; F501
    BCC LF519                   ; F503
    LDA ScrollX                 ; F505
    CLC                         ; F507
    ADC MapSpeedX               ; F508
    STA ScrollX                 ; F50A
    LSR A                       ; F50C
    LSR A                       ; F50D
    LSR A                       ; F50E
    CMP CamTileCol              ; F50F
    BEQ LF519                   ; F511
    LDA MapScrollRequest        ; F513
    ORA #$02                    ; F515
    STA MapScrollRequest        ; F517
LF519:
    LDA MapScrollFlags          ; F519
    AND #$04                    ; F51B
    BEQ LF53F                   ; F51D
    LDA MapSpeedY               ; F51F
    CMP #$80                    ; F521
    BCS LF53F                   ; F523
    LDA ScrollY                 ; F525
    CLC                         ; F527
    ADC MapSpeedY               ; F528
    CMP #$F0                    ; F52A
    BCC LF530                   ; F52C
    LDA #$00                    ; F52E
LF530:
    STA ScrollY                 ; F530
    LSR A                       ; F532
    LSR A                       ; F533
    LSR A                       ; F534
    CMP CamTileRow              ; F535
    BEQ LF53F                   ; F537
    LDA MapScrollRequest        ; F539
    ORA #$04                    ; F53B
    STA MapScrollRequest        ; F53D
LF53F:
    LDA MapScrollFlags          ; F53F
    AND #$08                    ; F541
    BEQ LF564                   ; F543
    LDA MapSpeedY               ; F545
    CMP #$80                    ; F547
    BCC LF564                   ; F549
    LDA ScrollY                 ; F54B
    CLC                         ; F54D
    ADC MapSpeedY               ; F54E
    BCS LF555                   ; F550
    SEC                         ; F552
    SBC #$10                    ; F553
LF555:
    STA ScrollY                 ; F555
    LSR A                       ; F557
    LSR A                       ; F558
    LSR A                       ; F559
    CMP CamTileRow              ; F55A
    BEQ LF564                   ; F55C
    LDA MapScrollRequest        ; F55E
    ORA #$08                    ; F560
    STA MapScrollRequest        ; F562
LF564:
    RTS                         ; F564
MoveMapCamera:
    LDA MapScrollRequest        ; F565
    AND #$01                    ; F567
    BEQ LF595                   ; F569
    INC CamTileCol              ; F56B
    LDA CamTileCol              ; F56D
    AND #$1F                    ; F56F
    STA CamTileCol              ; F571
    AND #$01                    ; F573
    BNE LF595                   ; F575
    INC CamMetaCol              ; F577
    LDA CamMetaCol              ; F579
    CMP #$10                    ; F57B
    BCC LF595                   ; F57D
    LDA #$00                    ; F57F
    STA CamMetaCol              ; F581
    INC CamScreenCol            ; F583
    LDA MapWrap                 ; F585
    AND #$40                    ; F587
    BEQ LF595                   ; F589
    LDA CamScreenCol            ; F58B
    CMP MapWidth                ; F58D
    BNE LF595                   ; F58F
    LDA #$00                    ; F591
    STA CamScreenCol            ; F593
LF595:
    LDA MapScrollRequest        ; F595
    AND #$02                    ; F597
    BEQ LF5C8                   ; F599
    DEC CamTileCol              ; F59B
    LDA CamTileCol              ; F59D
    AND #$1F                    ; F59F
    STA CamTileCol              ; F5A1
    AND #$01                    ; F5A3
    BEQ LF5C8                   ; F5A5
    DEC CamMetaCol              ; F5A7
    LDA CamMetaCol              ; F5A9
    CMP #$FF                    ; F5AB
    BCC LF5C8                   ; F5AD
    LDA #$0F                    ; F5AF
    STA CamMetaCol              ; F5B1
    DEC CamScreenCol            ; F5B3
    LDA MapWrap                 ; F5B5
    AND #$40                    ; F5B7
    BEQ LF5C8                   ; F5B9
    LDA CamScreenCol            ; F5BB
    CMP #$FF                    ; F5BD
    BNE LF5C8                   ; F5BF
    LDA MapWidth                ; F5C1
    SEC                         ; F5C3
    SBC #$01                    ; F5C4
    STA CamScreenCol            ; F5C6
LF5C8:
    LDA MapScrollRequest        ; F5C8
    AND #$04                    ; F5CA
    BEQ LF5FC                   ; F5CC
    INC CamTileRow              ; F5CE
    LDA CamTileRow              ; F5D0
    CMP #$1E                    ; F5D2
    BNE LF5D8                   ; F5D4
    LDA #$00                    ; F5D6
LF5D8:
    STA CamTileRow              ; F5D8
    AND #$01                    ; F5DA
    BNE LF5FC                   ; F5DC
    INC CamMetaRow              ; F5DE
    LDA CamMetaRow              ; F5E0
    CMP #$10                    ; F5E2
    BCC LF5FC                   ; F5E4
    LDA #$00                    ; F5E6
    STA CamMetaRow              ; F5E8
    INC CamScreenRow            ; F5EA
    LDA MapWrap                 ; F5EC
    AND #$80                    ; F5EE
    BEQ LF5FC                   ; F5F0
    LDA CamScreenRow            ; F5F2
    CMP MapHeight               ; F5F4
    BNE LF5FC                   ; F5F6
    LDA #$00                    ; F5F8
    STA CamScreenRow            ; F5FA
LF5FC:
    LDA MapScrollRequest        ; F5FC
    AND #$08                    ; F5FE
    BEQ LF633                   ; F600
    DEC CamTileRow              ; F602
    LDA CamTileRow              ; F604
    CMP #$FF                    ; F606
    BNE LF60C                   ; F608
    LDA #$1D                    ; F60A
LF60C:
    STA CamTileRow              ; F60C
    AND #$01                    ; F60E
    BEQ LF633                   ; F610
    DEC CamMetaRow              ; F612
    LDA CamMetaRow              ; F614
    CMP #$FF                    ; F616
    BCC LF633                   ; F618
    LDA #$0F                    ; F61A
    STA CamMetaRow              ; F61C
    DEC CamScreenRow            ; F61E
    LDA MapWrap                 ; F620
    AND #$80                    ; F622
    BEQ LF633                   ; F624
    LDA CamScreenRow            ; F626
    CMP #$FF                    ; F628
    BNE LF633                   ; F62A
    LDA MapHeight               ; F62C
    SEC                         ; F62E
    SBC #$01                    ; F62F
    STA CamScreenRow            ; F631
LF633:
    RTS                         ; F633
DrawMapEdgeRight:
    LDA MapScrollRequest        ; F634
    AND #$01                    ; F636
    BEQ LF672                   ; F638
    LDA CamScreenRow            ; F63A
    STA MapScreenRow            ; F63C
    LDA CamScreenCol            ; F63E
    STA MapScreenCol            ; F640
    LDA CamMetaRow              ; F642
    STA MapMetaRow              ; F644
    LDA CamMetaCol              ; F646
    CLC                         ; F648
    ADC #$10                    ; F649
    CMP #$10                    ; F64B
    BCC LF660                   ; F64D
    INC MapScreenCol            ; F64F
    PHA                         ; F651
    LDA MapScreenCol            ; F652
    CMP MapWidth                ; F654
    BNE LF65C                   ; F656
    LDA #$00                    ; F658
    STA MapScreenCol            ; F65A
LF65C:
    PLA                         ; F65C
    SEC                         ; F65D
    SBC #$10                    ; F65E
LF660:
    STA MapMetaCol              ; F660
    LDA CamTileRow              ; F662
    STA MapTileRow              ; F664
    LDA CamTileCol              ; F666
    CLC                         ; F668
    ADC #$20                    ; F669
    AND #$1F                    ; F66B
    STA MapTileCol              ; F66D
    JSR BuildMapColumn          ; F66F
LF672:
    RTS                         ; F672
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; F673
    AND #$02                    ; F675
    BEQ LF694                   ; F677
    LDA CamScreenRow            ; F679
    STA MapScreenRow            ; F67B
    LDA CamScreenCol            ; F67D
    STA MapScreenCol            ; F67F
    LDA CamMetaRow              ; F681
    STA MapMetaRow              ; F683
    LDA CamMetaCol              ; F685
    STA MapMetaCol              ; F687
    LDA CamTileRow              ; F689
    STA MapTileRow              ; F68B
    LDA CamTileCol              ; F68D
    STA MapTileCol              ; F68F
    JSR BuildMapColumn          ; F691
LF694:
    RTS                         ; F694
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; F695
    AND #$04                    ; F697
    BEQ LF6D8                   ; F699
    LDA CamScreenRow            ; F69B
    STA MapScreenRow            ; F69D
    LDA CamScreenCol            ; F69F
    STA MapScreenCol            ; F6A1
    LDA CamMetaRow              ; F6A3
    CLC                         ; F6A5
    ADC #$0F                    ; F6A6
    CMP #$10                    ; F6A8
    BCC LF6BD                   ; F6AA
    INC MapScreenRow            ; F6AC
    PHA                         ; F6AE
    LDA MapScreenRow            ; F6AF
    CMP MapHeight               ; F6B1
    BNE LF6B9                   ; F6B3
    LDA #$00                    ; F6B5
    STA MapScreenRow            ; F6B7
LF6B9:
    PLA                         ; F6B9
    SEC                         ; F6BA
    SBC #$10                    ; F6BB
LF6BD:
    STA MapMetaRow              ; F6BD
    LDA CamMetaCol              ; F6BF
    STA MapMetaCol              ; F6C1
    LDA CamTileRow              ; F6C3
    CLC                         ; F6C5
    ADC #$1E                    ; F6C6
    CMP #$1E                    ; F6C8
    BCC LF6CF                   ; F6CA
    SEC                         ; F6CC
    SBC #$1E                    ; F6CD
LF6CF:
    STA MapTileRow              ; F6CF
    LDA CamTileCol              ; F6D1
    STA MapTileCol              ; F6D3
    JSR BuildMapRow             ; F6D5
LF6D8:
    RTS                         ; F6D8
DrawMapEdgeTop:
    LDA MapScrollRequest        ; F6D9
    AND #$08                    ; F6DB
    BEQ LF6FA                   ; F6DD
    LDA CamScreenRow            ; F6DF
    STA MapScreenRow            ; F6E1
    LDA CamScreenCol            ; F6E3
    STA MapScreenCol            ; F6E5
    LDA CamMetaRow              ; F6E7
    STA MapMetaRow              ; F6E9
    LDA CamMetaCol              ; F6EB
    STA MapMetaCol              ; F6ED
    LDA CamTileRow              ; F6EF
    STA MapTileRow              ; F6F1
    LDA CamTileCol              ; F6F3
    STA MapTileCol              ; F6F5
    JSR BuildMapRow             ; F6F7
LF6FA:
    RTS                         ; F6FA
LimitMapScrollX:
    LDA MapWrap                 ; F6FB
    AND #$40                    ; F6FD
    BNE LF73E                   ; F6FF
    LDA MapSpeedX               ; F701
    CMP #$80                    ; F703
    BCS LF720                   ; F705
    LDA #$10                    ; F707
    STA $0F                     ; F709
    JSR CheckMapRightEdge       ; F70B
    BCC LF720                   ; F70E
    LDA ScrollX                 ; F710
    AND #$0F                    ; F712
    BEQ LF71C                   ; F714
    LDA MapScrollFlags          ; F716
    AND #$01                    ; F718
    BNE LF720                   ; F71A
LF71C:
    LDA #$00                    ; F71C
    STA MapSpeedX               ; F71E
LF720:
    LDA MapSpeedX               ; F720
    CMP #$80                    ; F722
    BCC LF73E                   ; F724
    LDA CamScreenCol            ; F726
    BNE LF73E                   ; F728
    LDA CamMetaCol              ; F72A
    BNE LF73E                   ; F72C
    LDA ScrollX                 ; F72E
    AND #$0F                    ; F730
    BEQ LF73A                   ; F732
    LDA MapScrollFlags          ; F734
    AND #$02                    ; F736
    BNE LF73E                   ; F738
LF73A:
    LDA #$00                    ; F73A
    STA MapSpeedX               ; F73C
LF73E:
    LDA MapWrap                 ; F73E
    AND #$80                    ; F740
    BNE LF781                   ; F742
    LDA MapSpeedY               ; F744
    CMP #$80                    ; F746
    BCS LF763                   ; F748
    LDA #$0F                    ; F74A
    STA $0F                     ; F74C
    JSR CheckMapBottomEdge      ; F74E
    BCC LF763                   ; F751
    LDA ScrollY                 ; F753
    AND #$0F                    ; F755
    BEQ LF75F                   ; F757
    LDA MapScrollFlags          ; F759
    AND #$04                    ; F75B
    BNE LF763                   ; F75D
LF75F:
    LDA #$00                    ; F75F
    STA MapSpeedY               ; F761
LF763:
    LDA MapSpeedY               ; F763
    CMP #$80                    ; F765
    BCC LF781                   ; F767
    LDA CamScreenRow            ; F769
    BNE LF781                   ; F76B
    LDA CamMetaRow              ; F76D
    BNE LF781                   ; F76F
    LDA ScrollY                 ; F771
    AND #$0F                    ; F773
    BEQ LF77D                   ; F775
    LDA MapScrollFlags          ; F777
    AND #$08                    ; F779
    BNE LF781                   ; F77B
LF77D:
    LDA #$00                    ; F77D
    STA MapSpeedY               ; F77F
LF781:
    RTS                         ; F781
GetMapScreenInfo:
    LDA MapScreenRow            ; F782
    STA $00                     ; F784
    LDA MapWidth                ; F786
    STA $01                     ; F788
    JSR Multiply8x8             ; F78A
    LDA $02                     ; F78D
    CLC                         ; F78F
    ADC MapScreenCol            ; F790
    TAY                         ; F792
    LDA (MapScreenInfoTable),Y  ; F793
    RTS                         ; F795
LimitMapScrollX_2:
    LDA MapWrap                 ; F796
    AND #$40                    ; F798
    BNE LF80B                   ; F79A
    LDA MapSpeedX               ; F79C
    CMP #$80                    ; F79E
    BCS LF7D5                   ; F7A0
    LDA MapTileCol              ; F7A2
    AND #$01                    ; F7A4
    BEQ LF7D5                   ; F7A6
    LDA ScrollX                 ; F7A8
    CLC                         ; F7AA
    ADC MapSpeedX               ; F7AB
    LSR A                       ; F7AD
    LSR A                       ; F7AE
    LSR A                       ; F7AF
    CMP MapTileCol              ; F7B0
    BEQ LF7D5                   ; F7B2
    LDA #$11                    ; F7B4
    STA $0F                     ; F7B6
    JSR CheckMapRightEdge       ; F7B8
    BCS LF7CC                   ; F7BB
    LDA MapMetaCol              ; F7BD
    CMP #$0F                    ; F7BF
    BCC LF7D5                   ; F7C1
    INC MapScreenCol            ; F7C3
    JSR GetMapScreenInfo        ; F7C5
    AND #$01                    ; F7C8
    BNE LF7D5                   ; F7CA
LF7CC:
    LDA #$08                    ; F7CC
    SEC                         ; F7CE
    SBC ScrollX                 ; F7CF
    AND #$07                    ; F7D1
    STA MapSpeedX               ; F7D3
LF7D5:
    LDA MapSpeedX               ; F7D5
    CMP #$80                    ; F7D7
    BCC LF80B                   ; F7D9
    LDA MapTileCol              ; F7DB
    AND #$01                    ; F7DD
    BNE LF80B                   ; F7DF
    LDA ScrollX                 ; F7E1
    CLC                         ; F7E3
    ADC MapSpeedX               ; F7E4
    LSR A                       ; F7E6
    LSR A                       ; F7E7
    LSR A                       ; F7E8
    CMP MapTileCol              ; F7E9
    BEQ LF80B                   ; F7EB
    LDA MapScreenCol            ; F7ED
    ORA MapMetaCol              ; F7EF
    BEQ LF800                   ; F7F1
    LDA MapMetaCol              ; F7F3
    BNE LF80B                   ; F7F5
    DEC MapScreenCol            ; F7F7
    JSR GetMapScreenInfo        ; F7F9
    AND #$02                    ; F7FC
    BNE LF80B                   ; F7FE
LF800:
    LDA ScrollX                 ; F800
    AND #$07                    ; F802
    EOR #$FF                    ; F804
    CLC                         ; F806
    ADC #$01                    ; F807
    STA MapSpeedX               ; F809
LF80B:
    LDA MapWrap                 ; F80B
    AND #$80                    ; F80D
    BNE LF880                   ; F80F
    LDA MapSpeedY               ; F811
    CMP #$80                    ; F813
    BCS LF84A                   ; F815
    LDA MapTileRow              ; F817
    AND #$01                    ; F819
    BEQ LF84A                   ; F81B
    LDA ScrollY                 ; F81D
    CLC                         ; F81F
    ADC MapSpeedY               ; F820
    LSR A                       ; F822
    LSR A                       ; F823
    LSR A                       ; F824
    CMP MapTileRow              ; F825
    BEQ LF84A                   ; F827
    LDA #$10                    ; F829
    STA $0F                     ; F82B
    JSR CheckMapBottomEdge      ; F82D
    BCS LF841                   ; F830
    LDA MapMetaRow              ; F832
    CMP #$0E                    ; F834
    BCC LF84A                   ; F836
    INC MapScreenRow            ; F838
    JSR GetMapScreenInfo        ; F83A
    AND #$04                    ; F83D
    BNE LF84A                   ; F83F
LF841:
    LDA #$08                    ; F841
    SEC                         ; F843
    SBC ScrollY                 ; F844
    AND #$07                    ; F846
    STA MapSpeedY               ; F848
LF84A:
    LDA MapSpeedY               ; F84A
    CMP #$80                    ; F84C
    BCC LF880                   ; F84E
    LDA MapTileRow              ; F850
    AND #$01                    ; F852
    BNE LF880                   ; F854
    LDA ScrollY                 ; F856
    CLC                         ; F858
    ADC MapSpeedY               ; F859
    LSR A                       ; F85B
    LSR A                       ; F85C
    LSR A                       ; F85D
    CMP MapTileRow              ; F85E
    BEQ LF880                   ; F860
    LDA MapScreenRow            ; F862
    ORA MapMetaRow              ; F864
    BEQ LF875                   ; F866
    LDA MapMetaRow              ; F868
    BNE LF880                   ; F86A
    DEC MapScreenRow            ; F86C
    JSR GetMapScreenInfo        ; F86E
    AND #$08                    ; F871
    BNE LF880                   ; F873
LF875:
    LDA ScrollY                 ; F875
    AND #$07                    ; F877
    EOR #$FF                    ; F879
    CLC                         ; F87B
    ADC #$01                    ; F87C
    STA MapSpeedY               ; F87E
LF880:
    RTS                         ; F880
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; F881
    STA MapScreenRow            ; F883
    LDA CamScreenCol            ; F885
    STA MapScreenCol            ; F887
    LDA CamMetaRow              ; F889
    STA MapMetaRow              ; F88B
    LDA CamMetaCol              ; F88D
    STA MapMetaCol              ; F88F
    LDA CamTileRow              ; F891
    STA MapTileRow              ; F893
    LDA CamTileCol              ; F895
    STA MapTileCol              ; F897
    LDA MapScrollFlags          ; F899
    AND #$50                    ; F89B
    BNE LF8DD                   ; F89D
    LDA MapMetaRow              ; F89F
    BNE LF8BE                   ; F8A1
    LDA MapTileRow              ; F8A3
    AND #$01                    ; F8A5
    BNE LF8BE                   ; F8A7
    LDA ScrollY                 ; F8A9
    AND #$07                    ; F8AB
    BNE LF8BE                   ; F8AD
    LDA MapScrollFlags          ; F8AF
    AND #$03                    ; F8B1
    STA MapScrollFlags          ; F8B3
    JSR GetMapScreenInfo        ; F8B5
    AND #$0C                    ; F8B8
    ORA MapScrollFlags          ; F8BA
    STA MapScrollFlags          ; F8BC
LF8BE:
    LDA MapMetaCol              ; F8BE
    BNE LF8DD                   ; F8C0
    LDA MapTileCol              ; F8C2
    AND #$01                    ; F8C4
    BNE LF8DD                   ; F8C6
    LDA ScrollX                 ; F8C8
    AND #$07                    ; F8CA
    BNE LF8DD                   ; F8CC
    LDA MapScrollFlags          ; F8CE
    AND #$0C                    ; F8D0
    STA MapScrollFlags          ; F8D2
    JSR GetMapScreenInfo        ; F8D4
    AND #$03                    ; F8D7
    ORA MapScrollFlags          ; F8D9
    STA MapScrollFlags          ; F8DB
LF8DD:
    RTS                         ; F8DD
CheckMapRightEdge:
    LDA CamScreenCol            ; F8DE
    STA $00                     ; F8E0
    LDA #$00                    ; F8E2
    STA $01                     ; F8E4
    ASL $00                     ; F8E6
    ROL $01                     ; F8E8
    ASL $00                     ; F8EA
    ROL $01                     ; F8EC
    ASL $00                     ; F8EE
    ROL $01                     ; F8F0
    ASL $00                     ; F8F2
    ROL $01                     ; F8F4
    LDA $00                     ; F8F6
    CLC                         ; F8F8
    ADC CamMetaCol              ; F8F9
    STA $00                     ; F8FB
    LDA $01                     ; F8FD
    ADC #$00                    ; F8FF
    STA $01                     ; F901
    LDA $00                     ; F903
    CLC                         ; F905
    ADC $0F                     ; F906
    STA $00                     ; F908
    LDA $01                     ; F90A
    ADC #$00                    ; F90C
    STA $01                     ; F90E
    LDA $00                     ; F910
    SEC                         ; F912
    SBC MapRightLimit           ; F913
    LDA $01                     ; F915
    SBC MapRightLimit+1         ; F917
    RTS                         ; F919
CheckMapBottomEdge:
    LDA CamScreenRow            ; F91A
    STA $00                     ; F91C
    LDA #$00                    ; F91E
    STA $01                     ; F920
    ASL $00                     ; F922
    ROL $01                     ; F924
    ASL $00                     ; F926
    ROL $01                     ; F928
    ASL $00                     ; F92A
    ROL $01                     ; F92C
    ASL $00                     ; F92E
    ROL $01                     ; F930
    LDA $00                     ; F932
    CLC                         ; F934
    ADC CamMetaRow              ; F935
    STA $00                     ; F937
    LDA $01                     ; F939
    ADC #$00                    ; F93B
    STA $01                     ; F93D
    LDA $00                     ; F93F
    CLC                         ; F941
    ADC $0F                     ; F942
    STA $00                     ; F944
    LDA $01                     ; F946
    ADC #$00                    ; F948
    STA $01                     ; F94A
    LDA $00                     ; F94C
    SEC                         ; F94E
    SBC MapBottomLimit          ; F94F
    LDA $01                     ; F951
    SBC MapBottomLimit+1        ; F953
    RTS                         ; F955
SetMetatileAttribute:
    LDA MapTileRow              ; F956
    AND #$1C                    ; F958
    ASL A                       ; F95A
    ASL A                       ; F95B
    ASL A                       ; F95C
    ORA MapTileCol              ; F95D
    LSR A                       ; F95F
    LSR A                       ; F960
    TAX                         ; F961
    LDA MapTileCol              ; F962
    AND #$02                    ; F964
    LSR A                       ; F966
    LSR A                       ; F967
    PHP                         ; F968
    LDA MapTileRow              ; F969
    AND #$02                    ; F96B
    LSR A                       ; F96D
    PLP                         ; F96E
    ROL A                       ; F96F
    ASL A                       ; F970
    ASL A                       ; F971
    LDY #$04                    ; F972
    CLC                         ; F974
    ADC ($04),Y                 ; F975
    TAY                         ; F977
    LDA AttrTableCopy,X         ; F978
    AND LF9C4,Y                 ; F97B
    ORA LF9B4,Y                 ; F97E
    STA AttrTableCopy,X         ; F981
    RTS                         ; F984
SetMetatileAttribute_2:
    LDA MapTileRow              ; F985
    AND #$1C                    ; F987
    ASL A                       ; F989
    ASL A                       ; F98A
    ASL A                       ; F98B
    ORA MapTileCol              ; F98C
    LSR A                       ; F98E
    LSR A                       ; F98F
    TAX                         ; F990
    LDA MapTileCol              ; F991
    AND #$02                    ; F993
    LSR A                       ; F995
    LSR A                       ; F996
    PHP                         ; F997
    LDA MapTileRow              ; F998
    AND #$02                    ; F99A
    LSR A                       ; F99C
    PLP                         ; F99D
    ROL A                       ; F99E
    ASL A                       ; F99F
    ASL A                       ; F9A0
    LDY #$04                    ; F9A1
    CLC                         ; F9A3
    ADC ($04),Y                 ; F9A4
    TAY                         ; F9A6
    LDA AttrTableCopy,X         ; F9A7
    AND LF9C4,Y                 ; F9AA
    ORA LF9B4,Y                 ; F9AD
    STA AttrTableCopy,X         ; F9B0
    RTS                         ; F9B3
LF9B4:
; data region $21F9B4-$21F9C3 (table): attribute ORA mask table, 16 entries, read by ORA $F9B4,Y at $F97E with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LF9C4:
; data region $21F9C4-$21F9D3 (table): attribute AND mask table, 16 entries, read by AND $F9C4,Y at $F97B with Y = attribute quadrant (0-3) * 4 + palette (0-3)
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
DrawObjects:
    LDA NMIFlag                 ; F9D4
    ORA #$20                    ; F9D6
    STA NMIFlag                 ; F9D8
    LDX #$00                    ; F9DA
    STX CurObjSlot              ; F9DC
LF9DE:
    LDX CurObjSlot              ; F9DE
    LDA $60B8,X                 ; F9E0
    AND #$C0                    ; F9E3
    BEQ LFA34                   ; F9E5
    LDA $6058,X                 ; F9E7
    CMP #$FF                    ; F9EA
    BEQ LFA34                   ; F9EC
    LDA $60C8,X                 ; F9EE
    AND #$80                    ; F9F1
    BNE LFA15                   ; F9F3
    LDA $6020,X                 ; F9F5
    SEC                         ; F9F8
    SBC CameraY                 ; F9F9
    STA $6048,X                 ; F9FB
    LDA $6028,X                 ; F9FE
    SBC CameraY+1               ; FA01
    BNE LFA34                   ; FA03
    LDA $6038,X                 ; FA05
    SEC                         ; FA08
    SBC CameraX                 ; FA09
    STA $6050,X                 ; FA0B
    LDA $6040,X                 ; FA0E
    SBC CameraX+1               ; FA11
    BNE LFA34                   ; FA13
LFA15:
    LDA $6048,X                 ; FA15
    STA SprDrawY                ; FA18
    LDA $6050,X                 ; FA1A
    STA SprDrawX                ; FA1D
    LDA $6060,X                 ; FA1F
    STA SprDrawFlip             ; FA22
    LDA $6160,X                 ; FA24
    STA SprChrSetup             ; FA27
    LDA $6158,X                 ; FA29
    STA Addr8000Bank            ; FA2C
    JSR MapRom8000              ; FA2E
    JSR DrawObject              ; FA31
LFA34:
    LDX CurObjSlot              ; FA34
    INX                         ; FA36
    STX CurObjSlot              ; FA37
    CPX #$08                    ; FA39
    BNE LF9DE                   ; FA3B
    LDA NMIFlag                 ; FA3D
    AND #$DF                    ; FA3F
    STA NMIFlag                 ; FA41
    RTS                         ; FA43
DrawObject:
    LDA $6058,X                 ; FA44
    ASL A                       ; FA47
    TAY                         ; FA48
    LDA $8001,Y                 ; FA49
    STA $04                     ; FA4C
    LDA $8002,Y                 ; FA4E
    STA $05                     ; FA51
    BCC LFA5F                   ; FA53
    LDA $8101,Y                 ; FA55
    STA $04                     ; FA58
    LDA $8102,Y                 ; FA5A
    STA $05                     ; FA5D
LFA5F:
    LDA $60E8,X                 ; FA5F
    AND #$80                    ; FA62
    BEQ LFA77                   ; FA64
    JSR SetObjectChrBanks       ; FA66
    JSR SetObjectPalettes       ; FA69
    JSR SetObjectHitbox         ; FA6C
    LDA $60E8,X                 ; FA6F
    AND #$7F                    ; FA72
    STA $60E8,X                 ; FA74
LFA77:
    JSR DrawSpriteRecord        ; FA77
    RTS                         ; FA7A
SetObjectHitbox:
    LDY #$0A                    ; FA7B
    LDA ($04),Y                 ; FA7D
    STA $6130,X                 ; FA7F
    INY                         ; FA82
    LDA ($04),Y                 ; FA83
    STA $6138,X                 ; FA85
    INY                         ; FA88
    LDA ($04),Y                 ; FA89
    STA $6140,X                 ; FA8B
    INY                         ; FA8E
    LDA ($04),Y                 ; FA8F
    STA $6148,X                 ; FA91
    INY                         ; FA94
    LDA ($04),Y                 ; FA95
    STA $61D0,X                 ; FA97
    INY                         ; FA9A
    LDA ($04),Y                 ; FA9B
    STA $61D8,X                 ; FA9D
    INY                         ; FAA0
    LDA ($04),Y                 ; FAA1
    STA $61E0,X                 ; FAA3
    INY                         ; FAA6
    LDA ($04),Y                 ; FAA7
    STA $61E8,X                 ; FAA9
    RTS                         ; FAAC
SetObjectChrBanks:
    LDY #$00                    ; FAAD
    LDA ($04),Y                 ; FAAF
    STA $00                     ; FAB1
    INY                         ; FAB3
    LDA ($04),Y                 ; FAB4
    STA $01                     ; FAB6
SetSpriteChrBanks:
    LSR $01                     ; FAB8
    ROR $00                     ; FABA
    LSR $01                     ; FABC
    ROR $00                     ; FABE
    LSR $01                     ; FAC0
    ROR $00                     ; FAC2
    LSR $01                     ; FAC4
    ROR $00                     ; FAC6
    LSR $01                     ; FAC8
    ROR $00                     ; FACA
    LSR $01                     ; FACC
    ROR $00                     ; FACE
    LDA Reg2010_Shadow          ; FAD0
    AND #$08                    ; FAD2
    BEQ LFAE1                   ; FAD4
    LDA LaunchChrBase           ; FAD6
    ASL A                       ; FAD8
    CLC                         ; FAD9
    ADC #$04                    ; FADA
    CLC                         ; FADC
    ADC $00                     ; FADD
    STA $00                     ; FADF
LFAE1:
    LDA Reg2010_Shadow          ; FAE1
    AND #$08                    ; FAE3
    BNE LFAF5                   ; FAE5
    LDA LaunchChrBase           ; FAE7
    ASL A                       ; FAE9
    CLC                         ; FAEA
    ADC #$04                    ; FAEB
    ASL A                       ; FAED
    ASL A                       ; FAEE
    ASL A                       ; FAEF
    CLC                         ; FAF0
    ADC $00                     ; FAF1
    STA $00                     ; FAF3
LFAF5:
    LDA SprChrSetup             ; FAF5
    AND #$07                    ; FAF7
    STA $01                     ; FAF9
    LDA SprChrSetup             ; FAFB
    AND #$F0                    ; FAFD
    LSR A                       ; FAFF
    LSR A                       ; FB00
    LSR A                       ; FB01
    LSR A                       ; FB02
    LSR A                       ; FB03
    LSR A                       ; FB04
    TAY                         ; FB05
LFB06:
    LDA $00                     ; FB06
    STA a:ChrBank1000,Y         ; FB08
    INY                         ; FB0B
    TYA                         ; FB0C
    AND #$03                    ; FB0D
    TAY                         ; FB0F
    INC $00                     ; FB10
    DEC $01                     ; FB12
    BNE LFB06                   ; FB14
    RTS                         ; FB16
SetObjectPalettes:
    LDX #$00                    ; FB17
    LDY #$02                    ; FB19
    STY $03                     ; FB1B
SetObjectPalettesNext:
    LDY $03                     ; FB1D
    LDA ($04),Y                 ; FB1F
    STA $00                     ; FB21
    INY                         ; FB23
    LDA ($04),Y                 ; FB24
    STA $01                     ; FB26
    INY                         ; FB28
    STY $03                     ; FB29
    LDA $00                     ; FB2B
    ORA $01                     ; FB2D
    BNE LFB34                   ; FB2F
    JMP LFBC3                   ; FB31
LFB34:
    LDA $03                     ; FB34
    SEC                         ; FB36
    SBC #$04                    ; FB37
    ASL A                       ; FB39
    CLC                         ; FB3A
    ADC #$10                    ; FB3B
    TAX                         ; FB3D
    LDY #$00                    ; FB3E
    INY                         ; FB40
    INX                         ; FB41
    LDA ($00),Y                 ; FB42
    INY                         ; FB44
    STA PaletteBuffer,X         ; FB45
    INX                         ; FB48
    LDA ($00),Y                 ; FB49
    INY                         ; FB4B
    STA PaletteBuffer,X         ; FB4C
    INX                         ; FB4F
    LDA ($00),Y                 ; FB50
    INY                         ; FB52
    STA PaletteBuffer,X         ; FB53
    INX                         ; FB56
    TXA                         ; FB57
    SEC                         ; FB58
    SBC #$04                    ; FB59
    CLC                         ; FB5B
    ADC #$20                    ; FB5C
    TAX                         ; FB5E
    LDA ($00),Y                 ; FB5F
    INY                         ; FB61
    STA PaletteBuffer,X         ; FB62
    INX                         ; FB65
    LDA ($00),Y                 ; FB66
    INY                         ; FB68
    STA PaletteBuffer,X         ; FB69
    INX                         ; FB6C
    LDA ($00),Y                 ; FB6D
    INY                         ; FB6F
    STA PaletteBuffer,X         ; FB70
    INX                         ; FB73
    LDA ($00),Y                 ; FB74
    INY                         ; FB76
    STA PaletteBuffer,X         ; FB77
    INX                         ; FB7A
    TXA                         ; FB7B
    SEC                         ; FB7C
    SBC #$04                    ; FB7D
    CLC                         ; FB7F
    ADC #$20                    ; FB80
    TAX                         ; FB82
    LDA ($00),Y                 ; FB83
    INY                         ; FB85
    STA PaletteBuffer,X         ; FB86
    INX                         ; FB89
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
    TXA                         ; FB9F
    SEC                         ; FBA0
    SBC #$04                    ; FBA1
    CLC                         ; FBA3
    ADC #$20                    ; FBA4
    TAX                         ; FBA6
    LDA ($00),Y                 ; FBA7
    INY                         ; FBA9
    STA PaletteBuffer,X         ; FBAA
    INX                         ; FBAD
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
LFBC3:
    LDY $03                     ; FBC3
    CPY #$0A                    ; FBC5
    BEQ LFBCC                   ; FBC7
    JMP SetObjectPalettesNext   ; FBC9
LFBCC:
    LDX CurObjSlot              ; FBCC
    RTS                         ; FBCE
DrawSpriteRecord:
    LDY #$13                    ; FBCF
    LDA ($04),Y                 ; FBD1
    STA $06                     ; FBD3
    INY                         ; FBD5
LFBD6:
    LDX OAMRotate               ; FBD6
    LDA ($04),Y                 ; FBD8
    CLC                         ; FBDA
    ADC SprDrawY                ; FBDB
    STA OAMBuffer,X             ; FBDD
    INY                         ; FBE0
    LDA ($04),Y                 ; FBE1
    CLC                         ; FBE3
    ADC SprDrawX                ; FBE4
    STA OAMSprites+3,X          ; FBE6
    INY                         ; FBE9
    LDA SprChrSetup             ; FBEA
    AND #$F0                    ; FBEC
    CLC                         ; FBEE
    ADC ($04),Y                 ; FBEF
    STA OAMSprites+1,X          ; FBF1
    INY                         ; FBF4
    LDA SprDrawFlip             ; FBF5
    AND #$03                    ; FBF7
    ORA ($04),Y                 ; FBF9
    STA OAMSprites+2,X          ; FBFB
    INY                         ; FBFE
    LDA SprDrawX                ; FBFF
    SEC                         ; FC01
    SBC OAMSprites+3,X          ; FC02
    BCS LFC09                   ; FC05
    EOR #$FF                    ; FC07
LFC09:
    CMP #$80                    ; FC09
    BCC LFC12                   ; FC0B
    LDA #$F4                    ; FC0D
    STA OAMBuffer,X             ; FC0F
LFC12:
    LDA OAMRotate               ; FC12
    CLC                         ; FC14
    ADC #$04                    ; FC15
    STA OAMRotate               ; FC17
    DEC $06                     ; FC19
    BNE LFBD6                   ; FC1B
    RTS                         ; FC1D
ClrACTFun:
    LDA #$F8                    ; FC1E
    STA OAMBuffer               ; FC20
    STA OAMSprites+4            ; FC23
    STA OAMSprites+8            ; FC26
    STA OAMSprites+12           ; FC29
    STA OAMSprites+16           ; FC2C
    STA OAMSprites+20           ; FC2F
    STA OAMSprites+24           ; FC32
    STA OAMSprites+28           ; FC35
    STA OAMSprites+32           ; FC38
    STA OAMSprites+36           ; FC3B
    STA OAMSprites+40           ; FC3E
    STA OAMSprites+44           ; FC41
    STA OAMSprites+48           ; FC44
    STA OAMSprites+52           ; FC47
    STA OAMSprites+56           ; FC4A
    STA OAMSprites+60           ; FC4D
    STA OAMSprites+64           ; FC50
    STA OAMSprites+68           ; FC53
    STA OAMSprites+72           ; FC56
    STA OAMSprites+76           ; FC59
    STA OAMSprites+80           ; FC5C
    STA OAMSprites+84           ; FC5F
    STA OAMSprites+88           ; FC62
    STA OAMSprites+92           ; FC65
    STA OAMSprites+96           ; FC68
    STA OAMSprites+100          ; FC6B
    STA OAMSprites+104          ; FC6E
    STA OAMSprites+108          ; FC71
    STA OAMSprites+112          ; FC74
    STA OAMSprites+116          ; FC77
    STA OAMSprites+120          ; FC7A
    STA OAMSprites+124          ; FC7D
    STA OAMSprites+128          ; FC80
    STA OAMSprites+132          ; FC83
    STA OAMSprites+136          ; FC86
    STA OAMSprites+140          ; FC89
    STA OAMSprites+144          ; FC8C
    STA OAMSprites+148          ; FC8F
    STA OAMSprites+152          ; FC92
    STA OAMSprites+156          ; FC95
    STA OAMSprites+160          ; FC98
    STA OAMSprites+164          ; FC9B
    STA OAMSprites+168          ; FC9E
    STA OAMSprites+172          ; FCA1
    STA OAMSprites+176          ; FCA4
    STA OAMSprites+180          ; FCA7
    STA OAMSprites+184          ; FCAA
    STA OAMSprites+188          ; FCAD
    STA OAMSprites+192          ; FCB0
    STA OAMSprites+196          ; FCB3
    STA OAMSprites+200          ; FCB6
    STA OAMSprites+204          ; FCB9
    STA OAMSprites+208          ; FCBC
    STA OAMSprites+212          ; FCBF
    STA OAMSprites+216          ; FCC2
    STA OAMSprites+220          ; FCC5
    STA OAMSprites+224          ; FCC8
    STA OAMSprites+228          ; FCCB
    STA OAMSprites+232          ; FCCE
    STA OAMSprites+236          ; FCD1
    STA OAMSprites+240          ; FCD4
    STA OAMSprites+244          ; FCD7
    STA OAMSprites+248          ; FCDA
    STA OAMSprites+252          ; FCDD
    LDA #$00                    ; FCE0
    STA OAMRotate               ; FCE2
    RTS                         ; FCE4
DrawSpriteByIndex:
    ASL A                       ; FCE5
    TAY                         ; FCE6
    LDA B10B_8001,Y             ; FCE7
    STA $04                     ; FCEA
    LDA B10B_8001+1,Y           ; FCEC
    STA $05                     ; FCEF
    BCC LFCFD                   ; FCF1
    LDA B10B_8001+256,Y         ; FCF3
    STA $04                     ; FCF6
    LDA B10B_8001+257,Y         ; FCF8
    STA $05                     ; FCFB
LFCFD:
    JSR DrawSpriteRecord        ; FCFD
    RTS                         ; FD00
LoadPaletteBlocks:
    JSR LoadPaletteBlock0       ; FD01
    JSR LoadPaletteBlock1       ; FD04
    JSR LoadPaletteBlock2       ; FD07
    JSR LoadPaletteBlock3       ; FD0A
    RTS                         ; FD0D
LoadPaletteBlock0:
    LDY #$00                    ; FD0E
    LDX #$00                    ; FD10
    JSR CopyPaletteBlock        ; FD12
    RTS                         ; FD15
LoadPaletteBlock1:
    LDY #$10                    ; FD16
    LDX #$04                    ; FD18
    JSR CopyPaletteBlock        ; FD1A
    RTS                         ; FD1D
LoadPaletteBlock2:
    LDY #$20                    ; FD1E
    LDX #$08                    ; FD20
    JSR CopyPaletteBlock        ; FD22
    RTS                         ; FD25
LoadPaletteBlock3:
    LDY #$30                    ; FD26
    LDX #$0C                    ; FD28
    JSR CopyPaletteBlock        ; FD2A
    RTS                         ; FD2D
CopyPaletteBlock:
    LDA ($04),Y                 ; FD2E
    STA PaletteBytes+16,X       ; FD30
    INY                         ; FD33
    LDA ($04),Y                 ; FD34
    STA PaletteBytes+17,X       ; FD36
    INY                         ; FD39
    LDA ($04),Y                 ; FD3A
    STA PaletteBytes+18,X       ; FD3C
    INY                         ; FD3F
    LDA ($04),Y                 ; FD40
    STA PaletteBytes+19,X       ; FD42
    INY                         ; FD45
    LDA ($04),Y                 ; FD46
    STA PaletteBytes+48,X       ; FD48
    INY                         ; FD4B
    LDA ($04),Y                 ; FD4C
    STA PaletteBytes+49,X       ; FD4E
    INY                         ; FD51
    LDA ($04),Y                 ; FD52
    STA PaletteBytes+50,X       ; FD54
    INY                         ; FD57
    LDA ($04),Y                 ; FD58
    STA PaletteBytes+51,X       ; FD5A
    INY                         ; FD5D
    LDA ($04),Y                 ; FD5E
    STA PaletteBytes+80,X       ; FD60
    INY                         ; FD63
    LDA ($04),Y                 ; FD64
    STA PaletteBytes+81,X       ; FD66
    INY                         ; FD69
    LDA ($04),Y                 ; FD6A
    STA PaletteBytes+82,X       ; FD6C
    INY                         ; FD6F
    LDA ($04),Y                 ; FD70
    STA PaletteBytes+83,X       ; FD72
    INY                         ; FD75
    LDA ($04),Y                 ; FD76
    STA PaletteBytes+112,X      ; FD78
    INY                         ; FD7B
    LDA ($04),Y                 ; FD7C
    STA PaletteBytes+113,X      ; FD7E
    INY                         ; FD81
    LDA ($04),Y                 ; FD82
    STA PaletteBytes+114,X      ; FD84
    INY                         ; FD87
    LDA ($04),Y                 ; FD88
    STA PaletteBytes+115,X      ; FD8A
    LDA PaletteBuffer,X         ; FD8D
    STA PaletteBytes+16,X       ; FD90
    RTS                         ; FD93
ProMain:
    CLD                         ; FD94
    SEI                         ; FD95
    LDX #$FF                    ; FD96
    TXS                         ; FD98
    LDA #$00                    ; FD99
    STA PPUCTRL                 ; FD9B
    STA PPUMASK                 ; FD9E
    STA PPUSCROLL               ; FDA1
    STA PPUSCROLL               ; FDA4
    STA VT_TIMER_IRQOFF         ; FDA7
    LDX #$02                    ; FDAA
LFDAC:
    BIT PPUSTATUS               ; FDAC
    BPL LFDAC                   ; FDAF
LFDB1:
    BIT PPUSTATUS               ; FDB1
    BMI LFDB1                   ; FDB4
    DEX                         ; FDB6
    BNE LFDAC                   ; FDB7
    LDA #$C0                    ; FDB9
    STA JOY2                    ; FDBB
    LDX #$00                    ; FDBE
    LDA #$3F                    ; FDC0
    STA PPUADDR                 ; FDC2
    LDA #$00                    ; FDC5
    STA PPUADDR                 ; FDC7
LFDCA:
    LDA #$3F                    ; FDCA
    STA PPUDATA                 ; FDCC
    DEX                         ; FDCF
    BNE LFDCA                   ; FDD0
    LDA #$20                    ; FDD2
    STA PPUADDR                 ; FDD4
    LDA #$00                    ; FDD7
    STA PPUADDR                 ; FDD9
    LDX #$00                    ; FDDC
    LDY #$00                    ; FDDE
LFDE0:
    LDA #$00                    ; FDE0
    STA PPUDATA                 ; FDE2
    INY                         ; FDE5
    BNE LFDE0                   ; FDE6
    INX                         ; FDE8
    CPX #$10                    ; FDE9
    BNE LFDE0                   ; FDEB
    LDA #$00                    ; FDED
    LDX #$00                    ; FDEF
LFDF1:
    STA $00,X                   ; FDF1
    STA OAMBuffer,X             ; FDF3
    STA VramQueue,X             ; FDF6
    STA PaletteBuffer,X         ; FDF9
    STA SndMuteRequest,X        ; FDFC
    STA BallDirection,X         ; FDFF
    STA $0700,X                 ; FE02
    INX                         ; FE05
    BNE LFDF1                   ; FE06
    LDA MenuArg2018             ; FE08
    STA Reg2018_Shadow          ; FE0B
    LDA MenuArgChrBase          ; FE0D
    STA LaunchChrBase           ; FE10
    LDA MenuArgSubGame          ; FE12
    STA LaunchSubGame           ; FE15
    LDA #$00                    ; FE17
    STA SND_CHN                 ; FE19
    LDA #<NMIAPPFun             ; FE1C
    STA NMIFunPtr               ; FE1E
    LDA #>NMIAPPFun             ; FE20
    STA NMIFunPtrHi             ; FE22
    LDA #<LFF1D                 ; FE24
    STA IRQFunPtr               ; FE26
    LDA #>LFF1D                 ; FE28
    STA IRQFunPtrHi             ; FE2A
    LDA #$00                    ; FE2C
    STA IRQEnable               ; FE2E
    LDA #$FF                    ; FE30
    STA PortC000Val             ; FE32
    LDA #$80                    ; FE34
    STA PPUCTRL                 ; FE36
    LDA #$1E                    ; FE39
    STA PPUMASK                 ; FE3B
    CLI                         ; FE3E
LFE3F:
    LDA #$80                    ; FE3F
    STA NMIFlag                 ; FE41
    LDA #$88                    ; FE43
    STA PPUCTRL_Shadow          ; FE45
    LDA #$00                    ; FE47
    STA PPUMASK_Shadow          ; FE49
    LDA #$00                    ; FE4B
    STA Reg4106_Shadow          ; FE4D
    LDA #$FE                    ; FE4F
    STA SndRequest              ; FE51
    JSR ClrACTFun               ; FE54
    JSR JmpReadPadsTwice        ; FE57
    JSR StartGameBank           ; FE5A
    LDA NMIFlag                 ; FE5D
    AND #$7F                    ; FE5F
    STA NMIFlag                 ; FE61
    JSR WaitNMI                 ; FE63
    JMP LFE3F                   ; FE66
NMI:
    PHP                         ; FE69
    PHA                         ; FE6A
    TXA                         ; FE6B
    PHA                         ; FE6C
    TYA                         ; FE6D
    PHA                         ; FE6E
    JSR JmpNMIFunPtr            ; FE6F
    LDA Addr8000Bank            ; FE72
    PHA                         ; FE74
    LDA #$0C                    ; FE75
    STA Addr8000Bank            ; FE77
    JSR MapRom8000              ; FE79
    JSR UpdateSound             ; FE7C
    PLA                         ; FE7F
    STA Addr8000Bank            ; FE80
    JSR MapRom8000              ; FE82
    PLA                         ; FE85
    TAY                         ; FE86
    PLA                         ; FE87
    TAX                         ; FE88
    PLA                         ; FE89
    PLP                         ; FE8A
    RTI                         ; FE8B
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE8C
; data region $21FE8F-$21FE8F (unused): bank 10F $FE8F: a lone RTS after JmpNMIFunPtr's JMP (NMIFunPtr) at $FE8C; nothing jumps to $FE8F
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE90
    LDA #$00                    ; FE93
    STA NmiClearedBytes         ; FE95
    STA NmiClearedBytes+1       ; FE97
    STA NmiClearedBytes+2       ; FE99
    JSR RestartIrqTimer         ; FE9B
    LDA PPUCTRL_Shadow          ; FE9E
    AND #$7F                    ; FEA0
    STA PPUCTRL                 ; FEA2
    LDA PPUMASK_Shadow          ; FEA5
    AND #$E7                    ; FEA7
    STA PPUMASK                 ; FEA9
    LDA NMIFlag                 ; FEAC
    AND #$80                    ; FEAE
    BNE LFEE3                   ; FEB0
    LDA FrameCounter            ; FEB2
    CLC                         ; FEB4
    ADC #$01                    ; FEB5
    STA FrameCounter            ; FEB7
    LDA FrameCounterMid         ; FEB9
    ADC #$00                    ; FEBB
    STA FrameCounterMid         ; FEBD
    LDA FrameCounterHi          ; FEBF
    ADC #$00                    ; FEC1
    STA FrameCounterHi          ; FEC3
    JSR WriteChrBanks           ; FEC5
    JSR NmiVramBurst            ; FEC8
    JSR NmiVramBurstColumn      ; FECB
    JSR FlushVramQueue          ; FECE
    JSR UploadPalette           ; FED1
    LDA #$00                    ; FED4
    STA VT_DMACTRL              ; FED6
    LDA #$00                    ; FED9
    STA OAMADDR                 ; FEDB
    LDA #$02                    ; FEDE
    STA OAMDMA                  ; FEE0
LFEE3:
    LDA ScrollX                 ; FEE3
    STA PPUSCROLL               ; FEE5
    LDA ScrollY                 ; FEE8
    STA PPUSCROLL               ; FEEA
    LDA Reg4106_Shadow          ; FEED
    STA VT_4106                 ; FEEF
    LDA Reg2010_Shadow          ; FEF2
    STA VT_GFXCTRL1             ; FEF4
    LDA Reg2018_Shadow          ; FEF7
    STA VT_CHR_VA18             ; FEF9
    LDA PPUCTRL_Shadow          ; FEFC
    ORA #$80                    ; FEFE
    STA PPUCTRL                 ; FF00
    LDA PPUMASK_Shadow          ; FF03
    STA PPUMASK                 ; FF05
    RTS                         ; FF08
IRQ:
    PHP                         ; FF09
    PHA                         ; FF0A
    TXA                         ; FF0B
    PHA                         ; FF0C
    TYA                         ; FF0D
    PHA                         ; FF0E
    JSR JmpIRQFunPtr            ; FF0F
    PLA                         ; FF12
    TAY                         ; FF13
    PLA                         ; FF14
    TAX                         ; FF15
    PLA                         ; FF16
    PLP                         ; FF17
    RTI                         ; FF18
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF19
    .byte $60
LFF1D:
    LDY #$0A                    ; FF1D
LFF1F:
    DEY                         ; FF1F
    BNE LFF1F                   ; FF20
    LDA #$00                    ; FF22
    STA VT_TIMER_IRQOFF         ; FF24
    LDA IrqPpuAddrHi            ; FF27
    STA PPUADDR                 ; FF29
    LDA IrqPpuAddrLo            ; FF2C
    STA PPUADDR                 ; FF2E
    LDA IrqScrollX              ; FF31
    STA PPUSCROLL               ; FF33
    LDA IrqScrollY              ; FF36
    STA PPUSCROLL               ; FF38
    LDA IrqPPUCTRL              ; FF3B
    STA PPUCTRL                 ; FF3D
    LDA IrqPPUMASK              ; FF40
    STA PPUMASK                 ; FF42
    RTS                         ; FF45
; data region $21FF46-$21FFEE (other): bank 10F $FF46-$FFEE: $00 fill between the last routine (the IRQ hook's RTS at $FF45) and the CPU vectors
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
    .byte $00,$00,$00,$00
    .addr NMI                   ; FFFA
LFFFC:
    .addr ProMain               ; FFFC
; data region $21FFFE-$21FFFF (table): bank 10F: the IRQ/BRK vector ($FFFE -> IRQ $FF09), read by the CPU only when an IRQ or BRK happens; Pool Pro never enables the timer IRQ (IRQEnable is only set to 0, at $FE2E)
    .addr IRQ                   ; FFFE
