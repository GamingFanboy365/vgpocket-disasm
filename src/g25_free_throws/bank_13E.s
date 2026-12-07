; Free Throws -- bank $13E, file $27C000-$27DFFF, CPU $C000-$DFFF
; code 1242 bytes, CPU data 172, graphics 0, untouched 6860
.segment "BANK_13E"

    .incbin "baserom.bin", $27C000, $0401   ; never accessed in recorded play
LC401:
    .byte $03
LC402:
    .byte $C4,$00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00,$0F,$C4,$0E,$00,$27
    .byte $00,$04,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$0C,$00,$20
    .byte $00,$1C,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$11,$00,$37
    .byte $00,$16,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$A9,$00,$85
    .byte $7E,$A9,$00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9
    .byte $02,$85,$7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29
    .byte $04,$F0,$04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85
    .byte $7E,$60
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
    JSR LC520                   ; C4E4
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
    STA $0CDF                   ; C4FF
    RTS                         ; C502
StateMajor1:
    LDA #$20                    ; C503
    JSR SetStateMajor           ; C505
    RTS                         ; C508
StateMajor2:
    JSR LC53A                   ; C509
    LDA #$40                    ; C50C
    JSR SetStateMajor           ; C50E
    RTS                         ; C511
StateMajor3:
    RTS                         ; C512
StateMajor4:
    LDA #$06                    ; C513
    STA AddrA000Bank            ; C515
    JSR MapRomA000              ; C517
    JSR $A712                   ; C51A
    RTS                         ; C51D
StateMajor5:
    RTS                         ; C51E
StateMajor6:
    RTS                         ; C51F
LC520:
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
LC53A:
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
    LDA LC401,Y                 ; C58E
    STA $04                     ; C591
    LDA LC402,Y                 ; C593
    STA $05                     ; C596
    BCC LC5A4                   ; C598
    .byte $B9,$01,$C5,$85,$04,$B9,$02,$C5,$85,$05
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
    .byte $A5,$48,$18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4C,$85,$4C,$A5,$48
    .byte $18,$69,$00,$0A,$0A,$0A,$0A,$18,$65,$4D,$85,$4D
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
    .incbin "baserom.bin", $27C82B, $078B   ; 0% read by CPU
LCFB6:
    LDA $87                     ; CFB6
    CMP #$00                    ; CFB8
    BEQ LD018                   ; CFBA
    .byte $C9,$FF,$F0,$58,$C9,$80,$D0,$54,$A5,$81,$85,$30,$20,$8A,$E1,$20
    .byte $C9,$D3,$20,$3F,$D2,$20,$DC,$D2,$20,$19,$D0,$20,$78,$D1,$20,$B7
    .byte $D1,$20,$D9,$D1,$20,$1D,$D2,$20,$A5,$D0,$A9,$00,$85,$01,$A5,$7E
    .byte $10,$04,$A9,$FF,$85,$01,$A5,$8C,$18,$65,$7E,$85,$8C,$A5,$8D,$65
    .byte $01,$85,$8D,$A9,$00,$85,$01,$A5,$7F,$10,$04,$A9,$FF,$85,$01,$A5
    .byte $8E,$18,$65,$7F,$85,$8E,$A5,$8F,$65,$01,$85,$8F
LD018:
    RTS                         ; D018
    .incbin "baserom.bin", $27D019, $0503   ; 0% read by CPU
LD51C:
    RTS                         ; D51C
LD51D:
    LDA $87                     ; D51D
    CMP #$80                    ; D51F
    BNE LD51C                   ; D521
    .byte $A5,$81,$85,$30,$20,$8A,$E1,$A5,$5C,$0A,$A8,$B9,$8F,$C4,$85,$02
    .byte $B9,$90,$C4,$85,$03,$90,$0A,$B9,$8F,$C5,$85,$02,$B9,$90,$C5,$85
    .byte $03,$A0,$04,$B1,$02,$85,$04,$C8,$B1,$02,$85,$05,$AD,$00,$0C,$85
    .byte $00,$A9,$00,$85,$01,$06,$00,$26,$01,$06,$00,$26,$01,$06,$00,$26
    .byte $01,$06,$00,$26,$01,$A5,$04,$18,$65,$00,$85,$02,$A5,$05,$65,$01
    .byte $85,$03,$A0,$00,$B1,$02,$C9,$FF,$D0,$01,$60,$8D,$02,$0C,$C8,$B1
    .byte $02,$8D,$03,$0C,$C8,$B1,$02,$8D,$04,$0C,$C8,$B1,$02,$8D,$05,$0C
    .byte $C8,$B1,$02,$8D,$06,$0C,$C8,$B1,$02,$8D,$07,$0C,$C8,$B1,$02,$8D
    .byte $08,$0C,$C8,$B1,$02,$8D,$09,$0C,$C8,$B1,$02,$8D,$0A,$0C,$C8,$B1
    .byte $02,$8D,$0B,$0C,$C8,$B1,$02,$8D,$0C,$0C,$C8,$B1,$02,$8D,$0D,$0C
    .byte $C8,$B1,$02,$8D,$0E,$0C,$C8,$B1,$02,$8D,$0F,$0C,$C8,$B1,$02,$8D
    .byte $10,$0C,$C8,$B1,$02,$8D,$11,$0C,$AD,$06,$0C,$38,$E5,$8C,$AD,$07
    .byte $0C,$E5,$8D,$D0,$1E,$AD,$08,$0C,$38,$E5,$8E,$AD,$09,$0C,$E5,$8F
    .byte $D0,$11,$AD,$0A,$0C,$29,$3F,$8D,$0A,$0C,$20,$07,$D6,$EE,$00,$0C
    .byte $4C,$2A,$D5,$60,$AD,$0A,$0C,$29,$30,$4A,$4A,$4A,$4A,$20,$49,$E1
    .byte $1B,$D6,$32,$D6,$32,$D6,$49,$D6,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C
    .byte $A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$12,$EE,$20,$18,$ED,$60,$AD
    .byte $0A,$0C,$29,$3F,$8D,$0A,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20
    .byte $12,$EE,$20,$48,$ED,$60,$AD,$0A,$0C,$29,$0F,$8D,$0A,$0C,$A9,$02
    .byte $85,$04,$A9,$0C,$85,$05,$20,$12,$EE,$20,$24,$ED,$60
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
    .byte $38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09
LD78F:
    LDA $09B0,Y                 ; D78F
    CMP #$FF                    ; D792
    BEQ LD7A1                   ; D794
    .byte $38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09
LD7A1:
    RTS                         ; D7A1
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$60,$D6,$A0,$0E,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$B7,$D6,$20
    .byte $0E,$D7,$90,$03,$20,$71,$D7,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0
    .byte $D1,$60
LD7D4:
    LDX #$00                    ; D7D4
LD7D6:
    LDA $09D0,X                 ; D7D6
    AND #$0F                    ; D7D9
    BEQ LD800                   ; D7DB
    .byte $20,$60,$D6,$A0,$01,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29
    .byte $0F,$F0,$0B,$20,$B7,$D6,$20,$0E,$D7,$90,$03,$20,$71,$D7,$C8,$C0
    .byte $04,$D0,$E2
LD800:
    INX                         ; D800
    CPX #$01                    ; D801
    BNE LD7D6                   ; D803
    RTS                         ; D805
LD806:
    LDX #$00                    ; D806
LD808:
    LDA $09D0,X                 ; D808
    AND #$0F                    ; D80B
    BEQ LD832                   ; D80D
    .byte $20,$60,$D6,$A0,$04,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29
    .byte $0F,$F0,$0B,$20,$B7,$D6,$20,$0E,$D7,$90,$03,$20,$71,$D7,$C8,$C0
    .byte $05,$D0,$E2
LD832:
    INX                         ; D832
    CPX #$01                    ; D833
    BNE LD808                   ; D835
    RTS                         ; D837
    .byte $A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$60,$D6,$A0,$05,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$B7,$D6,$20
    .byte $0E,$D7,$90,$03,$20,$71,$D7,$C8,$C0,$0E,$D0,$E2,$E8,$E0,$04,$D0
    .byte $D1,$60
LD86A:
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
    .incbin "baserom.bin", $27D8F0, $056A   ; 0% read by CPU
LDE5A:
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
    .byte $09,$09,$30,$9D,$70,$09,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00
