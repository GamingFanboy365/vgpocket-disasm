; Smart Monkey -- bank $0EF, file $1DE000-$1DFFFF, CPU $E000-$FFFF
; code 1168 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0EF"

    .incbin "baserom.bin", $1DE000, $0595   ; never accessed in recorded play
WaitNMI:
    LDA FrameCounter            ; E595
LE597:
    CMP FrameCounter            ; E597
    BEQ LE597                   ; E599
    RTS                         ; E59B
    .byte $AD,$02,$20,$30,$FB,$AD,$02,$20,$10,$FB,$60,$AD,$02,$20,$10,$FB
    .byte $AD,$02,$20,$30,$FB,$60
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
    .byte $A5,$18,$29,$7F,$29,$FB,$8D,$00,$20,$A9,$3F,$8D,$06,$20,$A9,$01
    .byte $8D,$06,$20,$A9,$0F,$8D,$34,$40,$A9,$04,$8D,$14,$40,$A9,$3F,$8D
    .byte $06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF,$04,$8D,$07,$20,$60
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
LE64A:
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
    .byte $85,$2F,$A9,$00,$85,$2E,$60,$A5,$2F,$29,$F0,$18,$69,$10,$85,$2F
    .byte $A9,$00,$85,$2E,$60,$E6,$2F,$A9,$00,$85,$2E,$60,$85,$2E,$60,$A5
    .byte $2E,$29,$F0,$18,$69,$10,$85,$2E,$60,$E6,$2E,$60
LE68B:
    LDA Addr8000Bank            ; E68B
    STA VT_PRG_8000             ; E68D
    RTS                         ; E690
LE691:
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
    .byte $20,$BA,$E6,$60,$A2,$00,$20,$F0,$E6,$A2,$02,$20,$F0,$E6,$A5,$00
    .byte $C5,$02,$D0,$1B,$A5,$01,$C5,$03,$D0,$15,$A2,$00,$20,$D6,$E6,$E8
    .byte $B5,$00,$85,$0F,$55,$36,$35,$00,$95,$34,$A5,$0F,$95,$36,$60,$A9
    .byte $00,$85,$36,$85,$37,$85,$34,$85,$35,$60,$A9,$01,$8D,$16,$40,$A9
    .byte $00,$8D,$16,$40,$A0,$08,$AD,$16,$40,$29,$01,$85,$04,$4A,$05,$04
    .byte $4A,$36,$00,$AD,$17,$40,$29,$01,$85,$05,$4A,$05,$05,$4A,$36,$01
    .byte $88,$D0,$E3,$60
LE71A:
    RTS                         ; E71A
LE71B:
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
LE7C5:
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
    LDX $39                     ; E865
    TXS                         ; E867
    RTS                         ; E868
    .byte $A5,$1B,$18,$65,$17,$4A,$4A,$4A,$29,$1F,$85,$04,$A9,$00,$85,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$A5,$1A,$18,$65,$16,$4A,$4A,$4A
    .byte $29,$1F,$0A,$18,$65,$04,$85,$04,$A5,$05,$18,$69,$20,$85,$05,$60
    .byte $20,$69,$E8,$A4,$2D,$A5,$05,$99,$00,$03,$C8,$A5,$04,$99,$00,$03
    .byte $C8,$A9,$01,$99,$00,$03,$C8,$A5,$00,$99,$00,$03,$C8,$A5,$01,$99
    .byte $00,$03,$C8,$84,$2D,$60,$A9,$0E,$85,$00,$A9,$00,$85,$02,$A9,$04
    .byte $85,$03,$A9,$40,$85,$06,$A9,$00,$85,$07,$20,$6E,$E5,$60,$A9,$00
    .byte $85,$02,$A0,$08,$46,$00,$90,$03,$18,$65,$01,$6A,$66,$02,$88,$D0
    .byte $F3,$85,$03,$60,$A9,$00,$85,$06,$85,$07,$A0,$20,$18,$26,$00,$26
    .byte $01,$26,$02,$26,$03,$26,$06,$26,$07,$B0,$10,$A5,$07,$C5,$05,$F0
    .byte $04,$90,$15,$B0,$06,$A5,$06,$C5,$04,$90,$0D,$A5,$06,$E5,$04,$85
    .byte $06,$A5,$07,$E5,$05,$85,$07,$38,$26,$00,$26,$01,$26,$02,$26,$03
    .byte $88,$D0,$D2,$60,$A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00
    .byte $85,$02,$85,$03,$B9,$65,$E9,$85,$04,$B9,$6A,$E9,$85,$05,$20,$FD
    .byte $E8,$A5,$00,$99,$10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8,$64,$0A
    .byte $01,$27,$03,$00,$00,$00,$A5,$96,$0A,$A8,$B9,$9C,$00,$18,$65,$0E
    .byte $99,$9C,$00,$B9,$9D,$00,$65,$0F,$99,$9D,$00,$60
LE985:
    LDX IRQEnable               ; E985
    BEQ LE991                   ; E987
    LDA PortC000Val             ; E989
    STA VT_TIMER_PRELOAD        ; E98B
    STA VT_TIMER_RELOAD         ; E98E
LE991:
    LDA #$00                    ; E991
    STA VT_TIMER_IRQOFF,X       ; E993
    RTS                         ; E996
    .byte $48,$86,$AA,$84,$A8,$A9,$00,$85,$AD,$A9,$0C,$85,$B2,$68,$20,$DC
    .byte $FC,$60,$85,$52,$A9,$00,$85,$55,$20,$1F,$EA,$60,$85,$5C,$A5,$8D
    .byte $85,$5E,$A5,$8C,$4A,$4A,$4A,$4A,$85,$62,$A5,$8F,$85,$5F,$A5,$8E
    .byte $4A,$4A,$4A,$4A,$85,$63,$20,$2A,$EF,$60,$4C,$6A,$F4,$A5,$19,$09
    .byte $1E,$85,$19,$60,$20,$CF,$E8,$A5,$19,$29,$F7,$29,$EF,$85,$19,$60
LE9E7:
    LDA PPUCTRL_Shadow          ; E9E7
    ORA #$20                    ; E9E9
    STA PPUCTRL_Shadow          ; E9EB
    RTS                         ; E9ED
    .incbin "baserom.bin", $1DE9EE, $1224   ; never accessed in recorded play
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
    LDA $38                     ; FCD4
    CLC                         ; FCD6
    ADC #$4C                    ; FCD7
    STA $38                     ; FCD9
    RTS                         ; FCDB
    .byte $0A,$A8,$B9,$01,$80,$85,$04,$B9,$02,$80,$85,$05,$90,$0A,$B9,$01
    .byte $81,$85,$04,$B9,$02,$81,$85,$05,$20,$C3,$FB,$60,$20,$05,$FD,$20
    .byte $0D,$FD,$20,$15,$FD,$20,$1D,$FD,$60,$A0,$00,$A2,$00,$20,$25,$FD
    .byte $60,$A0,$10,$A2,$04,$20,$25,$FD,$60,$A0,$20,$A2,$08,$20,$25,$FD
    .byte $60,$A0,$30,$A2,$0C,$20,$25,$FD,$60,$B1,$04,$9D,$10,$04,$C8,$B1
    .byte $04,$9D,$11,$04,$C8,$B1,$04,$9D,$12,$04,$C8,$B1,$04,$9D,$13,$04
    .byte $C8,$B1,$04,$9D,$30,$04,$C8,$B1,$04,$9D,$31,$04,$C8,$B1,$04,$9D
    .byte $32,$04,$C8,$B1,$04,$9D,$33,$04,$C8,$B1,$04,$9D,$50,$04,$C8,$B1
    .byte $04,$9D,$51,$04,$C8,$B1,$04,$9D,$52,$04,$C8,$B1,$04,$9D,$53,$04
    .byte $C8,$B1,$04,$9D,$70,$04,$C8,$B1,$04,$9D,$71,$04,$C8,$B1,$04,$9D
    .byte $72,$04,$C8,$B1,$04,$9D,$73,$04,$BD,$00,$04,$9D,$10,$04,$60
ProMain:
    CLD                         ; FD8B
    SEI                         ; FD8C
    LDX #$FF                    ; FD8D
    TXS                         ; FD8F
    LDA #$00                    ; FD90
    STA PPUCTRL                 ; FD92
    STA PPUMASK                 ; FD95
    STA PPUSCROLL               ; FD98
    STA PPUSCROLL               ; FD9B
    STA VT_TIMER_IRQOFF         ; FD9E
    LDX #$02                    ; FDA1
LFDA3:
    BIT PPUSTATUS               ; FDA3
    BPL LFDA3                   ; FDA6
LFDA8:
    BIT PPUSTATUS               ; FDA8
    BMI LFDA8                   ; FDAB
    DEX                         ; FDAD
    BNE LFDA3                   ; FDAE
    LDA #$C0                    ; FDB0
    STA JOY2                    ; FDB2
    LDX #$00                    ; FDB5
    LDA #$3F                    ; FDB7
    STA PPUADDR                 ; FDB9
    LDA #$00                    ; FDBC
    STA PPUADDR                 ; FDBE
LFDC1:
    LDA #$3F                    ; FDC1
    STA PPUDATA                 ; FDC3
    DEX                         ; FDC6
    BNE LFDC1                   ; FDC7
    LDA #$20                    ; FDC9
    STA PPUADDR                 ; FDCB
    LDA #$00                    ; FDCE
    STA PPUADDR                 ; FDD0
    LDX #$00                    ; FDD3
    LDY #$00                    ; FDD5
LFDD7:
    LDA #$00                    ; FDD7
    STA PPUDATA                 ; FDD9
    INY                         ; FDDC
    BNE LFDD7                   ; FDDD
    INX                         ; FDDF
    CPX #$10                    ; FDE0
    BNE LFDD7                   ; FDE2
    LDA #$00                    ; FDE4
    LDX #$00                    ; FDE6
LFDE8:
    STA $00,X                   ; FDE8
    STA OAMBuffer,X             ; FDEA
    STA VramQueue,X             ; FDED
    STA PaletteBuffer,X         ; FDF0
    STA $0500,X                 ; FDF3
    STA $0600,X                 ; FDF6
    STA $0700,X                 ; FDF9
    INX                         ; FDFC
    BNE LFDE8                   ; FDFD
    LDA $01FD                   ; FDFF
    STA Reg2018_Shadow          ; FE02
    LDA $01FE                   ; FE04
    STA LaunchChrBase           ; FE07
    LDA $01FF                   ; FE09
    STA LaunchSubGame           ; FE0C
    LDA #$00                    ; FE0E
    STA SND_CHN                 ; FE10
    LDA #$84                    ; FE13
    STA NMIFunPtr               ; FE15
    LDA #$FE                    ; FE17
    STA $3D                     ; FE19
    LDA #$11                    ; FE1B
    STA IRQFunPtr               ; FE1D
    LDA #$FF                    ; FE1F
    STA $3B                     ; FE21
    LDA #$00                    ; FE23
    STA IRQEnable               ; FE25
    LDA #$FF                    ; FE27
    STA PortC000Val             ; FE29
    LDA #$80                    ; FE2B
    STA PPUCTRL                 ; FE2D
    LDA #$1E                    ; FE30
    STA PPUMASK                 ; FE32
    CLI                         ; FE35
LFE36:
    LDA #$80                    ; FE36
    STA NMIFlag                 ; FE38
    LDA #$88                    ; FE3A
    STA PPUCTRL_Shadow          ; FE3C
    LDA #$00                    ; FE3E
    STA PPUMASK_Shadow          ; FE40
    LDA #$48                    ; FE42
    STA Reg2010_Shadow          ; FE44
    LDA #$FE                    ; FE46
    STA $05CD                   ; FE48
    JSR ClrACTFun               ; FE4B
    JSR LC139                   ; FE4E
    LDA NMIFlag                 ; FE51
    AND #$7F                    ; FE53
    STA NMIFlag                 ; FE55
    JSR WaitNMI                 ; FE57
    JMP LFE36                   ; FE5A
NMI:
    PHP                         ; FE5D
    PHA                         ; FE5E
    TXA                         ; FE5F
    PHA                         ; FE60
    TYA                         ; FE61
    PHA                         ; FE62
    JSR JmpNMIFunPtr            ; FE63
    LDA Addr8000Bank            ; FE66
    PHA                         ; FE68
    LDA #$0C                    ; FE69
    STA Addr8000Bank            ; FE6B
    JSR LE68B                   ; FE6D
    JSR $8CB6                   ; FE70
    PLA                         ; FE73
    STA Addr8000Bank            ; FE74
    JSR LE68B                   ; FE76
    PLA                         ; FE79
    TAY                         ; FE7A
    PLA                         ; FE7B
    TAX                         ; FE7C
    PLA                         ; FE7D
    PLP                         ; FE7E
    RTI                         ; FE7F
JmpNMIFunPtr:
    JMP (NMIFunPtr)             ; FE80
    .byte $60
    LDA PPUSTATUS               ; FE84
    LDA #$00                    ; FE87
    STA $29                     ; FE89
    STA $2A                     ; FE8B
    STA $2B                     ; FE8D
    JSR LE985                   ; FE8F
    LDA PPUCTRL_Shadow          ; FE92
    AND #$7F                    ; FE94
    STA PPUCTRL                 ; FE96
    LDA PPUMASK_Shadow          ; FE99
    AND #$E7                    ; FE9B
    STA PPUMASK                 ; FE9D
    LDA NMIFlag                 ; FEA0
    AND #$80                    ; FEA2
    BNE LFED7                   ; FEA4
    LDA FrameCounter            ; FEA6
    CLC                         ; FEA8
    ADC #$01                    ; FEA9
    STA FrameCounter            ; FEAB
    LDA $27                     ; FEAD
    ADC #$00                    ; FEAF
    STA $27                     ; FEB1
    LDA $28                     ; FEB3
    ADC #$00                    ; FEB5
    STA $28                     ; FEB7
    JSR WriteChrBanks           ; FEB9
    JSR LE71B                   ; FEBC
    JSR LE7C5                   ; FEBF
    JSR FlushVramQueue          ; FEC2
    JSR UploadPalette           ; FEC5
    LDA #$00                    ; FEC8
    STA VT_DMACTRL              ; FECA
    LDA #$00                    ; FECD
    STA OAMADDR                 ; FECF
    LDA #$02                    ; FED2
    STA OAMDMA                  ; FED4
LFED7:
    LDA ScrollX                 ; FED7
    STA PPUSCROLL               ; FED9
    LDA ScrollY                 ; FEDC
    STA PPUSCROLL               ; FEDE
    LDA Reg4106_Shadow          ; FEE1
    STA VT_4106                 ; FEE3
    LDA Reg2010_Shadow          ; FEE6
    STA VT_GFXCTRL1             ; FEE8
    LDA Reg2018_Shadow          ; FEEB
    STA VT_CHR_VA18             ; FEED
    LDA PPUCTRL_Shadow          ; FEF0
    ORA #$80                    ; FEF2
    STA PPUCTRL                 ; FEF4
    LDA PPUMASK_Shadow          ; FEF7
    STA PPUMASK                 ; FEF9
    RTS                         ; FEFC
IRQ:
    PHP                         ; FEFD
    PHA                         ; FEFE
    TXA                         ; FEFF
    PHA                         ; FF00
    TYA                         ; FF01
    PHA                         ; FF02
    JSR JmpIRQFunPtr            ; FF03
    PLA                         ; FF06
    TAY                         ; FF07
    PLA                         ; FF08
    TAX                         ; FF09
    PLA                         ; FF0A
    PLP                         ; FF0B
    RTI                         ; FF0C
JmpIRQFunPtr:
    JMP (IRQFunPtr)             ; FF0D
    .byte $60
    LDY #$0A                    ; FF11
LFF13:
    DEY                         ; FF13
    BNE LFF13                   ; FF14
    LDA #$00                    ; FF16
    STA VT_TIMER_IRQOFF         ; FF18
    LDA $1C                     ; FF1B
    STA PPUADDR                 ; FF1D
    LDA $1D                     ; FF20
    STA PPUADDR                 ; FF22
    LDA $22                     ; FF25
    STA PPUSCROLL               ; FF27
    LDA $23                     ; FF2A
    STA PPUSCROLL               ; FF2C
    LDA $20                     ; FF2F
    STA PPUCTRL                 ; FF31
    LDA $21                     ; FF34
    STA PPUMASK                 ; FF36
    RTS                         ; FF39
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $5D,$FE,$8B,$FD,$FD,$FE
