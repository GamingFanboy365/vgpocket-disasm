; Road Works -- bank $17E, file $2FC000-$2FDFFF, CPU $C000-$DFFF
; code 5057 bytes, CPU data 314, graphics 2, untouched 6316
.segment "BANK_17E"

; data region $2FC000-$2FC000 (unused): bank 17E $C000: bank number byte $06 (Road Works numbers its banks 0-7; this is the fixed $C000 bank); nothing reads the byte
    .incbin "baserom.bin", $2FC000, $0401   ; 0% read by CPU
LC401:
    .addr LC405                 ; C401
    .addr LC491                 ; C403
LC405:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC411                 ; C40F
LC411:
    .byte $0E,$00,$04,$00,$14,$00,$24,$00,$14,$00,$0E,$00,$17,$00,$38,$00
    .byte $0E,$00,$04,$00,$14,$00,$24,$00,$0E,$00,$2D,$00,$00,$00,$10,$00
    .byte $34,$00,$37,$00,$38,$00,$20,$00,$14,$00,$0E,$00,$00,$00,$20,$00
    .byte $34,$00,$29,$00,$16,$00,$20,$00,$20,$00,$19,$00,$29,$00,$17,$00
    .byte $2D,$00,$00,$00,$10,$00,$17,$00,$14,$00,$0E,$00,$16,$00,$27,$00
    .byte $27,$00,$38,$00,$06,$00,$08,$00,$27,$00,$38,$00,$08,$00,$08,$00
    .byte $27,$00,$38,$00,$02,$00,$22,$00,$14,$00,$0E,$00,$16,$00,$20,$00
    .byte $08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00
LC491:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$01,$00
    .addr LC49D                 ; C49B
LC49D:
    .byte $29,$00,$0E,$00,$0C,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $27,$00,$18,$00,$3B,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1A,$00,$00,$00,$20,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $21,$00,$16,$00
LC501:
    .byte $02
LC502:
    .byte $00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LoadStage:
    LDA #$00                    ; C51D
    STA MapScrollRequest        ; C51F
    LDA PPUCTRL_Shadow          ; C521
    AND #$7F                    ; C523
    STA PPUCTRL                 ; C525
    LDA PPUMASK_Shadow          ; C528
    AND #$F7                    ; C52A
    AND #$EF                    ; C52C
    STA PPUMASK                 ; C52E
    JSR ClearPaletteBuffer      ; C531
    JSR WaitVBlankStart         ; C534
    JSR UploadPalette           ; C537
    LDA Reg4106_Shadow          ; C53A
    STA VT_4106                 ; C53C
    LDA StageNumber             ; C53F
    ASL A                       ; C541
    TAY                         ; C542
    LDA LC401,Y                 ; C543
    STA $04                     ; C546
    LDA LC401+1,Y               ; C548
    STA $05                     ; C54B
    BCC LC559                   ; C54D
    LDA LC501,Y                 ; C54F
    STA $04                     ; C552
    LDA LC502,Y                 ; C554
    STA $05                     ; C557
LC559:
    LDY #$00                    ; C559
    LDA ($04),Y                 ; C55B
    STA StageLayout             ; C55D
    INY                         ; C55F
    LDA ($04),Y                 ; C560
    STA StageGfxBits            ; C562
    INY                         ; C564
    LDA ($04),Y                 ; C565
    STA StageRecordByte2        ; C567
    INY                         ; C569
    LDA ($04),Y                 ; C56A
    STA StageRecordByte3        ; C56C
    INY                         ; C56E
    LDA ($04),Y                 ; C56F
    STA StageChrBank0           ; C571
    INY                         ; C573
    LDA ($04),Y                 ; C574
    STA StageChrBank1           ; C576
    INY                         ; C578
    LDA ($04),Y                 ; C579
    STA StageChrHiBits          ; C57B
    INY                         ; C57D
    LDA ($04),Y                 ; C57E
    STA StageRecordByte7        ; C580
    INY                         ; C582
    LDA ($04),Y                 ; C583
    STA StageFirstScreen        ; C585
    INY                         ; C587
    LDA ($04),Y                 ; C588
    STA StageFirstScreen+1      ; C58A
    INY                         ; C58C
    LDA ($04),Y                 ; C58D
    STA StagePalettePtr         ; C58F
    INY                         ; C591
    LDA ($04),Y                 ; C592
    STA StagePalettePtr+1       ; C594
    LDA Reg2010_Shadow          ; C596
    AND #$6D                    ; C598
    ORA #$04                    ; C59A
    ORA StageGfxBits            ; C59C
    STA Reg2010_Shadow          ; C59E
    STA VT_GFXCTRL1             ; C5A0
    LDA Reg2010_Shadow          ; C5A3
    AND #$10                    ; C5A5
    BEQ LC5BF                   ; C5A7
    LDA LaunchChrBase           ; C5A9
    CLC                         ; C5AB
    ADC #$00                    ; C5AC
    ASL A                       ; C5AE
    CLC                         ; C5AF
    ADC StageChrBank0           ; C5B0
    STA StageChrBank0           ; C5B2
    LDA LaunchChrBase           ; C5B4
    CLC                         ; C5B6
    ADC #$00                    ; C5B7
    ASL A                       ; C5B9
    CLC                         ; C5BA
    ADC StageChrBank1           ; C5BB
    STA StageChrBank1           ; C5BD
LC5BF:
    LDA Reg2010_Shadow          ; C5BF
    AND #$10                    ; C5C1
    BNE LC5E1                   ; C5C3
    LDA LaunchChrBase           ; C5C5
    CLC                         ; C5C7
    ADC #$00                    ; C5C8
    ASL A                       ; C5CA
    ASL A                       ; C5CB
    ASL A                       ; C5CC
    ASL A                       ; C5CD
    CLC                         ; C5CE
    ADC StageChrBank0           ; C5CF
    STA StageChrBank0           ; C5D1
    LDA LaunchChrBase           ; C5D3
    CLC                         ; C5D5
    ADC #$00                    ; C5D6
    ASL A                       ; C5D8
    ASL A                       ; C5D9
    ASL A                       ; C5DA
    ASL A                       ; C5DB
    CLC                         ; C5DC
    ADC StageChrBank1           ; C5DD
    STA StageChrBank1           ; C5DF
LC5E1:
    LDA StageChrBank0           ; C5E1
    STA ChrBank0000             ; C5E3
    LDA StageChrBank1           ; C5E5
    STA ChrBank0800             ; C5E7
    JSR WriteChrBanks           ; C5E9
    LDA Reg2018_Shadow          ; C5EC
    AND #$F7                    ; C5EE
    ORA StageChrHiBits          ; C5F0
    STA Reg2018_Shadow          ; C5F2
    STA VT_CHR_VA18             ; C5F4
    JSR DrawStageNametables     ; C5F7
    LDA StagePalettePtr         ; C5FA
    STA $04                     ; C5FC
    LDA StagePalettePtr+1       ; C5FE
    STA $05                     ; C600
    LDY #$00                    ; C602
    LDX #$00                    ; C604
LC606:
    LDA ($04),Y                 ; C606
    STA PaletteBytes,X          ; C608
    INY                         ; C60B
    LDA ($04),Y                 ; C60C
    STA PaletteBytes+128,X      ; C60E
    INY                         ; C611
    INX                         ; C612
    CPX #$10                    ; C613
    BNE LC606                   ; C615
    LDX #$00                    ; C617
LC619:
    LDA ($04),Y                 ; C619
    STA PaletteBytes+32,X       ; C61B
    INY                         ; C61E
    LDA ($04),Y                 ; C61F
    STA PaletteBytes+160,X      ; C621
    INY                         ; C624
    INX                         ; C625
    CPX #$10                    ; C626
    BNE LC619                   ; C628
    LDX #$00                    ; C62A
LC62C:
    LDA ($04),Y                 ; C62C
    STA PaletteBytes+64,X       ; C62E
    INY                         ; C631
    LDA ($04),Y                 ; C632
    STA PaletteBytes+192,X      ; C634
    INY                         ; C637
    INX                         ; C638
    CPX #$10                    ; C639
    BNE LC62C                   ; C63B
    LDX #$00                    ; C63D
LC63F:
    LDA ($04),Y                 ; C63F
    STA PaletteBytes+96,X       ; C641
    INY                         ; C644
    LDA ($04),Y                 ; C645
    STA PaletteBytes+224,X      ; C647
    INY                         ; C64A
    INX                         ; C64B
    CPX #$10                    ; C64C
    BNE LC63F                   ; C64E
    LDA PaletteBytes            ; C650
    STA PaletteBytes+8          ; C653
    STA PaletteBytes+16         ; C656
    STA PaletteBytes+24         ; C659
    LDA StageStartNametable     ; C65C
    AND #$03                    ; C65E
    STA $0F                     ; C660
    LDA PPUCTRL_Shadow          ; C662
    AND #$FC                    ; C664
    ORA $0F                     ; C666
    STA PPUCTRL_Shadow          ; C668
    LDA StageStartScrollY       ; C66A
    AND #$0F                    ; C66C
    ASL A                       ; C66E
    ASL A                       ; C66F
    ASL A                       ; C670
    ASL A                       ; C671
    STA ScrollY                 ; C672
    LDA StageStartScrollX       ; C674
    AND #$0F                    ; C676
    ASL A                       ; C678
    ASL A                       ; C679
    ASL A                       ; C67A
    ASL A                       ; C67B
    STA ScrollX                 ; C67C
    LDA StageStartScrollY       ; C67E
    AND #$10                    ; C680
    LSR A                       ; C682
    LSR A                       ; C683
    LSR A                       ; C684
    STA $0F                     ; C685
    LDA StageStartScrollX       ; C687
    AND #$10                    ; C689
    LSR A                       ; C68B
    LSR A                       ; C68C
    LSR A                       ; C68D
    LSR A                       ; C68E
    ORA $0F                     ; C68F
    CLC                         ; C691
    ADC #$00                    ; C692
    AND #$03                    ; C694
    STA $0F                     ; C696
    LDA PPUCTRL_Shadow          ; C698
    AND #$FC                    ; C69A
    ORA $0F                     ; C69C
    STA PPUCTRL_Shadow          ; C69E
    JSR WaitVBlankStart         ; C6A0
    JSR UploadPalette           ; C6A3
    LDA ScrollX                 ; C6A6
    STA PPUSCROLL               ; C6A8
    LDA ScrollY                 ; C6AB
    STA PPUSCROLL               ; C6AD
    LDA Reg2010_Shadow          ; C6B0
    STA VT_GFXCTRL1             ; C6B2
    LDA PPUCTRL_Shadow          ; C6B5
    STA PPUCTRL                 ; C6B7
    LDA PPUMASK_Shadow          ; C6BA
    STA PPUMASK                 ; C6BC
    RTS                         ; C6BF
DrawStageNametables:
    LDA StageLayout             ; C6C0
    AND #$03                    ; C6C2
    JSR JumpTableA              ; C6C4
    .word DrawNametablesLayout0 ; C6C7
; data region $2FC6C9-$2FC6CE (table): jump table of 4 words after JSR JumpTableA at $C6C4 (bank 17E), entries 1,2,3 not taken in recorded play; their targets $C6DF, $C6FE, $C71D decoded as code
    .word DrawNametablesLayout1 ; C6C9
    .word DrawNametablesLayout2 ; C6CB
    .word DrawNametablesLayout3 ; C6CD
DrawNametablesLayout0:
    LDA #$00                    ; C6CF
    STA ScreenOffset            ; C6D1
    LDA #$00                    ; C6D3
    STA $00                     ; C6D5
    LDA #$20                    ; C6D7
    STA $01                     ; C6D9
    JSR DrawNametable           ; C6DB
    RTS                         ; C6DE
DrawNametablesLayout1:
    LDA #$00                    ; C6DF
    STA ScreenOffset            ; C6E1
    LDA #$00                    ; C6E3
    STA $00                     ; C6E5
    LDA #$20                    ; C6E7
    STA $01                     ; C6E9
    JSR DrawNametable           ; C6EB
    LDA #$01                    ; C6EE
    STA ScreenOffset            ; C6F0
    LDA #$00                    ; C6F2
    STA $00                     ; C6F4
    LDA #$2C                    ; C6F6
    STA $01                     ; C6F8
    JSR DrawNametable           ; C6FA
    RTS                         ; C6FD
DrawNametablesLayout2:
    LDA #$00                    ; C6FE
    STA ScreenOffset            ; C700
    LDA #$00                    ; C702
    STA $00                     ; C704
    LDA #$20                    ; C706
    STA $01                     ; C708
    JSR DrawNametable           ; C70A
    LDA #$01                    ; C70D
    STA ScreenOffset            ; C70F
    LDA #$00                    ; C711
    STA $00                     ; C713
    LDA #$2C                    ; C715
    STA $01                     ; C717
    JSR DrawNametable           ; C719
    RTS                         ; C71C
DrawNametablesLayout3:
    LDA #$00                    ; C71D
    STA ScreenOffset            ; C71F
    LDA #$00                    ; C721
    STA $00                     ; C723
    LDA #$20                    ; C725
    STA $01                     ; C727
    JSR DrawNametable           ; C729
    LDA #$01                    ; C72C
    STA ScreenOffset            ; C72E
    LDA #$00                    ; C730
    STA $00                     ; C732
    LDA #$24                    ; C734
    STA $01                     ; C736
    JSR DrawNametable           ; C738
    LDA #$02                    ; C73B
    STA ScreenOffset            ; C73D
    LDA #$00                    ; C73F
    STA $00                     ; C741
    LDA #$28                    ; C743
    STA $01                     ; C745
    JSR DrawNametable           ; C747
    LDA #$03                    ; C74A
    STA ScreenOffset            ; C74C
    LDA #$00                    ; C74E
    STA $00                     ; C750
    LDA #$2C                    ; C752
    STA $01                     ; C754
    JSR DrawNametable           ; C756
    RTS                         ; C759
DrawNametable:
    LDA StageFirstScreen        ; C75A
    CLC                         ; C75C
    ADC ScreenOffset            ; C75D
    STA $06                     ; C75F
    LDA StageFirstScreen+1      ; C761
    ADC #$00                    ; C763
    STA $07                     ; C765
    LSR $06                     ; C767
    ROR $07                     ; C769
    LSR $06                     ; C76B
    ROR $07                     ; C76D
    LSR $06                     ; C76F
    ROR $07                     ; C771
    LSR $06                     ; C773
    ROR $07                     ; C775
    LDA #$03                    ; C777
    CLC                         ; C779
    ADC $06                     ; C77A
    STA $02                     ; C77C
    LDA #$00                    ; C77E
    CLC                         ; C780
    ADC $07                     ; C781
    STA $03                     ; C783
    LDA $02                     ; C785
    STA Addr8000Bank            ; C787
    JSR MapRom8000              ; C789
    LDA StageFirstScreen        ; C78C
    CLC                         ; C78E
    ADC ScreenOffset            ; C78F
    STA $07                     ; C791
    LDA StageFirstScreen+1      ; C793
    ADC #$00                    ; C795
    STA $06                     ; C797
    ASL $07                     ; C799
    ASL $07                     ; C79B
    LDA $07                     ; C79D
    CLC                         ; C79F
    ADC #$80                    ; C7A0
    STA $05                     ; C7A2
    LDA $06                     ; C7A4
    STA $04                     ; C7A6
    LDA $01                     ; C7A8
    STA PPUADDR                 ; C7AA
    LDA $00                     ; C7AD
    STA PPUADDR                 ; C7AF
    LDA #$00                    ; C7B2
    STA $06                     ; C7B4
    LDA #$04                    ; C7B6
    STA $07                     ; C7B8
    LDY #$00                    ; C7BA
LC7BC:
    LDA ($04),Y                 ; C7BC
    STA PPUDATA                 ; C7BE
    LDA $04                     ; C7C1
    CLC                         ; C7C3
    ADC #$01                    ; C7C4
    STA $04                     ; C7C6
    LDA $05                     ; C7C8
    ADC #$00                    ; C7CA
    STA $05                     ; C7CC
    LDA $06                     ; C7CE
    SEC                         ; C7D0
    SBC #$01                    ; C7D1
    STA $06                     ; C7D3
    LDA $07                     ; C7D5
    SBC #$00                    ; C7D7
    STA $07                     ; C7D9
    LDA $06                     ; C7DB
    ORA $07                     ; C7DD
    BNE LC7BC                   ; C7DF
    LDA $04                     ; C7E1
    SEC                         ; C7E3
    SBC #$40                    ; C7E4
    STA $04                     ; C7E6
    LDA $05                     ; C7E8
    SBC #$00                    ; C7EA
    STA $05                     ; C7EC
    LDA $01                     ; C7EE
    AND #$04                    ; C7F0
    STA $00                     ; C7F2
    LDA $01                     ; C7F4
    AND #$08                    ; C7F6
    LSR A                       ; C7F8
    ORA $00                     ; C7F9
    ASL A                       ; C7FB
    ASL A                       ; C7FC
    ASL A                       ; C7FD
    ASL A                       ; C7FE
    TAX                         ; C7FF
    LDY #$00                    ; C800
LC802:
    LDA ($04),Y                 ; C802
    STA AttrTableCopy,X         ; C804
    INX                         ; C807
    INY                         ; C808
    CPY #$40                    ; C809
    BNE LC802                   ; C80B
    RTS                         ; C80D
QueueScreenBlock:
; maps bank 3 + $4E/8, then queues $07 rows of $06 tiles from ($04) for PPU address ($02), +$20 per row (kernel QueueScreenBlock)
    TYA                         ; C80E
    PHA                         ; C80F
    TXA                         ; C810
    PHA                         ; C811
    LDA StageFirstScreen        ; C812
    LSR A                       ; C814
    LSR A                       ; C815
    LSR A                       ; C816
    CLC                         ; C817
    ADC #$03                    ; C818
    STA Addr8000Bank            ; C81A
    JSR MapRom8000              ; C81C
    LDA StageFirstScreen        ; C81F
    AND #$07                    ; C821
    ASL A                       ; C823
    ASL A                       ; C824
    CLC                         ; C825
    ADC $05                     ; C826
    CLC                         ; C828
    ADC #$80                    ; C829
    STA $05                     ; C82B
    LDA $03                     ; C82D
    CLC                         ; C82F
    AND #$0F                    ; C830
    ADC #$20                    ; C832
    STA $03                     ; C834
    LDX #$00                    ; C836
LC838:
    LDY #$00                    ; C838
    TXA                         ; C83A
    PHA                         ; C83B
    LDX VramQueueWrite          ; C83C
    LDA $03                     ; C83E
    STA VramQueue,X             ; C840
    INX                         ; C843
    LDA $02                     ; C844
    STA VramQueue,X             ; C846
    INX                         ; C849
    LDA $06                     ; C84A
    SEC                         ; C84C
    SBC #$01                    ; C84D
    ORA #$40                    ; C84F
    STA VramQueue,X             ; C851
    INX                         ; C854
LC855:
    LDA ($04),Y                 ; C855
    STA VramQueue,X             ; C857
    INX                         ; C85A
    INY                         ; C85B
    CPY $06                     ; C85C
    BNE LC855                   ; C85E
    STX VramQueueWrite          ; C860
    PLA                         ; C862
    TAX                         ; C863
    LDA $04                     ; C864
    CLC                         ; C866
    ADC #$20                    ; C867
    STA $04                     ; C869
    LDA $05                     ; C86B
    ADC #$00                    ; C86D
    STA $05                     ; C86F
    LDA $02                     ; C871
    CLC                         ; C873
    ADC #$20                    ; C874
    STA $02                     ; C876
    LDA $03                     ; C878
    ADC #$00                    ; C87A
    STA $03                     ; C87C
    INX                         ; C87E
    CPX $07                     ; C87F
    BNE LC838                   ; C881
    PLA                         ; C883
    TAX                         ; C884
    PLA                         ; C885
    TAY                         ; C886
    RTS                         ; C887
    TYA                         ; C888
    PHA                         ; C889
    TXA                         ; C88A
    PHA                         ; C88B
    LDA StageFirstScreen        ; C88C
    LSR A                       ; C88E
    LSR A                       ; C88F
    LSR A                       ; C890
    CLC                         ; C891
    ADC #$03                    ; C892
    STA Addr8000Bank            ; C894
    JSR MapRom8000              ; C896
    LDX #$00                    ; C899
CopyScreenAttributeRow:
    LDY #$00                    ; C89B
CopyScreenAttribute:
    TYA                         ; C89D
    PHA                         ; C89E
    STA ScreenOffset            ; C89F
    CLC                         ; C8A1
    ADC $04                     ; C8A2
    STA $00                     ; C8A4
    LDA $05                     ; C8A6
    ADC #$00                    ; C8A8
    AND #$03                    ; C8AA
    STA $01                     ; C8AC
    LSR $01                     ; C8AE
    ROR $00                     ; C8B0
    LSR $01                     ; C8B2
    ROR $00                     ; C8B4
    LSR $01                     ; C8B6
    ROR $00                     ; C8B8
    LSR $01                     ; C8BA
    ROR $00                     ; C8BC
    LSR $01                     ; C8BE
    ROR $00                     ; C8C0
    LSR $01                     ; C8C2
    ROR $00                     ; C8C4
    LSR $01                     ; C8C6
    ROR $00                     ; C8C8
    ASL $00                     ; C8CA
    ASL $00                     ; C8CC
    ASL $00                     ; C8CE
    LDA $04                     ; C8D0
    CLC                         ; C8D2
    ADC ScreenOffset            ; C8D3
    AND #$1F                    ; C8D5
    LSR A                       ; C8D7
    LSR A                       ; C8D8
    CLC                         ; C8D9
    ADC $00                     ; C8DA
    CLC                         ; C8DC
    ADC #$C0                    ; C8DD
    STA $00                     ; C8DF
    LDA $05                     ; C8E1
    AND #$FC                    ; C8E3
    CLC                         ; C8E5
    ADC #$03                    ; C8E6
    STA $01                     ; C8E8
    LDA StageFirstScreen        ; C8EA
    AND #$07                    ; C8EC
    ASL A                       ; C8EE
    ASL A                       ; C8EF
    CLC                         ; C8F0
    ADC $01                     ; C8F1
    CLC                         ; C8F3
    ADC #$80                    ; C8F4
    STA $01                     ; C8F6
    LDY #$00                    ; C8F8
    LDA ($00),Y                 ; C8FA
    STA $0E                     ; C8FC
    LDA $04                     ; C8FE
    CLC                         ; C900
    ADC ScreenOffset            ; C901
    AND #$40                    ; C903
    LSR A                       ; C905
    LSR A                       ; C906
    LSR A                       ; C907
    LSR A                       ; C908
    LSR A                       ; C909
    STA $0F                     ; C90A
    LDA $04                     ; C90C
    CLC                         ; C90E
    ADC ScreenOffset            ; C90F
    AND #$02                    ; C911
    LSR A                       ; C913
    CLC                         ; C914
    ADC $0F                     ; C915
    TAY                         ; C917
    LDA $0E                     ; C918
    AND LCA0C,Y                 ; C91A
CopyScreenAttributeShift:
    CPY #$00                    ; C91D
    BEQ LC927                   ; C91F
    LSR A                       ; C921
    LSR A                       ; C922
    DEY                         ; C923
    JMP CopyScreenAttributeShift; C924
LC927:
    STA $0F                     ; C927
    PLA                         ; C929
    TAY                         ; C92A
    CLC                         ; C92B
    ADC $02                     ; C92C
    STA $00                     ; C92E
    LDA $03                     ; C930
    ADC #$00                    ; C932
    AND #$03                    ; C934
    STA $01                     ; C936
    TXA                         ; C938
    PHA                         ; C939
    TYA                         ; C93A
    PHA                         ; C93B
    LSR $01                     ; C93C
    ROR $00                     ; C93E
    LSR $01                     ; C940
    ROR $00                     ; C942
    LSR $01                     ; C944
    ROR $00                     ; C946
    LSR $01                     ; C948
    ROR $00                     ; C94A
    LSR $01                     ; C94C
    ROR $00                     ; C94E
    LSR $01                     ; C950
    ROR $00                     ; C952
    LSR $01                     ; C954
    ROR $00                     ; C956
    ASL $00                     ; C958
    ASL $00                     ; C95A
    ASL $00                     ; C95C
    LDA $02                     ; C95E
    CLC                         ; C960
    ADC ScreenOffset            ; C961
    AND #$1F                    ; C963
    LSR A                       ; C965
    LSR A                       ; C966
    CLC                         ; C967
    ADC $00                     ; C968
    STA $00                     ; C96A
    LDA $03                     ; C96C
    AND #$04                    ; C96E
    ASL A                       ; C970
    ASL A                       ; C971
    ASL A                       ; C972
    ASL A                       ; C973
    CLC                         ; C974
    ADC $00                     ; C975
    TAX                         ; C977
    LDA $03                     ; C978
    AND #$FC                    ; C97A
    CLC                         ; C97C
    ADC #$03                    ; C97D
    CLC                         ; C97F
    ADC #$20                    ; C980
    STA $01                     ; C982
    LDA $00                     ; C984
    CLC                         ; C986
    ADC #$C0                    ; C987
    STA $00                     ; C989
    LDA $02                     ; C98B
    CLC                         ; C98D
    ADC ScreenOffset            ; C98E
    AND #$40                    ; C990
    LSR A                       ; C992
    LSR A                       ; C993
    LSR A                       ; C994
    LSR A                       ; C995
    LSR A                       ; C996
    STA $0E                     ; C997
    LDA $02                     ; C999
    CLC                         ; C99B
    ADC ScreenOffset            ; C99C
    AND #$02                    ; C99E
    LSR A                       ; C9A0
    CLC                         ; C9A1
    ADC $0E                     ; C9A2
    ASL A                       ; C9A4
    ASL A                       ; C9A5
    CLC                         ; C9A6
    ADC $0F                     ; C9A7
    TAY                         ; C9A9
    LDA AttrTableCopy,X         ; C9AA
    AND LCA20,Y                 ; C9AD
    ORA LCA10,Y                 ; C9B0
    STA AttrTableCopy,X         ; C9B3
    LDA AttrTableCopy,X         ; C9B6
    STA $0E                     ; C9B9
    LDX VramQueueWrite          ; C9BB
    LDA $01                     ; C9BD
    STA VramQueue,X             ; C9BF
    INX                         ; C9C2
    LDA $00                     ; C9C3
    STA VramQueue,X             ; C9C5
    INX                         ; C9C8
    LDA #$40                    ; C9C9
    STA VramQueue,X             ; C9CB
    INX                         ; C9CE
    LDA $0E                     ; C9CF
    STA VramQueue,X             ; C9D1
    INX                         ; C9D4
    STX VramQueueWrite          ; C9D5
    PLA                         ; C9D7
    TAY                         ; C9D8
    PLA                         ; C9D9
    TAX                         ; C9DA
    INY                         ; C9DB
    INY                         ; C9DC
    CPY $06                     ; C9DD
    BEQ LC9E4                   ; C9DF
    JMP CopyScreenAttribute     ; C9E1
LC9E4:
    LDA $04                     ; C9E4
    CLC                         ; C9E6
    ADC #$40                    ; C9E7
    STA $04                     ; C9E9
    LDA $05                     ; C9EB
    ADC #$00                    ; C9ED
    STA $05                     ; C9EF
    LDA $02                     ; C9F1
    CLC                         ; C9F3
    ADC #$40                    ; C9F4
    STA $02                     ; C9F6
    LDA $03                     ; C9F8
    ADC #$00                    ; C9FA
    STA $03                     ; C9FC
    INX                         ; C9FE
    INX                         ; C9FF
    CPX $07                     ; CA00
    BEQ LCA07                   ; CA02
    JMP CopyScreenAttributeRow  ; CA04
LCA07:
    PLA                         ; CA07
    TAX                         ; CA08
    PLA                         ; CA09
    TAY                         ; CA0A
    RTS                         ; CA0B
LCA0C:
; data region $2FCA0C-$2FCA0C (unused): bank 17E $CA0C: entry 0 ($03) of the 4-entry attribute mask table $CA0C ($03,$0C,$30,$C0), read by AND $CA0C,Y at $C91A with Y = 0-3 (bit 6 and bit 1 of $04+$17 combined at $C8FE-$C917) in the kernel routine $C888 (decoded from $C888 to the RTS at $CA0B); Road Works never calls that routine (no JSR/JMP operand, jump table word or lo/hi immediate pair for $C888 in banks 178-17F, no recording executes it) and no other operand reaches $CA0C; the tables after it ($CA0D-$CA2F) are the same bytes as Fungi's $EBB3, where the routine runs and reads its table at $EBB2
    .byte $03,$0C,$30,$C0
LCA10:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCA20:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; CA30
    AND #$7F                    ; CA32
    STA PPUCTRL                 ; CA34
    LDA PPUMASK_Shadow          ; CA37
    AND #$F7                    ; CA39
    AND #$EF                    ; CA3B
    STA PPUMASK                 ; CA3D
    JSR ClearPaletteBuffer      ; CA40
    JSR WaitVBlankStart         ; CA43
    JSR UploadPalette           ; CA46
    LDA Reg4106_Shadow          ; CA49
    STA VT_4106                 ; CA4B
    LDA MapNumber               ; CA4E
    ASL A                       ; CA50
    TAY                         ; CA51
    LDA LoadMap,Y               ; CA52
    STA $04                     ; CA55
    LDA LoadMap+1,Y             ; CA57
    STA $05                     ; CA5A
    BCC LCA68                   ; CA5C
    LDA LCB2F+1,Y               ; CA5E
    STA $04                     ; CA61
    LDA LCB31,Y                 ; CA63
    STA $05                     ; CA66
LCA68:
    LDY #$00                    ; CA68
    LDA ($04),Y                 ; CA6A
    STA MapBank                 ; CA6C
    INY                         ; CA6E
    LDA ($04),Y                 ; CA6F
    STA MapGfxBits              ; CA71
    INY                         ; CA73
    LDA ($04),Y                 ; CA74
    STA $00                     ; CA76
    INY                         ; CA78
    LDA ($04),Y                 ; CA79
    STA $01                     ; CA7B
    LDA MapBank                 ; CA7D
    STA Addr8000Bank            ; CA7F
    JSR MapRom8000              ; CA81
    LDY #$00                    ; CA84
    LDA ($00),Y                 ; CA86
    STA MapHeight               ; CA88
    INY                         ; CA8A
    LDA ($00),Y                 ; CA8B
    STA MapWidth                ; CA8D
    INY                         ; CA8F
    LDA ($00),Y                 ; CA90
    STA MapBottomLimit          ; CA92
    INY                         ; CA94
    LDA ($00),Y                 ; CA95
    STA MapBottomLimit+1        ; CA97
    INY                         ; CA99
    LDA ($00),Y                 ; CA9A
    STA MapRightLimit           ; CA9C
    INY                         ; CA9E
    LDA ($00),Y                 ; CA9F
    STA MapRightLimit+1         ; CAA1
    INY                         ; CAA3
    LDA ($00),Y                 ; CAA4
    STA MapChrBank0             ; CAA6
    INY                         ; CAA8
    LDA ($00),Y                 ; CAA9
    STA MapChrBank1             ; CAAB
    INY                         ; CAAD
    LDA ($00),Y                 ; CAAE
    STA MapChrHiBits            ; CAB0
    INY                         ; CAB2
    LDA ($00),Y                 ; CAB3
    STA MapHeaderByte           ; CAB5
    INY                         ; CAB7
    LDA ($00),Y                 ; CAB8
    STA MapScreenTable          ; CABA
    INY                         ; CABC
    LDA ($00),Y                 ; CABD
    STA MapScreenTable+1        ; CABF
    INY                         ; CAC1
    LDA ($00),Y                 ; CAC2
    STA MapMetatileTable        ; CAC4
    INY                         ; CAC6
    LDA ($00),Y                 ; CAC7
    STA MapMetatileTable+1      ; CAC9
    INY                         ; CACB
    LDA ($00),Y                 ; CACC
    STA MapPalettePtr           ; CACE
    INY                         ; CAD0
    LDA ($00),Y                 ; CAD1
    STA MapPalettePtr+1         ; CAD3
    INY                         ; CAD5
    LDA ($00),Y                 ; CAD6
    STA MapScreenInfoTable      ; CAD8
    INY                         ; CADA
    LDA ($00),Y                 ; CADB
    STA MapScreenInfoTable+1    ; CADD
    INY                         ; CADF
    LDA ($00),Y                 ; CAE0
    STA MapHeaderWord78         ; CAE2
    INY                         ; CAE4
    LDA ($00),Y                 ; CAE5
    STA MapHeaderWord78+1       ; CAE7
    INY                         ; CAE9
    LDA ($00),Y                 ; CAEA
    STA MapHeaderWord7C         ; CAEC
    INY                         ; CAEE
    LDA ($00),Y                 ; CAEF
    STA MapHeaderWord7C+1       ; CAF1
    LDA #$00                    ; CAF3
    STA ScrollY                 ; CAF5
    STA ScrollX                 ; CAF7
    STA CamTileRow              ; CAF9
    STA CamTileCol              ; CAFB
    LDA #$00                    ; CAFD
    STA $00                     ; CAFF
    LDA #$00                    ; CB01
    STA $02                     ; CB03
    LDA #$7C                    ; CB05
    STA $03                     ; CB07
    LDA #$00                    ; CB09
    STA $06                     ; CB0B
    LDA #$04                    ; CB0D
    STA $07                     ; CB0F
    JSR FillMemory              ; CB11
    LDA #$00                    ; CB14
    STA MapScrollUnused         ; CB16
    STA MapScrollUnused+1       ; CB18
    STA MapScrollRequest        ; CB1A
    LDA Reg2010_Shadow          ; CB1C
    AND #$6D                    ; CB1E
    ORA #$04                    ; CB20
    ORA MapGfxBits              ; CB22
    STA Reg2010_Shadow          ; CB24
    STA VT_GFXCTRL1             ; CB26
    LDA Reg2010_Shadow          ; CB29
    AND #$10                    ; CB2B
    BEQ LCB45                   ; CB2D
LCB2F:
    LDA LaunchChrBase           ; CB2F
LCB31:
    CLC                         ; CB31
    ADC #$00                    ; CB32
    ASL A                       ; CB34
    CLC                         ; CB35
    ADC MapChrBank0             ; CB36
    STA MapChrBank0             ; CB38
    LDA LaunchChrBase           ; CB3A
    CLC                         ; CB3C
    ADC #$00                    ; CB3D
    ASL A                       ; CB3F
    CLC                         ; CB40
    ADC MapChrBank1             ; CB41
    STA MapChrBank1             ; CB43
LCB45:
    LDA Reg2010_Shadow          ; CB45
    AND #$10                    ; CB47
    BNE LCB67                   ; CB49
    LDA LaunchChrBase           ; CB4B
    CLC                         ; CB4D
    ADC #$00                    ; CB4E
    ASL A                       ; CB50
    ASL A                       ; CB51
    ASL A                       ; CB52
    ASL A                       ; CB53
    CLC                         ; CB54
    ADC MapChrBank0             ; CB55
    STA MapChrBank0             ; CB57
    LDA LaunchChrBase           ; CB59
    CLC                         ; CB5B
    ADC #$00                    ; CB5C
    ASL A                       ; CB5E
    ASL A                       ; CB5F
    ASL A                       ; CB60
    ASL A                       ; CB61
    CLC                         ; CB62
    ADC MapChrBank1             ; CB63
    STA MapChrBank1             ; CB65
LCB67:
    LDA MapChrBank0             ; CB67
    STA ChrBank0000             ; CB69
    LDA MapChrBank1             ; CB6B
    STA ChrBank0800             ; CB6D
    JSR WriteChrBanks           ; CB6F
    LDA Reg2018_Shadow          ; CB72
    AND #$F7                    ; CB74
    ORA MapChrHiBits            ; CB76
    STA Reg2018_Shadow          ; CB78
    STA VT_CHR_VA18             ; CB7A
    JSR DrawMapScreen           ; CB7D
    LDA CamScreenRow            ; CB80
    STA MapScreenRow            ; CB82
    LDA CamScreenCol            ; CB84
    STA MapScreenCol            ; CB86
    LDA CamMetaRow              ; CB88
    STA MapMetaRow              ; CB8A
    LDA CamMetaCol              ; CB8C
    STA MapMetaCol              ; CB8E
    LDA CamTileRow              ; CB90
    STA MapTileRow              ; CB92
    LDA CamTileCol              ; CB94
    STA MapTileCol              ; CB96
    JSR GetMapScreenInfo        ; CB98
    STA MapScrollFlags          ; CB9B
    LDA MapPalettePtr           ; CB9D
    STA $04                     ; CB9F
    LDA MapPalettePtr+1         ; CBA1
    STA $05                     ; CBA3
    LDY #$00                    ; CBA5
    LDX #$00                    ; CBA7
LCBA9:
    LDA ($04),Y                 ; CBA9
    STA PaletteBytes,X          ; CBAB
    INY                         ; CBAE
    LDA ($04),Y                 ; CBAF
    STA PaletteBytes+128,X      ; CBB1
    INY                         ; CBB4
    INX                         ; CBB5
    CPX #$10                    ; CBB6
    BNE LCBA9                   ; CBB8
    LDX #$00                    ; CBBA
LCBBC:
    LDA ($04),Y                 ; CBBC
    STA PaletteBytes+32,X       ; CBBE
    INY                         ; CBC1
    LDA ($04),Y                 ; CBC2
    STA PaletteBytes+160,X      ; CBC4
    INY                         ; CBC7
    INX                         ; CBC8
    CPX #$10                    ; CBC9
    BNE LCBBC                   ; CBCB
    LDX #$00                    ; CBCD
LCBCF:
    LDA ($04),Y                 ; CBCF
    STA PaletteBytes+64,X       ; CBD1
    INY                         ; CBD4
    LDA ($04),Y                 ; CBD5
    STA PaletteBytes+192,X      ; CBD7
    INY                         ; CBDA
    INX                         ; CBDB
    CPX #$10                    ; CBDC
    BNE LCBCF                   ; CBDE
    LDX #$00                    ; CBE0
LCBE2:
    LDA ($04),Y                 ; CBE2
    STA PaletteBytes+96,X       ; CBE4
    INY                         ; CBE7
    LDA ($04),Y                 ; CBE8
    STA PaletteBytes+224,X      ; CBEA
    INY                         ; CBED
    INX                         ; CBEE
    CPX #$10                    ; CBEF
    BNE LCBE2                   ; CBF1
    LDA PaletteBytes            ; CBF3
    STA PaletteBytes+8          ; CBF6
    STA PaletteBytes+16         ; CBF9
    STA PaletteBytes+24         ; CBFC
    JSR WaitVBlankStart         ; CBFF
    JSR UploadPalette           ; CC02
    LDA ScrollX                 ; CC05
    STA PPUSCROLL               ; CC07
    LDA ScrollY                 ; CC0A
    STA PPUSCROLL               ; CC0C
    LDA Reg2010_Shadow          ; CC0F
    STA VT_GFXCTRL1             ; CC11
    LDA PPUCTRL_Shadow          ; CC14
    STA PPUCTRL                 ; CC16
    LDA PPUMASK_Shadow          ; CC19
    STA PPUMASK                 ; CC1B
    RTS                         ; CC1E
; data region $2FCC1F-$2FCC2C (unused): code: bank 17E $CC1F-$CC2C, the start of the kernel map routine $CC1F: LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, copying the camera position to the draw position and loading 30 rows before the row loop $CC2D-$CC67 (PHA, JSR $CCB0 / $E09B / $E21A per row, RTS at $CC67), which is entered only from here; the same 14 bytes start the same routine in 23 other games (Leap $CD22, Sky Fighter $ED16, Flying Fish $D017 ...); no JSR/JMP operand, jump table word or lo/hi immediate pair for $CC1F in banks 178-17F, and no recording executes or reads it
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCC2D:
    PHA                         ; CC2D
    LDA CamScreenCol            ; CC2E
    STA MapScreenCol            ; CC30
    LDA CamMetaCol              ; CC32
    STA MapMetaCol              ; CC34
    LDA CamTileCol              ; CC36
    STA MapTileCol              ; CC38
    JSR BuildMapRow             ; CC3A
    JSR WaitVBlankStart         ; CC3D
    JSR NmiVramBurst            ; CC40
    INC MapTileRow              ; CC43
    LDA MapTileRow              ; CC45
    CMP #$1E                    ; CC47
    BNE LCC4D                   ; CC49
    LDA #$00                    ; CC4B
LCC4D:
    STA MapTileRow              ; CC4D
    AND #$01                    ; CC4F
    BNE LCC61                   ; CC51
    INC MapMetaRow              ; CC53
    LDA MapMetaRow              ; CC55
    CMP #$10                    ; CC57
    BCC LCC61                   ; CC59
    LDA #$00                    ; CC5B
    STA MapMetaRow              ; CC5D
    INC MapScreenRow            ; CC5F
LCC61:
    PLA                         ; CC61
    SEC                         ; CC62
    SBC #$01                    ; CC63
    BNE LCC2D                   ; CC65
    RTS                         ; CC67
DrawMapScreen:
    LDA CamScreenCol            ; CC68
    STA MapScreenCol            ; CC6A
    LDA CamMetaCol              ; CC6C
    STA MapMetaCol              ; CC6E
    LDA CamTileCol              ; CC70
    STA MapTileCol              ; CC72
    LDA #$20                    ; CC74
LCC76:
    PHA                         ; CC76
    LDA CamScreenRow            ; CC77
    STA MapScreenRow            ; CC79
    LDA CamMetaRow              ; CC7B
    STA MapMetaRow              ; CC7D
    LDA CamTileRow              ; CC7F
    STA MapTileRow              ; CC81
    JSR BuildMapColumn          ; CC83
    JSR WaitVBlankStart         ; CC86
    JSR UploadMapColumn         ; CC89
    JSR FlushVramQueue          ; CC8C
    INC MapTileCol              ; CC8F
    LDA MapTileCol              ; CC91
    AND #$3F                    ; CC93
    STA MapTileCol              ; CC95
    AND #$01                    ; CC97
    BNE LCCA9                   ; CC99
    INC MapMetaCol              ; CC9B
    LDA MapMetaCol              ; CC9D
    CMP #$10                    ; CC9F
    BCC LCCA9                   ; CCA1
    LDA #$00                    ; CCA3
    STA MapMetaCol              ; CCA5
    INC MapScreenCol            ; CCA7
LCCA9:
    PLA                         ; CCA9
    SEC                         ; CCAA
    SBC #$01                    ; CCAB
    BNE LCC76                   ; CCAD
    RTS                         ; CCAF
BuildMapRow:
    JSR MapRowOffset            ; CCB0
    LDA #$10                    ; CCB3
    STA HitHalfWidth            ; CCB5
LCCB7:
    JSR MapScreenIndex          ; CCB7
    JSR MapMetatileOffset       ; CCBA
    JSR GetMapMetatile          ; CCBD
    LDA MapTileCol              ; CCC0
    AND #$1F                    ; CCC2
    TAX                         ; CCC4
    LDA ($04),Y                 ; CCC5
    STA MapRowStrip,X           ; CCC7
    INY                         ; CCCA
    INX                         ; CCCB
    LDA ($04),Y                 ; CCCC
    STA MapRowStrip,X           ; CCCE
    JSR SetMetatileAttribute    ; CCD1
    INC MapTileCol              ; CCD4
    INC MapTileCol              ; CCD6
    LDA MapTileCol              ; CCD8
    AND #$1F                    ; CCDA
    STA MapTileCol              ; CCDC
    AND #$01                    ; CCDE
    BNE LCCF0                   ; CCE0
    INC MapMetaCol              ; CCE2
    LDA MapMetaCol              ; CCE4
    CMP #$10                    ; CCE6
    BCC LCCF0                   ; CCE8
    LDA #$00                    ; CCEA
    STA MapMetaCol              ; CCEC
    INC MapScreenCol            ; CCEE
LCCF0:
    DEC HitHalfWidth            ; CCF0
    BNE LCCB7                   ; CCF2
    LDA MapScrollRequest        ; CCF4
    ORA #$10                    ; CCF6
    STA MapScrollRequest        ; CCF8
    LDA MapTileRow              ; CCFA
    STA MapRowPpuAddr           ; CCFC
    LDA #$00                    ; CCFE
    STA MapRowPpuAddr+1         ; CD00
    ASL MapRowPpuAddr           ; CD02
    ROL MapRowPpuAddr+1         ; CD04
    ASL MapRowPpuAddr           ; CD06
    ROL MapRowPpuAddr+1         ; CD08
    ASL MapRowPpuAddr           ; CD0A
    ROL MapRowPpuAddr+1         ; CD0C
    ASL MapRowPpuAddr           ; CD0E
    ROL MapRowPpuAddr+1         ; CD10
    ASL MapRowPpuAddr           ; CD12
    ROL MapRowPpuAddr+1         ; CD14
    LDA MapRowPpuAddr+1         ; CD16
    CLC                         ; CD18
    ADC #$20                    ; CD19
    STA MapRowPpuAddr+1         ; CD1B
    LDA #$23                    ; CD1D
    STA $01                     ; CD1F
    LDA MapTileCol              ; CD21
    LSR A                       ; CD23
    LSR A                       ; CD24
    CLC                         ; CD25
    ADC #$C0                    ; CD26
    STA $00                     ; CD28
    LDA MapTileRow              ; CD2A
    AND #$1C                    ; CD2C
    ASL A                       ; CD2E
    CLC                         ; CD2F
    ADC $00                     ; CD30
    STA $00                     ; CD32
    LDA #$08                    ; CD34
    STA $0F                     ; CD36
    LDA $00                     ; CD38
    AND #$3F                    ; CD3A
    TAY                         ; CD3C
    LDX VramQueueWrite          ; CD3D
LCD3F:
    LDA $01                     ; CD3F
    STA VramQueue,X             ; CD41
    INX                         ; CD44
    LDA $00                     ; CD45
    STA VramQueue,X             ; CD47
    INX                         ; CD4A
    LDA #$00                    ; CD4B
    STA VramQueue,X             ; CD4D
    INX                         ; CD50
    LDA AttrTableCopy,Y         ; CD51
    STA VramQueue,X             ; CD54
    INX                         ; CD57
    LDA $00                     ; CD58
    CLC                         ; CD5A
    ADC #$01                    ; CD5B
    STA $00                     ; CD5D
    TYA                         ; CD5F
    CLC                         ; CD60
    ADC #$01                    ; CD61
    TAY                         ; CD63
    DEC $0F                     ; CD64
    BNE LCD3F                   ; CD66
    STX VramQueueWrite          ; CD68
    RTS                         ; CD6A
BuildMapColumn:
    JSR MapRowOffset            ; CD6B
    LDA #$0F                    ; CD6E
    STA HitHalfWidth            ; CD70
LCD72:
    JSR MapScreenIndex          ; CD72
    JSR MapMetatileOffset       ; CD75
    JSR GetMapMetatile          ; CD78
    LDA MapTileRow              ; CD7B
    AND #$1F                    ; CD7D
    TAX                         ; CD7F
    LDA ($04),Y                 ; CD80
    STA MapColumnStrip,X        ; CD82
    INY                         ; CD85
    INY                         ; CD86
    INX                         ; CD87
    LDA ($04),Y                 ; CD88
    STA MapColumnStrip,X        ; CD8A
    JSR SetMetatileAttribute_2  ; CD8D
    INC MapTileRow              ; CD90
    INC MapTileRow              ; CD92
    LDA MapTileRow              ; CD94
    CMP #$1E                    ; CD96
    BNE LCD9C                   ; CD98
    LDA #$00                    ; CD9A
LCD9C:
    STA MapTileRow              ; CD9C
    AND #$01                    ; CD9E
    BNE LCDB0                   ; CDA0
    INC MapMetaRow              ; CDA2
    LDA MapMetaRow              ; CDA4
    CMP #$10                    ; CDA6
    BCC LCDB0                   ; CDA8
    LDA #$00                    ; CDAA
    STA MapMetaRow              ; CDAC
    INC MapScreenRow            ; CDAE
LCDB0:
    DEC HitHalfWidth            ; CDB0
    BNE LCD72                   ; CDB2
    LDA MapScrollRequest        ; CDB4
    ORA #$20                    ; CDB6
    STA MapScrollRequest        ; CDB8
    LDA MapTileCol              ; CDBA
    STA MapColPpuAddr           ; CDBC
    LDA #$20                    ; CDBE
    STA MapColPpuAddr+1         ; CDC0
    LDA #$23                    ; CDC2
    STA $01                     ; CDC4
    LDA MapTileCol              ; CDC6
    LSR A                       ; CDC8
    LSR A                       ; CDC9
    CLC                         ; CDCA
    ADC #$C0                    ; CDCB
    STA $00                     ; CDCD
    LDA #$08                    ; CDCF
    STA $0F                     ; CDD1
    LDA MapTileCol              ; CDD3
    LSR A                       ; CDD5
    LSR A                       ; CDD6
    TAY                         ; CDD7
    LDX VramQueueWrite          ; CDD8
LCDDA:
    LDA $01                     ; CDDA
    STA VramQueue,X             ; CDDC
    INX                         ; CDDF
    LDA $00                     ; CDE0
    STA VramQueue,X             ; CDE2
    INX                         ; CDE5
    LDA #$00                    ; CDE6
    STA VramQueue,X             ; CDE8
    INX                         ; CDEB
    LDA AttrTableCopy,Y         ; CDEC
    STA VramQueue,X             ; CDEF
    INX                         ; CDF2
    LDA $00                     ; CDF3
    CLC                         ; CDF5
    ADC #$08                    ; CDF6
    STA $00                     ; CDF8
    TYA                         ; CDFA
    CLC                         ; CDFB
    ADC #$08                    ; CDFC
    TAY                         ; CDFE
    DEC $0F                     ; CDFF
    BNE LCDDA                   ; CE01
    STX VramQueueWrite          ; CE03
    RTS                         ; CE05
MapRowOffset:
    LDA MapScreenRow            ; CE06
    STA $00                     ; CE08
    LDA MapWidth                ; CE0A
    ASL A                       ; CE0C
    STA $01                     ; CE0D
    JSR Multiply8x8             ; CE0F
    LDA MapScreenRow            ; CE12
    STA $03                     ; CE14
    RTS                         ; CE16
MapScreenIndex:
    LDA $02                     ; CE17
    STA ScreenOffset            ; CE19
    LDA MapScreenRow            ; CE1B
    CMP $03                     ; CE1D
    BEQ MapScreenIndexAddX      ; CE1F
    BCC LCE31                   ; CE21
    LDA ScreenOffset            ; CE23
    CLC                         ; CE25
    ADC MapWidth                ; CE26
    CLC                         ; CE28
    ADC MapWidth                ; CE29
    STA ScreenOffset            ; CE2B
    JSR MapScreenIndexAddX      ; CE2D
    RTS                         ; CE30
LCE31:
    LDA ScreenOffset            ; CE31
    SEC                         ; CE33
    SBC MapWidth                ; CE34
    SEC                         ; CE36
    SBC MapWidth                ; CE37
    STA ScreenOffset            ; CE39
    JSR MapScreenIndexAddX      ; CE3B
    RTS                         ; CE3E
MapScreenIndexAddX:
    LDA MapScreenCol            ; CE3F
    ASL A                       ; CE41
    CLC                         ; CE42
    ADC ScreenOffset            ; CE43
    STA ScreenOffset            ; CE45
    RTS                         ; CE47
MapMetatileOffset:
    LDA MapMetaRow              ; CE48
    ASL A                       ; CE4A
    ASL A                       ; CE4B
    ASL A                       ; CE4C
    ASL A                       ; CE4D
    CLC                         ; CE4E
    ADC MapMetaCol              ; CE4F
    STA CurObjSlot              ; CE51
    RTS                         ; CE53
GetMapMetatile:
    LDA ScreenOffset            ; CE54
    TAY                         ; CE56
    LDA (MapScreenTable),Y      ; CE57
    STA $04                     ; CE59
    INY                         ; CE5B
    LDA (MapScreenTable),Y      ; CE5C
    STA $05                     ; CE5E
    LDY CurObjSlot              ; CE60
    LDA ($04),Y                 ; CE62
    STA $04                     ; CE64
    STA $00                     ; CE66
    LDA #$00                    ; CE68
    STA $05                     ; CE6A
    STA $01                     ; CE6C
    ASL $04                     ; CE6E
    ROL $05                     ; CE70
    ASL $04                     ; CE72
    ROL $05                     ; CE74
    LDA $04                     ; CE76
    CLC                         ; CE78
    ADC $00                     ; CE79
    STA $04                     ; CE7B
    LDA $05                     ; CE7D
    ADC $01                     ; CE7F
    STA $05                     ; CE81
    LDA $04                     ; CE83
    CLC                         ; CE85
    ADC MapMetatileTable        ; CE86
    STA $04                     ; CE88
    LDA $05                     ; CE8A
    ADC MapMetatileTable+1      ; CE8C
    STA $05                     ; CE8E
    LDA MapTileRow              ; CE90
    AND #$01                    ; CE92
    ASL A                       ; CE94
    TAY                         ; CE95
    LDA MapTileCol              ; CE96
    AND #$01                    ; CE98
    BEQ LCE9D                   ; CE9A
    INY                         ; CE9C
LCE9D:
    RTS                         ; CE9D
; data region $2FCE9E-$2FCEAB (unused): code: start of routine $CE9E (map word from ($78),Y at row $17 / column $16, times 4 plus $7C/$7D, then the 2-byte entry picked by bits 0 of $68/$69 stored into the $7C00 buffer at row $68 / column $69); nothing calls it (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $2FCECA-$2FCF1F (unused): code: rest of the uncalled routine $CE9E (from the operand of LDA $68 at $CEC9; RTS at $CF11) and start of the twin routine $CF12 (same lookup, stores two entries 32 bytes apart), which nothing calls (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands)
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $2FCF3E-$2FCF86 (unused): code: rest of the uncalled routine $CF12 (RTS at $CF86)
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 = $80: UpdateScreenScrollFlags, both LimitMapScrollX, ApplyMapScroll, the four DrawMapEdge routines, MoveMapCamera, then adds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; CF87
    CMP #$00                    ; CF89
    BEQ LCFE9                   ; CF8B
    CMP #$FF                    ; CF8D
    BEQ LCFE9                   ; CF8F
    CMP #$80                    ; CF91
    BNE LCFE9                   ; CF93
    LDA MapBank                 ; CF95
    STA Addr8000Bank            ; CF97
    JSR MapRom8000              ; CF99
    JSR UpdateScreenScrollFlags ; CF9C
    JSR LimitMapScrollX         ; CF9F
    JSR LimitMapScrollX_2       ; CFA2
    JSR ApplyMapScroll          ; CFA5
    JSR DrawMapEdgeRight        ; CFA8
    JSR DrawMapEdgeLeft         ; CFAB
    JSR DrawMapEdgeBottom       ; CFAE
    JSR DrawMapEdgeTop          ; CFB1
    JSR MoveMapCamera           ; CFB4
    LDA #$00                    ; CFB7
    STA $01                     ; CFB9
    LDA MapSpeedY               ; CFBB
    BPL LCFC3                   ; CFBD
    LDA #$FF                    ; CFBF
    STA $01                     ; CFC1
LCFC3:
    LDA CameraY                 ; CFC3
    CLC                         ; CFC5
    ADC MapSpeedY               ; CFC6
    STA CameraY                 ; CFC8
    LDA CameraY+1               ; CFCA
    ADC $01                     ; CFCC
    STA CameraY+1               ; CFCE
    LDA #$00                    ; CFD0
    STA $01                     ; CFD2
    LDA MapSpeedX               ; CFD4
    BPL LCFDC                   ; CFD6
    LDA #$FF                    ; CFD8
    STA $01                     ; CFDA
LCFDC:
    LDA CameraX                 ; CFDC
    CLC                         ; CFDE
    ADC MapSpeedX               ; CFDF
    STA CameraX                 ; CFE1
    LDA CameraX+1               ; CFE3
    ADC $01                     ; CFE5
    STA CameraX+1               ; CFE7
LCFE9:
    RTS                         ; CFE9
ApplyMapScroll:
    LDA MapScrollFlags          ; CFEA
    AND #$01                    ; CFEC
    BEQ LD00A                   ; CFEE
    LDA MapSpeedX               ; CFF0
    CMP #$80                    ; CFF2
    BCS LD00A                   ; CFF4
    LDA ScrollX                 ; CFF6
    CLC                         ; CFF8
    ADC MapSpeedX               ; CFF9
    STA ScrollX                 ; CFFB
    LSR A                       ; CFFD
    LSR A                       ; CFFE
    LSR A                       ; CFFF
    CMP CamTileCol              ; D000
    BEQ LD00A                   ; D002
    LDA MapScrollRequest        ; D004
    ORA #$01                    ; D006
    STA MapScrollRequest        ; D008
LD00A:
    LDA MapScrollFlags          ; D00A
    AND #$02                    ; D00C
    BEQ LD02A                   ; D00E
    LDA MapSpeedX               ; D010
    CMP #$80                    ; D012
    BCC LD02A                   ; D014
    LDA ScrollX                 ; D016
    CLC                         ; D018
    ADC MapSpeedX               ; D019
    STA ScrollX                 ; D01B
    LSR A                       ; D01D
    LSR A                       ; D01E
    LSR A                       ; D01F
    CMP CamTileCol              ; D020
    BEQ LD02A                   ; D022
    LDA MapScrollRequest        ; D024
    ORA #$02                    ; D026
    STA MapScrollRequest        ; D028
LD02A:
    LDA MapScrollFlags          ; D02A
    AND #$04                    ; D02C
    BEQ LD050                   ; D02E
    LDA MapSpeedY               ; D030
    CMP #$80                    ; D032
    BCS LD050                   ; D034
    LDA ScrollY                 ; D036
    CLC                         ; D038
    ADC MapSpeedY               ; D039
    CMP #$F0                    ; D03B
    BCC LD041                   ; D03D
    LDA #$00                    ; D03F
LD041:
    STA ScrollY                 ; D041
    LSR A                       ; D043
    LSR A                       ; D044
    LSR A                       ; D045
    CMP CamTileRow              ; D046
    BEQ LD050                   ; D048
    LDA MapScrollRequest        ; D04A
    ORA #$04                    ; D04C
    STA MapScrollRequest        ; D04E
LD050:
    LDA MapScrollFlags          ; D050
    AND #$08                    ; D052
    BEQ LD075                   ; D054
    LDA MapSpeedY               ; D056
    CMP #$80                    ; D058
    BCC LD075                   ; D05A
    LDA ScrollY                 ; D05C
    CLC                         ; D05E
    ADC MapSpeedY               ; D05F
    BCS LD066                   ; D061
    SEC                         ; D063
    SBC #$10                    ; D064
LD066:
    STA ScrollY                 ; D066
    LSR A                       ; D068
    LSR A                       ; D069
    LSR A                       ; D06A
    CMP CamTileRow              ; D06B
    BEQ LD075                   ; D06D
    LDA MapScrollRequest        ; D06F
    ORA #$08                    ; D071
    STA MapScrollRequest        ; D073
LD075:
    RTS                         ; D075
MoveMapCamera:
    LDA MapScrollRequest        ; D076
    AND #$01                    ; D078
    BEQ LD0A6                   ; D07A
    INC CamTileCol              ; D07C
    LDA CamTileCol              ; D07E
    AND #$1F                    ; D080
    STA CamTileCol              ; D082
    AND #$01                    ; D084
    BNE LD0A6                   ; D086
    INC CamMetaCol              ; D088
    LDA CamMetaCol              ; D08A
    CMP #$10                    ; D08C
    BCC LD0A6                   ; D08E
    LDA #$00                    ; D090
    STA CamMetaCol              ; D092
    INC CamScreenCol            ; D094
    LDA MapBlockBank            ; D096
    AND #$40                    ; D098
    BEQ LD0A6                   ; D09A
    LDA CamScreenCol            ; D09C
    CMP MapWidth                ; D09E
    BNE LD0A6                   ; D0A0
    LDA #$00                    ; D0A2
    STA CamScreenCol            ; D0A4
LD0A6:
    LDA MapScrollRequest        ; D0A6
    AND #$02                    ; D0A8
    BEQ LD0D9                   ; D0AA
    DEC CamTileCol              ; D0AC
    LDA CamTileCol              ; D0AE
    AND #$1F                    ; D0B0
    STA CamTileCol              ; D0B2
    AND #$01                    ; D0B4
    BEQ LD0D9                   ; D0B6
    DEC CamMetaCol              ; D0B8
    LDA CamMetaCol              ; D0BA
    CMP #$FF                    ; D0BC
    BCC LD0D9                   ; D0BE
    LDA #$0F                    ; D0C0
    STA CamMetaCol              ; D0C2
    DEC CamScreenCol            ; D0C4
    LDA MapBlockBank            ; D0C6
    AND #$40                    ; D0C8
    BEQ LD0D9                   ; D0CA
    LDA CamScreenCol            ; D0CC
    CMP #$FF                    ; D0CE
    BNE LD0D9                   ; D0D0
    LDA MapWidth                ; D0D2
    SEC                         ; D0D4
    SBC #$01                    ; D0D5
    STA CamScreenCol            ; D0D7
LD0D9:
    LDA MapScrollRequest        ; D0D9
    AND #$04                    ; D0DB
    BEQ LD10D                   ; D0DD
    INC CamTileRow              ; D0DF
    LDA CamTileRow              ; D0E1
    CMP #$1E                    ; D0E3
    BNE LD0E9                   ; D0E5
    LDA #$00                    ; D0E7
LD0E9:
    STA CamTileRow              ; D0E9
    AND #$01                    ; D0EB
    BNE LD10D                   ; D0ED
    INC CamMetaRow              ; D0EF
    LDA CamMetaRow              ; D0F1
    CMP #$10                    ; D0F3
    BCC LD10D                   ; D0F5
    LDA #$00                    ; D0F7
    STA CamMetaRow              ; D0F9
    INC CamScreenRow            ; D0FB
    LDA MapBlockBank            ; D0FD
    AND #$80                    ; D0FF
    BEQ LD10D                   ; D101
    LDA CamScreenRow            ; D103
    CMP MapHeight               ; D105
    BNE LD10D                   ; D107
    LDA #$00                    ; D109
    STA CamScreenRow            ; D10B
LD10D:
    LDA MapScrollRequest        ; D10D
    AND #$08                    ; D10F
    BEQ LD144                   ; D111
    DEC CamTileRow              ; D113
    LDA CamTileRow              ; D115
    CMP #$FF                    ; D117
    BNE LD11D                   ; D119
    LDA #$1D                    ; D11B
LD11D:
    STA CamTileRow              ; D11D
    AND #$01                    ; D11F
    BEQ LD144                   ; D121
    DEC CamMetaRow              ; D123
    LDA CamMetaRow              ; D125
    CMP #$FF                    ; D127
    BCC LD144                   ; D129
    LDA #$0F                    ; D12B
    STA CamMetaRow              ; D12D
    DEC CamScreenRow            ; D12F
    LDA MapBlockBank            ; D131
    AND #$80                    ; D133
    BEQ LD144                   ; D135
    LDA CamScreenRow            ; D137
    CMP #$FF                    ; D139
    BNE LD144                   ; D13B
    LDA MapHeight               ; D13D
    SEC                         ; D13F
    SBC #$01                    ; D140
    STA CamScreenRow            ; D142
LD144:
    RTS                         ; D144
DrawMapEdgeRight:
    LDA MapScrollRequest        ; D145
    AND #$01                    ; D147
    BEQ LD183                   ; D149
    LDA CamScreenRow            ; D14B
    STA MapScreenRow            ; D14D
    LDA CamScreenCol            ; D14F
    STA MapScreenCol            ; D151
    LDA CamMetaRow              ; D153
    STA MapMetaRow              ; D155
    LDA CamMetaCol              ; D157
    CLC                         ; D159
    ADC #$10                    ; D15A
    CMP #$10                    ; D15C
    BCC LD171                   ; D15E
    INC MapScreenCol            ; D160
    PHA                         ; D162
    LDA MapScreenCol            ; D163
    CMP MapWidth                ; D165
    BNE LD16D                   ; D167
    LDA #$00                    ; D169
    STA MapScreenCol            ; D16B
LD16D:
    PLA                         ; D16D
    SEC                         ; D16E
    SBC #$10                    ; D16F
LD171:
    STA MapMetaCol              ; D171
    LDA CamTileRow              ; D173
    STA MapTileRow              ; D175
    LDA CamTileCol              ; D177
    CLC                         ; D179
    ADC #$20                    ; D17A
    AND #$1F                    ; D17C
    STA MapTileCol              ; D17E
    JSR BuildMapColumn          ; D180
LD183:
    RTS                         ; D183
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; D184
    AND #$02                    ; D186
    BEQ LD1A5                   ; D188
    LDA CamScreenRow            ; D18A
    STA MapScreenRow            ; D18C
    LDA CamScreenCol            ; D18E
    STA MapScreenCol            ; D190
    LDA CamMetaRow              ; D192
    STA MapMetaRow              ; D194
    LDA CamMetaCol              ; D196
    STA MapMetaCol              ; D198
    LDA CamTileRow              ; D19A
    STA MapTileRow              ; D19C
    LDA CamTileCol              ; D19E
    STA MapTileCol              ; D1A0
    JSR BuildMapColumn          ; D1A2
LD1A5:
    RTS                         ; D1A5
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D1A6
    AND #$04                    ; D1A8
    BEQ LD1E9                   ; D1AA
    LDA CamScreenRow            ; D1AC
    STA MapScreenRow            ; D1AE
    LDA CamScreenCol            ; D1B0
    STA MapScreenCol            ; D1B2
    LDA CamMetaRow              ; D1B4
    CLC                         ; D1B6
    ADC #$0F                    ; D1B7
    CMP #$10                    ; D1B9
    BCC LD1CE                   ; D1BB
    INC MapScreenRow            ; D1BD
    PHA                         ; D1BF
    LDA MapScreenRow            ; D1C0
    CMP MapHeight               ; D1C2
    BNE LD1CA                   ; D1C4
    LDA #$00                    ; D1C6
    STA MapScreenRow            ; D1C8
LD1CA:
    PLA                         ; D1CA
    SEC                         ; D1CB
    SBC #$10                    ; D1CC
LD1CE:
    STA MapMetaRow              ; D1CE
    LDA CamMetaCol              ; D1D0
    STA MapMetaCol              ; D1D2
    LDA CamTileRow              ; D1D4
    CLC                         ; D1D6
    ADC #$1E                    ; D1D7
    CMP #$1E                    ; D1D9
    BCC LD1E0                   ; D1DB
    SEC                         ; D1DD
    SBC #$1E                    ; D1DE
LD1E0:
    STA MapTileRow              ; D1E0
    LDA CamTileCol              ; D1E2
    STA MapTileCol              ; D1E4
    JSR BuildMapRow             ; D1E6
LD1E9:
    RTS                         ; D1E9
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D1EA
    AND #$08                    ; D1EC
    BEQ LD20B                   ; D1EE
    LDA CamScreenRow            ; D1F0
    STA MapScreenRow            ; D1F2
    LDA CamScreenCol            ; D1F4
    STA MapScreenCol            ; D1F6
    LDA CamMetaRow              ; D1F8
    STA MapMetaRow              ; D1FA
    LDA CamMetaCol              ; D1FC
    STA MapMetaCol              ; D1FE
    LDA CamTileRow              ; D200
    STA MapTileRow              ; D202
    LDA CamTileCol              ; D204
    STA MapTileCol              ; D206
    JSR BuildMapRow             ; D208
LD20B:
    RTS                         ; D20B
LimitMapScrollX:
    LDA MapBlockBank            ; D20C
    AND #$40                    ; D20E
    BNE LD24F                   ; D210
    LDA MapSpeedX               ; D212
    CMP #$80                    ; D214
    BCS LD231                   ; D216
    LDA #$10                    ; D218
    STA $0F                     ; D21A
    JSR CheckMapRightEdge       ; D21C
    BCC LD231                   ; D21F
    LDA ScrollX                 ; D221
    AND #$0F                    ; D223
    BEQ LD22D                   ; D225
    LDA MapScrollFlags          ; D227
    AND #$01                    ; D229
    BNE LD231                   ; D22B
LD22D:
    LDA #$00                    ; D22D
    STA MapSpeedX               ; D22F
LD231:
    LDA MapSpeedX               ; D231
    CMP #$80                    ; D233
    BCC LD24F                   ; D235
    LDA CamScreenCol            ; D237
    BNE LD24F                   ; D239
    LDA CamMetaCol              ; D23B
    BNE LD24F                   ; D23D
    LDA ScrollX                 ; D23F
    AND #$0F                    ; D241
    BEQ LD24B                   ; D243
    LDA MapScrollFlags          ; D245
    AND #$02                    ; D247
    BNE LD24F                   ; D249
LD24B:
    LDA #$00                    ; D24B
    STA MapSpeedX               ; D24D
LD24F:
    LDA MapBlockBank            ; D24F
    AND #$80                    ; D251
    BNE LD292                   ; D253
    LDA MapSpeedY               ; D255
    CMP #$80                    ; D257
    BCS LD274                   ; D259
    LDA #$0F                    ; D25B
    STA $0F                     ; D25D
    JSR CheckMapBottomEdge      ; D25F
    BCC LD274                   ; D262
    LDA ScrollY                 ; D264
    AND #$0F                    ; D266
    BEQ LD270                   ; D268
    LDA MapScrollFlags          ; D26A
    AND #$04                    ; D26C
    BNE LD274                   ; D26E
LD270:
    LDA #$00                    ; D270
    STA MapSpeedY               ; D272
LD274:
    LDA MapSpeedY               ; D274
    CMP #$80                    ; D276
    BCC LD292                   ; D278
    LDA CamScreenRow            ; D27A
    BNE LD292                   ; D27C
    LDA CamMetaRow              ; D27E
    BNE LD292                   ; D280
    LDA ScrollY                 ; D282
    AND #$0F                    ; D284
    BEQ LD28E                   ; D286
    LDA MapScrollFlags          ; D288
    AND #$08                    ; D28A
    BNE LD292                   ; D28C
LD28E:
    LDA #$00                    ; D28E
    STA MapSpeedY               ; D290
LD292:
    RTS                         ; D292
GetMapScreenInfo:
    LDA MapScreenRow            ; D293
    STA $00                     ; D295
    LDA MapWidth                ; D297
    STA $01                     ; D299
    JSR Multiply8x8             ; D29B
    LDA $02                     ; D29E
    CLC                         ; D2A0
    ADC MapScreenCol            ; D2A1
    TAY                         ; D2A3
    LDA (MapScreenInfoTable),Y  ; D2A4
    RTS                         ; D2A6
LimitMapScrollX_2:
    LDA MapBlockBank            ; D2A7
    AND #$40                    ; D2A9
    BNE LD31C                   ; D2AB
    LDA MapSpeedX               ; D2AD
    CMP #$80                    ; D2AF
    BCS LD2E6                   ; D2B1
    LDA MapTileCol              ; D2B3
    AND #$01                    ; D2B5
    BEQ LD2E6                   ; D2B7
    LDA ScrollX                 ; D2B9
    CLC                         ; D2BB
    ADC MapSpeedX               ; D2BC
    LSR A                       ; D2BE
    LSR A                       ; D2BF
    LSR A                       ; D2C0
    CMP MapTileCol              ; D2C1
    BEQ LD2E6                   ; D2C3
    LDA #$11                    ; D2C5
    STA $0F                     ; D2C7
    JSR CheckMapRightEdge       ; D2C9
    BCS LD2DD                   ; D2CC
    LDA MapMetaCol              ; D2CE
    CMP #$0F                    ; D2D0
    BCC LD2E6                   ; D2D2
    INC MapScreenCol            ; D2D4
    JSR GetMapScreenInfo        ; D2D6
    AND #$01                    ; D2D9
    BNE LD2E6                   ; D2DB
LD2DD:
    LDA #$08                    ; D2DD
    SEC                         ; D2DF
    SBC ScrollX                 ; D2E0
    AND #$07                    ; D2E2
    STA MapSpeedX               ; D2E4
LD2E6:
    LDA MapSpeedX               ; D2E6
    CMP #$80                    ; D2E8
    BCC LD31C                   ; D2EA
    LDA MapTileCol              ; D2EC
    AND #$01                    ; D2EE
    BNE LD31C                   ; D2F0
    LDA ScrollX                 ; D2F2
    CLC                         ; D2F4
    ADC MapSpeedX               ; D2F5
    LSR A                       ; D2F7
    LSR A                       ; D2F8
    LSR A                       ; D2F9
    CMP MapTileCol              ; D2FA
    BEQ LD31C                   ; D2FC
    LDA MapScreenCol            ; D2FE
    ORA MapMetaCol              ; D300
    BEQ LD311                   ; D302
    LDA MapMetaCol              ; D304
    BNE LD31C                   ; D306
    DEC MapScreenCol            ; D308
    JSR GetMapScreenInfo        ; D30A
    AND #$02                    ; D30D
    BNE LD31C                   ; D30F
LD311:
    LDA ScrollX                 ; D311
    AND #$07                    ; D313
    EOR #$FF                    ; D315
    CLC                         ; D317
    ADC #$01                    ; D318
    STA MapSpeedX               ; D31A
LD31C:
    LDA MapBlockBank            ; D31C
    AND #$80                    ; D31E
    BNE LD391                   ; D320
    LDA MapSpeedY               ; D322
    CMP #$80                    ; D324
    BCS LD35B                   ; D326
    LDA MapTileRow              ; D328
    AND #$01                    ; D32A
    BEQ LD35B                   ; D32C
    LDA ScrollY                 ; D32E
    CLC                         ; D330
    ADC MapSpeedY               ; D331
    LSR A                       ; D333
    LSR A                       ; D334
    LSR A                       ; D335
    CMP MapTileRow              ; D336
    BEQ LD35B                   ; D338
    LDA #$10                    ; D33A
    STA $0F                     ; D33C
    JSR CheckMapBottomEdge      ; D33E
    BCS LD352                   ; D341
    LDA MapMetaRow              ; D343
    CMP #$0E                    ; D345
    BCC LD35B                   ; D347
    INC MapScreenRow            ; D349
    JSR GetMapScreenInfo        ; D34B
    AND #$04                    ; D34E
    BNE LD35B                   ; D350
LD352:
    LDA #$08                    ; D352
    SEC                         ; D354
    SBC ScrollY                 ; D355
    AND #$07                    ; D357
    STA MapSpeedY               ; D359
LD35B:
    LDA MapSpeedY               ; D35B
    CMP #$80                    ; D35D
    BCC LD391                   ; D35F
    LDA MapTileRow              ; D361
    AND #$01                    ; D363
    BNE LD391                   ; D365
    LDA ScrollY                 ; D367
    CLC                         ; D369
    ADC MapSpeedY               ; D36A
    LSR A                       ; D36C
    LSR A                       ; D36D
    LSR A                       ; D36E
    CMP MapTileRow              ; D36F
    BEQ LD391                   ; D371
    LDA MapScreenRow            ; D373
    ORA MapMetaRow              ; D375
    BEQ LD386                   ; D377
    LDA MapMetaRow              ; D379
    BNE LD391                   ; D37B
    DEC MapScreenRow            ; D37D
    JSR GetMapScreenInfo        ; D37F
    AND #$08                    ; D382
    BNE LD391                   ; D384
LD386:
    LDA ScrollY                 ; D386
    AND #$07                    ; D388
    EOR #$FF                    ; D38A
    CLC                         ; D38C
    ADC #$01                    ; D38D
    STA MapSpeedY               ; D38F
LD391:
    RTS                         ; D391
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D392
    STA MapScreenRow            ; D394
    LDA CamScreenCol            ; D396
    STA MapScreenCol            ; D398
    LDA CamMetaRow              ; D39A
    STA MapMetaRow              ; D39C
    LDA CamMetaCol              ; D39E
    STA MapMetaCol              ; D3A0
    LDA CamTileRow              ; D3A2
    STA MapTileRow              ; D3A4
    LDA CamTileCol              ; D3A6
    STA MapTileCol              ; D3A8
    LDA MapScrollFlags          ; D3AA
    AND #$50                    ; D3AC
    BNE LD3EE                   ; D3AE
    LDA MapMetaRow              ; D3B0
    BNE LD3CF                   ; D3B2
    LDA MapTileRow              ; D3B4
    AND #$01                    ; D3B6
    BNE LD3CF                   ; D3B8
    LDA ScrollY                 ; D3BA
    AND #$07                    ; D3BC
    BNE LD3CF                   ; D3BE
    LDA MapScrollFlags          ; D3C0
    AND #$03                    ; D3C2
    STA MapScrollFlags          ; D3C4
    JSR GetMapScreenInfo        ; D3C6
    AND #$0C                    ; D3C9
    ORA MapScrollFlags          ; D3CB
    STA MapScrollFlags          ; D3CD
LD3CF:
    LDA MapMetaCol              ; D3CF
    BNE LD3EE                   ; D3D1
    LDA MapTileCol              ; D3D3
    AND #$01                    ; D3D5
    BNE LD3EE                   ; D3D7
    LDA ScrollX                 ; D3D9
    AND #$07                    ; D3DB
    BNE LD3EE                   ; D3DD
    LDA MapScrollFlags          ; D3DF
    AND #$0C                    ; D3E1
    STA MapScrollFlags          ; D3E3
    JSR GetMapScreenInfo        ; D3E5
    AND #$03                    ; D3E8
    ORA MapScrollFlags          ; D3EA
    STA MapScrollFlags          ; D3EC
LD3EE:
    RTS                         ; D3EE
CheckMapRightEdge:
    LDA CamScreenCol            ; D3EF
    STA $00                     ; D3F1
    LDA #$00                    ; D3F3
    STA $01                     ; D3F5
    ASL $00                     ; D3F7
    ROL $01                     ; D3F9
    ASL $00                     ; D3FB
    ROL $01                     ; D3FD
    ASL $00                     ; D3FF
    ROL $01                     ; D401
    ASL $00                     ; D403
    ROL $01                     ; D405
    LDA $00                     ; D407
    CLC                         ; D409
    ADC CamMetaCol              ; D40A
    STA $00                     ; D40C
    LDA $01                     ; D40E
    ADC #$00                    ; D410
    STA $01                     ; D412
    LDA $00                     ; D414
    CLC                         ; D416
    ADC $0F                     ; D417
    STA $00                     ; D419
    LDA $01                     ; D41B
    ADC #$00                    ; D41D
    STA $01                     ; D41F
    LDA $00                     ; D421
    SEC                         ; D423
    SBC MapRightLimit           ; D424
    LDA $01                     ; D426
    SBC MapRightLimit+1         ; D428
    RTS                         ; D42A
CheckMapBottomEdge:
    LDA CamScreenRow            ; D42B
    STA $00                     ; D42D
    LDA #$00                    ; D42F
    STA $01                     ; D431
    ASL $00                     ; D433
    ROL $01                     ; D435
    ASL $00                     ; D437
    ROL $01                     ; D439
    ASL $00                     ; D43B
    ROL $01                     ; D43D
    ASL $00                     ; D43F
    ROL $01                     ; D441
    LDA $00                     ; D443
    CLC                         ; D445
    ADC CamMetaRow              ; D446
    STA $00                     ; D448
    LDA $01                     ; D44A
    ADC #$00                    ; D44C
    STA $01                     ; D44E
    LDA $00                     ; D450
    CLC                         ; D452
    ADC $0F                     ; D453
    STA $00                     ; D455
    LDA $01                     ; D457
    ADC #$00                    ; D459
    STA $01                     ; D45B
    LDA $00                     ; D45D
    SEC                         ; D45F
    SBC MapBottomLimit          ; D460
    LDA $01                     ; D462
    SBC MapBottomLimit+1        ; D464
    RTS                         ; D466
SetMetatileAttribute:
    LDA MapTileRow              ; D467
    AND #$1C                    ; D469
    ASL A                       ; D46B
    ASL A                       ; D46C
    ASL A                       ; D46D
    ORA MapTileCol              ; D46E
    LSR A                       ; D470
    LSR A                       ; D471
    TAX                         ; D472
    LDA MapTileCol              ; D473
    AND #$02                    ; D475
    LSR A                       ; D477
    LSR A                       ; D478
    PHP                         ; D479
    LDA MapTileRow              ; D47A
    AND #$02                    ; D47C
    LSR A                       ; D47E
    PLP                         ; D47F
    ROL A                       ; D480
    ASL A                       ; D481
    ASL A                       ; D482
    LDY #$04                    ; D483
    CLC                         ; D485
    ADC ($04),Y                 ; D486
    TAY                         ; D488
    LDA AttrTableCopy,X         ; D489
    AND LD4D5,Y                 ; D48C
    ORA LD4C5,Y                 ; D48F
    STA AttrTableCopy,X         ; D492
    RTS                         ; D495
SetMetatileAttribute_2:
    LDA MapTileRow              ; D496
    AND #$1C                    ; D498
    ASL A                       ; D49A
    ASL A                       ; D49B
    ASL A                       ; D49C
    ORA MapTileCol              ; D49D
    LSR A                       ; D49F
    LSR A                       ; D4A0
    TAX                         ; D4A1
    LDA MapTileCol              ; D4A2
    AND #$02                    ; D4A4
    LSR A                       ; D4A6
    LSR A                       ; D4A7
    PHP                         ; D4A8
    LDA MapTileRow              ; D4A9
    AND #$02                    ; D4AB
    LSR A                       ; D4AD
    PLP                         ; D4AE
    ROL A                       ; D4AF
    ASL A                       ; D4B0
    ASL A                       ; D4B1
    LDY #$04                    ; D4B2
    CLC                         ; D4B4
    ADC ($04),Y                 ; D4B5
    TAY                         ; D4B7
    LDA AttrTableCopy,X         ; D4B8
    AND LD4D5,Y                 ; D4BB
    ORA LD4C5,Y                 ; D4BE
    STA AttrTableCopy,X         ; D4C1
    RTS                         ; D4C4
LD4C5:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD4D5:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD4E5:
    RTS                         ; D4E5
    LDA MapScrollRequest        ; D4E6
    CMP #$80                    ; D4E8
    BNE LD4E5                   ; D4EA
    LDA MapBank                 ; D4EC
    STA Addr8000Bank            ; D4EE
    JSR MapRom8000              ; D4F0
LD4F3:
    LDA MapNumber               ; D4F3
    ASL A                       ; D4F5
    TAY                         ; D4F6
    LDA LoadMap,Y               ; D4F7
    STA $02                     ; D4FA
    LDA LoadMap+1,Y             ; D4FC
    STA $03                     ; D4FF
    BCC LD50D                   ; D501
    LDA LCB2F+1,Y               ; D503
    STA $02                     ; D506
    LDA LCB31,Y                 ; D508
    STA $03                     ; D50B
LD50D:
    LDY #$04                    ; D50D
    LDA ($02),Y                 ; D50F
    STA $04                     ; D511
    INY                         ; D513
    LDA ($02),Y                 ; D514
    STA $05                     ; D516
    LDA MapScrollUnused         ; D518
    STA $00                     ; D51A
    LDA #$00                    ; D51C
    STA $01                     ; D51E
    ASL $00                     ; D520
    ROL $01                     ; D522
    ASL $00                     ; D524
    ROL $01                     ; D526
    ASL $00                     ; D528
    ROL $01                     ; D52A
    ASL $00                     ; D52C
    ROL $01                     ; D52E
    LDA $04                     ; D530
    CLC                         ; D532
    ADC $00                     ; D533
    STA $02                     ; D535
    LDA $05                     ; D537
    ADC $01                     ; D539
    STA $03                     ; D53B
    LDY #$00                    ; D53D
    LDA ($02),Y                 ; D53F
    CMP #$FF                    ; D541
    BNE LD546                   ; D543
    RTS                         ; D545
LD546:
    STA SpawnType               ; D546
    INY                         ; D548
    LDA ($02),Y                 ; D549
    STA SpawnAction             ; D54B
    INY                         ; D54D
    LDA ($02),Y                 ; D54E
    STA SpawnAnimSet            ; D550
    INY                         ; D552
    LDA ($02),Y                 ; D553
    STA SpawnAngle              ; D555
    INY                         ; D557
    LDA ($02),Y                 ; D558
    STA SpawnY                  ; D55A
    INY                         ; D55C
    LDA ($02),Y                 ; D55D
    STA SpawnYHi                ; D55F
    INY                         ; D561
    LDA ($02),Y                 ; D562
    STA SpawnX                  ; D564
    INY                         ; D566
    LDA ($02),Y                 ; D567
    STA SpawnXHi                ; D569
    INY                         ; D56B
    LDA ($02),Y                 ; D56C
    STA SpawnHitClass           ; D56E
    INY                         ; D570
    LDA ($02),Y                 ; D571
    STA SpawnFlags              ; D573
    INY                         ; D575
    LDA ($02),Y                 ; D576
    STA SpawnHealth             ; D578
    INY                         ; D57A
    LDA ($02),Y                 ; D57B
    STA SpawnDamage             ; D57D
    INY                         ; D57F
    LDA ($02),Y                 ; D580
    STA SpawnProBank            ; D582
    INY                         ; D584
    LDA ($02),Y                 ; D585
    STA SpawnFrameBank          ; D587
    INY                         ; D589
    LDA ($02),Y                 ; D58A
    STA SpawnSpriteAttr         ; D58C
    INY                         ; D58E
    LDA ($02),Y                 ; D58F
    STA SpawnByte15             ; D591
    LDA SpawnY                  ; D593
    SEC                         ; D595
    SBC CameraY                 ; D596
    LDA SpawnYHi                ; D598
    SBC CameraY+1               ; D59A
    BNE LD5B7                   ; D59C
    LDA SpawnX                  ; D59E
    SEC                         ; D5A0
    SBC CameraX                 ; D5A1
    LDA SpawnXHi                ; D5A3
    SBC CameraX+1               ; D5A5
    BNE LD5B7                   ; D5A7
    LDA SpawnHitClass           ; D5A9
    AND #$3F                    ; D5AB
    STA SpawnHitClass           ; D5AD
    JSR SpawnMapObjectRecord    ; D5AF
    INC MapScrollUnused         ; D5B2
    JMP LD4F3                   ; D5B4
LD5B7:
    RTS                         ; D5B7
SpawnMapObjectRecord:
; JumpTableA on bits 4-5 of $AC (record at $A4): type 0 -> slots 1-5, 1 and 2 -> from slot 8, 3 -> slots 6-7
    LDA SpawnHitClass           ; D5B8
    AND #$30                    ; D5BA
    LSR A                       ; D5BC
    LSR A                       ; D5BD
    LSR A                       ; D5BE
    LSR A                       ; D5BF
    JSR JumpTableA              ; D5C0
; data region $2FD5C3-$2FD5CA (table): jump table of 4 words after JSR JumpTableA at $D5C0 (bank 17E), entries 0,1,2,3 not taken in recorded play; their targets $D5CB, $D5E0, $D5E0, $D5F5 decoded as code
    .word SpawnRecordInSlots1to5; D5C3
    .word SpawnRecordFromSlot8  ; D5C5
    .word SpawnRecordFromSlot8  ; D5C7
    .word SpawnRecordInSlots6to7; D5C9
SpawnRecordInSlots1to5:
; $AC &= $0F, ($04) = $00A4, DoNothing, SpawnObjectSlots1to5
    LDA SpawnHitClass           ; D5CB
    AND #$0F                    ; D5CD
    STA SpawnHitClass           ; D5CF
    LDA #$A4                    ; D5D1
    STA $04                     ; D5D3
    LDA #$00                    ; D5D5
    STA $05                     ; D5D7
    JSR DoNothing               ; D5D9
    JSR SpawnObjectSlots1to5    ; D5DC
    RTS                         ; D5DF
SpawnRecordFromSlot8:
; $AC &= $3F, ($04) = $00A4, DoNothing, SpawnObjectFromSlot8
    LDA SpawnHitClass           ; D5E0
    AND #$3F                    ; D5E2
    STA SpawnHitClass           ; D5E4
    LDA #$A4                    ; D5E6
    STA $04                     ; D5E8
    LDA #$00                    ; D5EA
    STA $05                     ; D5EC
    JSR DoNothing               ; D5EE
    JSR SpawnObjectFromSlot8    ; D5F1
    RTS                         ; D5F4
SpawnRecordInSlots6to7:
; $AC &= $0F, ($04) = $00A4, DoNothing, SpawnObjectSlots6to7
    LDA SpawnHitClass           ; D5F5
    AND #$0F                    ; D5F7
    STA SpawnHitClass           ; D5F9
    LDA #$A4                    ; D5FB
    STA $04                     ; D5FD
    LDA #$00                    ; D5FF
    STA $05                     ; D601
    JSR DoNothing               ; D603
    JSR SpawnObjectSlots6to7    ; D606
    RTS                         ; D609
; data region $2FD60A-$2FD6A5 (unused): code: hitbox helpers $D60A (JSR $D611 / JSR $D639), $D611, $D639, $D661 (JSR $D668 / JSR $D690), $D668 and $D690 for objects in the kernel object tables at $6000-$61FF (see $2FE4AF) (centre and half-size from $6020/$6028/$6038/$6040 and $6130-$6148,X), called only from the uncalled collision loops at $D74C-$D8A0
    .byte $20,$11,$D6,$20,$39,$D6,$60,$BD,$40,$61,$18,$7D,$30,$61,$4A,$85
    .byte $0E,$BD,$20,$60,$38,$FD,$30,$61,$85,$12,$BD,$28,$60,$E9,$00,$85
    .byte $13,$A5,$12,$18,$65,$0E,$85,$12,$A5,$13,$69,$00,$85,$13,$60,$BD
    .byte $48,$61,$18,$7D,$38,$61,$4A,$85,$10,$BD,$38,$60,$38,$FD,$38,$61
    .byte $85,$14,$BD,$40,$60,$E9,$00,$85,$15,$A5,$14,$18,$65,$10,$85,$14
    .byte $A5,$15,$69,$00,$85,$15,$60,$20,$68,$D6,$20,$90,$D6,$60,$B9,$40
    .byte $61,$18,$79,$30,$61,$4A,$85,$00,$B9,$20,$60,$38,$F9,$30,$61,$85
    .byte $06,$B9,$28,$60,$E9,$00,$85,$07,$A5,$06,$18,$65,$00,$85,$06,$A5
    .byte $07,$69,$00,$85,$07,$60,$B9,$48,$61,$18,$79,$38,$61,$4A,$85,$04
    .byte $B9,$38,$60,$38,$F9,$38,$61,$85,$02,$B9,$40,$60,$E9,$00,$85,$03
    .byte $A5,$02,$18,$65,$04,$85,$02,$A5,$03,$69,$00,$85,$03,$60
TestHitOverlap:
    LDA $0E                     ; D6B8
    CLC                         ; D6BA
    ADC $00                     ; D6BB
    STA $00                     ; D6BD
    LDA HitHalfWidth            ; D6BF
    CLC                         ; D6C1
    ADC $04                     ; D6C2
    STA $04                     ; D6C4
    LDA HitCenterY              ; D6C6
    SEC                         ; D6C8
    SBC $06                     ; D6C9
    STA $06                     ; D6CB
    LDA HitCenterY+1            ; D6CD
    SBC $07                     ; D6CF
    STA $07                     ; D6D1
    BPL LD6E6                   ; D6D3
    LDA $06                     ; D6D5
    EOR #$FF                    ; D6D7
    CLC                         ; D6D9
    ADC #$01                    ; D6DA
    STA $06                     ; D6DC
    LDA $07                     ; D6DE
    EOR #$FF                    ; D6E0
    ADC #$00                    ; D6E2
    STA $07                     ; D6E4
LD6E6:
    LDA HitCenterX              ; D6E6
    SEC                         ; D6E8
    SBC $02                     ; D6E9
    STA $02                     ; D6EB
    LDA HitCenterX+1            ; D6ED
    SBC $03                     ; D6EF
    STA $03                     ; D6F1
    BPL LD706                   ; D6F3
    LDA $02                     ; D6F5
    EOR #$FF                    ; D6F7
    CLC                         ; D6F9
    ADC #$01                    ; D6FA
    STA $02                     ; D6FC
    LDA $03                     ; D6FE
    EOR #$FF                    ; D700
    ADC #$00                    ; D702
    STA $03                     ; D704
LD706:
    LDA $07                     ; D706
    BNE LD719                   ; D708
    LDA $03                     ; D70A
    BNE LD719                   ; D70C
    LDA $00                     ; D70E
    CMP $06                     ; D710
    BCC LD71A                   ; D712
    LDA $04                     ; D714
    CMP $02                     ; D716
    RTS                         ; D718
LD719:
    CLC                         ; D719
LD71A:
    RTS                         ; D71A
; data region $2FD71B-$2FD7FF (unused): code: routine $D71B (marks two objects as touching in $60F0,X/$60F0,Y and lowers $60D8 by $60E0) and the collision loops $D74C, $D77E, $D7CE (each pairs object slots of the kernel object tables at $6000 with JSR $D60A/$D661/$D6B8/$D71B); nothing calls the loops (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands); $D71B is called only from them
    .byte $8A,$09,$40,$99,$F0,$60,$98,$09,$40,$9D,$F0,$60,$BD,$D8,$60,$C9
    .byte $FF,$F0,$0B,$38,$F9,$E0,$60,$B0,$02,$A9,$00,$9D,$D8,$60,$B9,$D8
    .byte $60,$C9,$FF,$F0,$0B,$38,$FD,$E0,$60,$B0,$02,$A9,$00,$99,$D8,$60
    .byte $60,$A2,$00,$BD,$E8,$60,$29,$0F,$F0,$23,$20,$0A,$D6,$A0,$08,$98
    .byte $45,$26,$29,$01,$D0,$12,$B9,$E8,$60,$29,$0F,$F0,$0B,$20,$61,$D6
    .byte $20,$B8,$D6,$90,$03,$20,$1B,$D7,$C8,$C0,$08,$D0,$E2,$E8,$E0,$01
    .byte $D0,$D1,$60,$A2,$00,$BD,$E8,$60,$29,$0F,$F0,$41,$BD,$38,$60,$48
    .byte $BD,$40,$60,$48,$A5,$94,$29,$0F,$C9,$01,$D0,$06,$1E,$38,$60,$3E
    .byte $40,$60,$20,$0A,$D6,$68,$9D,$40,$60,$68,$9D,$38,$60,$A0,$01,$98
    .byte $45,$26,$29,$01,$D0,$12,$B9,$E8,$60,$29,$0F,$F0,$0B,$20,$61,$D6
    .byte $20,$B8,$D6,$90,$03,$20,$1B,$D7,$C8,$C0,$06,$D0,$E2,$E8,$E0,$01
    .byte $D0,$B3,$60,$A2,$00,$BD,$E8,$60,$29,$0F,$F0,$23,$20,$0A,$D6,$A0
    .byte $06,$98,$45,$26,$29,$01,$D0,$12,$B9,$E8,$60,$29,$0F,$F0,$0B,$20
    .byte $61,$D6,$20,$B8,$D6,$90,$03,$20,$1B,$D7,$C8,$C0,$08,$D0,$E2,$E8
    .byte $E0,$01,$D0,$D1,$60,$A2,$01,$BD,$E8,$60,$29,$0F
; data region $2FD807-$2FD8B7 (unused): code: three more collision loops of the same kind ($D807, $D832, $D864) and $D8A1 (clears bit 6 of $60F0,X for 8 slots); nothing calls them (no JSR/JMP/JMP() or absolute operand, word or LDA #</LDA #> pair for them in banks 178-17F outside these routines; the only byte matches are inside graphics banks 178-179, sound data or other instructions' operands) (the bytes $D800-$D806 between them were read as data in the recordings and are left out)
    .byte $F0,$23,$20,$0A,$D6,$A0,$08,$98,$45,$26,$29,$01,$D0,$12,$B9,$E8
    .byte $60,$29,$0F,$F0,$0B,$20,$61,$D6,$20,$B8,$D6,$90,$03,$20,$1B,$D7
    .byte $C8,$C0,$08,$D0,$E2,$E8,$E0,$06,$D0,$D1,$60,$A2,$01,$BD,$E8,$60
    .byte $29,$0F,$F0,$23,$20,$0A,$D6,$A0,$06,$98,$45,$26,$29,$01,$D0,$12
    .byte $B9,$E8,$60,$29,$0F,$F0,$0B,$20,$61,$D6,$20,$B8,$D6,$90,$03,$20
    .byte $1B,$D7,$C8,$C0,$08,$D0,$E2,$E8,$E0,$06,$D0,$D1,$60,$A2,$00,$BD
    .byte $E8,$60,$29,$0F,$F0,$2E,$A9,$FF,$9D,$F0,$61,$20,$0A,$D6,$A0,$08
    .byte $B9,$E8,$60,$29,$0F,$F0,$18,$A9,$FF,$99,$F0,$61,$20,$61,$D6,$20
    .byte $B8,$D6,$90,$0B,$20,$1B,$D7,$98,$9D,$F0,$61,$8A,$99,$F0,$61,$C8
    .byte $C0,$08,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60,$A2,$00,$BD,$F0,$60,$29
    .byte $40,$F0,$08,$BD,$F0,$60,$29,$BF,$9D,$F0,$60,$E8,$E0,$08,$D0,$EC
    .byte $60
    LDA #$00                    ; D8B8
    STA MapSpeedY               ; D8BA
    LDA #$00                    ; D8BC
    STA MapSpeedX               ; D8BE
    LDA #$80                    ; D8C0
    STA MapScrollRequest        ; D8C2
    LDA PadHeld                 ; D8C4
    AND #$01                    ; D8C6
    BEQ LD8CE                   ; D8C8
    LDA #$02                    ; D8CA
    STA MapSpeedX               ; D8CC
LD8CE:
    LDA PadHeld                 ; D8CE
    AND #$02                    ; D8D0
    BEQ LD8D8                   ; D8D2
    LDA #$FE                    ; D8D4
    STA MapSpeedX               ; D8D6
LD8D8:
    LDA PadHeld                 ; D8D8
    AND #$04                    ; D8DA
    BEQ LD8E2                   ; D8DC
    LDA #$02                    ; D8DE
    STA MapSpeedY               ; D8E0
LD8E2:
    LDA PadHeld                 ; D8E2
    AND #$08                    ; D8E4
    BEQ LD8EC                   ; D8E6
    LDA #$FE                    ; D8E8
    STA MapSpeedY               ; D8EA
LD8EC:
    RTS                         ; D8EC
RunGameFrame:
; the frame routine called by the main loop (17F:F490): RandomNext on any press, then JumpTableA on StateMajor / 16 (StateMajor0-6)
    LDA PadPressed              ; D8ED
    BEQ LD8F4                   ; D8EF
    JSR RandomNext              ; D8F1
LD8F4:
    LDA StateMajor              ; D8F4
    LSR A                       ; D8F6
    LSR A                       ; D8F7
    LSR A                       ; D8F8
    LSR A                       ; D8F9
    JSR JumpTableA              ; D8FA
    .word StateMajor0           ; D8FD
    .word StateMajor1           ; D8FF
    .word StateMajor2           ; D901
    .word StateMajor3           ; D903
    .word StateMajor4           ; D905
; data region $2FD907-$2FD90A (table): jump table of 7 words after JSR JumpTableA at $D8FA (bank 17E), entries 5,6 not taken in recorded play; their targets $DA81, $DA82 decoded as code
    .word StateMajor5           ; D907
    .word StateMajor6           ; D909
StateMajor0:
    LDA #$88                    ; D90B
    STA PPUCTRL_Shadow          ; D90D
    LDA PPUMASK_Shadow          ; D90F
    ORA #$1E                    ; D911
    STA PPUMASK_Shadow          ; D913
    LDA #$40                    ; D915
    STA Reg2010_Shadow          ; D917
    LDA #$10                    ; D919
    JSR SetStateMajor           ; D91B
    LDA #$00                    ; D91E
    STA Reg4106_Shadow          ; D920
    LDA #$FE                    ; D922
    STA SndRequest              ; D924
    RTS                         ; D927
StateMajor1:
    LDA #$20                    ; D928
    JSR SetStateMajor           ; D92A
    RTS                         ; D92D
StateMajor2:
    LDA #$00                    ; D92E
    STA SndRequest              ; D930
    LDA #$04                    ; D933
    STA AddrA000Bank            ; D935
    JSR MapRomA000              ; D937
    LDA DummyRead               ; D93A
    JSR ResetGameVars           ; D93D
    LDA #$00                    ; D940
    STA StageStartNametable     ; D942
    LDA #$00                    ; D944
    STA StageStartScrollY       ; D946
    STA StageStartScrollX       ; D948
    LDA #$00                    ; D94A
    STA StageNumber             ; D94C
    JSR LoadStage               ; D94E
LD951:
    JSR CountDemoTimer          ; D951
    LDA DemoMode                ; D954
    BNE LD962                   ; D957
    JSR BiosKeyFun              ; D959
    LDA PadPressed              ; D95C
    AND #$80                    ; D95E
    BEQ LD951                   ; D960
LD962:
    LDA #$30                    ; D962
    JSR SetStateMajor           ; D964
    RTS                         ; D967
StateMajor3:
    LDA #$00                    ; D968
    STA StageStartNametable     ; D96A
    LDA #$00                    ; D96C
    STA StageStartScrollY       ; D96E
    STA StageStartScrollX       ; D970
    LDA #$01                    ; D972
    STA StageNumber             ; D974
    JSR LoadStage               ; D976
    LDX #$00                    ; D979
LD97B:
    LDA #$40                    ; D97B
    STA $04                     ; D97D
    LDA #$01                    ; D97F
    STA $05                     ; D981
    TXA                         ; D983
    STA $02                     ; D984
    LDA #$00                    ; D986
    STA $03                     ; D988
    LDA #$02                    ; D98A
    STA $06                     ; D98C
    LDA #$02                    ; D98E
    STA $07                     ; D990
    JSR QueueScreenBlock        ; D992
    INX                         ; D995
    INX                         ; D996
    TXA                         ; D997
    CMP #$20                    ; D998
    BNE LD97B                   ; D99A
    JSR DrawSprites             ; D99C
    LDA NMIFlag                 ; D99F
    AND #$7F                    ; D9A1
    STA NMIFlag                 ; D9A3
    JSR WaitNMI                 ; D9A5
    LDX #$80                    ; D9A8
LD9AA:
    LDA #$40                    ; D9AA
    STA $04                     ; D9AC
    LDA #$01                    ; D9AE
    STA $05                     ; D9B0
    TXA                         ; D9B2
    STA $02                     ; D9B3
    LDA #$03                    ; D9B5
    STA $03                     ; D9B7
    LDA #$02                    ; D9B9
    STA $06                     ; D9BB
    LDA #$02                    ; D9BD
    STA $07                     ; D9BF
    JSR QueueScreenBlock        ; D9C1
    INX                         ; D9C4
    INX                         ; D9C5
    TXA                         ; D9C6
    CMP #$A0                    ; D9C7
    BNE LD9AA                   ; D9C9
    JSR DrawSprites             ; D9CB
    LDA NMIFlag                 ; D9CE
    AND #$7F                    ; D9D0
    STA NMIFlag                 ; D9D2
    JSR WaitNMI                 ; D9D4
    LDA PPUMASK_Shadow          ; D9D7
    ORA #$08                    ; D9D9
    STA PPUMASK_Shadow          ; D9DB
    LDA #$05                    ; D9DD
    STA Addr8000Bank            ; D9DF
    JSR MapRom8000              ; D9E1
    LDA #$00                    ; D9E4
    STA $00                     ; D9E6
    LDA #$00                    ; D9E8
    STA $01                     ; D9EA
    LDA #$0C                    ; D9EC
    STA SpawnSpriteAttr         ; D9EE
    JSR SetSpriteChrBanks       ; D9F0
    LDA #<B17D_82C1             ; D9F3
    STA $04                     ; D9F5
    LDA #>B17D_82C1             ; D9F7
    STA $05                     ; D9F9
    JSR LoadPaletteBlocks       ; D9FB
    LDA #$40                    ; D9FE
    JSR SetStateMajor           ; DA00
    RTS                         ; DA03
StateMajor4:
    LDA LevelRunning            ; DA04
    BNE LDA3F                   ; DA07
    LDA DemoMode                ; DA09
    BEQ StartLevelPlay          ; DA0C
    LDA #$03                    ; DA0E
    STA Level                   ; DA10
StartLevelPlay:
; inside StateMajor4: JSR $A900, $B5B9, $A900, $AA3A (bank 17C), $060C = 1, $04CD = 1, then the frame loop; also the target after a finished level (17C:B5B5) and after HandleAButton's reset ($DAB7)
    JSR SetUpLevelField         ; DA13
    JSR RedrawFieldPieces       ; DA16
    JSR SetUpLevelField         ; DA19
    JSR InitPlayState           ; DA1C
    LDA #$01                    ; DA1F
    STA ResetMarked             ; DA21
    LDA #$01                    ; DA24
    STA SndRequest              ; DA26
    JMP LDA3F                   ; DA29
FinishUndoPlacement:
; tail of UndoLastPlacement inside StateMajor4: JSR $A7A1 with the held piece $0642 kept, pulls $061C/$061D pushed by UndoLastPlacement, then the frame loop
    LDA HeldPiece               ; DA2C
    PHA                         ; DA2F
    JSR RedrawGridSquareFromCell; DA30
    PLA                         ; DA33
    STA HeldPiece               ; DA34
    PLA                         ; DA37
    STA PlacedRangeEnd          ; DA38
    PLA                         ; DA3B
    STA PlacedRangeStart        ; DA3C
LDA3F:
    JSR UpdateFieldScreen       ; DA3F
    LDA DemoMode                ; DA42
    BEQ LDA54                   ; DA45
    LDA PadHeld                 ; DA47
    BEQ LDA4E                   ; DA49
    JMP LDABA                   ; DA4B
LDA4E:
    JSR RunDemoScript           ; DA4E
    JMP LDA57                   ; DA51
LDA54:
    JSR ReadPlayerPad           ; DA54
LDA57:
    JSR DrawSprites             ; DA57
    JSR CheckCursorInField      ; DA5A
    JSR CheckCursorOnResetExit  ; DA5D
    JSR CheckCursorOnPieceBar   ; DA60
    JSR TickTimeCounter         ; DA63
    JSR CheckRoadConnected      ; DA66
    JSR MoveVanAlongRoad        ; DA69
    LDA #$01                    ; DA6C
    STA LevelRunning            ; DA6E
    LDA ExitToTitle             ; DA71
    BEQ LDA80                   ; DA74
    LDA #$00                    ; DA76
    JSR SetStateMajor           ; DA78
    LDA #$00                    ; DA7B
    STA LevelRunning            ; DA7D
LDA80:
    RTS                         ; DA80
StateMajor5:
    RTS                         ; DA81
StateMajor6:
    RTS                         ; DA82
LDA83:
    LDA #$00                    ; DA83
    STA ScoreDigits             ; DA85
    STA ScoreDigits+1           ; DA88
    STA ScoreDigits+2           ; DA8B
    STA ScoreDigits+4           ; DA8E
    STA ScoreDigits+5           ; DA91
    STA TimeDigits              ; DA94
    STA TimeDigits+1            ; DA97
    STA TimeDigits+2            ; DA9A
    STA TimeDigits+3            ; DA9D
    LDA #$05                    ; DAA0
    STA ScoreDigits+3           ; DAA2
    LDA #$00                    ; DAA5
    STA NoFieldRedraw           ; DAA7
    LDA #$01                    ; DAAA
    STA ScoreDrawPending        ; DAAC
    LDA #$00                    ; DAAF
    STA CountsDrawn             ; DAB1
    JSR ResetPlacedRange        ; DAB4
    JMP StartLevelPlay          ; DAB7
LDABA:
    LDA #$01                    ; DABA
    STA ExitToTitle             ; DABC
    LDA #$62                    ; DABF
    STA PlacedRangeEnd          ; DAC1
    LDA #$01                    ; DAC4
    STA PlacedRangeStart        ; DAC6
    JMP LDC63                   ; DAC9
HandleAButton:
; A press (and each demo move): Reset marked ($060C) restarts the level, EXIT marked ($060D) sets $0615 (back to the title), cursor in the field ($060E) places piece $0642 into grid $0700, else picks the marked bar piece whose count $0683+n is not 0 (sound $14)
    LDA ResetMarked             ; DACC
    BNE LDA83                   ; DACF
    LDA ExitMarked              ; DAD1
    BNE LDABA                   ; DAD4
    LDA InField                 ; DAD6
    BEQ LDADE                   ; DAD9
    JMP LDBBB                   ; DADB
LDADE:
    LDA HeldPiece               ; DADE
    CMP #$0B                    ; DAE1
    BEQ LDAE8                   ; DAE3
    JMP LDC63                   ; DAE5
LDAE8:
    LDA PieceSlotFlags          ; DAE8
    BEQ LDAF0                   ; DAEB
    JMP LDB23                   ; DAED
LDAF0:
    LDA PieceSlotFlags+2        ; DAF0
    BEQ LDAF8                   ; DAF3
    JMP LDB38                   ; DAF5
LDAF8:
    LDA PieceSlotFlags+4        ; DAF8
    BEQ LDB00                   ; DAFB
    JMP LDB4D                   ; DAFD
LDB00:
    LDA PieceSlotFlags+6        ; DB00
    BEQ LDB08                   ; DB03
    JMP LDB62                   ; DB05
LDB08:
    LDA PieceSlotFlags+8        ; DB08
    BEQ LDB10                   ; DB0B
    JMP LDB77                   ; DB0D
LDB10:
    LDA PieceSlotFlags+10       ; DB10
    BEQ LDB18                   ; DB13
    JMP LDB8C                   ; DB15
LDB18:
    LDA PieceSlotFlags+12       ; DB18
    BEQ LDB20                   ; DB1B
    JMP LDBA1                   ; DB1D
LDB20:
    JMP LDC63                   ; DB20
LDB23:
    LDA PieceCounts             ; DB23
    BEQ LDB35                   ; DB26
    DEC PieceCounts             ; DB28
    LDA #$00                    ; DB2B
    STA HeldPiece               ; DB2D
    LDA #$14                    ; DB30
    STA SndRequest              ; DB32
LDB35:
    JMP LDBB3                   ; DB35
LDB38:
    LDA PieceCounts+1           ; DB38
    BEQ LDB4A                   ; DB3B
    DEC PieceCounts+1           ; DB3D
    LDA #$01                    ; DB40
    STA HeldPiece               ; DB42
    LDA #$14                    ; DB45
    STA SndRequest              ; DB47
LDB4A:
    JMP LDBB3                   ; DB4A
LDB4D:
; data region $2FDB4D-$2FDB76 (code): bank 17E $DB4D-$DB77: reached from the not-taken side of BEQ $DAFB, not-taken side of BEQ $DB03
    LDA PieceCounts+2           ; DB4D
    BEQ LDB5F                   ; DB50
    DEC PieceCounts+2           ; DB52
    LDA #$02                    ; DB55
    STA HeldPiece               ; DB57
    LDA #$14                    ; DB5A
    STA SndRequest              ; DB5C
LDB5F:
    JMP LDBB3                   ; DB5F
LDB62:
    LDA PieceCounts+3           ; DB62
    BEQ LDB74                   ; DB65
    DEC PieceCounts+3           ; DB67
    LDA #$03                    ; DB6A
    STA HeldPiece               ; DB6C
    LDA #$14                    ; DB6F
    STA SndRequest              ; DB71
LDB74:
    JMP LDBB3                   ; DB74
LDB77:
    LDA PieceCounts+4           ; DB77
    BEQ LDB89                   ; DB7A
    DEC PieceCounts+4           ; DB7C
    LDA #$04                    ; DB7F
    STA HeldPiece               ; DB81
    LDA #$14                    ; DB84
    STA SndRequest              ; DB86
LDB89:
    JMP LDBB3                   ; DB89
LDB8C:
    LDA PieceCounts+5           ; DB8C
    BEQ LDB9E                   ; DB8F
    DEC PieceCounts+5           ; DB91
    LDA #$05                    ; DB94
    STA HeldPiece               ; DB96
    LDA #$14                    ; DB99
    STA SndRequest              ; DB9B
LDB9E:
    JMP LDBB3                   ; DB9E
LDBA1:
    LDA PieceCounts+6           ; DBA1
    BEQ LDBB3                   ; DBA4
    DEC PieceCounts+6           ; DBA6
    LDA #$06                    ; DBA9
    STA HeldPiece               ; DBAB
    LDA #$14                    ; DBAE
    STA SndRequest              ; DBB0
LDBB3:
    LDA #$00                    ; DBB3
    STA CountsDrawn             ; DBB5
    JMP LDC63                   ; DBB8
LDBBB:
    LDA HeldPiece               ; DBBB
    CMP #$07                    ; DBBE
    BCC LDBC5                   ; DBC0
    JMP LDC64                   ; DBC2
LDBC5:
    LDA GridColumn              ; DBC5
    STA SplitUnits              ; DBC8
    LDA GridRow                 ; DBCB
    STA SplitTens               ; DBCE
    LDA GridRow                 ; DBD1
    ASL A                       ; DBD4
    ASL A                       ; DBD5
    ASL A                       ; DBD6
    STA MoveTemp                ; DBD7
    LDA GridRow                 ; DBDA
    ASL A                       ; DBDD
    CLC                         ; DBDE
    ADC MoveTemp                ; DBDF
    STA MoveTemp                ; DBE2
    LDA GridColumn              ; DBE5
    CLC                         ; DBE8
    ADC MoveTemp                ; DBE9
    STA MoveTemp                ; DBEC
    LDA HeldPiece               ; DBEF
    CMP #$06                    ; DBF2
    BNE LDC08                   ; DBF4
    LDX MoveTemp                ; DBF6
    LDA FieldGrid,X             ; DBF9
    BEQ LDC5D                   ; DBFC
    LDA FieldGrid,X             ; DBFE
    CMP #$EF                    ; DC01
    BEQ LDC5D                   ; DC03
    JMP LDC10                   ; DC05
LDC08:
    LDX MoveTemp                ; DC08
    LDA FieldGrid,X             ; DC0B
    BNE LDC5D                   ; DC0E
LDC10:
    JSR PushPlacementUndo       ; DC10
    LDX HeldPiece               ; DC13
    LDA B17C_A06B,X             ; DC16
    LDX MoveTemp                ; DC19
    STA FieldGrid,X             ; DC1C
    LDA #$15                    ; DC1F
    STA SndRequest              ; DC21
    JSR Subtract100FromScore    ; DC24
    LDA #$01                    ; DC27
    STA ScoreDrawPending        ; DC29
    LDA #$00                    ; DC2C
    STA CountsDrawn             ; DC2E
    LDA #$01                    ; DC31
    STA PlacePending            ; DC33
    JSR GetGridIndex            ; DC36
    LDA GridIndex               ; DC39
    CMP PlacedRangeStart        ; DC3C
    BCS LDC47                   ; DC3F
    LDA GridIndex               ; DC41
    STA PlacedRangeStart        ; DC44
LDC47:
    LDA GridIndex               ; DC47
    CMP PlacedRangeEnd          ; DC4A
    BCC LDC63                   ; DC4D
    LDA GridIndex               ; DC4F
    STA PlacedRangeEnd          ; DC52
    LDA #$01                    ; DC55
    STA KeepPlacedRange         ; DC57
    JMP LDC63                   ; DC5A
LDC5D:
    LDA #$12                    ; DC5D
    STA SndRequest              ; DC5F
    NOP                         ; DC62
LDC63:
    RTS                         ; DC63
LDC64:
    JSR UndoLastPlacement       ; DC64
    RTS                         ; DC67
UndoLastPlacement:
; A in the field with no piece held: saves $061C/$061D, pops the last placement (17C:A899: count back, old square restored), then jumps into StateMajor4's update at LDA2C
    LDA DummyRead               ; DC68
    LDA PlacedRangeStart        ; DC6B
    PHA                         ; DC6E
    LDA PlacedRangeEnd          ; DC6F
    PHA                         ; DC72
    JSR PopPlacementUndo        ; DC73
    LDA #$00                    ; DC76
    STA CountsDrawn             ; DC78
    JSR BiosKeyFun              ; DC7B
    JMP FinishUndoPlacement     ; DC7E
    RTS                         ; DC81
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
