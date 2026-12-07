; Sea Destroyer -- bank $1D6, file $3AC000-$3ADFFF, CPU $C000-$DFFF
; code 1505 bytes, CPU data 168, graphics 0, untouched 6763
.segment "BANK_1D6"

    .incbin "baserom.bin", $3AC000, $0401   ; never accessed in recorded play
LC401:
    .byte $03
LC402:
    .byte $C4,$00,$12,$10,$0F,$00,$FF,$08,$00,$00,$00,$0F,$C4,$21,$00,$11
    .byte $00,$03,$00,$0E,$00,$21,$00,$21,$00,$21,$00,$21,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$2C,$00,$1C
    .byte $00,$0C,$00,$0A,$00,$21,$00,$21,$00,$21,$00,$21,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$12,$00,$31
    .byte $00,$01,$00,$09,$00,$21,$00,$21,$00,$21,$00,$21,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$34,$00,$20
    .byte $00,$24,$00,$0E,$00,$21,$00,$21,$00,$21,$00,$21,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$A9,$00,$85
    .byte $7E,$A9,$00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9
    .byte $02,$85,$7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29
    .byte $04,$F0,$04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85
    .byte $7E,$60
RunStateMachine:
    JSR RandomNext              ; C4C4
    LDA PadHeld                 ; C4C7
    BEQ LC4CE                   ; C4C9
    JSR RandomNext              ; C4CB
LC4CE:
    LDA StateMajor              ; C4CE
    LSR A                       ; C4D0
    LSR A                       ; C4D1
    LSR A                       ; C4D2
    LSR A                       ; C4D3
    JSR JumpTableA              ; C4D4
    .word StateMajor0           ; C4D7
    .word StateMajor1           ; C4D9
    .word StateMajor2           ; C4DB
    .word StateMajor3           ; C4DD
    .word StateMajor4           ; C4DF
    .word StateMajor5           ; C4E1
    .word StateMajor6           ; C4E3
StateMajor0:
    LDA #$A0                    ; C4E5
    STA PPUCTRL_Shadow          ; C4E7
    LDA PPUMASK_Shadow          ; C4E9
    ORA #$1E                    ; C4EB
    STA PPUMASK_Shadow          ; C4ED
    LDA #$40                    ; C4EF
    STA Reg2010_Shadow          ; C4F1
    JSR LECD4                   ; C4F3
    LDA #$10                    ; C4F6
    JSR SetStateMajor           ; C4F8
    LDA #$FE                    ; C4FB
    STA $0EDF                   ; C4FD
    RTS                         ; C500
StateMajor1:
    LDA #$20                    ; C501
    JSR SetStateMajor           ; C503
    RTS                         ; C506
StateMajor2:
    LDA #$40                    ; C507
    JSR SetStateMajor           ; C509
    RTS                         ; C50C
StateMajor3:
    LDA StateMajor              ; C50D
    AND #$0F                    ; C50F
    JSR JumpTableA              ; C511
    .word State30               ; C514
    .word State31               ; C516
State30:
    LDA #$A0                    ; C518
    STA PPUCTRL_Shadow          ; C51A
    LDA #$00                    ; C51C
    STA $55                     ; C51E
    LDA #$00                    ; C520
    STA $58                     ; C522
    STA $59                     ; C524
    STA $52                     ; C526
    JSR LoadStage               ; C528
    LDA #$00                    ; C52B
    STA $00                     ; C52D
    LDA #$26                    ; C52F
    STA $02                     ; C531
    LDA #$05                    ; C533
    STA $03                     ; C535
    LDA #$00                    ; C537
    SEC                         ; C539
    SBC #$26                    ; C53A
    STA $06                     ; C53C
    LDA #$20                    ; C53E
    SBC #$05                    ; C540
    STA $07                     ; C542
    JSR FillMemory              ; C544
    LDA #$31                    ; C547
    JSR SetStateMajor           ; C549
    LDA #$00                    ; C54C
    STA $0500                   ; C54E
    STA $0E02                   ; C551
    LDA #$00                    ; C554
    STA $0E03                   ; C556
    LDA #$00                    ; C559
    STA $0E04                   ; C55B
    LDA #$00                    ; C55E
    STA $0E05                   ; C560
    LDA #$8A                    ; C563
    STA $0E06                   ; C565
    LDA #$00                    ; C568
    STA $0E07                   ; C56A
    LDA #$30                    ; C56D
    STA $0E08                   ; C56F
    LDA #$00                    ; C572
    STA $0E09                   ; C574
    LDA #$00                    ; C577
    STA $0E0A                   ; C579
    LDA #$00                    ; C57C
    STA $0E0B                   ; C57E
    LDA #$FF                    ; C581
    STA $0E0C                   ; C583
    LDA #$00                    ; C586
    STA $0E0D                   ; C588
    LDA #$02                    ; C58B
    STA $0E0E                   ; C58D
    LDA #$00                    ; C590
    STA $0E0F                   ; C592
    LDA #$22                    ; C595
    STA $0E10                   ; C597
    LDA #$00                    ; C59A
    STA $0E11                   ; C59C
    LDA #$02                    ; C59F
    STA $04                     ; C5A1
    LDA #$0E                    ; C5A3
    STA $05                     ; C5A5
    JSR LEE17                   ; C5A7
    JSR LED1D                   ; C5AA
    LDA #$04                    ; C5AD
    STA $0EDF                   ; C5AF
    RTS                         ; C5B2
State31:
    RTS                         ; C5B3
StateMajor4:
    LDA #$08                    ; C5B4
    STA AddrA000Bank            ; C5B6
    JSR MapRomA000              ; C5B8
    JSR $A8BD                   ; C5BB
    RTS                         ; C5BE
StateMajor5:
    RTS                         ; C5BF
StateMajor6:
    RTS                         ; C5C0
LoadStage:
    LDA #$00                    ; C5C1
    STA $87                     ; C5C3
    LDA PPUCTRL_Shadow          ; C5C5
    AND #$7F                    ; C5C7
    STA PPUCTRL                 ; C5C9
    LDA PPUMASK_Shadow          ; C5CC
    AND #$F7                    ; C5CE
    AND #$EF                    ; C5D0
    STA PPUMASK                 ; C5D2
    JSR ClearPaletteBuffer      ; C5D5
    JSR WaitVBlankStart         ; C5D8
    JSR LE0B1                   ; C5DB
    LDA Reg4106_Shadow          ; C5DE
    STA VT_4106                 ; C5E0
    LDA $52                     ; C5E3
    ASL A                       ; C5E5
    TAY                         ; C5E6
    LDA LC401,Y                 ; C5E7
    STA $04                     ; C5EA
    LDA LC402,Y                 ; C5EC
    STA $05                     ; C5EF
    BCC LC5FD                   ; C5F1
    .byte $B9,$01,$C5,$85,$04,$B9,$02,$C5,$85,$05
LC5FD:
    LDY #$00                    ; C5FD
    LDA ($04),Y                 ; C5FF
    STA $4A                     ; C601
    INY                         ; C603
    LDA ($04),Y                 ; C604
    STA $4B                     ; C606
    INY                         ; C608
    LDA ($04),Y                 ; C609
    STA $57                     ; C60B
    INY                         ; C60D
    LDA ($04),Y                 ; C60E
    STA $56                     ; C610
    INY                         ; C612
    LDA ($04),Y                 ; C613
    STA $4C                     ; C615
    INY                         ; C617
    LDA ($04),Y                 ; C618
    STA $4D                     ; C61A
    INY                         ; C61C
    LDA ($04),Y                 ; C61D
    STA $53                     ; C61F
    INY                         ; C621
    LDA ($04),Y                 ; C622
    STA $54                     ; C624
    INY                         ; C626
    LDA ($04),Y                 ; C627
    STA $4E                     ; C629
    INY                         ; C62B
    LDA ($04),Y                 ; C62C
    STA $4F                     ; C62E
    INY                         ; C630
    LDA ($04),Y                 ; C631
    STA $50                     ; C633
    INY                         ; C635
    LDA ($04),Y                 ; C636
    STA $51                     ; C638
    LDA Reg2010_Shadow          ; C63A
    AND #$6D                    ; C63C
    ORA #$04                    ; C63E
    ORA $4B                     ; C640
    STA Reg2010_Shadow          ; C642
    STA VT_GFXCTRL1             ; C644
    LDA Reg2010_Shadow          ; C647
    AND #$10                    ; C649
    BEQ LC663                   ; C64B
    LDA LaunchChrBase           ; C64D
    CLC                         ; C64F
    ADC #$00                    ; C650
    ASL A                       ; C652
    CLC                         ; C653
    ADC $4C                     ; C654
    STA $4C                     ; C656
    LDA LaunchChrBase           ; C658
    CLC                         ; C65A
    ADC #$00                    ; C65B
    ASL A                       ; C65D
    CLC                         ; C65E
    ADC $4D                     ; C65F
    STA $4D                     ; C661
LC663:
    LDA Reg2010_Shadow          ; C663
    AND #$10                    ; C665
    BNE LC685                   ; C667
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
LC685:
    LDA $4C                     ; C685
    STA ChrBank0000             ; C687
    LDA $4D                     ; C689
    STA ChrBank0800             ; C68B
    JSR WriteChrBanks           ; C68D
    LDA Reg2018_Shadow          ; C690
    AND #$F7                    ; C692
    ORA $53                     ; C694
    STA Reg2018_Shadow          ; C696
    STA VT_CHR_VA18             ; C698
    JSR DrawStageNametables     ; C69B
    LDA $50                     ; C69E
    STA $04                     ; C6A0
    LDA $51                     ; C6A2
    STA $05                     ; C6A4
    LDY #$00                    ; C6A6
    LDX #$00                    ; C6A8
LC6AA:
    LDA ($04),Y                 ; C6AA
    STA PaletteBuffer,X         ; C6AC
    INY                         ; C6AF
    LDA ($04),Y                 ; C6B0
    STA $0480,X                 ; C6B2
    INY                         ; C6B5
    INX                         ; C6B6
    CPX #$10                    ; C6B7
    BNE LC6AA                   ; C6B9
    LDX #$00                    ; C6BB
LC6BD:
    LDA ($04),Y                 ; C6BD
    STA $0420,X                 ; C6BF
    INY                         ; C6C2
    LDA ($04),Y                 ; C6C3
    STA $04A0,X                 ; C6C5
    INY                         ; C6C8
    INX                         ; C6C9
    CPX #$10                    ; C6CA
    BNE LC6BD                   ; C6CC
    LDX #$00                    ; C6CE
LC6D0:
    LDA ($04),Y                 ; C6D0
    STA $0440,X                 ; C6D2
    INY                         ; C6D5
    LDA ($04),Y                 ; C6D6
    STA $04C0,X                 ; C6D8
    INY                         ; C6DB
    INX                         ; C6DC
    CPX #$10                    ; C6DD
    BNE LC6D0                   ; C6DF
    LDX #$00                    ; C6E1
LC6E3:
    LDA ($04),Y                 ; C6E3
    STA $0460,X                 ; C6E5
    INY                         ; C6E8
    LDA ($04),Y                 ; C6E9
    STA $04E0,X                 ; C6EB
    INY                         ; C6EE
    INX                         ; C6EF
    CPX #$10                    ; C6F0
    BNE LC6E3                   ; C6F2
    LDA PaletteBuffer           ; C6F4
    STA $0408                   ; C6F7
    STA $0410                   ; C6FA
    STA $0418                   ; C6FD
    LDA $55                     ; C700
    AND #$03                    ; C702
    STA $0F                     ; C704
    LDA PPUCTRL_Shadow          ; C706
    AND #$FC                    ; C708
    ORA $0F                     ; C70A
    STA PPUCTRL_Shadow          ; C70C
    LDA $58                     ; C70E
    AND #$0F                    ; C710
    ASL A                       ; C712
    ASL A                       ; C713
    ASL A                       ; C714
    ASL A                       ; C715
    STA ScrollY                 ; C716
    LDA $59                     ; C718
    AND #$0F                    ; C71A
    ASL A                       ; C71C
    ASL A                       ; C71D
    ASL A                       ; C71E
    ASL A                       ; C71F
    STA ScrollX                 ; C720
    LDA $58                     ; C722
    AND #$10                    ; C724
    LSR A                       ; C726
    LSR A                       ; C727
    LSR A                       ; C728
    STA $0F                     ; C729
    LDA $59                     ; C72B
    AND #$10                    ; C72D
    LSR A                       ; C72F
    LSR A                       ; C730
    LSR A                       ; C731
    LSR A                       ; C732
    ORA $0F                     ; C733
    CLC                         ; C735
    ADC #$00                    ; C736
    AND #$03                    ; C738
    STA $0F                     ; C73A
    LDA PPUCTRL_Shadow          ; C73C
    AND #$FC                    ; C73E
    ORA $0F                     ; C740
    STA PPUCTRL_Shadow          ; C742
    JSR WaitVBlankStart         ; C744
    JSR LE0B1                   ; C747
    LDA ScrollX                 ; C74A
    STA PPUSCROLL               ; C74C
    LDA ScrollY                 ; C74F
    STA PPUSCROLL               ; C751
    LDA Reg2010_Shadow          ; C754
    STA VT_GFXCTRL1             ; C756
    LDA PPUCTRL_Shadow          ; C759
    STA PPUCTRL                 ; C75B
    LDA PPUMASK_Shadow          ; C75E
    STA PPUMASK                 ; C760
    RTS                         ; C763
DrawStageNametables:
    LDA $4A                     ; C764
    AND #$03                    ; C766
    JSR JumpTableA              ; C768
    .word DrawNametablesLayout0 ; C76B
    .word DrawNametablesLayout1 ; C76D
    .word DrawNametablesLayout2 ; C76F
    .word DrawNametablesLayout3 ; C771
DrawNametablesLayout0:
    LDA #$00                    ; C773
    STA $17                     ; C775
    LDA #$00                    ; C777
    STA $00                     ; C779
    LDA #$20                    ; C77B
    STA $01                     ; C77D
    JSR DrawNametable           ; C77F
    RTS                         ; C782
DrawNametablesLayout1:
    LDA #$00                    ; C783
    STA $17                     ; C785
    LDA #$00                    ; C787
    STA $00                     ; C789
    LDA #$20                    ; C78B
    STA $01                     ; C78D
    JSR DrawNametable           ; C78F
    LDA #$01                    ; C792
    STA $17                     ; C794
    LDA #$00                    ; C796
    STA $00                     ; C798
    LDA #$2C                    ; C79A
    STA $01                     ; C79C
    JSR DrawNametable           ; C79E
    RTS                         ; C7A1
DrawNametablesLayout2:
    LDA #$00                    ; C7A2
    STA $17                     ; C7A4
    LDA #$00                    ; C7A6
    STA $00                     ; C7A8
    LDA #$20                    ; C7AA
    STA $01                     ; C7AC
    JSR DrawNametable           ; C7AE
    LDA #$01                    ; C7B1
    STA $17                     ; C7B3
    LDA #$00                    ; C7B5
    STA $00                     ; C7B7
    LDA #$2C                    ; C7B9
    STA $01                     ; C7BB
    JSR DrawNametable           ; C7BD
    RTS                         ; C7C0
DrawNametablesLayout3:
    LDA #$00                    ; C7C1
    STA $17                     ; C7C3
    LDA #$00                    ; C7C5
    STA $00                     ; C7C7
    LDA #$20                    ; C7C9
    STA $01                     ; C7CB
    JSR DrawNametable           ; C7CD
    RTS                         ; C7D0
DrawNametable:
    LDA $4E                     ; C7D1
    CLC                         ; C7D3
    ADC $17                     ; C7D4
    STA $06                     ; C7D6
    LDA $4F                     ; C7D8
    ADC #$00                    ; C7DA
    STA $07                     ; C7DC
    LSR $06                     ; C7DE
    ROR $07                     ; C7E0
    LSR $06                     ; C7E2
    ROR $07                     ; C7E4
    LSR $06                     ; C7E6
    ROR $07                     ; C7E8
    LDA #$02                    ; C7EA
    CLC                         ; C7EC
    ADC $06                     ; C7ED
    STA $02                     ; C7EF
    LDA #$00                    ; C7F1
    CLC                         ; C7F3
    ADC $07                     ; C7F4
    STA $03                     ; C7F6
    LDA $02                     ; C7F8
    ASL A                       ; C7FA
    STA Addr8000Bank            ; C7FB
    JSR MapRom8000              ; C7FD
    LDA $4E                     ; C800
    CLC                         ; C802
    ADC $17                     ; C803
    AND #$07                    ; C805
    STA $07                     ; C807
    LDA $4F                     ; C809
    ADC #$00                    ; C80B
    STA $06                     ; C80D
    ASL $07                     ; C80F
    ASL $07                     ; C811
    LDA $07                     ; C813
    CLC                         ; C815
    ADC #$80                    ; C816
    STA $05                     ; C818
    LDA $06                     ; C81A
    STA $04                     ; C81C
    LDA $01                     ; C81E
    STA PPUADDR                 ; C820
    LDA $00                     ; C823
    STA PPUADDR                 ; C825
    LDA #$00                    ; C828
    STA $06                     ; C82A
    LDA #$04                    ; C82C
    STA $07                     ; C82E
    LDY #$00                    ; C830
LC832:
    LDA ($04),Y                 ; C832
    STA PPUDATA                 ; C834
    LDA $04                     ; C837
    CLC                         ; C839
    ADC #$01                    ; C83A
    STA $04                     ; C83C
    LDA $05                     ; C83E
    ADC #$00                    ; C840
    STA $05                     ; C842
    LDA $06                     ; C844
    SEC                         ; C846
    SBC #$01                    ; C847
    STA $06                     ; C849
    LDA $07                     ; C84B
    SBC #$00                    ; C84D
    STA $07                     ; C84F
    LDA $06                     ; C851
    ORA $07                     ; C853
    BNE LC832                   ; C855
    LDA $04                     ; C857
    SEC                         ; C859
    SBC #$40                    ; C85A
    STA $04                     ; C85C
    LDA $05                     ; C85E
    SBC #$00                    ; C860
    STA $05                     ; C862
    LDA $01                     ; C864
    AND #$04                    ; C866
    STA $00                     ; C868
    LDA $01                     ; C86A
    AND #$08                    ; C86C
    LSR A                       ; C86E
    ORA $00                     ; C86F
    ASL A                       ; C871
    ASL A                       ; C872
    ASL A                       ; C873
    ASL A                       ; C874
    TAX                         ; C875
    LDY #$00                    ; C876
LC878:
    LDA ($04),Y                 ; C878
    STA $0140,X                 ; C87A
    INX                         ; C87D
    INY                         ; C87E
    CPY #$40                    ; C87F
    BNE LC878                   ; C881
    RTS                         ; C883
QueueScreenBlockX2:
    TYA                         ; C884
    PHA                         ; C885
    TXA                         ; C886
    PHA                         ; C887
    LSR $05                     ; C888
    ROR $04                     ; C88A
    LSR $03                     ; C88C
    ROR $02                     ; C88E
    LDA $05                     ; C890
    LSR A                       ; C892
    LSR A                       ; C893
    CLC                         ; C894
    ADC $4E                     ; C895
    LSR A                       ; C897
    LSR A                       ; C898
    LSR A                       ; C899
    CLC                         ; C89A
    ADC #$02                    ; C89B
    ASL A                       ; C89D
    STA Addr8000Bank            ; C89E
    JSR MapRom8000              ; C8A0
    LDA $05                     ; C8A3
    AND #$03                    ; C8A5
    STA $01                     ; C8A7
    LDA $05                     ; C8A9
    LSR A                       ; C8AB
    LSR A                       ; C8AC
    CLC                         ; C8AD
    ADC $4E                     ; C8AE
    AND #$07                    ; C8B0
    ASL A                       ; C8B2
    ASL A                       ; C8B3
    CLC                         ; C8B4
    ADC $01                     ; C8B5
    CLC                         ; C8B7
    ADC #$80                    ; C8B8
    STA $05                     ; C8BA
    LDA $03                     ; C8BC
    CLC                         ; C8BE
    AND #$0F                    ; C8BF
    ADC #$20                    ; C8C1
    STA $03                     ; C8C3
    LDX #$00                    ; C8C5
LC8C7:
    LDY #$00                    ; C8C7
    TXA                         ; C8C9
    PHA                         ; C8CA
    LDX VramQueueWrite          ; C8CB
    LDA $03                     ; C8CD
    STA VramQueue,X             ; C8CF
    INX                         ; C8D2
    LDA $02                     ; C8D3
    STA VramQueue,X             ; C8D5
    INX                         ; C8D8
    LDA $06                     ; C8D9
    SEC                         ; C8DB
    SBC #$01                    ; C8DC
    ORA #$40                    ; C8DE
    STA VramQueue,X             ; C8E0
    INX                         ; C8E3
LC8E4:
    LDA ($04),Y                 ; C8E4
    STA VramQueue,X             ; C8E6
    INX                         ; C8E9
    INY                         ; C8EA
    CPY $06                     ; C8EB
    BNE LC8E4                   ; C8ED
    STX VramQueueWrite          ; C8EF
    PLA                         ; C8F1
    TAX                         ; C8F2
    LDA $04                     ; C8F3
    CLC                         ; C8F5
    ADC #$20                    ; C8F6
    STA $04                     ; C8F8
    LDA $05                     ; C8FA
    ADC #$00                    ; C8FC
    STA $05                     ; C8FE
    LDA $02                     ; C900
    CLC                         ; C902
    ADC #$20                    ; C903
    STA $02                     ; C905
    LDA $03                     ; C907
    ADC #$00                    ; C909
    STA $03                     ; C90B
    INX                         ; C90D
    CPX $07                     ; C90E
    BNE LC8C7                   ; C910
    PLA                         ; C912
    TAX                         ; C913
    PLA                         ; C914
    TAY                         ; C915
    RTS                         ; C916
    .incbin "baserom.bin", $3AC917, $06F8   ; 0% read by CPU
LD00F:
    LDA $87                     ; D00F
    CMP #$00                    ; D011
    BEQ LD071                   ; D013
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$8A,$E1,$20
    .byte $22,$D4,$20,$98,$D2,$20,$35,$D3,$20,$72,$D0,$20,$D1,$D1,$20,$10
    .byte $D2,$20,$32,$D2,$20,$76,$D2,$20,$FE,$D0,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LD071:
    RTS                         ; D071
    .incbin "baserom.bin", $3AD072, $0503   ; 0% read by CPU
LD575:
    RTS                         ; D575
LD576:
    LDA $87                     ; D576
    CMP #$80                    ; D578
    BNE LD575                   ; D57A
    .byte $A5,$81,$85,$30,$20,$8A,$E1,$A5,$5C,$0A,$A8,$B9,$8F,$C4,$85,$02
    .byte $B9,$90,$C4,$85,$03,$90,$0A,$B9,$8F,$C5,$85,$02,$B9,$90,$C5,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$00,$0E,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$02,$0E,$C8,$B1
    .byte $02,$8D,$03,$0E,$C8,$B1,$02,$8D,$04,$0E,$C8,$B1,$02,$8D,$05,$0E
    .byte $C8,$B1,$02,$8D,$06,$0E,$C8,$B1,$02,$8D,$07,$0E,$C8,$B1,$02,$8D
    .byte $08,$0E,$C8,$B1,$02,$8D,$09,$0E,$C8,$B1,$02,$8D,$0A,$0E,$C8,$B1
    .byte $02,$8D,$0B,$0E,$C8,$B1,$02,$8D,$0C,$0E,$C8,$B1,$02,$8D,$0D,$0E
    .byte $C8,$B1,$02,$8D,$0E,$0E,$C8,$B1,$02,$8D,$0F,$0E,$C8,$B1,$02,$8D
    .byte $10,$0E,$C8,$B1,$02,$8D,$11,$0E,$AD,$06,$0E,$38,$E5,$8C,$AD,$07
    .byte $0E,$E5,$8D,$D0,$1E,$AD,$08,$0E,$38,$E5,$8E,$AD,$09,$0E,$E5,$8F
    .byte $D0,$11,$AD,$0A,$0E,$29,$3F,$8D,$0A,$0E,$20,$60,$D6,$EE,$00,$0E
    .byte $4C,$83,$D5,$60,$AD,$0A,$0E,$29,$30,$4A,$4A,$4A,$4A,$20,$49,$E1
    .byte $74,$D6,$8B,$D6,$8B,$D6,$A2,$D6,$AD,$0A,$0E,$29,$0F,$8D,$0A,$0E
    .byte $A9,$02,$85,$04,$A9,$0E,$85,$05,$20,$17,$EE,$20,$1D,$ED,$60,$AD
    .byte $0A,$0E,$29,$3F,$8D,$0A,$0E,$A9,$02,$85,$04,$A9,$0E,$85,$05,$20
    .byte $17,$EE,$20,$4D,$ED,$60,$AD,$0A,$0E,$29,$0F,$8D,$0A,$0E,$A9,$02
    .byte $85,$04,$A9,$0E,$85,$05,$20,$17,$EE,$20,$29,$ED,$60
LD6B9:
    JSR LD6C0                   ; D6B9
    JSR LD6E8                   ; D6BC
    RTS                         ; D6BF
LD6C0:
    LDA $0BC0,X                 ; D6C0
    CLC                         ; D6C3
    ADC $0B90,X                 ; D6C4
    LSR A                       ; D6C7
    STA $0E                     ; D6C8
    LDA $0860,X                 ; D6CA
    SEC                         ; D6CD
    SBC $0B90,X                 ; D6CE
    STA $12                     ; D6D1
    LDA $0878,X                 ; D6D3
    SBC #$00                    ; D6D6
    STA $13                     ; D6D8
    LDA $12                     ; D6DA
    CLC                         ; D6DC
    ADC $0E                     ; D6DD
    STA $12                     ; D6DF
    LDA $13                     ; D6E1
    ADC #$00                    ; D6E3
    STA $13                     ; D6E5
    RTS                         ; D6E7
LD6E8:
    LDA $0BD8,X                 ; D6E8
    CLC                         ; D6EB
    ADC $0BA8,X                 ; D6EC
    LSR A                       ; D6EF
    STA $10                     ; D6F0
    LDA $08A8,X                 ; D6F2
    SEC                         ; D6F5
    SBC $0BA8,X                 ; D6F6
    STA $14                     ; D6F9
    LDA $08C0,X                 ; D6FB
    SBC #$00                    ; D6FE
    STA $15                     ; D700
    LDA $14                     ; D702
    CLC                         ; D704
    ADC $10                     ; D705
    STA $14                     ; D707
    LDA $15                     ; D709
    ADC #$00                    ; D70B
    STA $15                     ; D70D
    RTS                         ; D70F
LD710:
    JSR LD717                   ; D710
    JSR LD73F                   ; D713
    RTS                         ; D716
LD717:
    LDA $0BC0,Y                 ; D717
    CLC                         ; D71A
    ADC $0B90,Y                 ; D71B
    LSR A                       ; D71E
    STA $00                     ; D71F
    LDA $0860,Y                 ; D721
    SEC                         ; D724
    SBC $0B90,Y                 ; D725
    STA $06                     ; D728
    LDA $0878,Y                 ; D72A
    SBC #$00                    ; D72D
    STA $07                     ; D72F
    LDA $06                     ; D731
    CLC                         ; D733
    ADC $00                     ; D734
    STA $06                     ; D736
    LDA $07                     ; D738
    ADC #$00                    ; D73A
    STA $07                     ; D73C
    RTS                         ; D73E
LD73F:
    LDA $0BD8,Y                 ; D73F
    CLC                         ; D742
    ADC $0BA8,Y                 ; D743
    LSR A                       ; D746
    STA $04                     ; D747
    LDA $08A8,Y                 ; D749
    SEC                         ; D74C
    SBC $0BA8,Y                 ; D74D
    STA $02                     ; D750
    LDA $08C0,Y                 ; D752
    SBC #$00                    ; D755
    STA $03                     ; D757
    LDA $02                     ; D759
    CLC                         ; D75B
    ADC $04                     ; D75C
    STA $02                     ; D75E
    LDA $03                     ; D760
    ADC #$00                    ; D762
    STA $03                     ; D764
    RTS                         ; D766
TestHitOverlap:
    LDA $0E                     ; D767
    CLC                         ; D769
    ADC $00                     ; D76A
    STA $00                     ; D76C
    LDA $10                     ; D76E
    CLC                         ; D770
    ADC $04                     ; D771
    STA $04                     ; D773
    LDA $12                     ; D775
    SEC                         ; D777
    SBC $06                     ; D778
    STA $06                     ; D77A
    LDA $13                     ; D77C
    SBC $07                     ; D77E
    STA $07                     ; D780
    BPL LD795                   ; D782
    LDA $06                     ; D784
    EOR #$FF                    ; D786
    CLC                         ; D788
    ADC #$01                    ; D789
    STA $06                     ; D78B
    LDA $07                     ; D78D
    EOR #$FF                    ; D78F
    ADC #$00                    ; D791
    STA $07                     ; D793
LD795:
    LDA $14                     ; D795
    SEC                         ; D797
    SBC $02                     ; D798
    STA $02                     ; D79A
    LDA $15                     ; D79C
    SBC $03                     ; D79E
    STA $03                     ; D7A0
    BPL LD7B5                   ; D7A2
    LDA $02                     ; D7A4
    EOR #$FF                    ; D7A6
    CLC                         ; D7A8
    ADC #$01                    ; D7A9
    STA $02                     ; D7AB
    LDA $03                     ; D7AD
    EOR #$FF                    ; D7AF
    ADC #$00                    ; D7B1
    STA $03                     ; D7B3
LD7B5:
    LDA $07                     ; D7B5
    BNE LD7C8                   ; D7B7
    LDA $03                     ; D7B9
    BNE LD7C8                   ; D7BB
    LDA $00                     ; D7BD
    CMP $06                     ; D7BF
    BCC LD7C9                   ; D7C1
    LDA $04                     ; D7C3
    CMP $02                     ; D7C5
    RTS                         ; D7C7
LD7C8:
    CLC                         ; D7C8
LD7C9:
    RTS                         ; D7C9
LD7CA:
    TXA                         ; D7CA
    ORA #$40                    ; D7CB
    STA $0AD0,Y                 ; D7CD
    TYA                         ; D7D0
    ORA #$40                    ; D7D1
    STA $0AD0,X                 ; D7D3
    LDA $0A88,X                 ; D7D6
    CMP #$FF                    ; D7D9
    BEQ LD7E8                   ; D7DB
    .byte $38,$F9,$A0,$0A,$B0,$02,$A9,$00,$9D,$88,$0A
LD7E8:
    LDA $0A88,Y                 ; D7E8
    CMP #$FF                    ; D7EB
    BEQ LD7FA                   ; D7ED
    .byte $38,$FD,$A0,$0A,$B0,$02,$A9,$00,$99,$88,$0A
LD7FA:
    RTS                         ; D7FA
LD7FB:
    LDX #$00                    ; D7FB
LD7FD:
    LDA $0AB8,X                 ; D7FD
    AND #$0F                    ; D800
    BEQ LD827                   ; D802
    JSR LD6B9                   ; D804
    LDY #$0D                    ; D807
LD809:
    TYA                         ; D809
    EOR FrameCounter            ; D80A
    AND #$01                    ; D80C
    BNE LD822                   ; D80E
    LDA $0AB8,Y                 ; D810
    AND #$0F                    ; D813
    BEQ LD822                   ; D815
    JSR LD710                   ; D817
    JSR TestHitOverlap          ; D81A
    BCC LD822                   ; D81D
    JSR LD7CA                   ; D81F
LD822:
    INY                         ; D822
    CPY #$16                    ; D823
    BNE LD809                   ; D825
LD827:
    INX                         ; D827
    CPX #$01                    ; D828
    BNE LD7FD                   ; D82A
    RTS                         ; D82C
    .byte $A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$23,$20,$B9,$D6,$A0,$01,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$B8,$0A,$29,$0F,$F0,$0B,$20,$10,$D7,$20
    .byte $67,$D7,$90,$03,$20,$CA,$D7,$C8,$C0,$07,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60,$A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$23,$20,$B9,$D6,$A0,$07
    .byte $98,$45,$26,$29,$01,$D0,$12,$B9,$B8,$0A,$29,$0F,$F0,$0B,$20,$10
    .byte $D7,$20,$67,$D7,$90,$03,$20,$CA,$D7,$C8,$C0,$0A,$D0,$E2,$E8,$E0
    .byte $01,$D0,$D1,$60
LD891:
    LDX #$01                    ; D891
LD893:
    LDA $0AB8,X                 ; D893
    AND #$0F                    ; D896
    BEQ LD8BD                   ; D898
    JSR LD6B9                   ; D89A
    LDY #$0A                    ; D89D
LD89F:
    TYA                         ; D89F
    EOR FrameCounter            ; D8A0
    AND #$01                    ; D8A2
    BNE LD8B8                   ; D8A4
    LDA $0AB8,Y                 ; D8A6
    AND #$0F                    ; D8A9
    BEQ LD8B8                   ; D8AB
    JSR LD710                   ; D8AD
    JSR TestHitOverlap          ; D8B0
    BCC LD8B8                   ; D8B3
    JSR LD7CA                   ; D8B5
LD8B8:
    INY                         ; D8B8
    CPY #$0D                    ; D8B9
    BNE LD89F                   ; D8BB
LD8BD:
    INX                         ; D8BD
    CPX #$07                    ; D8BE
    BNE LD893                   ; D8C0
    RTS                         ; D8C2
    .byte $A2,$01,$BD,$B8,$0A,$29,$0F,$F0,$23,$20,$B9,$D6,$A0,$07,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$B8,$0A,$29,$0F,$F0,$0B,$20,$10,$D7,$20
    .byte $67,$D7,$90,$03,$20,$CA,$D7,$C8,$C0,$0A,$D0,$E2,$E8,$E0,$07,$D0
    .byte $D1,$60,$A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$D0,$0D
    .byte $20,$B9,$D6,$A0,$16,$B9,$B8,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$D0
    .byte $0D,$20,$10,$D7,$20,$67,$D7,$90,$0B,$20,$CA,$D7,$98,$9D,$D0,$0D
    .byte $8A,$99,$D0,$0D,$C8,$C0,$18,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
LD932:
    LDX #$00                    ; D932
LD934:
    LDA $0AD0,X                 ; D934
    AND #$40                    ; D937
    BEQ LD943                   ; D939
    .byte $BD,$D0,$0A,$29,$BF,$9D,$D0,$0A
LD943:
    INX                         ; D943
    CPX #$18                    ; D944
    BNE LD934                   ; D946
    RTS                         ; D948
SilenceSquare1:
    LDA #$30                    ; D949
    STA SQ1_VOL                 ; D94B
    STA $0556                   ; D94E
    LDA #$7F                    ; D951
    STA SQ1_SWEEP               ; D953
    STA $0557                   ; D956
    LDA #$00                    ; D959
    STA SQ1_LO                  ; D95B
    STA $0558                   ; D95E
    LDA #$00                    ; D961
    STA SQ1_HI                  ; D963
    STA $0559                   ; D966
    RTS                         ; D969
    .incbin "baserom.bin", $3AD96A, $0696   ; 0% read by CPU
