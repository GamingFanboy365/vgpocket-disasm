; Free Throws -- bank $13E, file $27C000-$27DFFF, CPU $C000-$DFFF
; code 4877 bytes, CPU data 172, graphics 0, untouched 6860
.segment "BANK_13E"

; data region $27C000-$27C000 (unused): bank number byte $1C (twice the bank's place in the program block: $1A at $13D:$8000, $1E at $13F:$E000, $16 at $13B:$A000); no code reads $C000 (no operand or word for it in banks 138-13F; the immediate pairs that give $C000 are register values)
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
    STA MapSpeedY               ; C491
    LDA #$00                    ; C493
    STA MapSpeedX               ; C495
    LDA #$80                    ; C497
    STA MapScrollRequest        ; C499
    LDA PadHeld                 ; C49B
    AND #$01                    ; C49D
    BEQ LC4A5                   ; C49F
    LDA #$02                    ; C4A1
    STA MapSpeedX               ; C4A3
LC4A5:
    LDA PadHeld                 ; C4A5
    AND #$02                    ; C4A7
    BEQ LC4AF                   ; C4A9
    LDA #$FE                    ; C4AB
    STA MapSpeedX               ; C4AD
LC4AF:
    LDA PadHeld                 ; C4AF
    AND #$04                    ; C4B1
    BEQ LC4B9                   ; C4B3
    LDA #$02                    ; C4B5
    STA MapSpeedY               ; C4B7
LC4B9:
    LDA PadHeld                 ; C4B9
    AND #$08                    ; C4BB
    BEQ LC4C3                   ; C4BD
    LDA #$FE                    ; C4BF
    STA MapSpeedY               ; C4C1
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
; data region $27C4E0-$27C4E3 (table): entries 5 and 6 (words StateMajor5 $C51E and StateMajor6 $C51F, each an RTS) of the jump table after JSR JumpTableA at $C4D3, indexed by StateMajor >> 4 (0-6); states 5 and 6 did not occur in recorded play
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
    STA SndRequest              ; C4FF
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
    STA RecordCleared0585       ; C522
    STA RecordCleared0585+1     ; C525
    STA RecordCleared0585+2     ; C528
    STA RecordCleared0585+3     ; C52B
    STA RecordCleared0585+4     ; C52E
    STA RecordCleared0585+5     ; C531
    LDA #$14                    ; C534
    STA RecordHits              ; C536
    RTS                         ; C539
ResetRoundVars:
; StateMajor2: $0592 = 4, zeroes $0571, $057F-$0584 and $0599, time $059F = 60, hits $05A0 = 0
    LDA #$04                    ; C53A
    STA RoundInit0592           ; C53C
    LDA #$00                    ; C53F
    STA RoundCleared0571        ; C541
    LDA #$00                    ; C544
    STA RoundCleared057F        ; C546
    STA RoundCleared057F+1      ; C549
    STA RoundCleared057F+2      ; C54C
    STA RoundCleared057F+3      ; C54F
    STA RoundCleared057F+4      ; C552
    STA RoundCleared057F+5      ; C555
    LDA #$00                    ; C558
    STA RoundCleared0599        ; C55A
    LDA #$3C                    ; C55D
    STA TimeLeft                ; C55F
    LDA #$00                    ; C562
    STA HitCount                ; C564
    RTS                         ; C567
LoadStage:
    LDA #$00                    ; C568
    STA MapScrollRequest        ; C56A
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
    LDA StageNumber             ; C58A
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
    STA StageLayout             ; C5A8
    INY                         ; C5AA
    LDA ($04),Y                 ; C5AB
    STA StageGfxBits            ; C5AD
    INY                         ; C5AF
    LDA ($04),Y                 ; C5B0
    STA StageRecordByte2        ; C5B2
    INY                         ; C5B4
    LDA ($04),Y                 ; C5B5
    STA StageRecordByte3        ; C5B7
    INY                         ; C5B9
    LDA ($04),Y                 ; C5BA
    STA StageChrBank0           ; C5BC
    INY                         ; C5BE
    LDA ($04),Y                 ; C5BF
    STA StageChrBank1           ; C5C1
    INY                         ; C5C3
    LDA ($04),Y                 ; C5C4
    STA StageChrHiBits          ; C5C6
    INY                         ; C5C8
    LDA ($04),Y                 ; C5C9
    STA StageRecordByte7        ; C5CB
    INY                         ; C5CD
    LDA ($04),Y                 ; C5CE
    STA StageFirstScreen        ; C5D0
    INY                         ; C5D2
    LDA ($04),Y                 ; C5D3
    STA StageFirstScreen+1      ; C5D5
    INY                         ; C5D7
    LDA ($04),Y                 ; C5D8
    STA StagePalettePtr         ; C5DA
    INY                         ; C5DC
    LDA ($04),Y                 ; C5DD
    STA StagePalettePtr+1       ; C5DF
    LDA Reg2010_Shadow          ; C5E1
    AND #$6D                    ; C5E3
    ORA #$04                    ; C5E5
    ORA StageGfxBits            ; C5E7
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
    ADC StageChrBank0           ; C5FB
    STA StageChrBank0           ; C5FD
    LDA LaunchChrBase           ; C5FF
    CLC                         ; C601
    ADC #$00                    ; C602
    ASL A                       ; C604
    CLC                         ; C605
    ADC StageChrBank1           ; C606
    STA StageChrBank1           ; C608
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
    ADC StageChrBank0           ; C61A
    STA StageChrBank0           ; C61C
    LDA LaunchChrBase           ; C61E
    CLC                         ; C620
    ADC #$00                    ; C621
    ASL A                       ; C623
    ASL A                       ; C624
    ASL A                       ; C625
    ASL A                       ; C626
    CLC                         ; C627
    ADC StageChrBank1           ; C628
    STA StageChrBank1           ; C62A
LC62C:
    LDA StageChrBank0           ; C62C
    STA ChrBank0000             ; C62E
    LDA StageChrBank1           ; C630
    STA ChrBank0800             ; C632
    JSR WriteChrBanks           ; C634
    LDA Reg2018_Shadow          ; C637
    AND #$F7                    ; C639
    ORA StageChrHiBits          ; C63B
    STA Reg2018_Shadow          ; C63D
    STA VT_CHR_VA18             ; C63F
    JSR DrawStageNametables     ; C642
    LDA StagePalettePtr         ; C645
    STA $04                     ; C647
    LDA StagePalettePtr+1       ; C649
    STA $05                     ; C64B
    LDY #$00                    ; C64D
    LDX #$00                    ; C64F
LC651:
    LDA ($04),Y                 ; C651
    STA PaletteBuffer,X         ; C653
    INY                         ; C656
    LDA ($04),Y                 ; C657
    STA PaletteBytes+128,X      ; C659
    INY                         ; C65C
    INX                         ; C65D
    CPX #$10                    ; C65E
    BNE LC651                   ; C660
    LDX #$00                    ; C662
LC664:
    LDA ($04),Y                 ; C664
    STA PaletteBytes+32,X       ; C666
    INY                         ; C669
    LDA ($04),Y                 ; C66A
    STA PaletteBytes+160,X      ; C66C
    INY                         ; C66F
    INX                         ; C670
    CPX #$10                    ; C671
    BNE LC664                   ; C673
    LDX #$00                    ; C675
LC677:
    LDA ($04),Y                 ; C677
    STA PaletteBytes+64,X       ; C679
    INY                         ; C67C
    LDA ($04),Y                 ; C67D
    STA PaletteBytes+192,X      ; C67F
    INY                         ; C682
    INX                         ; C683
    CPX #$10                    ; C684
    BNE LC677                   ; C686
    LDX #$00                    ; C688
LC68A:
    LDA ($04),Y                 ; C68A
    STA PaletteBytes+96,X       ; C68C
    INY                         ; C68F
    LDA ($04),Y                 ; C690
    STA PaletteBytes+224,X      ; C692
    INY                         ; C695
    INX                         ; C696
    CPX #$10                    ; C697
    BNE LC68A                   ; C699
    LDA PaletteBuffer           ; C69B
    STA PaletteBytes+8          ; C69E
    STA PaletteBytes+16         ; C6A1
    STA PaletteBytes+24         ; C6A4
    LDA StageStartNametable     ; C6A7
    AND #$03                    ; C6A9
    STA $0F                     ; C6AB
    LDA PPUCTRL_Shadow          ; C6AD
    AND #$FC                    ; C6AF
    ORA $0F                     ; C6B1
    STA PPUCTRL_Shadow          ; C6B3
    LDA StageStartScrollY       ; C6B5
    AND #$0F                    ; C6B7
    ASL A                       ; C6B9
    ASL A                       ; C6BA
    ASL A                       ; C6BB
    ASL A                       ; C6BC
    STA ScrollY                 ; C6BD
    LDA StageStartScrollX       ; C6BF
    AND #$0F                    ; C6C1
    ASL A                       ; C6C3
    ASL A                       ; C6C4
    ASL A                       ; C6C5
    ASL A                       ; C6C6
    STA ScrollX                 ; C6C7
    LDA StageStartScrollY       ; C6C9
    AND #$10                    ; C6CB
    LSR A                       ; C6CD
    LSR A                       ; C6CE
    LSR A                       ; C6CF
    STA $0F                     ; C6D0
    LDA StageStartScrollX       ; C6D2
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
    LDA StageLayout             ; C70B
    AND #$03                    ; C70D
    JSR JumpTableA              ; C70F
    .word DrawNametablesLayout0 ; C712
; data region $27C714-$27C719 (table): entries 1-3 (DrawNametablesLayout1-3) of the jump table after JSR JumpTableA at $C70F in DrawStageNametables, indexed by StageLayout & 3
    .word DrawNametablesLayout1 ; C714
    .word DrawNametablesLayout2 ; C716
    .word DrawNametablesLayout3 ; C718
DrawNametablesLayout0:
    LDA #$00                    ; C71A
    STA ScreenOffset            ; C71C
    LDA #$00                    ; C71E
    STA $00                     ; C720
    LDA #$20                    ; C722
    STA $01                     ; C724
    JSR DrawNametable           ; C726
    RTS                         ; C729
DrawNametablesLayout1:
    LDA #$00                    ; C72A
    STA ScreenOffset            ; C72C
    LDA #$00                    ; C72E
    STA $00                     ; C730
    LDA #$20                    ; C732
    STA $01                     ; C734
    JSR DrawNametable           ; C736
    LDA #$01                    ; C739
    STA ScreenOffset            ; C73B
    LDA #$00                    ; C73D
    STA $00                     ; C73F
    LDA #$2C                    ; C741
    STA $01                     ; C743
    JSR DrawNametable           ; C745
    RTS                         ; C748
DrawNametablesLayout2:
    LDA #$00                    ; C749
    STA ScreenOffset            ; C74B
    LDA #$00                    ; C74D
    STA $00                     ; C74F
    LDA #$20                    ; C751
    STA $01                     ; C753
    JSR DrawNametable           ; C755
    LDA #$01                    ; C758
    STA ScreenOffset            ; C75A
    LDA #$00                    ; C75C
    STA $00                     ; C75E
    LDA #$2C                    ; C760
    STA $01                     ; C762
    JSR DrawNametable           ; C764
    RTS                         ; C767
DrawNametablesLayout3:
    LDA #$00                    ; C768
    STA ScreenOffset            ; C76A
    LDA #$00                    ; C76C
    STA $00                     ; C76E
    LDA #$20                    ; C770
    STA $01                     ; C772
    JSR DrawNametable           ; C774
    RTS                         ; C777
DrawNametable:
    LDA StageFirstScreen        ; C778
    CLC                         ; C77A
    ADC ScreenOffset            ; C77B
    STA $06                     ; C77D
    LDA StageFirstScreen+1      ; C77F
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
    LDA StageFirstScreen        ; C7A7
    CLC                         ; C7A9
    ADC ScreenOffset            ; C7AA
    AND #$07                    ; C7AC
    STA $07                     ; C7AE
    LDA StageFirstScreen+1      ; C7B0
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
    STA AttrTableCopy,X         ; C821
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
    ADC StageFirstScreen        ; C83C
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
    ADC StageFirstScreen        ; C855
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
    ADC StageFirstScreen        ; C8CF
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
    STA ScreenOffset            ; C8E3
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
    ADC ScreenOffset            ; C917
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
    ADC StageFirstScreen        ; C92E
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
    ADC ScreenOffset            ; C945
    AND #$40                    ; C947
    LSR A                       ; C949
    LSR A                       ; C94A
    LSR A                       ; C94B
    LSR A                       ; C94C
    LSR A                       ; C94D
    STA $0F                     ; C94E
    LDA $04                     ; C950
    CLC                         ; C952
    ADC ScreenOffset            ; C953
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
    ADC ScreenOffset            ; C9A5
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
    ADC ScreenOffset            ; C9D2
    AND #$40                    ; C9D4
    LSR A                       ; C9D6
    LSR A                       ; C9D7
    LSR A                       ; C9D8
    LSR A                       ; C9D9
    LSR A                       ; C9DA
    STA $0E                     ; C9DB
    LDA $02                     ; C9DD
    CLC                         ; C9DF
    ADC ScreenOffset            ; C9E0
    AND #$02                    ; C9E2
    LSR A                       ; C9E4
    CLC                         ; C9E5
    ADC $0E                     ; C9E6
    ASL A                       ; C9E8
    ASL A                       ; C9E9
    CLC                         ; C9EA
    ADC $0F                     ; C9EB
    TAY                         ; C9ED
    LDA AttrTableCopy,X         ; C9EE
    AND LCA64,Y                 ; C9F1
    ORA LCA54,Y                 ; C9F4
    STA AttrTableCopy,X         ; C9F7
    LDA AttrTableCopy,X         ; C9FA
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
; data region $27CA50-$27CA50 (table): bank 13E $CA50: entry 0 ($03) of the 4-entry attribute mask table ($03 $0C $30 $C0), read by AND $CA50,Y at $C95E with Y = ((($04 + $17) AND $40) >> 5) + ((($04 + $17) AND $02) >> 1), 0-3 (computed at $C942-$C95B); the rest of the table is counted as a copy of the same table in other games. No recording ran this copy of the routine (decoded statically)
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
    LDA MapNumber               ; CA92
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
    STA MapBank                 ; CAB0
    INY                         ; CAB2
    LDA ($04),Y                 ; CAB3
    STA MapGfxBits              ; CAB5
    INY                         ; CAB7
    LDA ($04),Y                 ; CAB8
    STA $00                     ; CABA
    INY                         ; CABC
    LDA ($04),Y                 ; CABD
    STA $01                     ; CABF
    LDA MapBank                 ; CAC1
    STA Addr8000Bank            ; CAC3
    JSR MapRom8000              ; CAC5
    LDY #$00                    ; CAC8
    LDA ($00),Y                 ; CACA
    STA MapHeight               ; CACC
    INY                         ; CACE
    LDA ($00),Y                 ; CACF
    STA MapWidth                ; CAD1
    INY                         ; CAD3
    LDA ($00),Y                 ; CAD4
    STA MapBottomLimit          ; CAD6
    INY                         ; CAD8
    LDA ($00),Y                 ; CAD9
    STA MapBottomLimit+1        ; CADB
    INY                         ; CADD
    LDA ($00),Y                 ; CADE
    STA MapRightLimit           ; CAE0
    INY                         ; CAE2
    LDA ($00),Y                 ; CAE3
    STA MapRightLimit+1         ; CAE5
    INY                         ; CAE7
    LDA ($00),Y                 ; CAE8
    STA MapChrBank0             ; CAEA
    INY                         ; CAEC
    LDA ($00),Y                 ; CAED
    STA MapChrBank1             ; CAEF
    INY                         ; CAF1
    LDA ($00),Y                 ; CAF2
    STA MapChrHiBits            ; CAF4
    INY                         ; CAF6
    LDA ($00),Y                 ; CAF7
    STA MapHeaderByte           ; CAF9
    INY                         ; CAFB
    LDA ($00),Y                 ; CAFC
    STA MapScreenTable          ; CAFE
    INY                         ; CB00
    LDA ($00),Y                 ; CB01
    STA MapScreenTable+1        ; CB03
    INY                         ; CB05
    LDA ($00),Y                 ; CB06
    STA MapMetatileTable        ; CB08
    INY                         ; CB0A
    LDA ($00),Y                 ; CB0B
    STA MapMetatileTable+1      ; CB0D
    INY                         ; CB0F
    LDA ($00),Y                 ; CB10
    STA MapPalettePtr           ; CB12
    INY                         ; CB14
    LDA ($00),Y                 ; CB15
    STA MapPalettePtr+1         ; CB17
    INY                         ; CB19
    LDA ($00),Y                 ; CB1A
    STA MapScreenInfoTable      ; CB1C
    INY                         ; CB1E
    LDA ($00),Y                 ; CB1F
    STA MapScreenInfoTable+1    ; CB21
    INY                         ; CB23
    LDA ($00),Y                 ; CB24
    STA MapHeaderWord78         ; CB26
    INY                         ; CB28
    LDA ($00),Y                 ; CB29
    STA MapHeaderWord78+1       ; CB2B
    INY                         ; CB2D
    LDA ($00),Y                 ; CB2E
    STA MapHeaderWord7C         ; CB30
    INY                         ; CB32
    LDA ($00),Y                 ; CB33
    STA MapHeaderWord7C+1       ; CB35
    LDA #$00                    ; CB37
    STA ScrollY                 ; CB39
    STA ScrollX                 ; CB3B
    STA CamTileRow              ; CB3D
    STA CamTileCol              ; CB3F
    LDA #$00                    ; CB41
    STA MapRecordIndex          ; CB43
    STA MapRecordByte1          ; CB46
    STA MapScrollRequest        ; CB49
    LDA Reg2010_Shadow          ; CB4B
    AND #$6D                    ; CB4D
    ORA #$04                    ; CB4F
    ORA MapGfxBits              ; CB51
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
    ADC MapChrBank0             ; CB65
    STA MapChrBank0             ; CB67
    LDA LaunchChrBase           ; CB69
    CLC                         ; CB6B
    ADC #$00                    ; CB6C
    ASL A                       ; CB6E
    CLC                         ; CB6F
    ADC MapChrBank1             ; CB70
    STA MapChrBank1             ; CB72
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
    ADC MapChrBank0             ; CB84
    STA MapChrBank0             ; CB86
    LDA LaunchChrBase           ; CB88
    CLC                         ; CB8A
    ADC #$00                    ; CB8B
    ASL A                       ; CB8D
    ASL A                       ; CB8E
    ASL A                       ; CB8F
    ASL A                       ; CB90
    CLC                         ; CB91
    ADC MapChrBank1             ; CB92
    STA MapChrBank1             ; CB94
LCB96:
    LDA MapChrBank0             ; CB96
    STA ChrBank0000             ; CB98
    LDA MapChrBank1             ; CB9A
    STA ChrBank0800             ; CB9C
    JSR WriteChrBanks           ; CB9E
    LDA Reg2018_Shadow          ; CBA1
    AND #$F7                    ; CBA3
    ORA MapChrHiBits            ; CBA5
    STA Reg2018_Shadow          ; CBA7
    STA VT_CHR_VA18             ; CBA9
    JSR DrawMapScreen           ; CBAC
    LDA CamScreenRow            ; CBAF
    STA MapScreenRow            ; CBB1
    LDA CamScreenCol            ; CBB3
    STA MapScreenCol            ; CBB5
    LDA CamMetaRow              ; CBB7
    STA MapMetaRow              ; CBB9
    LDA CamMetaCol              ; CBBB
    STA MapMetaCol              ; CBBD
    LDA CamTileRow              ; CBBF
    STA MapTileRow              ; CBC1
    LDA CamTileCol              ; CBC3
    STA MapTileCol              ; CBC5
    JSR GetMapScreenInfo        ; CBC7
    STA MapScrollFlags          ; CBCA
    LDA MapPalettePtr           ; CBCC
    STA $04                     ; CBCE
    LDA MapPalettePtr+1         ; CBD0
    STA $05                     ; CBD2
    LDY #$00                    ; CBD4
    LDX #$00                    ; CBD6
LCBD8:
    LDA ($04),Y                 ; CBD8
    STA PaletteBuffer,X         ; CBDA
    INY                         ; CBDD
    LDA ($04),Y                 ; CBDE
    STA PaletteBytes+128,X      ; CBE0
    INY                         ; CBE3
    INX                         ; CBE4
    CPX #$10                    ; CBE5
    BNE LCBD8                   ; CBE7
    LDX #$00                    ; CBE9
LCBEB:
    LDA ($04),Y                 ; CBEB
    STA PaletteBytes+32,X       ; CBED
    INY                         ; CBF0
    LDA ($04),Y                 ; CBF1
    STA PaletteBytes+160,X      ; CBF3
    INY                         ; CBF6
    INX                         ; CBF7
    CPX #$10                    ; CBF8
    BNE LCBEB                   ; CBFA
    LDX #$00                    ; CBFC
LCBFE:
    LDA ($04),Y                 ; CBFE
    STA PaletteBytes+64,X       ; CC00
    INY                         ; CC03
    LDA ($04),Y                 ; CC04
    STA PaletteBytes+192,X      ; CC06
    INY                         ; CC09
    INX                         ; CC0A
    CPX #$10                    ; CC0B
    BNE LCBFE                   ; CC0D
    LDX #$00                    ; CC0F
LCC11:
    LDA ($04),Y                 ; CC11
    STA PaletteBytes+96,X       ; CC13
    INY                         ; CC16
    LDA ($04),Y                 ; CC17
    STA PaletteBytes+224,X      ; CC19
    INY                         ; CC1C
    INX                         ; CC1D
    CPX #$10                    ; CC1E
    BNE LCC11                   ; CC20
    LDA PaletteBuffer           ; CC22
    STA PaletteBytes+8          ; CC25
    STA PaletteBytes+16         ; CC28
    STA PaletteBytes+24         ; CC2B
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
; data region $27CC4E-$27CC5B (unused): bank 13E $CC4E-$CC5B: the first 14 bytes of a library map routine that nothing calls (LDA $5E / STA $60 / LDA $62 / STA $64 / LDA $66 / STA $68 / LDA #$1E, then from $CC5C, decoded as library code: PHA and $1E times the map row build, the vblank wait, the VRAM upload and a step to the next row), the same routine as Fungi's $EF43; they decode as code from the byte after the RTS at $CC4D, and no operand, word or immediate pair in banks 138-13F gives $CC4E
    .byte $A5,$5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCC5C:
    PHA                         ; CC5C
    LDA CamScreenCol            ; CC5D
    STA MapScreenCol            ; CC5F
    LDA CamMetaCol              ; CC61
    STA MapMetaCol              ; CC63
    LDA CamTileCol              ; CC65
    STA MapTileCol              ; CC67
    JSR BuildMapRow             ; CC69
    JSR WaitVBlankStart         ; CC6C
    JSR NmiVramBurst            ; CC6F
    INC MapTileRow              ; CC72
    LDA MapTileRow              ; CC74
    CMP #$1E                    ; CC76
    BNE LCC7C                   ; CC78
    LDA #$00                    ; CC7A
LCC7C:
    STA MapTileRow              ; CC7C
    AND #$01                    ; CC7E
    BNE LCC90                   ; CC80
    INC MapMetaRow              ; CC82
    LDA MapMetaRow              ; CC84
    CMP #$10                    ; CC86
    BCC LCC90                   ; CC88
    LDA #$00                    ; CC8A
    STA MapMetaRow              ; CC8C
    INC MapScreenRow            ; CC8E
LCC90:
    PLA                         ; CC90
    SEC                         ; CC91
    SBC #$01                    ; CC92
    BNE LCC5C                   ; CC94
    RTS                         ; CC96
DrawMapScreen:
    LDA CamScreenCol            ; CC97
    STA MapScreenCol            ; CC99
    LDA CamMetaCol              ; CC9B
    STA MapMetaCol              ; CC9D
    LDA CamTileCol              ; CC9F
    STA MapTileCol              ; CCA1
    LDA #$20                    ; CCA3
LCCA5:
    PHA                         ; CCA5
    LDA CamScreenRow            ; CCA6
    STA MapScreenRow            ; CCA8
    LDA CamMetaRow              ; CCAA
    STA MapMetaRow              ; CCAC
    LDA CamTileRow              ; CCAE
    STA MapTileRow              ; CCB0
    JSR BuildMapColumn          ; CCB2
    JSR WaitVBlankStart         ; CCB5
    JSR UploadMapColumn         ; CCB8
    JSR FlushVramQueue          ; CCBB
    INC MapTileCol              ; CCBE
    LDA MapTileCol              ; CCC0
    AND #$3F                    ; CCC2
    STA MapTileCol              ; CCC4
    AND #$01                    ; CCC6
    BNE LCCD8                   ; CCC8
    INC MapMetaCol              ; CCCA
    LDA MapMetaCol              ; CCCC
    CMP #$10                    ; CCCE
    BCC LCCD8                   ; CCD0
    LDA #$00                    ; CCD2
    STA MapMetaCol              ; CCD4
    INC MapScreenCol            ; CCD6
LCCD8:
    PLA                         ; CCD8
    SEC                         ; CCD9
    SBC #$01                    ; CCDA
    BNE LCCA5                   ; CCDC
    RTS                         ; CCDE
BuildMapRow:
    JSR MapRowOffset            ; CCDF
    LDA #$10                    ; CCE2
    STA HitHalfWidth            ; CCE4
LCCE6:
    JSR MapScreenIndex          ; CCE6
    JSR MapMetatileOffset       ; CCE9
    JSR GetMapMetatile          ; CCEC
    LDA MapTileCol              ; CCEF
    AND #$1F                    ; CCF1
    TAX                         ; CCF3
    LDA ($04),Y                 ; CCF4
    STA MapRowStrip,X           ; CCF6
    INY                         ; CCF9
    INX                         ; CCFA
    LDA ($04),Y                 ; CCFB
    STA MapRowStrip,X           ; CCFD
    JSR SetMetatileAttribute    ; CD00
    INC MapTileCol              ; CD03
    INC MapTileCol              ; CD05
    LDA MapTileCol              ; CD07
    AND #$1F                    ; CD09
    STA MapTileCol              ; CD0B
    AND #$01                    ; CD0D
    BNE LCD1F                   ; CD0F
    INC MapMetaCol              ; CD11
    LDA MapMetaCol              ; CD13
    CMP #$10                    ; CD15
    BCC LCD1F                   ; CD17
    LDA #$00                    ; CD19
    STA MapMetaCol              ; CD1B
    INC MapScreenCol            ; CD1D
LCD1F:
    DEC HitHalfWidth            ; CD1F
    BNE LCCE6                   ; CD21
    LDA MapScrollRequest        ; CD23
    ORA #$10                    ; CD25
    STA MapScrollRequest        ; CD27
    LDA MapTileRow              ; CD29
    STA MapRowPpuAddr           ; CD2B
    LDA #$00                    ; CD2D
    STA MapRowPpuAddr+1         ; CD2F
    ASL MapRowPpuAddr           ; CD31
    ROL MapRowPpuAddr+1         ; CD33
    ASL MapRowPpuAddr           ; CD35
    ROL MapRowPpuAddr+1         ; CD37
    ASL MapRowPpuAddr           ; CD39
    ROL MapRowPpuAddr+1         ; CD3B
    ASL MapRowPpuAddr           ; CD3D
    ROL MapRowPpuAddr+1         ; CD3F
    ASL MapRowPpuAddr           ; CD41
    ROL MapRowPpuAddr+1         ; CD43
    LDA MapRowPpuAddr+1         ; CD45
    CLC                         ; CD47
    ADC #$20                    ; CD48
    STA MapRowPpuAddr+1         ; CD4A
    LDA #$23                    ; CD4C
    STA $01                     ; CD4E
    LDA MapTileCol              ; CD50
    LSR A                       ; CD52
    LSR A                       ; CD53
    CLC                         ; CD54
    ADC #$C0                    ; CD55
    STA $00                     ; CD57
    LDA MapTileRow              ; CD59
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
    LDA AttrTableCopy,Y         ; CD80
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
    STA HitHalfWidth            ; CD9F
LCDA1:
    JSR MapScreenIndex          ; CDA1
    JSR MapMetatileOffset       ; CDA4
    JSR GetMapMetatile          ; CDA7
    LDA MapTileRow              ; CDAA
    AND #$1F                    ; CDAC
    TAX                         ; CDAE
    LDA ($04),Y                 ; CDAF
    STA MapColumnStrip,X        ; CDB1
    INY                         ; CDB4
    INY                         ; CDB5
    INX                         ; CDB6
    LDA ($04),Y                 ; CDB7
    STA MapColumnStrip,X        ; CDB9
    JSR SetMetatileAttribute_2  ; CDBC
    INC MapTileRow              ; CDBF
    INC MapTileRow              ; CDC1
    LDA MapTileRow              ; CDC3
    CMP #$1E                    ; CDC5
    BNE LCDCB                   ; CDC7
    LDA #$00                    ; CDC9
LCDCB:
    STA MapTileRow              ; CDCB
    AND #$01                    ; CDCD
    BNE LCDDF                   ; CDCF
    INC MapMetaRow              ; CDD1
    LDA MapMetaRow              ; CDD3
    CMP #$10                    ; CDD5
    BCC LCDDF                   ; CDD7
    LDA #$00                    ; CDD9
    STA MapMetaRow              ; CDDB
    INC MapScreenRow            ; CDDD
LCDDF:
    DEC HitHalfWidth            ; CDDF
    BNE LCDA1                   ; CDE1
    LDA MapScrollRequest        ; CDE3
    ORA #$20                    ; CDE5
    STA MapScrollRequest        ; CDE7
    LDA MapTileCol              ; CDE9
    STA MapColPpuAddr           ; CDEB
    LDA #$20                    ; CDED
    STA MapColPpuAddr+1         ; CDEF
    LDA #$23                    ; CDF1
    STA $01                     ; CDF3
    LDA MapTileCol              ; CDF5
    LSR A                       ; CDF7
    LSR A                       ; CDF8
    CLC                         ; CDF9
    ADC #$C0                    ; CDFA
    STA $00                     ; CDFC
    LDA #$08                    ; CDFE
    STA $0F                     ; CE00
    LDA MapTileCol              ; CE02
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
    LDA AttrTableCopy,Y         ; CE1B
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
    LDA MapScreenRow            ; CE35
    STA $00                     ; CE37
    LDA MapWidth                ; CE39
    ASL A                       ; CE3B
    STA $01                     ; CE3C
    JSR Multiply8x8             ; CE3E
    LDA MapScreenRow            ; CE41
    STA $03                     ; CE43
    RTS                         ; CE45
MapScreenIndex:
    LDA $02                     ; CE46
    STA ScreenOffset            ; CE48
    LDA MapScreenRow            ; CE4A
    CMP $03                     ; CE4C
    BEQ MapScreenIndexAddX      ; CE4E
    BCC LCE60                   ; CE50
    LDA ScreenOffset            ; CE52
    CLC                         ; CE54
    ADC MapWidth                ; CE55
    CLC                         ; CE57
    ADC MapWidth                ; CE58
    STA ScreenOffset            ; CE5A
    JSR MapScreenIndexAddX      ; CE5C
    RTS                         ; CE5F
LCE60:
    LDA ScreenOffset            ; CE60
    SEC                         ; CE62
    SBC MapWidth                ; CE63
    SEC                         ; CE65
    SBC MapWidth                ; CE66
    STA ScreenOffset            ; CE68
    JSR MapScreenIndexAddX      ; CE6A
    RTS                         ; CE6D
MapScreenIndexAddX:
    LDA MapScreenCol            ; CE6E
    ASL A                       ; CE70
    CLC                         ; CE71
    ADC ScreenOffset            ; CE72
    STA ScreenOffset            ; CE74
    RTS                         ; CE76
MapMetatileOffset:
    LDA MapMetaRow              ; CE77
    ASL A                       ; CE79
    ASL A                       ; CE7A
    ASL A                       ; CE7B
    ASL A                       ; CE7C
    CLC                         ; CE7D
    ADC MapMetaCol              ; CE7E
    STA CurObjSlot              ; CE80
    RTS                         ; CE82
GetMapMetatile:
    LDA ScreenOffset            ; CE83
    TAY                         ; CE85
    LDA (MapScreenTable),Y      ; CE86
    STA $04                     ; CE88
    INY                         ; CE8A
    LDA (MapScreenTable),Y      ; CE8B
    STA $05                     ; CE8D
    LDY CurObjSlot              ; CE8F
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
    ADC MapMetatileTable        ; CEB5
    STA $04                     ; CEB7
    LDA $05                     ; CEB9
    ADC MapMetatileTable+1      ; CEBB
    STA $05                     ; CEBD
    LDA MapTileRow              ; CEBF
    AND #$01                    ; CEC1
    ASL A                       ; CEC3
    TAY                         ; CEC4
    LDA MapTileCol              ; CEC5
    AND #$01                    ; CEC7
    BEQ LCECC                   ; CEC9
    INY                         ; CECB
LCECC:
    RTS                         ; CECC
; data region $27CECD-$27CEDA (unused): never-run code from $CECD (after the RTS at $CECC): LDA $17, TAY, LDA ($78),Y, STA $04, INY, LDA ($78),Y, STA $05, LDY $16 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $CECD, and no decoded code branches into it
    .byte $A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $27CEF9-$27CF17 (unused): never-run code inside a routine whose bytes before $CEF9 are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $CF05, INY, LDA ($04),Y, PHA, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
; data region $27CF18-$27CF18 (unused): bank 13E $CF18: the opcode of the second ASL $04 in the shift chain of the never-run map tile routine that the lines before and after identify. Its only read flag is the wrong-page dummy read of the taken BEQ $D018 at $CFBA
    .byte $06
; data region $27CF19-$27CF4E (unused): never-run code inside a routine whose bytes before $CF19 are identified: (operand of ASL $04), ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, LDA $04, CLC, ADC $69, STA $04, LDA $05, CLC, ADC #$7C, STA $05, PLA, LDY #$00, STA ($04),Y, PLA, LDY #$01, STA ($04),Y, RTS, LDA $17, TAY ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $CF41, and no decoded code branches into it
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8
    .byte $B1,$78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65
    .byte $7D,$85,$05,$A5
; data region $27CF6D-$27CFB5 (unused): never-run code inside a routine whose bytes before $CF6D are identified: (operand of LDA $68), AND #$01, ASL, TAY, LDA $69, AND #$01, BEQ $CF79, INY, LDA ($04),Y, PHA, INY, INY, LDA ($04),Y, PHA, LDA $68, STA $04, LDA #$00, STA $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04, ROL $05, ASL $04 ...; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 is $80: maps the map bank $81, runs the map scroller steps (ApplyMapScroll ...) and adds the speeds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; CFB6
    CMP #$00                    ; CFB8
    BEQ LD018                   ; CFBA
    CMP #$FF                    ; CFBC
    BEQ LD018                   ; CFBE
    CMP #$80                    ; CFC0
    BNE LD018                   ; CFC2
    LDA MapBank                 ; CFC4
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
    LDA MapSpeedY               ; CFEA
    BPL LCFF2                   ; CFEC
    LDA #$FF                    ; CFEE
    STA $01                     ; CFF0
LCFF2:
    LDA CameraY                 ; CFF2
    CLC                         ; CFF4
    ADC MapSpeedY               ; CFF5
    STA CameraY                 ; CFF7
    LDA CameraY+1               ; CFF9
    ADC $01                     ; CFFB
    STA CameraY+1               ; CFFD
    LDA #$00                    ; CFFF
    STA $01                     ; D001
    LDA MapSpeedX               ; D003
    BPL LD00B                   ; D005
    LDA #$FF                    ; D007
    STA $01                     ; D009
LD00B:
    LDA CameraX                 ; D00B
    CLC                         ; D00D
    ADC MapSpeedX               ; D00E
    STA CameraX                 ; D010
    LDA CameraX+1               ; D012
    ADC $01                     ; D014
    STA CameraX+1               ; D016
LD018:
    RTS                         ; D018
ApplyMapScroll:
    LDA MapScrollFlags          ; D019
    AND #$01                    ; D01B
    BEQ LD039                   ; D01D
    LDA MapSpeedX               ; D01F
    CMP #$80                    ; D021
    BCS LD039                   ; D023
    LDA ScrollX                 ; D025
    CLC                         ; D027
    ADC MapSpeedX               ; D028
    STA ScrollX                 ; D02A
    LSR A                       ; D02C
    LSR A                       ; D02D
    LSR A                       ; D02E
    CMP CamTileCol              ; D02F
    BEQ LD039                   ; D031
    LDA MapScrollRequest        ; D033
    ORA #$01                    ; D035
    STA MapScrollRequest        ; D037
LD039:
    LDA MapScrollFlags          ; D039
    AND #$02                    ; D03B
    BEQ LD059                   ; D03D
    LDA MapSpeedX               ; D03F
    CMP #$80                    ; D041
    BCC LD059                   ; D043
    LDA ScrollX                 ; D045
    CLC                         ; D047
    ADC MapSpeedX               ; D048
    STA ScrollX                 ; D04A
    LSR A                       ; D04C
    LSR A                       ; D04D
    LSR A                       ; D04E
    CMP CamTileCol              ; D04F
    BEQ LD059                   ; D051
    LDA MapScrollRequest        ; D053
    ORA #$02                    ; D055
    STA MapScrollRequest        ; D057
LD059:
    LDA MapScrollFlags          ; D059
    AND #$04                    ; D05B
    BEQ LD07F                   ; D05D
    LDA MapSpeedY               ; D05F
    CMP #$80                    ; D061
    BCS LD07F                   ; D063
    LDA ScrollY                 ; D065
    CLC                         ; D067
    ADC MapSpeedY               ; D068
    CMP #$F0                    ; D06A
    BCC LD070                   ; D06C
    LDA #$00                    ; D06E
LD070:
    STA ScrollY                 ; D070
    LSR A                       ; D072
    LSR A                       ; D073
    LSR A                       ; D074
    CMP CamTileRow              ; D075
    BEQ LD07F                   ; D077
    LDA MapScrollRequest        ; D079
    ORA #$04                    ; D07B
    STA MapScrollRequest        ; D07D
LD07F:
    LDA MapScrollFlags          ; D07F
    AND #$08                    ; D081
    BEQ LD0A4                   ; D083
    LDA MapSpeedY               ; D085
    CMP #$80                    ; D087
    BCC LD0A4                   ; D089
    LDA ScrollY                 ; D08B
    CLC                         ; D08D
    ADC MapSpeedY               ; D08E
    BCS LD095                   ; D090
    SEC                         ; D092
    SBC #$10                    ; D093
LD095:
    STA ScrollY                 ; D095
    LSR A                       ; D097
    LSR A                       ; D098
    LSR A                       ; D099
    CMP CamTileRow              ; D09A
    BEQ LD0A4                   ; D09C
    LDA MapScrollRequest        ; D09E
    ORA #$08                    ; D0A0
    STA MapScrollRequest        ; D0A2
LD0A4:
    RTS                         ; D0A4
MoveMapCamera:
    LDA MapScrollRequest        ; D0A5
    AND #$01                    ; D0A7
    BEQ LD0D6                   ; D0A9
    INC CamTileCol              ; D0AB
    LDA CamTileCol              ; D0AD
    AND #$1F                    ; D0AF
    STA CamTileCol              ; D0B1
    AND #$01                    ; D0B3
    BNE LD0D6                   ; D0B5
    INC CamMetaCol              ; D0B7
    LDA CamMetaCol              ; D0B9
    CMP #$10                    ; D0BB
    BCC LD0D6                   ; D0BD
    LDA #$00                    ; D0BF
    STA CamMetaCol              ; D0C1
    INC CamScreenCol            ; D0C3
    LDA MapWrap                 ; D0C5
    AND #$40                    ; D0C8
    BEQ LD0D6                   ; D0CA
    LDA CamScreenCol            ; D0CC
    CMP MapWidth                ; D0CE
    BNE LD0D6                   ; D0D0
    LDA #$00                    ; D0D2
    STA CamScreenCol            ; D0D4
LD0D6:
    LDA MapScrollRequest        ; D0D6
    AND #$02                    ; D0D8
    BEQ LD10A                   ; D0DA
    DEC CamTileCol              ; D0DC
    LDA CamTileCol              ; D0DE
    AND #$1F                    ; D0E0
    STA CamTileCol              ; D0E2
    AND #$01                    ; D0E4
    BEQ LD10A                   ; D0E6
    DEC CamMetaCol              ; D0E8
    LDA CamMetaCol              ; D0EA
    CMP #$FF                    ; D0EC
    BCC LD10A                   ; D0EE
    LDA #$0F                    ; D0F0
    STA CamMetaCol              ; D0F2
    DEC CamScreenCol            ; D0F4
    LDA MapWrap                 ; D0F6
    AND #$40                    ; D0F9
    BEQ LD10A                   ; D0FB
    LDA CamScreenCol            ; D0FD
    CMP #$FF                    ; D0FF
    BNE LD10A                   ; D101
    LDA MapWidth                ; D103
    SEC                         ; D105
    SBC #$01                    ; D106
    STA CamScreenCol            ; D108
LD10A:
    LDA MapScrollRequest        ; D10A
    AND #$04                    ; D10C
    BEQ LD13F                   ; D10E
    INC CamTileRow              ; D110
    LDA CamTileRow              ; D112
    CMP #$1E                    ; D114
    BNE LD11A                   ; D116
    LDA #$00                    ; D118
LD11A:
    STA CamTileRow              ; D11A
    AND #$01                    ; D11C
    BNE LD13F                   ; D11E
    INC CamMetaRow              ; D120
    LDA CamMetaRow              ; D122
    CMP #$10                    ; D124
    BCC LD13F                   ; D126
    LDA #$00                    ; D128
    STA CamMetaRow              ; D12A
    INC CamScreenRow            ; D12C
    LDA MapWrap                 ; D12E
    AND #$80                    ; D131
    BEQ LD13F                   ; D133
    LDA CamScreenRow            ; D135
    CMP MapHeight               ; D137
    BNE LD13F                   ; D139
    LDA #$00                    ; D13B
    STA CamScreenRow            ; D13D
LD13F:
    LDA MapScrollRequest        ; D13F
    AND #$08                    ; D141
    BEQ LD177                   ; D143
    DEC CamTileRow              ; D145
    LDA CamTileRow              ; D147
    CMP #$FF                    ; D149
    BNE LD14F                   ; D14B
    LDA #$1D                    ; D14D
LD14F:
    STA CamTileRow              ; D14F
    AND #$01                    ; D151
    BEQ LD177                   ; D153
    DEC CamMetaRow              ; D155
    LDA CamMetaRow              ; D157
    CMP #$FF                    ; D159
    BCC LD177                   ; D15B
    LDA #$0F                    ; D15D
    STA CamMetaRow              ; D15F
    DEC CamScreenRow            ; D161
    LDA MapWrap                 ; D163
    AND #$80                    ; D166
    BEQ LD177                   ; D168
    LDA CamScreenRow            ; D16A
    CMP #$FF                    ; D16C
    BNE LD177                   ; D16E
    LDA MapHeight               ; D170
    SEC                         ; D172
    SBC #$01                    ; D173
    STA CamScreenRow            ; D175
LD177:
    RTS                         ; D177
DrawMapEdgeRight:
    LDA MapScrollRequest        ; D178
    AND #$01                    ; D17A
    BEQ LD1B6                   ; D17C
    LDA CamScreenRow            ; D17E
    STA MapScreenRow            ; D180
    LDA CamScreenCol            ; D182
    STA MapScreenCol            ; D184
    LDA CamMetaRow              ; D186
    STA MapMetaRow              ; D188
    LDA CamMetaCol              ; D18A
    CLC                         ; D18C
    ADC #$10                    ; D18D
    CMP #$10                    ; D18F
    BCC LD1A4                   ; D191
    INC MapScreenCol            ; D193
    PHA                         ; D195
    LDA MapScreenCol            ; D196
    CMP MapWidth                ; D198
    BNE LD1A0                   ; D19A
    LDA #$00                    ; D19C
    STA MapScreenCol            ; D19E
LD1A0:
    PLA                         ; D1A0
    SEC                         ; D1A1
    SBC #$10                    ; D1A2
LD1A4:
    STA MapMetaCol              ; D1A4
    LDA CamTileRow              ; D1A6
    STA MapTileRow              ; D1A8
    LDA CamTileCol              ; D1AA
    CLC                         ; D1AC
    ADC #$20                    ; D1AD
    AND #$1F                    ; D1AF
    STA MapTileCol              ; D1B1
    JSR BuildMapColumn          ; D1B3
LD1B6:
    RTS                         ; D1B6
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; D1B7
    AND #$02                    ; D1B9
    BEQ LD1D8                   ; D1BB
    LDA CamScreenRow            ; D1BD
    STA MapScreenRow            ; D1BF
    LDA CamScreenCol            ; D1C1
    STA MapScreenCol            ; D1C3
    LDA CamMetaRow              ; D1C5
    STA MapMetaRow              ; D1C7
    LDA CamMetaCol              ; D1C9
    STA MapMetaCol              ; D1CB
    LDA CamTileRow              ; D1CD
    STA MapTileRow              ; D1CF
    LDA CamTileCol              ; D1D1
    STA MapTileCol              ; D1D3
    JSR BuildMapColumn          ; D1D5
LD1D8:
    RTS                         ; D1D8
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D1D9
    AND #$04                    ; D1DB
    BEQ LD21C                   ; D1DD
    LDA CamScreenRow            ; D1DF
    STA MapScreenRow            ; D1E1
    LDA CamScreenCol            ; D1E3
    STA MapScreenCol            ; D1E5
    LDA CamMetaRow              ; D1E7
    CLC                         ; D1E9
    ADC #$0F                    ; D1EA
    CMP #$10                    ; D1EC
    BCC LD201                   ; D1EE
    INC MapScreenRow            ; D1F0
    PHA                         ; D1F2
    LDA MapScreenRow            ; D1F3
    CMP MapHeight               ; D1F5
    BNE LD1FD                   ; D1F7
    LDA #$00                    ; D1F9
    STA MapScreenRow            ; D1FB
LD1FD:
    PLA                         ; D1FD
    SEC                         ; D1FE
    SBC #$10                    ; D1FF
LD201:
    STA MapMetaRow              ; D201
    LDA CamMetaCol              ; D203
    STA MapMetaCol              ; D205
    LDA CamTileRow              ; D207
    CLC                         ; D209
    ADC #$1E                    ; D20A
    CMP #$1E                    ; D20C
    BCC LD213                   ; D20E
    SEC                         ; D210
    SBC #$1E                    ; D211
LD213:
    STA MapTileRow              ; D213
    LDA CamTileCol              ; D215
    STA MapTileCol              ; D217
    JSR BuildMapRow             ; D219
LD21C:
    RTS                         ; D21C
DrawMapEdgeTop:
    LDA MapScrollRequest        ; D21D
    AND #$08                    ; D21F
    BEQ LD23E                   ; D221
    LDA CamScreenRow            ; D223
    STA MapScreenRow            ; D225
    LDA CamScreenCol            ; D227
    STA MapScreenCol            ; D229
    LDA CamMetaRow              ; D22B
    STA MapMetaRow              ; D22D
    LDA CamMetaCol              ; D22F
    STA MapMetaCol              ; D231
    LDA CamTileRow              ; D233
    STA MapTileRow              ; D235
    LDA CamTileCol              ; D237
    STA MapTileCol              ; D239
    JSR BuildMapRow             ; D23B
LD23E:
    RTS                         ; D23E
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as LimitMapScrollX in other games)
    LDA MapWrap                 ; D23F
    AND #$40                    ; D242
    BNE LD283                   ; D244
    LDA MapSpeedX               ; D246
    CMP #$80                    ; D248
    BCS LD265                   ; D24A
    LDA #$10                    ; D24C
    STA $0F                     ; D24E
    JSR CheckMapRightEdge       ; D250
    BCC LD265                   ; D253
    LDA ScrollX                 ; D255
    AND #$0F                    ; D257
    BEQ LD261                   ; D259
    LDA MapScrollFlags          ; D25B
    AND #$01                    ; D25D
    BNE LD265                   ; D25F
LD261:
    LDA #$00                    ; D261
    STA MapSpeedX               ; D263
LD265:
    LDA MapSpeedX               ; D265
    CMP #$80                    ; D267
    BCC LD283                   ; D269
    LDA CamScreenCol            ; D26B
    BNE LD283                   ; D26D
    LDA CamMetaCol              ; D26F
    BNE LD283                   ; D271
    LDA ScrollX                 ; D273
    AND #$0F                    ; D275
    BEQ LD27F                   ; D277
    LDA MapScrollFlags          ; D279
    AND #$02                    ; D27B
    BNE LD283                   ; D27D
LD27F:
    LDA #$00                    ; D27F
    STA MapSpeedX               ; D281
LD283:
    LDA MapWrap                 ; D283
    AND #$80                    ; D286
    BNE LD2C7                   ; D288
    LDA MapSpeedY               ; D28A
    CMP #$80                    ; D28C
    BCS LD2A9                   ; D28E
    LDA #$0F                    ; D290
    STA $0F                     ; D292
    JSR CheckMapBottomEdge      ; D294
    BCC LD2A9                   ; D297
    LDA ScrollY                 ; D299
    AND #$0F                    ; D29B
    BEQ LD2A5                   ; D29D
    LDA MapScrollFlags          ; D29F
    AND #$04                    ; D2A1
    BNE LD2A9                   ; D2A3
LD2A5:
    LDA #$00                    ; D2A5
    STA MapSpeedY               ; D2A7
LD2A9:
    LDA MapSpeedY               ; D2A9
    CMP #$80                    ; D2AB
    BCC LD2C7                   ; D2AD
    LDA CamScreenRow            ; D2AF
    BNE LD2C7                   ; D2B1
    LDA CamMetaRow              ; D2B3
    BNE LD2C7                   ; D2B5
    LDA ScrollY                 ; D2B7
    AND #$0F                    ; D2B9
    BEQ LD2C3                   ; D2BB
    LDA MapScrollFlags          ; D2BD
    AND #$08                    ; D2BF
    BNE LD2C7                   ; D2C1
LD2C3:
    LDA #$00                    ; D2C3
    STA MapSpeedY               ; D2C5
LD2C7:
    RTS                         ; D2C7
GetMapScreenInfo:
    LDA MapScreenRow            ; D2C8
    STA $00                     ; D2CA
    LDA MapWidth                ; D2CC
    STA $01                     ; D2CE
    JSR Multiply8x8             ; D2D0
    LDA $02                     ; D2D3
    CLC                         ; D2D5
    ADC MapScreenCol            ; D2D6
    TAY                         ; D2D8
    LDA (MapScreenInfoTable),Y  ; D2D9
    RTS                         ; D2DB
LimitMapScrollX_2:
; the second copy of the X scroll limit code (same code as LimitMapScrollX_2 in other games)
    LDA MapWrap                 ; D2DC
    AND #$40                    ; D2DF
    BNE LD352                   ; D2E1
    LDA MapSpeedX               ; D2E3
    CMP #$80                    ; D2E5
    BCS LD31C                   ; D2E7
    LDA MapTileCol              ; D2E9
    AND #$01                    ; D2EB
    BEQ LD31C                   ; D2ED
    LDA ScrollX                 ; D2EF
    CLC                         ; D2F1
    ADC MapSpeedX               ; D2F2
    LSR A                       ; D2F4
    LSR A                       ; D2F5
    LSR A                       ; D2F6
    CMP MapTileCol              ; D2F7
    BEQ LD31C                   ; D2F9
    LDA #$11                    ; D2FB
    STA $0F                     ; D2FD
    JSR CheckMapRightEdge       ; D2FF
    BCS LD313                   ; D302
    LDA MapMetaCol              ; D304
    CMP #$0F                    ; D306
    BCC LD31C                   ; D308
    INC MapScreenCol            ; D30A
    JSR GetMapScreenInfo        ; D30C
    AND #$01                    ; D30F
    BNE LD31C                   ; D311
LD313:
    LDA #$08                    ; D313
    SEC                         ; D315
    SBC ScrollX                 ; D316
    AND #$07                    ; D318
    STA MapSpeedX               ; D31A
LD31C:
    LDA MapSpeedX               ; D31C
    CMP #$80                    ; D31E
    BCC LD352                   ; D320
    LDA MapTileCol              ; D322
    AND #$01                    ; D324
    BNE LD352                   ; D326
    LDA ScrollX                 ; D328
    CLC                         ; D32A
    ADC MapSpeedX               ; D32B
    LSR A                       ; D32D
    LSR A                       ; D32E
    LSR A                       ; D32F
    CMP MapTileCol              ; D330
    BEQ LD352                   ; D332
    LDA MapScreenCol            ; D334
    ORA MapMetaCol              ; D336
    BEQ LD347                   ; D338
    LDA MapMetaCol              ; D33A
    BNE LD352                   ; D33C
    DEC MapScreenCol            ; D33E
    JSR GetMapScreenInfo        ; D340
    AND #$02                    ; D343
    BNE LD352                   ; D345
LD347:
    LDA ScrollX                 ; D347
    AND #$07                    ; D349
    EOR #$FF                    ; D34B
    CLC                         ; D34D
    ADC #$01                    ; D34E
    STA MapSpeedX               ; D350
LD352:
    LDA MapWrap                 ; D352
    AND #$80                    ; D355
    BNE LD3C8                   ; D357
    LDA MapSpeedY               ; D359
    CMP #$80                    ; D35B
    BCS LD392                   ; D35D
    LDA MapTileRow              ; D35F
    AND #$01                    ; D361
    BEQ LD392                   ; D363
    LDA ScrollY                 ; D365
    CLC                         ; D367
    ADC MapSpeedY               ; D368
    LSR A                       ; D36A
    LSR A                       ; D36B
    LSR A                       ; D36C
    CMP MapTileRow              ; D36D
    BEQ LD392                   ; D36F
    LDA #$10                    ; D371
    STA $0F                     ; D373
    JSR CheckMapBottomEdge      ; D375
    BCS LD389                   ; D378
    LDA MapMetaRow              ; D37A
    CMP #$0E                    ; D37C
    BCC LD392                   ; D37E
    INC MapScreenRow            ; D380
    JSR GetMapScreenInfo        ; D382
    AND #$04                    ; D385
    BNE LD392                   ; D387
LD389:
    LDA #$08                    ; D389
    SEC                         ; D38B
    SBC ScrollY                 ; D38C
    AND #$07                    ; D38E
    STA MapSpeedY               ; D390
LD392:
    LDA MapSpeedY               ; D392
    CMP #$80                    ; D394
    BCC LD3C8                   ; D396
    LDA MapTileRow              ; D398
    AND #$01                    ; D39A
    BNE LD3C8                   ; D39C
    LDA ScrollY                 ; D39E
    CLC                         ; D3A0
    ADC MapSpeedY               ; D3A1
    LSR A                       ; D3A3
    LSR A                       ; D3A4
    LSR A                       ; D3A5
    CMP MapTileRow              ; D3A6
    BEQ LD3C8                   ; D3A8
    LDA MapScreenRow            ; D3AA
    ORA MapMetaRow              ; D3AC
    BEQ LD3BD                   ; D3AE
    LDA MapMetaRow              ; D3B0
    BNE LD3C8                   ; D3B2
    DEC MapScreenRow            ; D3B4
    JSR GetMapScreenInfo        ; D3B6
    AND #$08                    ; D3B9
    BNE LD3C8                   ; D3BB
LD3BD:
    LDA ScrollY                 ; D3BD
    AND #$07                    ; D3BF
    EOR #$FF                    ; D3C1
    CLC                         ; D3C3
    ADC #$01                    ; D3C4
    STA MapSpeedY               ; D3C6
LD3C8:
    RTS                         ; D3C8
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D3C9
    STA MapScreenRow            ; D3CB
    LDA CamScreenCol            ; D3CD
    STA MapScreenCol            ; D3CF
    LDA CamMetaRow              ; D3D1
    STA MapMetaRow              ; D3D3
    LDA CamMetaCol              ; D3D5
    STA MapMetaCol              ; D3D7
    LDA CamTileRow              ; D3D9
    STA MapTileRow              ; D3DB
    LDA CamTileCol              ; D3DD
    STA MapTileCol              ; D3DF
    LDA MapScrollFlags          ; D3E1
    AND #$50                    ; D3E3
    BNE LD425                   ; D3E5
    LDA MapMetaRow              ; D3E7
    BNE LD406                   ; D3E9
    LDA MapTileRow              ; D3EB
    AND #$01                    ; D3ED
    BNE LD406                   ; D3EF
    LDA ScrollY                 ; D3F1
    AND #$07                    ; D3F3
    BNE LD406                   ; D3F5
    LDA MapScrollFlags          ; D3F7
    AND #$03                    ; D3F9
    STA MapScrollFlags          ; D3FB
    JSR GetMapScreenInfo        ; D3FD
    AND #$0C                    ; D400
    ORA MapScrollFlags          ; D402
    STA MapScrollFlags          ; D404
LD406:
    LDA MapMetaCol              ; D406
    BNE LD425                   ; D408
    LDA MapTileCol              ; D40A
    AND #$01                    ; D40C
    BNE LD425                   ; D40E
    LDA ScrollX                 ; D410
    AND #$07                    ; D412
    BNE LD425                   ; D414
    LDA MapScrollFlags          ; D416
    AND #$0C                    ; D418
    STA MapScrollFlags          ; D41A
    JSR GetMapScreenInfo        ; D41C
    AND #$03                    ; D41F
    ORA MapScrollFlags          ; D421
    STA MapScrollFlags          ; D423
LD425:
    RTS                         ; D425
CheckMapRightEdge:
    LDA CamScreenCol            ; D426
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
    ADC CamMetaCol              ; D441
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
    SBC MapRightLimit           ; D45B
    LDA $01                     ; D45D
    SBC MapRightLimit+1         ; D45F
    RTS                         ; D461
CheckMapBottomEdge:
    LDA CamScreenRow            ; D462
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
    ADC CamMetaRow              ; D47D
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
    SBC MapBottomLimit          ; D497
    LDA $01                     ; D499
    SBC MapBottomLimit+1        ; D49B
    RTS                         ; D49D
SetMetatileAttribute:
    LDA MapTileRow              ; D49E
    AND #$1C                    ; D4A0
    ASL A                       ; D4A2
    ASL A                       ; D4A3
    ASL A                       ; D4A4
    ORA MapTileCol              ; D4A5
    LSR A                       ; D4A7
    LSR A                       ; D4A8
    TAX                         ; D4A9
    LDA MapTileCol              ; D4AA
    AND #$02                    ; D4AC
    LSR A                       ; D4AE
    LSR A                       ; D4AF
    PHP                         ; D4B0
    LDA MapTileRow              ; D4B1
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
    LDA AttrTableCopy,X         ; D4C0
    AND LD50C,Y                 ; D4C3
    ORA LD4FC,Y                 ; D4C6
    STA AttrTableCopy,X         ; D4C9
    RTS                         ; D4CC
SetMetatileAttribute_2:
    LDA MapTileRow              ; D4CD
    AND #$1C                    ; D4CF
    ASL A                       ; D4D1
    ASL A                       ; D4D2
    ASL A                       ; D4D3
    ORA MapTileCol              ; D4D4
    LSR A                       ; D4D6
    LSR A                       ; D4D7
    TAX                         ; D4D8
    LDA MapTileCol              ; D4D9
    AND #$02                    ; D4DB
    LSR A                       ; D4DD
    LSR A                       ; D4DE
    PHP                         ; D4DF
    LDA MapTileRow              ; D4E0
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
    LDA AttrTableCopy,X         ; D4EF
    AND LD50C,Y                 ; D4F2
    ORA LD4FC,Y                 ; D4F5
    STA AttrTableCopy,X         ; D4F8
    RTS                         ; D4FB
LD4FC:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD50C:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD51C:
    RTS                         ; D51C
SpawnMapObjects:
; when $87 is $80: walks the 16-byte object records of map $5C (index $0C00), copies each to $0C02-$0C11 and spawns it once the camera $8C/$8E reaches its position
    LDA MapScrollRequest        ; D51D
    CMP #$80                    ; D51F
    BNE LD51C                   ; D521
    LDA MapBank                 ; D523
    STA Addr8000Bank            ; D525
    JSR MapRom8000              ; D527
LD52A:
    LDA MapNumber               ; D52A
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
    LDA MapRecordIndex          ; D54F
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
    STA SpawnType               ; D57E
    INY                         ; D581
    LDA ($02),Y                 ; D582
    STA SpawnAction             ; D584
    INY                         ; D587
    LDA ($02),Y                 ; D588
    STA SpawnAnimSet            ; D58A
    INY                         ; D58D
    LDA ($02),Y                 ; D58E
    STA SpawnAngle              ; D590
    INY                         ; D593
    LDA ($02),Y                 ; D594
    STA SpawnY                  ; D596
    INY                         ; D599
    LDA ($02),Y                 ; D59A
    STA SpawnYHi                ; D59C
    INY                         ; D59F
    LDA ($02),Y                 ; D5A0
    STA SpawnX                  ; D5A2
    INY                         ; D5A5
    LDA ($02),Y                 ; D5A6
    STA SpawnXHi                ; D5A8
    INY                         ; D5AB
    LDA ($02),Y                 ; D5AC
    STA SpawnHitClass           ; D5AE
    INY                         ; D5B1
    LDA ($02),Y                 ; D5B2
    STA SpawnFlags              ; D5B4
    INY                         ; D5B7
    LDA ($02),Y                 ; D5B8
    STA SpawnHealth             ; D5BA
    INY                         ; D5BD
    LDA ($02),Y                 ; D5BE
    STA SpawnDamage             ; D5C0
    INY                         ; D5C3
    LDA ($02),Y                 ; D5C4
    STA SpawnProBank            ; D5C6
    INY                         ; D5C9
    LDA ($02),Y                 ; D5CA
    STA SpawnFrameBank          ; D5CC
    INY                         ; D5CF
    LDA ($02),Y                 ; D5D0
    STA SpawnSpriteAttr         ; D5D2
    INY                         ; D5D5
    LDA ($02),Y                 ; D5D6
    STA SpawnByte15             ; D5D8
    LDA SpawnY                  ; D5DB
    SEC                         ; D5DE
    SBC CameraY                 ; D5DF
    LDA SpawnYHi                ; D5E1
    SBC CameraY+1               ; D5E4
    BNE LD606                   ; D5E6
    LDA SpawnX                  ; D5E8
    SEC                         ; D5EB
    SBC CameraX                 ; D5EC
    LDA SpawnXHi                ; D5EE
    SBC CameraX+1               ; D5F1
    BNE LD606                   ; D5F3
    LDA SpawnHitClass           ; D5F5
    AND #$3F                    ; D5F8
    STA SpawnHitClass           ; D5FA
    JSR SpawnMapRecord          ; D5FD
    INC MapRecordIndex          ; D600
    JMP LD52A                   ; D603
LD606:
    RTS                         ; D606
SpawnMapRecord:
; JumpTableA on bits 4-5 of the record's $0C0A to one of the three slot-range spawners below
    LDA SpawnHitClass           ; D607
    AND #$30                    ; D60A
    LSR A                       ; D60C
    LSR A                       ; D60D
    LSR A                       ; D60E
    LSR A                       ; D60F
    JSR JumpTableA              ; D610
; data region $27D613-$27D61A (table): the four entries (SpawnMapRecordSlots1to3, SpawnMapRecordSlot15 twice, SpawnMapRecordSlot4) of the jump table after JSR JumpTableA at $D610 in SpawnMapRecord, indexed by bits 4-5 of SpawnHitClass
    .word SpawnMapRecordSlots1to3; D613
    .word SpawnMapRecordSlot15  ; D615
    .word SpawnMapRecordSlot15  ; D617
    .word SpawnMapRecordSlot4   ; D619
SpawnMapRecordSlots1to3:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlots1to3
    LDA SpawnHitClass           ; D61B
    AND #$0F                    ; D61E
    STA SpawnHitClass           ; D620
    LDA #$02                    ; D623
    STA $04                     ; D625
    LDA #$0C                    ; D627
    STA $05                     ; D629
    JSR EmptyRoutine            ; D62B
    JSR SpawnObjectSlots1to3    ; D62E
    RTS                         ; D631
SpawnMapRecordSlot15:
; keeps the low 6 bits of $0C0A, record at $0C02, SpawnObjectSlot15
    LDA SpawnHitClass           ; D632
    AND #$3F                    ; D635
    STA SpawnHitClass           ; D637
    LDA #$02                    ; D63A
    STA $04                     ; D63C
    LDA #$0C                    ; D63E
    STA $05                     ; D640
    JSR EmptyRoutine            ; D642
    JSR SpawnObjectSlot15       ; D645
    RTS                         ; D648
SpawnMapRecordSlot4:
; keeps the low nibble of $0C0A, record at $0C02, SpawnObjectSlot4
    LDA SpawnHitClass           ; D649
    AND #$0F                    ; D64C
    STA SpawnHitClass           ; D64E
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
    LDA ObjHitBottom,X          ; D667
    CLC                         ; D66A
    ADC ObjHitTop,X             ; D66B
    LSR A                       ; D66E
    STA $0E                     ; D66F
    LDA EVTYPosiL,X             ; D671
    SEC                         ; D674
    SBC ObjHitTop,X             ; D675
    STA HitCenterY              ; D678
    LDA ObjYHi,X                ; D67A
    SBC #$00                    ; D67D
    STA HitCenterY+1            ; D67F
    LDA HitCenterY              ; D681
    CLC                         ; D683
    ADC $0E                     ; D684
    STA HitCenterY              ; D686
    LDA HitCenterY+1            ; D688
    ADC #$00                    ; D68A
    STA HitCenterY+1            ; D68C
    RTS                         ; D68E
HitCenterXOfX:
    LDA ObjHitRight,X           ; D68F
    CLC                         ; D692
    ADC ObjHitLeft,X            ; D693
    LSR A                       ; D696
    STA HitHalfWidth            ; D697
    LDA EVTXPosiL,X             ; D699
    SEC                         ; D69C
    SBC ObjHitLeft,X            ; D69D
    STA HitCenterX              ; D6A0
    LDA ObjXHi,X                ; D6A2
    SBC #$00                    ; D6A5
    STA HitCenterX+1            ; D6A7
    LDA HitCenterX              ; D6A9
    CLC                         ; D6AB
    ADC HitHalfWidth            ; D6AC
    STA HitCenterX              ; D6AE
    LDA HitCenterX+1            ; D6B0
    ADC #$00                    ; D6B2
    STA HitCenterX+1            ; D6B4
    RTS                         ; D6B6
HitCenterOfY:
    JSR HitCenterYOfY           ; D6B7
    JSR HitCenterXOfY           ; D6BA
    RTS                         ; D6BD
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D6BE
    CLC                         ; D6C1
    ADC ObjHitTop,Y             ; D6C2
    LSR A                       ; D6C5
    STA $00                     ; D6C6
    LDA EVTYPosiL,Y             ; D6C8
    SEC                         ; D6CB
    SBC ObjHitTop,Y             ; D6CC
    STA $06                     ; D6CF
    LDA ObjYHi,Y                ; D6D1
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
    LDA ObjHitRight,Y           ; D6E6
    CLC                         ; D6E9
    ADC ObjHitLeft,Y            ; D6EA
    LSR A                       ; D6ED
    STA $04                     ; D6EE
    LDA EVTXPosiL,Y             ; D6F0
    SEC                         ; D6F3
    SBC ObjHitLeft,Y            ; D6F4
    STA $02                     ; D6F7
    LDA ObjXHi,Y                ; D6F9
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
    LDA HitHalfWidth            ; D715
    CLC                         ; D717
    ADC $04                     ; D718
    STA $04                     ; D71A
    LDA HitCenterY              ; D71C
    SEC                         ; D71E
    SBC $06                     ; D71F
    STA $06                     ; D721
    LDA HitCenterY+1            ; D723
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
    LDA HitCenterX              ; D73C
    SEC                         ; D73E
    SBC $02                     ; D73F
    STA $02                     ; D741
    LDA HitCenterX+1            ; D743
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
    STA ObjHitBy,Y              ; D774
    TYA                         ; D777
    ORA #$40                    ; D778
    STA ObjHitBy,X              ; D77A
    LDA ObjHealth,X             ; D77D
    CMP #$FF                    ; D780
    BEQ LD78F                   ; D782
    SEC                         ; D784
    SBC ObjDamage,Y             ; D785
    BCS LD78C                   ; D788
    LDA #$00                    ; D78A
LD78C:
    STA ObjHealth,X             ; D78C
LD78F:
    LDA ObjHealth,Y             ; D78F
    CMP #$FF                    ; D792
    BEQ LD7A1                   ; D794
    SEC                         ; D796
    SBC ObjDamage,X             ; D797
    BCS LD79E                   ; D79A
    LDA #$00                    ; D79C
LD79E:
    STA ObjHealth,Y             ; D79E
LD7A1:
    RTS                         ; D7A1
    LDX #$00                    ; D7A2
LD7A4:
    LDA ObjHitClass,X           ; D7A4
    AND #$0F                    ; D7A7
    BEQ LD7CE                   ; D7A9
    JSR HitCenterOfX            ; D7AB
    LDY #$0E                    ; D7AE
LD7B0:
    TYA                         ; D7B0
    EOR FrameCounter            ; D7B1
    AND #$01                    ; D7B3
    BNE LD7C9                   ; D7B5
    LDA ObjHitClass,Y           ; D7B7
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
    LDA ObjHitClass,X           ; D7D6
    AND #$0F                    ; D7D9
    BEQ LD800                   ; D7DB
    JSR HitCenterOfX            ; D7DD
    LDY #$01                    ; D7E0
LD7E2:
    TYA                         ; D7E2
    EOR FrameCounter            ; D7E3
    AND #$01                    ; D7E5
    BNE LD7FB                   ; D7E7
    LDA ObjHitClass,Y           ; D7E9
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
    LDA ObjHitClass,X           ; D808
    AND #$0F                    ; D80B
    BEQ LD832                   ; D80D
    JSR HitCenterOfX            ; D80F
    LDY #$04                    ; D812
LD814:
    TYA                         ; D814
    EOR FrameCounter            ; D815
    AND #$01                    ; D817
    BNE LD82D                   ; D819
    LDA ObjHitClass,Y           ; D81B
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
    LDA ObjHitClass,X           ; D83A
    AND #$0F                    ; D83D
    BEQ LD864                   ; D83F
    JSR HitCenterOfX            ; D841
    LDY #$05                    ; D844
LD846:
    TYA                         ; D846
    EOR FrameCounter            ; D847
    AND #$01                    ; D849
    BNE LD85F                   ; D84B
    LDA ObjHitClass,Y           ; D84D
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
    LDA ObjHitClass,X           ; D86C
    AND #$0F                    ; D86F
    BEQ LD896                   ; D871
    JSR HitCenterOfX            ; D873
    LDY #$04                    ; D876
LD878:
    TYA                         ; D878
    EOR FrameCounter            ; D879
    AND #$01                    ; D87B
    BNE LD891                   ; D87D
    LDA ObjHitClass,Y           ; D87F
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
; data region $27D89C-$27D89C (unused): bank 13E $D89C: the opcode of LDX #$00 that begins the never-run routine in the next line (a hit-check loop over the objects with $09D0,X AND $0F set, recording partners in $0BE0; it starts on the byte after the RTS at $D89B); no operand, word or immediate pair in banks 138-13F gives $D89C. Its only read flag is the dummy read after that RTS
    .byte $A2
; data region $27D89D-$27D8D5 (unused): never-run code inside a routine whose bytes before $D89D are identified: (operand of LDX #$00), LDA $09D0,X, AND #$0F, BEQ $D8D3, LDA #$FF, STA $0BE0,X, JSR $D660, LDY #$0F, LDA $09D0,Y, AND #$0F, BEQ $D8CE, LDA #$FF, STA $0BE0,Y, JSR $D6B7, JSR $D70E, BCC $D8CE, JSR $D771, TYA, STA $0BE0,X, TXA ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives an address in it, and no decoded code branches into it
    .byte $00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$60,$D6
    .byte $A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20,$B7
    .byte $D6,$20,$0E,$D7,$90,$0B,$20,$71,$D7,$98,$9D,$E0,$0B,$8A,$99,$E0
    .byte $0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $27D8D6-$27D8D8 (unused): bank 13E $D8D6-$D8D8: BNE $D89E / RTS, the last 3 bytes of the never-run hit-check loop at $D89C that the line before identifies; they follow CPX #$01 at $D8D4 on its instruction boundary, and no operand, word or immediate pair in banks 138-13F gives $D8D6 or $D8D8
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; D8D9
LD8DB:
    LDA ObjHitBy,X              ; D8DB
    AND #$40                    ; D8DE
    BEQ LD8EA                   ; D8E0
    LDA ObjHitBy,X              ; D8E2
    AND #$BF                    ; D8E5
    STA ObjHitBy,X              ; D8E7
LD8EA:
    INX                         ; D8EA
    CPX #$10                    ; D8EB
    BNE LD8DB                   ; D8ED
    RTS                         ; D8EF
SilenceSquare1:
    LDA #$30                    ; D8F0
    STA SQ1_VOL                 ; D8F2
    STA Sq1RegCopy              ; D8F5
    LDA #$7F                    ; D8F8
    STA SQ1_SWEEP               ; D8FA
    STA Sq1RegCopy+1            ; D8FD
    LDA #$00                    ; D900
    STA SQ1_LO                  ; D902
    STA Sq1RegCopy+2            ; D905
    LDA #$00                    ; D908
    STA SQ1_HI                  ; D90A
    STA Sq1RegCopy+3            ; D90D
    RTS                         ; D910
; data region $27D911-$27D92B (unused): never-run code from $D911 (after the RTS at $D910): LDA $0550, STA $054F, LDX #$00, LDA $0920,X, EOR #$FF, CLC, ADC #$01, STA $01, LDA $0910,X, EOR #$FF, ADC #$00, STA $00 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $D911, and no decoded code branches into it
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
; data region $27D93E-$27D94E (unused): never-run code from $D93E (after the RTS at $D93D): LDY #$00, LDA $0840,X, SEC, SBC $0840,Y, STA $00, LDA $0850,X, SBC $0850,Y (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives $D93E, and no decoded code branches into it
    .byte $A0,$00,$BD,$40,$08,$38,$F9,$40,$08,$85,$00,$BD,$50,$08,$F9,$50
    .byte $08,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00,$A5,$01
    .byte $49,$FF,$69,$00,$85,$01,$A5,$01,$D0
; data region $27D967-$27D9EC (unused): never-run code (a small sound-effect engine that writes $4000-$4003 directly, like PlaySfx/UpdateSfx/NextSfxByte of the shared engine $01E:$D839-$D8E8 but with its variables at $0550-$056B): the operand of BNE at $D966, then routines that set flags in $0555 and call $DCB6 with effect numbers 1, 3, 4, 5, 6 (RTS at $D974, $D982, $D990, $D9A4, $D9B2, $D9B8, $D9C6, $D9D4, $D9D5), and the dispatcher at $D9D6 (JSR $DCDD; unless $056B or bit 7 of $0555 is set, JSR JumpTableA on $0555 & $7F); decodes with legal opcodes; no JSR/JMP operand, word or immediate pair in banks 138-13F outside the engine gives $D975, $D983, $D991, $D9A5, $D9B3, $D9B9, $D9C7 or $D9D6
    .byte $0C,$A5,$00,$C9,$48,$B0,$06,$8D,$51,$05,$20,$75,$D9,$60,$AD,$6B
    .byte $05,$D0,$08,$AD,$55,$05,$09,$01,$8D,$55,$05,$60,$AD,$55,$05,$09
    .byte $80,$8D,$55,$05,$A9,$01,$20,$B6,$DC,$60,$AD,$55,$05,$09,$80,$8D
    .byte $55,$05,$A5,$26,$29,$0F,$D0,$05,$A9,$01,$20,$B6,$DC,$60,$AD,$55
    .byte $05,$09,$80,$8D,$55,$05,$A9,$03,$20,$B6,$DC,$60,$A9,$04,$20,$B6
    .byte $DC,$60,$AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$05,$20,$B6,$DC,$60
    .byte $AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$06,$20,$B6,$DC,$60,$60,$20
    .byte $DD,$DC,$AD,$6B,$05,$D0,$F7,$AD,$55,$05,$29,$80,$D0,$F0,$AD,$55
    .byte $05,$29,$7F,$20,$49,$E1
; data region $27D9ED-$27D9F0 (unused): the two words $D9F1 and $DC44 after JSR JumpTableA at $D9EA in the never-run effect dispatcher $D9D6 (index $0555 & $7F)
    .byte $F1,$D9,$44,$DC
; data region $27D9F1-$27DA42 (unused): never-run code of the same effect engine: $D9F1 (entry 0 of the dispatcher: square 1 sweep tone from the period tables $DA44/$DB44 indexed by $054F / 2, scaled by $DA25: $4000 = $BF, $4001 = $7F, $4002/$4003; RTS $DA24) and $DA25 (A / 4 times ($0550 & 3) + 1 into $0554; its RTS at $DA43 is identified)
    .byte $AD,$4F,$05,$4A,$AA,$BD,$44,$DA,$38,$FD,$45,$DA,$20,$25,$DA,$A9
    .byte $BF,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$BD,$44,$DA,$38,$ED,$54,$05
    .byte $8D,$02,$40,$BD,$44,$DB,$E9,$00,$CD,$59,$05,$F0,$06,$8D,$03,$40
    .byte $8D,$59,$05,$60,$8D,$54,$05,$AD,$50,$05,$29,$03,$A8,$4E,$54,$05
    .byte $4E,$54,$05,$AD,$54,$05,$88,$30,$06,$18,$6D,$54,$05,$90,$F7,$8D
    .byte $54,$05,$60,$7E,$63,$48,$2D,$12,$F8,$DF,$C6,$AD,$94,$7C,$64,$4D
    .byte $36,$1F,$08,$F2,$DC,$C7,$B2,$9D,$88,$74,$60,$4C,$38,$25,$12,$00
    .byte $ED,$DB,$C9,$B8,$A6,$95,$85,$74,$64,$53,$44,$34,$24,$15,$06,$F7
    .byte $E9,$DA,$CC,$BE,$B1,$A3,$96,$88,$7B,$6F,$62,$56,$49,$3D,$31,$26
    .byte $1A,$0F,$03,$F8,$ED,$E3,$D8,$CE,$C3,$B9,$AF,$A5,$9B,$92,$88,$7F
    .byte $76,$6D,$64,$5B,$52,$4A,$42,$39,$31,$29,$21,$19,$11,$0A,$02,$FB
    .byte $F4,$EC,$E5,$DE,$D8,$D1,$CA,$C3,$BD,$B7,$B0,$AA,$A4,$9E,$98,$92
    .byte $8C,$87,$81,$7B,$76,$71,$6B,$66,$61,$5C,$57,$52,$4D,$48,$43,$3F
    .byte $3A,$36,$31,$2D,$28,$24,$20,$1C,$18,$14,$10,$0C,$08,$04,$00,$FD
    .byte $F9,$F5,$F2,$EE,$EB,$E8,$E4,$E1,$DE,$DB,$D7,$D4,$D1,$CE,$CB,$C8
    .byte $C5,$C3,$C0,$BD,$BA,$B8,$B5,$B2,$B0,$AD,$AB,$A8,$A6,$A3,$A1,$9F
    .byte $9C,$9A,$98,$96,$93,$91,$8F,$8D,$8B,$89,$87,$85,$83,$81,$7F,$7E
    .byte $7C,$7A,$78,$76,$75,$73,$71,$70,$6E,$6D,$6B,$69,$68,$66,$65,$63
    .byte $62,$61,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$07,$07,$07,$07,$07,$06,$06,$06,$06,$06,$06,$06,$06
    .byte $06,$06,$06,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
; data region $27DC44-$27DC6C (unused): never-run code: entry 1 of the effect dispatcher $D9D6 (word at $D9EF): LDX $0551, $4000 from the table $DC6E,X, $4001 = $7F, $4002 = $48 - $0551 + $AC, $4003 = 1 unless $0559 is already 1; RTS at $DC6D identified
    .byte $AE,$51,$05,$BD,$6E,$DC,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$A9,$48
    .byte $38,$ED,$51,$05,$18,$69,$AC,$8D,$02,$40,$AD,$59,$05,$C9,$01,$F0
    .byte $08,$A9,$01,$8D,$03,$40,$8D,$59,$05,$60,$B1,$B1,$B2,$B2,$B3,$B3
    .byte $B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8,$B9,$B9,$BA,$BA,$BB,$BB
    .byte $BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BC,$B8
    .byte $B4,$B0,$48
; data region $27DCB7-$27DD65 (unused): never-run code of the same effect engine: the rest of $DCB6 (PHA; unless an effect plays ($056B), start effect A: pointer from the table $DD66 into $0552/$0553, $056A = 1; RTS $DCDA/$DCDC), $DCDD (step the effect: each byte from ($04) either sets a square period from the table $DDDA/$DDDB, a wait, or a register value for $4000,X; RTS $DD52/$DD58) and $DD59 (advance the pointer; RTS $DD65); the same structure as PlaySfx/UpdateSfx/NextSfxByte of the shared engine ($01E:$D839-$D8E8); called only from the never-run code above
    .byte $AD,$6B,$05,$D0,$1F,$68,$8D,$6B,$05,$98,$48,$AD,$6B,$05,$0A,$A8
    .byte $B9,$66,$DD,$8D,$52,$05,$B9,$67,$DD,$8D,$53,$05,$A9,$01,$8D,$6A
    .byte $05,$68,$A8,$60,$68,$60,$AD,$52,$05,$85,$04,$AD,$53,$05,$85,$05
    .byte $AD,$6B,$05,$F0,$6C,$AD,$6A,$05,$F0,$62,$CE,$6A,$05,$F0,$04,$60
    .byte $20,$59,$DD,$A0,$00,$B1,$04,$29,$C0,$F0,$28,$38,$E9,$40,$4A,$4A
    .byte $4A,$4A,$AA,$B1,$04,$29,$3F,$0A,$A8,$B9,$DB,$DD,$9D,$02,$40,$9D
    .byte $58,$05,$B9,$DA,$DD,$DD,$59,$05,$F0,$D6,$9D,$03,$40,$9D,$59,$05
    .byte $4C,$F7,$DC,$B1,$04,$29,$20,$D0,$09,$B1,$04,$8D,$6A,$05,$20,$59
    .byte $DD,$60,$B1,$04,$29,$10,$D0,$13,$B1,$04,$29,$0F,$AA,$20,$59,$DD
    .byte $B1,$04,$9D,$00,$40,$9D,$56,$05,$4C,$F7,$DC,$60,$A9,$00,$8D,$6B
    .byte $05,$60,$EE,$52,$05,$E6,$04,$D0,$05,$EE,$53,$05,$E6,$05,$60
; data region $27DD66-$27DD82 (unused): the effect pointer table of the never-run effect engine: 8 words ($DD76, $DD77, $DD89, $DD9A, $DDA7, $DDB4, $DDCD, $DDC0) read by $DCC7 (LDA $DD66,Y / $DD67,Y, Y = effect*2), then the first bytes of effects 0 and 1 at $DD76-$DD82 (the rest of the effect data after them is a copy of data read in the shared engine, $03D8F3)
    .byte $76,$DD,$77,$DD,$89,$DD,$9A,$DD,$A7,$DD,$B4,$DD,$CD,$DD,$C0,$DD
    .byte $00,$20,$9D,$21,$7F,$6A,$01,$6C,$01,$69,$01,$6C,$01,$69,$01,$6B
    .byte $23,$28,$00,$20,$3F,$21,$7F,$5E,$01,$7C,$5D,$01,$7C,$5F,$01,$7C
    .byte $65,$01,$5C,$00,$20,$AF,$21,$C0,$7D,$18,$18,$20,$30,$21,$00,$7C
    .byte $00,$20,$7F,$21,$A3,$7E,$10,$10,$20,$30,$21,$00,$7C,$00,$20,$1F
    .byte $21,$AA,$7D,$18,$20,$30,$21,$00,$7C,$00,$20,$1F,$21,$96,$7D,$18
    .byte $18,$20,$30,$21,$00,$7C,$00,$20,$1F,$21,$8B,$7D,$18,$18,$20,$30
    .byte $21,$00,$7C,$00,$06,$AE,$06,$4E,$05,$F3,$05,$9E,$05,$4D,$05,$01
    .byte $04,$B9,$04,$75,$04,$35,$03,$F8,$03,$BF,$03,$89,$03,$57,$03,$27
    .byte $02,$F9,$02,$CF,$02,$A6,$02,$80,$02,$5C,$02,$3A,$02,$1A,$01,$FC
    .byte $01,$DF,$01,$C4,$01,$AB,$01,$93,$01,$7C,$01,$67,$01,$52,$01,$3F
    .byte $01,$2D,$01,$1C,$01,$0C,$00,$FD,$00,$EE,$00,$E1,$00,$D4,$00,$C8
    .byte $00,$BD,$00,$B2,$00,$A8,$00,$9F,$00,$96,$00,$8D,$00,$85,$00,$7E
    .byte $00,$76,$00,$70,$00,$69,$00,$63,$00,$5E,$00,$58,$00,$53,$00,$4F
    .byte $00,$4A,$00,$46,$00,$42,$00,$3E,$00,$24,$00,$20,$00,$00,$08,$EF
    .byte $0A,$BA,$00,$00
IndexWordTable:
; $14/$15 = the word at ($14) + 2*A
    ASL A                       ; DE5A
    TAY                         ; DE5B
    LDA (HitCenterX),Y          ; DE5C
    PHA                         ; DE5E
    INY                         ; DE5F
    LDA (HitCenterX),Y          ; DE60
    STA HitCenterX+1            ; DE62
    PLA                         ; DE64
    STA HitCenterX              ; DE65
    RTS                         ; DE67
; data region $27DE68-$27DE68 (unused): bank 13E $DE68: the opcode of LDA $0B00,X that begins the never-run routine in the next line (it starts on the byte after the RTS at $DE67); no operand, word or immediate pair in banks 138-13F gives $DE68. Its only read flag is the dummy read after that RTS
    .byte $BD
; data region $27DE69-$27DECD (unused): never-run code inside a routine whose bytes before $DE69 are identified: (operand of LDA $0B00,X), CMP #$80, BCS $DE71, CLC, RTS, JSR $EE66, JSR $EFD7, LDA $0E, AND #$40, BEQ $DE82, JSR $EC62, SEC, RTS, JSR $EF96, JSR $EFD7, LDA $0E, AND #$40, BEQ $DE93, JSR $EC62, SEC, RTS, JSR $EF59, JSR $EFD7 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 138-13F outside this run gives its entry points $DE71, $DE82, $DE93, $DEA4, $DEA6, $DEB6, $DEC6 (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $00,$0B,$C9,$80,$B0,$02,$18,$60,$20,$66,$EE,$20,$D7,$EF,$A5,$0E
    .byte $29,$40,$F0,$05,$20,$62,$EC,$38,$60,$20,$96,$EF,$20,$D7,$EF,$A5
    .byte $0E,$29,$40,$F0,$05,$20,$62,$EC,$38,$60,$20,$59,$EF,$20,$D7,$EF
    .byte $A5,$0E,$29,$40,$F0,$05,$20,$62,$EC,$38,$60,$18,$60,$A9,$40,$9D
    .byte $40,$0B,$A9,$00,$9D,$50,$0B,$A9,$00,$9D,$60,$0B,$60,$AD,$75,$05
    .byte $C9,$00,$D0,$09,$BD,$70,$09,$29,$CF,$9D,$70,$09,$60,$BD,$70,$09
    .byte $09,$30,$9D,$70,$09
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
