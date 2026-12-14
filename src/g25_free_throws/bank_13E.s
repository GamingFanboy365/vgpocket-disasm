; Free Throws -- bank $13E, file $27C000-$27DFFF, CPU $C000-$DFFF
; code 4877 bytes, CPU data 172, graphics 0, untouched 6860
.segment "BANK_13E"

    .incbin "baserom.bin", $27C000, $0401   ; never accessed in recorded play
LC401:
    .addr LC403                 ; C401
LC403:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC40F                 ; C40D
LC40F:
    .byte $0E,$00,$27,$00,$04,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0C,$00,$20,$00,$1C,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $11,$00,$37,$00,$16,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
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
    LDA PadHeld                 ; C4C4
    AND #$03                    ; C4C6
    BEQ LC4CD                   ; C4C8
    JSR RandomNext              ; C4CA
LC4CD:
    LDA StateMajor              ; C4CD
    LSR A                       ; C4CF
    LSR A                       ; C4D0
    LSR A                       ; C4D1
    LSR A                       ; C4D2
    JSR JumpTableA              ; C4D3
    .word StateMajor0           ; C4D6
    .word StateMajor1           ; C4D8
    .word StateMajor2           ; C4DA
    .word StateMajor3           ; C4DC
    .word StateMajor4           ; C4DE
    .word StateMajor5           ; C4E0
    .word StateMajor6           ; C4E2
StateMajor0:
    JSR ResetRecord             ; C4E4
    LDA #$A0                    ; C4E7
    STA PPUCTRL_Shadow          ; C4E9
    LDA PPUMASK_Shadow          ; C4EB
    ORA #$1E                    ; C4ED
    STA PPUMASK_Shadow          ; C4EF
    LDA #$40                    ; C4F1
    STA Reg2010_Shadow          ; C4F3
    JSR ClearAllObjects         ; C4F5
    LDA #$10                    ; C4F8
    JSR SetStateMajor           ; C4FA
    LDA #$FE                    ; C4FD
LC4FF:
    STA $0CDF                   ; C4FF
LC502:
    RTS                         ; C502
StateMajor1:
    LDA #$20                    ; C503
    JSR SetStateMajor           ; C505
    RTS                         ; C508
StateMajor2:
    JSR ResetRoundVars          ; C509
    LDA #$40                    ; C50C
    JSR SetStateMajor           ; C50E
    RTS                         ; C511
StateMajor3:
    RTS                         ; C512
StateMajor4:
    LDA #$06                    ; C513
    STA AddrA000Bank            ; C515
    JSR MapRomA000              ; C517
    JSR DispatchGameState       ; C51A
    RTS                         ; C51D
StateMajor5:
    RTS                         ; C51E
StateMajor6:
    RTS                         ; C51F
ResetRecord:
; StateMajor0: zeroes $0585-$058A and sets the record $05A1 to 20
    LDA #$00                    ; C520
    STA $0585                   ; C522
    STA $0586                   ; C525
    STA $0587                   ; C528
    STA $0588                   ; C52B
    STA $0589                   ; C52E
    STA $058A                   ; C531
    LDA #$14                    ; C534
    STA $05A1                   ; C536
    RTS                         ; C539
ResetRoundVars:
; StateMajor2: $0592 = 4, zeroes $0571, $057F-$0584 and $0599, time $059F = 60, hits $05A0 = 0
    LDA #$04                    ; C53A
    STA $0592                   ; C53C
    LDA #$00                    ; C53F
    STA $0571                   ; C541
    LDA #$00                    ; C544
    STA $057F                   ; C546
    STA $0580                   ; C549
    STA $0581                   ; C54C
    STA $0582                   ; C54F
    STA $0583                   ; C552
    STA $0584                   ; C555
    LDA #$00                    ; C558
    STA $0599                   ; C55A
    LDA #$3C                    ; C55D
    STA $059F                   ; C55F
    LDA #$00                    ; C562
    STA $05A0                   ; C564
    RTS                         ; C567
LoadStage:
    LDA #$00                    ; C568
    STA $87                     ; C56A
    LDA PPUCTRL_Shadow          ; C56C
    AND #$7F                    ; C56E
    STA PPUCTRL                 ; C570
    LDA PPUMASK_Shadow          ; C573
    AND #$F7                    ; C575
    AND #$EF                    ; C577
    STA PPUMASK                 ; C579
    JSR ClearPaletteBuffer      ; C57C
    JSR WaitVBlankStart         ; C57F
    JSR UploadPalette           ; C582
    LDA Reg4106_Shadow          ; C585
    STA VT_4106                 ; C587
    LDA $52                     ; C58A
    ASL A                       ; C58C
    TAY                         ; C58D
LC58E:
    LDA LC401,Y                 ; C58E
    STA $04                     ; C591
    LDA LC401+1,Y               ; C593
    STA $05                     ; C596
    BCC LC5A4                   ; C598
    LDA LC4FF+2,Y               ; C59A
    STA $04                     ; C59D
    LDA LC502,Y                 ; C59F
    STA $05                     ; C5A2
LC5A4:
    LDY #$00                    ; C5A4
    LDA ($04),Y                 ; C5A6
    STA $4A                     ; C5A8
    INY                         ; C5AA
    LDA ($04),Y                 ; C5AB
    STA $4B                     ; C5AD
    INY                         ; C5AF
    LDA ($04),Y                 ; C5B0
    STA $57                     ; C5B2
    INY                         ; C5B4
    LDA ($04),Y                 ; C5B5
    STA $56                     ; C5B7
    INY                         ; C5B9
    LDA ($04),Y                 ; C5BA
    STA $4C                     ; C5BC
    INY                         ; C5BE
    LDA ($04),Y                 ; C5BF
    STA $4D                     ; C5C1
    INY                         ; C5C3
    LDA ($04),Y                 ; C5C4
    STA $53                     ; C5C6
    INY                         ; C5C8
    LDA ($04),Y                 ; C5C9
    STA $54                     ; C5CB
    INY                         ; C5CD
    LDA ($04),Y                 ; C5CE
    STA $4E                     ; C5D0
    INY                         ; C5D2
    LDA ($04),Y                 ; C5D3
    STA $4F                     ; C5D5
    INY                         ; C5D7
    LDA ($04),Y                 ; C5D8
    STA $50                     ; C5DA
    INY                         ; C5DC
    LDA ($04),Y                 ; C5DD
    STA $51                     ; C5DF
    LDA Reg2010_Shadow          ; C5E1
    AND #$6D                    ; C5E3
    ORA #$04                    ; C5E5
    ORA $4B                     ; C5E7
    STA Reg2010_Shadow          ; C5E9
    STA VT_GFXCTRL1             ; C5EB
    LDA Reg2010_Shadow          ; C5EE
    AND #$10                    ; C5F0
    BEQ LC60A                   ; C5F2
    LDA LaunchChrBase           ; C5F4
    CLC                         ; C5F6
    ADC #$00                    ; C5F7
    ASL A                       ; C5F9
    CLC                         ; C5FA
    ADC $4C                     ; C5FB
    STA $4C                     ; C5FD
    LDA LaunchChrBase           ; C5FF
    CLC                         ; C601
    ADC #$00                    ; C602
    ASL A                       ; C604
    CLC                         ; C605
    ADC $4D                     ; C606
    STA $4D                     ; C608
LC60A:
    LDA Reg2010_Shadow          ; C60A
    AND #$10                    ; C60C
    BNE LC62C                   ; C60E
    LDA LaunchChrBase           ; C610
    CLC                         ; C612
    ADC #$00                    ; C613
    ASL A                       ; C615
    ASL A                       ; C616
    ASL A                       ; C617
    ASL A                       ; C618
    CLC                         ; C619
    ADC $4C                     ; C61A
    STA $4C                     ; C61C
    LDA LaunchChrBase           ; C61E
    CLC                         ; C620
    ADC #$00                    ; C621
    ASL A                       ; C623
    ASL A                       ; C624
    ASL A                       ; C625
    ASL A                       ; C626
    CLC                         ; C627
    ADC $4D                     ; C628
    STA $4D                     ; C62A
LC62C:
    LDA $4C                     ; C62C
    STA ChrBank0000             ; C62E
    LDA $4D                     ; C630
    STA ChrBank0800             ; C632
    JSR WriteChrBanks           ; C634
    LDA Reg2018_Shadow          ; C637
    AND #$F7                    ; C639
    ORA $53                     ; C63B
    STA Reg2018_Shadow          ; C63D
    STA VT_CHR_VA18             ; C63F
    JSR DrawStageNametables     ; C642
    LDA $50                     ; C645
    STA $04                     ; C647
    LDA $51                     ; C649
    STA $05                     ; C64B
    LDY #$00                    ; C64D
    LDX #$00                    ; C64F
LC651:
    LDA ($04),Y                 ; C651
    STA PaletteBuffer,X         ; C653
    INY                         ; C656
    LDA ($04),Y                 ; C657
    STA $0480,X                 ; C659
    INY                         ; C65C
    INX                         ; C65D
    CPX #$10                    ; C65E
    BNE LC651                   ; C660
    LDX #$00                    ; C662
LC664:
    LDA ($04),Y                 ; C664
    STA $0420,X                 ; C666
    INY                         ; C669
    LDA ($04),Y                 ; C66A
    STA $04A0,X                 ; C66C
    INY                         ; C66F
    INX                         ; C670
    CPX #$10                    ; C671
    BNE LC664                   ; C673
    LDX #$00                    ; C675
LC677:
    LDA ($04),Y                 ; C677
    STA $0440,X                 ; C679
    INY                         ; C67C
    LDA ($04),Y                 ; C67D
    STA $04C0,X                 ; C67F
    INY                         ; C682
    INX                         ; C683
    CPX #$10                    ; C684
    BNE LC677                   ; C686
    LDX #$00                    ; C688
LC68A:
    LDA ($04),Y                 ; C68A
    STA $0460,X                 ; C68C
    INY                         ; C68F
    LDA ($04),Y                 ; C690
    STA $04E0,X                 ; C692
    INY                         ; C695
    INX                         ; C696
    CPX #$10                    ; C697
    BNE LC68A                   ; C699
    LDA PaletteBuffer           ; C69B
    STA $0408                   ; C69E
    STA $0410                   ; C6A1
    STA $0418                   ; C6A4
    LDA $55                     ; C6A7
    AND #$03                    ; C6A9
    STA $0F                     ; C6AB
    LDA PPUCTRL_Shadow          ; C6AD
    AND #$FC                    ; C6AF
    ORA $0F                     ; C6B1
    STA PPUCTRL_Shadow          ; C6B3
    LDA $58                     ; C6B5
    AND #$0F                    ; C6B7
    ASL A                       ; C6B9
    ASL A                       ; C6BA
    ASL A                       ; C6BB
    ASL A                       ; C6BC
    STA ScrollY                 ; C6BD
    LDA $59                     ; C6BF
    AND #$0F                    ; C6C1
    ASL A                       ; C6C3
    ASL A                       ; C6C4
    ASL A                       ; C6C5
    ASL A                       ; C6C6
    STA ScrollX                 ; C6C7
    LDA $58                     ; C6C9
    AND #$10                    ; C6CB
    LSR A                       ; C6CD
    LSR A                       ; C6CE
    LSR A                       ; C6CF
    STA $0F                     ; C6D0
    LDA $59                     ; C6D2
    AND #$10                    ; C6D4
    LSR A                       ; C6D6
    LSR A                       ; C6D7
    LSR A                       ; C6D8
    LSR A                       ; C6D9
    ORA $0F                     ; C6DA
    CLC                         ; C6DC
    ADC #$00                    ; C6DD
    AND #$03                    ; C6DF
    STA $0F                     ; C6E1
    LDA PPUCTRL_Shadow          ; C6E3
    AND #$FC                    ; C6E5
    ORA $0F                     ; C6E7
    STA PPUCTRL_Shadow          ; C6E9
    JSR WaitVBlankStart         ; C6EB
    JSR UploadPalette           ; C6EE
    LDA ScrollX                 ; C6F1
    STA PPUSCROLL               ; C6F3
    LDA ScrollY                 ; C6F6
    STA PPUSCROLL               ; C6F8
    LDA Reg2010_Shadow          ; C6FB
    STA VT_GFXCTRL1             ; C6FD
    LDA PPUCTRL_Shadow          ; C700
    STA PPUCTRL                 ; C702
    LDA PPUMASK_Shadow          ; C705
    STA PPUMASK                 ; C707
    RTS                         ; C70A
DrawStageNametables:
    LDA $4A                     ; C70B
    AND #$03                    ; C70D
    JSR JumpTableA              ; C70F
    .word DrawNametablesLayout0 ; C712
    .word DrawNametablesLayout1 ; C714
    .word DrawNametablesLayout2 ; C716
    .word DrawNametablesLayout3 ; C718
DrawNametablesLayout0:
    LDA #$00                    ; C71A
    STA $17                     ; C71C
    LDA #$00                    ; C71E
    STA $00                     ; C720
    LDA #$20                    ; C722
    STA $01                     ; C724
    JSR DrawNametable           ; C726
    RTS                         ; C729
DrawNametablesLayout1:
    LDA #$00                    ; C72A
    STA $17                     ; C72C
    LDA #$00                    ; C72E
    STA $00                     ; C730
    LDA #$20                    ; C732
    STA $01                     ; C734
    JSR DrawNametable           ; C736
    LDA #$01                    ; C739
    STA $17                     ; C73B
    LDA #$00                    ; C73D
    STA $00                     ; C73F
    LDA #$2C                    ; C741
    STA $01                     ; C743
    JSR DrawNametable           ; C745
    RTS                         ; C748
DrawNametablesLayout2:
    LDA #$00                    ; C749
    STA $17                     ; C74B
    LDA #$00                    ; C74D
    STA $00                     ; C74F
    LDA #$20                    ; C751
    STA $01                     ; C753
    JSR DrawNametable           ; C755
    LDA #$01                    ; C758
    STA $17                     ; C75A
    LDA #$00                    ; C75C
    STA $00                     ; C75E
    LDA #$2C                    ; C760
    STA $01                     ; C762
    JSR DrawNametable           ; C764
    RTS                         ; C767
DrawNametablesLayout3:
    LDA #$00                    ; C768
    STA $17                     ; C76A
    LDA #$00                    ; C76C
    STA $00                     ; C76E
    LDA #$20                    ; C770
    STA $01                     ; C772
    JSR DrawNametable           ; C774
    RTS                         ; C777
DrawNametable:
    LDA $4E                     ; C778
    CLC                         ; C77A
    ADC $17                     ; C77B
    STA $06                     ; C77D
    LDA $4F                     ; C77F
    ADC #$00                    ; C781
    STA $07                     ; C783
    LSR $06                     ; C785
    ROR $07                     ; C787
    LSR $06                     ; C789
    ROR $07                     ; C78B
    LSR $06                     ; C78D
    ROR $07                     ; C78F
    LDA #$01                    ; C791
    CLC                         ; C793
    ADC $06                     ; C794
    STA $02                     ; C796
    LDA #$00                    ; C798
    CLC                         ; C79A
    ADC $07                     ; C79B
    STA $03                     ; C79D
    LDA $02                     ; C79F
    ASL A                       ; C7A1
    STA Addr8000Bank            ; C7A2
    JSR MapRom8000              ; C7A4
    LDA $4E                     ; C7A7
    CLC                         ; C7A9
    ADC $17                     ; C7AA
    AND #$07                    ; C7AC
    STA $07                     ; C7AE
    LDA $4F                     ; C7B0
    ADC #$00                    ; C7B2
    STA $06                     ; C7B4
    ASL $07                     ; C7B6
    ASL $07                     ; C7B8
    LDA $07                     ; C7BA
    CLC                         ; C7BC
    ADC #$80                    ; C7BD
    STA $05                     ; C7BF
    LDA $06                     ; C7C1
    STA $04                     ; C7C3
    LDA $01                     ; C7C5
    STA PPUADDR                 ; C7C7
    LDA $00                     ; C7CA
    STA PPUADDR                 ; C7CC
    LDA #$00                    ; C7CF
    STA $06                     ; C7D1
    LDA #$04                    ; C7D3
    STA $07                     ; C7D5
    LDY #$00                    ; C7D7
LC7D9:
    LDA ($04),Y                 ; C7D9
    STA PPUDATA                 ; C7DB
    LDA $04                     ; C7DE
    CLC                         ; C7E0
    ADC #$01                    ; C7E1
    STA $04                     ; C7E3
    LDA $05                     ; C7E5
    ADC #$00                    ; C7E7
    STA $05                     ; C7E9
    LDA $06                     ; C7EB
    SEC                         ; C7ED
    SBC #$01                    ; C7EE
    STA $06                     ; C7F0
    LDA $07                     ; C7F2
    SBC #$00                    ; C7F4
    STA $07                     ; C7F6
    LDA $06                     ; C7F8
    ORA $07                     ; C7FA
    BNE LC7D9                   ; C7FC
    LDA $04                     ; C7FE
    SEC                         ; C800
    SBC #$40                    ; C801
    STA $04                     ; C803
    LDA $05                     ; C805
    SBC #$00                    ; C807
    STA $05                     ; C809
    LDA $01                     ; C80B
    AND #$04                    ; C80D
    STA $00                     ; C80F
    LDA $01                     ; C811
    AND #$08                    ; C813
    LSR A                       ; C815
    ORA $00                     ; C816
    ASL A                       ; C818
    ASL A                       ; C819
    ASL A                       ; C81A
    ASL A                       ; C81B
    TAX                         ; C81C
    LDY #$00                    ; C81D
LC81F:
    LDA ($04),Y                 ; C81F
    STA $0140,X                 ; C821
    INX                         ; C824
    INY                         ; C825
    CPY #$40                    ; C826
    BNE LC81F                   ; C828
    RTS                         ; C82A
QueueScreenBlockX2:
    TYA                         ; C82B
    PHA                         ; C82C
    TXA                         ; C82D
    PHA                         ; C82E
    LSR $05                     ; C82F
    ROR $04                     ; C831
    LSR $03                     ; C833
    ROR $02                     ; C835
    LDA $05                     ; C837
    LSR A                       ; C839
    LSR A                       ; C83A
    CLC                         ; C83B
    ADC $4E                     ; C83C
    LSR A                       ; C83E
    LSR A                       ; C83F
    LSR A                       ; C840
    CLC                         ; C841
    ADC #$01                    ; C842
    ASL A                       ; C844
    STA Addr8000Bank            ; C845
    JSR MapRom8000              ; C847
    LDA $05                     ; C84A
    AND #$03                    ; C84C
    STA $01                     ; C84E
    LDA $05                     ; C850
    LSR A                       ; C852
    LSR A                       ; C853
    CLC                         ; C854
    ADC $4E                     ; C855
    AND #$07                    ; C857
    ASL A                       ; C859
    ASL A                       ; C85A
    CLC                         ; C85B
    ADC $01                     ; C85C
    CLC                         ; C85E
    ADC #$80                    ; C85F
    STA $05                     ; C861
    LDA $03                     ; C863
    CLC                         ; C865
    AND #$0F                    ; C866
    ADC #$20                    ; C868
    STA $03                     ; C86A
    LDX #$00                    ; C86C
LC86E:
    LDY #$00                    ; C86E
    TXA                         ; C870
    PHA                         ; C871
    LDX VramQueueWrite          ; C872
    LDA $03                     ; C874
    STA VramQueue,X             ; C876
    INX                         ; C879
    LDA $02                     ; C87A
    STA VramQueue,X             ; C87C
    INX                         ; C87F
    LDA $06                     ; C880
    SEC                         ; C882
    SBC #$01                    ; C883
    ORA #$40                    ; C885
    STA VramQueue,X             ; C887
    INX                         ; C88A
LC88B:
    LDA ($04),Y                 ; C88B
    STA VramQueue,X             ; C88D
    INX                         ; C890
    INY                         ; C891
    CPY $06                     ; C892
    BNE LC88B                   ; C894
    STX VramQueueWrite          ; C896
    PLA                         ; C898
    TAX                         ; C899
    LDA $04                     ; C89A
    CLC                         ; C89C
    ADC #$20                    ; C89D
    STA $04                     ; C89F
    LDA $05                     ; C8A1
    ADC #$00                    ; C8A3
    STA $05                     ; C8A5
    LDA $02                     ; C8A7
    CLC                         ; C8A9
    ADC #$20                    ; C8AA
    STA $02                     ; C8AC
    LDA $03                     ; C8AE
    ADC #$00                    ; C8B0
    STA $03                     ; C8B2
    INX                         ; C8B4
    CPX $07                     ; C8B5
    BNE LC86E                   ; C8B7
    PLA                         ; C8B9
    TAX                         ; C8BA
    PLA                         ; C8BB
    TAY                         ; C8BC
    RTS                         ; C8BD
QueueScreenBlockX2_2:
    TYA                         ; C8BE
    PHA                         ; C8BF
    TXA                         ; C8C0
    PHA                         ; C8C1
    LSR $05                     ; C8C2
    ROR $04                     ; C8C4
    LSR $03                     ; C8C6
    ROR $02                     ; C8C8
    LDA $05                     ; C8CA
    LSR A                       ; C8CC
    LSR A                       ; C8CD
    CLC                         ; C8CE
    ADC $4E                     ; C8CF
    LSR A                       ; C8D1
    LSR A                       ; C8D2
    LSR A                       ; C8D3
    CLC                         ; C8D4
    ADC #$01                    ; C8D5
    ASL A                       ; C8D7
    STA Addr8000Bank            ; C8D8
    JSR MapRom8000              ; C8DA
    LDX #$00                    ; C8DD
CopyScreenAttributeRow:
    LDY #$00                    ; C8DF
CopyScreenAttribute:
    TYA                         ; C8E1
    PHA                         ; C8E2
    STA $17                     ; C8E3
    CLC                         ; C8E5
    ADC $04                     ; C8E6
    STA $00                     ; C8E8
    LDA $05                     ; C8EA
    ADC #$00                    ; C8EC
    AND #$03                    ; C8EE
    STA $01                     ; C8F0
    LSR $01                     ; C8F2
    ROR $00                     ; C8F4
    LSR $01                     ; C8F6
    ROR $00                     ; C8F8
    LSR $01                     ; C8FA
    ROR $00                     ; C8FC
    LSR $01                     ; C8FE
    ROR $00                     ; C900
    LSR $01                     ; C902
    ROR $00                     ; C904
    LSR $01                     ; C906
    ROR $00                     ; C908
    LSR $01                     ; C90A
    ROR $00                     ; C90C
    ASL $00                     ; C90E
    ASL $00                     ; C910
    ASL $00                     ; C912
    LDA $04                     ; C914
    CLC                         ; C916
    ADC $17                     ; C917
    AND #$1F                    ; C919
    LSR A                       ; C91B
    LSR A                       ; C91C
    CLC                         ; C91D
    ADC $00                     ; C91E
    CLC                         ; C920
    ADC #$C0                    ; C921
    STA $00                     ; C923
    LDA #$03                    ; C925
    STA $01                     ; C927
    LDA $05                     ; C929
    LSR A                       ; C92B
    LSR A                       ; C92C
    CLC                         ; C92D
    ADC $4E                     ; C92E
    AND #$07                    ; C930
    ASL A                       ; C932
    ASL A                       ; C933
    CLC                         ; C934
    ADC $01                     ; C935
    CLC                         ; C937
    ADC #$80                    ; C938
    STA $01                     ; C93A
    LDY #$00                    ; C93C
    LDA ($00),Y                 ; C93E
    STA $0E                     ; C940
    LDA $04                     ; C942
    CLC                         ; C944
    ADC $17                     ; C945
    AND #$40                    ; C947
    LSR A                       ; C949
    LSR A                       ; C94A
    LSR A                       ; C94B
    LSR A                       ; C94C
    LSR A                       ; C94D
    STA $0F                     ; C94E
    LDA $04                     ; C950
    CLC                         ; C952
    ADC $17                     ; C953
    AND #$02                    ; C955
    LSR A                       ; C957
    CLC                         ; C958
    ADC $0F                     ; C959
    TAY                         ; C95B
    LDA $0E                     ; C95C
    AND LCA50,Y                 ; C95E
CopyScreenAttributeShift:
    CPY #$00                    ; C961
    BEQ LC96B                   ; C963
    LSR A                       ; C965
    LSR A                       ; C966
    DEY                         ; C967
    JMP CopyScreenAttributeShift; C968
LC96B:
    STA $0F                     ; C96B
    PLA                         ; C96D
    TAY                         ; C96E
    CLC                         ; C96F
    ADC $02                     ; C970
    STA $00                     ; C972
    LDA $03                     ; C974
    ADC #$00                    ; C976
    AND #$03                    ; C978
    STA $01                     ; C97A
    TXA                         ; C97C
    PHA                         ; C97D
    TYA                         ; C97E
    PHA                         ; C97F
    LSR $01                     ; C980
    ROR $00                     ; C982
    LSR $01                     ; C984
    ROR $00                     ; C986
    LSR $01                     ; C988
    ROR $00                     ; C98A
    LSR $01                     ; C98C
    ROR $00                     ; C98E
    LSR $01                     ; C990
    ROR $00                     ; C992
    LSR $01                     ; C994
    ROR $00                     ; C996
    LSR $01                     ; C998
    ROR $00                     ; C99A
    ASL $00                     ; C99C
    ASL $00                     ; C99E
    ASL $00                     ; C9A0
    LDA $02                     ; C9A2
    CLC                         ; C9A4
    ADC $17                     ; C9A5
    AND #$1F                    ; C9A7
    LSR A                       ; C9A9
    LSR A                       ; C9AA
    CLC                         ; C9AB
    ADC $00                     ; C9AC
    STA $00                     ; C9AE
    LDA $03                     ; C9B0
    AND #$04                    ; C9B2
    ASL A                       ; C9B4
    ASL A                       ; C9B5
    ASL A                       ; C9B6
    ASL A                       ; C9B7
    CLC                         ; C9B8
    ADC $00                     ; C9B9
    TAX                         ; C9BB
    LDA $03                     ; C9BC
    AND #$FC                    ; C9BE
    CLC                         ; C9C0
    ADC #$03                    ; C9C1
    CLC                         ; C9C3
    ADC #$20                    ; C9C4
    STA $01                     ; C9C6
    LDA $00                     ; C9C8
    CLC                         ; C9CA
    ADC #$C0                    ; C9CB
    STA $00                     ; C9CD
    LDA $02                     ; C9CF
    CLC                         ; C9D1
    ADC $17                     ; C9D2
    AND #$40                    ; C9D4
    LSR A                       ; C9D6
    LSR A                       ; C9D7
    LSR A                       ; C9D8
    LSR A                       ; C9D9
    LSR A                       ; C9DA
    STA $0E                     ; C9DB
    LDA $02                     ; C9DD
    CLC                         ; C9DF
    ADC $17                     ; C9E0
    AND #$02                    ; C9E2
    LSR A                       ; C9E4
    CLC                         ; C9E5
    ADC $0E                     ; C9E6
    ASL A                       ; C9E8
    ASL A                       ; C9E9
    CLC                         ; C9EA
    ADC $0F                     ; C9EB
    TAY                         ; C9ED
    LDA $0140,X                 ; C9EE
    AND LCA64,Y                 ; C9F1
    ORA LCA54,Y                 ; C9F4
    STA $0140,X                 ; C9F7
    LDA $0140,X                 ; C9FA
    STA $0E                     ; C9FD
    LDX VramQueueWrite          ; C9FF
    LDA $01                     ; CA01
    STA VramQueue,X             ; CA03
    INX                         ; CA06
    LDA $00                     ; CA07
    STA VramQueue,X             ; CA09
    INX                         ; CA0C
    LDA #$40                    ; CA0D
    STA VramQueue,X             ; CA0F
    INX                         ; CA12
    LDA $0E                     ; CA13
    STA VramQueue,X             ; CA15
    INX                         ; CA18
    STX VramQueueWrite          ; CA19
    PLA                         ; CA1B
    TAY                         ; CA1C
    PLA                         ; CA1D
    TAX                         ; CA1E
    INY                         ; CA1F
    INY                         ; CA20
    CPY $06                     ; CA21
    BEQ LCA28                   ; CA23
    JMP CopyScreenAttribute     ; CA25
LCA28:
    LDA $04                     ; CA28
    CLC                         ; CA2A
    ADC #$40                    ; CA2B
    STA $04                     ; CA2D
    LDA $05                     ; CA2F
    ADC #$00                    ; CA31
    STA $05                     ; CA33
    LDA $02                     ; CA35
    CLC                         ; CA37
    ADC #$40                    ; CA38
    STA $02                     ; CA3A
    LDA $03                     ; CA3C
    ADC #$00                    ; CA3E
    STA $03                     ; CA40
    INX                         ; CA42
    INX                         ; CA43
    CPX $07                     ; CA44
    BEQ LCA4B                   ; CA46
    JMP CopyScreenAttributeRow  ; CA48
LCA4B:
    PLA                         ; CA4B
    TAX                         ; CA4C
    PLA                         ; CA4D
    TAY                         ; CA4E
    RTS                         ; CA4F
LCA50:
    .byte $03,$0C,$30,$C0
LCA54:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCA64:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
    LDA PPUCTRL_Shadow          ; CA74
    AND #$7F                    ; CA76
    STA PPUCTRL                 ; CA78
    LDA PPUMASK_Shadow          ; CA7B
    AND #$F7                    ; CA7D
    AND #$EF                    ; CA7F
    STA PPUMASK                 ; CA81
    JSR ClearPaletteBuffer      ; CA84
    JSR WaitVBlankStart         ; CA87
    JSR UploadPalette           ; CA8A
    LDA Reg4106_Shadow          ; CA8D
    STA VT_4106                 ; CA8F
    LDA $5C                     ; CA92
    ASL A                       ; CA94
    TAY                         ; CA95
    LDA LC48F,Y                 ; CA96
    STA $04                     ; CA99
    LDA LC48F+1,Y               ; CA9B
    STA $05                     ; CA9E
    BCC LCAAC                   ; CAA0
    LDA LC58E+1,Y               ; CAA2
    STA $04                     ; CAA5
    LDA LC58E+2,Y               ; CAA7
    STA $05                     ; CAAA
LCAAC:
    LDY #$00                    ; CAAC
    LDA ($04),Y                 ; CAAE
    STA $81                     ; CAB0
    INY                         ; CAB2
    LDA ($04),Y                 ; CAB3
    STA $82                     ; CAB5
    INY                         ; CAB7
    LDA ($04),Y                 ; CAB8
    STA $00                     ; CABA
    INY                         ; CABC
    LDA ($04),Y                 ; CABD
    STA $01                     ; CABF
    LDA $81                     ; CAC1
    STA Addr8000Bank            ; CAC3
    JSR MapRom8000              ; CAC5
    LDY #$00                    ; CAC8
    LDA ($00),Y                 ; CACA
    STA $6E                     ; CACC
    INY                         ; CACE
    LDA ($00),Y                 ; CACF
    STA $6F                     ; CAD1
    INY                         ; CAD3
    LDA ($00),Y                 ; CAD4
    STA $70                     ; CAD6
    INY                         ; CAD8
    LDA ($00),Y                 ; CAD9
    STA $71                     ; CADB
    INY                         ; CADD
    LDA ($00),Y                 ; CADE
    STA $90                     ; CAE0
    INY                         ; CAE2
    LDA ($00),Y                 ; CAE3
    STA $91                     ; CAE5
    INY                         ; CAE7
    LDA ($00),Y                 ; CAE8
    STA $83                     ; CAEA
    INY                         ; CAEC
    LDA ($00),Y                 ; CAED
    STA $84                     ; CAEF
    INY                         ; CAF1
    LDA ($00),Y                 ; CAF2
    STA $85                     ; CAF4
    INY                         ; CAF6
    LDA ($00),Y                 ; CAF7
    STA $86                     ; CAF9
    INY                         ; CAFB
    LDA ($00),Y                 ; CAFC
    STA $72                     ; CAFE
    INY                         ; CB00
    LDA ($00),Y                 ; CB01
    STA $73                     ; CB03
    INY                         ; CB05
    LDA ($00),Y                 ; CB06
    STA $74                     ; CB08
    INY                         ; CB0A
    LDA ($00),Y                 ; CB0B
    STA $75                     ; CB0D
    INY                         ; CB0F
    LDA ($00),Y                 ; CB10
    STA $76                     ; CB12
    INY                         ; CB14
    LDA ($00),Y                 ; CB15
    STA $77                     ; CB17
    INY                         ; CB19
    LDA ($00),Y                 ; CB1A
    STA $7A                     ; CB1C
    INY                         ; CB1E
    LDA ($00),Y                 ; CB1F
    STA $7B                     ; CB21
    INY                         ; CB23
    LDA ($00),Y                 ; CB24
    STA $78                     ; CB26
    INY                         ; CB28
    LDA ($00),Y                 ; CB29
    STA $79                     ; CB2B
    INY                         ; CB2D
    LDA ($00),Y                 ; CB2E
    STA $7C                     ; CB30
    INY                         ; CB32
    LDA ($00),Y                 ; CB33
    STA $7D                     ; CB35
    LDA #$00                    ; CB37
    STA ScrollY                 ; CB39
    STA ScrollX                 ; CB3B
    STA $66                     ; CB3D
    STA $67                     ; CB3F
    LDA #$00                    ; CB41
    STA $0C00                   ; CB43
    STA $0C01                   ; CB46
    STA $87                     ; CB49
    LDA Reg2010_Shadow          ; CB4B
    AND #$6D                    ; CB4D
    ORA #$04                    ; CB4F
    ORA $82                     ; CB51
    STA Reg2010_Shadow          ; CB53
    STA VT_GFXCTRL1             ; CB55
    LDA Reg2010_Shadow          ; CB58
    AND #$10                    ; CB5A
    BEQ LCB74                   ; CB5C
    LDA LaunchChrBase           ; CB5E
    CLC                         ; CB60
    ADC #$00                    ; CB61
    ASL A                       ; CB63
    CLC                         ; CB64
    ADC $83                     ; CB65
    STA $83                     ; CB67
    LDA LaunchChrBase           ; CB69
    CLC                         ; CB6B
    ADC #$00                    ; CB6C
    ASL A                       ; CB6E
    CLC                         ; CB6F
    ADC $84                     ; CB70
    STA $84                     ; CB72
LCB74:
    LDA Reg2010_Shadow          ; CB74
    AND #$10                    ; CB76
    BNE LCB96                   ; CB78
    LDA LaunchChrBase           ; CB7A
    CLC                         ; CB7C
    ADC #$00                    ; CB7D
    ASL A                       ; CB7F
    ASL A                       ; CB80
    ASL A                       ; CB81
    ASL A                       ; CB82
    CLC                         ; CB83
    ADC $83                     ; CB84
    STA $83                     ; CB86
    LDA LaunchChrBase           ; CB88
    CLC                         ; CB8A
    ADC #$00                    ; CB8B
    ASL A                       ; CB8D
    ASL A                       ; CB8E
    ASL A                       ; CB8F
    ASL A                       ; CB90
    CLC                         ; CB91
    ADC $84                     ; CB92
    STA $84                     ; CB94
LCB96:
    LDA $83                     ; CB96
    STA ChrBank0000             ; CB98
    LDA $84                     ; CB9A
    STA ChrBank0800             ; CB9C
    JSR WriteChrBanks           ; CB9E
    LDA Reg2018_Shadow          ; CBA1
    AND #$F7                    ; CBA3
    ORA $85                     ; CBA5
    STA Reg2018_Shadow          ; CBA7
    STA VT_CHR_VA18             ; CBA9
    JSR DrawMapScreen           ; CBAC
    LDA $5E                     ; CBAF
    STA $60                     ; CBB1
    LDA $5F                     ; CBB3
    STA $61                     ; CBB5
    LDA $62                     ; CBB7
    STA $64                     ; CBB9
    LDA $63                     ; CBBB
    STA $65                     ; CBBD
    LDA $66                     ; CBBF
    STA $68                     ; CBC1
    LDA $67                     ; CBC3
    STA $69                     ; CBC5
    JSR GetMapScreenInfo        ; CBC7
    STA $80                     ; CBCA
    LDA $76                     ; CBCC
    STA $04                     ; CBCE
    LDA $77                     ; CBD0
    STA $05                     ; CBD2
    LDY #$00                    ; CBD4
    LDX #$00                    ; CBD6
LCBD8:
    LDA ($04),Y                 ; CBD8
    STA PaletteBuffer,X         ; CBDA
    INY                         ; CBDD
    LDA ($04),Y                 ; CBDE
    STA $0480,X                 ; CBE0
    INY                         ; CBE3
    INX                         ; CBE4
    CPX #$10                    ; CBE5
    BNE LCBD8                   ; CBE7
    LDX #$00                    ; CBE9
LCBEB:
    LDA ($04),Y                 ; CBEB
    STA $0420,X                 ; CBED
    INY                         ; CBF0
    LDA ($04),Y                 ; CBF1
    STA $04A0,X                 ; CBF3
    INY                         ; CBF6
    INX                         ; CBF7
    CPX #$10                    ; CBF8
    BNE LCBEB                   ; CBFA
    LDX #$00                    ; CBFC
LCBFE:
    LDA ($04),Y                 ; CBFE
    STA $0440,X                 ; CC00
    INY                         ; CC03
    LDA ($04),Y                 ; CC04
    STA $04C0,X                 ; CC06
    INY                         ; CC09
    INX                         ; CC0A
    CPX #$10                    ; CC0B
    BNE LCBFE                   ; CC0D
    LDX #$00                    ; CC0F
LCC11:
    LDA ($04),Y                 ; CC11
    STA $0460,X                 ; CC13
    INY                         ; CC16
    LDA ($04),Y                 ; CC17
    STA $04E0,X                 ; CC19
    INY                         ; CC1C
    INX                         ; CC1D
    CPX #$10                    ; CC1E
    BNE LCC11                   ; CC20
    LDA PaletteBuffer           ; CC22
    STA $0408                   ; CC25
    STA $0410                   ; CC28
    STA $0418                   ; CC2B
    JSR WaitVBlankStart         ; CC2E
    JSR UploadPalette           ; CC31
    LDA ScrollX                 ; CC34
    STA PPUSCROLL               ; CC36
    LDA ScrollY                 ; CC39
    STA PPUSCROLL               ; CC3B
    LDA Reg2010_Shadow          ; CC3E
    STA VT_GFXCTRL1             ; CC40
    LDA PPUCTRL_Shadow          ; CC43
    STA PPUCTRL                 ; CC45
    LDA PPUMASK_Shadow          ; CC48
    STA PPUMASK                 ; CC4A
    RTS                         ; CC4D
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCC5C:
    PHA                         ; CC5C
    LDA $5F                     ; CC5D
    STA $61                     ; CC5F
    LDA $63                     ; CC61
    STA $65                     ; CC63
    LDA $67                     ; CC65
    STA $69                     ; CC67
    JSR BuildMapRow             ; CC69
    JSR WaitVBlankStart         ; CC6C
    JSR NmiVramBurst            ; CC6F
    INC $68                     ; CC72
    LDA $68                     ; CC74
    CMP #$1E                    ; CC76
    BNE LCC7C                   ; CC78
    LDA #$00                    ; CC7A
LCC7C:
    STA $68                     ; CC7C
    AND #$01                    ; CC7E
    BNE LCC90                   ; CC80
    INC $64                     ; CC82
    LDA $64                     ; CC84
    CMP #$10                    ; CC86
    BCC LCC90                   ; CC88
    LDA #$00                    ; CC8A
    STA $64                     ; CC8C
    INC $60                     ; CC8E
LCC90:
    PLA                         ; CC90
    SEC                         ; CC91
    SBC #$01                    ; CC92
    BNE LCC5C                   ; CC94
    RTS                         ; CC96
DrawMapScreen:
    LDA $5F                     ; CC97
    STA $61                     ; CC99
    LDA $63                     ; CC9B
    STA $65                     ; CC9D
    LDA $67                     ; CC9F
    STA $69                     ; CCA1
    LDA #$20                    ; CCA3
LCCA5:
    PHA                         ; CCA5
    LDA $5E                     ; CCA6
    STA $60                     ; CCA8
    LDA $62                     ; CCAA
    STA $64                     ; CCAC
    LDA $66                     ; CCAE
    STA $68                     ; CCB0
    JSR BuildMapColumn          ; CCB2
    JSR WaitVBlankStart         ; CCB5
    JSR UploadMapColumn         ; CCB8
    JSR FlushVramQueue          ; CCBB
    INC $69                     ; CCBE
    LDA $69                     ; CCC0
    AND #$3F                    ; CCC2
    STA $69                     ; CCC4
    AND #$01                    ; CCC6
    BNE LCCD8                   ; CCC8
    INC $65                     ; CCCA
    LDA $65                     ; CCCC
    CMP #$10                    ; CCCE
    BCC LCCD8                   ; CCD0
    LDA #$00                    ; CCD2
    STA $65                     ; CCD4
    INC $61                     ; CCD6
LCCD8:
    PLA                         ; CCD8
    SEC                         ; CCD9
    SBC #$01                    ; CCDA
    BNE LCCA5                   ; CCDC
    RTS                         ; CCDE
BuildMapRow:
    JSR MapRowOffset            ; CCDF
    LDA #$10                    ; CCE2
    STA $10                     ; CCE4
LCCE6:
    JSR MapScreenIndex          ; CCE6
    JSR MapMetatileOffset       ; CCE9
    JSR GetMapMetatile          ; CCEC
    LDA $69                     ; CCEF
    AND #$1F                    ; CCF1
    TAX                         ; CCF3
    LDA ($04),Y                 ; CCF4
    STA $0100,X                 ; CCF6
    INY                         ; CCF9
    INX                         ; CCFA
    LDA ($04),Y                 ; CCFB
    STA $0100,X                 ; CCFD
    JSR SetMetatileAttribute    ; CD00
    INC $69                     ; CD03
    INC $69                     ; CD05
    LDA $69                     ; CD07
    AND #$1F                    ; CD09
    STA $69                     ; CD0B
    AND #$01                    ; CD0D
    BNE LCD1F                   ; CD0F
    INC $65                     ; CD11
    LDA $65                     ; CD13
    CMP #$10                    ; CD15
    BCC LCD1F                   ; CD17
    LDA #$00                    ; CD19
    STA $65                     ; CD1B
    INC $61                     ; CD1D
LCD1F:
    DEC $10                     ; CD1F
    BNE LCCE6                   ; CD21
    LDA $87                     ; CD23
    ORA #$10                    ; CD25
    STA $87                     ; CD27
    LDA $68                     ; CD29
    STA $88                     ; CD2B
    LDA #$00                    ; CD2D
    STA $89                     ; CD2F
    ASL $88                     ; CD31
    ROL $89                     ; CD33
    ASL $88                     ; CD35
    ROL $89                     ; CD37
    ASL $88                     ; CD39
    ROL $89                     ; CD3B
    ASL $88                     ; CD3D
    ROL $89                     ; CD3F
    ASL $88                     ; CD41
    ROL $89                     ; CD43
    LDA $89                     ; CD45
    CLC                         ; CD47
    ADC #$20                    ; CD48
    STA $89                     ; CD4A
    LDA #$23                    ; CD4C
    STA $01                     ; CD4E
    LDA $69                     ; CD50
    LSR A                       ; CD52
    LSR A                       ; CD53
    CLC                         ; CD54
    ADC #$C0                    ; CD55
    STA $00                     ; CD57
    LDA $68                     ; CD59
    AND #$1C                    ; CD5B
    ASL A                       ; CD5D
    CLC                         ; CD5E
    ADC $00                     ; CD5F
    STA $00                     ; CD61
    LDA #$08                    ; CD63
    STA $0F                     ; CD65
    LDA $00                     ; CD67
    AND #$3F                    ; CD69
    TAY                         ; CD6B
    LDX VramQueueWrite          ; CD6C
LCD6E:
    LDA $01                     ; CD6E
    STA VramQueue,X             ; CD70
    INX                         ; CD73
    LDA $00                     ; CD74
    STA VramQueue,X             ; CD76
    INX                         ; CD79
    LDA #$00                    ; CD7A
    STA VramQueue,X             ; CD7C
    INX                         ; CD7F
    LDA $0140,Y                 ; CD80
    STA VramQueue,X             ; CD83
    INX                         ; CD86
    LDA $00                     ; CD87
    CLC                         ; CD89
    ADC #$01                    ; CD8A
    STA $00                     ; CD8C
    TYA                         ; CD8E
    CLC                         ; CD8F
    ADC #$01                    ; CD90
    TAY                         ; CD92
    DEC $0F                     ; CD93
    BNE LCD6E                   ; CD95
    STX VramQueueWrite          ; CD97
    RTS                         ; CD99
BuildMapColumn:
    JSR MapRowOffset            ; CD9A
    LDA #$0F                    ; CD9D
    STA $10                     ; CD9F
LCDA1:
    JSR MapScreenIndex          ; CDA1
    JSR MapMetatileOffset       ; CDA4
    JSR GetMapMetatile          ; CDA7
    LDA $68                     ; CDAA
    AND #$1F                    ; CDAC
    TAX                         ; CDAE
    LDA ($04),Y                 ; CDAF
    STA $0120,X                 ; CDB1
    INY                         ; CDB4
    INY                         ; CDB5
    INX                         ; CDB6
    LDA ($04),Y                 ; CDB7
    STA $0120,X                 ; CDB9
    JSR SetMetatileAttribute_2  ; CDBC
    INC $68                     ; CDBF
    INC $68                     ; CDC1
    LDA $68                     ; CDC3
    CMP #$1E                    ; CDC5
    BNE LCDCB                   ; CDC7
    LDA #$00                    ; CDC9
LCDCB:
    STA $68                     ; CDCB
    AND #$01                    ; CDCD
    BNE LCDDF                   ; CDCF
    INC $64                     ; CDD1
    LDA $64                     ; CDD3
    CMP #$10                    ; CDD5
    BCC LCDDF                   ; CDD7
    LDA #$00                    ; CDD9
    STA $64                     ; CDDB
    INC $60                     ; CDDD
LCDDF:
    DEC $10                     ; CDDF
    BNE LCDA1                   ; CDE1
    LDA $87                     ; CDE3
    ORA #$20                    ; CDE5
    STA $87                     ; CDE7
    LDA $69                     ; CDE9
    STA $8A                     ; CDEB
    LDA #$20                    ; CDED
    STA $8B                     ; CDEF
    LDA #$23                    ; CDF1
    STA $01                     ; CDF3
    LDA $69                     ; CDF5
    LSR A                       ; CDF7
    LSR A                       ; CDF8
    CLC                         ; CDF9
    ADC #$C0                    ; CDFA
    STA $00                     ; CDFC
    LDA #$08                    ; CDFE
    STA $0F                     ; CE00
    LDA $69                     ; CE02
    LSR A                       ; CE04
    LSR A                       ; CE05
    TAY                         ; CE06
    LDX VramQueueWrite          ; CE07
LCE09:
    LDA $01                     ; CE09
    STA VramQueue,X             ; CE0B
    INX                         ; CE0E
    LDA $00                     ; CE0F
    STA VramQueue,X             ; CE11
    INX                         ; CE14
    LDA #$00                    ; CE15
    STA VramQueue,X             ; CE17
    INX                         ; CE1A
    LDA $0140,Y                 ; CE1B
    STA VramQueue,X             ; CE1E
    INX                         ; CE21
    LDA $00                     ; CE22
    CLC                         ; CE24
    ADC #$08                    ; CE25
    STA $00                     ; CE27
    TYA                         ; CE29
    CLC                         ; CE2A
    ADC #$08                    ; CE2B
    TAY                         ; CE2D
    DEC $0F                     ; CE2E
    BNE LCE09                   ; CE30
    STX VramQueueWrite          ; CE32
    RTS                         ; CE34
MapRowOffset:
    LDA $60                     ; CE35
    STA $00                     ; CE37
    LDA $6F                     ; CE39
    ASL A                       ; CE3B
    STA $01                     ; CE3C
    JSR Multiply8x8             ; CE3E
    LDA $60                     ; CE41
    STA $03                     ; CE43
    RTS                         ; CE45
MapScreenIndex:
    LDA $02                     ; CE46
    STA $17                     ; CE48
    LDA $60                     ; CE4A
    CMP $03                     ; CE4C
    BEQ MapScreenIndexAddX      ; CE4E
    BCC LCE60                   ; CE50
    LDA $17                     ; CE52
    CLC                         ; CE54
    ADC $6F                     ; CE55
    CLC                         ; CE57
    ADC $6F                     ; CE58
    STA $17                     ; CE5A
    JSR MapScreenIndexAddX      ; CE5C
    RTS                         ; CE5F
LCE60:
    LDA $17                     ; CE60
    SEC                         ; CE62
    SBC $6F                     ; CE63
    SEC                         ; CE65
    SBC $6F                     ; CE66
    STA $17                     ; CE68
    JSR MapScreenIndexAddX      ; CE6A
    RTS                         ; CE6D
MapScreenIndexAddX:
    LDA $61                     ; CE6E
    ASL A                       ; CE70
    CLC                         ; CE71
    ADC $17                     ; CE72
    STA $17                     ; CE74
    RTS                         ; CE76
MapMetatileOffset:
    LDA $64                     ; CE77
    ASL A                       ; CE79
    ASL A                       ; CE7A
    ASL A                       ; CE7B
    ASL A                       ; CE7C
    CLC                         ; CE7D
    ADC $65                     ; CE7E
    STA $16                     ; CE80
    RTS                         ; CE82
GetMapMetatile:
    LDA $17                     ; CE83
    TAY                         ; CE85
    LDA ($72),Y                 ; CE86
    STA $04                     ; CE88
    INY                         ; CE8A
    LDA ($72),Y                 ; CE8B
    STA $05                     ; CE8D
    LDY $16                     ; CE8F
    LDA ($04),Y                 ; CE91
    STA $04                     ; CE93
    STA $00                     ; CE95
    LDA #$00                    ; CE97
    STA $05                     ; CE99
    STA $01                     ; CE9B
    ASL $04                     ; CE9D
    ROL $05                     ; CE9F
    ASL $04                     ; CEA1
    ROL $05                     ; CEA3
    LDA $04                     ; CEA5
    CLC                         ; CEA7
    ADC $00                     ; CEA8
    STA $04                     ; CEAA
    LDA $05                     ; CEAC
    ADC $01                     ; CEAE
    STA $05                     ; CEB0
    LDA $04                     ; CEB2
    CLC                         ; CEB4
    ADC $74                     ; CEB5
    STA $04                     ; CEB7
    LDA $05                     ; CEB9
    ADC $75                     ; CEBB
    STA $05                     ; CEBD
    LDA $68                     ; CEBF
    AND #$01                    ; CEC1
    ASL A                       ; CEC3
    TAY                         ; CEC4
    LDA $69                     ; CEC5
    AND #$01                    ; CEC7
    BEQ LCECC                   ; CEC9
    INY                         ; CECB
LCECC:
    RTS                         ; CECC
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
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA $87                     ; CFB6
    CMP #$00                    ; CFB8
    BEQ LD018                   ; CFBA
    CMP #$FF                    ; CFBC
    BEQ LD018                   ; CFBE
    CMP #$80                    ; CFC0
    BNE LD018                   ; CFC2
    LDA $81                     ; CFC4
    STA Addr8000Bank            ; CFC6
    JSR MapRom8000              ; CFC8
    JSR UpdateScreenScrollFlags ; CFCB
    JSR LimitMapScrollX         ; CFCE
    JSR LimitMapScrollX_2       ; CFD1
    JSR ApplyMapScroll          ; CFD4
    JSR DrawMapEdgeRight        ; CFD7
    JSR DrawMapEdgeLeft         ; CFDA
    JSR DrawMapEdgeBottom       ; CFDD
    JSR DrawMapEdgeTop          ; CFE0
    JSR MoveMapCamera           ; CFE3
    LDA #$00                    ; CFE6
    STA $01                     ; CFE8
    LDA $7E                     ; CFEA
    BPL LCFF2                   ; CFEC
    LDA #$FF                    ; CFEE
    STA $01                     ; CFF0
LCFF2:
    LDA $8C                     ; CFF2
    CLC                         ; CFF4
    ADC $7E                     ; CFF5
    STA $8C                     ; CFF7
    LDA $8D                     ; CFF9
    ADC $01                     ; CFFB
    STA $8D                     ; CFFD
    LDA #$00                    ; CFFF
    STA $01                     ; D001
    LDA $7F                     ; D003
    BPL LD00B                   ; D005
    LDA #$FF                    ; D007
    STA $01                     ; D009
LD00B:
    LDA $8E                     ; D00B
    CLC                         ; D00D
    ADC $7F                     ; D00E
    STA $8E                     ; D010
    LDA $8F                     ; D012
    ADC $01                     ; D014
    STA $8F                     ; D016
LD018:
    RTS                         ; D018
ApplyMapScroll:
    LDA $80                     ; D019
    AND #$01                    ; D01B
    BEQ LD039                   ; D01D
    LDA $7F                     ; D01F
    CMP #$80                    ; D021
    BCS LD039                   ; D023
    LDA ScrollX                 ; D025
    CLC                         ; D027
    ADC $7F                     ; D028
    STA ScrollX                 ; D02A
    LSR A                       ; D02C
    LSR A                       ; D02D
    LSR A                       ; D02E
    CMP $67                     ; D02F
    BEQ LD039                   ; D031
    LDA $87                     ; D033
    ORA #$01                    ; D035
    STA $87                     ; D037
LD039:
    LDA $80                     ; D039
    AND #$02                    ; D03B
    BEQ LD059                   ; D03D
    LDA $7F                     ; D03F
    CMP #$80                    ; D041
    BCC LD059                   ; D043
    LDA ScrollX                 ; D045
    CLC                         ; D047
    ADC $7F                     ; D048
    STA ScrollX                 ; D04A
    LSR A                       ; D04C
    LSR A                       ; D04D
    LSR A                       ; D04E
    CMP $67                     ; D04F
    BEQ LD059                   ; D051
    LDA $87                     ; D053
    ORA #$02                    ; D055
    STA $87                     ; D057
LD059:
    LDA $80                     ; D059
    AND #$04                    ; D05B
    BEQ LD07F                   ; D05D
    LDA $7E                     ; D05F
    CMP #$80                    ; D061
    BCS LD07F                   ; D063
    LDA ScrollY                 ; D065
    CLC                         ; D067
    ADC $7E                     ; D068
    CMP #$F0                    ; D06A
    BCC LD070                   ; D06C
    LDA #$00                    ; D06E
LD070:
    STA ScrollY                 ; D070
    LSR A                       ; D072
    LSR A                       ; D073
    LSR A                       ; D074
    CMP $66                     ; D075
    BEQ LD07F                   ; D077
    LDA $87                     ; D079
    ORA #$04                    ; D07B
    STA $87                     ; D07D
LD07F:
    LDA $80                     ; D07F
    AND #$08                    ; D081
    BEQ LD0A4                   ; D083
    LDA $7E                     ; D085
    CMP #$80                    ; D087
    BCC LD0A4                   ; D089
    LDA ScrollY                 ; D08B
    CLC                         ; D08D
    ADC $7E                     ; D08E
    BCS LD095                   ; D090
    SEC                         ; D092
    SBC #$10                    ; D093
LD095:
    STA ScrollY                 ; D095
    LSR A                       ; D097
    LSR A                       ; D098
    LSR A                       ; D099
    CMP $66                     ; D09A
    BEQ LD0A4                   ; D09C
    LDA $87                     ; D09E
    ORA #$08                    ; D0A0
    STA $87                     ; D0A2
LD0A4:
    RTS                         ; D0A4
MoveMapCamera:
    LDA $87                     ; D0A5
    AND #$01                    ; D0A7
    BEQ LD0D6                   ; D0A9
    INC $67                     ; D0AB
    LDA $67                     ; D0AD
    AND #$1F                    ; D0AF
    STA $67                     ; D0B1
    AND #$01                    ; D0B3
    BNE LD0D6                   ; D0B5
    INC $63                     ; D0B7
    LDA $63                     ; D0B9
    CMP #$10                    ; D0BB
    BCC LD0D6                   ; D0BD
    LDA #$00                    ; D0BF
    STA $63                     ; D0C1
    INC $5F                     ; D0C3
    LDA $0500                   ; D0C5
    AND #$40                    ; D0C8
    BEQ LD0D6                   ; D0CA
    LDA $5F                     ; D0CC
    CMP $6F                     ; D0CE
    BNE LD0D6                   ; D0D0
    LDA #$00                    ; D0D2
    STA $5F                     ; D0D4
LD0D6:
    LDA $87                     ; D0D6
    AND #$02                    ; D0D8
    BEQ LD10A                   ; D0DA
    DEC $67                     ; D0DC
    LDA $67                     ; D0DE
    AND #$1F                    ; D0E0
    STA $67                     ; D0E2
    AND #$01                    ; D0E4
    BEQ LD10A                   ; D0E6
    DEC $63                     ; D0E8
    LDA $63                     ; D0EA
    CMP #$FF                    ; D0EC
    BCC LD10A                   ; D0EE
    LDA #$0F                    ; D0F0
    STA $63                     ; D0F2
    DEC $5F                     ; D0F4
    LDA $0500                   ; D0F6
    AND #$40                    ; D0F9
    BEQ LD10A                   ; D0FB
    LDA $5F                     ; D0FD
    CMP #$FF                    ; D0FF
    BNE LD10A                   ; D101
    LDA $6F                     ; D103
    SEC                         ; D105
    SBC #$01                    ; D106
    STA $5F                     ; D108
LD10A:
    LDA $87                     ; D10A
    AND #$04                    ; D10C
    BEQ LD13F                   ; D10E
    INC $66                     ; D110
    LDA $66                     ; D112
    CMP #$1E                    ; D114
    BNE LD11A                   ; D116
    LDA #$00                    ; D118
LD11A:
    STA $66                     ; D11A
    AND #$01                    ; D11C
    BNE LD13F                   ; D11E
    INC $62                     ; D120
    LDA $62                     ; D122
    CMP #$10                    ; D124
    BCC LD13F                   ; D126
    LDA #$00                    ; D128
    STA $62                     ; D12A
    INC $5E                     ; D12C
    LDA $0500                   ; D12E
    AND #$80                    ; D131
    BEQ LD13F                   ; D133
    LDA $5E                     ; D135
    CMP $6E                     ; D137
    BNE LD13F                   ; D139
    LDA #$00                    ; D13B
    STA $5E                     ; D13D
LD13F:
    LDA $87                     ; D13F
    AND #$08                    ; D141
    BEQ LD177                   ; D143
    DEC $66                     ; D145
    LDA $66                     ; D147
    CMP #$FF                    ; D149
    BNE LD14F                   ; D14B
    LDA #$1D                    ; D14D
LD14F:
    STA $66                     ; D14F
    AND #$01                    ; D151
    BEQ LD177                   ; D153
    DEC $62                     ; D155
    LDA $62                     ; D157
    CMP #$FF                    ; D159
    BCC LD177                   ; D15B
    LDA #$0F                    ; D15D
    STA $62                     ; D15F
    DEC $5E                     ; D161
    LDA $0500                   ; D163
    AND #$80                    ; D166
    BEQ LD177                   ; D168
    LDA $5E                     ; D16A
    CMP #$FF                    ; D16C
    BNE LD177                   ; D16E
    LDA $6E                     ; D170
    SEC                         ; D172
    SBC #$01                    ; D173
    STA $5E                     ; D175
LD177:
    RTS                         ; D177
DrawMapEdgeRight:
    LDA $87                     ; D178
    AND #$01                    ; D17A
    BEQ LD1B6                   ; D17C
    LDA $5E                     ; D17E
    STA $60                     ; D180
    LDA $5F                     ; D182
    STA $61                     ; D184
    LDA $62                     ; D186
    STA $64                     ; D188
    LDA $63                     ; D18A
    CLC                         ; D18C
    ADC #$10                    ; D18D
    CMP #$10                    ; D18F
    BCC LD1A4                   ; D191
    INC $61                     ; D193
    PHA                         ; D195
    LDA $61                     ; D196
    CMP $6F                     ; D198
    BNE LD1A0                   ; D19A
    LDA #$00                    ; D19C
    STA $61                     ; D19E
LD1A0:
    PLA                         ; D1A0
    SEC                         ; D1A1
    SBC #$10                    ; D1A2
LD1A4:
    STA $65                     ; D1A4
    LDA $66                     ; D1A6
    STA $68                     ; D1A8
    LDA $67                     ; D1AA
    CLC                         ; D1AC
    ADC #$20                    ; D1AD
    AND #$1F                    ; D1AF
    STA $69                     ; D1B1
    JSR BuildMapColumn          ; D1B3
LD1B6:
    RTS                         ; D1B6
DrawMapEdgeLeft:
    LDA $87                     ; D1B7
    AND #$02                    ; D1B9
    BEQ LD1D8                   ; D1BB
    LDA $5E                     ; D1BD
    STA $60                     ; D1BF
    LDA $5F                     ; D1C1
    STA $61                     ; D1C3
    LDA $62                     ; D1C5
    STA $64                     ; D1C7
    LDA $63                     ; D1C9
    STA $65                     ; D1CB
    LDA $66                     ; D1CD
    STA $68                     ; D1CF
    LDA $67                     ; D1D1
    STA $69                     ; D1D3
    JSR BuildMapColumn          ; D1D5
LD1D8:
    RTS                         ; D1D8
DrawMapEdgeBottom:
    LDA $87                     ; D1D9
    AND #$04                    ; D1DB
    BEQ LD21C                   ; D1DD
    LDA $5E                     ; D1DF
    STA $60                     ; D1E1
    LDA $5F                     ; D1E3
    STA $61                     ; D1E5
    LDA $62                     ; D1E7
    CLC                         ; D1E9
    ADC #$0F                    ; D1EA
    CMP #$10                    ; D1EC
    BCC LD201                   ; D1EE
    INC $60                     ; D1F0
    PHA                         ; D1F2
    LDA $60                     ; D1F3
    CMP $6E                     ; D1F5
    BNE LD1FD                   ; D1F7
    LDA #$00                    ; D1F9
    STA $60                     ; D1FB
LD1FD:
    PLA                         ; D1FD
    SEC                         ; D1FE
    SBC #$10                    ; D1FF
LD201:
    STA $64                     ; D201
    LDA $63                     ; D203
    STA $65                     ; D205
    LDA $66                     ; D207
    CLC                         ; D209
    ADC #$1E                    ; D20A
    CMP #$1E                    ; D20C
    BCC LD213                   ; D20E
    SEC                         ; D210
    SBC #$1E                    ; D211
LD213:
    STA $68                     ; D213
    LDA $67                     ; D215
    STA $69                     ; D217
    JSR BuildMapRow             ; D219
LD21C:
    RTS                         ; D21C
DrawMapEdgeTop:
    LDA $87                     ; D21D
    AND #$08                    ; D21F
    BEQ LD23E                   ; D221
    LDA $5E                     ; D223
    STA $60                     ; D225
    LDA $5F                     ; D227
    STA $61                     ; D229
    LDA $62                     ; D22B
    STA $64                     ; D22D
    LDA $63                     ; D22F
    STA $65                     ; D231
    LDA $66                     ; D233
    STA $68                     ; D235
    LDA $67                     ; D237
    STA $69                     ; D239
    JSR BuildMapRow             ; D23B
LD23E:
    RTS                         ; D23E
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA $0500                   ; D23F
    AND #$40                    ; D242
    BNE LD283                   ; D244
    LDA $7F                     ; D246
    CMP #$80                    ; D248
    BCS LD265                   ; D24A
    LDA #$10                    ; D24C
    STA $0F                     ; D24E
    JSR CheckMapRightEdge       ; D250
    BCC LD265                   ; D253
    LDA ScrollX                 ; D255
    AND #$0F                    ; D257
    BEQ LD261                   ; D259
    LDA $80                     ; D25B
    AND #$01                    ; D25D
    BNE LD265                   ; D25F
LD261:
    LDA #$00                    ; D261
    STA $7F                     ; D263
LD265:
    LDA $7F                     ; D265
    CMP #$80                    ; D267
    BCC LD283                   ; D269
    LDA $5F                     ; D26B
    BNE LD283                   ; D26D
    LDA $63                     ; D26F
    BNE LD283                   ; D271
    LDA ScrollX                 ; D273
    AND #$0F                    ; D275
    BEQ LD27F                   ; D277
    LDA $80                     ; D279
    AND #$02                    ; D27B
    BNE LD283                   ; D27D
LD27F:
    LDA #$00                    ; D27F
    STA $7F                     ; D281
LD283:
    LDA $0500                   ; D283
    AND #$80                    ; D286
    BNE LD2C7                   ; D288
    LDA $7E                     ; D28A
    CMP #$80                    ; D28C
    BCS LD2A9                   ; D28E
    LDA #$0F                    ; D290
    STA $0F                     ; D292
    JSR CheckMapBottomEdge      ; D294
    BCC LD2A9                   ; D297
    LDA ScrollY                 ; D299
    AND #$0F                    ; D29B
    BEQ LD2A5                   ; D29D
    LDA $80                     ; D29F
    AND #$04                    ; D2A1
    BNE LD2A9                   ; D2A3
LD2A5:
    LDA #$00                    ; D2A5
    STA $7E                     ; D2A7
LD2A9:
    LDA $7E                     ; D2A9
    CMP #$80                    ; D2AB
    BCC LD2C7                   ; D2AD
    LDA $5E                     ; D2AF
    BNE LD2C7                   ; D2B1
    LDA $62                     ; D2B3
    BNE LD2C7                   ; D2B5
    LDA ScrollY                 ; D2B7
    AND #$0F                    ; D2B9
    BEQ LD2C3                   ; D2BB
    LDA $80                     ; D2BD
    AND #$08                    ; D2BF
    BNE LD2C7                   ; D2C1
LD2C3:
    LDA #$00                    ; D2C3
    STA $7E                     ; D2C5
LD2C7:
    RTS                         ; D2C7
GetMapScreenInfo:
    LDA $60                     ; D2C8
    STA $00                     ; D2CA
    LDA $6F                     ; D2CC
    STA $01                     ; D2CE
    JSR Multiply8x8             ; D2D0
    LDA $02                     ; D2D3
    CLC                         ; D2D5
    ADC $61                     ; D2D6
    TAY                         ; D2D8
    LDA ($7A),Y                 ; D2D9
    RTS                         ; D2DB
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA $0500                   ; D2DC
    AND #$40                    ; D2DF
    BNE LD352                   ; D2E1
    LDA $7F                     ; D2E3
    CMP #$80                    ; D2E5
    BCS LD31C                   ; D2E7
    LDA $69                     ; D2E9
    AND #$01                    ; D2EB
    BEQ LD31C                   ; D2ED
    LDA ScrollX                 ; D2EF
    CLC                         ; D2F1
    ADC $7F                     ; D2F2
    LSR A                       ; D2F4
    LSR A                       ; D2F5
    LSR A                       ; D2F6
    CMP $69                     ; D2F7
    BEQ LD31C                   ; D2F9
    LDA #$11                    ; D2FB
    STA $0F                     ; D2FD
    JSR CheckMapRightEdge       ; D2FF
    BCS LD313                   ; D302
    LDA $65                     ; D304
    CMP #$0F                    ; D306
    BCC LD31C                   ; D308
    INC $61                     ; D30A
    JSR GetMapScreenInfo        ; D30C
    AND #$01                    ; D30F
    BNE LD31C                   ; D311
LD313:
    LDA #$08                    ; D313
    SEC                         ; D315
    SBC ScrollX                 ; D316
    AND #$07                    ; D318
    STA $7F                     ; D31A
LD31C:
    LDA $7F                     ; D31C
    CMP #$80                    ; D31E
    BCC LD352                   ; D320
    LDA $69                     ; D322
    AND #$01                    ; D324
    BNE LD352                   ; D326
    LDA ScrollX                 ; D328
    CLC                         ; D32A
    ADC $7F                     ; D32B
    LSR A                       ; D32D
    LSR A                       ; D32E
    LSR A                       ; D32F
    CMP $69                     ; D330
    BEQ LD352                   ; D332
    LDA $61                     ; D334
    ORA $65                     ; D336
    BEQ LD347                   ; D338
    LDA $65                     ; D33A
    BNE LD352                   ; D33C
    DEC $61                     ; D33E
    JSR GetMapScreenInfo        ; D340
    AND #$02                    ; D343
    BNE LD352                   ; D345
LD347:
    LDA ScrollX                 ; D347
    AND #$07                    ; D349
    EOR #$FF                    ; D34B
    CLC                         ; D34D
    ADC #$01                    ; D34E
    STA $7F                     ; D350
LD352:
    LDA $0500                   ; D352
    AND #$80                    ; D355
    BNE LD3C8                   ; D357
    LDA $7E                     ; D359
    CMP #$80                    ; D35B
    BCS LD392                   ; D35D
    LDA $68                     ; D35F
    AND #$01                    ; D361
    BEQ LD392                   ; D363
    LDA ScrollY                 ; D365
    CLC                         ; D367
    ADC $7E                     ; D368
    LSR A                       ; D36A
    LSR A                       ; D36B
    LSR A                       ; D36C
    CMP $68                     ; D36D
    BEQ LD392                   ; D36F
    LDA #$10                    ; D371
    STA $0F                     ; D373
    JSR CheckMapBottomEdge      ; D375
    BCS LD389                   ; D378
    LDA $64                     ; D37A
    CMP #$0E                    ; D37C
    BCC LD392                   ; D37E
    INC $60                     ; D380
    JSR GetMapScreenInfo        ; D382
    AND #$04                    ; D385
    BNE LD392                   ; D387
LD389:
    LDA #$08                    ; D389
    SEC                         ; D38B
    SBC ScrollY                 ; D38C
    AND #$07                    ; D38E
    STA $7E                     ; D390
LD392:
    LDA $7E                     ; D392
    CMP #$80                    ; D394
    BCC LD3C8                   ; D396
    LDA $68                     ; D398
    AND #$01                    ; D39A
    BNE LD3C8                   ; D39C
    LDA ScrollY                 ; D39E
    CLC                         ; D3A0
    ADC $7E                     ; D3A1
    LSR A                       ; D3A3
    LSR A                       ; D3A4
    LSR A                       ; D3A5
    CMP $68                     ; D3A6
    BEQ LD3C8                   ; D3A8
    LDA $60                     ; D3AA
    ORA $64                     ; D3AC
    BEQ LD3BD                   ; D3AE
    LDA $64                     ; D3B0
    BNE LD3C8                   ; D3B2
    DEC $60                     ; D3B4
    JSR GetMapScreenInfo        ; D3B6
    AND #$08                    ; D3B9
    BNE LD3C8                   ; D3BB
LD3BD:
    LDA ScrollY                 ; D3BD
    AND #$07                    ; D3BF
    EOR #$FF                    ; D3C1
    CLC                         ; D3C3
    ADC #$01                    ; D3C4
    STA $7E                     ; D3C6
LD3C8:
    RTS                         ; D3C8
UpdateScreenScrollFlags:
    LDA $5E                     ; D3C9
    STA $60                     ; D3CB
    LDA $5F                     ; D3CD
    STA $61                     ; D3CF
    LDA $62                     ; D3D1
    STA $64                     ; D3D3
    LDA $63                     ; D3D5
    STA $65                     ; D3D7
    LDA $66                     ; D3D9
    STA $68                     ; D3DB
    LDA $67                     ; D3DD
    STA $69                     ; D3DF
    LDA $80                     ; D3E1
    AND #$50                    ; D3E3
    BNE LD425                   ; D3E5
    LDA $64                     ; D3E7
    BNE LD406                   ; D3E9
    LDA $68                     ; D3EB
    AND #$01                    ; D3ED
    BNE LD406                   ; D3EF
    LDA ScrollY                 ; D3F1
    AND #$07                    ; D3F3
    BNE LD406                   ; D3F5
    LDA $80                     ; D3F7
    AND #$03                    ; D3F9
    STA $80                     ; D3FB
    JSR GetMapScreenInfo        ; D3FD
    AND #$0C                    ; D400
    ORA $80                     ; D402
    STA $80                     ; D404
LD406:
    LDA $65                     ; D406
    BNE LD425                   ; D408
    LDA $69                     ; D40A
    AND #$01                    ; D40C
    BNE LD425                   ; D40E
    LDA ScrollX                 ; D410
    AND #$07                    ; D412
    BNE LD425                   ; D414
    LDA $80                     ; D416
    AND #$0C                    ; D418
    STA $80                     ; D41A
    JSR GetMapScreenInfo        ; D41C
    AND #$03                    ; D41F
    ORA $80                     ; D421
    STA $80                     ; D423
LD425:
    RTS                         ; D425
CheckMapRightEdge:
    LDA $5F                     ; D426
    STA $00                     ; D428
    LDA #$00                    ; D42A
    STA $01                     ; D42C
    ASL $00                     ; D42E
    ROL $01                     ; D430
    ASL $00                     ; D432
    ROL $01                     ; D434
    ASL $00                     ; D436
    ROL $01                     ; D438
    ASL $00                     ; D43A
    ROL $01                     ; D43C
    LDA $00                     ; D43E
    CLC                         ; D440
    ADC $63                     ; D441
    STA $00                     ; D443
    LDA $01                     ; D445
    ADC #$00                    ; D447
    STA $01                     ; D449
    LDA $00                     ; D44B
    CLC                         ; D44D
    ADC $0F                     ; D44E
    STA $00                     ; D450
    LDA $01                     ; D452
    ADC #$00                    ; D454
    STA $01                     ; D456
    LDA $00                     ; D458
    SEC                         ; D45A
    SBC $90                     ; D45B
    LDA $01                     ; D45D
    SBC $91                     ; D45F
    RTS                         ; D461
CheckMapBottomEdge:
    LDA $5E                     ; D462
    STA $00                     ; D464
    LDA #$00                    ; D466
    STA $01                     ; D468
    ASL $00                     ; D46A
    ROL $01                     ; D46C
    ASL $00                     ; D46E
    ROL $01                     ; D470
    ASL $00                     ; D472
    ROL $01                     ; D474
    ASL $00                     ; D476
    ROL $01                     ; D478
    LDA $00                     ; D47A
    CLC                         ; D47C
    ADC $62                     ; D47D
    STA $00                     ; D47F
    LDA $01                     ; D481
    ADC #$00                    ; D483
    STA $01                     ; D485
    LDA $00                     ; D487
    CLC                         ; D489
    ADC $0F                     ; D48A
    STA $00                     ; D48C
    LDA $01                     ; D48E
    ADC #$00                    ; D490
    STA $01                     ; D492
    LDA $00                     ; D494
    SEC                         ; D496
    SBC $70                     ; D497
    LDA $01                     ; D499
    SBC $71                     ; D49B
    RTS                         ; D49D
SetMetatileAttribute:
    LDA $68                     ; D49E
    AND #$1C                    ; D4A0
    ASL A                       ; D4A2
    ASL A                       ; D4A3
    ASL A                       ; D4A4
    ORA $69                     ; D4A5
    LSR A                       ; D4A7
    LSR A                       ; D4A8
    TAX                         ; D4A9
    LDA $69                     ; D4AA
    AND #$02                    ; D4AC
    LSR A                       ; D4AE
    LSR A                       ; D4AF
    PHP                         ; D4B0
    LDA $68                     ; D4B1
    AND #$02                    ; D4B3
    LSR A                       ; D4B5
    PLP                         ; D4B6
    ROL A                       ; D4B7
    ASL A                       ; D4B8
    ASL A                       ; D4B9
    LDY #$04                    ; D4BA
    CLC                         ; D4BC
    ADC ($04),Y                 ; D4BD
    TAY                         ; D4BF
    LDA $0140,X                 ; D4C0
    AND LD50C,Y                 ; D4C3
    ORA LD4FC,Y                 ; D4C6
    STA $0140,X                 ; D4C9
    RTS                         ; D4CC
SetMetatileAttribute_2:
    LDA $68                     ; D4CD
    AND #$1C                    ; D4CF
    ASL A                       ; D4D1
    ASL A                       ; D4D2
    ASL A                       ; D4D3
    ORA $69                     ; D4D4
    LSR A                       ; D4D6
    LSR A                       ; D4D7
    TAX                         ; D4D8
    LDA $69                     ; D4D9
    AND #$02                    ; D4DB
    LSR A                       ; D4DD
    LSR A                       ; D4DE
    PHP                         ; D4DF
    LDA $68                     ; D4E0
    AND #$02                    ; D4E2
    LSR A                       ; D4E4
    PLP                         ; D4E5
    ROL A                       ; D4E6
    ASL A                       ; D4E7
    ASL A                       ; D4E8
    LDY #$04                    ; D4E9
    CLC                         ; D4EB
    ADC ($04),Y                 ; D4EC
    TAY                         ; D4EE
    LDA $0140,X                 ; D4EF
    AND LD50C,Y                 ; D4F2
    ORA LD4FC,Y                 ; D4F5
    STA $0140,X                 ; D4F8
    RTS                         ; D4FB
LD4FC:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD50C:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD51C:
    RTS                         ; D51C
SpawnMapObjects:
; when $87 is $80: walks the 16-byte object records of map $5C (index $0C00), copies each to $0C02-$0C11 and spawns it once the camera $8C/$8E reaches its position
    LDA $87                     ; D51D
    CMP #$80                    ; D51F
    BNE LD51C                   ; D521
    LDA $81                     ; D523
    STA Addr8000Bank            ; D525
    JSR MapRom8000              ; D527
LD52A:
    LDA $5C                     ; D52A
    ASL A                       ; D52C
    TAY                         ; D52D
    LDA LC48F,Y                 ; D52E
    STA $02                     ; D531
    LDA LC48F+1,Y               ; D533
    STA $03                     ; D536
    BCC LD544                   ; D538
    LDA LC58E+1,Y               ; D53A
    STA $02                     ; D53D
    LDA LC58E+2,Y               ; D53F
    STA $03                     ; D542
LD544:
    LDY #$04                    ; D544
    LDA ($02),Y                 ; D546
    STA $04                     ; D548
    INY                         ; D54A
    LDA ($02),Y                 ; D54B
    STA $05                     ; D54D
    LDA $0C00                   ; D54F
    STA $00                     ; D552
    LDA #$00                    ; D554
    STA $01                     ; D556
    ASL $00                     ; D558
    ROL $01                     ; D55A
    ASL $00                     ; D55C
    ROL $01                     ; D55E
    ASL $00                     ; D560
    ROL $01                     ; D562
    ASL $00                     ; D564
    ROL $01                     ; D566
    LDA $04                     ; D568
    CLC                         ; D56A
    ADC $00                     ; D56B
    STA $02                     ; D56D
    LDA $05                     ; D56F
    ADC $01                     ; D571
    STA $03                     ; D573
    LDY #$00                    ; D575
    LDA ($02),Y                 ; D577
    CMP #$FF                    ; D579
    BNE LD57E                   ; D57B
    RTS                         ; D57D
LD57E:
    STA $0C02                   ; D57E
    INY                         ; D581
    LDA ($02),Y                 ; D582
    STA $0C03                   ; D584
    INY                         ; D587
    LDA ($02),Y                 ; D588
    STA $0C04                   ; D58A
    INY                         ; D58D
    LDA ($02),Y                 ; D58E
    STA $0C05                   ; D590
    INY                         ; D593
    LDA ($02),Y                 ; D594
    STA $0C06                   ; D596
    INY                         ; D599
    LDA ($02),Y                 ; D59A
    STA $0C07                   ; D59C
    INY                         ; D59F
    LDA ($02),Y                 ; D5A0
    STA $0C08                   ; D5A2
    INY                         ; D5A5
    LDA ($02),Y                 ; D5A6
    STA $0C09                   ; D5A8
    INY                         ; D5AB
    LDA ($02),Y                 ; D5AC
    STA $0C0A                   ; D5AE
    INY                         ; D5B1
    LDA ($02),Y                 ; D5B2
    STA $0C0B                   ; D5B4
    INY                         ; D5B7
    LDA ($02),Y                 ; D5B8
    STA $0C0C                   ; D5BA
    INY                         ; D5BD
    LDA ($02),Y                 ; D5BE
    STA $0C0D                   ; D5C0
    INY                         ; D5C3
    LDA ($02),Y                 ; D5C4
    STA $0C0E                   ; D5C6
    INY                         ; D5C9
    LDA ($02),Y                 ; D5CA
    STA $0C0F                   ; D5CC
    INY                         ; D5CF
    LDA ($02),Y                 ; D5D0
    STA $0C10                   ; D5D2
    INY                         ; D5D5
    LDA ($02),Y                 ; D5D6
    STA $0C11                   ; D5D8
    LDA $0C06                   ; D5DB
    SEC                         ; D5DE
    SBC $8C                     ; D5DF
    LDA $0C07                   ; D5E1
    SBC $8D                     ; D5E4
    BNE LD606                   ; D5E6
    LDA $0C08                   ; D5E8
    SEC                         ; D5EB
    SBC $8E                     ; D5EC
    LDA $0C09                   ; D5EE
    SBC $8F                     ; D5F1
    BNE LD606                   ; D5F3
    LDA $0C0A                   ; D5F5
    AND #$3F                    ; D5F8
    STA $0C0A                   ; D5FA
    JSR SpawnMapRecord          ; D5FD
    INC $0C00                   ; D600
    JMP LD52A                   ; D603
LD606:
    RTS                         ; D606
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below
    LDA $0C0A                   ; D607
    AND #$30                    ; D60A
    LSR A                       ; D60C
    LSR A                       ; D60D
    LSR A                       ; D60E
    LSR A                       ; D60F
    JSR JumpTableA              ; D610
    .word SpawnMapRecordSlots1to3; D613
    .word SpawnMapRecordSlot15  ; D615
    .word SpawnMapRecordSlot15  ; D617
    .word SpawnMapRecordSlot4   ; D619
SpawnMapRecordSlots1to3:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlots1to3
    LDA $0C0A                   ; D61B
    AND #$0F                    ; D61E
    STA $0C0A                   ; D620
    LDA #$02                    ; D623
    STA $04                     ; D625
    LDA #$0C                    ; D627
    STA $05                     ; D629
    JSR EmptyRoutine            ; D62B
    JSR SpawnObjectSlots1to3    ; D62E
    RTS                         ; D631
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, SpawnObjectSlot15
    LDA $0C0A                   ; D632
    AND #$3F                    ; D635
    STA $0C0A                   ; D637
    LDA #$02                    ; D63A
    STA $04                     ; D63C
    LDA #$0C                    ; D63E
    STA $05                     ; D640
    JSR EmptyRoutine            ; D642
    JSR SpawnObjectSlot15       ; D645
    RTS                         ; D648
SpawnMapRecordSlot4:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlot4
    LDA $0C0A                   ; D649
    AND #$0F                    ; D64C
    STA $0C0A                   ; D64E
    LDA #$02                    ; D651
    STA $04                     ; D653
    LDA #$0C                    ; D655
    STA $05                     ; D657
    JSR EmptyRoutine            ; D659
    JSR SpawnObjectSlot4        ; D65C
    RTS                         ; D65F
HitCenterOfX:
    JSR HitCenterYOfX           ; D660
    JSR HitCenterXOfX           ; D663
    RTS                         ; D666
HitCenterYOfX:
    LDA $0A80,X                 ; D667
    CLC                         ; D66A
    ADC $0A60,X                 ; D66B
    LSR A                       ; D66E
    STA $0E                     ; D66F
    LDA EVTYPosiL,X             ; D671
    SEC                         ; D674
    SBC $0A60,X                 ; D675
    STA $12                     ; D678
    LDA $0850,X                 ; D67A
    SBC #$00                    ; D67D
    STA $13                     ; D67F
    LDA $12                     ; D681
    CLC                         ; D683
    ADC $0E                     ; D684
    STA $12                     ; D686
    LDA $13                     ; D688
    ADC #$00                    ; D68A
    STA $13                     ; D68C
    RTS                         ; D68E
HitCenterXOfX:
    LDA $0A90,X                 ; D68F
    CLC                         ; D692
    ADC $0A70,X                 ; D693
    LSR A                       ; D696
    STA $10                     ; D697
    LDA EVTXPosiL,X             ; D699
    SEC                         ; D69C
    SBC $0A70,X                 ; D69D
    STA $14                     ; D6A0
    LDA $0880,X                 ; D6A2
    SBC #$00                    ; D6A5
    STA $15                     ; D6A7
    LDA $14                     ; D6A9
    CLC                         ; D6AB
    ADC $10                     ; D6AC
    STA $14                     ; D6AE
    LDA $15                     ; D6B0
    ADC #$00                    ; D6B2
    STA $15                     ; D6B4
    RTS                         ; D6B6
HitCenterOfY:
    JSR HitCenterYOfY           ; D6B7
    JSR HitCenterXOfY           ; D6BA
    RTS                         ; D6BD
HitCenterYOfY:
    LDA $0A80,Y                 ; D6BE
    CLC                         ; D6C1
    ADC $0A60,Y                 ; D6C2
    LSR A                       ; D6C5
    STA $00                     ; D6C6
    LDA EVTYPosiL,Y             ; D6C8
    SEC                         ; D6CB
    SBC $0A60,Y                 ; D6CC
    STA $06                     ; D6CF
    LDA $0850,Y                 ; D6D1
    SBC #$00                    ; D6D4
    STA $07                     ; D6D6
    LDA $06                     ; D6D8
    CLC                         ; D6DA
    ADC $00                     ; D6DB
    STA $06                     ; D6DD
    LDA $07                     ; D6DF
    ADC #$00                    ; D6E1
    STA $07                     ; D6E3
    RTS                         ; D6E5
HitCenterXOfY:
    LDA $0A90,Y                 ; D6E6
    CLC                         ; D6E9
    ADC $0A70,Y                 ; D6EA
    LSR A                       ; D6ED
    STA $04                     ; D6EE
    LDA EVTXPosiL,Y             ; D6F0
    SEC                         ; D6F3
    SBC $0A70,Y                 ; D6F4
    STA $02                     ; D6F7
    LDA $0880,Y                 ; D6F9
    SBC #$00                    ; D6FC
    STA $03                     ; D6FE
    LDA $02                     ; D700
    CLC                         ; D702
    ADC $04                     ; D703
    STA $02                     ; D705
    LDA $03                     ; D707
    ADC #$00                    ; D709
    STA $03                     ; D70B
    RTS                         ; D70D
TestHitOverlap:
    LDA $0E                     ; D70E
    CLC                         ; D710
    ADC $00                     ; D711
    STA $00                     ; D713
    LDA $10                     ; D715
    CLC                         ; D717
    ADC $04                     ; D718
    STA $04                     ; D71A
    LDA $12                     ; D71C
    SEC                         ; D71E
    SBC $06                     ; D71F
    STA $06                     ; D721
    LDA $13                     ; D723
    SBC $07                     ; D725
    STA $07                     ; D727
    BPL LD73C                   ; D729
    LDA $06                     ; D72B
    EOR #$FF                    ; D72D
    CLC                         ; D72F
    ADC #$01                    ; D730
    STA $06                     ; D732
    LDA $07                     ; D734
    EOR #$FF                    ; D736
    ADC #$00                    ; D738
    STA $07                     ; D73A
LD73C:
    LDA $14                     ; D73C
    SEC                         ; D73E
    SBC $02                     ; D73F
    STA $02                     ; D741
    LDA $15                     ; D743
    SBC $03                     ; D745
    STA $03                     ; D747
    BPL LD75C                   ; D749
    LDA $02                     ; D74B
    EOR #$FF                    ; D74D
    CLC                         ; D74F
    ADC #$01                    ; D750
    STA $02                     ; D752
    LDA $03                     ; D754
    EOR #$FF                    ; D756
    ADC #$00                    ; D758
    STA $03                     ; D75A
LD75C:
    LDA $07                     ; D75C
    BNE LD76F                   ; D75E
    LDA $03                     ; D760
    BNE LD76F                   ; D762
    LDA $00                     ; D764
    CMP $06                     ; D766
    BCC LD770                   ; D768
    LDA $04                     ; D76A
    CMP $02                     ; D76C
    RTS                         ; D76E
LD76F:
    CLC                         ; D76F
LD770:
    RTS                         ; D770
RecordHit:
    TXA                         ; D771
    ORA #$40                    ; D772
    STA $09E0,Y                 ; D774
    TYA                         ; D777
    ORA #$40                    ; D778
    STA $09E0,X                 ; D77A
    LDA $09B0,X                 ; D77D
    CMP #$FF                    ; D780
    BEQ LD78F                   ; D782
    SEC                         ; D784
    SBC $09C0,Y                 ; D785
    BCS LD78C                   ; D788
    LDA #$00                    ; D78A
LD78C:
    STA $09B0,X                 ; D78C
LD78F:
    LDA $09B0,Y                 ; D78F
    CMP #$FF                    ; D792
    BEQ LD7A1                   ; D794
    SEC                         ; D796
    SBC $09C0,X                 ; D797
    BCS LD79E                   ; D79A
    LDA #$00                    ; D79C
LD79E:
    STA $09B0,Y                 ; D79E
LD7A1:
    RTS                         ; D7A1
    LDX #$00                    ; D7A2
LD7A4:
    LDA $09D0,X                 ; D7A4
    AND #$0F                    ; D7A7
    BEQ LD7CE                   ; D7A9
    JSR HitCenterOfX            ; D7AB
    LDY #$0E                    ; D7AE
LD7B0:
    TYA                         ; D7B0
    EOR FrameCounter            ; D7B1
    AND #$01                    ; D7B3
    BNE LD7C9                   ; D7B5
    LDA $09D0,Y                 ; D7B7
    AND #$0F                    ; D7BA
    BEQ LD7C9                   ; D7BC
    JSR HitCenterOfY            ; D7BE
    JSR TestHitOverlap          ; D7C1
    BCC LD7C9                   ; D7C4
    JSR RecordHit               ; D7C6
LD7C9:
    INY                         ; D7C9
    CPY #$0F                    ; D7CA
    BNE LD7B0                   ; D7CC
LD7CE:
    INX                         ; D7CE
    CPX #$01                    ; D7CF
    BNE LD7A4                   ; D7D1
    RTS                         ; D7D3
CheckPlayerHits:
; object 0 against objects 1-3 (hit flags $09D0, alternate objects on odd/even frames): HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$00                    ; D7D4
LD7D6:
    LDA $09D0,X                 ; D7D6
    AND #$0F                    ; D7D9
    BEQ LD800                   ; D7DB
    JSR HitCenterOfX            ; D7DD
    LDY #$01                    ; D7E0
LD7E2:
    TYA                         ; D7E2
    EOR FrameCounter            ; D7E3
    AND #$01                    ; D7E5
    BNE LD7FB                   ; D7E7
    LDA $09D0,Y                 ; D7E9
    AND #$0F                    ; D7EC
    BEQ LD7FB                   ; D7EE
    JSR HitCenterOfY            ; D7F0
    JSR TestHitOverlap          ; D7F3
    BCC LD7FB                   ; D7F6
    JSR RecordHit               ; D7F8
LD7FB:
    INY                         ; D7FB
    CPY #$04                    ; D7FC
    BNE LD7E2                   ; D7FE
LD800:
    INX                         ; D800
    CPX #$01                    ; D801
    BNE LD7D6                   ; D803
    RTS                         ; D805
CheckPlayerHitsObject4:
; object 0 against object 4 (same test as CheckPlayerHits)
    LDX #$00                    ; D806
LD808:
    LDA $09D0,X                 ; D808
    AND #$0F                    ; D80B
    BEQ LD832                   ; D80D
    JSR HitCenterOfX            ; D80F
    LDY #$04                    ; D812
LD814:
    TYA                         ; D814
    EOR FrameCounter            ; D815
    AND #$01                    ; D817
    BNE LD82D                   ; D819
    LDA $09D0,Y                 ; D81B
    AND #$0F                    ; D81E
    BEQ LD82D                   ; D820
    JSR HitCenterOfY            ; D822
    JSR TestHitOverlap          ; D825
    BCC LD82D                   ; D828
    JSR RecordHit               ; D82A
LD82D:
    INY                         ; D82D
    CPY #$05                    ; D82E
    BNE LD814                   ; D830
LD832:
    INX                         ; D832
    CPX #$01                    ; D833
    BNE LD808                   ; D835
    RTS                         ; D837
    LDX #$01                    ; D838
LD83A:
    LDA $09D0,X                 ; D83A
    AND #$0F                    ; D83D
    BEQ LD864                   ; D83F
    JSR HitCenterOfX            ; D841
    LDY #$05                    ; D844
LD846:
    TYA                         ; D846
    EOR FrameCounter            ; D847
    AND #$01                    ; D849
    BNE LD85F                   ; D84B
    LDA $09D0,Y                 ; D84D
    AND #$0F                    ; D850
    BEQ LD85F                   ; D852
    JSR HitCenterOfY            ; D854
    JSR TestHitOverlap          ; D857
    BCC LD85F                   ; D85A
    JSR RecordHit               ; D85C
LD85F:
    INY                         ; D85F
    CPY #$0E                    ; D860
    BNE LD846                   ; D862
LD864:
    INX                         ; D864
    CPX #$04                    ; D865
    BNE LD83A                   ; D867
    RTS                         ; D869
CheckObjectsHitObject4:
; objects 1-3 against object 4: HitCenterOfX/OfY, TestHitOverlap, RecordHit
    LDX #$01                    ; D86A
LD86C:
    LDA $09D0,X                 ; D86C
    AND #$0F                    ; D86F
    BEQ LD896                   ; D871
    JSR HitCenterOfX            ; D873
    LDY #$04                    ; D876
LD878:
    TYA                         ; D878
    EOR FrameCounter            ; D879
    AND #$01                    ; D87B
    BNE LD891                   ; D87D
    LDA $09D0,Y                 ; D87F
    AND #$0F                    ; D882
    BEQ LD891                   ; D884
    JSR HitCenterOfY            ; D886
    JSR TestHitOverlap          ; D889
    BCC LD891                   ; D88C
    JSR RecordHit               ; D88E
LD891:
    INY                         ; D891
    CPY #$05                    ; D892
    BNE LD878                   ; D894
LD896:
    INX                         ; D896
    CPX #$04                    ; D897
    BNE LD86C                   ; D899
    RTS                         ; D89B
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$60
    .byte $D6,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $B7,$D6,$20,$0E,$D7,$90,$0B,$20,$71,$D7,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; D8D9
LD8DB:
    LDA $09E0,X                 ; D8DB
    AND #$40                    ; D8DE
    BEQ LD8EA                   ; D8E0
    LDA $09E0,X                 ; D8E2
    AND #$BF                    ; D8E5
    STA $09E0,X                 ; D8E7
LD8EA:
    INX                         ; D8EA
    CPX #$10                    ; D8EB
    BNE LD8DB                   ; D8ED
    RTS                         ; D8EF
SilenceSquare1:
    LDA #$30                    ; D8F0
    STA SQ1_VOL                 ; D8F2
    STA $0556                   ; D8F5
    LDA #$7F                    ; D8F8
    STA SQ1_SWEEP               ; D8FA
    STA $0557                   ; D8FD
    LDA #$00                    ; D900
    STA SQ1_LO                  ; D902
    STA $0558                   ; D905
    LDA #$00                    ; D908
    STA SQ1_HI                  ; D90A
    STA $0559                   ; D90D
    RTS                         ; D910
    .byte $AD,$50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01
    .byte $85,$01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; D92C
    ROR $00                     ; D92E
    LSR $01                     ; D930
    ROR $00                     ; D932
    LSR $01                     ; D934
    ROR $00                     ; D936
    LDA $00                     ; D938
    STA $0550                   ; D93A
    RTS                         ; D93D
    .incbin "baserom.bin", $27D93E, $051C   ; never accessed in recorded play
IndexWordTable:
; $14/$15 = the word at ($14) + 2*A
    ASL A                       ; DE5A
    TAY                         ; DE5B
    LDA ($14),Y                 ; DE5C
    PHA                         ; DE5E
    INY                         ; DE5F
    LDA ($14),Y                 ; DE60
    STA $15                     ; DE62
    PLA                         ; DE64
    STA $14                     ; DE65
    RTS                         ; DE67
    .byte $BD,$00,$0B,$C9,$80,$B0,$02,$18,$60,$20,$66,$EE,$20,$D7,$EF,$A5
    .byte $0E,$29,$40,$F0,$05,$20,$62,$EC,$38,$60,$20,$96,$EF,$20,$D7,$EF
    .byte $A5,$0E,$29,$40,$F0,$05,$20,$62,$EC,$38,$60,$20,$59,$EF,$20,$D7
    .byte $EF,$A5,$0E,$29,$40,$F0,$05,$20,$62,$EC,$38,$60,$18,$60,$A9,$40
    .byte $9D,$40,$0B,$A9,$00,$9D,$50,$0B,$A9,$00,$9D,$60,$0B,$60,$AD,$75
    .byte $05,$C9,$00,$D0,$09,$BD,$70,$09,$29,$CF,$9D,$70,$09,$60,$BD,$70
    .byte $09,$09,$30,$9D,$70,$09
    RTS                         ; DECE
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
    .byte $00
