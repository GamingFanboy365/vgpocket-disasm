; Leap -- bank $09E, file $13C000-$13DFFF, CPU $C000-$DFFF
; code 4858 bytes, CPU data 213, graphics 0, untouched 4808
.segment "BANK_09E"

; data region $13C000-$13C000 (unused): bank 09E $C000: bank number byte $1C (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .incbin "baserom.bin", $13C000, $0401   ; never accessed in recorded play
LC401:
    .addr LC403                 ; C401
LC403:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC40F                 ; C40D
LC40F:
    .byte $11,$00,$21,$00,$31,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $03,$00,$06,$00,$16,$00,$26,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0B,$00,$1B,$00,$1A,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $39,$00,$0E,$00,$20,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC48F:
    .addr LC491                 ; C48F
LC491:
    .byte $08,$02
    .addr B094_8001             ; C493
    .byte $01,$80
; data region $13C497-$13C498 (unused): bytes +6/+7 of the map record $C491 (the word $8712, an empty object list in bank 093 right after the $FF end of the list at $8001): LoadMap ($CB80-$CB91) reads +0..+3 and SpawnMapObjects ($D618) +4/+5; no code reads +6 (no LDY #6 before a ($02),Y or ($04),Y read in banks 09E/09F)
    .byte $12,$87
    LDA #$00                    ; C499
    STA MapSpeedY               ; C49B
    LDA #$00                    ; C49D
    STA MapSpeedX               ; C49F
    LDA #$80                    ; C4A1
    STA MapScrollRequest        ; C4A3
    LDA PadHeld                 ; C4A5
    AND #$01                    ; C4A7
    BEQ LC4AF                   ; C4A9
    LDA #$02                    ; C4AB
    STA MapSpeedX               ; C4AD
LC4AF:
    LDA PadHeld                 ; C4AF
    AND #$02                    ; C4B1
    BEQ LC4B9                   ; C4B3
    LDA #$FE                    ; C4B5
    STA MapSpeedX               ; C4B7
LC4B9:
    LDA PadHeld                 ; C4B9
    AND #$04                    ; C4BB
    BEQ LC4C3                   ; C4BD
    LDA #$02                    ; C4BF
    STA MapSpeedY               ; C4C1
LC4C3:
    LDA PadHeld                 ; C4C3
    AND #$08                    ; C4C5
    BEQ LC4CD                   ; C4C7
    LDA #$FE                    ; C4C9
    STA MapSpeedY               ; C4CB
LC4CD:
    RTS                         ; C4CD
RunStateMachine:
    LDA PadHeld                 ; C4CE
    AND #$03                    ; C4D0
    BEQ LC4D7                   ; C4D2
    JSR RandomNext              ; C4D4
LC4D7:
    LDA StateMajor              ; C4D7
    LSR A                       ; C4D9
    LSR A                       ; C4DA
    LSR A                       ; C4DB
    LSR A                       ; C4DC
    JSR JumpTableA              ; C4DD
    .word StateMajor0           ; C4E0
    .word StateMajor1           ; C4E2
    .word StateMajor2           ; C4E4
    .word StateMajor3           ; C4E6
    .word StateMajor4           ; C4E8
; data region $13C4EA-$13C4ED (unused): entries 5 and 6 of the StateMajor jump table $C4E0 (JumpTableA with StateMajor >> 4): SetStateMajor is only ever given $10, $20, $31, $40, $41, $42 and $44, so majors 5 and 6 never occur
    .word StateMajor5           ; C4EA
    .word StateMajor6           ; C4EC
StateMajor0:
    JSR InitRecord              ; C4EE
    LDA #$A0                    ; C4F1
    STA PPUCTRL_Shadow          ; C4F3
    LDA PPUMASK_Shadow          ; C4F5
    ORA #$1E                    ; C4F7
    STA PPUMASK_Shadow          ; C4F9
    LDA #$40                    ; C4FB
    STA Reg2010_Shadow          ; C4FD
LC4FF:
    JSR ClearAllObjects         ; C4FF
LC502:
    LDA #$10                    ; C502
    JSR SetStateMajor           ; C504
    LDA #$FE                    ; C507
    STA SndRequest              ; C509
    RTS                         ; C50C
StateMajor1:
    LDA #$20                    ; C50D
    JSR SetStateMajor           ; C50F
    RTS                         ; C512
StateMajor2:
    JSR InitPlayerState         ; C513
    LDA #$00                    ; C516
    STA StageStartNametable     ; C518
    LDA #$00                    ; C51A
    STA StageStartScrollY       ; C51C
    STA StageStartScrollX       ; C51E
    LDA #$00                    ; C520
    STA StageNumber             ; C522
    JSR LoadStage               ; C524
    LDA #$02                    ; C527
    STA SndRequest              ; C529
LC52C:
    LDA NMIFlag                 ; C52C
    ORA #$80                    ; C52E
    STA NMIFlag                 ; C530
    JSR BiosKeyFun              ; C532
    LDA NMIFlag                 ; C535
    AND #$7F                    ; C537
    STA NMIFlag                 ; C539
    JSR WaitNMI                 ; C53B
    LDA PadHeld                 ; C53E
    AND #$80                    ; C540
    BEQ LC52C                   ; C542
    LDA #$40                    ; C544
    JSR SetStateMajor           ; C546
    LDA #$FE                    ; C549
    STA SndRequest              ; C54B
    RTS                         ; C54E
StateMajor3:
    LDA StateMajor              ; C54F
    AND #$0F                    ; C551
    JSR JumpTableA              ; C553
; data region $13C556-$13C559 (unused): StateMajor3 jump table $C556 (State30, State31, JumpTableA with StateMajor AND #$0F): major 3 is set only by LDA #$31 / JSR SetStateMajor at $C589 inside State30 itself, and no other code sets a $3x state, so StateMajor3 never runs
    .word State30               ; C556
    .word State31               ; C558
State30:
    LDA #$A0                    ; C55A
    STA PPUCTRL_Shadow          ; C55C
    LDA #$00                    ; C55E
    STA StageStartNametable     ; C560
    LDA #$00                    ; C562
    STA StageStartScrollY       ; C564
    STA StageStartScrollX       ; C566
    STA StageNumber             ; C568
    JSR LoadStage               ; C56A
    LDA #$00                    ; C56D
    STA $00                     ; C56F
    LDA #$26                    ; C571
    STA $02                     ; C573
    LDA #$05                    ; C575
    STA $03                     ; C577
    LDA #$00                    ; C579
    SEC                         ; C57B
    SBC #$26                    ; C57C
    STA $06                     ; C57E
    LDA #$20                    ; C580
    SBC #$05                    ; C582
    STA $07                     ; C584
    JSR FillMemory              ; C586
    LDA #$31                    ; C589
    JSR SetStateMajor           ; C58B
LC58E:
    LDA #$00                    ; C58E
LC590:
    STA MapWrapFlags            ; C590
    STA SpawnType               ; C593
    LDA #$00                    ; C596
    STA SpawnAction             ; C598
    LDA #$00                    ; C59B
    STA SpawnAnimSet            ; C59D
    LDA #$00                    ; C5A0
    STA SpawnAngle              ; C5A2
    LDA #$8A                    ; C5A5
    STA SpawnY                  ; C5A7
    LDA #$00                    ; C5AA
    STA SpawnYHi                ; C5AC
    LDA #$30                    ; C5AF
    STA SpawnX                  ; C5B1
    LDA #$00                    ; C5B4
    STA SpawnXHi                ; C5B6
    LDA #$00                    ; C5B9
    STA SpawnHitClass           ; C5BB
    LDA #$00                    ; C5BE
    STA SpawnFlags              ; C5C0
    LDA #$FF                    ; C5C3
    STA SpawnHealth             ; C5C5
    LDA #$00                    ; C5C8
    STA SpawnDamage             ; C5CA
    LDA #$02                    ; C5CD
    STA SpawnProBank            ; C5CF
    LDA #$00                    ; C5D2
    STA SpawnFrameBank          ; C5D4
    LDA #$22                    ; C5D7
    STA SpawnSpriteAttr         ; C5D9
    LDA #$00                    ; C5DC
    STA SpawnByte15             ; C5DE
    LDA #$02                    ; C5E1
    STA $04                     ; C5E3
    LDA #$0C                    ; C5E5
    STA $05                     ; C5E7
    JSR EmptyRoutineEE17        ; C5E9
    JSR SpawnObjectSlots1to11   ; C5EC
    LDA #$04                    ; C5EF
    STA SndRequest              ; C5F1
    RTS                         ; C5F4
State31:
    RTS                         ; C5F5
StateMajor4:
    LDA #$0E                    ; C5F6
    STA AddrA000Bank            ; C5F8
    JSR MapRomA000              ; C5FA
    JSR State4Dispatch          ; C5FD
    RTS                         ; C600
StateMajor5:
    RTS                         ; C601
StateMajor6:
    RTS                         ; C602
InitRecord:
; record digits $0585/$0586 = 9, the others 0 ("099")
    LDA #$09                    ; C603
    STA RecordDigits            ; C605
    LDA #$09                    ; C608
    STA RecordDigits+1          ; C60A
    LDA #$00                    ; C60D
    STA RecordDigits+2          ; C60F
    STA RecordDigits+3          ; C612
    STA RecordDigits+4          ; C615
    STA RecordDigits+5          ; C618
    RTS                         ; C61B
InitPlayerState:
; life $0592 = 4, clears the layer digits $057F-$0584 and $0571/$0599/$059E
    LDA #$04                    ; C61C
    STA LifeHearts              ; C61E
    LDA #$00                    ; C621
    STA MapSelect               ; C623
    LDA #$00                    ; C626
    STA Unused0599              ; C628
    LDA #$00                    ; C62B
    STA LayerDigits             ; C62D
    STA LayerDigits+1           ; C630
    STA LayerDigits+2           ; C633
    STA LayerDigits+3           ; C636
    STA LayerDigits+4           ; C639
    STA LayerDigits+5           ; C63C
    LDA #$00                    ; C63F
    STA ScrollSpeedStep         ; C641
    RTS                         ; C644
LoadStage:
    LDA #$00                    ; C645
    STA MapScrollRequest        ; C647
    LDA PPUCTRL_Shadow          ; C649
    AND #$7F                    ; C64B
    STA PPUCTRL                 ; C64D
    LDA PPUMASK_Shadow          ; C650
    AND #$F7                    ; C652
    AND #$EF                    ; C654
    STA PPUMASK                 ; C656
    JSR ClearPaletteBuffer      ; C659
    JSR WaitVBlankStart         ; C65C
    JSR UploadPalette           ; C65F
    LDA Reg4106_Shadow          ; C662
    STA VT_4106                 ; C664
    LDA StageNumber             ; C667
    ASL A                       ; C669
    TAY                         ; C66A
    LDA LC401,Y                 ; C66B
    STA $04                     ; C66E
    LDA LC401+1,Y               ; C670
    STA $05                     ; C673
    BCC LC681                   ; C675
    LDA LC4FF+2,Y               ; C677
    STA $04                     ; C67A
    LDA LC502,Y                 ; C67C
    STA $05                     ; C67F
LC681:
    LDY #$00                    ; C681
    LDA ($04),Y                 ; C683
    STA StageLayout             ; C685
    INY                         ; C687
    LDA ($04),Y                 ; C688
    STA StageGfxBits            ; C68A
    INY                         ; C68C
    LDA ($04),Y                 ; C68D
    STA StageRecordByte2        ; C68F
    INY                         ; C691
    LDA ($04),Y                 ; C692
    STA StageRecordByte3        ; C694
    INY                         ; C696
    LDA ($04),Y                 ; C697
    STA StageChrBank0           ; C699
    INY                         ; C69B
    LDA ($04),Y                 ; C69C
    STA StageChrBank1           ; C69E
    INY                         ; C6A0
    LDA ($04),Y                 ; C6A1
    STA StageChrHiBits          ; C6A3
    INY                         ; C6A5
    LDA ($04),Y                 ; C6A6
    STA StageRecordByte7        ; C6A8
    INY                         ; C6AA
    LDA ($04),Y                 ; C6AB
    STA StageFirstScreen        ; C6AD
    INY                         ; C6AF
    LDA ($04),Y                 ; C6B0
    STA StageFirstScreen+1      ; C6B2
    INY                         ; C6B4
    LDA ($04),Y                 ; C6B5
    STA StagePalettePtr         ; C6B7
    INY                         ; C6B9
    LDA ($04),Y                 ; C6BA
    STA StagePalettePtr+1       ; C6BC
    LDA Reg2010_Shadow          ; C6BE
    AND #$6D                    ; C6C0
    ORA #$04                    ; C6C2
    ORA StageGfxBits            ; C6C4
    STA Reg2010_Shadow          ; C6C6
    STA VT_GFXCTRL1             ; C6C8
    LDA Reg2010_Shadow          ; C6CB
    AND #$10                    ; C6CD
    BEQ LC6E7                   ; C6CF
    LDA LaunchChrBase           ; C6D1
    CLC                         ; C6D3
    ADC #$02                    ; C6D4
    ASL A                       ; C6D6
    CLC                         ; C6D7
    ADC StageChrBank0           ; C6D8
    STA StageChrBank0           ; C6DA
    LDA LaunchChrBase           ; C6DC
    CLC                         ; C6DE
    ADC #$02                    ; C6DF
    ASL A                       ; C6E1
    CLC                         ; C6E2
    ADC StageChrBank1           ; C6E3
    STA StageChrBank1           ; C6E5
LC6E7:
    LDA Reg2010_Shadow          ; C6E7
    AND #$10                    ; C6E9
    BNE LC709                   ; C6EB
    LDA LaunchChrBase           ; C6ED
    CLC                         ; C6EF
    ADC #$02                    ; C6F0
    ASL A                       ; C6F2
    ASL A                       ; C6F3
    ASL A                       ; C6F4
    ASL A                       ; C6F5
    CLC                         ; C6F6
    ADC StageChrBank0           ; C6F7
    STA StageChrBank0           ; C6F9
    LDA LaunchChrBase           ; C6FB
    CLC                         ; C6FD
    ADC #$02                    ; C6FE
    ASL A                       ; C700
    ASL A                       ; C701
    ASL A                       ; C702
    ASL A                       ; C703
    CLC                         ; C704
    ADC StageChrBank1           ; C705
    STA StageChrBank1           ; C707
LC709:
    LDA StageChrBank0           ; C709
    STA ChrBank0000             ; C70B
    LDA StageChrBank1           ; C70D
    STA ChrBank0800             ; C70F
    JSR WriteChrBanks           ; C711
    LDA Reg2018_Shadow          ; C714
    AND #$F7                    ; C716
    ORA StageChrHiBits          ; C718
    STA Reg2018_Shadow          ; C71A
    STA VT_CHR_VA18             ; C71C
    JSR DrawStageNametables     ; C71F
    LDA StagePalettePtr         ; C722
    STA $04                     ; C724
    LDA StagePalettePtr+1       ; C726
    STA $05                     ; C728
    LDY #$00                    ; C72A
    LDX #$00                    ; C72C
LC72E:
    LDA ($04),Y                 ; C72E
    STA PaletteBuffer,X         ; C730
    INY                         ; C733
    LDA ($04),Y                 ; C734
    STA PaletteBytes+128,X      ; C736
    INY                         ; C739
    INX                         ; C73A
    CPX #$10                    ; C73B
    BNE LC72E                   ; C73D
    LDX #$00                    ; C73F
LC741:
    LDA ($04),Y                 ; C741
    STA PaletteBytes+32,X       ; C743
    INY                         ; C746
    LDA ($04),Y                 ; C747
    STA PaletteBytes+160,X      ; C749
    INY                         ; C74C
    INX                         ; C74D
    CPX #$10                    ; C74E
    BNE LC741                   ; C750
    LDX #$00                    ; C752
LC754:
    LDA ($04),Y                 ; C754
    STA PaletteBytes+64,X       ; C756
    INY                         ; C759
    LDA ($04),Y                 ; C75A
    STA PaletteBytes+192,X      ; C75C
    INY                         ; C75F
    INX                         ; C760
    CPX #$10                    ; C761
    BNE LC754                   ; C763
    LDX #$00                    ; C765
LC767:
    LDA ($04),Y                 ; C767
    STA PaletteBytes+96,X       ; C769
    INY                         ; C76C
    LDA ($04),Y                 ; C76D
    STA PaletteBytes+224,X      ; C76F
    INY                         ; C772
    INX                         ; C773
    CPX #$10                    ; C774
    BNE LC767                   ; C776
    LDA PaletteBuffer           ; C778
    STA PaletteBytes+8          ; C77B
    STA PaletteBytes+16         ; C77E
    STA PaletteBytes+24         ; C781
    LDA StageStartNametable     ; C784
    AND #$03                    ; C786
    STA $0F                     ; C788
    LDA PPUCTRL_Shadow          ; C78A
    AND #$FC                    ; C78C
    ORA $0F                     ; C78E
    STA PPUCTRL_Shadow          ; C790
    LDA StageStartScrollY       ; C792
    AND #$0F                    ; C794
    ASL A                       ; C796
    ASL A                       ; C797
    ASL A                       ; C798
    ASL A                       ; C799
    STA ScrollY                 ; C79A
    LDA StageStartScrollX       ; C79C
    AND #$0F                    ; C79E
    ASL A                       ; C7A0
    ASL A                       ; C7A1
    ASL A                       ; C7A2
    ASL A                       ; C7A3
    STA ScrollX                 ; C7A4
    LDA StageStartScrollY       ; C7A6
    AND #$10                    ; C7A8
    LSR A                       ; C7AA
    LSR A                       ; C7AB
    LSR A                       ; C7AC
    STA $0F                     ; C7AD
    LDA StageStartScrollX       ; C7AF
    AND #$10                    ; C7B1
    LSR A                       ; C7B3
    LSR A                       ; C7B4
    LSR A                       ; C7B5
    LSR A                       ; C7B6
    ORA $0F                     ; C7B7
    CLC                         ; C7B9
    ADC #$00                    ; C7BA
    AND #$03                    ; C7BC
    STA $0F                     ; C7BE
    LDA PPUCTRL_Shadow          ; C7C0
    AND #$FC                    ; C7C2
    ORA $0F                     ; C7C4
    STA PPUCTRL_Shadow          ; C7C6
    JSR WaitVBlankStart         ; C7C8
    JSR UploadPalette           ; C7CB
    LDA ScrollX                 ; C7CE
    STA PPUSCROLL               ; C7D0
    LDA ScrollY                 ; C7D3
    STA PPUSCROLL               ; C7D5
    LDA Reg2010_Shadow          ; C7D8
    STA VT_GFXCTRL1             ; C7DA
    LDA PPUCTRL_Shadow          ; C7DD
    STA PPUCTRL                 ; C7DF
    LDA PPUMASK_Shadow          ; C7E2
    STA PPUMASK                 ; C7E4
    RTS                         ; C7E7
DrawStageNametables:
    LDA StageLayout             ; C7E8
    AND #$03                    ; C7EA
    JSR JumpTableA              ; C7EC
    .word DrawNametablesLayout0 ; C7EF
; data region $13C7F1-$13C7F6 (unused): entries 1-3 of the DrawStageNametables jump table $C7EF (JumpTableA with StageLayout AND #3): StageLayout is byte 0 of the stage record (LoadStage $C681), StageNumber is always 0 (stores at $C522/$C568) and that record ($C403) has layout 0
    .word DrawNametablesLayout1 ; C7F1
    .word DrawNametablesLayout2 ; C7F3
    .word DrawNametablesLayout3 ; C7F5
DrawNametablesLayout0:
    LDA #$00                    ; C7F7
    STA ScreenOffset            ; C7F9
    LDA #$00                    ; C7FB
    STA $00                     ; C7FD
    LDA #$20                    ; C7FF
    STA $01                     ; C801
    JSR DrawNametable           ; C803
    RTS                         ; C806
DrawNametablesLayout1:
    LDA #$00                    ; C807
    STA ScreenOffset            ; C809
    LDA #$00                    ; C80B
    STA $00                     ; C80D
    LDA #$20                    ; C80F
    STA $01                     ; C811
    JSR DrawNametable           ; C813
    LDA #$01                    ; C816
    STA ScreenOffset            ; C818
    LDA #$00                    ; C81A
    STA $00                     ; C81C
    LDA #$2C                    ; C81E
    STA $01                     ; C820
    JSR DrawNametable           ; C822
    RTS                         ; C825
DrawNametablesLayout2:
    LDA #$00                    ; C826
    STA ScreenOffset            ; C828
    LDA #$00                    ; C82A
    STA $00                     ; C82C
    LDA #$20                    ; C82E
    STA $01                     ; C830
    JSR DrawNametable           ; C832
    LDA #$01                    ; C835
    STA ScreenOffset            ; C837
    LDA #$00                    ; C839
    STA $00                     ; C83B
    LDA #$2C                    ; C83D
    STA $01                     ; C83F
    JSR DrawNametable           ; C841
    RTS                         ; C844
DrawNametablesLayout3:
    LDA #$00                    ; C845
    STA ScreenOffset            ; C847
    LDA #$00                    ; C849
    STA $00                     ; C84B
    LDA #$20                    ; C84D
    STA $01                     ; C84F
    JSR DrawNametable           ; C851
    RTS                         ; C854
DrawNametable:
    LDA StageFirstScreen        ; C855
    CLC                         ; C857
    ADC ScreenOffset            ; C858
    STA $06                     ; C85A
    LDA StageFirstScreen+1      ; C85C
    ADC #$00                    ; C85E
    STA $07                     ; C860
    LSR $06                     ; C862
    ROR $07                     ; C864
    LSR $06                     ; C866
    ROR $07                     ; C868
    LSR $06                     ; C86A
    ROR $07                     ; C86C
    LDA #$01                    ; C86E
    CLC                         ; C870
    ADC $06                     ; C871
    STA $02                     ; C873
    LDA #$00                    ; C875
    CLC                         ; C877
    ADC $07                     ; C878
    STA $03                     ; C87A
    LDA $02                     ; C87C
    ASL A                       ; C87E
    STA Addr8000Bank            ; C87F
    JSR MapRom8000              ; C881
    LDA StageFirstScreen        ; C884
    CLC                         ; C886
    ADC ScreenOffset            ; C887
    AND #$07                    ; C889
    STA $07                     ; C88B
    LDA StageFirstScreen+1      ; C88D
    ADC #$00                    ; C88F
    STA $06                     ; C891
    ASL $07                     ; C893
    ASL $07                     ; C895
    LDA $07                     ; C897
    CLC                         ; C899
    ADC #$80                    ; C89A
    STA $05                     ; C89C
    LDA $06                     ; C89E
    STA $04                     ; C8A0
    LDA $01                     ; C8A2
    STA PPUADDR                 ; C8A4
    LDA $00                     ; C8A7
    STA PPUADDR                 ; C8A9
    LDA #$00                    ; C8AC
    STA $06                     ; C8AE
    LDA #$04                    ; C8B0
    STA $07                     ; C8B2
    LDY #$00                    ; C8B4
LC8B6:
    LDA ($04),Y                 ; C8B6
    STA PPUDATA                 ; C8B8
    LDA $04                     ; C8BB
    CLC                         ; C8BD
    ADC #$01                    ; C8BE
    STA $04                     ; C8C0
    LDA $05                     ; C8C2
    ADC #$00                    ; C8C4
    STA $05                     ; C8C6
    LDA $06                     ; C8C8
    SEC                         ; C8CA
    SBC #$01                    ; C8CB
    STA $06                     ; C8CD
    LDA $07                     ; C8CF
    SBC #$00                    ; C8D1
    STA $07                     ; C8D3
    LDA $06                     ; C8D5
    ORA $07                     ; C8D7
    BNE LC8B6                   ; C8D9
    LDA $04                     ; C8DB
    SEC                         ; C8DD
    SBC #$40                    ; C8DE
    STA $04                     ; C8E0
    LDA $05                     ; C8E2
    SBC #$00                    ; C8E4
    STA $05                     ; C8E6
    LDA $01                     ; C8E8
    AND #$04                    ; C8EA
    STA $00                     ; C8EC
    LDA $01                     ; C8EE
    AND #$08                    ; C8F0
    LSR A                       ; C8F2
    ORA $00                     ; C8F3
    ASL A                       ; C8F5
    ASL A                       ; C8F6
    ASL A                       ; C8F7
    ASL A                       ; C8F8
    TAX                         ; C8F9
    LDY #$00                    ; C8FA
LC8FC:
    LDA ($04),Y                 ; C8FC
    STA AttrTableCopy,X         ; C8FE
    INX                         ; C901
    INY                         ; C902
    CPY #$40                    ; C903
    BNE LC8FC                   ; C905
    RTS                         ; C907
QueueScreenBlockX2:
    TYA                         ; C908
    PHA                         ; C909
    TXA                         ; C90A
    PHA                         ; C90B
    LSR $05                     ; C90C
    ROR $04                     ; C90E
    LSR $03                     ; C910
    ROR $02                     ; C912
    LDA $05                     ; C914
    LSR A                       ; C916
    LSR A                       ; C917
    CLC                         ; C918
    ADC StageFirstScreen        ; C919
    LSR A                       ; C91B
    LSR A                       ; C91C
    LSR A                       ; C91D
    CLC                         ; C91E
    ADC #$01                    ; C91F
    ASL A                       ; C921
    STA Addr8000Bank            ; C922
    JSR MapRom8000              ; C924
    LDA $05                     ; C927
    AND #$03                    ; C929
    STA $01                     ; C92B
    LDA $05                     ; C92D
    LSR A                       ; C92F
    LSR A                       ; C930
    CLC                         ; C931
    ADC StageFirstScreen        ; C932
    AND #$07                    ; C934
    ASL A                       ; C936
    ASL A                       ; C937
    CLC                         ; C938
    ADC $01                     ; C939
    CLC                         ; C93B
    ADC #$80                    ; C93C
    STA $05                     ; C93E
    LDA $03                     ; C940
    CLC                         ; C942
    AND #$0F                    ; C943
    ADC #$20                    ; C945
    STA $03                     ; C947
    LDX #$00                    ; C949
LC94B:
    LDY #$00                    ; C94B
    TXA                         ; C94D
    PHA                         ; C94E
    LDX VramQueueWrite          ; C94F
    LDA $03                     ; C951
    STA VramQueue,X             ; C953
    INX                         ; C956
    LDA $02                     ; C957
    STA VramQueue,X             ; C959
    INX                         ; C95C
    LDA $06                     ; C95D
    SEC                         ; C95F
    SBC #$01                    ; C960
    ORA #$40                    ; C962
    STA VramQueue,X             ; C964
    INX                         ; C967
LC968:
    LDA ($04),Y                 ; C968
    STA VramQueue,X             ; C96A
    INX                         ; C96D
    INY                         ; C96E
    CPY $06                     ; C96F
    BNE LC968                   ; C971
    STX VramQueueWrite          ; C973
    PLA                         ; C975
    TAX                         ; C976
    LDA $04                     ; C977
    CLC                         ; C979
    ADC #$20                    ; C97A
    STA $04                     ; C97C
    LDA $05                     ; C97E
    ADC #$00                    ; C980
    STA $05                     ; C982
    LDA $02                     ; C984
    CLC                         ; C986
    ADC #$20                    ; C987
    STA $02                     ; C989
    LDA $03                     ; C98B
    ADC #$00                    ; C98D
    STA $03                     ; C98F
    INX                         ; C991
    CPX $07                     ; C992
    BNE LC94B                   ; C994
    PLA                         ; C996
    TAX                         ; C997
    PLA                         ; C998
    TAY                         ; C999
    RTS                         ; C99A
QueueScreenBlockX2_2:
    TYA                         ; C99B
    PHA                         ; C99C
    TXA                         ; C99D
    PHA                         ; C99E
    LSR $05                     ; C99F
    ROR $04                     ; C9A1
    LSR $03                     ; C9A3
    ROR $02                     ; C9A5
    LDA $05                     ; C9A7
    LSR A                       ; C9A9
    LSR A                       ; C9AA
    CLC                         ; C9AB
    ADC StageFirstScreen        ; C9AC
    LSR A                       ; C9AE
    LSR A                       ; C9AF
    LSR A                       ; C9B0
    CLC                         ; C9B1
    ADC #$01                    ; C9B2
    ASL A                       ; C9B4
    STA Addr8000Bank            ; C9B5
    JSR MapRom8000              ; C9B7
    LDX #$00                    ; C9BA
CopyScreenAttributeRow:
    LDY #$00                    ; C9BC
CopyScreenAttribute:
    TYA                         ; C9BE
    PHA                         ; C9BF
    STA ScreenOffset            ; C9C0
    CLC                         ; C9C2
    ADC $04                     ; C9C3
    STA $00                     ; C9C5
    LDA $05                     ; C9C7
    ADC #$00                    ; C9C9
    AND #$03                    ; C9CB
    STA $01                     ; C9CD
    LSR $01                     ; C9CF
    ROR $00                     ; C9D1
    LSR $01                     ; C9D3
    ROR $00                     ; C9D5
    LSR $01                     ; C9D7
    ROR $00                     ; C9D9
    LSR $01                     ; C9DB
    ROR $00                     ; C9DD
    LSR $01                     ; C9DF
    ROR $00                     ; C9E1
    LSR $01                     ; C9E3
    ROR $00                     ; C9E5
    LSR $01                     ; C9E7
    ROR $00                     ; C9E9
    ASL $00                     ; C9EB
    ASL $00                     ; C9ED
    ASL $00                     ; C9EF
    LDA $04                     ; C9F1
    CLC                         ; C9F3
    ADC ScreenOffset            ; C9F4
    AND #$1F                    ; C9F6
    LSR A                       ; C9F8
    LSR A                       ; C9F9
    CLC                         ; C9FA
    .byte $65,$00,$18,$69,$C0,$85,$00,$A9,$03,$85,$01,$A5,$05,$4A,$4A,$18
    .byte $65,$4E,$29,$07,$0A,$0A,$18,$65,$01,$18,$69,$80,$85,$01,$A0,$00
    .byte $B1,$00,$85,$0E,$A5,$04,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A
    .byte $85,$0F,$A5,$04,$18,$65,$17,$29,$02,$4A,$18,$65,$0F,$A8,$A5,$0E
    .byte $39
; data region $13CA3C-$13CA47 (unused): code: the AND $CB2D,Y operand, CPY #0 / BEQ / LSR / LSR / DEY / JMP $CA3E at $CA3C-$CA47 inside the library routine $C99B (QueueScreenBlockX2_2 with CopyScreenAttribute, copies screen attribute bits), which never runs and which nothing calls (no JSR/JMP operand, pointer or immediate pair for $C99B in banks 090-09F)
    .byte $2D,$CB,$C0,$00,$F0,$06,$4A,$4A,$88,$4C,$3E,$CA,$85,$0F,$68,$A8
    .byte $18,$65,$02,$85,$00,$A5,$03,$69,$00,$29,$03,$85,$01,$8A,$48,$98
    .byte $48
SetSpriteChrBanks:
    LSR $01                     ; CA5D
    ROR $00                     ; CA5F
    LSR $01                     ; CA61
    ROR $00                     ; CA63
    LSR $01                     ; CA65
    ROR $00                     ; CA67
    LSR $01                     ; CA69
    ROR $00                     ; CA6B
    LSR $01                     ; CA6D
    ROR $00                     ; CA6F
    LSR $01                     ; CA71
    ROR $00                     ; CA73
    LSR $01                     ; CA75
    ROR $00                     ; CA77
    ASL $00                     ; CA79
    ASL $00                     ; CA7B
    ASL $00                     ; CA7D
    LDA $02                     ; CA7F
    CLC                         ; CA81
    ADC ScreenOffset            ; CA82
    AND #$1F                    ; CA84
    LSR A                       ; CA86
    LSR A                       ; CA87
    CLC                         ; CA88
    ADC $00                     ; CA89
    STA $00                     ; CA8B
    LDA $03                     ; CA8D
    AND #$04                    ; CA8F
    ASL A                       ; CA91
    ASL A                       ; CA92
    ASL A                       ; CA93
    ASL A                       ; CA94
    CLC                         ; CA95
    ADC $00                     ; CA96
    TAX                         ; CA98
    LDA $03                     ; CA99
    AND #$FC                    ; CA9B
    CLC                         ; CA9D
    ADC #$03                    ; CA9E
    CLC                         ; CAA0
    ADC #$20                    ; CAA1
    STA $01                     ; CAA3
    LDA $00                     ; CAA5
    CLC                         ; CAA7
    ADC #$C0                    ; CAA8
    STA $00                     ; CAAA
    LDA $02                     ; CAAC
    CLC                         ; CAAE
    ADC ScreenOffset            ; CAAF
    AND #$40                    ; CAB1
    LSR A                       ; CAB3
    LSR A                       ; CAB4
    LSR A                       ; CAB5
    LSR A                       ; CAB6
    LSR A                       ; CAB7
    STA $0E                     ; CAB8
    LDA $02                     ; CABA
    CLC                         ; CABC
    ADC ScreenOffset            ; CABD
    AND #$02                    ; CABF
    LSR A                       ; CAC1
    CLC                         ; CAC2
    ADC $0E                     ; CAC3
    ASL A                       ; CAC5
    ASL A                       ; CAC6
    CLC                         ; CAC7
    ADC $0F                     ; CAC8
    TAY                         ; CACA
    LDA AttrTableCopy,X         ; CACB
    AND LCB41,Y                 ; CACE
    ORA LCB31,Y                 ; CAD1
    STA AttrTableCopy,X         ; CAD4
    LDA AttrTableCopy,X         ; CAD7
    STA $0E                     ; CADA
    LDX VramQueueWrite          ; CADC
    LDA $01                     ; CADE
    STA VramQueue,X             ; CAE0
    INX                         ; CAE3
    LDA $00                     ; CAE4
    STA VramQueue,X             ; CAE6
    INX                         ; CAE9
    LDA #$40                    ; CAEA
    STA VramQueue,X             ; CAEC
    INX                         ; CAEF
    LDA $0E                     ; CAF0
    STA VramQueue,X             ; CAF2
    INX                         ; CAF5
    STX VramQueueWrite          ; CAF6
    PLA                         ; CAF8
    TAY                         ; CAF9
    PLA                         ; CAFA
    TAX                         ; CAFB
    INY                         ; CAFC
    INY                         ; CAFD
    CPY $06                     ; CAFE
    BEQ LCB05                   ; CB00
    JMP CopyScreenAttribute     ; CB02
LCB05:
    LDA $04                     ; CB05
    CLC                         ; CB07
    ADC #$40                    ; CB08
    STA $04                     ; CB0A
    LDA $05                     ; CB0C
    ADC #$00                    ; CB0E
    STA $05                     ; CB10
    LDA $02                     ; CB12
    CLC                         ; CB14
    ADC #$40                    ; CB15
    STA $02                     ; CB17
    LDA $03                     ; CB19
    ADC #$00                    ; CB1B
    STA $03                     ; CB1D
    INX                         ; CB1F
    INX                         ; CB20
    CPX $07                     ; CB21
    BEQ LCB28                   ; CB23
    JMP CopyScreenAttributeRow  ; CB25
LCB28:
    PLA                         ; CB28
    TAX                         ; CB29
    PLA                         ; CB2A
    TAY                         ; CB2B
    RTS                         ; CB2C
; data region $13CB2D-$13CB2D (table): bank 09E $CB2D: entry 0 ($03) of the 4-byte attribute mask table $CB2D ($03,$0C,$30,$C0), read by AND $CB2D,Y at $CA3B in CopyScreenAttribute with Y = 0-3 (two position bits: (v AND $40) >> 5 plus (v AND $02) >> 1, added into $0F and moved to Y by the TAY just before), so entry 0 is read when both bits are clear; the routine did not run in the recordings (entries 1-3 are counted as a copy of the same library table read in other games): no recording touches it
    .byte $03,$0C,$30,$C0
LCB31:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LCB41:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LoadMap:
; map $5C: bank $81, size $6E/$6F, tables (the map scroller's LoadMap)
    LDA PPUCTRL_Shadow          ; CB51
    AND #$7F                    ; CB53
    STA PPUCTRL                 ; CB55
    JSR ClearPaletteBuffer      ; CB58
    JSR WaitVBlankStart         ; CB5B
    JSR UploadPalette           ; CB5E
    LDA Reg4106_Shadow          ; CB61
    STA VT_4106                 ; CB63
    LDA MapNumber               ; CB66
    ASL A                       ; CB68
    TAY                         ; CB69
    LDA LC48F,Y                 ; CB6A
    STA $04                     ; CB6D
    LDA LC48F+1,Y               ; CB6F
    STA $05                     ; CB72
    BCC LCB80                   ; CB74
    LDA LC58E+1,Y               ; CB76
    STA $04                     ; CB79
    LDA LC590,Y                 ; CB7B
    STA $05                     ; CB7E
LCB80:
    LDY #$00                    ; CB80
    LDA ($04),Y                 ; CB82
    STA MapBank                 ; CB84
    INY                         ; CB86
    LDA ($04),Y                 ; CB87
    STA MapGfxBits              ; CB89
    INY                         ; CB8B
    LDA ($04),Y                 ; CB8C
    STA $00                     ; CB8E
    INY                         ; CB90
    LDA ($04),Y                 ; CB91
    STA $01                     ; CB93
    LDA MapBank                 ; CB95
    STA Addr8000Bank            ; CB97
    JSR MapRom8000              ; CB99
    LDY #$00                    ; CB9C
    LDA ($00),Y                 ; CB9E
    STA MapHeight               ; CBA0
    INY                         ; CBA2
    LDA ($00),Y                 ; CBA3
    STA MapWidth                ; CBA5
    INY                         ; CBA7
    LDA ($00),Y                 ; CBA8
    STA MapBottomLimit          ; CBAA
    INY                         ; CBAC
    LDA ($00),Y                 ; CBAD
    STA MapBottomLimit+1        ; CBAF
    INY                         ; CBB1
    LDA ($00),Y                 ; CBB2
    STA MapRightLimit           ; CBB4
    INY                         ; CBB6
    LDA ($00),Y                 ; CBB7
    STA MapRightLimit+1         ; CBB9
    INY                         ; CBBB
    LDA ($00),Y                 ; CBBC
    STA MapChrBank0             ; CBBE
    INY                         ; CBC0
    LDA ($00),Y                 ; CBC1
    STA MapChrBank1             ; CBC3
    INY                         ; CBC5
    LDA ($00),Y                 ; CBC6
    STA MapChrHiBits            ; CBC8
    INY                         ; CBCA
    LDA ($00),Y                 ; CBCB
    STA MapHeaderByte           ; CBCD
    INY                         ; CBCF
    LDA ($00),Y                 ; CBD0
    STA MapScreenTable          ; CBD2
    INY                         ; CBD4
    LDA ($00),Y                 ; CBD5
    STA MapScreenTable+1        ; CBD7
    INY                         ; CBD9
    LDA ($00),Y                 ; CBDA
    STA MapMetatileTable        ; CBDC
    INY                         ; CBDE
    LDA ($00),Y                 ; CBDF
    STA MapMetatileTable+1      ; CBE1
    INY                         ; CBE3
    LDA ($00),Y                 ; CBE4
    STA MapPalettePtr           ; CBE6
    INY                         ; CBE8
    LDA ($00),Y                 ; CBE9
    STA MapPalettePtr+1         ; CBEB
    INY                         ; CBED
    LDA ($00),Y                 ; CBEE
    STA MapScreenInfoTable      ; CBF0
    INY                         ; CBF2
    LDA ($00),Y                 ; CBF3
    STA MapScreenInfoTable+1    ; CBF5
    INY                         ; CBF7
    LDA ($00),Y                 ; CBF8
    STA MapHeaderWord78         ; CBFA
    INY                         ; CBFC
    LDA ($00),Y                 ; CBFD
    STA MapHeaderWord78+1       ; CBFF
    INY                         ; CC01
    LDA ($00),Y                 ; CC02
    STA MapHeaderWord7C         ; CC04
    INY                         ; CC06
    LDA ($00),Y                 ; CC07
    STA MapHeaderWord7C+1       ; CC09
    LDA #$00                    ; CC0B
    STA ScrollY                 ; CC0D
    STA ScrollX                 ; CC0F
    STA CamTileRow              ; CC11
    STA CamTileCol              ; CC13
    LDA #$00                    ; CC15
    STA SpawnListPos            ; CC17
    STA Unused0C01              ; CC1A
    STA MapScrollRequest        ; CC1D
    LDA Reg2010_Shadow          ; CC1F
    AND #$6D                    ; CC21
    ORA #$04                    ; CC23
    ORA MapGfxBits              ; CC25
    STA Reg2010_Shadow          ; CC27
    STA VT_GFXCTRL1             ; CC29
    LDA Reg2010_Shadow          ; CC2C
    AND #$10                    ; CC2E
    BEQ LCC48                   ; CC30
    LDA LaunchChrBase           ; CC32
    CLC                         ; CC34
    ADC #$00                    ; CC35
    ASL A                       ; CC37
    CLC                         ; CC38
    ADC MapChrBank0             ; CC39
    STA MapChrBank0             ; CC3B
    LDA LaunchChrBase           ; CC3D
    CLC                         ; CC3F
    ADC #$00                    ; CC40
    ASL A                       ; CC42
    CLC                         ; CC43
    ADC MapChrBank1             ; CC44
    STA MapChrBank1             ; CC46
LCC48:
    LDA Reg2010_Shadow          ; CC48
    AND #$10                    ; CC4A
    BNE LCC6A                   ; CC4C
    LDA LaunchChrBase           ; CC4E
    CLC                         ; CC50
    ADC #$00                    ; CC51
    ASL A                       ; CC53
    ASL A                       ; CC54
    ASL A                       ; CC55
    ASL A                       ; CC56
    CLC                         ; CC57
    ADC MapChrBank0             ; CC58
    STA MapChrBank0             ; CC5A
    LDA LaunchChrBase           ; CC5C
    CLC                         ; CC5E
    ADC #$00                    ; CC5F
    ASL A                       ; CC61
    ASL A                       ; CC62
    ASL A                       ; CC63
    ASL A                       ; CC64
    CLC                         ; CC65
    ADC MapChrBank1             ; CC66
    STA MapChrBank1             ; CC68
LCC6A:
    LDA MapChrBank0             ; CC6A
    STA ChrBank0000             ; CC6C
    LDA MapChrBank1             ; CC6E
    STA ChrBank0800             ; CC70
    JSR WriteChrBanks           ; CC72
    LDA Reg2018_Shadow          ; CC75
    AND #$F7                    ; CC77
    ORA MapChrHiBits            ; CC79
    STA Reg2018_Shadow          ; CC7B
    STA VT_CHR_VA18             ; CC7D
    JSR DrawMapScreen           ; CC80
    LDA CamScreenRow            ; CC83
    STA MapScreenRow            ; CC85
    LDA CamScreenCol            ; CC87
    STA MapScreenCol            ; CC89
    LDA CamMetaRow              ; CC8B
    STA MapMetaRow              ; CC8D
    LDA CamMetaCol              ; CC8F
    STA MapMetaCol              ; CC91
    LDA CamTileRow              ; CC93
    STA MapTileRow              ; CC95
    LDA CamTileCol              ; CC97
    STA MapTileCol              ; CC99
    JSR GetMapScreenInfo        ; CC9B
    STA MapScrollFlags          ; CC9E
    LDA MapPalettePtr           ; CCA0
    STA $04                     ; CCA2
    LDA MapPalettePtr+1         ; CCA4
    STA $05                     ; CCA6
    LDY #$00                    ; CCA8
    LDX #$00                    ; CCAA
LCCAC:
    LDA ($04),Y                 ; CCAC
    STA PaletteBuffer,X         ; CCAE
    INY                         ; CCB1
    LDA ($04),Y                 ; CCB2
    STA PaletteBytes+128,X      ; CCB4
    INY                         ; CCB7
    INX                         ; CCB8
    CPX #$10                    ; CCB9
    BNE LCCAC                   ; CCBB
    LDX #$00                    ; CCBD
LCCBF:
    LDA ($04),Y                 ; CCBF
    STA PaletteBytes+32,X       ; CCC1
    INY                         ; CCC4
    LDA ($04),Y                 ; CCC5
    STA PaletteBytes+160,X      ; CCC7
    INY                         ; CCCA
    INX                         ; CCCB
    CPX #$10                    ; CCCC
    BNE LCCBF                   ; CCCE
    LDX #$00                    ; CCD0
LCCD2:
    LDA ($04),Y                 ; CCD2
    STA PaletteBytes+64,X       ; CCD4
    INY                         ; CCD7
    LDA ($04),Y                 ; CCD8
    STA PaletteBytes+192,X      ; CCDA
    INY                         ; CCDD
    INX                         ; CCDE
    CPX #$10                    ; CCDF
    BNE LCCD2                   ; CCE1
    LDX #$00                    ; CCE3
LCCE5:
    LDA ($04),Y                 ; CCE5
    STA PaletteBytes+96,X       ; CCE7
    INY                         ; CCEA
    LDA ($04),Y                 ; CCEB
    STA PaletteBytes+224,X      ; CCED
    INY                         ; CCF0
    INX                         ; CCF1
    CPX #$10                    ; CCF2
    BNE LCCE5                   ; CCF4
    LDA PaletteBuffer           ; CCF6
    STA PaletteBytes+8          ; CCF9
    STA PaletteBytes+16         ; CCFC
    STA PaletteBytes+24         ; CCFF
    JSR WaitVBlankStart         ; CD02
    JSR UploadPalette           ; CD05
    LDA ScrollX                 ; CD08
    STA PPUSCROLL               ; CD0A
    LDA ScrollY                 ; CD0D
    STA PPUSCROLL               ; CD0F
    LDA Reg2010_Shadow          ; CD12
    STA VT_GFXCTRL1             ; CD14
    LDA PPUCTRL_Shadow          ; CD17
    STA PPUCTRL                 ; CD19
    LDA PPUMASK_Shadow          ; CD1C
    STA PPUMASK                 ; CD1E
    RTS                         ; CD21
; data region $13CD22-$13CD22 (unused): bank 09E $CD22: opcode byte ($A5) of LDA $5E, the first instruction of the routine $CD22-$CD6A that nothing calls (LDA $5E, STA $60, LDA $62, STA $64, LDA $66, STA $68, LDA #$1E, PHA, ... BNE $CD30, RTS), the rest of which is noted at $CD23; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $CD22 and no branch targets it (the byte pair $22,$CD at file $1207E6 is in bank 090, graphics fetched by the PPU); its only flag in the recordings is the discarded read after the RTS at $CD21
    .byte $A5
; data region $13CD23-$13CD2F (unused): code: start of the routine $CD22 (from its second byte; $CD22 is the dummy read after the RTS at $CD21): copies the camera position $5E/$62/$66 to the draw position $60/$64/$68, pushes 30 and enters the row loop at $CD30 (JSR $CDB3/$E09B/$E21C per row, RTS before DrawMapScreen $CD6B); the loop is entered only from here and nothing calls $CD22 (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $5E,$85,$60,$A5,$62,$85,$64,$A5,$66,$85,$68,$A9,$1E
LCD30:
    PHA                         ; CD30
    LDA CamScreenCol            ; CD31
    STA MapScreenCol            ; CD33
    LDA CamMetaCol              ; CD35
    STA MapMetaCol              ; CD37
    LDA CamTileCol              ; CD39
    STA MapTileCol              ; CD3B
    JSR BuildMapRow             ; CD3D
    JSR WaitVBlankStart         ; CD40
    JSR NmiVramBurst            ; CD43
    INC MapTileRow              ; CD46
    LDA MapTileRow              ; CD48
    CMP #$1E                    ; CD4A
    BNE LCD50                   ; CD4C
    LDA #$00                    ; CD4E
LCD50:
    STA MapTileRow              ; CD50
    AND #$01                    ; CD52
    BNE LCD64                   ; CD54
    INC MapMetaRow              ; CD56
    LDA MapMetaRow              ; CD58
    CMP #$10                    ; CD5A
    BCC LCD64                   ; CD5C
    LDA #$00                    ; CD5E
    STA MapMetaRow              ; CD60
    INC MapScreenRow            ; CD62
LCD64:
    PLA                         ; CD64
    SEC                         ; CD65
    SBC #$01                    ; CD66
    BNE LCD30                   ; CD68
    RTS                         ; CD6A
DrawMapScreen:
    LDA CamScreenCol            ; CD6B
    STA MapScreenCol            ; CD6D
    LDA CamMetaCol              ; CD6F
    STA MapMetaCol              ; CD71
    LDA CamTileCol              ; CD73
    STA MapTileCol              ; CD75
    LDA #$20                    ; CD77
LCD79:
    PHA                         ; CD79
    LDA CamScreenRow            ; CD7A
    STA MapScreenRow            ; CD7C
    LDA CamMetaRow              ; CD7E
    STA MapMetaRow              ; CD80
    LDA CamTileRow              ; CD82
    STA MapTileRow              ; CD84
    JSR BuildMapColumn          ; CD86
    JSR WaitVBlankStart         ; CD89
    JSR NmiVramBurstColumn      ; CD8C
    JSR FlushVramQueue          ; CD8F
    INC MapTileCol              ; CD92
    LDA MapTileCol              ; CD94
    AND #$3F                    ; CD96
    STA MapTileCol              ; CD98
    AND #$01                    ; CD9A
    BNE LCDAC                   ; CD9C
    INC MapMetaCol              ; CD9E
    LDA MapMetaCol              ; CDA0
    CMP #$10                    ; CDA2
    BCC LCDAC                   ; CDA4
    LDA #$00                    ; CDA6
    STA MapMetaCol              ; CDA8
    INC MapScreenCol            ; CDAA
LCDAC:
    PLA                         ; CDAC
    SEC                         ; CDAD
    SBC #$01                    ; CDAE
    BNE LCD79                   ; CDB0
    RTS                         ; CDB2
BuildMapRow:
    JSR MapRowOffset            ; CDB3
    LDA #$10                    ; CDB6
    STA HitHalfWidth            ; CDB8
LCDBA:
    JSR MapScreenIndex          ; CDBA
    JSR MapMetatileOffset       ; CDBD
    JSR GetMapMetatile          ; CDC0
    LDA MapTileCol              ; CDC3
    AND #$1F                    ; CDC5
    TAX                         ; CDC7
    LDA ($04),Y                 ; CDC8
    STA MapRowStrip,X           ; CDCA
    INY                         ; CDCD
    INX                         ; CDCE
    LDA ($04),Y                 ; CDCF
    STA MapRowStrip,X           ; CDD1
    JSR SetMetatileAttribute    ; CDD4
    INC MapTileCol              ; CDD7
    INC MapTileCol              ; CDD9
    LDA MapTileCol              ; CDDB
    AND #$1F                    ; CDDD
    STA MapTileCol              ; CDDF
    AND #$01                    ; CDE1
    BNE LCDF3                   ; CDE3
    INC MapMetaCol              ; CDE5
    LDA MapMetaCol              ; CDE7
    CMP #$10                    ; CDE9
    BCC LCDF3                   ; CDEB
    LDA #$00                    ; CDED
    STA MapMetaCol              ; CDEF
    INC MapScreenCol            ; CDF1
LCDF3:
    DEC HitHalfWidth            ; CDF3
    BNE LCDBA                   ; CDF5
    LDA MapScrollRequest        ; CDF7
    ORA #$10                    ; CDF9
    STA MapScrollRequest        ; CDFB
    LDA MapTileRow              ; CDFD
    STA MapRowPpuAddr           ; CDFF
    LDA #$00                    ; CE01
    STA MapRowPpuAddr+1         ; CE03
    ASL MapRowPpuAddr           ; CE05
    ROL MapRowPpuAddr+1         ; CE07
    ASL MapRowPpuAddr           ; CE09
    ROL MapRowPpuAddr+1         ; CE0B
    ASL MapRowPpuAddr           ; CE0D
    ROL MapRowPpuAddr+1         ; CE0F
    ASL MapRowPpuAddr           ; CE11
    ROL MapRowPpuAddr+1         ; CE13
    ASL MapRowPpuAddr           ; CE15
    ROL MapRowPpuAddr+1         ; CE17
    LDA MapRowPpuAddr+1         ; CE19
    CLC                         ; CE1B
    ADC #$20                    ; CE1C
    STA MapRowPpuAddr+1         ; CE1E
    LDA #$23                    ; CE20
    STA $01                     ; CE22
    LDA MapTileCol              ; CE24
    LSR A                       ; CE26
    LSR A                       ; CE27
    CLC                         ; CE28
    ADC #$C0                    ; CE29
    STA $00                     ; CE2B
    LDA MapTileRow              ; CE2D
    AND #$1C                    ; CE2F
    ASL A                       ; CE31
    CLC                         ; CE32
    ADC $00                     ; CE33
    STA $00                     ; CE35
    LDA #$08                    ; CE37
    STA $0F                     ; CE39
    LDA $00                     ; CE3B
    AND #$3F                    ; CE3D
    TAY                         ; CE3F
    LDX VramQueueWrite          ; CE40
LCE42:
    LDA $01                     ; CE42
    STA VramQueue,X             ; CE44
    INX                         ; CE47
    LDA $00                     ; CE48
    STA VramQueue,X             ; CE4A
    INX                         ; CE4D
    LDA #$00                    ; CE4E
    STA VramQueue,X             ; CE50
    INX                         ; CE53
    LDA AttrTableCopy,Y         ; CE54
    STA VramQueue,X             ; CE57
    INX                         ; CE5A
    LDA $00                     ; CE5B
    CLC                         ; CE5D
    ADC #$01                    ; CE5E
    STA $00                     ; CE60
    TYA                         ; CE62
    CLC                         ; CE63
    ADC #$01                    ; CE64
    TAY                         ; CE66
    DEC $0F                     ; CE67
    BNE LCE42                   ; CE69
    STX VramQueueWrite          ; CE6B
    RTS                         ; CE6D
BuildMapColumn:
    JSR MapRowOffset            ; CE6E
    LDA #$0F                    ; CE71
    STA HitHalfWidth            ; CE73
LCE75:
    JSR MapScreenIndex          ; CE75
    JSR MapMetatileOffset       ; CE78
    JSR GetMapMetatile          ; CE7B
    LDA MapTileRow              ; CE7E
    AND #$1F                    ; CE80
    TAX                         ; CE82
    LDA ($04),Y                 ; CE83
    STA MapColumnStrip,X        ; CE85
    INY                         ; CE88
    INY                         ; CE89
    INX                         ; CE8A
    LDA ($04),Y                 ; CE8B
    STA MapColumnStrip,X        ; CE8D
    JSR SetMetatileAttribute_2  ; CE90
    INC MapTileRow              ; CE93
    INC MapTileRow              ; CE95
    LDA MapTileRow              ; CE97
    CMP #$1E                    ; CE99
    BNE LCE9F                   ; CE9B
    LDA #$00                    ; CE9D
LCE9F:
    STA MapTileRow              ; CE9F
    AND #$01                    ; CEA1
    BNE LCEB3                   ; CEA3
    INC MapMetaRow              ; CEA5
    LDA MapMetaRow              ; CEA7
    CMP #$10                    ; CEA9
    BCC LCEB3                   ; CEAB
    LDA #$00                    ; CEAD
    STA MapMetaRow              ; CEAF
    INC MapScreenRow            ; CEB1
LCEB3:
    DEC HitHalfWidth            ; CEB3
    BNE LCE75                   ; CEB5
    LDA MapScrollRequest        ; CEB7
    ORA #$20                    ; CEB9
    STA MapScrollRequest        ; CEBB
    LDA MapTileCol              ; CEBD
    STA MapColPpuAddr           ; CEBF
    LDA #$20                    ; CEC1
    STA MapColPpuAddr+1         ; CEC3
    LDA #$23                    ; CEC5
    STA $01                     ; CEC7
    LDA MapTileCol              ; CEC9
    LSR A                       ; CECB
    LSR A                       ; CECC
    CLC                         ; CECD
    ADC #$C0                    ; CECE
    STA $00                     ; CED0
    LDA #$08                    ; CED2
    STA $0F                     ; CED4
    LDA MapTileCol              ; CED6
    LSR A                       ; CED8
    LSR A                       ; CED9
    TAY                         ; CEDA
    LDX VramQueueWrite          ; CEDB
LCEDD:
    LDA $01                     ; CEDD
    STA VramQueue,X             ; CEDF
    INX                         ; CEE2
    LDA $00                     ; CEE3
    STA VramQueue,X             ; CEE5
    INX                         ; CEE8
    LDA #$00                    ; CEE9
    STA VramQueue,X             ; CEEB
    INX                         ; CEEE
    LDA AttrTableCopy,Y         ; CEEF
    STA VramQueue,X             ; CEF2
    INX                         ; CEF5
    LDA $00                     ; CEF6
    CLC                         ; CEF8
    ADC #$08                    ; CEF9
    STA $00                     ; CEFB
    TYA                         ; CEFD
    CLC                         ; CEFE
    ADC #$08                    ; CEFF
    TAY                         ; CF01
    DEC $0F                     ; CF02
    BNE LCEDD                   ; CF04
    STX VramQueueWrite          ; CF06
    RTS                         ; CF08
MapRowOffset:
    LDA MapScreenRow            ; CF09
    STA $00                     ; CF0B
    LDA MapWidth                ; CF0D
    ASL A                       ; CF0F
    STA $01                     ; CF10
    JSR Multiply8x8             ; CF12
    LDA MapScreenRow            ; CF15
    STA $03                     ; CF17
    RTS                         ; CF19
MapScreenIndex:
; screen index of the map position (falls into MapScreenIndexAddX)
    LDA $02                     ; CF1A
    STA ScreenOffset            ; CF1C
    LDA MapScreenRow            ; CF1E
    CMP $03                     ; CF20
    BEQ MapScreenIndexAddX      ; CF22
    BCC LCF34                   ; CF24
    LDA ScreenOffset            ; CF26
    CLC                         ; CF28
    ADC MapWidth                ; CF29
    CLC                         ; CF2B
    ADC MapWidth                ; CF2C
    STA ScreenOffset            ; CF2E
    JSR MapScreenIndexAddX      ; CF30
    RTS                         ; CF33
LCF34:
    LDA ScreenOffset            ; CF34
    SEC                         ; CF36
    SBC MapWidth                ; CF37
    SEC                         ; CF39
    SBC MapWidth                ; CF3A
    STA ScreenOffset            ; CF3C
    JSR MapScreenIndexAddX      ; CF3E
    RTS                         ; CF41
MapScreenIndexAddX:
    LDA MapScreenCol            ; CF42
    ASL A                       ; CF44
    CLC                         ; CF45
    ADC ScreenOffset            ; CF46
    STA ScreenOffset            ; CF48
    RTS                         ; CF4A
MapMetatileOffset:
    LDA MapMetaRow              ; CF4B
    ASL A                       ; CF4D
    ASL A                       ; CF4E
    ASL A                       ; CF4F
    ASL A                       ; CF50
    CLC                         ; CF51
    ADC MapMetaCol              ; CF52
    STA CurObjSlot              ; CF54
    RTS                         ; CF56
GetMapMetatile:
    LDA ScreenOffset            ; CF57
    TAY                         ; CF59
    LDA (MapScreenTable),Y      ; CF5A
    STA $04                     ; CF5C
    INY                         ; CF5E
    LDA (MapScreenTable),Y      ; CF5F
    STA $05                     ; CF61
    LDY CurObjSlot              ; CF63
    LDA ($04),Y                 ; CF65
    STA $04                     ; CF67
    STA $00                     ; CF69
    LDA #$00                    ; CF6B
    STA $05                     ; CF6D
    STA $01                     ; CF6F
    ASL $04                     ; CF71
    ROL $05                     ; CF73
    ASL $04                     ; CF75
    ROL $05                     ; CF77
    LDA $04                     ; CF79
    CLC                         ; CF7B
    ADC $00                     ; CF7C
    STA $04                     ; CF7E
    LDA $05                     ; CF80
    ADC $01                     ; CF82
    STA $05                     ; CF84
    LDA $04                     ; CF86
    CLC                         ; CF88
    ADC MapMetatileTable        ; CF89
    STA $04                     ; CF8B
    LDA $05                     ; CF8D
    ADC MapMetatileTable+1      ; CF8F
    STA $05                     ; CF91
    LDA MapTileRow              ; CF93
    AND #$01                    ; CF95
    ASL A                       ; CF97
    TAY                         ; CF98
    LDA MapTileCol              ; CF99
    AND #$01                    ; CF9B
    BEQ LCFA0                   ; CF9D
    INY                         ; CF9F
LCFA0:
    RTS                         ; CFA0
; data region $13CFA1-$13CFA1 (unused): bank 09E $CFA1: opcode byte ($A5) of LDA $17, the first instruction of the routine $CFA1-$D014 that nothing calls (LDA $17, TAY, LDA ($78),Y, STA $04, INY, LDA ($78),Y, STA $05, LDY $16, ... STA ($04),Y, RTS), the rest of which is noted at $CFA2; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $CFA1 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $CFA0
    .byte $A5
; data region $13CFA2-$13CFAE (unused): code: start of the map tile routine $CFA1 ($CFA1-$D014: metatile from the screen table ($78) at row/column $16/$17, two tile bytes stored side by side at $7C00 + offset), the same bytes as $CDEC in Quick Shot; nothing calls it (no JSR/JMP operand, pointer or immediate pair for $CFA1 in banks 090-09F)
    .byte $17,$A8,$B1,$78,$85,$04,$C8,$B1,$78,$85,$05,$A4,$16,$B1,$04,$85
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $65,$7C,$85,$04,$A5,$05,$65,$7D,$85,$05,$A5
; data region $13CFCD-$13CFDC (unused): code: middle of the uncalled map tile routine $CFA1 (see $CFA2)
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
; data region $13CFDD-$13CFDD (unused): bank 09E $CFDD: opcode byte ($B1) of LDA ($04),Y at $CFDD inside the map tile routine $CFA1-$D014 that nothing calls (the bytes on both sides are noted at $CFCD and $CFDE; the non-reference check for $CFA1 is in the line for $CFA1); it is reached only in line from the INY at $CFDC, no branch in the routine targets it, and it is no routine entry: no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $CFDD and no branch targets it; its only flag in the recordings is the discarded read of the page-crossing branch at $CF04
    .byte $B1
; data region $13CFDE-$13D022 (unused): code: end of the uncalled map tile routine $CFA1 (RTS at $D014) and start of its twin $D015 (the same bytes as $CE60 in Quick Shot), which nothing calls either (no JSR/JMP operand, pointer or immediate pair for $D015 in banks 090-09F)
    .byte $04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00,$91
    .byte $04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$78,$85,$04,$C8,$B1
    .byte $78,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04,$26
    .byte $05,$06,$04,$26,$05,$A5,$04,$18,$65,$7C,$85,$04,$A5,$05,$65,$7D
    .byte $85,$05,$A5
; data region $13D041-$13D089 (unused): code: rest of the uncalled map tile routine $D015, to its RTS at $D089
    .byte $68,$29,$01,$0A,$A8,$A5,$69,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$68,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$69,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $87 = $80: UpdateScreenScrollFlags, scroll limits, ApplyMapScroll, the edge drawers, MoveMapCamera, then adds the speeds $7E/$7F to the camera $8C-$8F
    LDA MapScrollRequest        ; D08A
    CMP #$00                    ; D08C
    BEQ LD0EC                   ; D08E
    CMP #$FF                    ; D090
    BEQ LD0EC                   ; D092
    CMP #$80                    ; D094
    BNE LD0EC                   ; D096
    LDA MapBank                 ; D098
    STA Addr8000Bank            ; D09A
    JSR MapRom8000              ; D09C
    JSR UpdateScreenScrollFlags ; D09F
    JSR LimitMapScrollX         ; D0A2
    JSR LimitMapScrollX_2       ; D0A5
    JSR ApplyMapScroll          ; D0A8
    JSR DrawMapEdgeRight        ; D0AB
    JSR DrawMapEdgeLeft         ; D0AE
    JSR DrawMapEdgeBottom       ; D0B1
    JSR DrawMapEdgeTop          ; D0B4
    JSR MoveMapCamera           ; D0B7
    LDA #$00                    ; D0BA
    STA $01                     ; D0BC
    LDA MapSpeedY               ; D0BE
    BPL LD0C6                   ; D0C0
    LDA #$FF                    ; D0C2
    STA $01                     ; D0C4
LD0C6:
    LDA CameraY                 ; D0C6
    CLC                         ; D0C8
    ADC MapSpeedY               ; D0C9
    STA CameraY                 ; D0CB
    LDA CameraY+1               ; D0CD
    ADC $01                     ; D0CF
    STA CameraY+1               ; D0D1
    LDA #$00                    ; D0D3
    STA $01                     ; D0D5
    LDA MapSpeedX               ; D0D7
    BPL LD0DF                   ; D0D9
    LDA #$FF                    ; D0DB
    STA $01                     ; D0DD
LD0DF:
    LDA CameraX                 ; D0DF
    CLC                         ; D0E1
    ADC MapSpeedX               ; D0E2
    STA CameraX                 ; D0E4
    LDA CameraX+1               ; D0E6
    ADC $01                     ; D0E8
    STA CameraX+1               ; D0EA
LD0EC:
    RTS                         ; D0EC
ApplyMapScroll:
    LDA MapScrollFlags          ; D0ED
    AND #$01                    ; D0EF
    BEQ LD10D                   ; D0F1
    LDA MapSpeedX               ; D0F3
    CMP #$80                    ; D0F5
    BCS LD10D                   ; D0F7
    LDA ScrollX                 ; D0F9
    CLC                         ; D0FB
    ADC MapSpeedX               ; D0FC
    STA ScrollX                 ; D0FE
    LSR A                       ; D100
    LSR A                       ; D101
    LSR A                       ; D102
    CMP CamTileCol              ; D103
    BEQ LD10D                   ; D105
    LDA MapScrollRequest        ; D107
    ORA #$01                    ; D109
    STA MapScrollRequest        ; D10B
LD10D:
    LDA MapScrollFlags          ; D10D
    AND #$02                    ; D10F
    BEQ LD12D                   ; D111
    LDA MapSpeedX               ; D113
    CMP #$80                    ; D115
    BCC LD12D                   ; D117
    LDA ScrollX                 ; D119
    CLC                         ; D11B
    ADC MapSpeedX               ; D11C
    STA ScrollX                 ; D11E
    LSR A                       ; D120
    LSR A                       ; D121
    LSR A                       ; D122
    CMP CamTileCol              ; D123
    BEQ LD12D                   ; D125
    LDA MapScrollRequest        ; D127
    ORA #$02                    ; D129
    STA MapScrollRequest        ; D12B
LD12D:
    LDA MapScrollFlags          ; D12D
    AND #$04                    ; D12F
    BEQ LD153                   ; D131
    LDA MapSpeedY               ; D133
    CMP #$80                    ; D135
    BCS LD153                   ; D137
    LDA ScrollY                 ; D139
    CLC                         ; D13B
    ADC MapSpeedY               ; D13C
    CMP #$F0                    ; D13E
    BCC LD144                   ; D140
    LDA #$00                    ; D142
LD144:
    STA ScrollY                 ; D144
    LSR A                       ; D146
    LSR A                       ; D147
    LSR A                       ; D148
    CMP CamTileRow              ; D149
    BEQ LD153                   ; D14B
    LDA MapScrollRequest        ; D14D
    ORA #$04                    ; D14F
    STA MapScrollRequest        ; D151
LD153:
    LDA MapScrollFlags          ; D153
    AND #$08                    ; D155
    BEQ LD178                   ; D157
    LDA MapSpeedY               ; D159
    CMP #$80                    ; D15B
    BCC LD178                   ; D15D
    LDA ScrollY                 ; D15F
    CLC                         ; D161
    ADC MapSpeedY               ; D162
    BCS LD169                   ; D164
    SEC                         ; D166
    SBC #$10                    ; D167
LD169:
    STA ScrollY                 ; D169
    LSR A                       ; D16B
    LSR A                       ; D16C
    LSR A                       ; D16D
    CMP CamTileRow              ; D16E
    BEQ LD178                   ; D170
    LDA MapScrollRequest        ; D172
    ORA #$08                    ; D174
    STA MapScrollRequest        ; D176
LD178:
    RTS                         ; D178
MoveMapCamera:
; steps the camera for each request bit in $87 (bit 2: $66, $62, screen $5E)
    LDA MapScrollRequest        ; D179
    AND #$01                    ; D17B
    BEQ LD1AA                   ; D17D
    INC CamTileCol              ; D17F
    LDA CamTileCol              ; D181
    AND #$1F                    ; D183
    STA CamTileCol              ; D185
    AND #$01                    ; D187
    BNE LD1AA                   ; D189
    INC CamMetaCol              ; D18B
    LDA CamMetaCol              ; D18D
    CMP #$10                    ; D18F
    BCC LD1AA                   ; D191
    LDA #$00                    ; D193
    STA CamMetaCol              ; D195
    INC CamScreenCol            ; D197
    LDA MapWrapFlags            ; D199
    AND #$40                    ; D19C
    BEQ LD1AA                   ; D19E
    LDA CamScreenCol            ; D1A0
    CMP MapWidth                ; D1A2
    BNE LD1AA                   ; D1A4
    LDA #$00                    ; D1A6
    STA CamScreenCol            ; D1A8
LD1AA:
    LDA MapScrollRequest        ; D1AA
    AND #$02                    ; D1AC
    BEQ LD1DE                   ; D1AE
    DEC CamTileCol              ; D1B0
    LDA CamTileCol              ; D1B2
    AND #$1F                    ; D1B4
    STA CamTileCol              ; D1B6
    AND #$01                    ; D1B8
    BEQ LD1DE                   ; D1BA
    DEC CamMetaCol              ; D1BC
    LDA CamMetaCol              ; D1BE
    CMP #$FF                    ; D1C0
    BCC LD1DE                   ; D1C2
    LDA #$0F                    ; D1C4
    STA CamMetaCol              ; D1C6
    DEC CamScreenCol            ; D1C8
    LDA MapWrapFlags            ; D1CA
    AND #$40                    ; D1CD
    BEQ LD1DE                   ; D1CF
    LDA CamScreenCol            ; D1D1
    CMP #$FF                    ; D1D3
    BNE LD1DE                   ; D1D5
    LDA MapWidth                ; D1D7
    SEC                         ; D1D9
    SBC #$01                    ; D1DA
    STA CamScreenCol            ; D1DC
LD1DE:
    LDA MapScrollRequest        ; D1DE
    AND #$04                    ; D1E0
    BEQ LD213                   ; D1E2
    INC CamTileRow              ; D1E4
    LDA CamTileRow              ; D1E6
    CMP #$1E                    ; D1E8
    BNE LD1EE                   ; D1EA
    LDA #$00                    ; D1EC
LD1EE:
    STA CamTileRow              ; D1EE
    AND #$01                    ; D1F0
    BNE LD213                   ; D1F2
    INC CamMetaRow              ; D1F4
    LDA CamMetaRow              ; D1F6
    CMP #$10                    ; D1F8
    BCC LD213                   ; D1FA
    LDA #$00                    ; D1FC
    STA CamMetaRow              ; D1FE
    INC CamScreenRow            ; D200
    LDA MapWrapFlags            ; D202
    AND #$80                    ; D205
    BEQ LD213                   ; D207
    LDA CamScreenRow            ; D209
    CMP MapHeight               ; D20B
    BNE LD213                   ; D20D
    LDA #$00                    ; D20F
    STA CamScreenRow            ; D211
LD213:
    LDA MapScrollRequest        ; D213
    AND #$08                    ; D215
    BEQ LD24B                   ; D217
    DEC CamTileRow              ; D219
    LDA CamTileRow              ; D21B
    CMP #$FF                    ; D21D
    BNE LD223                   ; D21F
    LDA #$1D                    ; D221
LD223:
    STA CamTileRow              ; D223
    AND #$01                    ; D225
    BEQ LD24B                   ; D227
    DEC CamMetaRow              ; D229
    LDA CamMetaRow              ; D22B
    CMP #$FF                    ; D22D
    BCC LD24B                   ; D22F
    LDA #$0F                    ; D231
    STA CamMetaRow              ; D233
    DEC CamScreenRow            ; D235
    LDA MapWrapFlags            ; D237
    AND #$80                    ; D23A
    BEQ LD24B                   ; D23C
    LDA CamScreenRow            ; D23E
    CMP #$FF                    ; D240
    BNE LD24B                   ; D242
    LDA MapHeight               ; D244
    SEC                         ; D246
    SBC #$01                    ; D247
    STA CamScreenRow            ; D249
LD24B:
    RTS                         ; D24B
DrawMapEdgeRight:
; request bit 0 of $87
    LDA MapScrollRequest        ; D24C
    AND #$01                    ; D24E
    BEQ LD28A                   ; D250
    LDA CamScreenRow            ; D252
    STA MapScreenRow            ; D254
    LDA CamScreenCol            ; D256
    STA MapScreenCol            ; D258
    LDA CamMetaRow              ; D25A
    STA MapMetaRow              ; D25C
    LDA CamMetaCol              ; D25E
    CLC                         ; D260
    ADC #$10                    ; D261
    CMP #$10                    ; D263
    BCC LD278                   ; D265
    INC MapScreenCol            ; D267
    PHA                         ; D269
    LDA MapScreenCol            ; D26A
    CMP MapWidth                ; D26C
    BNE LD274                   ; D26E
    LDA #$00                    ; D270
    STA MapScreenCol            ; D272
LD274:
    PLA                         ; D274
    SEC                         ; D275
    SBC #$10                    ; D276
LD278:
    STA MapMetaCol              ; D278
    LDA CamTileRow              ; D27A
    STA MapTileRow              ; D27C
    LDA CamTileCol              ; D27E
    CLC                         ; D280
    ADC #$20                    ; D281
    AND #$1F                    ; D283
    STA MapTileCol              ; D285
    JSR BuildMapColumn          ; D287
LD28A:
    RTS                         ; D28A
DrawMapEdgeLeft:
; request bit 1 of $87
    LDA MapScrollRequest        ; D28B
    AND #$02                    ; D28D
    BEQ LD2AC                   ; D28F
    LDA CamScreenRow            ; D291
    STA MapScreenRow            ; D293
    LDA CamScreenCol            ; D295
    STA MapScreenCol            ; D297
    LDA CamMetaRow              ; D299
    STA MapMetaRow              ; D29B
    LDA CamMetaCol              ; D29D
    STA MapMetaCol              ; D29F
    LDA CamTileRow              ; D2A1
    STA MapTileRow              ; D2A3
    LDA CamTileCol              ; D2A5
    STA MapTileCol              ; D2A7
    JSR BuildMapColumn          ; D2A9
LD2AC:
    RTS                         ; D2AC
DrawMapEdgeBottom:
    LDA MapScrollRequest        ; D2AD
    AND #$04                    ; D2AF
    BEQ LD2F0                   ; D2B1
    LDA CamScreenRow            ; D2B3
    STA MapScreenRow            ; D2B5
    LDA CamScreenCol            ; D2B7
    STA MapScreenCol            ; D2B9
    LDA CamMetaRow              ; D2BB
    CLC                         ; D2BD
    ADC #$0F                    ; D2BE
    CMP #$10                    ; D2C0
    BCC LD2D5                   ; D2C2
    INC MapScreenRow            ; D2C4
    PHA                         ; D2C6
    LDA MapScreenRow            ; D2C7
    CMP MapHeight               ; D2C9
    BNE LD2D1                   ; D2CB
    LDA #$00                    ; D2CD
    STA MapScreenRow            ; D2CF
LD2D1:
    PLA                         ; D2D1
    SEC                         ; D2D2
    SBC #$10                    ; D2D3
LD2D5:
    STA MapMetaRow              ; D2D5
    LDA CamMetaCol              ; D2D7
    STA MapMetaCol              ; D2D9
    LDA CamTileRow              ; D2DB
    CLC                         ; D2DD
    ADC #$1E                    ; D2DE
    CMP #$1E                    ; D2E0
    BCC LD2E7                   ; D2E2
    SEC                         ; D2E4
    SBC #$1E                    ; D2E5
LD2E7:
    STA MapTileRow              ; D2E7
    LDA CamTileCol              ; D2E9
    STA MapTileCol              ; D2EB
    JSR BuildMapRow             ; D2ED
LD2F0:
    RTS                         ; D2F0
DrawMapEdgeTop:
; request bit 3 of $87
    LDA MapScrollRequest        ; D2F1
    AND #$08                    ; D2F3
    BEQ LD312                   ; D2F5
    LDA CamScreenRow            ; D2F7
    STA MapScreenRow            ; D2F9
    LDA CamScreenCol            ; D2FB
    STA MapScreenCol            ; D2FD
    LDA CamMetaRow              ; D2FF
    STA MapMetaRow              ; D301
    LDA CamMetaCol              ; D303
    STA MapMetaCol              ; D305
    LDA CamTileRow              ; D307
    STA MapTileRow              ; D309
    LDA CamTileCol              ; D30B
    STA MapTileCol              ; D30D
    JSR BuildMapRow             ; D30F
LD312:
    RTS                         ; D312
LimitMapScrollX:
; with CheckMapRightEdge, stops the X scroll speed $7F at the map's edge (same code as in Pool Pro)
    LDA MapWrapFlags            ; D313
    AND #$40                    ; D316
    BNE LD357                   ; D318
    LDA MapSpeedX               ; D31A
    CMP #$80                    ; D31C
    BCS LD339                   ; D31E
    LDA #$10                    ; D320
    STA $0F                     ; D322
    JSR CheckMapRightEdge       ; D324
    BCC LD339                   ; D327
    LDA ScrollX                 ; D329
    AND #$0F                    ; D32B
    BEQ LD335                   ; D32D
    LDA MapScrollFlags          ; D32F
    AND #$01                    ; D331
    BNE LD339                   ; D333
LD335:
    LDA #$00                    ; D335
    STA MapSpeedX               ; D337
LD339:
    LDA MapSpeedX               ; D339
    CMP #$80                    ; D33B
    BCC LD357                   ; D33D
    LDA CamScreenCol            ; D33F
    BNE LD357                   ; D341
    LDA CamMetaCol              ; D343
    BNE LD357                   ; D345
    LDA ScrollX                 ; D347
    AND #$0F                    ; D349
    BEQ LD353                   ; D34B
    LDA MapScrollFlags          ; D34D
    AND #$02                    ; D34F
    BNE LD357                   ; D351
LD353:
    LDA #$00                    ; D353
    STA MapSpeedX               ; D355
LD357:
    LDA MapWrapFlags            ; D357
    AND #$80                    ; D35A
    BNE LD39B                   ; D35C
    LDA MapSpeedY               ; D35E
    CMP #$80                    ; D360
    BCS LD37D                   ; D362
    LDA #$0F                    ; D364
    STA $0F                     ; D366
    JSR CheckMapBottomEdge      ; D368
    BCC LD37D                   ; D36B
    LDA ScrollY                 ; D36D
    AND #$0F                    ; D36F
    BEQ LD379                   ; D371
    LDA MapScrollFlags          ; D373
    AND #$04                    ; D375
    BNE LD37D                   ; D377
LD379:
    LDA #$00                    ; D379
    STA MapSpeedY               ; D37B
LD37D:
    LDA MapSpeedY               ; D37D
    CMP #$80                    ; D37F
    BCC LD39B                   ; D381
    LDA CamScreenRow            ; D383
    BNE LD39B                   ; D385
    LDA CamMetaRow              ; D387
    BNE LD39B                   ; D389
    LDA ScrollY                 ; D38B
    AND #$0F                    ; D38D
    BEQ LD397                   ; D38F
    LDA MapScrollFlags          ; D391
    AND #$08                    ; D393
    BNE LD39B                   ; D395
LD397:
    LDA #$00                    ; D397
    STA MapSpeedY               ; D399
LD39B:
    RTS                         ; D39B
GetMapScreenInfo:
    LDA MapScreenRow            ; D39C
    STA $00                     ; D39E
    LDA MapWidth                ; D3A0
    STA $01                     ; D3A2
    JSR Multiply8x8             ; D3A4
    LDA $02                     ; D3A7
    CLC                         ; D3A9
    ADC MapScreenCol            ; D3AA
    TAY                         ; D3AC
    LDA (MapScreenInfoTable),Y  ; D3AD
    RTS                         ; D3AF
LimitMapScrollX_2:
; the second copy of the scroll limit code (as in Pool Pro)
    LDA MapWrapFlags            ; D3B0
    AND #$40                    ; D3B3
    BNE LD426                   ; D3B5
    LDA MapSpeedX               ; D3B7
    CMP #$80                    ; D3B9
    BCS LD3F0                   ; D3BB
    LDA MapTileCol              ; D3BD
    AND #$01                    ; D3BF
    BEQ LD3F0                   ; D3C1
    LDA ScrollX                 ; D3C3
    CLC                         ; D3C5
    ADC MapSpeedX               ; D3C6
    LSR A                       ; D3C8
    LSR A                       ; D3C9
    LSR A                       ; D3CA
    CMP MapTileCol              ; D3CB
    BEQ LD3F0                   ; D3CD
    LDA #$11                    ; D3CF
    STA $0F                     ; D3D1
    JSR CheckMapRightEdge       ; D3D3
    BCS LD3E7                   ; D3D6
    LDA MapMetaCol              ; D3D8
    CMP #$0F                    ; D3DA
    BCC LD3F0                   ; D3DC
    INC MapScreenCol            ; D3DE
    JSR GetMapScreenInfo        ; D3E0
    AND #$01                    ; D3E3
    BNE LD3F0                   ; D3E5
LD3E7:
    LDA #$08                    ; D3E7
    SEC                         ; D3E9
    SBC ScrollX                 ; D3EA
    AND #$07                    ; D3EC
    STA MapSpeedX               ; D3EE
LD3F0:
    LDA MapSpeedX               ; D3F0
    CMP #$80                    ; D3F2
    BCC LD426                   ; D3F4
    LDA MapTileCol              ; D3F6
    AND #$01                    ; D3F8
    BNE LD426                   ; D3FA
    LDA ScrollX                 ; D3FC
    CLC                         ; D3FE
    ADC MapSpeedX               ; D3FF
    LSR A                       ; D401
    LSR A                       ; D402
    LSR A                       ; D403
    CMP MapTileCol              ; D404
    BEQ LD426                   ; D406
    LDA MapScreenCol            ; D408
    ORA MapMetaCol              ; D40A
    BEQ LD41B                   ; D40C
    LDA MapMetaCol              ; D40E
    BNE LD426                   ; D410
    DEC MapScreenCol            ; D412
    JSR GetMapScreenInfo        ; D414
    AND #$02                    ; D417
    BNE LD426                   ; D419
LD41B:
    LDA ScrollX                 ; D41B
    AND #$07                    ; D41D
    EOR #$FF                    ; D41F
    CLC                         ; D421
    ADC #$01                    ; D422
    STA MapSpeedX               ; D424
LD426:
    LDA MapWrapFlags            ; D426
    AND #$80                    ; D429
    BNE LD49C                   ; D42B
    LDA MapSpeedY               ; D42D
    CMP #$80                    ; D42F
    BCS LD466                   ; D431
    LDA MapTileRow              ; D433
    AND #$01                    ; D435
    BEQ LD466                   ; D437
    LDA ScrollY                 ; D439
    CLC                         ; D43B
    ADC MapSpeedY               ; D43C
    LSR A                       ; D43E
    LSR A                       ; D43F
    LSR A                       ; D440
    CMP MapTileRow              ; D441
    BEQ LD466                   ; D443
    LDA #$10                    ; D445
    STA $0F                     ; D447
    JSR CheckMapBottomEdge      ; D449
    BCS LD45D                   ; D44C
    LDA MapMetaRow              ; D44E
    CMP #$0E                    ; D450
    BCC LD466                   ; D452
    INC MapScreenRow            ; D454
    JSR GetMapScreenInfo        ; D456
    AND #$04                    ; D459
    BNE LD466                   ; D45B
LD45D:
    LDA #$08                    ; D45D
    SEC                         ; D45F
    SBC ScrollY                 ; D460
    AND #$07                    ; D462
    STA MapSpeedY               ; D464
LD466:
    LDA MapSpeedY               ; D466
    CMP #$80                    ; D468
    BCC LD49C                   ; D46A
    LDA MapTileRow              ; D46C
    AND #$01                    ; D46E
    BNE LD49C                   ; D470
    LDA ScrollY                 ; D472
    CLC                         ; D474
    ADC MapSpeedY               ; D475
    LSR A                       ; D477
    LSR A                       ; D478
    LSR A                       ; D479
    CMP MapTileRow              ; D47A
    BEQ LD49C                   ; D47C
    LDA MapScreenRow            ; D47E
    ORA MapMetaRow              ; D480
    BEQ LD491                   ; D482
    LDA MapMetaRow              ; D484
    BNE LD49C                   ; D486
    DEC MapScreenRow            ; D488
    JSR GetMapScreenInfo        ; D48A
    AND #$08                    ; D48D
    BNE LD49C                   ; D48F
LD491:
    LDA ScrollY                 ; D491
    AND #$07                    ; D493
    EOR #$FF                    ; D495
    CLC                         ; D497
    ADC #$01                    ; D498
    STA MapSpeedY               ; D49A
LD49C:
    RTS                         ; D49C
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; D49D
    STA MapScreenRow            ; D49F
    LDA CamScreenCol            ; D4A1
    STA MapScreenCol            ; D4A3
    LDA CamMetaRow              ; D4A5
    STA MapMetaRow              ; D4A7
    LDA CamMetaCol              ; D4A9
    STA MapMetaCol              ; D4AB
    LDA CamTileRow              ; D4AD
    STA MapTileRow              ; D4AF
    LDA CamTileCol              ; D4B1
    STA MapTileCol              ; D4B3
    LDA MapScrollFlags          ; D4B5
    AND #$50                    ; D4B7
    BNE LD4F9                   ; D4B9
    LDA MapMetaRow              ; D4BB
    BNE LD4DA                   ; D4BD
    LDA MapTileRow              ; D4BF
    AND #$01                    ; D4C1
    BNE LD4DA                   ; D4C3
    LDA ScrollY                 ; D4C5
    AND #$07                    ; D4C7
    BNE LD4DA                   ; D4C9
    LDA MapScrollFlags          ; D4CB
    AND #$03                    ; D4CD
    STA MapScrollFlags          ; D4CF
    JSR GetMapScreenInfo        ; D4D1
    AND #$0C                    ; D4D4
    ORA MapScrollFlags          ; D4D6
    STA MapScrollFlags          ; D4D8
LD4DA:
    LDA MapMetaCol              ; D4DA
    BNE LD4F9                   ; D4DC
    LDA MapTileCol              ; D4DE
    AND #$01                    ; D4E0
    BNE LD4F9                   ; D4E2
    LDA ScrollX                 ; D4E4
    AND #$07                    ; D4E6
    BNE LD4F9                   ; D4E8
    LDA MapScrollFlags          ; D4EA
    AND #$0C                    ; D4EC
    STA MapScrollFlags          ; D4EE
    JSR GetMapScreenInfo        ; D4F0
    AND #$03                    ; D4F3
    ORA MapScrollFlags          ; D4F5
    STA MapScrollFlags          ; D4F7
LD4F9:
    RTS                         ; D4F9
CheckMapRightEdge:
    LDA CamScreenCol            ; D4FA
    STA $00                     ; D4FC
    LDA #$00                    ; D4FE
    STA $01                     ; D500
    ASL $00                     ; D502
    ROL $01                     ; D504
    ASL $00                     ; D506
    ROL $01                     ; D508
    ASL $00                     ; D50A
    ROL $01                     ; D50C
    ASL $00                     ; D50E
    ROL $01                     ; D510
    LDA $00                     ; D512
    CLC                         ; D514
    ADC CamMetaCol              ; D515
    STA $00                     ; D517
    LDA $01                     ; D519
    ADC #$00                    ; D51B
    STA $01                     ; D51D
    LDA $00                     ; D51F
    CLC                         ; D521
    ADC $0F                     ; D522
    STA $00                     ; D524
    LDA $01                     ; D526
    ADC #$00                    ; D528
    STA $01                     ; D52A
    LDA $00                     ; D52C
    SEC                         ; D52E
    SBC MapRightLimit           ; D52F
    LDA $01                     ; D531
    SBC MapRightLimit+1         ; D533
    RTS                         ; D535
CheckMapBottomEdge:
    LDA CamScreenRow            ; D536
    STA $00                     ; D538
    LDA #$00                    ; D53A
    STA $01                     ; D53C
    ASL $00                     ; D53E
    ROL $01                     ; D540
    ASL $00                     ; D542
    ROL $01                     ; D544
    ASL $00                     ; D546
    ROL $01                     ; D548
    ASL $00                     ; D54A
    ROL $01                     ; D54C
    LDA $00                     ; D54E
    CLC                         ; D550
    ADC CamMetaRow              ; D551
    STA $00                     ; D553
    LDA $01                     ; D555
    ADC #$00                    ; D557
    STA $01                     ; D559
    LDA $00                     ; D55B
    CLC                         ; D55D
    ADC $0F                     ; D55E
    STA $00                     ; D560
    LDA $01                     ; D562
    ADC #$00                    ; D564
    STA $01                     ; D566
    LDA $00                     ; D568
    SEC                         ; D56A
    SBC MapBottomLimit          ; D56B
    LDA $01                     ; D56D
    SBC MapBottomLimit+1        ; D56F
    RTS                         ; D571
SetMetatileAttribute:
    LDA MapTileRow              ; D572
    AND #$1C                    ; D574
    ASL A                       ; D576
    ASL A                       ; D577
    ASL A                       ; D578
    ORA MapTileCol              ; D579
    LSR A                       ; D57B
    LSR A                       ; D57C
    TAX                         ; D57D
    LDA MapTileCol              ; D57E
    AND #$02                    ; D580
    LSR A                       ; D582
    LSR A                       ; D583
    PHP                         ; D584
    LDA MapTileRow              ; D585
    AND #$02                    ; D587
    LSR A                       ; D589
    PLP                         ; D58A
    ROL A                       ; D58B
    ASL A                       ; D58C
    ASL A                       ; D58D
    LDY #$04                    ; D58E
    CLC                         ; D590
    ADC ($04),Y                 ; D591
    TAY                         ; D593
    LDA AttrTableCopy,X         ; D594
    AND LD5E0,Y                 ; D597
    ORA LD5D0,Y                 ; D59A
    STA AttrTableCopy,X         ; D59D
    RTS                         ; D5A0
SetMetatileAttribute_2:
    LDA MapTileRow              ; D5A1
    AND #$1C                    ; D5A3
    ASL A                       ; D5A5
    ASL A                       ; D5A6
    ASL A                       ; D5A7
    ORA MapTileCol              ; D5A8
    LSR A                       ; D5AA
    LSR A                       ; D5AB
    TAX                         ; D5AC
    LDA MapTileCol              ; D5AD
    AND #$02                    ; D5AF
    LSR A                       ; D5B1
    LSR A                       ; D5B2
    PHP                         ; D5B3
    LDA MapTileRow              ; D5B4
    AND #$02                    ; D5B6
    LSR A                       ; D5B8
    PLP                         ; D5B9
    ROL A                       ; D5BA
    ASL A                       ; D5BB
    ASL A                       ; D5BC
    LDY #$04                    ; D5BD
    CLC                         ; D5BF
    ADC ($04),Y                 ; D5C0
    TAY                         ; D5C2
    LDA AttrTableCopy,X         ; D5C3
    AND LD5E0,Y                 ; D5C6
    ORA LD5D0,Y                 ; D5C9
    STA AttrTableCopy,X         ; D5CC
    RTS                         ; D5CF
LD5D0:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD5E0:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F
; data region $13D5ED-$13D5EF (table): entries 13-15 of the attribute mask table $D5E0 (16 bytes, AND masks for quadrant * 4 + palette), read at $D597/$D5C6 with Y = quadrant * 4 + the metatile palette (0-3) from ($04)+4
    .byte $3F,$3F,$3F
LD5F0:
    RTS                         ; D5F0
SpawnMapObjects:
; when $87 = $80: reads 16-byte records from the map's object list (bank 6, index $0C00) into $0C02-$0C11 and spawns each one whose position is on the camera's screen
    LDA MapScrollRequest        ; D5F1
    CMP #$80                    ; D5F3
    BNE LD5F0                   ; D5F5
    LDA #$06                    ; D5F7
    STA Addr8000Bank            ; D5F9
    JSR MapRom8000              ; D5FB
LD5FE:
    LDA MapNumber               ; D5FE
    ASL A                       ; D600
    TAY                         ; D601
    LDA LC48F,Y                 ; D602
    STA $02                     ; D605
    LDA LC48F+1,Y               ; D607
    STA $03                     ; D60A
    BCC LD618                   ; D60C
    LDA LC58E+1,Y               ; D60E
    STA $02                     ; D611
    LDA LC590,Y                 ; D613
    STA $03                     ; D616
LD618:
    LDY #$04                    ; D618
    LDA ($02),Y                 ; D61A
    STA $04                     ; D61C
    INY                         ; D61E
    LDA ($02),Y                 ; D61F
    STA $05                     ; D621
    LDA SpawnListPos            ; D623
    STA $00                     ; D626
    LDA #$00                    ; D628
    STA $01                     ; D62A
    ASL $00                     ; D62C
    ROL $01                     ; D62E
    ASL $00                     ; D630
    ROL $01                     ; D632
    ASL $00                     ; D634
    ROL $01                     ; D636
    ASL $00                     ; D638
    ROL $01                     ; D63A
    LDA $04                     ; D63C
    CLC                         ; D63E
    ADC $00                     ; D63F
    STA $02                     ; D641
    LDA $05                     ; D643
    ADC $01                     ; D645
    STA $03                     ; D647
    LDY #$00                    ; D649
    LDA ($02),Y                 ; D64B
    CMP #$FF                    ; D64D
    BNE LD657                   ; D64F
    LDA #$00                    ; D651
    STA SpawnListPos            ; D653
    RTS                         ; D656
LD657:
    STA SpawnType               ; D657
    INY                         ; D65A
    LDA ($02),Y                 ; D65B
    STA SpawnAction             ; D65D
    INY                         ; D660
    LDA ($02),Y                 ; D661
    STA SpawnAnimSet            ; D663
    INY                         ; D666
    LDA ($02),Y                 ; D667
    STA SpawnAngle              ; D669
    INY                         ; D66C
    LDA ($02),Y                 ; D66D
    STA SpawnY                  ; D66F
    INY                         ; D672
    LDA ($02),Y                 ; D673
    STA SpawnYHi                ; D675
    INY                         ; D678
    LDA ($02),Y                 ; D679
    STA SpawnX                  ; D67B
    INY                         ; D67E
    LDA ($02),Y                 ; D67F
    STA SpawnXHi                ; D681
    INY                         ; D684
    LDA ($02),Y                 ; D685
    STA SpawnHitClass           ; D687
    INY                         ; D68A
    LDA ($02),Y                 ; D68B
    STA SpawnFlags              ; D68D
    INY                         ; D690
    LDA ($02),Y                 ; D691
    STA SpawnHealth             ; D693
    INY                         ; D696
    LDA ($02),Y                 ; D697
    STA SpawnDamage             ; D699
    INY                         ; D69C
    LDA ($02),Y                 ; D69D
    STA SpawnProBank            ; D69F
    INY                         ; D6A2
    LDA ($02),Y                 ; D6A3
    STA SpawnFrameBank          ; D6A5
    INY                         ; D6A8
    LDA ($02),Y                 ; D6A9
    STA SpawnSpriteAttr         ; D6AB
    INY                         ; D6AE
    LDA ($02),Y                 ; D6AF
    STA SpawnByte15             ; D6B1
    LDA SpawnY                  ; D6B4
    SEC                         ; D6B7
    SBC CameraY                 ; D6B8
    LDA SpawnYHi                ; D6BA
    SBC CameraY+1               ; D6BD
    BEQ LD6C5                   ; D6BF
    CMP #$E0                    ; D6C1
    BNE LD6E3                   ; D6C3
LD6C5:
    LDA SpawnX                  ; D6C5
    SEC                         ; D6C8
    SBC CameraX                 ; D6C9
    LDA SpawnXHi                ; D6CB
    SBC CameraX+1               ; D6CE
    BNE LD6E3                   ; D6D0
    LDA SpawnHitClass           ; D6D2
    AND #$3F                    ; D6D5
    STA SpawnHitClass           ; D6D7
    JSR SpawnMapObject          ; D6DA
    INC SpawnListPos            ; D6DD
    JMP LD5FE                   ; D6E0
LD6E3:
    RTS                         ; D6E3
SpawnMapObject:
; by $0C0A bits 4-5: slots 1-11, slot 15 or slot 12
    LDA SpawnHitClass           ; D6E4
    AND #$30                    ; D6E7
    LSR A                       ; D6E9
    LSR A                       ; D6EA
    LSR A                       ; D6EB
    LSR A                       ; D6EC
    JSR JumpTableA              ; D6ED
    .word SpawnMapObjectSlots1to11; D6F0
; data region $13D6F2-$13D6F7 (table): entries 1-3 of the SpawnMapObject jump table $D6F0 (JumpTableA with (SpawnHitClass AND #$30) >> 4, 4 words)
    .word SpawnMapObjectSlot15  ; D6F2
    .word SpawnMapObjectSlot15  ; D6F4
    .word SpawnMapObjectSlot12  ; D6F6
SpawnMapObjectSlots1to11:
; kind 0 of SpawnMapObject
    LDA SpawnHitClass           ; D6F8
    AND #$0F                    ; D6FB
    STA SpawnHitClass           ; D6FD
    LDA #$02                    ; D700
    STA $04                     ; D702
    LDA #$0C                    ; D704
    STA $05                     ; D706
    JSR EmptyRoutineEE17        ; D708
    JSR SpawnObjectSlots1to11   ; D70B
    RTS                         ; D70E
SpawnMapObjectSlot15:
; kinds 1 and 2 of SpawnMapObject
    LDA SpawnHitClass           ; D70F
    AND #$3F                    ; D712
    STA SpawnHitClass           ; D714
    LDA #$02                    ; D717
    STA $04                     ; D719
    LDA #$0C                    ; D71B
    STA $05                     ; D71D
    JSR EmptyRoutineEE17        ; D71F
    JSR SpawnObjectSlot15       ; D722
    RTS                         ; D725
SpawnMapObjectSlot12:
; kind 3 of SpawnMapObject
    LDA SpawnHitClass           ; D726
    AND #$0F                    ; D729
    STA SpawnHitClass           ; D72B
    LDA #$02                    ; D72E
    STA $04                     ; D730
    LDA #$0C                    ; D732
    STA $05                     ; D734
    JSR EmptyRoutineEE17        ; D736
    JSR SpawnObjectSlot12       ; D739
    RTS                         ; D73C
HitCenterOfX:
    JSR HitCenterYOfX           ; D73D
    JSR HitCenterXOfX           ; D740
    RTS                         ; D743
HitCenterYOfX:
    LDA ObjHitBottom,X          ; D744
    CLC                         ; D747
    ADC ObjHitTop,X             ; D748
    LSR A                       ; D74B
    STA $0E                     ; D74C
    LDA EVTYPosiL,X             ; D74E
    SEC                         ; D751
    SBC ObjHitTop,X             ; D752
    STA HitCenterY              ; D755
    LDA ObjYHi,X                ; D757
    SBC #$00                    ; D75A
    STA HitCenterY+1            ; D75C
    LDA HitCenterY              ; D75E
    CLC                         ; D760
    ADC $0E                     ; D761
    STA HitCenterY              ; D763
    LDA HitCenterY+1            ; D765
    ADC #$00                    ; D767
    STA HitCenterY+1            ; D769
    RTS                         ; D76B
HitCenterXOfX:
    LDA ObjHitRight,X           ; D76C
    CLC                         ; D76F
    ADC ObjHitLeft,X            ; D770
    LSR A                       ; D773
    STA HitHalfWidth            ; D774
    LDA EVTXPosiL,X             ; D776
    SEC                         ; D779
    SBC ObjHitLeft,X            ; D77A
    STA HitCenterX              ; D77D
    LDA ObjXHi,X                ; D77F
    SBC #$00                    ; D782
    STA HitCenterX+1            ; D784
    LDA HitCenterX              ; D786
    CLC                         ; D788
    ADC HitHalfWidth            ; D789
    STA HitCenterX              ; D78B
    LDA HitCenterX+1            ; D78D
    ADC #$00                    ; D78F
    STA HitCenterX+1            ; D791
    RTS                         ; D793
HitCenterOfY:
    JSR HitCenterYOfY           ; D794
    JSR HitCenterXOfY           ; D797
    RTS                         ; D79A
HitCenterYOfY:
    LDA ObjHitBottom,Y          ; D79B
    CLC                         ; D79E
    ADC ObjHitTop,Y             ; D79F
    LSR A                       ; D7A2
    STA $00                     ; D7A3
    LDA EVTYPosiL,Y             ; D7A5
    SEC                         ; D7A8
    SBC ObjHitTop,Y             ; D7A9
    STA $06                     ; D7AC
    LDA ObjYHi,Y                ; D7AE
    SBC #$00                    ; D7B1
    STA $07                     ; D7B3
    LDA $06                     ; D7B5
    CLC                         ; D7B7
    ADC $00                     ; D7B8
    STA $06                     ; D7BA
    LDA $07                     ; D7BC
    ADC #$00                    ; D7BE
    STA $07                     ; D7C0
    RTS                         ; D7C2
HitCenterXOfY:
    LDA ObjHitRight,Y           ; D7C3
    CLC                         ; D7C6
    ADC ObjHitLeft,Y            ; D7C7
    LSR A                       ; D7CA
    STA $04                     ; D7CB
    LDA EVTXPosiL,Y             ; D7CD
    SEC                         ; D7D0
    SBC ObjHitLeft,Y            ; D7D1
    STA $02                     ; D7D4
    LDA ObjXHi,Y                ; D7D6
    SBC #$00                    ; D7D9
    STA $03                     ; D7DB
    LDA $02                     ; D7DD
    CLC                         ; D7DF
    ADC $04                     ; D7E0
    STA $02                     ; D7E2
    LDA $03                     ; D7E4
    ADC #$00                    ; D7E6
    STA $03                     ; D7E8
    RTS                         ; D7EA
TestHitOverlap:
    LDA $0E                     ; D7EB
    CLC                         ; D7ED
    ADC $00                     ; D7EE
    STA $00                     ; D7F0
    LDA HitHalfWidth            ; D7F2
    CLC                         ; D7F4
    ADC $04                     ; D7F5
    STA $04                     ; D7F7
    LDA HitCenterY              ; D7F9
    SEC                         ; D7FB
    SBC $06                     ; D7FC
    STA $06                     ; D7FE
    LDA HitCenterY+1            ; D800
    SBC $07                     ; D802
    STA $07                     ; D804
    BPL LD819                   ; D806
    LDA $06                     ; D808
    EOR #$FF                    ; D80A
    CLC                         ; D80C
    ADC #$01                    ; D80D
    STA $06                     ; D80F
    LDA $07                     ; D811
    EOR #$FF                    ; D813
    ADC #$00                    ; D815
    STA $07                     ; D817
LD819:
    LDA HitCenterX              ; D819
    SEC                         ; D81B
    SBC $02                     ; D81C
    STA $02                     ; D81E
    LDA HitCenterX+1            ; D820
    SBC $03                     ; D822
    STA $03                     ; D824
    BPL LD839                   ; D826
    LDA $02                     ; D828
    EOR #$FF                    ; D82A
    CLC                         ; D82C
    ADC #$01                    ; D82D
    STA $02                     ; D82F
    LDA $03                     ; D831
    EOR #$FF                    ; D833
    ADC #$00                    ; D835
    STA $03                     ; D837
LD839:
    LDA $07                     ; D839
    BNE LD84C                   ; D83B
    LDA $03                     ; D83D
    BNE LD84C                   ; D83F
    LDA $00                     ; D841
    CMP $06                     ; D843
    BCC LD84D                   ; D845
    LDA $04                     ; D847
    CMP $02                     ; D849
    RTS                         ; D84B
LD84C:
    CLC                         ; D84C
LD84D:
    RTS                         ; D84D
RecordHit:
    TXA                         ; D84E
    ORA #$40                    ; D84F
    STA ObjHitBy,Y              ; D851
    TYA                         ; D854
    ORA #$40                    ; D855
    STA ObjHitBy,X              ; D857
    LDA ObjHealth,X             ; D85A
    CMP #$FF                    ; D85D
    BEQ LD86C                   ; D85F
    SEC                         ; D861
    SBC ObjDamage,Y             ; D862
    BCS LD869                   ; D865
    LDA #$00                    ; D867
LD869:
    STA ObjHealth,X             ; D869
LD86C:
    LDA ObjHealth,Y             ; D86C
    CMP #$FF                    ; D86F
    BEQ LD87E                   ; D871
    SEC                         ; D873
    SBC ObjDamage,X             ; D874
    BCS LD87B                   ; D877
    LDA #$00                    ; D879
LD87B:
    STA ObjHealth,Y             ; D87B
LD87E:
    RTS                         ; D87E
; data region $13D87F-$13D87F (unused): bank 09E $D87F: opcode byte ($A2) of LDX #$00, the first instruction of the routine $D87F-$D8B0 that nothing calls (LDX #$00, LDA $09D0,X, AND #$0F, BEQ $D8AB, JSR $D73D, LDY #$0E, TYA, EOR $26, ... BNE $D881, RTS), the rest of which is noted at $D880; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $D87F and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $D87E
    .byte $A2
; data region $13D880-$13D8B0 (unused): code: the kernel collision loop $D87F (from its second byte; object 0 against object 14 on alternate frames by $26, JSR $D73D/$D794/$D7EB/$D84E, to RTS at $D8B0), which nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F; docs/unused.md, collision loops with no caller)
    .byte $00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$3D,$D7,$A0,$0E,$98,$45,$26
    .byte $29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$94,$D7,$20,$EB
    .byte $D7,$90,$03,$20,$4E,$D8,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$01,$D0,$D1
    .byte $60
CheckPlayerHits:
    LDX #$00                    ; D8B1
LD8B3:
    LDA ObjHitClass,X           ; D8B3
    AND #$0F                    ; D8B6
    BEQ LD8D7                   ; D8B8
    JSR HitCenterOfX            ; D8BA
    LDY #$01                    ; D8BD
LD8BF:
    TYA                         ; D8BF
    LDA ObjHitClass,Y           ; D8C0
    AND #$0F                    ; D8C3
    BEQ LD8D2                   ; D8C5
    JSR HitCenterOfY            ; D8C7
    JSR TestHitOverlap          ; D8CA
    BCC LD8D2                   ; D8CD
    JSR RecordHit               ; D8CF
LD8D2:
    INY                         ; D8D2
    CPY #$0C                    ; D8D3
    BNE LD8BF                   ; D8D5
LD8D7:
    INX                         ; D8D7
    CPX #$01                    ; D8D8
    BNE LD8B3                   ; D8DA
    RTS                         ; D8DC
; data region $13D8DD-$13D8DD (unused): bank 09E $D8DD: opcode byte ($A2) of LDX #$00, the first instruction of the routine $D8DD-$D90E that nothing calls (LDX #$00, LDA $09D0,X, AND #$0F, BEQ $D909, JSR $D73D, LDY #$0C, TYA, EOR $26, ... BNE $D8DF, RTS), the rest of which is noted at $D8DE; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $D8DD and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $D8DC
    .byte $A2
; data region $13D8DE-$13D9AC (unused): code: the kernel collision loops $D8DD, $D90F, $D941 and $D973 (from the second byte of $D8DD; one object against a range of others with JSR $D73D/$D794/$D7EB, each to RTS), which nothing calls (no JSR/JMP operand, pointer or immediate pair for them in banks 090-09F)
    .byte $00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$3D,$D7,$A0,$0C,$98,$45,$26
    .byte $29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$94,$D7,$20,$EB
    .byte $D7,$90,$03,$20,$4E,$D8,$C8,$C0,$0D,$D0,$E2,$E8,$E0,$01,$D0,$D1
    .byte $60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$3D,$D7,$A0,$0D,$98
    .byte $45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$94,$D7
    .byte $20,$EB,$D7,$90,$03,$20,$4E,$D8,$C8,$C0,$0E,$D0,$E2,$E8,$E0,$0C
    .byte $D0,$D1,$60,$A2,$01,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$3D,$D7,$A0
    .byte $0C,$98,$45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20
    .byte $94,$D7,$20,$EB,$D7,$90,$03,$20,$4E,$D8,$C8,$C0,$0D,$D0,$E2,$E8
    .byte $E0,$0C,$D0,$D1,$60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF
    .byte $9D,$E0,$0B,$20,$3D,$D7,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9
    .byte $FF,$99,$E0,$0B,$20,$94,$D7,$20,$EB,$D7,$90,$0B,$20,$4E,$D8,$98
    .byte $9D,$E0,$0B,$8A,$99,$E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$01
; data region $13D9AD-$13D9AF (unused): bank 09E $D9AD-$D9AF: BNE $D975 / RTS, the last two instructions of the kernel collision loop $D973 (LDX #$00, LDA $09D0,X, AND #$0F, BEQ, ... INX, CPX #$01, BNE $D975, RTS), the last of the four loops $D8DD/$D90F/$D941/$D973 noted at $D8DE as code that nothing calls; these three bytes continue that instruction stream to its RTS (the next routine starts at $D9B0, executed); no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $D973 and no branch targets it; no recording touches them
    .byte $D0,$C6,$60
ClearHitFlags:
    LDX #$00                    ; D9B0
LD9B2:
    LDA ObjHitBy,X              ; D9B2
    AND #$40                    ; D9B5
    BEQ LD9C1                   ; D9B7
    LDA ObjHitBy,X              ; D9B9
    AND #$BF                    ; D9BC
    STA ObjHitBy,X              ; D9BE
LD9C1:
    INX                         ; D9C1
    CPX #$10                    ; D9C2
    BNE LD9B2                   ; D9C4
    RTS                         ; D9C6
SilenceSquare1:
    LDA #$30                    ; D9C7
    STA SQ1_VOL                 ; D9C9
    STA Sq1RegCopy              ; D9CC
    LDA #$7F                    ; D9CF
    STA SQ1_SWEEP               ; D9D1
    STA Sq1RegCopy+1            ; D9D4
    LDA #$00                    ; D9D7
    STA SQ1_LO                  ; D9D9
    STA Sq1RegCopy+2            ; D9DC
    LDA #$00                    ; D9DF
    STA SQ1_HI                  ; D9E1
    STA Sq1RegCopy+3            ; D9E4
    RTS                         ; D9E7
; data region $13D9E8-$13D9E8 (unused): bank 09E $D9E8: opcode byte ($AD) of LDA $0550, the first instruction of the routine $D9E8-$DA14 that nothing calls (LDA $0550, STA $054F, LDX #$00, LDA $0920,X, EOR #$FF, CLC, ADC #$01, STA $01, ... STA $0550, RTS), the rest of which is noted at $D9E9; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $D9E8 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $D9E7
    .byte $AD
; data region $13D9E9-$13DA02 (unused): code: UpdateEngineSpeed of the engine10 car-sound library ($D9E8, from its second byte; the same code as engine10 bank 01E $D4B7: speed from $0910/$0920 of object 0 into $0550, old value in $054F); no recording reaches $D9E8-$DF30 and nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $50,$05,$8D,$4F,$05,$A2,$00,$BD,$20,$09,$49,$FF,$18,$69,$01,$85
    .byte $01,$BD,$10,$09,$49,$FF,$69,$00,$85,$00
    LSR $01                     ; DA03
    ROR $00                     ; DA05
    LSR $01                     ; DA07
    ROR $00                     ; DA09
    LSR $01                     ; DA0B
    ROR $00                     ; DA0D
    LDA $00                     ; DA0F
    STA SpeedYEighth            ; DA11
    RTS                         ; DA14
; data region $13DA15-$13DA25 (unused): code: the engine10 car-engine sound library linked into Leap (the same code as engine10 bank 01E $D4E1-$D8F2 with other RAM addresses: CheckCarNearPlayer $DA15, SetEngineSoundNear $DA4C, sound-effect starters $DA5A, $DA68, $DA7C, $DA8A, $DA90, $DA9E, UpdateEngineSound $DAAD with the tone routines and tables $DB1B/$DC1B, PlaySfx $DD8D, UpdateSfx $DDB4, the effect pointer table $DE3D and scripts); no recording reaches $DA15-$DF30 and no JSR/JMP operand or pointer for its entries is in banks 090-09F
    .byte $A0,$00,$BD,$40,$08,$38,$F9,$40,$08,$85,$00,$BD,$50,$08,$F9,$50
    .byte $08,$85,$01,$10,$11,$A5,$00,$49,$FF,$18,$69,$01,$85,$00,$A5,$01
    .byte $49,$FF,$69,$00,$85,$01,$A5,$01,$D0
; data region $13DA3E-$13DB19 (unused): code: the engine10 car-engine sound library linked into Leap (the same code as engine10 bank 01E $D4E1-$D8F2 with other RAM addresses: CheckCarNearPlayer $DA15, SetEngineSoundNear $DA4C, sound-effect starters $DA5A, $DA68, $DA7C, $DA8A, $DA90, $DA9E, UpdateEngineSound $DAAD with the tone routines and tables $DB1B/$DC1B, PlaySfx $DD8D, UpdateSfx $DDB4, the effect pointer table $DE3D and scripts); no recording reaches $DA15-$DF30 and no JSR/JMP operand or pointer for its entries is in banks 090-09F
    .byte $0C,$A5,$00,$C9,$48,$B0,$06,$8D,$51,$05,$20,$4C,$DA,$60,$AD,$6B
    .byte $05,$D0,$08,$AD,$55,$05,$09,$01,$8D,$55,$05,$60,$AD,$55,$05,$09
    .byte $80,$8D,$55,$05,$A9,$01,$20,$8D,$DD,$60,$AD,$55,$05,$09,$80,$8D
    .byte $55,$05,$A5,$26,$29,$0F,$D0,$05,$A9,$01,$20,$8D,$DD,$60,$AD,$55
    .byte $05,$09,$80,$8D,$55,$05,$A9,$03,$20,$8D,$DD,$60,$A9,$04,$20,$8D
    .byte $DD,$60,$AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$05,$20,$8D,$DD,$60
    .byte $AD,$55,$05,$09,$80,$8D,$55,$05,$A9,$06,$20,$8D,$DD,$60,$60,$20
    .byte $B4,$DD,$AD,$6B,$05,$D0,$F7,$AD,$55,$05,$29,$80,$D0,$F0,$AD,$55
    .byte $05,$29,$7F,$20,$49,$E1,$C8,$DA,$1B,$DD,$AD,$4F,$05,$4A,$AA,$BD
    .byte $1B,$DB,$38,$FD,$1C,$DB,$20,$FC,$DA,$A9,$BF,$8D,$00,$40,$A9,$7F
    .byte $8D,$01,$40,$BD,$1B,$DB,$38,$ED,$54,$05,$8D,$02,$40,$BD,$1B,$DC
    .byte $E9,$00,$CD,$59,$05,$F0,$06,$8D,$03,$40,$8D,$59,$05,$60,$8D,$54
    .byte $05,$AD,$50,$05,$29,$03,$A8,$4E,$54,$05,$4E,$54,$05,$AD,$54,$05
    .byte $88,$30,$06,$18,$6D,$54,$05,$90,$F7,$8D,$54,$05,$60,$7E,$63,$48
    .byte $2D,$12,$F8,$DF,$C6,$AD,$94,$7C,$64,$4D,$36,$1F,$08,$F2,$DC,$C7
    .byte $B2,$9D,$88,$74,$60,$4C,$38,$25,$12,$00,$ED,$DB,$C9,$B8,$A6,$95
    .byte $85,$74,$64,$53,$44,$34,$24,$15,$06,$F7,$E9,$DA,$CC,$BE,$B1,$A3
    .byte $96,$88,$7B,$6F,$62,$56,$49,$3D,$31,$26,$1A,$0F,$03,$F8,$ED,$E3
    .byte $D8,$CE,$C3,$B9,$AF,$A5,$9B,$92,$88,$7F,$76,$6D,$64,$5B,$52,$4A
    .byte $42,$39,$31,$29,$21,$19,$11,$0A,$02,$FB,$F4,$EC,$E5,$DE,$D8,$D1
    .byte $CA,$C3,$BD,$B7,$B0,$AA,$A4,$9E,$98,$92,$8C,$87,$81,$7B,$76,$71
    .byte $6B,$66,$61,$5C,$57,$52,$4D,$48,$43,$3F,$3A,$36,$31,$2D,$28,$24
    .byte $20,$1C,$18,$14,$10,$0C,$08,$04,$00,$FD,$F9,$F5,$F2,$EE,$EB,$E8
    .byte $E4,$E1,$DE,$DB,$D7,$D4,$D1,$CE,$CB,$C8,$C5,$C3,$C0,$BD,$BA,$B8
    .byte $B5,$B2,$B0,$AD,$AB,$A8,$A6,$A3,$A1,$9F,$9C,$9A,$98,$96,$93,$91
    .byte $8F,$8D,$8B,$89,$87,$85,$83,$81,$7F,$7E,$7C,$7A,$78,$76,$75,$73
    .byte $71,$70,$6E,$6D,$6B,$69,$68,$66,$65,$63,$62,$61,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$07,$07,$07
    .byte $07,$07,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$05,$05,$05
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$04,$04,$04,$04,$04,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $13DD1B-$13DD43 (unused): code: the EngineToneNear routine $DD1B (listed in the JumpTableA table at $DAC4 of UpdateEngineSound) of the engine10 car-engine sound library linked into Leap (the same code as engine10 bank 01E $D4E1-$D8F2 with other RAM addresses: CheckCarNearPlayer $DA15, SetEngineSoundNear $DA4C, sound-effect starters $DA5A, $DA68, $DA7C, $DA8A, $DA90, $DA9E, UpdateEngineSound $DAAD with the tone routines and tables $DB1B/$DC1B, PlaySfx $DD8D, UpdateSfx $DDB4, the effect pointer table $DE3D and scripts); no recording reaches $DA15-$DF30 and no JSR/JMP operand or pointer for its entries is in banks 090-09F
    .byte $AE,$51,$05,$BD,$45,$DD,$8D,$00,$40,$A9,$7F,$8D,$01,$40,$A9,$48
    .byte $38,$ED,$51,$05,$18,$69,$AC,$8D,$02,$40,$AD,$59,$05,$C9,$01,$F0
    .byte $08,$A9,$01,$8D,$03,$40,$8D,$59,$05,$60,$B1,$B1,$B2,$B2,$B3,$B3
    .byte $B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8,$B9,$B9,$BA,$BA,$BB,$BB
    .byte $BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BC,$B8
    .byte $B4,$B0,$48
; data region $13DD8E-$13DE59 (unused): code and the effect pointer table $DE3D with the start of the first script, part of the engine10 car-engine sound library linked into Leap (the same code as engine10 bank 01E $D4E1-$D8F2 with other RAM addresses: CheckCarNearPlayer $DA15, SetEngineSoundNear $DA4C, sound-effect starters $DA5A, $DA68, $DA7C, $DA8A, $DA90, $DA9E, UpdateEngineSound $DAAD with the tone routines and tables $DB1B/$DC1B, PlaySfx $DD8D, UpdateSfx $DDB4, the effect pointer table $DE3D and scripts); no recording reaches $DA15-$DF30 and no JSR/JMP operand or pointer for its entries is in banks 090-09F
    .byte $AD,$6B,$05,$D0,$1F,$68,$8D,$6B,$05,$98,$48,$AD,$6B,$05,$0A,$A8
    .byte $B9,$3D,$DE,$8D,$52,$05,$B9,$3E,$DE,$8D,$53,$05,$A9,$01,$8D,$6A
    .byte $05,$68,$A8,$60,$68,$60,$AD,$52,$05,$85,$04,$AD,$53,$05,$85,$05
    .byte $AD,$6B,$05,$F0,$6C,$AD,$6A,$05,$F0,$62,$CE,$6A,$05,$F0,$04,$60
    .byte $20,$30,$DE,$A0,$00,$B1,$04,$29,$C0,$F0,$28,$38,$E9,$40,$4A,$4A
    .byte $4A,$4A,$AA,$B1,$04,$29,$3F,$0A,$A8,$B9,$B2,$DE,$9D,$02,$40,$9D
    .byte $58,$05,$B9,$B1,$DE,$DD,$59,$05,$F0,$D6,$9D,$03,$40,$9D,$59,$05
    .byte $4C,$CE,$DD,$B1,$04,$29,$20,$D0,$09,$B1,$04,$8D,$6A,$05,$20,$30
    .byte $DE,$60,$B1,$04,$29,$10,$D0,$13,$B1,$04,$29,$0F,$AA,$20,$30,$DE
    .byte $B1,$04,$9D,$00,$40,$9D,$56,$05,$4C,$CE,$DD,$60,$A9,$00,$8D,$6B
    .byte $05,$60,$EE,$52,$05,$E6,$04,$D0,$05,$EE,$53,$05,$E6,$05,$60,$4D
    .byte $DE,$4E,$DE,$60,$DE,$71,$DE,$7E,$DE,$8B,$DE,$A4,$DE,$97,$DE,$00
    .byte $20,$9D,$21,$7F,$6A,$01,$6C,$01,$69,$01,$6C,$01,$69,$01,$6B,$23
    .byte $28,$00,$20,$3F,$21,$7F,$5E,$01,$7C,$5D,$01,$7C,$5F,$01,$7C,$65
    .byte $01,$5C,$00,$20,$AF,$21,$C0,$7D,$18,$18,$20,$30,$21,$00,$7C,$00
    .byte $20,$7F,$21,$A3,$7E,$10,$10,$20,$30,$21,$00,$7C,$00,$20,$1F,$21
    .byte $AA,$7D,$18,$20,$30,$21,$00,$7C,$00,$20,$1F,$21,$96,$7D,$18,$18
    .byte $20,$30,$21,$00,$7C,$00,$20,$1F,$21,$8B,$7D,$18,$18,$20,$30,$21
    .byte $00,$7C,$00,$06,$AE,$06,$4E,$05,$F3,$05,$9E,$05,$4D,$05,$01,$04
    .byte $B9,$04,$75,$04,$35,$03,$F8,$03,$BF,$03,$89,$03,$57,$03,$27,$02
    .byte $F9,$02,$CF,$02,$A6,$02,$80,$02,$5C,$02,$3A,$02,$1A,$01,$FC,$01
    .byte $DF,$01,$C4,$01,$AB,$01,$93,$01,$7C,$01,$67,$01,$52,$01,$3F,$01
    .byte $2D,$01,$1C,$01,$0C,$00,$FD,$00,$EE,$00,$E1,$00,$D4,$00,$C8,$00
    .byte $BD,$00,$B2,$00,$A8,$00,$9F,$00,$96,$00,$8D,$00,$85,$00,$7E,$00
    .byte $76,$00,$70,$00,$69,$00,$63,$00,$5E,$00,$58,$00,$53,$00,$4F,$00
    .byte $4A,$00,$46,$00,$42,$00,$3E,$00,$24,$00,$20,$00,$00,$08,$EF,$0A
    .byte $BA,$00,$00
LoadWordFromTable:
; ($14) = word A of the table at ($14)
    ASL A                       ; DF31
    TAY                         ; DF32
    LDA (HitCenterX),Y          ; DF33
    PHA                         ; DF35
    INY                         ; DF36
    LDA (HitCenterX),Y          ; DF37
    STA HitCenterX+1            ; DF39
    PLA                         ; DF3B
    STA HitCenterX              ; DF3C
    RTS                         ; DF3E
CheckObjectHitsCeiling:
; when moving up (Y speed $0B00 negative), tests the top centre, left and right points for attribute bit 6; a hit stops the object (StopObjectY) with carry set
    LDA ObjStepYHi,X            ; DF3F
    CMP #$80                    ; DF42
    BCS LDF48                   ; DF44
    CLC                         ; DF46
    RTS                         ; DF47
LDF48:
    JSR GetHitboxTopPoint       ; DF48
    JSR GetCollisionAtPoint     ; DF4B
    LDA $0E                     ; DF4E
    AND #$40                    ; DF50
    BEQ LDF59                   ; DF52
    JSR StopObjectY             ; DF54
    SEC                         ; DF57
    RTS                         ; DF58
LDF59:
    JSR GetHitboxTopLeft        ; DF59
    JSR GetCollisionAtPoint     ; DF5C
    LDA $0E                     ; DF5F
    AND #$40                    ; DF61
    BEQ LDF6A                   ; DF63
    JSR StopObjectY             ; DF65
    SEC                         ; DF68
    RTS                         ; DF69
LDF6A:
    JSR GetHitboxTopRight       ; DF6A
    JSR GetCollisionAtPoint     ; DF6D
    LDA $0E                     ; DF70
    AND #$40                    ; DF72
    BEQ LDF7B                   ; DF74
    JSR StopObjectY             ; DF76
    SEC                         ; DF79
    RTS                         ; DF7A
LDF7B:
    CLC                         ; DF7B
    RTS                         ; DF7C
SetObjectGravity:
; Y acceleration $0B40-$0B60 of object X = $20
    LDA #$20                    ; DF7D
    STA ObjAccelYFrac,X         ; DF7F
    LDA #$00                    ; DF82
    STA ObjAccelYLo,X           ; DF84
    LDA #$00                    ; DF87
    STA ObjAccelYHi,X           ; DF89
    RTS                         ; DF8C
; data region $13DF8D-$13DF8D (unused): bank 09E $DF8D: opcode byte ($AD) of LDA $0575, the first instruction of the routine $DF8D-$DF9C that nothing calls (LDA $0575, CMP #$00, BNE $DF9D, LDA $0970,X, AND #$CF, STA $0970,X, RTS), the rest of which is noted at $DF8E; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $DF8D and no branch targets it (the 24 places in banks 095-09E where the bytes $8D,$DF occur are the opcode and low operand byte of STA $0CDF (the sound request)); its only flag in the recordings is the discarded read after the RTS at $DF8C
    .byte $AD
; data region $13DF8E-$13DFA4 (unused): code: routine $DF8D (from its second byte): with $0575 = 0 clears bits 4-5 of $0970,X (RTS at $DF9C), otherwise sets them (ORA #$30 at $DF9D, RTS at $DFA5); nothing calls $DF8D (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F; the word matches for $DF8D are STA $0CDF instructions)
    .byte $75,$05,$C9,$00,$D0,$09,$BD,$70,$09,$29,$CF,$9D,$70,$09,$60,$BD
    .byte $70,$09,$09,$30,$9D,$70,$09
    RTS                         ; DFA5
; data region $13DFA6-$13DFFF (other): $00 fill at the end of bank 09E, after the last routine ($DFA5) and before the fixed bank 09F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
