; Road Works -- bank $17E, file $2FC000-$2FDFFF, CPU $C000-$DFFF
; code 1606 bytes, CPU data 318, graphics 0, untouched 6454
.segment "BANK_17E"

    .incbin "baserom.bin", $2FC000, $0401   ; 0% read by CPU
LC401:
    .byte $05
LC402:
    .byte $C4,$91,$C4,$00,$02,$10,$0F,$00,$02,$00,$00,$00,$00,$11,$C4,$0E
    .byte $00,$04,$00,$14,$00,$24,$00,$14,$00,$0E,$00,$17,$00,$38,$00,$0E
    .byte $00,$04,$00,$14,$00,$24,$00,$0E,$00,$2D,$00,$00,$00,$10,$00,$34
    .byte $00,$37,$00,$38,$00,$20,$00,$14,$00,$0E,$00,$00,$00,$20,$00,$34
    .byte $00,$29,$00,$16,$00,$20,$00,$20,$00,$19,$00,$29,$00,$17,$00,$2D
    .byte $00,$00,$00,$10,$00,$17,$00,$14,$00,$0E,$00,$16,$00,$27,$00,$27
    .byte $00,$38,$00,$06,$00,$08,$00,$27,$00,$38,$00,$08,$00,$08,$00,$27
    .byte $00,$38,$00,$02,$00,$22,$00,$14,$00,$0E,$00,$16,$00,$20,$00,$08
    .byte $00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$00
    .byte $02,$10,$0F,$04,$06,$00,$00,$01,$00,$9D,$C4,$29,$00,$0E,$00,$0C
    .byte $00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$27,$00,$18,$00,$3B
    .byte $00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$1A,$00,$00,$00,$20
    .byte $00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$21,$00,$16,$00,$02
    .byte $00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LoadStage:
    LDA #$00                    ; C51D
    STA $87                     ; C51F
    LDA PPUCTRL_Shadow          ; C521
    AND #$7F                    ; C523
    STA PPUCTRL                 ; C525
    LDA PPUMASK_Shadow          ; C528
    AND #$F7                    ; C52A
    AND #$EF                    ; C52C
    STA PPUMASK                 ; C52E
    JSR LE3CE                   ; C531
    JSR WaitVBlankStart         ; C534
    JSR UploadPalette           ; C537
    LDA Reg4106_Shadow          ; C53A
    STA VT_4106                 ; C53C
    LDA $52                     ; C53F
    ASL A                       ; C541
    TAY                         ; C542
    LDA LC401,Y                 ; C543
    STA $04                     ; C546
    LDA LC402,Y                 ; C548
    STA $05                     ; C54B
    BCC LC559                   ; C54D
    .byte $B9,$01,$C5,$85,$04,$B9,$02,$C5,$85,$05
LC559:
    LDY #$00                    ; C559
    LDA ($04),Y                 ; C55B
    STA $4A                     ; C55D
    INY                         ; C55F
    LDA ($04),Y                 ; C560
    STA $4B                     ; C562
    INY                         ; C564
    LDA ($04),Y                 ; C565
    STA $57                     ; C567
    INY                         ; C569
    LDA ($04),Y                 ; C56A
    STA $56                     ; C56C
    INY                         ; C56E
    LDA ($04),Y                 ; C56F
    STA $4C                     ; C571
    INY                         ; C573
    LDA ($04),Y                 ; C574
    STA $4D                     ; C576
    INY                         ; C578
    LDA ($04),Y                 ; C579
    STA $53                     ; C57B
    INY                         ; C57D
    LDA ($04),Y                 ; C57E
    STA $54                     ; C580
    INY                         ; C582
    LDA ($04),Y                 ; C583
    STA $4E                     ; C585
    INY                         ; C587
    LDA ($04),Y                 ; C588
    STA $4F                     ; C58A
    INY                         ; C58C
    LDA ($04),Y                 ; C58D
    STA $50                     ; C58F
    INY                         ; C591
    LDA ($04),Y                 ; C592
    STA $51                     ; C594
    LDA Reg2010_Shadow          ; C596
    AND #$6D                    ; C598
    ORA #$04                    ; C59A
    ORA $4B                     ; C59C
    STA Reg2010_Shadow          ; C59E
    STA VT_GFXCTRL1             ; C5A0
    LDA Reg2010_Shadow          ; C5A3
    AND #$10                    ; C5A5
    BEQ LC5BF                   ; C5A7
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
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
    ADC $4C                     ; C5CF
    STA $4C                     ; C5D1
    LDA LaunchChrBase           ; C5D3
    CLC                         ; C5D5
    ADC #$00                    ; C5D6
    ASL A                       ; C5D8
    ASL A                       ; C5D9
    ASL A                       ; C5DA
    ASL A                       ; C5DB
    CLC                         ; C5DC
    ADC $4D                     ; C5DD
    STA $4D                     ; C5DF
LC5E1:
    LDA $4C                     ; C5E1
    STA ChrBank0000             ; C5E3
    LDA $4D                     ; C5E5
    STA ChrBank0800             ; C5E7
    JSR WriteChrBanks           ; C5E9
    LDA Reg2018_Shadow          ; C5EC
    AND #$F7                    ; C5EE
    ORA $53                     ; C5F0
    STA Reg2018_Shadow          ; C5F2
    STA VT_CHR_VA18             ; C5F4
    JSR DrawStageNametables     ; C5F7
    LDA $50                     ; C5FA
    STA $04                     ; C5FC
    LDA $51                     ; C5FE
    STA $05                     ; C600
    LDY #$00                    ; C602
    LDX #$00                    ; C604
LC606:
    LDA ($04),Y                 ; C606
    STA $0500,X                 ; C608
    INY                         ; C60B
    LDA ($04),Y                 ; C60C
    STA $0580,X                 ; C60E
    INY                         ; C611
    INX                         ; C612
    CPX #$10                    ; C613
    BNE LC606                   ; C615
    LDX #$00                    ; C617
LC619:
    LDA ($04),Y                 ; C619
    STA $0520,X                 ; C61B
    INY                         ; C61E
    LDA ($04),Y                 ; C61F
    STA $05A0,X                 ; C621
    INY                         ; C624
    INX                         ; C625
    CPX #$10                    ; C626
    BNE LC619                   ; C628
    LDX #$00                    ; C62A
LC62C:
    LDA ($04),Y                 ; C62C
    STA $0540,X                 ; C62E
    INY                         ; C631
    LDA ($04),Y                 ; C632
    STA $05C0,X                 ; C634
    INY                         ; C637
    INX                         ; C638
    CPX #$10                    ; C639
    BNE LC62C                   ; C63B
    LDX #$00                    ; C63D
LC63F:
    LDA ($04),Y                 ; C63F
    STA $0560,X                 ; C641
    INY                         ; C644
    LDA ($04),Y                 ; C645
    STA $05E0,X                 ; C647
    INY                         ; C64A
    INX                         ; C64B
    CPX #$10                    ; C64C
    BNE LC63F                   ; C64E
    LDA $0500                   ; C650
    STA $0508                   ; C653
    STA $0510                   ; C656
    STA $0518                   ; C659
    LDA $55                     ; C65C
    AND #$03                    ; C65E
    STA $0F                     ; C660
    LDA PPUCTRL_Shadow          ; C662
    AND #$FC                    ; C664
    ORA $0F                     ; C666
    STA PPUCTRL_Shadow          ; C668
    LDA $58                     ; C66A
    AND #$0F                    ; C66C
    ASL A                       ; C66E
    ASL A                       ; C66F
    ASL A                       ; C670
    ASL A                       ; C671
    STA ScrollY                 ; C672
    LDA $59                     ; C674
    AND #$0F                    ; C676
    ASL A                       ; C678
    ASL A                       ; C679
    ASL A                       ; C67A
    ASL A                       ; C67B
    STA ScrollX                 ; C67C
    LDA $58                     ; C67E
    AND #$10                    ; C680
    LSR A                       ; C682
    LSR A                       ; C683
    LSR A                       ; C684
    STA $0F                     ; C685
    LDA $59                     ; C687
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
    LDA $4A                     ; C6C0
    AND #$03                    ; C6C2
    JSR JumpTableA              ; C6C4
    .word DrawNametablesLayout0 ; C6C7
    .word DrawNametablesLayout1 ; C6C9
    .word DrawNametablesLayout2 ; C6CB
    .word DrawNametablesLayout3 ; C6CD
DrawNametablesLayout0:
    LDA #$00                    ; C6CF
    STA $17                     ; C6D1
    LDA #$00                    ; C6D3
    STA $00                     ; C6D5
    LDA #$20                    ; C6D7
    STA $01                     ; C6D9
    JSR DrawNametable           ; C6DB
    RTS                         ; C6DE
DrawNametablesLayout1:
    LDA #$00                    ; C6DF
    STA $17                     ; C6E1
    LDA #$00                    ; C6E3
    STA $00                     ; C6E5
    LDA #$20                    ; C6E7
    STA $01                     ; C6E9
    JSR DrawNametable           ; C6EB
    LDA #$01                    ; C6EE
    STA $17                     ; C6F0
    LDA #$00                    ; C6F2
    STA $00                     ; C6F4
    LDA #$2C                    ; C6F6
    STA $01                     ; C6F8
    JSR DrawNametable           ; C6FA
    RTS                         ; C6FD
DrawNametablesLayout2:
    LDA #$00                    ; C6FE
    STA $17                     ; C700
    LDA #$00                    ; C702
    STA $00                     ; C704
    LDA #$20                    ; C706
    STA $01                     ; C708
    JSR DrawNametable           ; C70A
    LDA #$01                    ; C70D
    STA $17                     ; C70F
    LDA #$00                    ; C711
    STA $00                     ; C713
    LDA #$2C                    ; C715
    STA $01                     ; C717
    JSR DrawNametable           ; C719
    RTS                         ; C71C
DrawNametablesLayout3:
    LDA #$00                    ; C71D
    STA $17                     ; C71F
    LDA #$00                    ; C721
    STA $00                     ; C723
    LDA #$20                    ; C725
    STA $01                     ; C727
    JSR DrawNametable           ; C729
    LDA #$01                    ; C72C
    STA $17                     ; C72E
    LDA #$00                    ; C730
    STA $00                     ; C732
    LDA #$24                    ; C734
    STA $01                     ; C736
    JSR DrawNametable           ; C738
    LDA #$02                    ; C73B
    STA $17                     ; C73D
    LDA #$00                    ; C73F
    STA $00                     ; C741
    LDA #$28                    ; C743
    STA $01                     ; C745
    JSR DrawNametable           ; C747
    LDA #$03                    ; C74A
    STA $17                     ; C74C
    LDA #$00                    ; C74E
    STA $00                     ; C750
    LDA #$2C                    ; C752
    STA $01                     ; C754
    JSR DrawNametable           ; C756
    RTS                         ; C759
DrawNametable:
    LDA $4E                     ; C75A
    CLC                         ; C75C
    ADC $17                     ; C75D
    STA $06                     ; C75F
    LDA $4F                     ; C761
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
    LDA $4E                     ; C78C
    CLC                         ; C78E
    ADC $17                     ; C78F
    STA $07                     ; C791
    LDA $4F                     ; C793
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
    STA $0140,X                 ; C804
    INX                         ; C807
    INY                         ; C808
    CPY #$40                    ; C809
    BNE LC802                   ; C80B
    RTS                         ; C80D
LC80E:
    TYA                         ; C80E
    PHA                         ; C80F
    TXA                         ; C810
    PHA                         ; C811
    LDA $4E                     ; C812
    LSR A                       ; C814
    LSR A                       ; C815
    LSR A                       ; C816
    CLC                         ; C817
    ADC #$03                    ; C818
    STA Addr8000Bank            ; C81A
    JSR MapRom8000              ; C81C
    LDA $4E                     ; C81F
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
    .incbin "baserom.bin", $2FC888, $06FF   ; 0% read by CPU
LCF87:
    LDA $87                     ; CF87
    CMP #$00                    ; CF89
    BEQ LCFE9                   ; CF8B
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$8A,$E1,$20
    .byte $92,$D3,$20,$0C,$D2,$20,$A7,$D2,$20,$EA,$CF,$20,$45,$D1,$20,$84
    .byte $D1,$20,$A6,$D1,$20,$EA,$D1,$20,$76,$D0,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LCFE9:
    RTS                         ; CFE9
    .incbin "baserom.bin", $2FCFEA, $0903   ; 0% read by CPU
LD8ED:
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
    STA $04CD                   ; D924
    RTS                         ; D927
StateMajor1:
    LDA #$20                    ; D928
    JSR SetStateMajor           ; D92A
    RTS                         ; D92D
StateMajor2:
    LDA #$00                    ; D92E
    STA $04CD                   ; D930
    LDA #$04                    ; D933
    STA AddrA000Bank            ; D935
    JSR MapRomA000              ; D937
    LDA $1000                   ; D93A
    JSR $A423                   ; D93D
    LDA #$00                    ; D940
    STA $55                     ; D942
    LDA #$00                    ; D944
    STA $58                     ; D946
    STA $59                     ; D948
    LDA #$00                    ; D94A
    STA $52                     ; D94C
    JSR LoadStage               ; D94E
LD951:
    JSR $BD26                   ; D951
    LDA $0626                   ; D954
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
    STA $55                     ; D96A
    LDA #$00                    ; D96C
    STA $58                     ; D96E
    STA $59                     ; D970
    LDA #$01                    ; D972
    STA $52                     ; D974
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
    JSR LC80E                   ; D992
    INX                         ; D995
    INX                         ; D996
    TXA                         ; D997
    CMP #$20                    ; D998
    BNE LD97B                   ; D99A
    JSR $B158                   ; D99C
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
    JSR LC80E                   ; D9C1
    INX                         ; D9C4
    INX                         ; D9C5
    TXA                         ; D9C6
    CMP #$A0                    ; D9C7
    BNE LD9AA                   ; D9C9
    JSR $B158                   ; D9CB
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
    STA $B2                     ; D9EE
    JSR SetSpriteChrBanks       ; D9F0
    LDA #$C1                    ; D9F3
    STA $04                     ; D9F5
    LDA #$82                    ; D9F7
    STA $05                     ; D9F9
    JSR LoadPaletteBlocks       ; D9FB
    LDA #$40                    ; D9FE
    JSR SetStateMajor           ; DA00
    RTS                         ; DA03
StateMajor4:
    LDA $0637                   ; DA04
    BNE LDA3F                   ; DA07
    LDA $0626                   ; DA09
    BEQ LDA13                   ; DA0C
    LDA #$03                    ; DA0E
    STA $06B5                   ; DA10
LDA13:
    JSR $A900                   ; DA13
    JSR $B5B9                   ; DA16
    JSR $A900                   ; DA19
    JSR $AA3A                   ; DA1C
    LDA #$01                    ; DA1F
    STA $060C                   ; DA21
    LDA #$01                    ; DA24
    STA $04CD                   ; DA26
    JMP LDA3F                   ; DA29
LDA2C:
    LDA $0642                   ; DA2C
    PHA                         ; DA2F
    JSR $A7A1                   ; DA30
    PLA                         ; DA33
    STA $0642                   ; DA34
    PLA                         ; DA37
    STA $061C                   ; DA38
    PLA                         ; DA3B
    STA $061D                   ; DA3C
LDA3F:
    JSR $B1D9                   ; DA3F
    LDA $0626                   ; DA42
    BEQ LDA54                   ; DA45
    LDA PadHeld                 ; DA47
    BEQ LDA4E                   ; DA49
    JMP LDABA                   ; DA4B
LDA4E:
    JSR $B9E7                   ; DA4E
    JMP LDA57                   ; DA51
LDA54:
    JSR $AED6                   ; DA54
LDA57:
    JSR $B158                   ; DA57
    JSR $AE83                   ; DA5A
    JSR $B2E5                   ; DA5D
    JSR $AC88                   ; DA60
    JSR $AC55                   ; DA63
    JSR $B34C                   ; DA66
    JSR $B474                   ; DA69
    LDA #$01                    ; DA6C
    STA $0637                   ; DA6E
    LDA $0615                   ; DA71
    BEQ LDA80                   ; DA74
    LDA #$00                    ; DA76
    JSR SetStateMajor           ; DA78
    LDA #$00                    ; DA7B
    STA $0637                   ; DA7D
LDA80:
    RTS                         ; DA80
StateMajor5:
    RTS                         ; DA81
StateMajor6:
    RTS                         ; DA82
LDA83:
    LDA #$00                    ; DA83
    STA $06A1                   ; DA85
    STA $06A2                   ; DA88
    STA $06A3                   ; DA8B
    STA $06A5                   ; DA8E
    STA $06A6                   ; DA91
    STA $06B9                   ; DA94
    STA $06BA                   ; DA97
    STA $06BB                   ; DA9A
    STA $06BC                   ; DA9D
    LDA #$05                    ; DAA0
    STA $06A4                   ; DAA2
    LDA #$00                    ; DAA5
    STA $0617                   ; DAA7
    LDA #$01                    ; DAAA
    STA $061A                   ; DAAC
    LDA #$00                    ; DAAF
    STA $061B                   ; DAB1
    JSR $A9A6                   ; DAB4
    JMP LDA13                   ; DAB7
LDABA:
    LDA #$01                    ; DABA
    STA $0615                   ; DABC
    LDA #$62                    ; DABF
    STA $061C                   ; DAC1
    LDA #$01                    ; DAC4
    STA $061D                   ; DAC6
    JMP LDC63                   ; DAC9
LDACC:
    LDA $060C                   ; DACC
    BNE LDA83                   ; DACF
    LDA $060D                   ; DAD1
    BNE LDABA                   ; DAD4
    LDA $060E                   ; DAD6
    BEQ LDADE                   ; DAD9
    JMP LDBBB                   ; DADB
LDADE:
    LDA $0642                   ; DADE
    CMP #$0B                    ; DAE1
    BEQ LDAE8                   ; DAE3
    .byte $4C,$63,$DC
LDAE8:
    LDA $0673                   ; DAE8
    BEQ LDAF0                   ; DAEB
    JMP LDB23                   ; DAED
LDAF0:
    LDA $0675                   ; DAF0
    BEQ LDAF8                   ; DAF3
    JMP LDB38                   ; DAF5
LDAF8:
    LDA $0677                   ; DAF8
    BEQ LDB00                   ; DAFB
    .byte $4C,$4D,$DB
LDB00:
    LDA $0679                   ; DB00
    BEQ LDB08                   ; DB03
    .byte $4C,$62,$DB
LDB08:
    LDA $067B                   ; DB08
    BEQ LDB10                   ; DB0B
    .byte $4C,$77,$DB
LDB10:
    LDA $067D                   ; DB10
    BEQ LDB18                   ; DB13
    .byte $4C,$8C,$DB
LDB18:
    LDA $067F                   ; DB18
    BEQ LDB20                   ; DB1B
    .byte $4C,$A1,$DB
LDB20:
    JMP LDC63                   ; DB20
LDB23:
    LDA $0683                   ; DB23
    BEQ LDB35                   ; DB26
    DEC $0683                   ; DB28
    LDA #$00                    ; DB2B
    STA $0642                   ; DB2D
    LDA #$14                    ; DB30
    STA $04CD                   ; DB32
LDB35:
    JMP LDBB3                   ; DB35
LDB38:
    LDA $0684                   ; DB38
    BEQ LDB4A                   ; DB3B
    DEC $0684                   ; DB3D
    LDA #$01                    ; DB40
    STA $0642                   ; DB42
    LDA #$14                    ; DB45
    STA $04CD                   ; DB47
LDB4A:
    JMP LDBB3                   ; DB4A
    .byte $AD,$85,$06,$F0,$0D,$CE,$85,$06,$A9,$02,$8D,$42,$06,$A9,$14,$8D
    .byte $CD,$04,$4C,$B3,$DB,$AD,$86,$06,$F0,$0D,$CE,$86,$06,$A9,$03,$8D
    .byte $42,$06,$A9,$14,$8D,$CD,$04,$4C,$B3,$DB,$AD,$87,$06,$F0,$0D,$CE
    .byte $87,$06,$A9,$04,$8D,$42,$06,$A9,$14,$8D,$CD,$04,$4C,$B3,$DB,$AD
    .byte $88,$06,$F0,$0D,$CE,$88,$06,$A9,$05,$8D,$42,$06,$A9,$14,$8D,$CD
    .byte $04,$4C,$B3,$DB,$AD,$89,$06,$F0,$0D,$CE,$89,$06,$A9,$06,$8D,$42
    .byte $06,$A9,$14,$8D,$CD,$04
LDBB3:
    LDA #$00                    ; DBB3
    STA $061B                   ; DBB5
    JMP LDC63                   ; DBB8
LDBBB:
    LDA $0642                   ; DBBB
    CMP #$07                    ; DBBE
    BCC LDBC5                   ; DBC0
    JMP LDC64                   ; DBC2
LDBC5:
    LDA $060F                   ; DBC5
    STA $0767                   ; DBC8
    LDA $0610                   ; DBCB
    STA $0768                   ; DBCE
    LDA $0610                   ; DBD1
    ASL A                       ; DBD4
    ASL A                       ; DBD5
    ASL A                       ; DBD6
    STA $0601                   ; DBD7
    LDA $0610                   ; DBDA
    ASL A                       ; DBDD
    CLC                         ; DBDE
    ADC $0601                   ; DBDF
    STA $0601                   ; DBE2
    LDA $060F                   ; DBE5
    CLC                         ; DBE8
    ADC $0601                   ; DBE9
    STA $0601                   ; DBEC
    LDA $0642                   ; DBEF
    CMP #$06                    ; DBF2
    BNE LDC08                   ; DBF4
    .byte $AE,$01,$06,$BD,$00,$07,$F0,$5F,$BD,$00,$07,$C9,$EF,$F0,$58,$4C
    .byte $10,$DC
LDC08:
    LDX $0601                   ; DC08
    LDA $0700,X                 ; DC0B
    BNE LDC5D                   ; DC0E
    JSR $A877                   ; DC10
    LDX $0642                   ; DC13
    LDA $A06B,X                 ; DC16
    LDX $0601                   ; DC19
    STA $0700,X                 ; DC1C
    LDA #$15                    ; DC1F
    STA $04CD                   ; DC21
    JSR $A178                   ; DC24
    LDA #$01                    ; DC27
    STA $061A                   ; DC29
    LDA #$00                    ; DC2C
    STA $061B                   ; DC2E
    LDA #$01                    ; DC31
    STA $0612                   ; DC33
    JSR $A987                   ; DC36
    LDA $061E                   ; DC39
    CMP $061D                   ; DC3C
    BCS LDC47                   ; DC3F
    LDA $061E                   ; DC41
    STA $061D                   ; DC44
LDC47:
    LDA $061E                   ; DC47
    CMP $061C                   ; DC4A
    BCC LDC63                   ; DC4D
    LDA $061E                   ; DC4F
    STA $061C                   ; DC52
    LDA #$01                    ; DC55
    STA $061F                   ; DC57
    JMP LDC63                   ; DC5A
LDC5D:
    LDA #$12                    ; DC5D
    STA $04CD                   ; DC5F
    NOP                         ; DC62
LDC63:
    RTS                         ; DC63
LDC64:
    JSR LDC68                   ; DC64
    RTS                         ; DC67
LDC68:
    LDA $1000                   ; DC68
    LDA $061D                   ; DC6B
    PHA                         ; DC6E
    LDA $061C                   ; DC6F
    PHA                         ; DC72
    JSR $A899                   ; DC73
    LDA #$00                    ; DC76
    STA $061B                   ; DC78
    JSR BiosKeyFun              ; DC7B
    JMP LDA2C                   ; DC7E
    .byte $60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
