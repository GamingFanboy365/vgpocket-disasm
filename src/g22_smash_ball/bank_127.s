; Smash Ball -- bank $127, file $24E000-$24FFFF, CPU $E000-$FFFF
; code 4282 bytes, CPU data 31, graphics 0, untouched 6063
.segment "BANK_127"

; data region $24E000-$24E000 (unused): bank number byte $07 (the bank's place in the program block, like $06 at $126:$C000 and $04 at $124:$8000); no code reads $E000 (no operand for it in banks 124-127)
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
; data region $24E181-$24E182 (unused): two bytes of a 256-entry, 4-byte speed table $E001-$E400 (X/Y speed pairs around a circle, the layout of Fire Fight's $07E:$C001 table read by SetObjectSpeedFromTable), which nothing in Smash Ball reads (no operand or immediate pair gives an address in $E001-$E400 in banks 124-127); the rest of it is identified as a copy
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $24E201-$24E202 (unused): two more bytes of the never-read speed table $E001-$E400 (see $E181)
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
; data region $24E401-$24E501 (unused): a 257-byte arctangent table rising from 0 to $20 (angle for the ratio smaller/larger x 256): byte for byte Earth'sstarfighter's aim-angle table $040:$8E28 read by GetAimAngle; nothing in Smash Ball reads it: no operand gives $E401-$E501 in banks 124-127 (the equal byte pairs are notes in the sound streams of bank 124)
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
; data region $24E502-$24E528 (unused): five small library routines that nothing calls, a byte stack at $0600 with pointer $0D (init $0D = $FF; push/pull with X; push/pull with Y), each ending RTS: the same bytes that start the fixed bank of most games at $E001, here placed after the tables; no JSR/JMP operand, word or immediate pair in banks 124-127 gives $E502, $E507, $E510, $E518 or $E521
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
; data region $24E5A7-$24E5A7 (unused): bank 127 $E5A7: first byte (LDA opcode) of the routine at $E5A7 (LDA $2002 / BPL $E5A7 / LDA $2002 / BMI $E5AC / RTS), which waits for PPUSTATUS bit 7 to be set and then clear; nothing reaches it: it follows the RTS at $E5A6, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 120-127 gives $E5A7; the read flag in the log is only the discarded read after the RTS at $E5A6; the bytes after it are noted at $E5A8
    .byte $AD
; data region $24E5A8-$24E5B1 (unused): never-run code inside a routine whose bytes before $E5A8 are identified: (operand of LDA $2002), BPL $E5A7, LDA $2002, BMI $E5AC, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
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
    STA $04                     ; E64E
    PLA                         ; E650
    STA $05                     ; E651
    LDA ($04),Y                 ; E653
    STA $02                     ; E655
    INY                         ; E657
    LDA ($04),Y                 ; E658
    STA $03                     ; E65A
    JMP ($0002)                 ; E65C
; data region $24E65F-$24E68A (unused): never-run code from $E65F (after the JMP at $E65C): STA $34, LDA #$00, STA $33, RTS, LDA $34, AND #$F0, CLC, ADC #$10, STA $34, LDA #$00, STA $33, RTS, INC $34, LDA #$00, STA $33, RTS, STA $33, RTS, LDA $33, AND #$F0, CLC, ADC #$10, STA $33, RTS, INC $33, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $E65F, $E666, $E674, $E67B, $E67E, $E688 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $85,$34,$A9,$00,$85,$33,$60,$A5,$34,$29,$F0,$18,$69,$10,$85,$34
    .byte $A9,$00,$85,$33,$60,$E6,$34,$A9,$00,$85,$33,$60,$85,$33,$60,$A5
    .byte $33,$29,$F0,$18,$69,$10,$85,$33,$60,$E6,$33,$60
MapRom8000:
    LDA Addr8000Bank            ; E68B
    STA VT_PRG_8000             ; E68D
    RTS                         ; E690
    .byte $A5,$36,$8D,$08,$41,$60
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
; data region $24E6B6-$24E6B6 (unused): bank 127 $E6B6: first byte (JSR opcode) of the routine at $E6B6 (JSR $E6BA / RTS), a kernel wrapper around ReadPadsTwice ($E6BA); nothing reaches it: it follows the RTS at $E6B5, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 120-127 gives $E6B6; the read flag in the log is only the discarded read after the RTS at $E6B5; the bytes after it are noted at $E6B7
    .byte $20
; data region $24E6B7-$24E6B9 (unused): never-run code inside a routine whose bytes before $E6B7 are identified: (operand of JSR $E6BA), RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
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
; NMI: if $8C bit 5 is set, pushes a buffered column to the PPU with +32 increment (the column twin of NmiVramBurst)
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
; data region $24E869-$24E8CE (unused): never-run library code: $E869 (a nametable address in $04/$05 from (($20 + $17) / 8) & $1F shifted left and (($1F + $16) / 8) & $1F * 2 added, plus $20 in the high byte; RTS $E8A8) and $E8A9 (JSR $E869, then queue the address, a count of 1 and the tile word $00/$01 in the buffer $0300,Y with pointer $32; RTS $E8CE); no JSR/JMP operand, word or immediate pair in banks 124-127 gives $E869 or $E8A9 except the JSR at $E8A9
    .byte $A5,$20,$18,$65,$17,$4A,$4A,$4A,$29,$1F,$85,$04,$A9,$00,$85,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$A5,$1F,$18,$65,$16,$4A,$4A,$4A
    .byte $29,$1F,$0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60
    .byte $20,$69,$E8,$A4,$32,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$32,$60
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
    STA a:$0010,Y               ; E95C
    INY                         ; E95F
    CPY #$05                    ; E960
    BNE LE93F                   ; E962
    RTS                         ; E964
LE965:
; data region $24E965-$24E96E (unused): divisor tables of the never-run decimal conversion routine $E93D (library code): low bytes $E965 ($10,$E8,$64,$0A,$01) and high bytes $E96A ($27,$03,$00,$00,$00), i.e. 10000, 1000, 100, 10, 1, read only by its LDA $E965,Y / LDA $E96A,Y (Y = 0-4)
    .byte $10,$E8,$64,$0A,$01
LE96A:
    .byte $27,$03,$00,$00,$00
; data region $24E96F-$24E984 (unused): never-run library code $E96F after the decimal tables: LDA $9B, ASL, TAY, then the word $00A1,Y/$00A2,Y + $0E/$0F, RTS (the same routine as Free Throws $13F:$E486 on other variables); no JSR/JMP operand, word or immediate pair in banks 124-127 gives $E96F
    .byte $A5,$9B,$0A,$A8,$B9,$A1,$00,$18,$65,$0E,$99,$A1,$00,$B9,$A2,$00
    .byte $65,$0F,$99,$A2,$00,$60
RestartIrqTimer:
; if IRQEnable, writes PortC000Val ($24) to $4101/$4102; then writes to $4103 + IRQEnable (IRQ off or on)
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
; data region $24E9B3-$24E9B3 (unused): bank 127 $E9B3: first byte (STA opcode) of the routine at $E9B3 (STA $61 / LDA $92 / STA $63 / LDA $91 / LSR / LSR / LSR / LSR / STA $67 / LDA $94 / STA $64 / LDA $93 / LSR / LSR ...), the kernel's map position setup (camera $91-$94 into $61/$63/$67/$64/$68, then JSR $EF61); nothing reaches it: it follows the RTS at $E9B2, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 120-127 gives $E9B3; the read flag in the log is only the discarded read after the RTS at $E9B2; the bytes after it are noted at $E9B4
    .byte $85
; data region $24E9B4-$24E9D3 (unused): never-run code inside a routine whose bytes before $E9B4 are identified: (operand of STA $61), LDA $92, STA $63, LDA $91, LSR, LSR, LSR, LSR, STA $67, LDA $94, STA $64, LDA $93, LSR, LSR, LSR, LSR, STA $68, JSR $EF61, RTS, JMP $F4A1; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives $E9D1, and no decoded code branches into it
    .byte $61,$A5,$92,$85,$63,$A5,$91,$4A,$4A,$4A,$4A,$85,$67,$A5,$94,$85
    .byte $64,$A5,$93,$4A,$4A,$4A,$4A,$85,$68,$20,$61,$EF,$60,$4C,$A1,$F4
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
; data region $24E9EE-$24E9EE (unused): bank 127 $E9EE: first byte (LDA opcode) of the routine at $E9EE (LDA $1D / AND #$DF / STA $1D / RTS), which clears bit 5 of $1D; nothing reaches it: it follows the RTS at $E9ED, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 120-127 gives $E9EE; the read flag in the log is only the discarded read after the RTS at $E9ED; the bytes after it are noted at $E9EF
    .byte $A5
; data region $24E9EF-$24E9FE (unused): never-run code inside a routine whose bytes before $E9EF are identified: (operand of LDA $1D), AND #$DF, STA $1D, RTS, LDA #$FE, STA $05CD, RTS, STA $05CD, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $E9F5, $E9FB (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $1D,$29,$DF,$85,$1D,$60,$A9,$FE,$8D,$CD,$05,$60,$8D,$CD,$05,$60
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
    STA ScreenOffset            ; EA21
    LDA $05                     ; EA23
    STA QueueBlockArgs          ; EA25
    LDA $02                     ; EA27
    STA QueueBlockArgs+1        ; EA29
    LDA $03                     ; EA2B
    STA QueueBlockArgs+2        ; EA2D
    LDA $06                     ; EA2F
    STA QueueBlockArgs+3        ; EA31
    LDA $07                     ; EA33
    STA QueueBlockArgs+4        ; EA35
    JSR QueueScreenBlock        ; EA37
    LDA ScreenOffset            ; EA3A
    STA $04                     ; EA3C
    LDA QueueBlockArgs          ; EA3E
    STA $05                     ; EA40
    LDA QueueBlockArgs+1        ; EA42
    STA $02                     ; EA44
    LDA QueueBlockArgs+2        ; EA46
    STA $03                     ; EA48
    LDA QueueBlockArgs+3        ; EA4A
    STA $06                     ; EA4C
    LDA QueueBlockArgs+4        ; EA4E
    STA $07                     ; EA50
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
; data region $24EC04-$24EC07 (table): entries 2 and 3 (words DrawNametablesLayout2 $EC37 and DrawNametablesLayout3 $EC56) of the jump table after JSR JumpTableA at $EBFD in DrawStageNametables, indexed by StageLayout & 3; layouts 2 and 3 did not occur in recorded play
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
    LDA #$05                    ; EC7F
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
    ADC #$05                    ; ED2A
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
    ADC #$05                    ; EDBD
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
; data region $24EF3D-$24EF3D (unused): bank 127 $EF3D: entry 0 ($03) of the 4-byte attribute mask table at $EF3D ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $EF3D,Y at $EE45 in the attribute part of the kernel's screen block routine $EDAB-$EF3C with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $EE2E, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $EE3C): Y = 0 is the top-left quadrant; in this game the routine is never run: its only caller is JSR $EDAB at $EA52 in the kernel wrapper that saves $04/$05/$02/$03/$06/$07 in $17-$1C around JSR $ED18 and reloads them for this routine ($EA1F-$EA55), which nothing reaches either: no JSR/JMP operand or branch from outside gives an instruction address in $EA1F-$EA55, and no pointer word or lo/hi immediate pair in banks 120-127 gives its entry $EA1F; the same holds for $EDAB-$EF3C apart from that JSR; no recording reads the table (no read flag on $EF3D-$EF40); entries 1-3 at $EF3E are counted as copies of bytes that other games read
    .byte $03,$0C,$30,$C0
LEF41:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LEF51:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
    .byte $A5,$1D,$29,$7F,$8D,$00,$20,$A5,$1E,$29,$F7,$29,$EF,$8D,$01,$20
    .byte $20,$CF,$E8,$20,$9C,$E5,$20,$B2,$E5,$A5,$23,$8D,$06,$41,$A5
; data region $24EF80-$24EF80 (unused): never-run code inside a routine whose bytes before $EF80 are identified: (operand of LDA $61) (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $61,$0A,$A8,$B9,$1D,$C1,$85,$04,$B9,$1E,$C1,$85,$05,$90,$0A,$B9
    .byte $1D,$C2,$85,$04,$B9,$1E,$C2,$85,$05,$A0,$00,$B1,$04,$85
; data region $24EF9E-$24EFE7 (unused): never-run code inside a routine whose bytes before $EF9E are identified: (operand of STA $86), INY, LDA ($04),Y, STA $87, INY, LDA ($04),Y, STA $00, INY, LDA ($04),Y, STA $01, LDA $86, STA $35, JSR $E68B, LDY #$00, LDA ($00),Y, STA $73, INY, LDA ($00),Y, STA $74, INY, LDA ($00),Y, STA $75, INY ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $86,$C8,$B1,$04,$85,$87,$C8,$B1,$04,$85,$00,$C8,$B1,$04,$85,$01
    .byte $A5,$86,$85,$35,$20,$8B,$E6,$A0,$00,$B1,$00,$85,$73,$C8,$B1,$00
    .byte $85,$74,$C8,$B1,$00,$85,$75,$C8,$B1,$00,$85,$76,$C8,$B1,$00,$85
    .byte $95,$C8,$B1,$00,$85,$96,$C8,$B1,$00,$85,$88,$C8,$B1,$00,$85,$89
    .byte $C8,$B1,$00,$85,$8A,$C8,$B1,$00,$85,$8B,$C8,$B1,$00,$85,$77,$C8
    .byte $B1,$00,$85,$78,$C8,$B1,$00,$85,$79,$C8,$B1,$00,$85,$7A,$C8,$B1
    .byte $00,$85
LF000:
    .byte $7B,$C8,$B1,$00,$85
; data region $24F005-$24F0BC (unused): never-run code inside a routine whose bytes before $F005 are identified: (operand of STA $7C), INY, LDA ($00),Y, STA $7F, INY, LDA ($00),Y, STA $80, INY, LDA ($00),Y, STA $7D, INY, LDA ($00),Y, STA $7E, INY, LDA ($00),Y, STA $81, INY, LDA ($00),Y, STA $82, LDA #$00, STA $20, STA $1F, STA $6B, STA $6C ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $7C,$C8,$B1,$00,$85,$7F,$C8,$B1,$00,$85,$80,$C8,$B1,$00,$85,$7D
    .byte $C8,$B1,$00,$85,$7E,$C8,$B1,$00,$85,$81,$C8,$B1,$00,$85,$82,$A9
    .byte $00,$85,$20,$85,$1F,$85,$6B,$85,$6C,$A9,$00,$85,$97,$85,$98,$85
    .byte $8C,$A5,$29,$29,$6D,$09,$04,$05,$87,$85,$29,$8D,$10,$20,$A5,$29
    .byte $29,$10,$F0,$16,$A5,$4D,$18,$69,$00,$0A,$18,$65,$88,$85,$88,$A5
    .byte $4D,$18,$69,$00,$0A,$18,$65,$89,$85,$89,$A5,$29,$29,$10,$D0,$1C
    .byte $A5,$4D,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$88,$85,$88,$A5,$4D
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$89,$85,$89,$A5,$88,$85,$46
    .byte $A5,$89,$85,$47,$20,$97,$E6,$A5,$2A,$29,$F7,$05,$8A,$85,$2A,$8D
    .byte $18,$20,$20,$82,$F1,$A5,$63,$85,$65,$A5,$64,$85,$66,$A5,$67,$85
    .byte $69,$A5,$68,$85,$6A,$A5,$6B,$85,$6D,$A5,$6C,$85,$6E,$20,$AD,$F7
    .byte $85,$85,$A5,$7B,$85,$04,$A5,$7C,$85,$05,$A0,$00,$A2,$00,$B1,$04
    .byte $9D,$00,$04,$C8,$B1,$04,$9D,$80,$04,$C8,$E8,$E0,$10,$D0,$EF,$A2
    .byte $00,$B1,$04,$9D,$20,$04,$C8,$B1,$04,$9D,$A0,$04,$C8,$E8,$E0,$10
    .byte $D0,$EF,$A2,$00,$B1,$04,$9D,$40,$04,$C8,$B1,$04,$9D,$C0,$04,$C8
    .byte $E8,$E0,$10,$D0,$EF,$A2,$00,$B1,$04,$9D,$60,$04,$C8,$B1,$04,$9D
    .byte $E0,$04,$C8,$E8,$E0,$10,$D0,$EF,$AD,$00,$04,$8D,$08,$04,$8D,$10
    .byte $04,$8D,$18,$04,$20,$9C,$E5,$20,$B2,$E5,$A5,$1F,$8D,$05,$20,$A5
    .byte $20,$8D,$05,$20,$A5,$29,$8D,$10,$20,$A5,$1D,$8D,$00,$20,$A5,$1E
    .byte $8D,$01,$20,$60
    LDA CamScreenRow            ; F139
    STA MapScreenRow            ; F13B
    LDA CamMetaRow              ; F13D
    STA MapMetaRow              ; F13F
    LDA CamTileRow              ; F141
    STA MapTileRow              ; F143
    LDA #$1E                    ; F145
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
; data region $24F182-$24F18F (unused): never-run code from $F182 (after the RTS at $F181): LDA $64, STA $66, LDA $68, STA $6A, LDA $6C, STA $6E, LDA #$20 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives $F182 other than JSRs in never-run code at $F097, and no decoded code branches into it
    .byte $A5,$64,$85,$66,$A5,$68,$85,$6A,$A5,$6C,$85,$6E,$A9,$20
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
    STA $10                     ; F1CF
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
    DEC $10                     ; F20A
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
    STA $10                     ; F28A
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
    DEC $10                     ; F2CA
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
    STA $16                     ; F36B
    RTS                         ; F36D
GetMapMetatile:
    LDA ScreenOffset            ; F36E
    TAY                         ; F370
    LDA (MapScreenTable),Y      ; F371
    STA $04                     ; F373
    INY                         ; F375
    LDA (MapScreenTable),Y      ; F376
    STA $05                     ; F378
    LDY $16                     ; F37A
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
; data region $24F3B8-$24F4B2 (unused): never-run code from $F3B8 (after the RTS at $F3B7): LDA $17, TAY, LDA ($7D),Y, STA $04, INY, LDA ($7D),Y, STA $05, LDY $16, LDA ($04),Y, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC $81, STA $04, LDA $05, ADC $82, STA $05, LDA $6D, AND #$01 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $F3B8, $F42C, $F4A1 (the instructions after each RTS/JMP) other than JSRs in never-run code at $E9D1, and no decoded code branches into it
    .byte $A5,$17,$A8,$B1,$7D,$85,$04,$C8,$B1,$7D,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$81,$85,$04,$A5,$05,$65,$82,$85,$05,$A5,$6D,$29,$01,$0A
    .byte $A8,$A5,$6E,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8,$B1,$04,$48,$A5
    .byte $6D,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$6E
    .byte $85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00,$91,$04,$68,$A0
    .byte $01,$91,$04,$60,$A5,$17,$A8,$B1,$7D,$85,$04,$C8,$B1,$7D,$85,$05
    .byte $A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$81,$85,$04,$A5,$05,$65,$82,$85,$05,$A5
    .byte $6D,$29,$01,$0A,$A8,$A5,$6E,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$6D,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$6E,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60,$A5,$8C,$C9,$00,$F0,$5C,$C9
    .byte $FF,$F0,$58,$C9,$80,$D0,$54,$A5,$86,$85,$35,$20,$8B,$E6,$20,$AC
    .byte $F8,$20,$26,$F7,$20,$C1,$F7,$20,$04,$F5,$20,$5F,$F6,$20,$9E,$F6
    .byte $20,$C0,$F6,$20,$04,$F7,$20,$90,$F5,$A9,$00,$85,$01,$A5
; data region $24F4D6-$24F90A (unused): never-run code inside a routine whose bytes before $F4D6 are identified: (operand of LDA $83), BPL $F4DD, LDA #$FF, STA $01, LDA $91, CLC, ADC $83, STA $91, LDA $92, ADC $01, STA $92, LDA #$00, STA $01, LDA $84, BPL $F4F6, LDA #$FF, STA $01, LDA $93, CLC, ADC $84, STA $93, LDA $94, ADC $01, STA $94 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $F504, $F590, $F65F, $F69E, $F6C0, $F704, $F726, $F7AD, $F7C1, $F8AC, $F909 (the instructions after each RTS/JMP) other than JSRs in never-run code at $F0B2, and no decoded code branches into it
    .incbin "baserom.bin", $24F4D6, $044F   ; never accessed in recorded play
; data region $24F925-$24F925 (unused): never-run code inside a routine whose bytes before $F925 are identified: (operand of ADC $68) (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $68,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $24F93F-$24F946 (unused): never-run code inside a routine whose bytes before $F93F are identified: (operand of SBC $95), LDA $01, SBC $96, RTS, LDA $63 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives $F945 other than JSRs in never-run code at $F779, $F858, and no decoded code branches into it
    .byte $95,$A5,$01,$E5,$96,$60,$A5,$63,$85,$00,$A9,$00,$85,$01,$06,$00
    .byte $26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26,$01,$A5,$00
    .byte $18,$65
; data region $24F961-$24F961 (unused): never-run code inside a routine whose bytes before $F961 are identified: (operand of ADC $67) (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $67,$85,$00,$A5,$01,$69,$00,$85,$01,$A5,$00,$18,$65,$0F,$85,$00
    .byte $A5,$01,$69,$00,$85,$01,$A5,$00,$38,$E5
; data region $24F97B-$24F97F (unused): never-run code inside a routine whose bytes before $F97B are identified: (operand of SBC $75), LDA $01, SBC $76 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $75,$A5,$01,$E5,$76,$60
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
; data region $24F9FF-$24FA04 (unused): never-run code $F9FF after the table $F9E0-$F9FE: LDA $43, ORA #$20, STA $43, LDX #$00 (continues into bytes identified as a copy of code of other games); no JSR/JMP operand, word or immediate pair in banks 124-127 gives $F9FF (the equal pairs are in graphics)
    .byte $A5,$43,$09,$20,$85,$43,$A2,$00,$86,$16,$A6,$16,$BD,$B8,$60,$29
    .byte $C0,$F0,$4D,$BD,$58,$60,$C9,$FF,$F0,$46,$BD,$C8,$60,$29,$80,$D0
    .byte $20,$BD,$20,$60,$38,$E5
; data region $24FA25-$24FA3D (unused): never-run code inside a routine whose bytes before $FA25 are identified: (operand of SBC $91), STA $6048,X, LDA $6028,X, SBC $92, BNE $FA5F, LDA $6038,X, SEC, SBC $93, STA $6050,X, LDA $6040,X, SBC $94 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $91,$9D,$48,$60,$BD,$28,$60,$E5,$92,$D0,$2F,$BD,$38,$60,$38,$E5
    .byte $93,$9D,$50,$60,$BD,$40,$60,$E5,$94,$D0,$1F,$BD,$48,$60,$85,$AD
    .byte $BD,$50,$60,$85,$AF,$BD,$60,$60,$85,$B2,$BD,$60,$61,$85,$B7,$BD
    .byte $58,$61,$85
; data region $24FA58-$24FA6D (unused): never-run code inside a routine whose bytes before $FA58 are identified: (operand of STA $35), JSR $E68B, JSR $FA6F, LDX $16, INX, STX $16, CPX #$08, BNE $FA09, LDA $43, AND #$DF, STA $43 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives an address in it, and no decoded code branches into it
    .byte $35,$20,$8B,$E6,$20,$6F,$FA,$A6,$16,$E8,$86,$16,$E0,$08,$D0,$A1
    .byte $A5,$43,$29,$DF,$85,$43,$60
DrawObject:
    LDA $6058,X                 ; FA6F
    ASL A                       ; FA72
    TAY                         ; FA73
    LDA $9000,Y                 ; FA74
    STA $04                     ; FA77
    LDA $9001,Y                 ; FA79
    STA $05                     ; FA7C
    BCC LFA8A                   ; FA7E
    LDA $9100,Y                 ; FA80
    STA $04                     ; FA83
    LDA $9101,Y                 ; FA85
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
    LDX $16                     ; FBF7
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
    LDA B125_9000,Y             ; FD15
    STA $04                     ; FD18
    LDA B125_9000+1,Y           ; FD1A
    STA $05                     ; FD1D
    BCC LFD2B                   ; FD1F
    LDA B125_9100,Y             ; FD21
    STA $04                     ; FD24
    LDA B125_9100+1,Y           ; FD26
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
    STA GameFrameCount,X        ; FE2D
    STA BracketChars,X          ; FE30
    INX                         ; FE33
    BNE LFE1F                   ; FE34
    LDA MenuArg2018             ; FE36
    STA Reg2018_Shadow          ; FE39
    LDA MenuArgChrBase          ; FE3B
    STA LaunchChrBase           ; FE3E
    LDA MenuArgSubGame          ; FE40
    STA LaunchSubGame           ; FE43
    LDA #$00                    ; FE45
    STA SND_CHN                 ; FE47
    LDA #<NMIAPPFun             ; FE4A
    STA NMIFunPtr               ; FE4C
    LDA #>NMIAPPFun             ; FE4E
    STA NMIFunPtrHi             ; FE50
    LDA #<LFF48                 ; FE52
    STA IRQFunPtr               ; FE54
    LDA #>LFF48                 ; FE56
    STA IRQFunPtrHi             ; FE58
    LDA #$00                    ; FE5A
    STA IRQEnable               ; FE5C
    LDA #$FF                    ; FE5E
    STA PortC000Val             ; FE60
    LDA #$80                    ; FE62
    STA PPUCTRL                 ; FE64
    LDA #$1E                    ; FE67
    STA PPUMASK                 ; FE69
    CLI                         ; FE6C
MainLoop:
; NMIFlag = $80, PPU shadows, sound request $05CD = $FE, ClrACTFun, RunGame, clear NMIFlag bit 7, WaitNMI, JMP to itself
    LDA #$80                    ; FE6D
    STA NMIFlag                 ; FE6F
    LDA #$88                    ; FE71
    STA PPUCTRL_Shadow          ; FE73
    LDA #$00                    ; FE75
    STA PPUMASK_Shadow          ; FE77
    LDA #$48                    ; FE79
    STA Reg2010_Shadow          ; FE7B
    LDA #$FE                    ; FE7D
    STA SndRequest              ; FE7F
    JSR ClrACTFun               ; FE82
    JSR RunGame                 ; FE85
    LDA NMIFlag                 ; FE88
    AND #$7F                    ; FE8A
    STA NMIFlag                 ; FE8C
    JSR WaitNMI                 ; FE8E
    JMP MainLoop                ; FE91
NMI:
    PHP                         ; FE94
    PHA                         ; FE95
    TXA                         ; FE96
    PHA                         ; FE97
    TYA                         ; FE98
    PHA                         ; FE99
    JSR JmpNMIFunPtr            ; FE9A
    LDA Addr8000Bank            ; FE9D
    PHA                         ; FE9F
    LDA #$04                    ; FEA0
    STA Addr8000Bank            ; FEA2
    JSR MapRom8000              ; FEA4
    JSR UpdateSound             ; FEA7
    PLA                         ; FEAA
    STA Addr8000Bank            ; FEAB
    JSR MapRom8000              ; FEAD
    PLA                         ; FEB0
    TAY                         ; FEB1
    PLA                         ; FEB2
    TAX                         ; FEB3
    PLA                         ; FEB4
    PLP                         ; FEB5
    RTI                         ; FEB6
JmpNMIFunPtr:
; JMP (NMIFunPtr)
    JMP (NMIFunPtr)             ; FEB7
; data region $24FEBA-$24FEBA (unused): RTS after the JMP ($0041) at $FEB7 that ends the routine before it: never reached (no branch, JSR/JMP operand or word gives $FEBA)
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FEBB
    LDA #$00                    ; FEBE
    STA NmiClearedBytes         ; FEC0
    STA NmiClearedBytes+1       ; FEC2
    STA NmiClearedBytes+2       ; FEC4
    JSR RestartIrqTimer         ; FEC6
    LDA PPUCTRL_Shadow          ; FEC9
    AND #$7F                    ; FECB
    STA PPUCTRL                 ; FECD
    LDA PPUMASK_Shadow          ; FED0
    AND #$E7                    ; FED2
    STA PPUMASK                 ; FED4
    LDA NMIFlag                 ; FED7
    AND #$80                    ; FED9
    BNE LFF0E                   ; FEDB
    LDA FrameCounter            ; FEDD
    CLC                         ; FEDF
    ADC #$01                    ; FEE0
    STA FrameCounter            ; FEE2
    LDA FrameCounterMid         ; FEE4
    ADC #$00                    ; FEE6
    STA FrameCounterMid         ; FEE8
    LDA FrameCounterHi          ; FEEA
    ADC #$00                    ; FEEC
    STA FrameCounterHi          ; FEEE
    JSR WriteChrBanks           ; FEF0
    JSR NmiVramBurst            ; FEF3
    JSR NmiVramBurstColumn      ; FEF6
    JSR FlushVramQueue          ; FEF9
    JSR UploadPalette           ; FEFC
    LDA #$00                    ; FEFF
    STA VT_DMACTRL              ; FF01
    LDA #$00                    ; FF04
    STA OAMADDR                 ; FF06
    LDA #$02                    ; FF09
    STA OAMDMA                  ; FF0B
LFF0E:
    LDA ScrollX                 ; FF0E
    STA PPUSCROLL               ; FF10
    LDA ScrollY                 ; FF13
    STA PPUSCROLL               ; FF15
    LDA Reg4106_Shadow          ; FF18
    STA VT_4106                 ; FF1A
    LDA Reg2010_Shadow          ; FF1D
    STA VT_GFXCTRL1             ; FF1F
    LDA Reg2018_Shadow          ; FF22
    STA VT_CHR_VA18             ; FF24
    LDA PPUCTRL_Shadow          ; FF27
    ORA #$80                    ; FF29
    STA PPUCTRL                 ; FF2B
    LDA PPUMASK_Shadow          ; FF2E
    STA PPUMASK                 ; FF30
    RTS                         ; FF33
IRQ:
    PHP                         ; FF34
    PHA                         ; FF35
    TXA                         ; FF36
    PHA                         ; FF37
    TYA                         ; FF38
    PHA                         ; FF39
    JSR JmpIRQFunPtr            ; FF3A
    PLA                         ; FF3D
    TAY                         ; FF3E
    PLA                         ; FF3F
    TAX                         ; FF40
    PLA                         ; FF41
    PLP                         ; FF42
    RTI                         ; FF43
JmpIRQFunPtr:
; JMP (IRQFunPtr)
    JMP (IRQFunPtr)             ; FF44
; data region $24FF47-$24FF6F (unused): never-run code from $FF47 (after the JMP at $FF44): RTS, LDY #$0A, DEY, BNE $FF4A, LDA #$00, STA $4103, LDA $21, STA $2006, LDA $22, STA $2006, LDA $27, STA $2005, LDA $28, STA $2005, LDA $25, STA $2000, LDA $26, STA $2001 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 120-127 outside this run gives its entry points $FF47, $FF48 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $60
LFF48:
    .byte $A0,$0A,$88,$D0,$FD,$A9,$00,$8D,$03,$41,$A5,$21,$8D,$06,$20,$A5
    .byte $22,$8D,$06,$20,$A5,$27,$8D,$05,$20,$A5,$28,$8D,$05,$20,$A5,$25
    .byte $8D,$00,$20,$A5,$26,$8D,$01,$20
    RTS                         ; FF70
; data region $24FF71-$24FFF9 (other): $00 fill (137 bytes) from after the last routine (RTS at $FF70) up to the vectors at $FFFA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
; data region $24FFFE-$24FFFF (table): IRQ/BRK vector word $FF34 (IRQ), read by the CPU on an interrupt, not by code
    .addr IRQ                   ; FFFE
