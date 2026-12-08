; Free Throws -- bank $13B, file $276000-$277FFF, CPU $A000-$BFFF
; code 1653 bytes, CPU data 792, graphics 0, untouched 5776
.segment "BANK_13B"

    .byte $16,$0B,$A0,$32,$A1,$BD,$A1,$27,$A2,$A3,$A2,$0D,$A0,$0F,$A0,$2F
    .byte $A0,$5F,$A0,$80,$A0,$89,$A0,$92,$A0,$9B,$A0,$A4,$A0,$AD,$A0,$B6
    .byte $A0,$DE,$A0,$E7,$A0,$F0,$A0,$F9,$A0,$17,$A1,$20,$A1,$29,$A1,$3C
    .byte $A0,$08,$05,$00,$00,$00,$00,$00,$01,$02,$03,$04
    LDA $059F                   ; A03C
    CMP #$00                    ; A03F
    BNE B13B_A044               ; A041
    RTS                         ; A043
B13B_A044:
    LDA PadHeld                 ; A044
    AND #$80                    ; A046
    BEQ B13B_A05E               ; A048
    LDA #$00                    ; A04A
    STA $059B                   ; A04C
    LDA #$08                    ; A04F
    STA EVTAction,X             ; A051
    LDA EVTConvert,X            ; A054
    AND #$8F                    ; A057
    ORA #$80                    ; A059
    STA EVTConvert,X            ; A05B
B13B_A05E:
    RTS                         ; A05E
    .byte $68,$A0,$10,$01,$00,$00,$00,$00,$09
    LDA $059B                   ; A068
    CMP #$01                    ; A06B
    BNE B13B_A07F               ; A06D
    JSR ClearObject             ; A06F
    JSR RandomNext              ; A072
    LDA RandomSeed              ; A075
    AND #$03                    ; A077
    STA $059A                   ; A079
    JSR SpawnPlayer             ; A07C
B13B_A07F:
    RTS                         ; A07F
    .byte $88,$A0,$10,$03,$00,$00,$00,$00,$60,$91,$A0,$10,$03,$00,$00,$00
    .byte $00,$60,$9A,$A0,$08,$03,$00,$00,$00,$FF,$60,$A3,$A0,$08,$03,$00
    .byte $00,$00,$01,$60,$AC,$A0,$08,$03,$00,$00,$00,$01,$60,$B5,$A0,$08
    .byte $03,$00,$00,$00,$01,$60,$C6,$A0,$04,$08,$00,$FF,$00,$00,$05,$06
    .byte $06,$06,$07,$07,$08,$09
    JSR CheckAnimLastTick       ; A0C6
    BNE B13B_A0DD               ; A0C9
    LDA #$0C                    ; A0CB
    STA EVTAction,X             ; A0CD
    LDA EVTConvert,X            ; A0D0
    AND #$8F                    ; A0D3
    ORA #$80                    ; A0D5
    STA EVTConvert,X            ; A0D7
    JSR SpawnBall               ; A0DA
B13B_A0DD:
    RTS                         ; A0DD
    .byte $E6,$A0,$10,$03,$00,$FB,$00,$00,$60,$EF,$A0,$10,$03,$00,$FB,$00
    .byte $00,$60,$F8,$A0,$10,$03,$00,$FB,$00,$00,$60,$02,$A1,$20,$01,$00
    .byte $01,$00,$00,$09
    JSR CheckAnimLastTick       ; A102
    BNE B13B_A116               ; A105
    LDA #$01                    ; A107
    STA EVTAction,X             ; A109
    LDA EVTConvert,X            ; A10C
    AND #$8F                    ; A10F
    ORA #$80                    ; A111
    STA EVTConvert,X            ; A113
B13B_A116:
    RTS                         ; A116
    .byte $1F,$A1,$10,$03,$40,$00,$00,$00,$60,$28,$A1,$10,$03,$40,$00,$00
    .byte $00,$60,$31,$A1,$10,$03,$40,$00,$00,$00,$60,$34,$A1,$36,$A1,$3A
    .byte $A1,$9A,$A1,$43,$A1,$08,$01,$00,$00,$00,$00,$0A
    LDA $09E0,X                 ; A143
    AND #$40                    ; A146
    BNE B13B_A14D               ; A148
    JMP B13B_A18C               ; A14A
B13B_A14D:
    LDA $09E0,X                 ; A14D
    AND #$3F                    ; A150
    TAY                         ; A152
    LDA $09D0,Y                 ; A153
    AND #$0F                    ; A156
    CMP #$03                    ; A158
    BNE B13B_A18C               ; A15A
    LDA $059D                   ; A15C
    CMP #$03                    ; A15F
    BNE B13B_A177               ; A161
    LDA #$10                    ; A163
    STA $0CDF                   ; A165
    LDA $05A0                   ; A168
    CLC                         ; A16B
    ADC #$01                    ; A16C
    STA $05A0                   ; A16E
    JSR UpdateRecord            ; A171
    JMP B13B_A17C               ; A174
B13B_A177:
    LDA #$14                    ; A177
    STA $0CDF                   ; A179
B13B_A17C:
    LDA #$01                    ; A17C
    STA EVTAction,X             ; A17E
    LDA EVTConvert,X            ; A181
    AND #$8F                    ; A184
    ORA #$80                    ; A186
    STA EVTConvert,X            ; A188
    RTS                         ; A18B
B13B_A18C:
    RTS                         ; A18C
UpdateRecord:
; the record $05A1 = the hits $05A0 when they reach it
    LDA $05A0                   ; A18D
    CMP $05A1                   ; A190
    BCS B13B_A196               ; A193
    RTS                         ; A195
B13B_A196:
    STA $05A1                   ; A196
    RTS                         ; A199
    .byte $A8,$A1,$08,$06,$00,$00,$00,$00,$0B,$0C,$0D,$0B,$0C,$0D
    JSR CheckAnimLastTick       ; A1A8
    BNE B13B_A1BC               ; A1AB
    LDA #$00                    ; A1AD
    STA EVTAction,X             ; A1AF
    LDA EVTConvert,X            ; A1B2
    AND #$8F                    ; A1B5
    ORA #$80                    ; A1B7
    STA EVTConvert,X            ; A1B9
B13B_A1BC:
    RTS                         ; A1BC
    .byte $BF,$A1,$C1,$A1,$C3,$A1,$CE,$A1,$04,$03,$00,$00,$00,$00,$14,$15
    .byte $16
    LDA #$80                    ; A1CE
    STA EVTSpeed,X              ; A1D0
    LDA $08D0,X                 ; A1D3
    BNE B13B_A226               ; A1D6
    LDA #$A6                    ; A1D8
    STA $14                     ; A1DA
    LDA #$A4                    ; A1DC
    STA $15                     ; A1DE
    LDA $059A                   ; A1E0
    JSR IndexWordTable          ; A1E3
    LDA $059D                   ; A1E6
    JSR IndexWordTable          ; A1E9
    LDA $059C                   ; A1EC
    CLC                         ; A1EF
    ADC #$01                    ; A1F0
    STA $059C                   ; A1F2
    ASL A                       ; A1F5
    TAY                         ; A1F6
    LDA ($14),Y                 ; A1F7
    STA EVTDispX,X              ; A1F9
    STA EVTXPosiL,X             ; A1FC
    LDA #$00                    ; A1FF
    STA $0880,X                 ; A201
    INY                         ; A204
    LDA ($14),Y                 ; A205
    STA EVTDispY,X              ; A207
    STA EVTYPosiL,X             ; A20A
    LDA #$00                    ; A20D
    STA $0850,X                 ; A20F
    LDA ($14),Y                 ; A212
    CMP #$FF                    ; A214
    BNE B13B_A226               ; A216
    JSR ClearObject             ; A218
    LDA #$00                    ; A21B
    STA $059C                   ; A21D
    LDA #$01                    ; A220
    STA $059B                   ; A222
    RTS                         ; A225
B13B_A226:
    RTS                         ; A226
    .byte $29,$A2,$2B,$A2,$2F,$A2,$4F,$A2,$38,$A2,$08,$01,$00,$00,$00,$00
    .byte $0E
    LDA $059B                   ; A238
    CMP #$01                    ; A23B
    BNE B13B_A24E               ; A23D
    LDA #$01                    ; A23F
    STA EVTAction,X             ; A241
    LDA EVTConvert,X            ; A244
    AND #$8F                    ; A247
    ORA #$80                    ; A249
    STA EVTConvert,X            ; A24B
B13B_A24E:
    RTS                         ; A24E
    .byte $5C,$A2,$04,$05,$00,$00,$00,$00,$0F,$10,$11,$12,$13
    LDA $059B                   ; A25C
    CMP #$01                    ; A25F
    BEQ B13B_A278               ; A261
    LDA $08F0,X                 ; A263
    STA $059D                   ; A266
    LDA #$00                    ; A269
    STA EVTAction,X             ; A26B
    LDA EVTConvert,X            ; A26E
    AND #$8F                    ; A271
    ORA #$80                    ; A273
    STA EVTConvert,X            ; A275
B13B_A278:
    RTS                         ; A278
    .incbin "baserom.bin", $276279, $0499   ; 51% read by CPU
DispatchGameState:
; called by StateMajor4: JumpTableA on the low nibble of StateMajor to State40-State44
    LDA StateMajor              ; A712
    AND #$0F                    ; A714
    JSR JumpTableA              ; A716
    .word State40               ; A719
    .word State41               ; A71B
    .word State42               ; A71D
    .word State43               ; A71F
    .word State44               ; A721
State40:
    LDA #$88                    ; A723
    STA PPUCTRL_Shadow          ; A725
    LDA PPUMASK_Shadow          ; A727
    ORA #$1E                    ; A729
    STA PPUMASK_Shadow          ; A72B
    LDA #$40                    ; A72D
    STA Reg2010_Shadow          ; A72F
    LDA #$00                    ; A731
    STA $55                     ; A733
    LDA #$00                    ; A735
    STA $58                     ; A737
    STA $59                     ; A739
    LDA #$00                    ; A73B
    STA $52                     ; A73D
    JSR LoadStage               ; A73F
    JSR PickShootingSpot        ; A742
    JSR SpawnPlayer             ; A745
    JSR SpawnBasket             ; A748
    JSR SpawnPowerGauge         ; A74B
    LDA #$41                    ; A74E
    JSR SetStateMajor           ; A750
    RTS                         ; A753
State41:
    LDA #$42                    ; A754
    JSR SetStateMajor           ; A756
    RTS                         ; A759
State42:
    JSR UpdateTimer             ; A75A
    JSR DrawTimeDigits          ; A75D
    JSR DrawHitDigits           ; A760
    JSR DrawRecordDigits        ; A763
    RTS                         ; A766
State43:
    LDA #$FE                    ; A767
    STA $0CDF                   ; A769
    LDA #$40                    ; A76C
    JSR SetStateMajor           ; A76E
    RTS                         ; A771
State44:
    JSR StepRoundEndDelay       ; A772
    LDA $057E                   ; A775
    CMP #$00                    ; A778
    BEQ B13B_A786               ; A77A
    JSR DrawTimeDigits          ; A77C
    JSR DrawHitDigits           ; A77F
    JSR DrawRecordDigits        ; A782
    RTS                         ; A785
B13B_A786:
    JSR ClearAllObjects         ; A786
    LDA #$FE                    ; A789
    STA $0CDF                   ; A78B
    LDA #$20                    ; A78E
    JSR SetStateMajor           ; A790
    RTS                         ; A793
SpawnPlayer:
; object type 0 into slot 0 at one of four positions (table by $059A); its handler throws on A and spawns the ball
    LDA #$00                    ; A794
    STA $0C02                   ; A796
    LDA #$00                    ; A799
    STA $0C03                   ; A79B
    LDA #$00                    ; A79E
    STA $0C04                   ; A7A0
    LDA #$00                    ; A7A3
    STA $0C05                   ; A7A5
    LDA $059A                   ; A7A8
    ASL A                       ; A7AB
    TAY                         ; A7AC
    LDA B13B_A7FA,Y             ; A7AD
    STA $0C06                   ; A7B0
    LDA #$00                    ; A7B3
    STA $0C07                   ; A7B5
    LDA B13B_A7FB,Y             ; A7B8
    STA $0C08                   ; A7BB
    LDA #$00                    ; A7BE
    STA $0C09                   ; A7C0
    LDA #$00                    ; A7C3
    STA $0C0A                   ; A7C5
    LDA #$00                    ; A7C8
    STA $0C0B                   ; A7CA
    LDA #$FF                    ; A7CD
    STA $0C0C                   ; A7CF
    LDA #$00                    ; A7D2
    STA $0C0D                   ; A7D4
    LDA #$06                    ; A7D7
    STA $0C0E                   ; A7D9
    LDA #$08                    ; A7DC
    STA $0C0F                   ; A7DE
    LDA #$02                    ; A7E1
    STA $0C10                   ; A7E3
    LDA #$00                    ; A7E6
    STA $0C11                   ; A7E8
    LDA #$02                    ; A7EB
    STA $04                     ; A7ED
    LDA #$0C                    ; A7EF
    STA $05                     ; A7F1
    JSR EmptyRoutine            ; A7F3
    JSR SpawnObjectSlot0        ; A7F6
    RTS                         ; A7F9
B13B_A7FA:
    .byte $78
B13B_A7FB:
    .byte $88,$78,$B8,$78,$E8,$78,$B8
PickShootingSpot:
; random spot $059A (0-3), $059B = 1, $059C and $059E = 0
    JSR RandomNext              ; A802
    LDA RandomSeed              ; A805
    AND #$03                    ; A807
    STA $059A                   ; A809
    LDA #$01                    ; A80C
    STA $059B                   ; A80E
    LDA #$00                    ; A811
    STA $059C                   ; A813
    STA $059E                   ; A816
    RTS                         ; A819
    .byte $AD,$74,$05,$D0,$17,$AD,$73,$05,$C9,$01,$F0,$0B,$AD,$73,$05,$D0
    .byte $0B,$A9,$00,$8D,$75,$05,$60,$A9,$01,$8D,$DF,$0C,$AD,$73,$05,$38
    .byte $E9,$01,$8D,$73,$05,$AD,$74,$05,$E9,$00,$8D,$74,$05,$A9,$01,$8D
    .byte $75,$05,$60,$AD,$7B,$05,$C9,$00,$F0,$04,$20,$75,$A8,$60,$20,$80
    .byte $A8,$AD,$7E,$05,$C9,$00,$F0,$01,$60,$A9,$43,$20,$5E,$E1,$20,$CF
    .byte $EC,$AD,$71,$05,$18,$69,$01,$8D,$71,$05,$60
StartRoundEndDelay:
; 16-bit counter $057C/$057D = 600 frames
    LDA #$58                    ; A875
    STA $057C                   ; A877
    LDA #$02                    ; A87A
    STA $057D                   ; A87C
    RTS                         ; A87F
StepRoundEndDelay:
; counts $057C/$057D down; $057E = 1 while it runs, 0 at the end
    LDA $057C                   ; A880
    BNE B13B_A890               ; A883
    CMP $057D                   ; A885
    BNE B13B_A890               ; A888
    LDA #$00                    ; A88A
    STA $057E                   ; A88C
    RTS                         ; A88F
B13B_A890:
    LDA $057C                   ; A890
    SEC                         ; A893
    SBC #$01                    ; A894
    STA $057C                   ; A896
    LDA $057D                   ; A899
    SBC #$00                    ; A89C
    STA $057D                   ; A89E
    LDA #$01                    ; A8A1
    STA $057E                   ; A8A3
    RTS                         ; A8A6
    .byte $A9,$C0,$8D,$96,$05,$A9,$00,$8D,$97,$05,$60,$AD,$96,$05,$D0,$0B
    .byte $CD,$97,$05,$D0,$06,$A9,$00,$8D,$98,$05,$60,$AD,$96,$05,$38,$E9
    .byte $01,$8D,$96,$05,$AD,$97,$05,$E9,$00,$8D,$97,$05,$A9,$01,$8D,$98
    .byte $05,$60,$A0,$00,$A9,$04,$8D,$02,$0C,$A9,$00,$8D,$03,$0C,$A9,$00
    .byte $8D,$04,$0C,$A9,$00,$8D,$05,$0C,$B9,$40,$08,$8D,$06,$0C,$B9,$50
    .byte $08,$8D,$07,$0C,$B9,$70,$08,$8D,$08,$0C,$B9,$80,$08,$8D,$09,$0C
    .byte $A9,$00,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9
    .byte $00,$8D,$0D,$0C,$A9,$06,$8D,$0E,$0C,$A9,$08,$8D,$0F,$0C,$A9,$62
    .byte $8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05
    .byte $20,$12,$EE,$20,$18,$ED,$60,$01,$02,$03,$04,$05,$06,$07,$08,$09
    .byte $0A,$AD,$99,$05,$20,$49,$E1,$56,$A9,$8B,$A9,$C0,$A9,$F5,$A9,$A6
    .byte $2D,$A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D
    .byte $00,$03,$E8,$A9,$00,$A8,$B9,$2A,$AA,$9D,$00,$03,$A9,$00,$A8,$E8
    .byte $B9,$2A,$AA,$9D,$00,$03,$A9,$00,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03
    .byte $E8,$86,$2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00
    .byte $03,$E8,$A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8,$B9,$2A,$AA,$9D,$00
    .byte $03,$A9,$00,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9
    .byte $2A,$AA,$9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03
    .byte $E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8
    .byte $B9,$2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03
    .byte $A9,$01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D
    .byte $A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00
    .byte $03,$E8,$A9,$01,$A8,$B9,$2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9
    .byte $2A,$AA,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$2A,$AA,$9D,$00,$03,$E8
    .byte $86,$2D,$60,$00,$13
SpawnBasket:
; object type 1 at X $28, Y $50, hit class 2, slots 1-3; touched by the ball with gauge level 3 ($059D) it counts a hit ($05A0, sound $10, UpdateRecord), otherwise sound $14
    LDA #$01                    ; AA2C
    STA $0C02                   ; AA2E
    LDA #$00                    ; AA31
    STA $0C03                   ; AA33
    LDA #$00                    ; AA36
    STA $0C04                   ; AA38
    LDA #$00                    ; AA3B
    STA $0C05                   ; AA3D
    LDA #$50                    ; AA40
    STA $0C06                   ; AA42
    LDA #$00                    ; AA45
    STA $0C07                   ; AA47
    LDA #$28                    ; AA4A
    STA $0C08                   ; AA4C
    LDA #$00                    ; AA4F
    STA $0C09                   ; AA51
    LDA #$02                    ; AA54
    STA $0C0A                   ; AA56
    LDA #$00                    ; AA59
    STA $0C0B                   ; AA5B
    LDA #$FF                    ; AA5E
    STA $0C0C                   ; AA60
    LDA #$00                    ; AA63
    STA $0C0D                   ; AA65
    LDA #$06                    ; AA68
    STA $0C0E                   ; AA6A
    LDA #$08                    ; AA6D
    STA $0C0F                   ; AA6F
    LDA #$2A                    ; AA72
    STA $0C10                   ; AA74
    LDA #$00                    ; AA77
    STA $0C11                   ; AA79
    LDA #$02                    ; AA7C
    STA $04                     ; AA7E
    LDA #$0C                    ; AA80
    STA $05                     ; AA82
    JSR EmptyRoutine            ; AA84
    JSR SpawnObjectSlots1to3    ; AA87
    RTS                         ; AA8A
SpawnBall:
; object type 2 at X $88, Y $70, hit class 3, slot 4; its handler follows the path for spot $059A and gauge level $059D (IndexWordTable)
    LDA #$02                    ; AA8B
    STA $0C02                   ; AA8D
    LDA #$00                    ; AA90
    STA $0C03                   ; AA92
    LDA #$00                    ; AA95
    STA $0C04                   ; AA97
    LDA #$00                    ; AA9A
    STA $0C05                   ; AA9C
    LDA #$70                    ; AA9F
    STA $0C06                   ; AAA1
    LDA #$00                    ; AAA4
    STA $0C07                   ; AAA6
    LDA #$88                    ; AAA9
    STA $0C08                   ; AAAB
    LDA #$00                    ; AAAE
    STA $0C09                   ; AAB0
    LDA #$03                    ; AAB3
    STA $0C0A                   ; AAB5
    LDA #$00                    ; AAB8
    STA $0C0B                   ; AABA
    LDA #$FF                    ; AABD
    STA $0C0C                   ; AABF
    LDA #$00                    ; AAC2
    STA $0C0D                   ; AAC4
    LDA #$06                    ; AAC7
    STA $0C0E                   ; AAC9
    LDA #$08                    ; AACC
    STA $0C0F                   ; AACE
    LDA #$2A                    ; AAD1
    STA $0C10                   ; AAD3
    LDA #$00                    ; AAD6
    STA $0C11                   ; AAD8
    LDA #$02                    ; AADB
    STA $04                     ; AADD
    LDA #$0C                    ; AADF
    STA $05                     ; AAE1
    JSR EmptyRoutine            ; AAE3
    JSR SpawnObjectSlot4        ; AAE6
    RTS                         ; AAE9
SpawnPowerGauge:
; object type 3 at X $E0, Y $18, slots 1-3; its handler copies its frame to the gauge level $059D
    LDA #$03                    ; AAEA
    STA $0C02                   ; AAEC
    LDA #$00                    ; AAEF
    STA $0C03                   ; AAF1
    LDA #$00                    ; AAF4
    STA $0C04                   ; AAF6
    LDA #$00                    ; AAF9
    STA $0C05                   ; AAFB
    LDA #$18                    ; AAFE
    STA $0C06                   ; AB00
    LDA #$00                    ; AB03
    STA $0C07                   ; AB05
    LDA #$E0                    ; AB08
    STA $0C08                   ; AB0A
    LDA #$00                    ; AB0D
    STA $0C09                   ; AB0F
    LDA #$00                    ; AB12
    STA $0C0A                   ; AB14
    LDA #$00                    ; AB17
    STA $0C0B                   ; AB19
    LDA #$FF                    ; AB1C
    STA $0C0C                   ; AB1E
    LDA #$00                    ; AB21
    STA $0C0D                   ; AB23
    LDA #$06                    ; AB26
    STA $0C0E                   ; AB28
    LDA #$08                    ; AB2B
    STA $0C0F                   ; AB2D
    LDA #$2A                    ; AB30
    STA $0C10                   ; AB32
    LDA #$00                    ; AB35
    STA $0C11                   ; AB37
    LDA #$02                    ; AB3A
    STA $04                     ; AB3C
    LDA #$0C                    ; AB3E
    STA $05                     ; AB40
    JSR EmptyRoutine            ; AB42
    JSR SpawnObjectSlots1to3    ; AB45
    RTS                         ; AB48
DrawTimeDigits:
; the time $059F divided by 10 (16-bit loop): two digit sprites at X $48/$50, Y $E0
    LDA #$08                    ; AB49
    STA Addr8000Bank            ; AB4B
    JSR MapRom8000              ; AB4D
    LDA #$80                    ; AB50
    STA $00                     ; AB52
    LDA #$00                    ; AB54
    STA $01                     ; AB56
    LDA #$4A                    ; AB58
    STA $0C10                   ; AB5A
    JSR SetSpriteChrBanks       ; AB5D
    LDA #$4C                    ; AB60
    STA $04                     ; AB62
    LDA #$9F                    ; AB64
    STA $05                     ; AB66
    JSR LoadPaletteBlocks       ; AB68
    LDA #$E0                    ; AB6B
    STA $0C06                   ; AB6D
    LDA #$48                    ; AB70
    STA $0C08                   ; AB72
    LDA #$00                    ; AB75
    STA $0C0B                   ; AB77
    LDA #$4A                    ; AB7A
    STA $0C10                   ; AB7C
    LDA $059F                   ; AB7F
    STA $00                     ; AB82
    LDA #$00                    ; AB84
    STA $01                     ; AB86
    LDA #$0A                    ; AB88
    STA $05                     ; AB8A
    LDA #$00                    ; AB8C
    STA $04                     ; AB8E
    LDY #$10                    ; AB90
    CLC                         ; AB92
    ROL $00                     ; AB93
    ROL $01                     ; AB95
B13B_AB97:
    ROL $04                     ; AB97
    BCS B13B_ABA1               ; AB99
    LDA $04                     ; AB9B
    CMP $05                     ; AB9D
    BCC B13B_ABA8               ; AB9F
B13B_ABA1:
    LDA $04                     ; ABA1
    SBC $05                     ; ABA3
    STA $04                     ; ABA5
    SEC                         ; ABA7
B13B_ABA8:
    ROL $00                     ; ABA8
    ROL $01                     ; ABAA
    DEY                         ; ABAC
    BNE B13B_AB97               ; ABAD
    LDY $00                     ; ABAF
    LDA B13B_AC26,Y             ; ABB1
    JSR DrawSpriteByIndex       ; ABB4
    LDA #$08                    ; ABB7
    STA Addr8000Bank            ; ABB9
    JSR MapRom8000              ; ABBB
    LDA #$80                    ; ABBE
    STA $00                     ; ABC0
    LDA #$00                    ; ABC2
    STA $01                     ; ABC4
    LDA #$4A                    ; ABC6
    STA $0C10                   ; ABC8
    JSR SetSpriteChrBanks       ; ABCB
    LDA #$4C                    ; ABCE
    STA $04                     ; ABD0
    LDA #$9F                    ; ABD2
    STA $05                     ; ABD4
    JSR LoadPaletteBlocks       ; ABD6
    LDA #$E0                    ; ABD9
    STA $0C06                   ; ABDB
    LDA #$50                    ; ABDE
    STA $0C08                   ; ABE0
    LDA #$00                    ; ABE3
    STA $0C0B                   ; ABE5
    LDA #$4A                    ; ABE8
    STA $0C10                   ; ABEA
    LDA $059F                   ; ABED
    STA $00                     ; ABF0
    LDA #$00                    ; ABF2
    STA $01                     ; ABF4
    LDA #$0A                    ; ABF6
    STA $05                     ; ABF8
    LDA #$00                    ; ABFA
    STA $04                     ; ABFC
    LDY #$10                    ; ABFE
    CLC                         ; AC00
    ROL $00                     ; AC01
    ROL $01                     ; AC03
B13B_AC05:
    ROL $04                     ; AC05
    BCS B13B_AC0F               ; AC07
    LDA $04                     ; AC09
    CMP $05                     ; AC0B
    BCC B13B_AC16               ; AC0D
B13B_AC0F:
    LDA $04                     ; AC0F
    SBC $05                     ; AC11
    STA $04                     ; AC13
    SEC                         ; AC15
B13B_AC16:
    ROL $00                     ; AC16
    ROL $01                     ; AC18
    DEY                         ; AC1A
    BNE B13B_AC05               ; AC1B
    LDY $04                     ; AC1D
    LDA B13B_AC26,Y             ; AC1F
    JSR DrawSpriteByIndex       ; AC22
    RTS                         ; AC25
B13B_AC26:
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
DrawHitDigits:
; the hits $05A0 as two digit sprites at X $80/$88, Y $E0
    LDA #$08                    ; AC30
    STA Addr8000Bank            ; AC32
    JSR MapRom8000              ; AC34
    LDA #$80                    ; AC37
    STA $00                     ; AC39
    LDA #$00                    ; AC3B
    STA $01                     ; AC3D
    LDA #$4A                    ; AC3F
    STA $0C10                   ; AC41
    JSR SetSpriteChrBanks       ; AC44
    LDA #$4C                    ; AC47
    STA $04                     ; AC49
    LDA #$9F                    ; AC4B
    STA $05                     ; AC4D
    JSR LoadPaletteBlocks       ; AC4F
    LDA #$E0                    ; AC52
    STA $0C06                   ; AC54
    LDA #$80                    ; AC57
    STA $0C08                   ; AC59
    LDA #$00                    ; AC5C
    STA $0C0B                   ; AC5E
    LDA #$4A                    ; AC61
    STA $0C10                   ; AC63
    LDA $05A0                   ; AC66
    STA $00                     ; AC69
    LDA #$00                    ; AC6B
    STA $01                     ; AC6D
    LDA #$0A                    ; AC6F
    STA $05                     ; AC71
    LDA #$00                    ; AC73
    STA $04                     ; AC75
    LDY #$10                    ; AC77
    CLC                         ; AC79
    ROL $00                     ; AC7A
    ROL $01                     ; AC7C
B13B_AC7E:
    ROL $04                     ; AC7E
    BCS B13B_AC88               ; AC80
    LDA $04                     ; AC82
    CMP $05                     ; AC84
    BCC B13B_AC8F               ; AC86
B13B_AC88:
    LDA $04                     ; AC88
    SBC $05                     ; AC8A
    STA $04                     ; AC8C
    SEC                         ; AC8E
B13B_AC8F:
    ROL $00                     ; AC8F
    ROL $01                     ; AC91
    DEY                         ; AC93
    BNE B13B_AC7E               ; AC94
    LDY $00                     ; AC96
    LDA B13B_AC26,Y             ; AC98
    JSR DrawSpriteByIndex       ; AC9B
    LDA #$08                    ; AC9E
    STA Addr8000Bank            ; ACA0
    JSR MapRom8000              ; ACA2
    LDA #$80                    ; ACA5
    STA $00                     ; ACA7
    LDA #$00                    ; ACA9
    STA $01                     ; ACAB
    LDA #$4A                    ; ACAD
    STA $0C10                   ; ACAF
    JSR SetSpriteChrBanks       ; ACB2
    LDA #$4C                    ; ACB5
    STA $04                     ; ACB7
    LDA #$9F                    ; ACB9
    STA $05                     ; ACBB
    JSR LoadPaletteBlocks       ; ACBD
    LDA #$E0                    ; ACC0
    STA $0C06                   ; ACC2
    LDA #$88                    ; ACC5
    STA $0C08                   ; ACC7
    LDA #$00                    ; ACCA
    STA $0C0B                   ; ACCC
    LDA #$4A                    ; ACCF
    STA $0C10                   ; ACD1
    LDA $05A0                   ; ACD4
    STA $00                     ; ACD7
    LDA #$00                    ; ACD9
    STA $01                     ; ACDB
    LDA #$0A                    ; ACDD
    STA $05                     ; ACDF
    LDA #$00                    ; ACE1
    STA $04                     ; ACE3
    LDY #$10                    ; ACE5
    CLC                         ; ACE7
    ROL $00                     ; ACE8
    ROL $01                     ; ACEA
B13B_ACEC:
    ROL $04                     ; ACEC
    BCS B13B_ACF6               ; ACEE
    LDA $04                     ; ACF0
    CMP $05                     ; ACF2
    BCC B13B_ACFD               ; ACF4
B13B_ACF6:
    LDA $04                     ; ACF6
    SBC $05                     ; ACF8
    STA $04                     ; ACFA
    SEC                         ; ACFC
B13B_ACFD:
    ROL $00                     ; ACFD
    ROL $01                     ; ACFF
    DEY                         ; AD01
    BNE B13B_ACEC               ; AD02
    LDY $04                     ; AD04
    LDA B13B_AC26,Y             ; AD06
    JSR DrawSpriteByIndex       ; AD09
    RTS                         ; AD0C
DrawRecordDigits:
; the record $05A1 as two digit sprites at X $D0/$D8, Y $E0
    LDA #$08                    ; AD0D
    STA Addr8000Bank            ; AD0F
    JSR MapRom8000              ; AD11
    LDA #$80                    ; AD14
    STA $00                     ; AD16
    LDA #$00                    ; AD18
    STA $01                     ; AD1A
    LDA #$4A                    ; AD1C
    STA $0C10                   ; AD1E
    JSR SetSpriteChrBanks       ; AD21
    LDA #$4C                    ; AD24
    STA $04                     ; AD26
    LDA #$9F                    ; AD28
    STA $05                     ; AD2A
    JSR LoadPaletteBlocks       ; AD2C
    LDA #$E0                    ; AD2F
    STA $0C06                   ; AD31
    LDA #$D0                    ; AD34
    STA $0C08                   ; AD36
    LDA #$00                    ; AD39
    STA $0C0B                   ; AD3B
    LDA #$4A                    ; AD3E
    STA $0C10                   ; AD40
    LDA $05A1                   ; AD43
    STA $00                     ; AD46
    LDA #$00                    ; AD48
    STA $01                     ; AD4A
    LDA #$0A                    ; AD4C
    STA $05                     ; AD4E
    LDA #$00                    ; AD50
    STA $04                     ; AD52
    LDY #$10                    ; AD54
    CLC                         ; AD56
    ROL $00                     ; AD57
    ROL $01                     ; AD59
B13B_AD5B:
    ROL $04                     ; AD5B
    BCS B13B_AD65               ; AD5D
    LDA $04                     ; AD5F
    CMP $05                     ; AD61
    BCC B13B_AD6C               ; AD63
B13B_AD65:
    LDA $04                     ; AD65
    SBC $05                     ; AD67
    STA $04                     ; AD69
    SEC                         ; AD6B
B13B_AD6C:
    ROL $00                     ; AD6C
    ROL $01                     ; AD6E
    DEY                         ; AD70
    BNE B13B_AD5B               ; AD71
    LDY $00                     ; AD73
    LDA B13B_AC26,Y             ; AD75
    JSR DrawSpriteByIndex       ; AD78
    LDA #$08                    ; AD7B
    STA Addr8000Bank            ; AD7D
    JSR MapRom8000              ; AD7F
    LDA #$80                    ; AD82
    STA $00                     ; AD84
    LDA #$00                    ; AD86
    STA $01                     ; AD88
    LDA #$4A                    ; AD8A
    STA $0C10                   ; AD8C
    JSR SetSpriteChrBanks       ; AD8F
    LDA #$4C                    ; AD92
    STA $04                     ; AD94
    LDA #$9F                    ; AD96
    STA $05                     ; AD98
    JSR LoadPaletteBlocks       ; AD9A
    LDA #$E0                    ; AD9D
    STA $0C06                   ; AD9F
    LDA #$D8                    ; ADA2
    STA $0C08                   ; ADA4
    LDA #$00                    ; ADA7
    STA $0C0B                   ; ADA9
    LDA #$4A                    ; ADAC
    STA $0C10                   ; ADAE
    LDA $05A1                   ; ADB1
    STA $00                     ; ADB4
    LDA #$00                    ; ADB6
    STA $01                     ; ADB8
    LDA #$0A                    ; ADBA
    STA $05                     ; ADBC
    LDA #$00                    ; ADBE
    STA $04                     ; ADC0
    LDY #$10                    ; ADC2
    CLC                         ; ADC4
    ROL $00                     ; ADC5
    ROL $01                     ; ADC7
B13B_ADC9:
    ROL $04                     ; ADC9
    BCS B13B_ADD3               ; ADCB
    LDA $04                     ; ADCD
    CMP $05                     ; ADCF
    BCC B13B_ADDA               ; ADD1
B13B_ADD3:
    LDA $04                     ; ADD3
    SBC $05                     ; ADD5
    STA $04                     ; ADD7
    SEC                         ; ADD9
B13B_ADDA:
    ROL $00                     ; ADDA
    ROL $01                     ; ADDC
    DEY                         ; ADDE
    BNE B13B_ADC9               ; ADDF
    LDY $04                     ; ADE1
    LDA B13B_AC26,Y             ; ADE3
    JSR DrawSpriteByIndex       ; ADE6
    RTS                         ; ADE9
UpdateTimer:
; TickTimer
    JSR TickTimer               ; ADEA
    RTS                         ; ADED
TickTimer:
; every 60 frames ($059E) DecrementTime
    LDA $059E                   ; ADEE
    CLC                         ; ADF1
    ADC #$01                    ; ADF2
    STA $059E                   ; ADF4
    LDA $059E                   ; ADF7
    CMP #$3C                    ; ADFA
    BCS B13B_ADFF               ; ADFC
    RTS                         ; ADFE
B13B_ADFF:
    LDA #$00                    ; ADFF
    STA $059E                   ; AE01
    JSR DecrementTime           ; AE04
    RTS                         ; AE07
DecrementTime:
; time $059F - 1; at 0 goes to State44 and StartRoundEndDelay
    LDA $059F                   ; AE08
    CMP #$00                    ; AE0B
    BEQ B13B_AE19               ; AE0D
    LDA $059F                   ; AE0F
    SEC                         ; AE12
    SBC #$01                    ; AE13
    STA $059F                   ; AE15
    RTS                         ; AE18
B13B_AE19:
    LDA #$44                    ; AE19
    JSR SetStateMajor           ; AE1B
    JSR StartRoundEndDelay      ; AE1E
    RTS                         ; AE21
    .incbin "baserom.bin", $276E22, $11DE   ; 0% read by CPU
