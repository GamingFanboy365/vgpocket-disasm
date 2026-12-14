; Sea Destroyer -- bank $1D6, file $3AC000-$3ADFFF, CPU $C000-$DFFF
; code 4947 bytes, CPU data 168, graphics 0, untouched 6763
.segment "BANK_1D6"

    .incbin "baserom.bin", $3AC000, $0401   ; never accessed in recorded play
LC401:
    .addr LC403                 ; C401
LC403:
    .byte $00,$12,$10,$0F,$00,$FF,$08,$00,$00,$00
    .addr LC40F                 ; C40D
LC40F:
    .byte $21,$00,$11,$00,$03,$00,$0E,$00,$21,$00,$21,$00,$21,$00,$21,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $2C,$00,$1C,$00,$0C,$00,$0A,$00,$21,$00,$21,$00,$21,$00,$21,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $12,$00,$31,$00,$01,$00,$09,$00,$21,$00,$21,$00,$21,$00,$21,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $34,$00,$20,$00,$24,$00,$0E,$00,$21,$00,$21,$00,$21,$00,$21,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC48F:
    LDA #$00                    ; C48F
    STA $7E                     ; C491
    LDA #$00                    ; C493
    STA $7F                     ; C495
    LDA #$80                    ; C497
    STA $87                     ; C499
    LDA PadHeld                 ; C49B
    AND #$01                    ; C49D
    BEQ LC4A5                   ; C49F
    LDA #$02                    ; C4A1
    STA $7F                     ; C4A3
LC4A5:
    LDA PadHeld                 ; C4A5
    AND #$02                    ; C4A7
    BEQ LC4AF                   ; C4A9
    LDA #$FE                    ; C4AB
    STA $7F                     ; C4AD
LC4AF:
    LDA PadHeld                 ; C4AF
    AND #$04                    ; C4B1
    BEQ LC4B9                   ; C4B3
    LDA #$02                    ; C4B5
    STA $7E                     ; C4B7
LC4B9:
    LDA PadHeld                 ; C4B9
    AND #$08                    ; C4BB
    BEQ LC4C3                   ; C4BD
    LDA #$FE                    ; C4BF
    STA $7E                     ; C4C1
LC4C3:
    RTS                         ; C4C3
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
    JSR ClearAllObjects         ; C4F3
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
LC58D:
    STA $0E0E                   ; C58D
LC590:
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
    JSR EmptyRoutine            ; C5A7
    JSR SpawnObjectSlots1to6    ; C5AA
    LDA #$04                    ; C5AD
    STA $0EDF                   ; C5AF
    RTS                         ; C5B2
State31:
    RTS                         ; C5B3
StateMajor4:
    LDA #$08                    ; C5B4
    STA AddrA000Bank            ; C5B6
    JSR MapRomA000              ; C5B8
    JSR RunPlayStates           ; C5BB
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
    JSR UploadPalette           ; C5DB
    LDA Reg4106_Shadow          ; C5DE
    STA VT_4106                 ; C5E0
    LDA $52                     ; C5E3
    ASL A                       ; C5E5
    TAY                         ; C5E6
    LDA LC401,Y                 ; C5E7
    STA $04                     ; C5EA
    LDA LC401+1,Y               ; C5EC
    STA $05                     ; C5EF
    BCC LC5FD                   ; C5F1
    LDA StateMajor1,Y           ; C5F3
    STA $04                     ; C5F6
    LDA StateMajor1+1,Y         ; C5F8
    STA $05                     ; C5FB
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
    LDA LaunchChrBase           ; C669
    CLC                         ; C66B
    ADC #$00                    ; C66C
    ASL A                       ; C66E
    ASL A                       ; C66F
    ASL A                       ; C670
    ASL A                       ; C671
    CLC                         ; C672
    ADC $4C                     ; C673
    STA $4C                     ; C675
    LDA LaunchChrBase           ; C677
    CLC                         ; C679
    ADC #$00                    ; C67A
    ASL A                       ; C67C
    ASL A                       ; C67D
    ASL A                       ; C67E
    ASL A                       ; C67F
    CLC                         ; C680
    ADC $4D                     ; C681
    STA $4D                     ; C683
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
    JSR UploadPalette           ; C747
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
QueueScreenBlockX2_2:
    TYA                         ; C917
    PHA                         ; C918
    TXA                         ; C919
    PHA                         ; C91A
    LSR $05                     ; C91B
    ROR $04                     ; C91D
    LSR $03                     ; C91F
    ROR $02                     ; C921
    LDA $05                     ; C923
    LSR A                       ; C925
    LSR A                       ; C926
    CLC                         ; C927
    ADC $4E                     ; C928
    LSR A                       ; C92A
    LSR A                       ; C92B
    LSR A                       ; C92C
    CLC                         ; C92D
    ADC #$02                    ; C92E
    ASL A                       ; C930
    STA Addr8000Bank            ; C931
    JSR MapRom8000              ; C933
    LDX #$00                    ; C936
CopyScreenAttributeRow:
    LDY #$00                    ; C938
CopyScreenAttribute:
    TYA                         ; C93A
    PHA                         ; C93B
    STA $17                     ; C93C
    CLC                         ; C93E
    ADC $04                     ; C93F
    STA $00                     ; C941
    LDA $05                     ; C943
    ADC #$00                    ; C945
    AND #$03                    ; C947
    STA $01                     ; C949
    LSR $01                     ; C94B
    ROR $00                     ; C94D
    LSR $01                     ; C94F
    ROR $00                     ; C951
    LSR $01                     ; C953
    ROR $00                     ; C955
    LSR $01                     ; C957
    ROR $00                     ; C959
    LSR $01                     ; C95B
    ROR $00                     ; C95D
    LSR $01                     ; C95F
    ROR $00                     ; C961
    LSR $01                     ; C963
    ROR $00                     ; C965
    ASL $00                     ; C967
    ASL $00                     ; C969
    ASL $00                     ; C96B
    LDA $04                     ; C96D
    CLC                         ; C96F
    ADC $17                     ; C970
    AND #$1F                    ; C972
    LSR A                       ; C974
    LSR A                       ; C975
    CLC                         ; C976
    ADC $00                     ; C977
    CLC                         ; C979
    ADC #$C0                    ; C97A
    STA $00                     ; C97C
    LDA #$03                    ; C97E
    STA $01                     ; C980
    LDA $05                     ; C982
    LSR A                       ; C984
    LSR A                       ; C985
    CLC                         ; C986
    ADC $4E                     ; C987
    AND #$07                    ; C989
    ASL A                       ; C98B
    ASL A                       ; C98C
    CLC                         ; C98D
    ADC $01                     ; C98E
    CLC                         ; C990
    ADC #$80                    ; C991
    STA $01                     ; C993
    LDY #$00                    ; C995
    LDA ($00),Y                 ; C997
    STA $0E                     ; C999
    LDA $04                     ; C99B
    CLC                         ; C99D
    ADC $17                     ; C99E
    AND #$40                    ; C9A0
    LSR A                       ; C9A2
    LSR A                       ; C9A3
    LSR A                       ; C9A4
    LSR A                       ; C9A5
    LSR A                       ; C9A6
    STA $0F                     ; C9A7
    LDA $04                     ; C9A9
    CLC                         ; C9AB
    ADC $17                     ; C9AC
    AND #$02                    ; C9AE
    LSR A                       ; C9B0
    CLC                         ; C9B1
    ADC $0F                     ; C9B2
    TAY                         ; C9B4
    LDA $0E                     ; C9B5
    AND LCAA9,Y                 ; C9B7
CopyScreenAttributeShift:
    CPY #$00                    ; C9BA
    BEQ LC9C4                   ; C9BC
    LSR A                       ; C9BE
    LSR A                       ; C9BF
    DEY                         ; C9C0
    JMP CopyScreenAttributeShift; C9C1
LC9C4:
    STA $0F                     ; C9C4
    PLA                         ; C9C6
    TAY                         ; C9C7
    CLC                         ; C9C8
    ADC $02                     ; C9C9
    STA $00                     ; C9CB
    LDA $03                     ; C9CD
    ADC #$00                    ; C9CF
    AND #$03                    ; C9D1
    STA $01                     ; C9D3
    TXA                         ; C9D5
    PHA                         ; C9D6
    TYA                         ; C9D7
    PHA                         ; C9D8
    LSR $01                     ; C9D9
    ROR $00                     ; C9DB
    LSR $01                     ; C9DD
    ROR $00                     ; C9DF
    LSR $01                     ; C9E1
    ROR $00                     ; C9E3
    LSR $01                     ; C9E5
    ROR $00                     ; C9E7
    LSR $01                     ; C9E9
    ROR $00                     ; C9EB
    LSR $01                     ; C9ED
    ROR $00                     ; C9EF
    LSR $01                     ; C9F1
    ROR $00                     ; C9F3
    ASL $00                     ; C9F5
    ASL $00                     ; C9F7
    ASL $00                     ; C9F9
    LDA $02                     ; C9FB
    CLC                         ; C9FD
    ADC $17                     ; C9FE
    AND #$1F                    ; CA00
    LSR A                       ; CA02
    LSR A                       ; CA03
    CLC                         ; CA04
    ADC $00                     ; CA05
    STA $00                     ; CA07
    LDA $03                     ; CA09
    AND #$04                    ; CA0B
    ASL A                       ; CA0D
    ASL A                       ; CA0E
    ASL A                       ; CA0F
    ASL A                       ; CA10
    CLC                         ; CA11
    ADC $00                     ; CA12
    TAX                         ; CA14
    LDA $03                     ; CA15
    AND #$FC                    ; CA17
    CLC                         ; CA19
    ADC #$03                    ; CA1A
    CLC                         ; CA1C
    ADC #$20                    ; CA1D
    STA $01                     ; CA1F
    LDA $00                     ; CA21
    CLC                         ; CA23
    ADC #$C0                    ; CA24
    STA $00                     ; CA26
    LDA $02                     ; CA28
    CLC                         ; CA2A
    ADC $17                     ; CA2B
    AND #$40                    ; CA2D
    LSR A                       ; CA2F
    LSR A                       ; CA30
    LSR A                       ; CA31
    LSR A                       ; CA32
    LSR A                       ; CA33
    STA $0E                     ; CA34
    LDA $02                     ; CA36
    CLC                         ; CA38
    ADC $17                     ; CA39
    AND #$02                    ; CA3B
    LSR A                       ; CA3D
    CLC                         ; CA3E
    ADC $0E                     ; CA3F
    ASL A                       ; CA41
    ASL A                       ; CA42
    CLC                         ; CA43
    ADC $0F                     ; CA44
    TAY                         ; CA46
    LDA $0140,X                 ; CA47
    AND LCABD,Y                 ; CA4A
    ORA LCAAD,Y                 ; CA4D
    STA $0140,X                 ; CA50
    LDA $0140,X                 ; CA53
    STA $0E                     ; CA56
    LDX VramQueueWrite          ; CA58
    LDA $01                     ; CA5A
    STA VramQueue,X             ; CA5C
    INX                         ; CA5F
    LDA $00                     ; CA60
    STA VramQueue,X             ; CA62
    INX                         ; CA65
    LDA #$40                    ; CA66
    STA VramQueue,X             ; CA68
    INX                         ; CA6B
    LDA $0E                     ; CA6C
    STA VramQueue,X             ; CA6E
    INX                         ; CA71
    STX VramQueueWrite          ; CA72
    PLA                         ; CA74
    TAY                         ; CA75
    PLA                         ; CA76
    TAX                         ; CA77
    INY                         ; CA78
    INY                         ; CA79
    CPY $06                     ; CA7A
    BEQ LCA81                   ; CA7C
    JMP CopyScreenAttribute     ; CA7E
LCA81:
    LDA $04                     ; CA81
    CLC                         ; CA83
    ADC #$40                    ; CA84
    STA $04                     ; CA86
    LDA $05                     ; CA88
    ADC #$00                    ; CA8A
    STA $05                     ; CA8C
    LDA $02                     ; CA8E
    CLC                         ; CA90
    ADC #$40                    ; CA91
    STA $02                     ; CA93
    LDA $03                     ; CA95
    ADC #$00                    ; CA97
    STA $03                     ; CA99
    INX                         ; CA9B
    INX                         ; CA9C
    CPX $07                     ; CA9D
    BEQ LCAA4                   ; CA9F
    JMP CopyScreenAttributeRow  ; CAA1
LCAA4:
    PLA                         ; CAA4
    TAX                         ; CAA5
    PLA                         ; CAA6
    TAY                         ; CAA7
    RTS                         ; CAA8
LCAA9:
    .byte $03,$0C,$30,$C0
LCAAD:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCABD:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; CACD
    AND #$7F                    ; CACF
    STA PPUCTRL                 ; CAD1
    LDA PPUMASK_Shadow          ; CAD4
    AND #$F7                    ; CAD6
    AND #$EF                    ; CAD8
    STA PPUMASK                 ; CADA
    JSR ClearPaletteBuffer      ; CADD
    JSR WaitVBlankStart         ; CAE0
    JSR UploadPalette           ; CAE3
    LDA Reg4106_Shadow          ; CAE6
    STA VT_4106                 ; CAE8
    LDA $5C                     ; CAEB
    ASL A                       ; CAED
    TAY                         ; CAEE
    LDA LC48F,Y                 ; CAEF
    STA $04                     ; CAF2
    LDA LC48F+1,Y               ; CAF4
    STA $05                     ; CAF7
    BCC LCB05                   ; CAF9
    LDA LC58D+2,Y               ; CAFB
    STA $04                     ; CAFE
    LDA LC590,Y                 ; CB00
    STA $05                     ; CB03
LCB05:
    LDY #$00                    ; CB05
    LDA ($04),Y                 ; CB07
    STA $81                     ; CB09
    INY                         ; CB0B
    LDA ($04),Y                 ; CB0C
    STA $82                     ; CB0E
    INY                         ; CB10
    LDA ($04),Y                 ; CB11
    STA $00                     ; CB13
    INY                         ; CB15
    LDA ($04),Y                 ; CB16
    STA $01                     ; CB18
    LDA $81                     ; CB1A
    STA Addr8000Bank            ; CB1C
    JSR MapRom8000              ; CB1E
    LDY #$00                    ; CB21
    LDA ($00),Y                 ; CB23
    STA $6E                     ; CB25
    INY                         ; CB27
    LDA ($00),Y                 ; CB28
    STA $6F                     ; CB2A
    INY                         ; CB2C
    LDA ($00),Y                 ; CB2D
    STA $70                     ; CB2F
    INY                         ; CB31
    LDA ($00),Y                 ; CB32
    STA $71                     ; CB34
    INY                         ; CB36
    LDA ($00),Y                 ; CB37
    STA $90                     ; CB39
    INY                         ; CB3B
    LDA ($00),Y                 ; CB3C
    STA $91                     ; CB3E
    INY                         ; CB40
    LDA ($00),Y                 ; CB41
    STA $83                     ; CB43
    INY                         ; CB45
    LDA ($00),Y                 ; CB46
    STA $84                     ; CB48
    INY                         ; CB4A
    LDA ($00),Y                 ; CB4B
    STA $85                     ; CB4D
    INY                         ; CB4F
    LDA ($00),Y                 ; CB50
    STA $86                     ; CB52
    INY                         ; CB54
    LDA ($00),Y                 ; CB55
    STA $72                     ; CB57
    INY                         ; CB59
    LDA ($00),Y                 ; CB5A
    STA $73                     ; CB5C
    INY                         ; CB5E
    LDA ($00),Y                 ; CB5F
    STA $74                     ; CB61
    INY                         ; CB63
    LDA ($00),Y                 ; CB64
    STA $75                     ; CB66
    INY                         ; CB68
    LDA ($00),Y                 ; CB69
    STA $76                     ; CB6B
    INY                         ; CB6D
    LDA ($00),Y                 ; CB6E
    STA $77                     ; CB70
    INY                         ; CB72
    LDA ($00),Y                 ; CB73
    STA $7A                     ; CB75
    INY                         ; CB77
    LDA ($00),Y                 ; CB78
    STA $7B                     ; CB7A
    INY                         ; CB7C
    LDA ($00),Y                 ; CB7D
    STA $78                     ; CB7F
    INY                         ; CB81
    LDA ($00),Y                 ; CB82
    STA $79                     ; CB84
    INY                         ; CB86
    LDA ($00),Y                 ; CB87
    STA $7C                     ; CB89
    INY                         ; CB8B
    LDA ($00),Y                 ; CB8C
    STA $7D                     ; CB8E
    LDA #$00                    ; CB90
    STA ScrollY                 ; CB92
    STA ScrollX                 ; CB94
    STA $66                     ; CB96
    STA $67                     ; CB98
    LDA #$00                    ; CB9A
    STA $0E00                   ; CB9C
    STA $0E01                   ; CB9F
    STA $87                     ; CBA2
    LDA Reg2010_Shadow          ; CBA4
    AND #$6D                    ; CBA6
    ORA #$04                    ; CBA8
    ORA $82                     ; CBAA
    STA Reg2010_Shadow          ; CBAC
    STA VT_GFXCTRL1             ; CBAE
    LDA Reg2010_Shadow          ; CBB1
    AND #$10                    ; CBB3
    BEQ LCBCD                   ; CBB5
    LDA LaunchChrBase           ; CBB7
    CLC                         ; CBB9
    ADC #$02                    ; CBBA
    ASL A                       ; CBBC
    CLC                         ; CBBD
    ADC $83                     ; CBBE
    STA $83                     ; CBC0
    LDA LaunchChrBase           ; CBC2
    CLC                         ; CBC4
    ADC #$02                    ; CBC5
    ASL A                       ; CBC7
    CLC                         ; CBC8
    ADC $84                     ; CBC9
    STA $84                     ; CBCB
LCBCD:
    LDA Reg2010_Shadow          ; CBCD
    AND #$10                    ; CBCF
    BNE LCBEF                   ; CBD1
    LDA LaunchChrBase           ; CBD3
    CLC                         ; CBD5
    ADC #$02                    ; CBD6
    ASL A                       ; CBD8
    ASL A                       ; CBD9
    ASL A                       ; CBDA
    ASL A                       ; CBDB
    CLC                         ; CBDC
    ADC $83                     ; CBDD
    STA $83                     ; CBDF
    LDA LaunchChrBase           ; CBE1
    CLC                         ; CBE3
    ADC #$02                    ; CBE4
    ASL A                       ; CBE6
    ASL A                       ; CBE7
    ASL A                       ; CBE8
    ASL A                       ; CBE9
    CLC                         ; CBEA
    ADC $84                     ; CBEB
    STA $84                     ; CBED
LCBEF:
    LDA $83                     ; CBEF
    STA ChrBank0000             ; CBF1
    LDA $84                     ; CBF3
    STA ChrBank0800             ; CBF5
    JSR WriteChrBanks           ; CBF7
    LDA Reg2018_Shadow          ; CBFA
    AND #$F7                    ; CBFC
    ORA $85                     ; CBFE
    STA Reg2018_Shadow          ; CC00
    STA VT_CHR_VA18             ; CC02
    JSR DrawMapScreen           ; CC05
    LDA $5E                     ; CC08
    STA $60                     ; CC0A
    LDA $5F                     ; CC0C
    STA $61                     ; CC0E
    LDA $62                     ; CC10
    STA $64                     ; CC12
    LDA $63                     ; CC14
    STA $65                     ; CC16
    LDA $66                     ; CC18
    STA $68                     ; CC1A
    LDA $67                     ; CC1C
    STA $69                     ; CC1E
    JSR GetMapScreenInfo        ; CC20
    STA $80                     ; CC23
    LDA $76                     ; CC25
    STA $04                     ; CC27
    LDA $77                     ; CC29
    STA $05                     ; CC2B
    LDY #$00                    ; CC2D
    LDX #$00                    ; CC2F
LCC31:
    LDA ($04),Y                 ; CC31
    STA PaletteBuffer,X         ; CC33
    INY                         ; CC36
    LDA ($04),Y                 ; CC37
    STA $0480,X                 ; CC39
    INY                         ; CC3C
    INX                         ; CC3D
    CPX #$10                    ; CC3E
    BNE LCC31                   ; CC40
    LDX #$00                    ; CC42
LCC44:
    LDA ($04),Y                 ; CC44
    STA $0420,X                 ; CC46
    INY                         ; CC49
    LDA ($04),Y                 ; CC4A
    STA $04A0,X                 ; CC4C
    INY                         ; CC4F
    INX                         ; CC50
    CPX #$10                    ; CC51
    BNE LCC44                   ; CC53
    LDX #$00                    ; CC55
LCC57:
    LDA ($04),Y                 ; CC57
    STA $0440,X                 ; CC59
    INY                         ; CC5C
    LDA ($04),Y                 ; CC5D
    STA $04C0,X                 ; CC5F
    INY                         ; CC62
    INX                         ; CC63
    CPX #$10                    ; CC64
    BNE LCC57                   ; CC66
    LDX #$00                    ; CC68
LCC6A:
    LDA ($04),Y                 ; CC6A
    STA $0460,X                 ; CC6C
    INY                         ; CC6F
    LDA ($04),Y                 ; CC70
    STA $04E0,X                 ; CC72
    INY                         ; CC75
    INX                         ; CC76
    CPX #$10                    ; CC77
    BNE LCC6A                   ; CC79
    LDA PaletteBuffer           ; CC7B
    STA $0408                   ; CC7E
    STA $0410                   ; CC81
    STA $0418                   ; CC84
    JSR WaitVBlankStart         ; CC87
    JSR UploadPalette           ; CC8A
    LDA ScrollX                 ; CC8D
    STA PPUSCROLL               ; CC8F
    LDA ScrollY                 ; CC92
    STA PPUSCROLL               ; CC94
    LDA Reg2010_Shadow          ; CC97
    STA VT_GFXCTRL1             ; CC99
    LDA PPUCTRL_Shadow          ; CC9C
    STA PPUCTRL                 ; CC9E
    LDA PPUMASK_Shadow          ; CCA1
    STA PPUMASK                 ; CCA3
    RTS                         ; CCA6
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCCB5:
    PHA                         ; CCB5
    LDA $5F                     ; CCB6
    STA $61                     ; CCB8
    LDA $63                     ; CCBA
    STA $65                     ; CCBC
    LDA $67                     ; CCBE
    STA $69                     ; CCC0
    JSR BuildMapRow             ; CCC2
    JSR WaitVBlankStart         ; CCC5
    JSR NmiVramBurst            ; CCC8
    INC $68                     ; CCCB
    LDA $68                     ; CCCD
    CMP #$1E                    ; CCCF
    BNE LCCD5                   ; CCD1
    LDA #$00                    ; CCD3
LCCD5:
    STA $68                     ; CCD5
    AND #$01                    ; CCD7
    BNE LCCE9                   ; CCD9
    INC $64                     ; CCDB
    LDA $64                     ; CCDD
    CMP #$10                    ; CCDF
    BCC LCCE9                   ; CCE1
    LDA #$00                    ; CCE3
    STA $64                     ; CCE5
    INC $60                     ; CCE7
LCCE9:
    PLA                         ; CCE9
    SEC                         ; CCEA
    SBC #$01                    ; CCEB
    BNE LCCB5                   ; CCED
    RTS                         ; CCEF
DrawMapScreen:
    LDA $5F                     ; CCF0
    STA $61                     ; CCF2
    LDA $63                     ; CCF4
    STA $65                     ; CCF6
    LDA $67                     ; CCF8
    STA $69                     ; CCFA
    LDA #$20                    ; CCFC
LCCFE:
    PHA                         ; CCFE
    LDA $5E                     ; CCFF
    STA $60                     ; CD01
    LDA $62                     ; CD03
    STA $64                     ; CD05
    LDA $66                     ; CD07
    STA $68                     ; CD09
    JSR BuildMapColumn          ; CD0B
    JSR WaitVBlankStart         ; CD0E
    JSR NmiVramBurstColumn      ; CD11
    JSR FlushVramQueue          ; CD14
    INC $69                     ; CD17
    LDA $69                     ; CD19
    AND #$3F                    ; CD1B
    STA $69                     ; CD1D
    AND #$01                    ; CD1F
    BNE LCD31                   ; CD21
    INC $65                     ; CD23
    LDA $65                     ; CD25
    CMP #$10                    ; CD27
    BCC LCD31                   ; CD29
    LDA #$00                    ; CD2B
    STA $65                     ; CD2D
    INC $61                     ; CD2F
LCD31:
    PLA                         ; CD31
    SEC                         ; CD32
    SBC #$01                    ; CD33
    BNE LCCFE                   ; CD35
    RTS                         ; CD37
BuildMapRow:
    JSR MapRowOffset            ; CD38
    LDA #$10                    ; CD3B
    STA $10                     ; CD3D
LCD3F:
    JSR MapScreenIndex          ; CD3F
    JSR MapMetatileOffset       ; CD42
    JSR GetMapMetatile          ; CD45
    LDA $69                     ; CD48
    AND #$1F                    ; CD4A
    TAX                         ; CD4C
    LDA ($04),Y                 ; CD4D
    STA $0100,X                 ; CD4F
    INY                         ; CD52
    INX                         ; CD53
    LDA ($04),Y                 ; CD54
    STA $0100,X                 ; CD56
    JSR SetMetatileAttribute    ; CD59
    INC $69                     ; CD5C
    INC $69                     ; CD5E
    LDA $69                     ; CD60
    AND #$1F                    ; CD62
    STA $69                     ; CD64
    AND #$01                    ; CD66
    BNE LCD78                   ; CD68
    INC $65                     ; CD6A
    LDA $65                     ; CD6C
    CMP #$10                    ; CD6E
    BCC LCD78                   ; CD70
    LDA #$00                    ; CD72
    STA $65                     ; CD74
    INC $61                     ; CD76
LCD78:
    DEC $10                     ; CD78
    BNE LCD3F                   ; CD7A
    LDA $87                     ; CD7C
    ORA #$10                    ; CD7E
    STA $87                     ; CD80
    LDA $68                     ; CD82
    STA $88                     ; CD84
    LDA #$00                    ; CD86
    STA $89                     ; CD88
    ASL $88                     ; CD8A
    ROL $89                     ; CD8C
    ASL $88                     ; CD8E
    ROL $89                     ; CD90
    ASL $88                     ; CD92
    ROL $89                     ; CD94
    ASL $88                     ; CD96
    ROL $89                     ; CD98
    ASL $88                     ; CD9A
    ROL $89                     ; CD9C
    LDA $89                     ; CD9E
    CLC                         ; CDA0
    ADC #$20                    ; CDA1
    STA $89                     ; CDA3
    LDA #$23                    ; CDA5
    STA $01                     ; CDA7
    LDA $69                     ; CDA9
    LSR A                       ; CDAB
    LSR A                       ; CDAC
    CLC                         ; CDAD
    ADC #$C0                    ; CDAE
    STA $00                     ; CDB0
    LDA $68                     ; CDB2
    AND #$1C                    ; CDB4
    ASL A                       ; CDB6
    CLC                         ; CDB7
    ADC $00                     ; CDB8
    STA $00                     ; CDBA
    LDA #$08                    ; CDBC
    STA $0F                     ; CDBE
    LDA $00                     ; CDC0
    AND #$3F                    ; CDC2
    TAY                         ; CDC4
    LDX VramQueueWrite          ; CDC5
LCDC7:
    LDA $01                     ; CDC7
    STA VramQueue,X             ; CDC9
    INX                         ; CDCC
    LDA $00                     ; CDCD
    STA VramQueue,X             ; CDCF
    INX                         ; CDD2
    LDA #$00                    ; CDD3
    STA VramQueue,X             ; CDD5
    INX                         ; CDD8
    LDA $0140,Y                 ; CDD9
    STA VramQueue,X             ; CDDC
    INX                         ; CDDF
    LDA $00                     ; CDE0
    CLC                         ; CDE2
    ADC #$01                    ; CDE3
    STA $00                     ; CDE5
    TYA                         ; CDE7
    CLC                         ; CDE8
    ADC #$01                    ; CDE9
    TAY                         ; CDEB
    DEC $0F                     ; CDEC
    BNE LCDC7                   ; CDEE
    STX VramQueueWrite          ; CDF0
    RTS                         ; CDF2
BuildMapColumn:
    JSR MapRowOffset            ; CDF3
    LDA #$0F                    ; CDF6
    STA $10                     ; CDF8
LCDFA:
    JSR MapScreenIndex          ; CDFA
    JSR MapMetatileOffset       ; CDFD
    JSR GetMapMetatile          ; CE00
    LDA $68                     ; CE03
    AND #$1F                    ; CE05
    TAX                         ; CE07
    LDA ($04),Y                 ; CE08
    STA $0120,X                 ; CE0A
    INY                         ; CE0D
    INY                         ; CE0E
    INX                         ; CE0F
    LDA ($04),Y                 ; CE10
    STA $0120,X                 ; CE12
    JSR SetMetatileAttribute_2  ; CE15
    INC $68                     ; CE18
    INC $68                     ; CE1A
    LDA $68                     ; CE1C
    CMP #$1E                    ; CE1E
    BNE LCE24                   ; CE20
    LDA #$00                    ; CE22
LCE24:
    STA $68                     ; CE24
    AND #$01                    ; CE26
    BNE LCE38                   ; CE28
    INC $64                     ; CE2A
    LDA $64                     ; CE2C
    CMP #$10                    ; CE2E
    BCC LCE38                   ; CE30
    LDA #$00                    ; CE32
    STA $64                     ; CE34
    INC $60                     ; CE36
LCE38:
    DEC $10                     ; CE38
    BNE LCDFA                   ; CE3A
    LDA $87                     ; CE3C
    ORA #$20                    ; CE3E
    STA $87                     ; CE40
    LDA $69                     ; CE42
    STA $8A                     ; CE44
    LDA #$20                    ; CE46
    STA $8B                     ; CE48
    LDA #$23                    ; CE4A
    STA $01                     ; CE4C
    LDA $69                     ; CE4E
    LSR A                       ; CE50
    LSR A                       ; CE51
    CLC                         ; CE52
    ADC #$C0                    ; CE53
    STA $00                     ; CE55
    LDA #$08                    ; CE57
    STA $0F                     ; CE59
    LDA $69                     ; CE5B
    LSR A                       ; CE5D
    LSR A                       ; CE5E
    TAY                         ; CE5F
    LDX VramQueueWrite          ; CE60
LCE62:
    LDA $01                     ; CE62
    STA VramQueue,X             ; CE64
    INX                         ; CE67
    LDA $00                     ; CE68
    STA VramQueue,X             ; CE6A
    INX                         ; CE6D
    LDA #$00                    ; CE6E
    STA VramQueue,X             ; CE70
    INX                         ; CE73
    LDA $0140,Y                 ; CE74
    STA VramQueue,X             ; CE77
    INX                         ; CE7A
    LDA $00                     ; CE7B
    CLC                         ; CE7D
    ADC #$08                    ; CE7E
    STA $00                     ; CE80
    TYA                         ; CE82
    CLC                         ; CE83
    ADC #$08                    ; CE84
    TAY                         ; CE86
    DEC $0F                     ; CE87
    BNE LCE62                   ; CE89
    STX VramQueueWrite          ; CE8B
    RTS                         ; CE8D
MapRowOffset:
    LDA $60                     ; CE8E
    STA $00                     ; CE90
    LDA $6F                     ; CE92
    ASL A                       ; CE94
    STA $01                     ; CE95
    JSR Multiply8x8             ; CE97
    LDA $60                     ; CE9A
    STA $03                     ; CE9C
    RTS                         ; CE9E
MapScreenIndex:
    LDA $02                     ; CE9F
    STA $17                     ; CEA1
    LDA $60                     ; CEA3
    CMP $03                     ; CEA5
    BEQ MapScreenIndexAddX      ; CEA7
    BCC LCEB9                   ; CEA9
    LDA $17                     ; CEAB
    CLC                         ; CEAD
    ADC $6F                     ; CEAE
    CLC                         ; CEB0
    ADC $6F                     ; CEB1
    STA $17                     ; CEB3
    JSR MapScreenIndexAddX      ; CEB5
    RTS                         ; CEB8
LCEB9:
    LDA $17                     ; CEB9
    SEC                         ; CEBB
    SBC $6F                     ; CEBC
    SEC                         ; CEBE
    SBC $6F                     ; CEBF
    STA $17                     ; CEC1
    JSR MapScreenIndexAddX      ; CEC3
    RTS                         ; CEC6
MapScreenIndexAddX:
    LDA $61                     ; CEC7
    ASL A                       ; CEC9
    CLC                         ; CECA
    ADC $17                     ; CECB
    STA $17                     ; CECD
    RTS                         ; CECF
MapMetatileOffset:
    LDA $64                     ; CED0
    ASL A                       ; CED2
    ASL A                       ; CED3
    ASL A                       ; CED4
    ASL A                       ; CED5
    CLC                         ; CED6
    ADC $65                     ; CED7
    STA $16                     ; CED9
    RTS                         ; CEDB
GetMapMetatile:
    LDA $17                     ; CEDC
    TAY                         ; CEDE
    LDA ($72),Y                 ; CEDF
    STA $04                     ; CEE1
    INY                         ; CEE3
    LDA ($72),Y                 ; CEE4
    STA $05                     ; CEE6
    LDY $16                     ; CEE8
    LDA ($04),Y                 ; CEEA
    STA $04                     ; CEEC
    STA $00                     ; CEEE
    LDA #$00                    ; CEF0
    STA $05                     ; CEF2
    STA $01                     ; CEF4
    ASL $04                     ; CEF6
    ROL $05                     ; CEF8
    ASL $04                     ; CEFA
    ROL $05                     ; CEFC
    LDA $04                     ; CEFE
    CLC                         ; CF00
    ADC $00                     ; CF01
    STA $04                     ; CF03
    LDA $05                     ; CF05
    ADC $01                     ; CF07
    STA $05                     ; CF09
    LDA $04                     ; CF0B
    CLC                         ; CF0D
    ADC $74                     ; CF0E
    STA $04                     ; CF10
    LDA $05                     ; CF12
    ADC $75                     ; CF14
    STA $05                     ; CF16
    LDA $68                     ; CF18
    AND #$01                    ; CF1A
    ASL A                       ; CF1C
    TAY                         ; CF1D
    LDA $69                     ; CF1E
    AND #$01                    ; CF20
    BEQ LCF25                   ; CF22
    INY                         ; CF24
LCF25:
    RTS                         ; CF25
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
UpdateMapScroll:
; when $87 = $80: map bank $81 at $8000, the scroller steps (ApplyMapScroll and others), then camera $8C-$8F += speeds $7E/$7F
    LDA $87                     ; D00F
    CMP #$00                    ; D011
    BEQ LD071                   ; D013
    CMP #$FF                    ; D015
    BEQ LD071                   ; D017
    CMP #$80                    ; D019
    BNE LD071                   ; D01B
    LDA $81                     ; D01D
    STA Addr8000Bank            ; D01F
    JSR MapRom8000              ; D021
    JSR UpdateScreenScrollFlags ; D024
    JSR LimitMapScrollX         ; D027
    JSR LimitMapScrollX_2       ; D02A
    JSR ApplyMapScroll          ; D02D
    JSR DrawMapEdgeRight        ; D030
    JSR DrawMapEdgeLeft         ; D033
    JSR DrawMapEdgeBottom       ; D036
    JSR DrawMapEdgeTop          ; D039
    JSR MoveMapCamera           ; D03C
    LDA #$00                    ; D03F
    STA $01                     ; D041
    LDA $7E                     ; D043
    BPL LD04B                   ; D045
    LDA #$FF                    ; D047
    STA $01                     ; D049
LD04B:
    LDA $8C                     ; D04B
    CLC                         ; D04D
    ADC $7E                     ; D04E
    STA $8C                     ; D050
    LDA $8D                     ; D052
    ADC $01                     ; D054
    STA $8D                     ; D056
    LDA #$00                    ; D058
    STA $01                     ; D05A
    LDA $7F                     ; D05C
    BPL LD064                   ; D05E
    LDA #$FF                    ; D060
    STA $01                     ; D062
LD064:
    LDA $8E                     ; D064
    CLC                         ; D066
    ADC $7F                     ; D067
    STA $8E                     ; D069
    LDA $8F                     ; D06B
    ADC $01                     ; D06D
    STA $8F                     ; D06F
LD071:
    RTS                         ; D071
ApplyMapScroll:
    LDA $80                     ; D072
    AND #$01                    ; D074
    BEQ LD092                   ; D076
    LDA $7F                     ; D078
    CMP #$80                    ; D07A
    BCS LD092                   ; D07C
    LDA ScrollX                 ; D07E
    CLC                         ; D080
    ADC $7F                     ; D081
    STA ScrollX                 ; D083
    LSR A                       ; D085
    LSR A                       ; D086
    LSR A                       ; D087
    CMP $67                     ; D088
    BEQ LD092                   ; D08A
    LDA $87                     ; D08C
    ORA #$01                    ; D08E
    STA $87                     ; D090
LD092:
    LDA $80                     ; D092
    AND #$02                    ; D094
    BEQ LD0B2                   ; D096
    LDA $7F                     ; D098
    CMP #$80                    ; D09A
    BCC LD0B2                   ; D09C
    LDA ScrollX                 ; D09E
    CLC                         ; D0A0
    ADC $7F                     ; D0A1
    STA ScrollX                 ; D0A3
    LSR A                       ; D0A5
    LSR A                       ; D0A6
    LSR A                       ; D0A7
    CMP $67                     ; D0A8
    BEQ LD0B2                   ; D0AA
    LDA $87                     ; D0AC
    ORA #$02                    ; D0AE
    STA $87                     ; D0B0
LD0B2:
    LDA $80                     ; D0B2
    AND #$04                    ; D0B4
    BEQ LD0D8                   ; D0B6
    LDA $7E                     ; D0B8
    CMP #$80                    ; D0BA
    BCS LD0D8                   ; D0BC
    LDA ScrollY                 ; D0BE
    CLC                         ; D0C0
    ADC $7E                     ; D0C1
    CMP #$F0                    ; D0C3
    BCC LD0C9                   ; D0C5
    LDA #$00                    ; D0C7
LD0C9:
    STA ScrollY                 ; D0C9
    LSR A                       ; D0CB
    LSR A                       ; D0CC
    LSR A                       ; D0CD
    CMP $66                     ; D0CE
    BEQ LD0D8                   ; D0D0
    LDA $87                     ; D0D2
    ORA #$04                    ; D0D4
    STA $87                     ; D0D6
LD0D8:
    LDA $80                     ; D0D8
    AND #$08                    ; D0DA
    BEQ LD0FD                   ; D0DC
    LDA $7E                     ; D0DE
    CMP #$80                    ; D0E0
    BCC LD0FD                   ; D0E2
    LDA ScrollY                 ; D0E4
    CLC                         ; D0E6
    ADC $7E                     ; D0E7
    BCS LD0EE                   ; D0E9
    SEC                         ; D0EB
    SBC #$10                    ; D0EC
LD0EE:
    STA ScrollY                 ; D0EE
    LSR A                       ; D0F0
    LSR A                       ; D0F1
    LSR A                       ; D0F2
    CMP $66                     ; D0F3
    BEQ LD0FD                   ; D0F5
    LDA $87                     ; D0F7
    ORA #$08                    ; D0F9
    STA $87                     ; D0FB
LD0FD:
    RTS                         ; D0FD
MoveMapCamera:
    LDA $87                     ; D0FE
    AND #$01                    ; D100
    BEQ LD12F                   ; D102
    INC $67                     ; D104
    LDA $67                     ; D106
    AND #$1F                    ; D108
    STA $67                     ; D10A
    AND #$01                    ; D10C
    BNE LD12F                   ; D10E
    INC $63                     ; D110
    LDA $63                     ; D112
    CMP #$10                    ; D114
    BCC LD12F                   ; D116
    LDA #$00                    ; D118
    STA $63                     ; D11A
    INC $5F                     ; D11C
    LDA $0500                   ; D11E
    AND #$40                    ; D121
    BEQ LD12F                   ; D123
    LDA $5F                     ; D125
    CMP $6F                     ; D127
    BNE LD12F                   ; D129
    LDA #$00                    ; D12B
    STA $5F                     ; D12D
LD12F:
    LDA $87                     ; D12F
    AND #$02                    ; D131
    BEQ LD163                   ; D133
    DEC $67                     ; D135
    LDA $67                     ; D137
    AND #$1F                    ; D139
    STA $67                     ; D13B
    AND #$01                    ; D13D
    BEQ LD163                   ; D13F
    DEC $63                     ; D141
    LDA $63                     ; D143
    CMP #$FF                    ; D145
    BCC LD163                   ; D147
    LDA #$0F                    ; D149
    STA $63                     ; D14B
    DEC $5F                     ; D14D
    LDA $0500                   ; D14F
    AND #$40                    ; D152
    BEQ LD163                   ; D154
    LDA $5F                     ; D156
    CMP #$FF                    ; D158
    BNE LD163                   ; D15A
    LDA $6F                     ; D15C
    SEC                         ; D15E
    SBC #$01                    ; D15F
    STA $5F                     ; D161
LD163:
    LDA $87                     ; D163
    AND #$04                    ; D165
    BEQ LD198                   ; D167
    INC $66                     ; D169
    LDA $66                     ; D16B
    CMP #$1E                    ; D16D
    BNE LD173                   ; D16F
    LDA #$00                    ; D171
LD173:
    STA $66                     ; D173
    AND #$01                    ; D175
    BNE LD198                   ; D177
    INC $62                     ; D179
    LDA $62                     ; D17B
    CMP #$10                    ; D17D
    BCC LD198                   ; D17F
    LDA #$00                    ; D181
    STA $62                     ; D183
    INC $5E                     ; D185
    LDA $0500                   ; D187
    AND #$80                    ; D18A
    BEQ LD198                   ; D18C
    LDA $5E                     ; D18E
    CMP $6E                     ; D190
    BNE LD198                   ; D192
    LDA #$00                    ; D194
    STA $5E                     ; D196
LD198:
    LDA $87                     ; D198
    AND #$08                    ; D19A
    BEQ LD1D0                   ; D19C
    DEC $66                     ; D19E
    LDA $66                     ; D1A0
    CMP #$FF                    ; D1A2
    BNE LD1A8                   ; D1A4
    LDA #$1D                    ; D1A6
LD1A8:
    STA $66                     ; D1A8
    AND #$01                    ; D1AA
    BEQ LD1D0                   ; D1AC
    DEC $62                     ; D1AE
    LDA $62                     ; D1B0
    CMP #$FF                    ; D1B2
    BCC LD1D0                   ; D1B4
    LDA #$0F                    ; D1B6
    STA $62                     ; D1B8
    DEC $5E                     ; D1BA
    LDA $0500                   ; D1BC
    AND #$80                    ; D1BF
    BEQ LD1D0                   ; D1C1
    LDA $5E                     ; D1C3
    CMP #$FF                    ; D1C5
    BNE LD1D0                   ; D1C7
    LDA $6E                     ; D1C9
    SEC                         ; D1CB
    SBC #$01                    ; D1CC
    STA $5E                     ; D1CE
LD1D0:
    RTS                         ; D1D0
DrawMapEdgeRight:
    LDA $87                     ; D1D1
    AND #$01                    ; D1D3
    BEQ LD20F                   ; D1D5
    LDA $5E                     ; D1D7
    STA $60                     ; D1D9
    LDA $5F                     ; D1DB
    STA $61                     ; D1DD
    LDA $62                     ; D1DF
    STA $64                     ; D1E1
    LDA $63                     ; D1E3
    CLC                         ; D1E5
    ADC #$10                    ; D1E6
    CMP #$10                    ; D1E8
    BCC LD1FD                   ; D1EA
    INC $61                     ; D1EC
    PHA                         ; D1EE
    LDA $61                     ; D1EF
    CMP $6F                     ; D1F1
    BNE LD1F9                   ; D1F3
    LDA #$00                    ; D1F5
    STA $61                     ; D1F7
LD1F9:
    PLA                         ; D1F9
    SEC                         ; D1FA
    SBC #$10                    ; D1FB
LD1FD:
    STA $65                     ; D1FD
    LDA $66                     ; D1FF
    STA $68                     ; D201
    LDA $67                     ; D203
    CLC                         ; D205
    ADC #$20                    ; D206
    AND #$1F                    ; D208
    STA $69                     ; D20A
    JSR BuildMapColumn          ; D20C
LD20F:
    RTS                         ; D20F
DrawMapEdgeLeft:
    LDA $87                     ; D210
    AND #$02                    ; D212
    BEQ LD231                   ; D214
    LDA $5E                     ; D216
    STA $60                     ; D218
    LDA $5F                     ; D21A
    STA $61                     ; D21C
    LDA $62                     ; D21E
    STA $64                     ; D220
    LDA $63                     ; D222
    STA $65                     ; D224
    LDA $66                     ; D226
    STA $68                     ; D228
    LDA $67                     ; D22A
    STA $69                     ; D22C
    JSR BuildMapColumn          ; D22E
LD231:
    RTS                         ; D231
DrawMapEdgeBottom:
    LDA $87                     ; D232
    AND #$04                    ; D234
    BEQ LD275                   ; D236
    LDA $5E                     ; D238
    STA $60                     ; D23A
    LDA $5F                     ; D23C
    STA $61                     ; D23E
    LDA $62                     ; D240
    CLC                         ; D242
    ADC #$0F                    ; D243
    CMP #$10                    ; D245
    BCC LD25A                   ; D247
    INC $60                     ; D249
    PHA                         ; D24B
    LDA $60                     ; D24C
    CMP $6E                     ; D24E
    BNE LD256                   ; D250
    LDA #$00                    ; D252
    STA $60                     ; D254
LD256:
    PLA                         ; D256
    SEC                         ; D257
    SBC #$10                    ; D258
LD25A:
    STA $64                     ; D25A
    LDA $63                     ; D25C
    STA $65                     ; D25E
    LDA $66                     ; D260
    CLC                         ; D262
    ADC #$1E                    ; D263
    CMP #$1E                    ; D265
    BCC LD26C                   ; D267
    SEC                         ; D269
    SBC #$1E                    ; D26A
LD26C:
    STA $68                     ; D26C
    LDA $67                     ; D26E
    STA $69                     ; D270
    JSR BuildMapRow             ; D272
LD275:
    RTS                         ; D275
DrawMapEdgeTop:
    LDA $87                     ; D276
    AND #$08                    ; D278
    BEQ LD297                   ; D27A
    LDA $5E                     ; D27C
    STA $60                     ; D27E
    LDA $5F                     ; D280
    STA $61                     ; D282
    LDA $62                     ; D284
    STA $64                     ; D286
    LDA $63                     ; D288
    STA $65                     ; D28A
    LDA $66                     ; D28C
    STA $68                     ; D28E
    LDA $67                     ; D290
    STA $69                     ; D292
    JSR BuildMapRow             ; D294
LD297:
    RTS                         ; D297
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA $0500                   ; D298
    AND #$40                    ; D29B
    BNE LD2DC                   ; D29D
    LDA $7F                     ; D29F
    CMP #$80                    ; D2A1
    BCS LD2BE                   ; D2A3
    LDA #$10                    ; D2A5
    STA $0F                     ; D2A7
    JSR CheckMapRightEdge       ; D2A9
    BCC LD2BE                   ; D2AC
    LDA ScrollX                 ; D2AE
    AND #$0F                    ; D2B0
    BEQ LD2BA                   ; D2B2
    LDA $80                     ; D2B4
    AND #$01                    ; D2B6
    BNE LD2BE                   ; D2B8
LD2BA:
    LDA #$00                    ; D2BA
    STA $7F                     ; D2BC
LD2BE:
    LDA $7F                     ; D2BE
    CMP #$80                    ; D2C0
    BCC LD2DC                   ; D2C2
    LDA $5F                     ; D2C4
    BNE LD2DC                   ; D2C6
    LDA $63                     ; D2C8
    BNE LD2DC                   ; D2CA
    LDA ScrollX                 ; D2CC
    AND #$0F                    ; D2CE
    BEQ LD2D8                   ; D2D0
    LDA $80                     ; D2D2
    AND #$02                    ; D2D4
    BNE LD2DC                   ; D2D6
LD2D8:
    LDA #$00                    ; D2D8
    STA $7F                     ; D2DA
LD2DC:
    LDA $0500                   ; D2DC
    AND #$80                    ; D2DF
    BNE LD320                   ; D2E1
    LDA $7E                     ; D2E3
    CMP #$80                    ; D2E5
    BCS LD302                   ; D2E7
    LDA #$0F                    ; D2E9
    STA $0F                     ; D2EB
    JSR CheckMapBottomEdge      ; D2ED
    BCC LD302                   ; D2F0
    LDA ScrollY                 ; D2F2
    AND #$0F                    ; D2F4
    BEQ LD2FE                   ; D2F6
    LDA $80                     ; D2F8
    AND #$04                    ; D2FA
    BNE LD302                   ; D2FC
LD2FE:
    LDA #$00                    ; D2FE
    STA $7E                     ; D300
LD302:
    LDA $7E                     ; D302
    CMP #$80                    ; D304
    BCC LD320                   ; D306
    LDA $5E                     ; D308
    BNE LD320                   ; D30A
    LDA $62                     ; D30C
    BNE LD320                   ; D30E
    LDA ScrollY                 ; D310
    AND #$0F                    ; D312
    BEQ LD31C                   ; D314
    LDA $80                     ; D316
    AND #$08                    ; D318
    BNE LD320                   ; D31A
LD31C:
    LDA #$00                    ; D31C
    STA $7E                     ; D31E
LD320:
    RTS                         ; D320
GetMapScreenInfo:
    LDA $60                     ; D321
    STA $00                     ; D323
    LDA $6F                     ; D325
    STA $01                     ; D327
    JSR Multiply8x8             ; D329
    LDA $02                     ; D32C
    CLC                         ; D32E
    ADC $61                     ; D32F
    TAY                         ; D331
    LDA ($7A),Y                 ; D332
    RTS                         ; D334
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA $0500                   ; D335
    AND #$40                    ; D338
    BNE LD3AB                   ; D33A
    LDA $7F                     ; D33C
    CMP #$80                    ; D33E
    BCS LD375                   ; D340
    LDA $69                     ; D342
    AND #$01                    ; D344
    BEQ LD375                   ; D346
    LDA ScrollX                 ; D348
    CLC                         ; D34A
    ADC $7F                     ; D34B
    LSR A                       ; D34D
    LSR A                       ; D34E
    LSR A                       ; D34F
    CMP $69                     ; D350
    BEQ LD375                   ; D352
    LDA #$11                    ; D354
    STA $0F                     ; D356
    JSR CheckMapRightEdge       ; D358
    BCS LD36C                   ; D35B
    LDA $65                     ; D35D
    CMP #$0F                    ; D35F
    BCC LD375                   ; D361
    INC $61                     ; D363
    JSR GetMapScreenInfo        ; D365
    AND #$01                    ; D368
    BNE LD375                   ; D36A
LD36C:
    LDA #$08                    ; D36C
    SEC                         ; D36E
    SBC ScrollX                 ; D36F
    AND #$07                    ; D371
    STA $7F                     ; D373
LD375:
    LDA $7F                     ; D375
    CMP #$80                    ; D377
    BCC LD3AB                   ; D379
    LDA $69                     ; D37B
    AND #$01                    ; D37D
    BNE LD3AB                   ; D37F
    LDA ScrollX                 ; D381
    CLC                         ; D383
    ADC $7F                     ; D384
    LSR A                       ; D386
    LSR A                       ; D387
    LSR A                       ; D388
    CMP $69                     ; D389
    BEQ LD3AB                   ; D38B
    LDA $61                     ; D38D
    ORA $65                     ; D38F
    BEQ LD3A0                   ; D391
    LDA $65                     ; D393
    BNE LD3AB                   ; D395
    DEC $61                     ; D397
    JSR GetMapScreenInfo        ; D399
    AND #$02                    ; D39C
    BNE LD3AB                   ; D39E
LD3A0:
    LDA ScrollX                 ; D3A0
    AND #$07                    ; D3A2
    EOR #$FF                    ; D3A4
    CLC                         ; D3A6
    ADC #$01                    ; D3A7
    STA $7F                     ; D3A9
LD3AB:
    LDA $0500                   ; D3AB
    AND #$80                    ; D3AE
    BNE LD421                   ; D3B0
    LDA $7E                     ; D3B2
    CMP #$80                    ; D3B4
    BCS LD3EB                   ; D3B6
    LDA $68                     ; D3B8
    AND #$01                    ; D3BA
    BEQ LD3EB                   ; D3BC
    LDA ScrollY                 ; D3BE
    CLC                         ; D3C0
    ADC $7E                     ; D3C1
    LSR A                       ; D3C3
    LSR A                       ; D3C4
    LSR A                       ; D3C5
    CMP $68                     ; D3C6
    BEQ LD3EB                   ; D3C8
    LDA #$10                    ; D3CA
    STA $0F                     ; D3CC
    JSR CheckMapBottomEdge      ; D3CE
    BCS LD3E2                   ; D3D1
    LDA $64                     ; D3D3
    CMP #$0E                    ; D3D5
    BCC LD3EB                   ; D3D7
    INC $60                     ; D3D9
    JSR GetMapScreenInfo        ; D3DB
    AND #$04                    ; D3DE
    BNE LD3EB                   ; D3E0
LD3E2:
    LDA #$08                    ; D3E2
    SEC                         ; D3E4
    SBC ScrollY                 ; D3E5
    AND #$07                    ; D3E7
    STA $7E                     ; D3E9
LD3EB:
    LDA $7E                     ; D3EB
    CMP #$80                    ; D3ED
    BCC LD421                   ; D3EF
    LDA $68                     ; D3F1
    AND #$01                    ; D3F3
    BNE LD421                   ; D3F5
    LDA ScrollY                 ; D3F7
    CLC                         ; D3F9
    ADC $7E                     ; D3FA
    LSR A                       ; D3FC
    LSR A                       ; D3FD
    LSR A                       ; D3FE
    CMP $68                     ; D3FF
    BEQ LD421                   ; D401
    LDA $60                     ; D403
    ORA $64                     ; D405
    BEQ LD416                   ; D407
    LDA $64                     ; D409
    BNE LD421                   ; D40B
    DEC $60                     ; D40D
    JSR GetMapScreenInfo        ; D40F
    AND #$08                    ; D412
    BNE LD421                   ; D414
LD416:
    LDA ScrollY                 ; D416
    AND #$07                    ; D418
    EOR #$FF                    ; D41A
    CLC                         ; D41C
    ADC #$01                    ; D41D
    STA $7E                     ; D41F
LD421:
    RTS                         ; D421
UpdateScreenScrollFlags:
    LDA $5E                     ; D422
    STA $60                     ; D424
    LDA $5F                     ; D426
    STA $61                     ; D428
    LDA $62                     ; D42A
    STA $64                     ; D42C
    LDA $63                     ; D42E
    STA $65                     ; D430
    LDA $66                     ; D432
    STA $68                     ; D434
    LDA $67                     ; D436
    STA $69                     ; D438
    LDA $80                     ; D43A
    AND #$50                    ; D43C
    BNE LD47E                   ; D43E
    LDA $64                     ; D440
    BNE LD45F                   ; D442
    LDA $68                     ; D444
    AND #$01                    ; D446
    BNE LD45F                   ; D448
    LDA ScrollY                 ; D44A
    AND #$07                    ; D44C
    BNE LD45F                   ; D44E
    LDA $80                     ; D450
    AND #$03                    ; D452
    STA $80                     ; D454
    JSR GetMapScreenInfo        ; D456
    AND #$0C                    ; D459
    ORA $80                     ; D45B
    STA $80                     ; D45D
LD45F:
    LDA $65                     ; D45F
    BNE LD47E                   ; D461
    LDA $69                     ; D463
    AND #$01                    ; D465
    BNE LD47E                   ; D467
    LDA ScrollX                 ; D469
    AND #$07                    ; D46B
    BNE LD47E                   ; D46D
    LDA $80                     ; D46F
    AND #$0C                    ; D471
    STA $80                     ; D473
    JSR GetMapScreenInfo        ; D475
    AND #$03                    ; D478
    ORA $80                     ; D47A
    STA $80                     ; D47C
LD47E:
    RTS                         ; D47E
CheckMapRightEdge:
    LDA $5F                     ; D47F
    STA $00                     ; D481
    LDA #$00                    ; D483
    STA $01                     ; D485
    ASL $00                     ; D487
    ROL $01                     ; D489
    ASL $00                     ; D48B
    ROL $01                     ; D48D
    ASL $00                     ; D48F
    ROL $01                     ; D491
    ASL $00                     ; D493
    ROL $01                     ; D495
    LDA $00                     ; D497
    CLC                         ; D499
    ADC $63                     ; D49A
    STA $00                     ; D49C
    LDA $01                     ; D49E
    ADC #$00                    ; D4A0
    STA $01                     ; D4A2
    LDA $00                     ; D4A4
    CLC                         ; D4A6
    ADC $0F                     ; D4A7
    STA $00                     ; D4A9
    LDA $01                     ; D4AB
    ADC #$00                    ; D4AD
    STA $01                     ; D4AF
    LDA $00                     ; D4B1
    SEC                         ; D4B3
    SBC $90                     ; D4B4
    LDA $01                     ; D4B6
    SBC $91                     ; D4B8
    RTS                         ; D4BA
CheckMapBottomEdge:
    LDA $5E                     ; D4BB
    STA $00                     ; D4BD
    LDA #$00                    ; D4BF
    STA $01                     ; D4C1
    ASL $00                     ; D4C3
    ROL $01                     ; D4C5
    ASL $00                     ; D4C7
    ROL $01                     ; D4C9
    ASL $00                     ; D4CB
    ROL $01                     ; D4CD
    ASL $00                     ; D4CF
    ROL $01                     ; D4D1
    LDA $00                     ; D4D3
    CLC                         ; D4D5
    ADC $62                     ; D4D6
    STA $00                     ; D4D8
    LDA $01                     ; D4DA
    ADC #$00                    ; D4DC
    STA $01                     ; D4DE
    LDA $00                     ; D4E0
    CLC                         ; D4E2
    ADC $0F                     ; D4E3
    STA $00                     ; D4E5
    LDA $01                     ; D4E7
    ADC #$00                    ; D4E9
    STA $01                     ; D4EB
    LDA $00                     ; D4ED
    SEC                         ; D4EF
    SBC $70                     ; D4F0
    LDA $01                     ; D4F2
    SBC $71                     ; D4F4
    RTS                         ; D4F6
SetMetatileAttribute:
    LDA $68                     ; D4F7
    AND #$1C                    ; D4F9
    ASL A                       ; D4FB
    ASL A                       ; D4FC
    ASL A                       ; D4FD
    ORA $69                     ; D4FE
    LSR A                       ; D500
    LSR A                       ; D501
    TAX                         ; D502
    LDA $69                     ; D503
    AND #$02                    ; D505
    LSR A                       ; D507
    LSR A                       ; D508
    PHP                         ; D509
    LDA $68                     ; D50A
    AND #$02                    ; D50C
    LSR A                       ; D50E
    PLP                         ; D50F
    ROL A                       ; D510
    ASL A                       ; D511
    ASL A                       ; D512
    LDY #$04                    ; D513
    CLC                         ; D515
    ADC ($04),Y                 ; D516
    TAY                         ; D518
    LDA $0140,X                 ; D519
    AND LD565,Y                 ; D51C
    ORA LD555,Y                 ; D51F
    STA $0140,X                 ; D522
    RTS                         ; D525
SetMetatileAttribute_2:
    LDA $68                     ; D526
    AND #$1C                    ; D528
    ASL A                       ; D52A
    ASL A                       ; D52B
    ASL A                       ; D52C
    ORA $69                     ; D52D
    LSR A                       ; D52F
    LSR A                       ; D530
    TAX                         ; D531
    LDA $69                     ; D532
    AND #$02                    ; D534
    LSR A                       ; D536
    LSR A                       ; D537
    PHP                         ; D538
    LDA $68                     ; D539
    AND #$02                    ; D53B
    LSR A                       ; D53D
    PLP                         ; D53E
    ROL A                       ; D53F
    ASL A                       ; D540
    ASL A                       ; D541
    LDY #$04                    ; D542
    CLC                         ; D544
    ADC ($04),Y                 ; D545
    TAY                         ; D547
    LDA $0140,X                 ; D548
    AND LD565,Y                 ; D54B
    ORA LD555,Y                 ; D54E
    STA $0140,X                 ; D551
    RTS                         ; D554
LD555:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD565:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD575:
    RTS                         ; D575
SpawnMapObjects:
; when $87 = $80: read the 16-byte map object entry $0E00 into the record at $0E02; while its position equals the camera, SpawnMapObjectByClass and take the next
    LDA $87                     ; D576
    CMP #$80                    ; D578
    BNE LD575                   ; D57A
    LDA $81                     ; D57C
    STA Addr8000Bank            ; D57E
    JSR MapRom8000              ; D580
LD583:
    LDA $5C                     ; D583
    ASL A                       ; D585
    TAY                         ; D586
    LDA LC48F,Y                 ; D587
    STA $02                     ; D58A
    LDA LC48F+1,Y               ; D58C
    STA $03                     ; D58F
    BCC LD59D                   ; D591
    LDA LC58D+2,Y               ; D593
    STA $02                     ; D596
    LDA LC590,Y                 ; D598
    STA $03                     ; D59B
LD59D:
    LDY #$04                    ; D59D
    LDA ($02),Y                 ; D59F
    STA $04                     ; D5A1
    INY                         ; D5A3
    LDA ($02),Y                 ; D5A4
    STA $05                     ; D5A6
    LDA $0E00                   ; D5A8
    STA $00                     ; D5AB
    LDA #$00                    ; D5AD
    STA $01                     ; D5AF
    ASL $00                     ; D5B1
    ROL $01                     ; D5B3
    ASL $00                     ; D5B5
    ROL $01                     ; D5B7
    ASL $00                     ; D5B9
    ROL $01                     ; D5BB
    ASL $00                     ; D5BD
    ROL $01                     ; D5BF
    LDA $04                     ; D5C1
    CLC                         ; D5C3
    ADC $00                     ; D5C4
    STA $02                     ; D5C6
    LDA $05                     ; D5C8
    ADC $01                     ; D5CA
    STA $03                     ; D5CC
    LDY #$00                    ; D5CE
    LDA ($02),Y                 ; D5D0
    CMP #$FF                    ; D5D2
    BNE LD5D7                   ; D5D4
    RTS                         ; D5D6
LD5D7:
    STA $0E02                   ; D5D7
    INY                         ; D5DA
    LDA ($02),Y                 ; D5DB
    STA $0E03                   ; D5DD
    INY                         ; D5E0
    LDA ($02),Y                 ; D5E1
    STA $0E04                   ; D5E3
    INY                         ; D5E6
    LDA ($02),Y                 ; D5E7
    STA $0E05                   ; D5E9
    INY                         ; D5EC
    LDA ($02),Y                 ; D5ED
    STA $0E06                   ; D5EF
    INY                         ; D5F2
    LDA ($02),Y                 ; D5F3
    STA $0E07                   ; D5F5
    INY                         ; D5F8
    LDA ($02),Y                 ; D5F9
    STA $0E08                   ; D5FB
    INY                         ; D5FE
    LDA ($02),Y                 ; D5FF
    STA $0E09                   ; D601
    INY                         ; D604
    LDA ($02),Y                 ; D605
    STA $0E0A                   ; D607
    INY                         ; D60A
    LDA ($02),Y                 ; D60B
    STA $0E0B                   ; D60D
    INY                         ; D610
    LDA ($02),Y                 ; D611
    STA $0E0C                   ; D613
    INY                         ; D616
    LDA ($02),Y                 ; D617
    STA $0E0D                   ; D619
    INY                         ; D61C
    LDA ($02),Y                 ; D61D
    STA $0E0E                   ; D61F
    INY                         ; D622
    LDA ($02),Y                 ; D623
    STA $0E0F                   ; D625
    INY                         ; D628
    LDA ($02),Y                 ; D629
    STA $0E10                   ; D62B
    INY                         ; D62E
    LDA ($02),Y                 ; D62F
    STA $0E11                   ; D631
    LDA $0E06                   ; D634
    SEC                         ; D637
    SBC $8C                     ; D638
    LDA $0E07                   ; D63A
    SBC $8D                     ; D63D
    BNE LD65F                   ; D63F
    LDA $0E08                   ; D641
    SEC                         ; D644
    SBC $8E                     ; D645
    LDA $0E09                   ; D647
    SBC $8F                     ; D64A
    BNE LD65F                   ; D64C
    LDA $0E0A                   ; D64E
    AND #$3F                    ; D651
    STA $0E0A                   ; D653
    JSR SpawnMapObjectByClass   ; D656
    INC $0E00                   ; D659
    JMP LD583                   ; D65C
LD65F:
    RTS                         ; D65F
SpawnMapObjectByClass:
; JumpTableA on bits 4-5 of $0E0A: spawn the record in slots 1-6, 22-23 or 7-9
    LDA $0E0A                   ; D660
    AND #$30                    ; D663
    LSR A                       ; D665
    LSR A                       ; D666
    LSR A                       ; D667
    LSR A                       ; D668
    JSR JumpTableA              ; D669
    .word SpawnMapObjectSlots1to6; D66C
    .word SpawnMapObjectSlots22to23; D66E
    .word SpawnMapObjectSlots22to23; D670
    .word SpawnMapObjectSlots7to9; D672
SpawnMapObjectSlots1to6:
; $0E0A &= $0F, EmptyRoutine, SpawnObjectSlots1to6
    LDA $0E0A                   ; D674
    AND #$0F                    ; D677
    STA $0E0A                   ; D679
    LDA #$02                    ; D67C
    STA $04                     ; D67E
    LDA #$0E                    ; D680
    STA $05                     ; D682
    JSR EmptyRoutine            ; D684
    JSR SpawnObjectSlots1to6    ; D687
    RTS                         ; D68A
SpawnMapObjectSlots22to23:
; $0E0A &= $3F, EmptyRoutine, SpawnObjectSlots22to23
    LDA $0E0A                   ; D68B
    AND #$3F                    ; D68E
    STA $0E0A                   ; D690
    LDA #$02                    ; D693
    STA $04                     ; D695
    LDA #$0E                    ; D697
    STA $05                     ; D699
    JSR EmptyRoutine            ; D69B
    JSR SpawnObjectSlots22to23  ; D69E
    RTS                         ; D6A1
SpawnMapObjectSlots7to9:
; $0E0A &= $0F, EmptyRoutine, SpawnObjectSlots7to9
    LDA $0E0A                   ; D6A2
    AND #$0F                    ; D6A5
    STA $0E0A                   ; D6A7
    LDA #$02                    ; D6AA
    STA $04                     ; D6AC
    LDA #$0E                    ; D6AE
    STA $05                     ; D6B0
    JSR EmptyRoutine            ; D6B2
    JSR SpawnObjectSlots7to9    ; D6B5
    RTS                         ; D6B8
HitCenterOfX:
    JSR HitCenterYOfX           ; D6B9
    JSR HitCenterXOfX           ; D6BC
    RTS                         ; D6BF
HitCenterYOfX:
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
HitCenterXOfX:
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
HitCenterOfY:
    JSR HitCenterYOfY           ; D710
    JSR HitCenterXOfY           ; D713
    RTS                         ; D716
HitCenterYOfY:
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
HitCenterXOfY:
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
RecordHit:
; X and Y collided: hit flags $09E0 of each = partner | $40, HP $09B0 of each -= damage $09C0 of the other (unless HP is $FF)
    TXA                         ; D7CA
    ORA #$40                    ; D7CB
    STA $0AD0,Y                 ; D7CD
    TYA                         ; D7D0
    ORA #$40                    ; D7D1
    STA $0AD0,X                 ; D7D3
    LDA $0A88,X                 ; D7D6
    CMP #$FF                    ; D7D9
    BEQ LD7E8                   ; D7DB
    SEC                         ; D7DD
    SBC $0AA0,Y                 ; D7DE
    BCS LD7E5                   ; D7E1
    LDA #$00                    ; D7E3
LD7E5:
    STA $0A88,X                 ; D7E5
LD7E8:
    LDA $0A88,Y                 ; D7E8
    CMP #$FF                    ; D7EB
    BEQ LD7FA                   ; D7ED
    SEC                         ; D7EF
    SBC $0AA0,X                 ; D7F0
    BCS LD7F7                   ; D7F3
    LDA #$00                    ; D7F5
LD7F7:
    STA $0A88,Y                 ; D7F7
LD7FA:
    RTS                         ; D7FA
CheckHitsSlot0With13to21:
; object 0 (if $0AB8 & $0F) against objects 13-21 on alternate frames: HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$00                    ; D7FB
LD7FD:
    LDA $0AB8,X                 ; D7FD
    AND #$0F                    ; D800
    BEQ LD827                   ; D802
    JSR HitCenterOfX            ; D804
    LDY #$0D                    ; D807
LD809:
    TYA                         ; D809
    EOR FrameCounter            ; D80A
    AND #$01                    ; D80C
    BNE LD822                   ; D80E
    LDA $0AB8,Y                 ; D810
    AND #$0F                    ; D813
    BEQ LD822                   ; D815
    JSR HitCenterOfY            ; D817
    JSR TestHitOverlap          ; D81A
    BCC LD822                   ; D81D
    JSR RecordHit               ; D81F
LD822:
    INY                         ; D822
    CPY #$16                    ; D823
    BNE LD809                   ; D825
LD827:
    INX                         ; D827
    CPX #$01                    ; D828
    BNE LD7FD                   ; D82A
    RTS                         ; D82C
    LDX #$00                    ; D82D
LD82F:
    LDA $0AB8,X                 ; D82F
    AND #$0F                    ; D832
    BEQ LD859                   ; D834
    JSR HitCenterOfX            ; D836
    LDY #$01                    ; D839
LD83B:
    TYA                         ; D83B
    EOR FrameCounter            ; D83C
    AND #$01                    ; D83E
    BNE LD854                   ; D840
    LDA $0AB8,Y                 ; D842
    AND #$0F                    ; D845
    BEQ LD854                   ; D847
    JSR HitCenterOfY            ; D849
    JSR TestHitOverlap          ; D84C
    BCC LD854                   ; D84F
    JSR RecordHit               ; D851
LD854:
    INY                         ; D854
    CPY #$07                    ; D855
    BNE LD83B                   ; D857
LD859:
    INX                         ; D859
    CPX #$01                    ; D85A
    BNE LD82F                   ; D85C
    RTS                         ; D85E
    LDX #$00                    ; D85F
LD861:
    LDA $0AB8,X                 ; D861
    AND #$0F                    ; D864
    BEQ LD88B                   ; D866
    JSR HitCenterOfX            ; D868
    LDY #$07                    ; D86B
LD86D:
    TYA                         ; D86D
    EOR FrameCounter            ; D86E
    AND #$01                    ; D870
    BNE LD886                   ; D872
    LDA $0AB8,Y                 ; D874
    AND #$0F                    ; D877
    BEQ LD886                   ; D879
    JSR HitCenterOfY            ; D87B
    JSR TestHitOverlap          ; D87E
    BCC LD886                   ; D881
    JSR RecordHit               ; D883
LD886:
    INY                         ; D886
    CPY #$0A                    ; D887
    BNE LD86D                   ; D889
LD88B:
    INX                         ; D88B
    CPX #$01                    ; D88C
    BNE LD861                   ; D88E
    RTS                         ; D890
CheckHitsSlots1to6With10to12:
; same test, objects 1-6 against objects 10-12
    LDX #$01                    ; D891
LD893:
    LDA $0AB8,X                 ; D893
    AND #$0F                    ; D896
    BEQ LD8BD                   ; D898
    JSR HitCenterOfX            ; D89A
    LDY #$0A                    ; D89D
LD89F:
    TYA                         ; D89F
    EOR FrameCounter            ; D8A0
    AND #$01                    ; D8A2
    BNE LD8B8                   ; D8A4
    LDA $0AB8,Y                 ; D8A6
    AND #$0F                    ; D8A9
    BEQ LD8B8                   ; D8AB
    JSR HitCenterOfY            ; D8AD
    JSR TestHitOverlap          ; D8B0
    BCC LD8B8                   ; D8B3
    JSR RecordHit               ; D8B5
LD8B8:
    INY                         ; D8B8
    CPY #$0D                    ; D8B9
    BNE LD89F                   ; D8BB
LD8BD:
    INX                         ; D8BD
    CPX #$07                    ; D8BE
    BNE LD893                   ; D8C0
    RTS                         ; D8C2
    LDX #$01                    ; D8C3
LD8C5:
    LDA $0AB8,X                 ; D8C5
    AND #$0F                    ; D8C8
    BEQ LD8EF                   ; D8CA
    JSR HitCenterOfX            ; D8CC
    LDY #$07                    ; D8CF
LD8D1:
    TYA                         ; D8D1
    EOR FrameCounter            ; D8D2
    AND #$01                    ; D8D4
    BNE LD8EA                   ; D8D6
    LDA $0AB8,Y                 ; D8D8
    AND #$0F                    ; D8DB
    BEQ LD8EA                   ; D8DD
    JSR HitCenterOfY            ; D8DF
    JSR TestHitOverlap          ; D8E2
    BCC LD8EA                   ; D8E5
    JSR RecordHit               ; D8E7
LD8EA:
    INY                         ; D8EA
    CPY #$0A                    ; D8EB
    BNE LD8D1                   ; D8ED
LD8EF:
    INX                         ; D8EF
    CPX #$07                    ; D8F0
    BNE LD8C5                   ; D8F2
    RTS                         ; D8F4
    .byte $A2,$00,$BD,$B8,$0A,$29,$0F,$F0,$2E,$A9,$FF,$9D,$D0,$0D,$20,$B9
    .byte $D6,$A0,$16,$B9,$B8,$0A,$29,$0F,$F0,$18,$A9,$FF,$99,$D0,$0D,$20
    .byte $10,$D7,$20,$67,$D7,$90,$0B,$20,$CA,$D7,$98,$9D,$D0,$0D,$8A,$99
    .byte $D0,$0D,$C8,$C0,$18,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clear bit 6 of the hit flags $0AD0 for all 24 objects
    LDX #$00                    ; D932
LD934:
    LDA $0AD0,X                 ; D934
    AND #$40                    ; D937
    BEQ LD943                   ; D939
    LDA $0AD0,X                 ; D93B
    AND #$BF                    ; D93E
    STA $0AD0,X                 ; D940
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
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$B0,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$98,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D985
    ROR $00                     ; D987
    LSR $01                     ; D989
    ROR $00                     ; D98B
    LSR $01                     ; D98D
    ROR $00                     ; D98F
    LDA $00                     ; D991
    STA $0550                   ; D993
    RTS                         ; D996
    .incbin "baserom.bin", $3AD997, $0669   ; never accessed in recorded play
