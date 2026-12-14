; Bounce -- bank $15F, file $2BE000-$2BFFFF, CPU $E000-$FFFF
; code 6166 bytes, CPU data 58, graphics 0, untouched 5672
.segment "BANK_15F"

    .incbin "baserom.bin", $2BE000, $0529   ; never accessed in recorded play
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
    LDA $04FF                   ; E5F7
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
    STA $10                     ; E64E
    PLA                         ; E650
    STA $11                     ; E651
    LDA ($10),Y                 ; E653
    STA $12                     ; E655
    INY                         ; E657
    LDA ($10),Y                 ; E658
    STA $13                     ; E65A
    JMP ($0012)                 ; E65C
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
    .byte $20,$BA,$E6,$60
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
    LDA $87                     ; E71B
    AND #$10                    ; E71D
    BEQ LE71A                   ; E71F
    LDA $87                     ; E721
    AND #$EF                    ; E723
    STA $87                     ; E725
    LDA PPUCTRL_Shadow          ; E727
    AND #$7F                    ; E729
    AND #$FB                    ; E72B
    STA PPUCTRL                 ; E72D
    TSX                         ; E730
    STX $39                     ; E731
    LDX #$FF                    ; E733
    TXS                         ; E735
    LDA $89                     ; E736
    STA PPUADDR                 ; E738
    LDA $88                     ; E73B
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
    LDX $39                     ; E7C0
    TXS                         ; E7C2
    RTS                         ; E7C3
LE7C4:
    RTS                         ; E7C4
NmiVramBurstColumn:
; NMI: if $87 bit 5, clear it, set VRAM increment 32 and pop 30 bytes from the stack page to the PPU at ($8B/$8A); column twin of NmiVramBurst (bit 4)
    LDA $87                     ; E7C5
    AND #$20                    ; E7C7
    BEQ LE7C4                   ; E7C9
    LDA $87                     ; E7CB
    AND #$DF                    ; E7CD
    STA $87                     ; E7CF
    LDA PPUCTRL_Shadow          ; E7D1
    AND #$7F                    ; E7D3
    ORA #$04                    ; E7D5
    STA PPUCTRL                 ; E7D7
    TSX                         ; E7DA
    STX $39                     ; E7DB
    LDX #$1F                    ; E7DD
    TXS                         ; E7DF
    LDA $8B                     ; E7E0
    STA PPUADDR                 ; E7E2
    LDA $8A                     ; E7E5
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
    .byte $8D,$07,$20
; data region $2BE7FD-$2BE868 (code): code reachable from executed code but not decoded: STA fall-through at $E7FA, reached by BEQ fall-through at $E7C9
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20,$68,$8D,$07,$20
    .byte $68,$8D,$07,$20,$68,$8D,$07,$20,$A6,$39,$9A,$60
GetScrolledTileAddress:
; $04/$05 = $2000 + ((ScrollY + $17) / 8 & 31) * 64 + ((ScrollX + $16) / 8 & 31) * 2; library code, its only caller queues the two tiles $00/$01 there
; library code that never runs (static decode, see tools/libcode.py)
    LDA ScrollY                 ; E869
    CLC                         ; E86B
    ADC $17                     ; E86C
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
    ADC $16                     ; E894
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
    STA a:$0010,Y               ; E95C
    INY                         ; E95F
    CPY #$05                    ; E960
    BNE LE93F                   ; E962
    RTS                         ; E964
LE965:
    .byte $10,$E8,$64,$0A,$01
LE96A:
    .byte $27,$03,$00,$00,$00,$A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E,$99
    .byte $9C,$00,$B9,$9D,$00,$65,$0F,$99,$9D,$00,$60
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
    STX $AA                     ; E998
    STY $A8                     ; E99A
    LDA #$00                    ; E99C
    STA $AD                     ; E99E
    LDA #$0C                    ; E9A0
    STA $B2                     ; E9A2
    PLA                         ; E9A4
    JSR DrawSpriteByIndex       ; E9A5
    RTS                         ; E9A8
LoadStageNumber:
    STA $52                     ; E9A9
    LDA #$00                    ; E9AB
    STA $55                     ; E9AD
    JSR LoadStage               ; E9AF
    RTS                         ; E9B2
    STA $5C                     ; E9B3
    LDA $8D                     ; E9B5
    STA $5E                     ; E9B7
    LDA $8C                     ; E9B9
    LSR A                       ; E9BB
    LSR A                       ; E9BC
    LSR A                       ; E9BD
    LSR A                       ; E9BE
    STA $62                     ; E9BF
    LDA $8F                     ; E9C1
    STA $5F                     ; E9C3
    LDA $8E                     ; E9C5
    LSR A                       ; E9C7
    LSR A                       ; E9C8
    LSR A                       ; E9C9
    LSR A                       ; E9CA
    STA $63                     ; E9CB
    JSR LoadMap                 ; E9CD
    RTS                         ; E9D0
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
    STA $87                     ; EA21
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
    LDA $52                     ; EA41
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
    STA $4A                     ; EA5F
    INY                         ; EA61
    LDA ($04),Y                 ; EA62
    STA $4B                     ; EA64
    INY                         ; EA66
    LDA ($04),Y                 ; EA67
    STA $57                     ; EA69
    INY                         ; EA6B
    LDA ($04),Y                 ; EA6C
    STA $56                     ; EA6E
    INY                         ; EA70
    LDA ($04),Y                 ; EA71
    STA $4C                     ; EA73
    INY                         ; EA75
    LDA ($04),Y                 ; EA76
    STA $4D                     ; EA78
    INY                         ; EA7A
    LDA ($04),Y                 ; EA7B
    STA $53                     ; EA7D
    INY                         ; EA7F
    LDA ($04),Y                 ; EA80
    STA $54                     ; EA82
    INY                         ; EA84
    LDA ($04),Y                 ; EA85
    STA $4E                     ; EA87
    INY                         ; EA89
    LDA ($04),Y                 ; EA8A
    STA $4F                     ; EA8C
    INY                         ; EA8E
    LDA ($04),Y                 ; EA8F
    STA $50                     ; EA91
    INY                         ; EA93
    LDA ($04),Y                 ; EA94
    STA $51                     ; EA96
    LDA Reg2010_Shadow          ; EA98
    AND #$6D                    ; EA9A
    ORA #$04                    ; EA9C
    ORA $4B                     ; EA9E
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
    ADC $4C                     ; EAB2
    STA $4C                     ; EAB4
    LDA LaunchChrBase           ; EAB6
    CLC                         ; EAB8
    ADC #$00                    ; EAB9
    ASL A                       ; EABB
    CLC                         ; EABC
    ADC $4D                     ; EABD
    STA $4D                     ; EABF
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
    ADC $4C                     ; EAD1
    STA $4C                     ; EAD3
    LDA LaunchChrBase           ; EAD5
    CLC                         ; EAD7
    ADC #$00                    ; EAD8
    ASL A                       ; EADA
    ASL A                       ; EADB
    ASL A                       ; EADC
    ASL A                       ; EADD
    CLC                         ; EADE
    ADC $4D                     ; EADF
    STA $4D                     ; EAE1
LEAE3:
    LDA $4C                     ; EAE3
    STA ChrBank0000             ; EAE5
    LDA $4D                     ; EAE7
    STA ChrBank0800             ; EAE9
    JSR WriteChrBanks           ; EAEB
    LDA Reg2018_Shadow          ; EAEE
    AND #$F7                    ; EAF0
    ORA $53                     ; EAF2
    STA Reg2018_Shadow          ; EAF4
    STA VT_CHR_VA18             ; EAF6
    JSR DrawStageNametables     ; EAF9
    LDA $50                     ; EAFC
    STA $04                     ; EAFE
    LDA $51                     ; EB00
    STA $05                     ; EB02
    LDY #$00                    ; EB04
    LDX #$00                    ; EB06
LEB08:
    LDA ($04),Y                 ; EB08
    STA PaletteBuffer,X         ; EB0A
    INY                         ; EB0D
    LDA ($04),Y                 ; EB0E
    STA $0480,X                 ; EB10
    INY                         ; EB13
    INX                         ; EB14
    CPX #$10                    ; EB15
    BNE LEB08                   ; EB17
    LDX #$00                    ; EB19
LEB1B:
    LDA ($04),Y                 ; EB1B
    STA $0420,X                 ; EB1D
    INY                         ; EB20
    LDA ($04),Y                 ; EB21
    STA $04A0,X                 ; EB23
    INY                         ; EB26
    INX                         ; EB27
    CPX #$10                    ; EB28
    BNE LEB1B                   ; EB2A
    LDX #$00                    ; EB2C
LEB2E:
    LDA ($04),Y                 ; EB2E
    STA $0440,X                 ; EB30
    INY                         ; EB33
    LDA ($04),Y                 ; EB34
    STA $04C0,X                 ; EB36
    INY                         ; EB39
    INX                         ; EB3A
    CPX #$10                    ; EB3B
    BNE LEB2E                   ; EB3D
    LDX #$00                    ; EB3F
LEB41:
    LDA ($04),Y                 ; EB41
    STA $0460,X                 ; EB43
    INY                         ; EB46
    LDA ($04),Y                 ; EB47
    STA $04E0,X                 ; EB49
    INY                         ; EB4C
    INX                         ; EB4D
    CPX #$10                    ; EB4E
    BNE LEB41                   ; EB50
    LDA PaletteBuffer           ; EB52
    STA $0408                   ; EB55
    STA $0410                   ; EB58
    STA $0418                   ; EB5B
    LDA $55                     ; EB5E
    AND #$03                    ; EB60
    STA $0F                     ; EB62
    LDA PPUCTRL_Shadow          ; EB64
    AND #$FC                    ; EB66
    ORA $0F                     ; EB68
    STA PPUCTRL_Shadow          ; EB6A
    LDA $58                     ; EB6C
    AND #$0F                    ; EB6E
    ASL A                       ; EB70
    ASL A                       ; EB71
    ASL A                       ; EB72
    ASL A                       ; EB73
    STA ScrollY                 ; EB74
    LDA $59                     ; EB76
    AND #$0F                    ; EB78
    ASL A                       ; EB7A
    ASL A                       ; EB7B
    ASL A                       ; EB7C
    ASL A                       ; EB7D
    STA ScrollX                 ; EB7E
    LDA $58                     ; EB80
    AND #$10                    ; EB82
    LSR A                       ; EB84
    LSR A                       ; EB85
    LSR A                       ; EB86
    STA $0F                     ; EB87
    LDA $59                     ; EB89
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
    LDA $4A                     ; EBC2
    AND #$03                    ; EBC4
    JSR JumpTableA              ; EBC6
    .word DrawNametablesLayout0 ; EBC9
    .word DrawNametablesLayout1 ; EBCB
    .word DrawNametablesLayout2 ; EBCD
    .word DrawNametablesLayout3 ; EBCF
DrawNametablesLayout0:
    LDA #$00                    ; EBD1
    STA $17                     ; EBD3
    LDA #$00                    ; EBD5
    STA $00                     ; EBD7
    LDA #$20                    ; EBD9
    STA $01                     ; EBDB
    JSR DrawNametable           ; EBDD
    RTS                         ; EBE0
DrawNametablesLayout1:
    LDA #$00                    ; EBE1
    STA $17                     ; EBE3
    LDA #$00                    ; EBE5
    STA $00                     ; EBE7
    LDA #$20                    ; EBE9
    STA $01                     ; EBEB
    JSR DrawNametable           ; EBED
    LDA #$01                    ; EBF0
    STA $17                     ; EBF2
    LDA #$00                    ; EBF4
    STA $00                     ; EBF6
    LDA #$2C                    ; EBF8
    STA $01                     ; EBFA
    JSR DrawNametable           ; EBFC
    RTS                         ; EBFF
DrawNametablesLayout2:
    LDA #$00                    ; EC00
    STA $17                     ; EC02
    LDA #$00                    ; EC04
    STA $00                     ; EC06
    LDA #$20                    ; EC08
    STA $01                     ; EC0A
    JSR DrawNametable           ; EC0C
    LDA #$01                    ; EC0F
    STA $17                     ; EC11
    LDA #$00                    ; EC13
    STA $00                     ; EC15
    LDA #$2C                    ; EC17
    STA $01                     ; EC19
    JSR DrawNametable           ; EC1B
    RTS                         ; EC1E
DrawNametablesLayout3:
    LDA #$00                    ; EC1F
    STA $17                     ; EC21
    LDA #$00                    ; EC23
    STA $00                     ; EC25
    LDA #$20                    ; EC27
    STA $01                     ; EC29
    JSR DrawNametable           ; EC2B
    RTS                         ; EC2E
DrawNametable:
    LDA $4E                     ; EC2F
    CLC                         ; EC31
    ADC $17                     ; EC32
    STA $06                     ; EC34
    LDA $4F                     ; EC36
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
    LDA $4E                     ; EC5D
    CLC                         ; EC5F
    ADC $17                     ; EC60
    AND #$07                    ; EC62
    STA $07                     ; EC64
    LDA $4F                     ; EC66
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
    STA $0140,X                 ; ECD7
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
    ADC $4E                     ; ECED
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
    ADC $4E                     ; ED05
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
    ADC $4E                     ; ED80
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
    STA $17                     ; ED93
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
    ADC $17                     ; EDC7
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
    ADC $4E                     ; EDDE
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
    ADC $17                     ; EDF5
    AND #$40                    ; EDF7
    LSR A                       ; EDF9
    LSR A                       ; EDFA
    LSR A                       ; EDFB
    LSR A                       ; EDFC
    LSR A                       ; EDFD
    STA $0F                     ; EDFE
    LDA $04                     ; EE00
    CLC                         ; EE02
    ADC $17                     ; EE03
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
    ADC $17                     ; EE55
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
    ADC $17                     ; EE82
    AND #$40                    ; EE84
    LSR A                       ; EE86
    LSR A                       ; EE87
    LSR A                       ; EE88
    LSR A                       ; EE89
    LSR A                       ; EE8A
    STA $0E                     ; EE8B
    LDA $02                     ; EE8D
    CLC                         ; EE8F
    ADC $17                     ; EE90
    AND #$02                    ; EE92
    LSR A                       ; EE94
    CLC                         ; EE95
    ADC $0E                     ; EE96
    ASL A                       ; EE98
    ASL A                       ; EE99
    CLC                         ; EE9A
    ADC $0F                     ; EE9B
    TAY                         ; EE9D
    LDA $0140,X                 ; EE9E
    AND LEF1A,Y                 ; EEA1
    ORA LEF0A,Y                 ; EEA4
    STA $0140,X                 ; EEA7
    LDA $0140,X                 ; EEAA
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
    LDA $5C                     ; EF48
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
    STA $81                     ; EF66
    INY                         ; EF68
    LDA ($04),Y                 ; EF69
    STA $82                     ; EF6B
    INY                         ; EF6D
    LDA ($04),Y                 ; EF6E
    STA $00                     ; EF70
    INY                         ; EF72
    LDA ($04),Y                 ; EF73
    STA $01                     ; EF75
    LDA $81                     ; EF77
    STA Addr8000Bank            ; EF79
    JSR MapRom8000              ; EF7B
    LDY #$00                    ; EF7E
    LDA ($00),Y                 ; EF80
    STA $6E                     ; EF82
    INY                         ; EF84
    LDA ($00),Y                 ; EF85
    STA $6F                     ; EF87
    INY                         ; EF89
    LDA ($00),Y                 ; EF8A
    STA $70                     ; EF8C
    INY                         ; EF8E
    LDA ($00),Y                 ; EF8F
    STA $71                     ; EF91
    INY                         ; EF93
    LDA ($00),Y                 ; EF94
    STA $90                     ; EF96
    INY                         ; EF98
    LDA ($00),Y                 ; EF99
    STA $91                     ; EF9B
    INY                         ; EF9D
    LDA ($00),Y                 ; EF9E
    STA $83                     ; EFA0
    INY                         ; EFA2
    LDA ($00),Y                 ; EFA3
    STA $84                     ; EFA5
    INY                         ; EFA7
    LDA ($00),Y                 ; EFA8
    STA $85                     ; EFAA
    INY                         ; EFAC
    LDA ($00),Y                 ; EFAD
    STA $86                     ; EFAF
    INY                         ; EFB1
    LDA ($00),Y                 ; EFB2
    STA $72                     ; EFB4
    INY                         ; EFB6
    LDA ($00),Y                 ; EFB7
    STA $73                     ; EFB9
    INY                         ; EFBB
    LDA ($00),Y                 ; EFBC
    STA $74                     ; EFBE
    INY                         ; EFC0
    LDA ($00),Y                 ; EFC1
    STA $75                     ; EFC3
    INY                         ; EFC5
    LDA ($00),Y                 ; EFC6
    STA $76                     ; EFC8
    INY                         ; EFCA
    LDA ($00),Y                 ; EFCB
    STA $77                     ; EFCD
    INY                         ; EFCF
    LDA ($00),Y                 ; EFD0
    STA $7A                     ; EFD2
    INY                         ; EFD4
    LDA ($00),Y                 ; EFD5
    STA $7B                     ; EFD7
    INY                         ; EFD9
    LDA ($00),Y                 ; EFDA
    STA $78                     ; EFDC
    INY                         ; EFDE
    LDA ($00),Y                 ; EFDF
    STA $79                     ; EFE1
    INY                         ; EFE3
    LDA ($00),Y                 ; EFE4
    STA $7C                     ; EFE6
    INY                         ; EFE8
    LDA ($00),Y                 ; EFE9
    STA $7D                     ; EFEB
    LDA #$00                    ; EFED
    STA ScrollY                 ; EFEF
    STA ScrollX                 ; EFF1
    STA $66                     ; EFF3
    STA $67                     ; EFF5
    LDA #$00                    ; EFF7
    STA $92                     ; EFF9
    STA $93                     ; EFFB
    STA $87                     ; EFFD
    LDA Reg2010_Shadow          ; EFFF
    AND #$6D                    ; F001
    ORA #$04                    ; F003
    ORA $82                     ; F005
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
    ADC $83                     ; F019
    STA $83                     ; F01B
    LDA LaunchChrBase           ; F01D
    CLC                         ; F01F
    ADC #$00                    ; F020
    ASL A                       ; F022
    CLC                         ; F023
    ADC $84                     ; F024
    STA $84                     ; F026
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
    ADC $83                     ; F038
    STA $83                     ; F03A
    LDA LaunchChrBase           ; F03C
    CLC                         ; F03E
    ADC #$00                    ; F03F
    ASL A                       ; F041
    ASL A                       ; F042
    ASL A                       ; F043
    ASL A                       ; F044
    CLC                         ; F045
    ADC $84                     ; F046
    STA $84                     ; F048
LF04A:
    LDA $83                     ; F04A
    STA ChrBank0000             ; F04C
    LDA $84                     ; F04E
    STA ChrBank0800             ; F050
    JSR WriteChrBanks           ; F052
    LDA Reg2018_Shadow          ; F055
    AND #$F7                    ; F057
    ORA $85                     ; F059
    STA Reg2018_Shadow          ; F05B
    STA VT_CHR_VA18             ; F05D
    JSR DrawMapScreen           ; F060
    LDA $5E                     ; F063
    STA $60                     ; F065
    LDA $5F                     ; F067
    STA $61                     ; F069
    LDA $62                     ; F06B
    STA $64                     ; F06D
    LDA $63                     ; F06F
    STA $65                     ; F071
    LDA $66                     ; F073
    STA $68                     ; F075
    LDA $67                     ; F077
    STA $69                     ; F079
    JSR GetMapScreenInfo        ; F07B
    STA $80                     ; F07E
    LDA $76                     ; F080
    STA $04                     ; F082
    LDA $77                     ; F084
    STA $05                     ; F086
    LDY #$00                    ; F088
    LDX #$00                    ; F08A
LF08C:
    LDA ($04),Y                 ; F08C
    STA PaletteBuffer,X         ; F08E
    INY                         ; F091
    LDA ($04),Y                 ; F092
    STA $0480,X                 ; F094
    INY                         ; F097
    INX                         ; F098
    CPX #$10                    ; F099
    BNE LF08C                   ; F09B
    LDX #$00                    ; F09D
LF09F:
    LDA ($04),Y                 ; F09F
    STA $0420,X                 ; F0A1
    INY                         ; F0A4
    LDA ($04),Y                 ; F0A5
    STA $04A0,X                 ; F0A7
    INY                         ; F0AA
    INX                         ; F0AB
    CPX #$10                    ; F0AC
    BNE LF09F                   ; F0AE
    LDX #$00                    ; F0B0
LF0B2:
    LDA ($04),Y                 ; F0B2
    STA $0440,X                 ; F0B4
    INY                         ; F0B7
    LDA ($04),Y                 ; F0B8
    STA $04C0,X                 ; F0BA
    INY                         ; F0BD
    INX                         ; F0BE
    CPX #$10                    ; F0BF
    BNE LF0B2                   ; F0C1
    LDX #$00                    ; F0C3
LF0C5:
    LDA ($04),Y                 ; F0C5
    STA $0460,X                 ; F0C7
    INY                         ; F0CA
    LDA ($04),Y                 ; F0CB
    STA $04E0,X                 ; F0CD
    INY                         ; F0D0
    INX                         ; F0D1
    CPX #$10                    ; F0D2
    BNE LF0C5                   ; F0D4
    LDA PaletteBuffer           ; F0D6
    STA $0408                   ; F0D9
    STA $0410                   ; F0DC
    STA $0418                   ; F0DF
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
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LF110:
    PHA                         ; F110
    LDA $5F                     ; F111
    STA $61                     ; F113
    LDA $63                     ; F115
    STA $65                     ; F117
    LDA $67                     ; F119
    STA $69                     ; F11B
    JSR BuildMapRow             ; F11D
    JSR WaitVBlankStart         ; F120
    JSR NmiVramBurst            ; F123
    INC $68                     ; F126
    LDA $68                     ; F128
    CMP #$1E                    ; F12A
    BNE LF130                   ; F12C
    LDA #$00                    ; F12E
LF130:
    STA $68                     ; F130
    AND #$01                    ; F132
    BNE LF144                   ; F134
    INC $64                     ; F136
    LDA $64                     ; F138
    CMP #$10                    ; F13A
    BCC LF144                   ; F13C
    LDA #$00                    ; F13E
    STA $64                     ; F140
    INC $60                     ; F142
LF144:
    PLA                         ; F144
    SEC                         ; F145
    SBC #$01                    ; F146
    BNE LF110                   ; F148
    RTS                         ; F14A
DrawMapScreen:
    LDA $5F                     ; F14B
    STA $61                     ; F14D
    LDA $63                     ; F14F
    STA $65                     ; F151
    LDA $67                     ; F153
    STA $69                     ; F155
    LDA #$20                    ; F157
LF159:
    PHA                         ; F159
    LDA $5E                     ; F15A
    STA $60                     ; F15C
    LDA $62                     ; F15E
    STA $64                     ; F160
    LDA $66                     ; F162
    STA $68                     ; F164
    JSR BuildMapColumn          ; F166
    JSR WaitVBlankStart         ; F169
    JSR NmiVramBurstColumn      ; F16C
    JSR FlushVramQueue          ; F16F
    INC $69                     ; F172
    LDA $69                     ; F174
    AND #$3F                    ; F176
    STA $69                     ; F178
    AND #$01                    ; F17A
    BNE LF18C                   ; F17C
    INC $65                     ; F17E
    LDA $65                     ; F180
    CMP #$10                    ; F182
    BCC LF18C                   ; F184
    LDA #$00                    ; F186
    STA $65                     ; F188
    INC $61                     ; F18A
LF18C:
    PLA                         ; F18C
    SEC                         ; F18D
    SBC #$01                    ; F18E
    BNE LF159                   ; F190
    RTS                         ; F192
BuildMapRow:
    JSR MapRowOffset            ; F193
    LDA #$10                    ; F196
    STA $10                     ; F198
LF19A:
    JSR MapScreenIndex          ; F19A
    JSR MapMetatileOffset       ; F19D
    JSR GetMapMetatile          ; F1A0
    LDA $69                     ; F1A3
    AND #$1F                    ; F1A5
    TAX                         ; F1A7
    LDA ($04),Y                 ; F1A8
    STA $0100,X                 ; F1AA
    INY                         ; F1AD
    INX                         ; F1AE
    LDA ($04),Y                 ; F1AF
    STA $0100,X                 ; F1B1
    JSR SetMetatileAttribute    ; F1B4
    INC $69                     ; F1B7
    INC $69                     ; F1B9
    LDA $69                     ; F1BB
    AND #$1F                    ; F1BD
    STA $69                     ; F1BF
    AND #$01                    ; F1C1
    BNE LF1D3                   ; F1C3
    INC $65                     ; F1C5
    LDA $65                     ; F1C7
    CMP #$10                    ; F1C9
    BCC LF1D3                   ; F1CB
    LDA #$00                    ; F1CD
    STA $65                     ; F1CF
    INC $61                     ; F1D1
LF1D3:
    DEC $10                     ; F1D3
    BNE LF19A                   ; F1D5
    LDA $87                     ; F1D7
    ORA #$10                    ; F1D9
    STA $87                     ; F1DB
    LDA $68                     ; F1DD
    STA $88                     ; F1DF
    LDA #$00                    ; F1E1
    STA $89                     ; F1E3
    ASL $88                     ; F1E5
    ROL $89                     ; F1E7
    ASL $88                     ; F1E9
    ROL $89                     ; F1EB
    ASL $88                     ; F1ED
    ROL $89                     ; F1EF
    ASL $88                     ; F1F1
    ROL $89                     ; F1F3
    ASL $88                     ; F1F5
    ROL $89                     ; F1F7
    LDA $89                     ; F1F9
    CLC                         ; F1FB
    ADC #$20                    ; F1FC
    STA $89                     ; F1FE
    LDA #$23                    ; F200
    STA $01                     ; F202
    LDA $69                     ; F204
    LSR A                       ; F206
    LSR A                       ; F207
    CLC                         ; F208
    ADC #$C0                    ; F209
    STA $00                     ; F20B
    LDA $68                     ; F20D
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
    LDA $0140,Y                 ; F234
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
    STA $10                     ; F253
LF255:
    JSR MapScreenIndex          ; F255
    JSR MapMetatileOffset       ; F258
    JSR GetMapMetatile          ; F25B
    LDA $68                     ; F25E
    AND #$1F                    ; F260
    TAX                         ; F262
    LDA ($04),Y                 ; F263
    STA $0120,X                 ; F265
    INY                         ; F268
    INY                         ; F269
    INX                         ; F26A
    LDA ($04),Y                 ; F26B
    STA $0120,X                 ; F26D
    JSR SetMetatileAttribute_2  ; F270
    INC $68                     ; F273
    INC $68                     ; F275
    LDA $68                     ; F277
    CMP #$1E                    ; F279
    BNE LF27F                   ; F27B
    LDA #$00                    ; F27D
LF27F:
    STA $68                     ; F27F
    AND #$01                    ; F281
    BNE LF293                   ; F283
    INC $64                     ; F285
    LDA $64                     ; F287
    CMP #$10                    ; F289
    BCC LF293                   ; F28B
    LDA #$00                    ; F28D
    STA $64                     ; F28F
    INC $60                     ; F291
LF293:
    DEC $10                     ; F293
    BNE LF255                   ; F295
    LDA $87                     ; F297
    ORA #$20                    ; F299
    STA $87                     ; F29B
    LDA $69                     ; F29D
    STA $8A                     ; F29F
    LDA #$20                    ; F2A1
    STA $8B                     ; F2A3
    LDA #$23                    ; F2A5
    STA $01                     ; F2A7
    LDA $69                     ; F2A9
    LSR A                       ; F2AB
    LSR A                       ; F2AC
    CLC                         ; F2AD
    ADC #$C0                    ; F2AE
    STA $00                     ; F2B0
    LDA #$08                    ; F2B2
    STA $0F                     ; F2B4
    LDA $69                     ; F2B6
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
    LDA $0140,Y                 ; F2CF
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
    LDA $60                     ; F2E9
    STA $00                     ; F2EB
    LDA $6F                     ; F2ED
    ASL A                       ; F2EF
    STA $01                     ; F2F0
    JSR Multiply8x8             ; F2F2
    LDA $60                     ; F2F5
    STA $03                     ; F2F7
    RTS                         ; F2F9
MapScreenIndex:
    LDA $02                     ; F2FA
    STA $17                     ; F2FC
    LDA $60                     ; F2FE
    CMP $03                     ; F300
    BEQ MapScreenIndexAddX      ; F302
    BCC LF314                   ; F304
    LDA $17                     ; F306
    CLC                         ; F308
    ADC $6F                     ; F309
    CLC                         ; F30B
    ADC $6F                     ; F30C
    STA $17                     ; F30E
    JSR MapScreenIndexAddX      ; F310
    RTS                         ; F313
LF314:
    LDA $17                     ; F314
    SEC                         ; F316
    SBC $6F                     ; F317
    SEC                         ; F319
    SBC $6F                     ; F31A
    STA $17                     ; F31C
    JSR MapScreenIndexAddX      ; F31E
    RTS                         ; F321
MapScreenIndexAddX:
    LDA $61                     ; F322
    ASL A                       ; F324
    CLC                         ; F325
    ADC $17                     ; F326
    STA $17                     ; F328
    RTS                         ; F32A
MapMetatileOffset:
    LDA $64                     ; F32B
    ASL A                       ; F32D
    ASL A                       ; F32E
    ASL A                       ; F32F
    ASL A                       ; F330
    CLC                         ; F331
    ADC $65                     ; F332
    STA $16                     ; F334
    RTS                         ; F336
GetMapMetatile:
    LDA $17                     ; F337
    TAY                         ; F339
    LDA ($72),Y                 ; F33A
    STA $04                     ; F33C
    INY                         ; F33E
    LDA ($72),Y                 ; F33F
    STA $05                     ; F341
    LDY $16                     ; F343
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
    ADC $74                     ; F369
    STA $04                     ; F36B
    LDA $05                     ; F36D
    ADC $75                     ; F36F
    STA $05                     ; F371
    LDA $68                     ; F373
    AND #$01                    ; F375
    ASL A                       ; F377
    TAY                         ; F378
    LDA $69                     ; F379
    AND #$01                    ; F37B
    BEQ LF380                   ; F37D
    INY                         ; F37F
LF380:
    RTS                         ; F380
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5,$68,$29,$01,$0A
    .byte $A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8,$B1,$04,$48,$A5
    .byte $68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$69
    .byte $85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00,$91,$04,$68,$A0
    .byte $01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05
    .byte $A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
    LDA $87                     ; F46A
    CMP #$00                    ; F46C
    BEQ LF4CC                   ; F46E
    CMP #$FF                    ; F470
    BEQ LF4CC                   ; F472
    CMP #$80                    ; F474
    BNE LF4CC                   ; F476
    LDA $81                     ; F478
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
    LDA $7E                     ; F49E
    BPL LF4A6                   ; F4A0
    LDA #$FF                    ; F4A2
    STA $01                     ; F4A4
LF4A6:
    LDA $8C                     ; F4A6
    CLC                         ; F4A8
    ADC $7E                     ; F4A9
    STA $8C                     ; F4AB
    LDA $8D                     ; F4AD
    ADC $01                     ; F4AF
    STA $8D                     ; F4B1
    LDA #$00                    ; F4B3
    STA $01                     ; F4B5
    LDA $7F                     ; F4B7
    BPL LF4BF                   ; F4B9
    LDA #$FF                    ; F4BB
    STA $01                     ; F4BD
LF4BF:
    LDA $8E                     ; F4BF
    CLC                         ; F4C1
    ADC $7F                     ; F4C2
    STA $8E                     ; F4C4
    LDA $8F                     ; F4C6
    ADC $01                     ; F4C8
    STA $8F                     ; F4CA
LF4CC:
    RTS                         ; F4CC
ApplyMapScroll:
    LDA $80                     ; F4CD
    AND #$01                    ; F4CF
    BEQ LF4ED                   ; F4D1
    LDA $7F                     ; F4D3
    CMP #$80                    ; F4D5
    BCS LF4ED                   ; F4D7
    LDA ScrollX                 ; F4D9
    CLC                         ; F4DB
    ADC $7F                     ; F4DC
    STA ScrollX                 ; F4DE
    LSR A                       ; F4E0
    LSR A                       ; F4E1
    LSR A                       ; F4E2
    CMP $67                     ; F4E3
    BEQ LF4ED                   ; F4E5
    LDA $87                     ; F4E7
    ORA #$01                    ; F4E9
    STA $87                     ; F4EB
LF4ED:
    LDA $80                     ; F4ED
    AND #$02                    ; F4EF
    BEQ LF50D                   ; F4F1
    LDA $7F                     ; F4F3
    CMP #$80                    ; F4F5
    BCC LF50D                   ; F4F7
    LDA ScrollX                 ; F4F9
    CLC                         ; F4FB
    ADC $7F                     ; F4FC
    STA ScrollX                 ; F4FE
    LSR A                       ; F500
    LSR A                       ; F501
    LSR A                       ; F502
    CMP $67                     ; F503
    BEQ LF50D                   ; F505
    LDA $87                     ; F507
    ORA #$02                    ; F509
    STA $87                     ; F50B
LF50D:
    LDA $80                     ; F50D
    AND #$04                    ; F50F
    BEQ LF533                   ; F511
    LDA $7E                     ; F513
    CMP #$80                    ; F515
    BCS LF533                   ; F517
    LDA ScrollY                 ; F519
    CLC                         ; F51B
    ADC $7E                     ; F51C
    CMP #$F0                    ; F51E
    BCC LF524                   ; F520
    LDA #$00                    ; F522
LF524:
    STA ScrollY                 ; F524
    LSR A                       ; F526
    LSR A                       ; F527
    LSR A                       ; F528
    CMP $66                     ; F529
    BEQ LF533                   ; F52B
    LDA $87                     ; F52D
    ORA #$04                    ; F52F
    STA $87                     ; F531
LF533:
    LDA $80                     ; F533
    AND #$08                    ; F535
    BEQ LF558                   ; F537
    LDA $7E                     ; F539
    CMP #$80                    ; F53B
    BCC LF558                   ; F53D
    LDA ScrollY                 ; F53F
    CLC                         ; F541
    ADC $7E                     ; F542
    BCS LF549                   ; F544
    SEC                         ; F546
    SBC #$10                    ; F547
LF549:
    STA ScrollY                 ; F549
    LSR A                       ; F54B
    LSR A                       ; F54C
    LSR A                       ; F54D
    CMP $66                     ; F54E
    BEQ LF558                   ; F550
    LDA $87                     ; F552
    ORA #$08                    ; F554
    STA $87                     ; F556
LF558:
    RTS                         ; F558
MoveMapCamera:
    LDA $87                     ; F559
    AND #$01                    ; F55B
    BEQ LF589                   ; F55D
    INC $67                     ; F55F
    LDA $67                     ; F561
    AND #$1F                    ; F563
    STA $67                     ; F565
    AND #$01                    ; F567
    BNE LF589                   ; F569
    INC $63                     ; F56B
    LDA $63                     ; F56D
    CMP #$10                    ; F56F
    BCC LF589                   ; F571
    LDA #$00                    ; F573
    STA $63                     ; F575
    INC $5F                     ; F577
    LDA $94                     ; F579
    AND #$40                    ; F57B
    BEQ LF589                   ; F57D
    LDA $5F                     ; F57F
    CMP $6F                     ; F581
    BNE LF589                   ; F583
    LDA #$00                    ; F585
    STA $5F                     ; F587
LF589:
    LDA $87                     ; F589
    AND #$02                    ; F58B
    BEQ LF5BC                   ; F58D
    DEC $67                     ; F58F
    LDA $67                     ; F591
    AND #$1F                    ; F593
    STA $67                     ; F595
    AND #$01                    ; F597
    BEQ LF5BC                   ; F599
    DEC $63                     ; F59B
    LDA $63                     ; F59D
    CMP #$FF                    ; F59F
    BCC LF5BC                   ; F5A1
    LDA #$0F                    ; F5A3
    STA $63                     ; F5A5
    DEC $5F                     ; F5A7
    LDA $94                     ; F5A9
    AND #$40                    ; F5AB
    BEQ LF5BC                   ; F5AD
    LDA $5F                     ; F5AF
    CMP #$FF                    ; F5B1
    BNE LF5BC                   ; F5B3
    LDA $6F                     ; F5B5
    SEC                         ; F5B7
    SBC #$01                    ; F5B8
    STA $5F                     ; F5BA
LF5BC:
    LDA $87                     ; F5BC
    AND #$04                    ; F5BE
    BEQ LF5F0                   ; F5C0
    INC $66                     ; F5C2
    LDA $66                     ; F5C4
    CMP #$1E                    ; F5C6
    BNE LF5CC                   ; F5C8
    LDA #$00                    ; F5CA
LF5CC:
    STA $66                     ; F5CC
    AND #$01                    ; F5CE
    BNE LF5F0                   ; F5D0
    INC $62                     ; F5D2
    LDA $62                     ; F5D4
    CMP #$10                    ; F5D6
    BCC LF5F0                   ; F5D8
    LDA #$00                    ; F5DA
    STA $62                     ; F5DC
    INC $5E                     ; F5DE
    LDA $94                     ; F5E0
    AND #$80                    ; F5E2
    BEQ LF5F0                   ; F5E4
    LDA $5E                     ; F5E6
    CMP $6E                     ; F5E8
    BNE LF5F0                   ; F5EA
    LDA #$00                    ; F5EC
    STA $5E                     ; F5EE
LF5F0:
    LDA $87                     ; F5F0
    AND #$08                    ; F5F2
    BEQ LF627                   ; F5F4
    DEC $66                     ; F5F6
    LDA $66                     ; F5F8
    CMP #$FF                    ; F5FA
    BNE LF600                   ; F5FC
    LDA #$1D                    ; F5FE
LF600:
    STA $66                     ; F600
    AND #$01                    ; F602
    BEQ LF627                   ; F604
    DEC $62                     ; F606
    LDA $62                     ; F608
    CMP #$FF                    ; F60A
    BCC LF627                   ; F60C
    LDA #$0F                    ; F60E
    STA $62                     ; F610
    DEC $5E                     ; F612
    LDA $94                     ; F614
    AND #$80                    ; F616
    BEQ LF627                   ; F618
    LDA $5E                     ; F61A
    CMP #$FF                    ; F61C
    BNE LF627                   ; F61E
    LDA $6E                     ; F620
    SEC                         ; F622
    SBC #$01                    ; F623
    STA $5E                     ; F625
LF627:
    RTS                         ; F627
DrawMapEdgeRight:
    LDA $87                     ; F628
    AND #$01                    ; F62A
    BEQ LF666                   ; F62C
    LDA $5E                     ; F62E
    STA $60                     ; F630
    LDA $5F                     ; F632
    STA $61                     ; F634
    LDA $62                     ; F636
    STA $64                     ; F638
    LDA $63                     ; F63A
    CLC                         ; F63C
    ADC #$10                    ; F63D
    CMP #$10                    ; F63F
    BCC LF654                   ; F641
    INC $61                     ; F643
    PHA                         ; F645
    LDA $61                     ; F646
    CMP $6F                     ; F648
    BNE LF650                   ; F64A
    LDA #$00                    ; F64C
    STA $61                     ; F64E
LF650:
    PLA                         ; F650
    SEC                         ; F651
    SBC #$10                    ; F652
LF654:
    STA $65                     ; F654
    LDA $66                     ; F656
    STA $68                     ; F658
    LDA $67                     ; F65A
    CLC                         ; F65C
    ADC #$20                    ; F65D
    AND #$1F                    ; F65F
    STA $69                     ; F661
    JSR BuildMapColumn          ; F663
LF666:
    RTS                         ; F666
DrawMapEdgeLeft:
    LDA $87                     ; F667
    AND #$02                    ; F669
    BEQ LF688                   ; F66B
    LDA $5E                     ; F66D
    STA $60                     ; F66F
    LDA $5F                     ; F671
    STA $61                     ; F673
    LDA $62                     ; F675
    STA $64                     ; F677
    LDA $63                     ; F679
    STA $65                     ; F67B
    LDA $66                     ; F67D
    STA $68                     ; F67F
    LDA $67                     ; F681
    STA $69                     ; F683
    JSR BuildMapColumn          ; F685
LF688:
    RTS                         ; F688
DrawMapEdgeBottom:
    LDA $87                     ; F689
    AND #$04                    ; F68B
    BEQ LF6CC                   ; F68D
    LDA $5E                     ; F68F
    STA $60                     ; F691
    LDA $5F                     ; F693
    STA $61                     ; F695
    LDA $62                     ; F697
    CLC                         ; F699
    ADC #$0F                    ; F69A
    CMP #$10                    ; F69C
    BCC LF6B1                   ; F69E
    INC $60                     ; F6A0
    PHA                         ; F6A2
    LDA $60                     ; F6A3
    CMP $6E                     ; F6A5
    BNE LF6AD                   ; F6A7
    LDA #$00                    ; F6A9
    STA $60                     ; F6AB
LF6AD:
    PLA                         ; F6AD
    SEC                         ; F6AE
    SBC #$10                    ; F6AF
LF6B1:
    STA $64                     ; F6B1
    LDA $63                     ; F6B3
    STA $65                     ; F6B5
    LDA $66                     ; F6B7
    CLC                         ; F6B9
    ADC #$1E                    ; F6BA
    CMP #$1E                    ; F6BC
    BCC LF6C3                   ; F6BE
    SEC                         ; F6C0
    SBC #$1E                    ; F6C1
LF6C3:
    STA $68                     ; F6C3
    LDA $67                     ; F6C5
    STA $69                     ; F6C7
    JSR BuildMapRow             ; F6C9
LF6CC:
    RTS                         ; F6CC
DrawMapEdgeTop:
    LDA $87                     ; F6CD
    AND #$08                    ; F6CF
    BEQ LF6EE                   ; F6D1
    LDA $5E                     ; F6D3
    STA $60                     ; F6D5
    LDA $5F                     ; F6D7
    STA $61                     ; F6D9
    LDA $62                     ; F6DB
    STA $64                     ; F6DD
    LDA $63                     ; F6DF
    STA $65                     ; F6E1
    LDA $66                     ; F6E3
    STA $68                     ; F6E5
    LDA $67                     ; F6E7
    STA $69                     ; F6E9
    JSR BuildMapRow             ; F6EB
LF6EE:
    RTS                         ; F6EE
LimitMapScrollX:
    LDA $94                     ; F6EF
    AND #$40                    ; F6F1
    BNE LF732                   ; F6F3
    LDA $7F                     ; F6F5
    CMP #$80                    ; F6F7
    BCS LF714                   ; F6F9
    LDA #$10                    ; F6FB
    STA $0F                     ; F6FD
    JSR CheckMapRightEdge       ; F6FF
    BCC LF714                   ; F702
    LDA ScrollX                 ; F704
    AND #$0F                    ; F706
    BEQ LF710                   ; F708
    LDA $80                     ; F70A
    AND #$01                    ; F70C
    BNE LF714                   ; F70E
LF710:
    LDA #$00                    ; F710
    STA $7F                     ; F712
LF714:
    LDA $7F                     ; F714
    CMP #$80                    ; F716
    BCC LF732                   ; F718
    LDA $5F                     ; F71A
    BNE LF732                   ; F71C
    LDA $63                     ; F71E
    BNE LF732                   ; F720
    LDA ScrollX                 ; F722
    AND #$0F                    ; F724
    BEQ LF72E                   ; F726
    LDA $80                     ; F728
    AND #$02                    ; F72A
    BNE LF732                   ; F72C
LF72E:
    LDA #$00                    ; F72E
    STA $7F                     ; F730
LF732:
    LDA $94                     ; F732
    AND #$80                    ; F734
    BNE LF775                   ; F736
    LDA $7E                     ; F738
    CMP #$80                    ; F73A
    BCS LF757                   ; F73C
    LDA #$0F                    ; F73E
    STA $0F                     ; F740
    JSR CheckMapBottomEdge      ; F742
    BCC LF757                   ; F745
    LDA ScrollY                 ; F747
    AND #$0F                    ; F749
    BEQ LF753                   ; F74B
    LDA $80                     ; F74D
    AND #$04                    ; F74F
    BNE LF757                   ; F751
LF753:
    LDA #$00                    ; F753
    STA $7E                     ; F755
LF757:
    LDA $7E                     ; F757
    CMP #$80                    ; F759
    BCC LF775                   ; F75B
    LDA $5E                     ; F75D
    BNE LF775                   ; F75F
    LDA $62                     ; F761
    BNE LF775                   ; F763
    LDA ScrollY                 ; F765
    AND #$0F                    ; F767
    BEQ LF771                   ; F769
    LDA $80                     ; F76B
    AND #$08                    ; F76D
    BNE LF775                   ; F76F
LF771:
    LDA #$00                    ; F771
    STA $7E                     ; F773
LF775:
    RTS                         ; F775
GetMapScreenInfo:
    LDA $60                     ; F776
    STA $00                     ; F778
    LDA $6F                     ; F77A
    STA $01                     ; F77C
    JSR Multiply8x8             ; F77E
    LDA $02                     ; F781
    CLC                         ; F783
    ADC $61                     ; F784
    TAY                         ; F786
    LDA ($7A),Y                 ; F787
    RTS                         ; F789
LimitMapScrollX_2:
    LDA $94                     ; F78A
    AND #$40                    ; F78C
    BNE LF7FF                   ; F78E
    LDA $7F                     ; F790
    CMP #$80                    ; F792
    BCS LF7C9                   ; F794
    LDA $69                     ; F796
    AND #$01                    ; F798
    BEQ LF7C9                   ; F79A
    LDA ScrollX                 ; F79C
    CLC                         ; F79E
    ADC $7F                     ; F79F
    LSR A                       ; F7A1
    LSR A                       ; F7A2
    LSR A                       ; F7A3
    CMP $69                     ; F7A4
    BEQ LF7C9                   ; F7A6
    LDA #$11                    ; F7A8
    STA $0F                     ; F7AA
    JSR CheckMapRightEdge       ; F7AC
    BCS LF7C0                   ; F7AF
    LDA $65                     ; F7B1
    CMP #$0F                    ; F7B3
    BCC LF7C9                   ; F7B5
    INC $61                     ; F7B7
    JSR GetMapScreenInfo        ; F7B9
    AND #$01                    ; F7BC
    BNE LF7C9                   ; F7BE
LF7C0:
    LDA #$08                    ; F7C0
    SEC                         ; F7C2
    SBC ScrollX                 ; F7C3
    AND #$07                    ; F7C5
    STA $7F                     ; F7C7
LF7C9:
    LDA $7F                     ; F7C9
    CMP #$80                    ; F7CB
    BCC LF7FF                   ; F7CD
    LDA $69                     ; F7CF
    AND #$01                    ; F7D1
    BNE LF7FF                   ; F7D3
    LDA ScrollX                 ; F7D5
    CLC                         ; F7D7
    ADC $7F                     ; F7D8
    LSR A                       ; F7DA
    LSR A                       ; F7DB
    LSR A                       ; F7DC
    CMP $69                     ; F7DD
    BEQ LF7FF                   ; F7DF
    LDA $61                     ; F7E1
    ORA $65                     ; F7E3
    BEQ LF7F4                   ; F7E5
    LDA $65                     ; F7E7
    BNE LF7FF                   ; F7E9
    DEC $61                     ; F7EB
    JSR GetMapScreenInfo        ; F7ED
    AND #$02                    ; F7F0
    BNE LF7FF                   ; F7F2
LF7F4:
    LDA ScrollX                 ; F7F4
    AND #$07                    ; F7F6
    EOR #$FF                    ; F7F8
    CLC                         ; F7FA
    ADC #$01                    ; F7FB
    STA $7F                     ; F7FD
LF7FF:
    LDA $94                     ; F7FF
    AND #$80                    ; F801
    BNE LF874                   ; F803
    LDA $7E                     ; F805
    CMP #$80                    ; F807
    BCS LF83E                   ; F809
    LDA $68                     ; F80B
    AND #$01                    ; F80D
    BEQ LF83E                   ; F80F
    LDA ScrollY                 ; F811
    CLC                         ; F813
    ADC $7E                     ; F814
    LSR A                       ; F816
    LSR A                       ; F817
    LSR A                       ; F818
    CMP $68                     ; F819
    BEQ LF83E                   ; F81B
    LDA #$10                    ; F81D
    STA $0F                     ; F81F
    JSR CheckMapBottomEdge      ; F821
    BCS LF835                   ; F824
    LDA $64                     ; F826
    CMP #$0E                    ; F828
    BCC LF83E                   ; F82A
    INC $60                     ; F82C
    JSR GetMapScreenInfo        ; F82E
    AND #$04                    ; F831
    BNE LF83E                   ; F833
LF835:
    LDA #$08                    ; F835
    SEC                         ; F837
    SBC ScrollY                 ; F838
    AND #$07                    ; F83A
    STA $7E                     ; F83C
LF83E:
    LDA $7E                     ; F83E
    CMP #$80                    ; F840
    BCC LF874                   ; F842
    LDA $68                     ; F844
    AND #$01                    ; F846
    BNE LF874                   ; F848
    LDA ScrollY                 ; F84A
    CLC                         ; F84C
    ADC $7E                     ; F84D
    LSR A                       ; F84F
    LSR A                       ; F850
    LSR A                       ; F851
    CMP $68                     ; F852
    BEQ LF874                   ; F854
    LDA $60                     ; F856
    ORA $64                     ; F858
    BEQ LF869                   ; F85A
    LDA $64                     ; F85C
    BNE LF874                   ; F85E
    DEC $60                     ; F860
    JSR GetMapScreenInfo        ; F862
    AND #$08                    ; F865
    BNE LF874                   ; F867
LF869:
    LDA ScrollY                 ; F869
    AND #$07                    ; F86B
    EOR #$FF                    ; F86D
    CLC                         ; F86F
    ADC #$01                    ; F870
    STA $7E                     ; F872
LF874:
    RTS                         ; F874
UpdateScreenScrollFlags:
    LDA $5E                     ; F875
    STA $60                     ; F877
    LDA $5F                     ; F879
    STA $61                     ; F87B
    LDA $62                     ; F87D
    STA $64                     ; F87F
    LDA $63                     ; F881
    STA $65                     ; F883
    LDA $66                     ; F885
    STA $68                     ; F887
    LDA $67                     ; F889
    STA $69                     ; F88B
    LDA $80                     ; F88D
    AND #$50                    ; F88F
    BNE LF8D1                   ; F891
    LDA $64                     ; F893
    BNE LF8B2                   ; F895
    LDA $68                     ; F897
    AND #$01                    ; F899
    BNE LF8B2                   ; F89B
    LDA ScrollY                 ; F89D
    AND #$07                    ; F89F
    BNE LF8B2                   ; F8A1
    LDA $80                     ; F8A3
    AND #$03                    ; F8A5
    STA $80                     ; F8A7
    JSR GetMapScreenInfo        ; F8A9
    AND #$0C                    ; F8AC
    ORA $80                     ; F8AE
    STA $80                     ; F8B0
LF8B2:
    LDA $65                     ; F8B2
    BNE LF8D1                   ; F8B4
    LDA $69                     ; F8B6
    AND #$01                    ; F8B8
    BNE LF8D1                   ; F8BA
    LDA ScrollX                 ; F8BC
    AND #$07                    ; F8BE
    BNE LF8D1                   ; F8C0
    LDA $80                     ; F8C2
    AND #$0C                    ; F8C4
    STA $80                     ; F8C6
    JSR GetMapScreenInfo        ; F8C8
    AND #$03                    ; F8CB
    ORA $80                     ; F8CD
    STA $80                     ; F8CF
LF8D1:
    RTS                         ; F8D1
CheckMapRightEdge:
    LDA $5F                     ; F8D2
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
    ADC $63                     ; F8ED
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
    SBC $90                     ; F907
    LDA $01                     ; F909
    SBC $91                     ; F90B
    RTS                         ; F90D
CheckMapBottomEdge:
    LDA $5E                     ; F90E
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
    ADC $62                     ; F929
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
    SBC $70                     ; F943
    LDA $01                     ; F945
    SBC $71                     ; F947
    RTS                         ; F949
SetMetatileAttribute:
    LDA $68                     ; F94A
    AND #$1C                    ; F94C
    ASL A                       ; F94E
    ASL A                       ; F94F
    ASL A                       ; F950
    ORA $69                     ; F951
    LSR A                       ; F953
    LSR A                       ; F954
    TAX                         ; F955
    LDA $69                     ; F956
    AND #$02                    ; F958
    LSR A                       ; F95A
    LSR A                       ; F95B
    PHP                         ; F95C
    LDA $68                     ; F95D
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
    LDA $0140,X                 ; F96C
    AND LF9B8,Y                 ; F96F
    ORA LF9A8,Y                 ; F972
    STA $0140,X                 ; F975
    RTS                         ; F978
SetMetatileAttribute_2:
    LDA $68                     ; F979
    AND #$1C                    ; F97B
    ASL A                       ; F97D
    ASL A                       ; F97E
    ASL A                       ; F97F
    ORA $69                     ; F980
    LSR A                       ; F982
    LSR A                       ; F983
    TAX                         ; F984
    LDA $69                     ; F985
    AND #$02                    ; F987
    LSR A                       ; F989
    LSR A                       ; F98A
    PHP                         ; F98B
    LDA $68                     ; F98C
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
    LDA $0140,X                 ; F99B
    AND LF9B8,Y                 ; F99E
    ORA LF9A8,Y                 ; F9A1
    STA $0140,X                 ; F9A4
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
    STX $16                     ; F9D0
LF9D2:
    LDX $16                     ; F9D2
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
    SBC $8C                     ; F9ED
    STA $6048,X                 ; F9EF
    LDA $6028,X                 ; F9F2
    SBC $8D                     ; F9F5
    BNE LFA28                   ; F9F7
    LDA $6038,X                 ; F9F9
    SEC                         ; F9FC
    SBC $8E                     ; F9FD
    STA $6050,X                 ; F9FF
    LDA $6040,X                 ; FA02
    SBC $8F                     ; FA05
    BNE LFA28                   ; FA07
LFA09:
    LDA $6048,X                 ; FA09
    STA $A8                     ; FA0C
    LDA $6050,X                 ; FA0E
    STA $AA                     ; FA11
    LDA $6060,X                 ; FA13
    STA $AD                     ; FA16
    LDA $6160,X                 ; FA18
    STA $B2                     ; FA1B
    LDA $6158,X                 ; FA1D
    STA Addr8000Bank            ; FA20
    JSR MapRom8000              ; FA22
    JSR DrawObject              ; FA25
LFA28:
    LDX $16                     ; FA28
    INX                         ; FA2A
    STX $16                     ; FA2B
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
    LDA $B2                     ; FAE9
    AND #$07                    ; FAEB
    STA $01                     ; FAED
    LDA $B2                     ; FAEF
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
    LDX $16                     ; FBC0
    RTS                         ; FBC2
DrawSpriteRecord:
    LDY #$13                    ; FBC3
    LDA ($04),Y                 ; FBC5
    STA $06                     ; FBC7
    INY                         ; FBC9
LFBCA:
    LDX $38                     ; FBCA
    LDA ($04),Y                 ; FBCC
    CLC                         ; FBCE
    ADC $A8                     ; FBCF
    STA OAMBuffer,X             ; FBD1
    INY                         ; FBD4
    LDA ($04),Y                 ; FBD5
    CLC                         ; FBD7
    ADC $AA                     ; FBD8
    STA $0203,X                 ; FBDA
    INY                         ; FBDD
    LDA $B2                     ; FBDE
    AND #$F0                    ; FBE0
    CLC                         ; FBE2
    ADC ($04),Y                 ; FBE3
    STA $0201,X                 ; FBE5
    INY                         ; FBE8
    LDA $AD                     ; FBE9
    AND #$21                    ; FBEB
    EOR ($04),Y                 ; FBED
    STA $0202,X                 ; FBEF
    INY                         ; FBF2
    LDA $AA                     ; FBF3
    SEC                         ; FBF5
    SBC $0203,X                 ; FBF6
    BCS LFBFD                   ; FBF9
    EOR #$FF                    ; FBFB
LFBFD:
    CMP #$80                    ; FBFD
    BCC LFC06                   ; FBFF
    LDA #$F4                    ; FC01
    STA OAMBuffer,X             ; FC03
LFC06:
    LDA $38                     ; FC06
    CLC                         ; FC08
    ADC #$04                    ; FC09
    STA $38                     ; FC0B
    DEC $06                     ; FC0D
    BNE LFBCA                   ; FC0F
    RTS                         ; FC11
ClrACTFun:
    LDA #$F8                    ; FC12
    STA OAMBuffer               ; FC14
    STA $0204                   ; FC17
    STA $0208                   ; FC1A
    STA $020C                   ; FC1D
    STA $0210                   ; FC20
    STA $0214                   ; FC23
    STA $0218                   ; FC26
    STA $021C                   ; FC29
    STA $0220                   ; FC2C
    STA $0224                   ; FC2F
    STA $0228                   ; FC32
    STA $022C                   ; FC35
    STA $0230                   ; FC38
    STA $0234                   ; FC3B
    STA $0238                   ; FC3E
    STA $023C                   ; FC41
    STA $0240                   ; FC44
    STA $0244                   ; FC47
    STA $0248                   ; FC4A
    STA $024C                   ; FC4D
    STA $0250                   ; FC50
    STA $0254                   ; FC53
    STA $0258                   ; FC56
    STA $025C                   ; FC59
    STA $0260                   ; FC5C
    STA $0264                   ; FC5F
    STA $0268                   ; FC62
    STA $026C                   ; FC65
    STA $0270                   ; FC68
    STA $0274                   ; FC6B
    STA $0278                   ; FC6E
    STA $027C                   ; FC71
    STA $0280                   ; FC74
    STA $0284                   ; FC77
    STA $0288                   ; FC7A
    STA $028C                   ; FC7D
    STA $0290                   ; FC80
    STA $0294                   ; FC83
    STA $0298                   ; FC86
    STA $029C                   ; FC89
    STA $02A0                   ; FC8C
    STA $02A4                   ; FC8F
    STA $02A8                   ; FC92
    STA $02AC                   ; FC95
    STA $02B0                   ; FC98
    STA $02B4                   ; FC9B
    STA $02B8                   ; FC9E
    STA $02BC                   ; FCA1
    STA $02C0                   ; FCA4
    STA $02C4                   ; FCA7
    STA $02C8                   ; FCAA
    STA $02CC                   ; FCAD
    STA $02D0                   ; FCB0
    STA $02D4                   ; FCB3
    STA $02D8                   ; FCB6
    STA $02DC                   ; FCB9
    STA $02E0                   ; FCBC
    STA $02E4                   ; FCBF
    STA $02E8                   ; FCC2
    STA $02EC                   ; FCC5
    STA $02F0                   ; FCC8
    STA $02F4                   ; FCCB
    STA $02F8                   ; FCCE
    STA $02FC                   ; FCD1
    LDA #$00                    ; FCD4
    STA $38                     ; FCD6
    RTS                         ; FCD8
DrawSpriteByIndex:
    ASL A                       ; FCD9
    TAY                         ; FCDA
    LDA $8001,Y                 ; FCDB
    STA $04                     ; FCDE
    LDA $8002,Y                 ; FCE0
    STA $05                     ; FCE3
    BCC LFCF1                   ; FCE5
    LDA $8101,Y                 ; FCE7
    STA $04                     ; FCEA
    LDA $8102,Y                 ; FCEC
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
    STA $0410,X                 ; FD24
    INY                         ; FD27
    LDA ($04),Y                 ; FD28
    STA $0411,X                 ; FD2A
    INY                         ; FD2D
    LDA ($04),Y                 ; FD2E
    STA $0412,X                 ; FD30
    INY                         ; FD33
    LDA ($04),Y                 ; FD34
    STA $0413,X                 ; FD36
    INY                         ; FD39
    LDA ($04),Y                 ; FD3A
    STA $0430,X                 ; FD3C
    INY                         ; FD3F
    LDA ($04),Y                 ; FD40
    STA $0431,X                 ; FD42
    INY                         ; FD45
    LDA ($04),Y                 ; FD46
    STA $0432,X                 ; FD48
    INY                         ; FD4B
    LDA ($04),Y                 ; FD4C
    STA $0433,X                 ; FD4E
    INY                         ; FD51
    LDA ($04),Y                 ; FD52
    STA $0450,X                 ; FD54
    INY                         ; FD57
    LDA ($04),Y                 ; FD58
    STA $0451,X                 ; FD5A
    INY                         ; FD5D
    LDA ($04),Y                 ; FD5E
    STA $0452,X                 ; FD60
    INY                         ; FD63
    LDA ($04),Y                 ; FD64
    STA $0453,X                 ; FD66
    INY                         ; FD69
    LDA ($04),Y                 ; FD6A
    STA $0470,X                 ; FD6C
    INY                         ; FD6F
    LDA ($04),Y                 ; FD70
    STA $0471,X                 ; FD72
    INY                         ; FD75
    LDA ($04),Y                 ; FD76
    STA $0472,X                 ; FD78
    INY                         ; FD7B
    LDA ($04),Y                 ; FD7C
    STA $0473,X                 ; FD7E
    LDA PaletteBuffer,X         ; FD81
    STA $0410,X                 ; FD84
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
    STA $0500,X                 ; FDF0
    STA $0600,X                 ; FDF3
    STA $0700,X                 ; FDF6
    INX                         ; FDF9
    BNE LFDE5                   ; FDFA
    LDX #$00                    ; FDFC
LFDFE:
    LDA #$FF                    ; FDFE
    STA $0201,X                 ; FE00
    TXA                         ; FE03
    CLC                         ; FE04
    ADC #$04                    ; FE05
    TAX                         ; FE07
    BNE LFDFE                   ; FE08
    LDA $01FD                   ; FE0A
    STA Reg2018_Shadow          ; FE0D
    LDA $01FE                   ; FE0F
    STA LaunchChrBase           ; FE12
    LDA $01FF                   ; FE14
    STA LaunchSubGame           ; FE17
    LDA #$00                    ; FE19
    STA SND_CHN                 ; FE1B
    LDA #<NMIAPPFun             ; FE1E
    STA NMIFunPtr               ; FE20
    LDA #>NMIAPPFun             ; FE22
    STA $3D                     ; FE24
    LDA #<LFF1C                 ; FE26
    STA IRQFunPtr               ; FE28
    LDA #>LFF1C                 ; FE2A
    STA $3B                     ; FE2C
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
    STA $05CD                   ; FE53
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
    .byte $60
NMIAPPFun:
    LDA PPUSTATUS               ; FE8F
    LDA #$00                    ; FE92
    STA $29                     ; FE94
    STA $2A                     ; FE96
    STA $2B                     ; FE98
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
    LDA $27                     ; FEB8
    ADC #$00                    ; FEBA
    STA $27                     ; FEBC
    LDA $28                     ; FEBE
    ADC #$00                    ; FEC0
    STA $28                     ; FEC2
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
    LDA $1C                     ; FF26
    STA PPUADDR                 ; FF28
    LDA $1D                     ; FF2B
    STA PPUADDR                 ; FF2D
    LDA $22                     ; FF30
    STA PPUSCROLL               ; FF32
    LDA $23                     ; FF35
    STA PPUSCROLL               ; FF37
    LDA $20                     ; FF3A
    STA PPUCTRL                 ; FF3C
    LDA $21                     ; FF3F
    STA PPUMASK                 ; FF41
    RTS                         ; FF44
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
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
