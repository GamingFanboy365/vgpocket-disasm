; Paddle Ball -- bank $0DE, file $1BC000-$1BDFFF, CPU $C000-$DFFF
; code 5393 bytes, CPU data 1348, graphics 6, untouched 1789
.segment "BANK_0DE"

    .byte $0E
LC001:
    .addr LC011                 ; C001
    .addr LC09D                 ; C003
    .addr LC129                 ; C005
    .addr LC1B5                 ; C007
    .addr LC241                 ; C009
    .addr LC2CD                 ; C00B
    .addr LC359                 ; C00D
    .addr LC3E5                 ; C00F
LC011:
    .byte $00,$02,$10,$0F,$00,$02,$00,$00,$00,$00
    .addr LC01D                 ; C01B
LC01D:
    .byte $0E,$00,$12,$00,$21,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2A,$00,$20,$00,$16,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $08,$00,$18,$00,$27,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $24,$00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC09D:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$01,$00
    .addr LC0A9                 ; C0A7
LC0A9:
    .byte $0E,$00,$12,$00,$21,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $16,$00,$07,$00,$20,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $18,$00,$27,$00,$28,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00
LC101:
    .byte $20
LC102:
    .byte $00,$20,$00,$20,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00
LC129:
    .byte $00,$02,$10,$0F,$08,$0A,$00,$00,$02,$00
    .addr LC135                 ; C133
LC135:
    .byte $0E,$00,$12,$00,$21,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$2A,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $07,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $28,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC1B5:
    .byte $00,$02,$10,$0F,$0C,$0E,$00,$00,$03,$00
    .addr LC1C1                 ; C1BF
LC1C1:
    .byte $0E,$00,$12,$00,$21,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$2A,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $07,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $28,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC241:
    .byte $00,$02,$10,$0F,$10,$12,$00,$00,$04,$00
    .addr LC24D                 ; C24B
LC24D:
    .byte $0E,$00,$12,$00,$21,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$2A,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $07,$00,$08,$00,$18,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $14,$00,$28,$00,$0C,$00,$24,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC2CD:
    .byte $00,$02,$10,$0F,$14,$16,$00,$00,$05,$00
    .addr LC2D9                 ; C2D7
LC2D9:
    .byte $0E,$00,$12,$00,$21,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $2A,$00,$0C,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $07,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $28,$00,$38,$00,$24,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC359:
    .byte $00,$02,$10,$0F,$18,$1A,$00,$00,$06,$00
    .addr LC365                 ; C363
LC365:
    .byte $0E,$00,$12,$00,$21,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$20,$00,$16,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $08,$00,$18,$00,$27,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $24,$00,$28,$00,$38,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC3E5:
    .byte $00,$02,$10,$0F,$1C,$1E,$00,$00,$07,$00
    .addr LC3F1                 ; C3EF
LC3F1:
    .byte $0E,$00,$12,$00,$21,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$2A,$00,$20,$00,$16,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $07,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $14,$00,$28,$00,$0C,$00,$24,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC471:
; data region $1BC471-$1BC47A (table): bank 0DE: map table at $C471 (one word, to the record $C473: bank $00, $2010 bits $12, header $8001, then $00 $90 $01 $90), read by LoadMap (LDA $C471,Y / $C472,Y at $EB5E, Y = 2 x MapNumber); LoadMap's only caller, $E4BB, is never called
    .addr LC473                 ; C471
LC473:
    .byte $00,$12
    .addr $8001                 ; C475
    .byte $00,$90,$01,$90
GameMain:
; Reg2010 shadow $48, SetSprites8x8, bank $0D at $A000, InitGameVars, EmptyRoutine, RunGame, again
    LDA #$48                    ; C47B
    STA Reg2010_Shadow          ; C47D
    LDA #$00                    ; C47F
    STA Reg4106_Shadow          ; C481
    JSR SetSprites8x8           ; C483
    LDA #$0D                    ; C486
    STA AddrA000Bank            ; C488
    JSR MapRomA000              ; C48A
    JSR InitGameVars            ; C48D
    JSR EmptyRoutine            ; C490
    JSR RunGame                 ; C493
    JMP GameMain                ; C496
; data region $1BC499-$1BC499 (unused): bank 0DE $C499: RTS after JMP GameMain at $C496; no branch or jump reaches it
    .byte $60
InitGameVars:
; level $0602 = 0, flags cleared, the five ball positions ($0623/$0624 ...) at ($48,$23)
    LDA #$00                    ; C49A
    STA Level                   ; C49C
    LDA #$00                    ; C49F
    STA SinglePaddleLayout      ; C4A1
    LDA #$00                    ; C4A4
    STA PaddleLayout1           ; C4A6
    LDA #$00                    ; C4A9
    STA PaddleLayout2           ; C4AB
    LDA #$00                    ; C4AE
    STA PaddleLayout3           ; C4B0
    LDA #$00                    ; C4B3
    STA LevelCleared            ; C4B5
    LDA #$00                    ; C4B8
    STA Unused0603              ; C4BA
    STA Unused0604              ; C4BD
    LDA #$00                    ; C4C0
    STA BallsLanded             ; C4C2
    LDA #$48                    ; C4C5
    STA Ball1X                  ; C4C7
    STA Ball2X                  ; C4CA
    STA Ball3X                  ; C4CD
    STA Ball4X                  ; C4D0
    STA Ball5X                  ; C4D3
    LDA #$23                    ; C4D6
    STA Ball1Y                  ; C4D8
    STA Ball2Y                  ; C4DB
    STA Ball3Y                  ; C4DE
    STA Ball4Y                  ; C4E1
    STA Ball5Y                  ; C4E4
    LDA #$00                    ; C4E7
    STA TaskBannerNumber        ; C4E9
    LDA #$00                    ; C4EC
    STA BannerTimer             ; C4EE
    LDA #$02                    ; C4F1
    STA PaddlePosition          ; C4F3
    LDA #$00                    ; C4F6
    STA BallAnimFrame           ; C4F8
    LDA #$00                    ; C4FB
    STA BallX                   ; C4FD
    LDA #$00                    ; C500
    STA BallY                   ; C502
    LDA #$00                    ; C505
    STA Unused060C              ; C507
    LDA #$00                    ; C50A
    STA Unused060D              ; C50C
    LDA #$00                    ; C50F
    STA Unused060E              ; C511
    LDA #$00                    ; C514
    STA Unused060F              ; C516
    LDA #$00                    ; C519
    STA BallAnimTimer           ; C51B
    LDA #$00                    ; C51E
    STA Unused0611              ; C520
    LDA #$00                    ; C523
    STA Unused0612              ; C525
    LDA #$00                    ; C528
    STA BallPathStep            ; C52A
    LDA #$00                    ; C52D
    STA PathTarget              ; C52F
    LDA #$00                    ; C532
    STA PathCommand             ; C534
    LDA #$00                    ; C537
    STA CatchSpriteIndex        ; C539
    LDA #$00                    ; C53C
    STA PathSetOffset           ; C53E
    LDA #$00                    ; C541
    STA Unused0618              ; C543
    LDA #$00                    ; C546
    STA Unused0619              ; C548
    LDA #$00                    ; C54B
    STA Unused061B              ; C54D
    LDA #$00                    ; C550
    STA Unused061C              ; C552
    LDA #$00                    ; C555
    STA NoMiddlePaddle          ; C557
    LDA #$00                    ; C55A
    STA SecondPaddlePosition    ; C55C
    LDA #$00                    ; C55F
    STA ReleaseTimer            ; C561
    STA Unused0633              ; C564
    STA Unused0633+1            ; C567
    STA Unused0633+2            ; C56A
    STA Unused0633+3            ; C56D
LC570:
    LDA #$00                    ; C570
LC572:
    STA BallInUse               ; C572
    STA BallInUse+1             ; C575
    STA BallInUse+2             ; C578
    STA BallInUse+3             ; C57B
    STA Ball5InUse              ; C57E
    LDA #$00                    ; C581
    STA Ball1Step               ; C583
    STA Ball2Step               ; C586
    STA Ball3Step               ; C589
    STA Ball4Step               ; C58C
    STA Ball5Step               ; C58F
    LDA #$00                    ; C592
    STA BallsReleased           ; C594
    STA ReleaseGroup            ; C597
    LDA #$00                    ; C59A
    STA CurBallColour           ; C59C
    LDA #$00                    ; C59F
    STA BallColour              ; C5A1
    STA BallColour+1            ; C5A4
    STA BallColour+2            ; C5A7
    STA BallColour+3            ; C5AA
    STA BallColour+4            ; C5AD
    STA ColourPattern           ; C5B0
    LDA #$00                    ; C5B3
    STA UnusedBinBytes          ; C5B5
    STA UnusedBinBytes+1        ; C5B8
    STA UnusedBinBytes+2        ; C5BB
    STA UnusedBinBytes+3        ; C5BE
    STA UnusedBinBytes+4        ; C5C1
    LDA #$00                    ; C5C4
    STA Unused0655              ; C5C6
    LDA #$00                    ; C5C9
    STA CatchOnes               ; C5CB
    STA CatchOnes               ; C5CE
    LDA #$00                    ; C5D1
    STA ClearDelay              ; C5D3
    STA Level                   ; C5D6
    RTS                         ; C5D9
    LDA #$00                    ; C5DA
    STA StageStartScrollY       ; C5DC
    LDA #$00                    ; C5DE
    STA StageStartScrollX       ; C5E0
    LDA #$00                    ; C5E2
    JSR LoadStageNumber         ; C5E4
    LDA #$00                    ; C5E7
    STA Addr8000Bank            ; C5E9
    JSR MapRom8000              ; C5EB
    LDA #$00                    ; C5EE
    STA $00                     ; C5F0
    LDA #$00                    ; C5F2
    STA $01                     ; C5F4
    LDA #$0C                    ; C5F6
    STA SprChrSetup             ; C5F8
    JSR SetSpriteChrBanks       ; C5FA
    LDA #$2F                    ; C5FD
    STA $04                     ; C5FF
    LDA #$87                    ; C601
    STA $05                     ; C603
    JSR LoadPaletteBlocks       ; C605
    JSR ScreenOn                ; C608
LC60B:
    JSR JmpClrACTFun            ; C60B
    JSR JmpBiosKeyFun           ; C60E
    JSR EndFrame                ; C611
    LDA PadPressed              ; C614
    AND #$80                    ; C616
    BNE LC61D                   ; C618
    JMP LC60B                   ; C61A
LC61D:
    JSR ScreenOff               ; C61D
    RTS                         ; C620
    LDA #$00                    ; C621
    STA StageStartScrollY       ; C623
    LDA #$00                    ; C625
    STA StageStartScrollX       ; C627
    LDA #$00                    ; C629
    JSR LoadStageNumber         ; C62B
    JSR ScreenOn                ; C62E
LC631:
    JSR JmpClrACTFun            ; C631
    JSR JmpBiosKeyFun           ; C634
    LDA PadPressed              ; C637
    AND #$80                    ; C639
    BEQ LC673                   ; C63B
    LDA #$4A                    ; C63D
    STA $04                     ; C63F
    LDA #$03                    ; C641
    STA $05                     ; C643
    LDA #$0A                    ; C645
    STA $02                     ; C647
    LDA #$00                    ; C649
    STA $03                     ; C64B
    LDA #$08                    ; C64D
    STA $06                     ; C64F
    LDA #$02                    ; C651
    STA $07                     ; C653
    JSR QueueScreenBlock        ; C655
    LDA #$4A                    ; C658
    STA $04                     ; C65A
    LDA #$03                    ; C65C
    STA $05                     ; C65E
    LDA #$0A                    ; C660
    STA $02                     ; C662
    LDA #$00                    ; C664
    STA $03                     ; C666
    LDA #$08                    ; C668
    STA $06                     ; C66A
    LDA #$02                    ; C66C
    STA $07                     ; C66E
    JSR QueueScreenBlock_2      ; C670
LC673:
    JSR EndFrame                ; C673
    LDA PadPressed              ; C676
    AND #$80                    ; C678
    BNE LC67F                   ; C67A
    JMP LC631                   ; C67C
LC67F:
    JSR ScreenOff               ; C67F
    RTS                         ; C682
EmptyRoutine:
; a lone RTS, called from GameMain
    RTS                         ; C683
RunGame:
; StartLevel, sound 2, then the frame loop: Left/Right/Up/Down set the paddle position $0608 (0, 1, 2), balls moved and drawn, EndFrame
    JSR StartLevel              ; C684
    JSR ShowTaskBanner          ; C687
    LDA #$02                    ; C68A
    STA SndRequest              ; C68C
RunGameFrameLoop:
; top of RunGame's frame loop (JMP from its end at $C8FD): JmpClrACTFun, paddles, balls, pause test
    JSR JmpClrACTFun            ; C68F
    LDA SinglePaddleLayout      ; C692
    CMP #$01                    ; C695
    BNE LC69C                   ; C697
    JSR DrawPaddle              ; C699
LC69C:
    LDA PaddleLayout1           ; C69C
    CMP #$01                    ; C69F
    BNE LC6A6                   ; C6A1
    JSR DrawPaddlesLayout1      ; C6A3
LC6A6:
    LDA PaddleLayout2           ; C6A6
    CMP #$01                    ; C6A9
    BNE LC6B0                   ; C6AB
    JSR DrawPaddlesLayout2      ; C6AD
LC6B0:
    LDA PaddleLayout3           ; C6B0
    CMP #$01                    ; C6B3
    BNE LC6BA                   ; C6B5
    JSR DrawPaddlesLayout3      ; C6B7
LC6BA:
    JSR JmpBiosKeyFun           ; C6BA
    LDA PadPressed              ; C6BD
    AND #$02                    ; C6BF
    BEQ LC6CB                   ; C6C1
    LDA #$00                    ; C6C3
    STA PaddlePosition          ; C6C5
    STA SecondPaddlePosition    ; C6C8
LC6CB:
    LDA PadPressed              ; C6CB
    AND #$01                    ; C6CD
    BEQ LC6D9                   ; C6CF
    LDA #$01                    ; C6D1
    STA PaddlePosition          ; C6D3
    STA SecondPaddlePosition    ; C6D6
LC6D9:
    LDA NoMiddlePaddle          ; C6D9
    CMP #$00                    ; C6DC
    BNE LC6F6                   ; C6DE
    LDA PadPressed              ; C6E0
    AND #$08                    ; C6E2
    BEQ LC6EB                   ; C6E4
    LDA #$02                    ; C6E6
    STA PaddlePosition          ; C6E8
LC6EB:
    LDA PadPressed              ; C6EB
    AND #$04                    ; C6ED
    BEQ LC6F6                   ; C6EF
    LDA #$02                    ; C6F1
    STA PaddlePosition          ; C6F3
LC6F6:
    JSR ReleaseBallOnTimer      ; C6F6
    LDA BallInUse               ; C6F9
    CMP #$01                    ; C6FC
    BNE LC74D                   ; C6FE
    LDA Ball1Step               ; C700
    STA BallPathStep            ; C703
    LDA Ball1X                  ; C706
    STA BallX                   ; C709
    LDA Ball1Y                  ; C70C
    STA BallY                   ; C70F
    LDA BallColour              ; C712
    STA CurBallColour           ; C715
    JSR DrawBall                ; C718
    LDA BallX                   ; C71B
    STA Ball1X                  ; C71E
    LDA BallY                   ; C721
    STA Ball1Y                  ; C724
    CMP #$DF                    ; C727
    BNE LC747                   ; C729
    LDA #$00                    ; C72B
    STA Ball1Step               ; C72D
    LDA #$00                    ; C730
    STA BallInUse               ; C732
    LDA #$00                    ; C735
    STA CurBallColour           ; C737
    LDA #$48                    ; C73A
    STA Ball1X                  ; C73C
    LDA #$23                    ; C73F
    STA Ball1Y                  ; C741
    JMP LC74D                   ; C744
LC747:
    LDA BallPathStep            ; C747
    STA Ball1Step               ; C74A
LC74D:
    LDA BallInUse+1             ; C74D
    CMP #$01                    ; C750
    BNE LC7A1                   ; C752
    LDA Ball2Step               ; C754
    STA BallPathStep            ; C757
    LDA Ball2X                  ; C75A
    STA BallX                   ; C75D
    LDA Ball2Y                  ; C760
    STA BallY                   ; C763
    LDA BallColour+1            ; C766
    STA CurBallColour           ; C769
    JSR DrawBall                ; C76C
    LDA BallX                   ; C76F
    STA Ball2X                  ; C772
    LDA BallY                   ; C775
    STA Ball2Y                  ; C778
    CMP #$DF                    ; C77B
    BNE LC79B                   ; C77D
    LDA #$00                    ; C77F
    STA Ball2Step               ; C781
    LDA #$00                    ; C784
    STA BallInUse+1             ; C786
    LDA #$00                    ; C789
    STA CurBallColour           ; C78B
    LDA #$48                    ; C78E
    STA Ball2X                  ; C790
    LDA #$23                    ; C793
    STA Ball2Y                  ; C795
    JMP LC7A1                   ; C798
LC79B:
    LDA BallPathStep            ; C79B
    STA Ball2Step               ; C79E
LC7A1:
    LDA BallInUse+2             ; C7A1
    CMP #$01                    ; C7A4
    BNE LC7F5                   ; C7A6
    LDA Ball3Step               ; C7A8
    STA BallPathStep            ; C7AB
    LDA Ball3X                  ; C7AE
    STA BallX                   ; C7B1
    LDA Ball3Y                  ; C7B4
    STA BallY                   ; C7B7
    LDA BallColour+2            ; C7BA
    STA CurBallColour           ; C7BD
    JSR DrawBall                ; C7C0
    LDA BallX                   ; C7C3
    STA Ball3X                  ; C7C6
    LDA BallY                   ; C7C9
    STA Ball3Y                  ; C7CC
    CMP #$DF                    ; C7CF
    BNE LC7EF                   ; C7D1
    LDA #$00                    ; C7D3
    STA Ball3Step               ; C7D5
    LDA #$00                    ; C7D8
    STA BallInUse+2             ; C7DA
    LDA #$00                    ; C7DD
    STA CurBallColour           ; C7DF
    LDA #$48                    ; C7E2
    STA Ball3X                  ; C7E4
    LDA #$23                    ; C7E7
    STA Ball3Y                  ; C7E9
    JMP LC7F5                   ; C7EC
LC7EF:
    LDA BallPathStep            ; C7EF
    STA Ball3Step               ; C7F2
LC7F5:
    LDA BallInUse+3             ; C7F5
    CMP #$01                    ; C7F8
    BNE LC849                   ; C7FA
    LDA Ball4Step               ; C7FC
    STA BallPathStep            ; C7FF
    LDA Ball4X                  ; C802
    STA BallX                   ; C805
    LDA Ball4Y                  ; C808
    STA BallY                   ; C80B
    LDA BallColour+3            ; C80E
    STA CurBallColour           ; C811
    JSR DrawBall                ; C814
    LDA BallX                   ; C817
    STA Ball4X                  ; C81A
    LDA BallY                   ; C81D
    STA Ball4Y                  ; C820
    CMP #$DF                    ; C823
    BNE LC843                   ; C825
    LDA #$00                    ; C827
    STA Ball4Step               ; C829
    LDA #$00                    ; C82C
    STA BallInUse+3             ; C82E
    LDA #$00                    ; C831
    STA CurBallColour           ; C833
    LDA #$48                    ; C836
    STA Ball4X                  ; C838
    LDA #$23                    ; C83B
    STA Ball4Y                  ; C83D
    JMP LC849                   ; C840
LC843:
    LDA BallPathStep            ; C843
    STA Ball4Step               ; C846
LC849:
    LDA Ball5InUse              ; C849
    CMP #$01                    ; C84C
    BNE LC89D                   ; C84E
    LDA Ball5Step               ; C850
    STA BallPathStep            ; C853
    LDA Ball5X                  ; C856
    STA BallX                   ; C859
    LDA Ball5Y                  ; C85C
    STA BallY                   ; C85F
    LDA BallColour+4            ; C862
    STA CurBallColour           ; C865
    JSR DrawBall                ; C868
    LDA BallX                   ; C86B
    STA Ball5X                  ; C86E
    LDA BallY                   ; C871
    STA Ball5Y                  ; C874
    CMP #$DF                    ; C877
    BNE LC897                   ; C879
    LDA #$00                    ; C87B
    STA Ball5Step               ; C87D
    LDA #$00                    ; C880
    STA Ball5InUse              ; C882
    LDA #$00                    ; C885
    STA CurBallColour           ; C887
    LDA #$48                    ; C88A
    STA Ball5X                  ; C88C
    LDA #$23                    ; C88F
    STA Ball5Y                  ; C891
    JMP LC89D                   ; C894
LC897:
    LDA BallPathStep            ; C897
    STA Ball5Step               ; C89A
LC89D:
    JSR UpdateTaskStatus        ; C89D
    INC BallAnimTimer           ; C8A0
    LDA BallAnimTimer           ; C8A3
    CMP #$05                    ; C8A6
    BNE LC8BE                   ; C8A8
    LDA #$00                    ; C8AA
    STA BallAnimTimer           ; C8AC
    INC BallAnimFrame           ; C8AF
    LDA BallAnimFrame           ; C8B2
    CMP #$03                    ; C8B5
    BNE LC8BE                   ; C8B7
    LDA #$00                    ; C8B9
    STA BallAnimFrame           ; C8BB
LC8BE:
    JSR EndFrame                ; C8BE
    LDA LevelCleared            ; C8C1
    CMP #$01                    ; C8C4
    BNE LC8E3                   ; C8C6
    LDA #$00                    ; C8C8
    STA LevelCleared            ; C8CA
    LDA Level                   ; C8CD
    CMP #$08                    ; C8D0
    BEQ LC8DD                   ; C8D2
    JSR StartLevel              ; C8D4
    JSR ShowTaskBanner          ; C8D7
    JMP LC8E3                   ; C8DA
LC8DD:
    JSR ShowTaskBanner          ; C8DD
    JSR StartLevel              ; C8E0
LC8E3:
    LDA #$00                    ; C8E3
    STA CurBallColourFlags      ; C8E5
    STA CurBallColourFlags+1    ; C8E8
    STA CurBallColourFlags+2    ; C8EB
    STA CurBallColourFlags+3    ; C8EE
    STA CurBallColourFlags+4    ; C8F1
    LDA PadPressed              ; C8F4
    AND #$10                    ; C8F6
    BEQ LC8FD                   ; C8F8
    JSR WaitWhilePaused         ; C8FA
LC8FD:
    JMP RunGameFrameLoop        ; C8FD
; data region $1BC900-$1BC902 (unused): bank 0DE $C900-$C902: start of a routine nothing calls (LDA $0602 / CMP #$08 / BEQ / JSR $D55C / JSR $D886 / JMP $C68F); no JSR/JMP or word in the game's code points to $C900
    .byte $AD,$02,$06
; data region $1BC903-$1BC903 (unused): bank 0DE $C903: opcode of CMP #$08, the second instruction of the routine at $C900 (LDA $0602 / CMP #$08 / BEQ $C90A / JSR $D55C / JSR $D886 / JMP $C68F), which nothing reaches: it follows JMP $C68F at $C8FD, no JSR/JMP operand or branch from outside gives an instruction address in $C900-$C90F, and no pointer word or lo/hi immediate pair in banks 0D0-0DF gives its entry $C900 (not counted: the byte pairs at 0DE:$DBCF, 0DE:$DC3B, 0DE:$DCBB, 0DE:$DE4F: a $00 byte and the next byte in a table of byte values each followed by $00); the read flag in the log is only the discarded read of the page-crossing BNE at $C9F9; the bytes around it are noted at $C900 and $C904
    .byte $C9
; data region $1BC904-$1BC917 (unused): bank 0DE $C904-$C917: rest of the uncalled routine at $C900 and the routine $C910 (JSR $E4F6 / LDA #$00 / STA $47 / RTS), which nothing calls either
    .byte $08,$F0,$03,$20,$5C,$D5,$20,$86,$D8,$4C,$8F,$C6,$20,$F6,$E4,$A9
    .byte $00,$85,$47,$60
WaitWhilePaused:
; JmpClrACTFun, sprite record $DA85 at ($85,$70), then read the pads each frame until Start is pressed
    JSR JmpClrACTFun            ; C918
    LDA #$00                    ; C91B
    STA Addr8000Bank            ; C91D
    JSR MapRom8000              ; C91F
    LDA LDA85                   ; C922
    LDY #$70                    ; C925
    LDX #$85                    ; C927
    JSR DrawSpriteAt            ; C929
LC92C:
    JSR JmpBiosKeyFun           ; C92C
    JSR EndFrame                ; C92F
    LDA PadPressed              ; C932
    AND #$10                    ; C934
    BNE LC93B                   ; C936
    JMP LC92C                   ; C938
LC93B:
    RTS                         ; C93B
UpdateTaskStatus:
; draws the task label and target sprites ($DA81, $DA82 records; the second depends on levels 3-5), and the catch count = sum of $064B-$064F as two digits at Y $33; after 20 balls ($063D = $14) a count of 16 (levels 3-5) or 17 and up waits $60 frames and sets $063E, else EndGameAndRestart
    LDA #$00                    ; C93C
    STA Addr8000Bank            ; C93E
    JSR MapRom8000              ; C940
    LDA LDA81                   ; C943
    LDY #$23                    ; C946
    LDX #$B4                    ; C948
    JSR DrawSpriteAt            ; C94A
    LDA #$00                    ; C94D
    STA Addr8000Bank            ; C94F
    JSR MapRom8000              ; C951
    LDY #$01                    ; C954
    LDA LDA82,Y                 ; C956
    LDY #$23                    ; C959
    LDX #$CD                    ; C95B
    JSR DrawSpriteAt            ; C95D
    LDA Level                   ; C960
    CMP #$03                    ; C963
    BEQ LC978                   ; C965
    LDA Level                   ; C967
    CMP #$04                    ; C96A
    BEQ LC978                   ; C96C
    LDA Level                   ; C96E
    CMP #$05                    ; C971
    BEQ LC978                   ; C973
    JMP LC98E                   ; C975
LC978:
    LDA #$00                    ; C978
    STA Addr8000Bank            ; C97A
    JSR MapRom8000              ; C97C
    LDY #$02                    ; C97F
    LDA LDA82,Y                 ; C981
    LDY #$23                    ; C984
    LDX #$D5                    ; C986
    JSR DrawSpriteAt            ; C988
    JMP LC9A1                   ; C98B
LC98E:
    LDA #$00                    ; C98E
    STA Addr8000Bank            ; C990
    JSR MapRom8000              ; C992
    LDY #$00                    ; C995
    LDA LDA82,Y                 ; C997
    LDY #$23                    ; C99A
    LDX #$D5                    ; C99C
    JSR DrawSpriteAt            ; C99E
LC9A1:
    LDA BinCatchCount           ; C9A1
    CLC                         ; C9A4
    ADC BinCatchCount+1         ; C9A5
    CLC                         ; C9A8
    ADC BinCatchCount+2         ; C9A9
    CLC                         ; C9AC
    ADC BinCatchCount+3         ; C9AD
    CLC                         ; C9B0
    ADC BinCatchCount+4         ; C9B1
    STA CatchOnes               ; C9B4
    STA CatchTotal              ; C9B7
    CMP #$0A                    ; C9BA
    BCC LC9CC                   ; C9BC
    LDA CatchOnes               ; C9BE
    CLC                         ; C9C1
    SBC #$09                    ; C9C2
    STA CatchOnes               ; C9C4
    LDA #$01                    ; C9C7
    STA CatchTens               ; C9C9
LC9CC:
    LDA #$00                    ; C9CC
    STA Addr8000Bank            ; C9CE
    JSR MapRom8000              ; C9D0
    LDY CatchOnes               ; C9D3
    LDA LDA68,Y                 ; C9D6
    LDY #$33                    ; C9D9
    LDX #$D5                    ; C9DB
    JSR DrawSpriteAt            ; C9DD
    LDA #$00                    ; C9E0
    STA Addr8000Bank            ; C9E2
    JSR MapRom8000              ; C9E4
    LDY CatchTens               ; C9E7
    LDA LDA68,Y                 ; C9EA
    LDY #$33                    ; C9ED
    LDX #$CD                    ; C9EF
    JSR DrawSpriteAt            ; C9F1
    LDA BallsReleased           ; C9F4
    CMP #$0A                    ; C9F7
    BNE LCA03                   ; C9F9
    LDA #$00                    ; C9FB
    STA BallsReleased           ; C9FD
    INC ReleaseGroup            ; CA00
LCA03:
    LDA BallsLanded             ; CA03
    CMP #$14                    ; CA06
    BEQ LCA0D                   ; CA08
    JMP LCABC                   ; CA0A
LCA0D:
    LDA #$00                    ; CA0D
    STA BallsLanded             ; CA0F
    STA BallsReleased           ; CA12
    STA ReleaseGroup            ; CA15
    JSR JmpClrACTFun            ; CA18
    LDA CatchTotal              ; CA1B
    CMP #$14                    ; CA1E
    BNE LCA49                   ; CA20
    LDA #$00                    ; CA22
    STA Addr8000Bank            ; CA24
    JSR MapRom8000              ; CA26
    LDA LDA68                   ; CA29
    LDY #$33                    ; CA2C
    LDX #$D5                    ; CA2E
    JSR DrawSpriteAt            ; CA30
    LDA #$00                    ; CA33
    STA Addr8000Bank            ; CA35
    JSR MapRom8000              ; CA37
    LDY #$02                    ; CA3A
    LDA LDA68,Y                 ; CA3C
    LDY #$33                    ; CA3F
    LDX #$CD                    ; CA41
    JSR DrawSpriteAt            ; CA43
    JMP LCA71                   ; CA46
LCA49:
    LDA #$00                    ; CA49
    STA Addr8000Bank            ; CA4B
    JSR MapRom8000              ; CA4D
    LDY CatchOnes               ; CA50
    LDA LDA68,Y                 ; CA53
    LDY #$33                    ; CA56
    LDX #$D5                    ; CA58
    JSR DrawSpriteAt            ; CA5A
    LDA #$00                    ; CA5D
    STA Addr8000Bank            ; CA5F
    JSR MapRom8000              ; CA61
    LDY CatchTens               ; CA64
    LDA LDA68,Y                 ; CA67
    LDY #$33                    ; CA6A
    LDX #$CD                    ; CA6C
    JSR DrawSpriteAt            ; CA6E
LCA71:
    LDA CatchTens               ; CA71
    CMP #$01                    ; CA74
    BNE LCAB9                   ; CA76
    LDA Level                   ; CA78
    CMP #$03                    ; CA7B
    BEQ LCA90                   ; CA7D
    LDA Level                   ; CA7F
    CMP #$04                    ; CA82
    BEQ LCA90                   ; CA84
    LDA Level                   ; CA86
    CMP #$05                    ; CA89
    BEQ LCA90                   ; CA8B
    JMP LCA9A                   ; CA8D
LCA90:
    LDA CatchOnes               ; CA90
    CMP #$06                    ; CA93
    BCC LCAB9                   ; CA95
    JMP LCAA1                   ; CA97
LCA9A:
    LDA CatchOnes               ; CA9A
    CMP #$07                    ; CA9D
    BCC LCAB9                   ; CA9F
LCAA1:
    LDA ClearDelay              ; CAA1
    CMP #$60                    ; CAA4
    BEQ LCAB1                   ; CAA6
    JSR EndFrame                ; CAA8
    INC ClearDelay              ; CAAB
    JMP LCAA1                   ; CAAE
LCAB1:
    LDA #$01                    ; CAB1
    STA LevelCleared            ; CAB3
    JMP LCABC                   ; CAB6
LCAB9:
    JSR EndGameAndRestart       ; CAB9
LCABC:
    RTS                         ; CABC
ReleaseBallOnTimer:
; every $48 frames (unless $063C = 2): the first free ball slot of five ($062F-$0632, $063A) gets SetNewBallColour, is marked in use, and $063B counts up
    INC ReleaseTimer            ; CABD
    LDA ReleaseTimer            ; CAC0
    CMP #$48                    ; CAC3
    BEQ LCACA                   ; CAC5
    JMP LCB3F                   ; CAC7
LCACA:
    LDA #$00                    ; CACA
    STA ReleaseTimer            ; CACC
    LDA ReleaseGroup            ; CACF
    CMP #$02                    ; CAD2
    BNE LCAD9                   ; CAD4
    JMP LCB3F                   ; CAD6
LCAD9:
    LDA BallInUse               ; CAD9
    CMP #$00                    ; CADC
    BNE LCAEE                   ; CADE
    JSR SetNewBallColour        ; CAE0
    LDA #$01                    ; CAE3
    STA BallInUse               ; CAE5
    INC BallsReleased           ; CAE8
    JMP LCB3F                   ; CAEB
LCAEE:
    LDA BallInUse+1             ; CAEE
    CMP #$00                    ; CAF1
    BNE LCB03                   ; CAF3
    JSR SetNewBallColour        ; CAF5
    LDA #$01                    ; CAF8
    STA BallInUse+1             ; CAFA
    INC BallsReleased           ; CAFD
    JMP LCB3F                   ; CB00
LCB03:
    LDA BallInUse+2             ; CB03
    CMP #$00                    ; CB06
    BNE LCB18                   ; CB08
    JSR SetNewBallColour        ; CB0A
    LDA #$01                    ; CB0D
    STA BallInUse+2             ; CB0F
    INC BallsReleased           ; CB12
    JMP LCB3F                   ; CB15
LCB18:
    LDA BallInUse+3             ; CB18
    CMP #$00                    ; CB1B
    BNE LCB2D                   ; CB1D
    JSR SetNewBallColour        ; CB1F
    LDA #$01                    ; CB22
    STA BallInUse+3             ; CB24
    INC BallsReleased           ; CB27
    JMP LCB3F                   ; CB2A
LCB2D:
    LDA Ball5InUse              ; CB2D
    CMP #$00                    ; CB30
    BNE LCB3F                   ; CB32
    JSR SetNewBallColour        ; CB34
    LDA #$01                    ; CB37
    STA Ball5InUse              ; CB39
    INC BallsReleased           ; CB3C
LCB3F:
    RTS                         ; CB3F
SetNewBallColour:
; by level pattern $0645: the record/colour of the first free ball slot ($0640-$0644) from a fixed sequence
    LDA ColourPattern           ; CB40
    CMP #$09                    ; CB43
    BNE LCB8F                   ; CB45
    LDA BallInUse               ; CB47
    CMP #$00                    ; CB4A
    BNE LCB56                   ; CB4C
    LDA #$00                    ; CB4E
    STA BallColour              ; CB50
    JMP LCB8F                   ; CB53
LCB56:
    LDA BallInUse+1             ; CB56
    CMP #$00                    ; CB59
    BNE LCB65                   ; CB5B
    LDA #$01                    ; CB5D
    STA BallColour+1            ; CB5F
    JMP LCB8F                   ; CB62
LCB65:
    LDA BallInUse+2             ; CB65
    CMP #$00                    ; CB68
    BNE LCB74                   ; CB6A
    LDA #$03                    ; CB6C
    STA BallColour+2            ; CB6E
    JMP LCB8F                   ; CB71
LCB74:
    LDA BallInUse+3             ; CB74
    CMP #$00                    ; CB77
    BNE LCB83                   ; CB79
    LDA #$00                    ; CB7B
    STA BallColour+3            ; CB7D
    JMP LCB8F                   ; CB80
LCB83:
    LDA Ball5InUse              ; CB83
    CMP #$00                    ; CB86
    BNE LCB8F                   ; CB88
    LDA #$01                    ; CB8A
    STA BallColour+4            ; CB8C
LCB8F:
    LDA ColourPattern           ; CB8F
    CMP #$11                    ; CB92
    BNE LCBDE                   ; CB94
    LDA BallInUse               ; CB96
    CMP #$00                    ; CB99
    BNE LCBA5                   ; CB9B
    LDA #$04                    ; CB9D
    STA BallColour              ; CB9F
    JMP LCBDE                   ; CBA2
LCBA5:
    LDA BallInUse+1             ; CBA5
    CMP #$00                    ; CBA8
    BNE LCBB4                   ; CBAA
    LDA #$00                    ; CBAC
    STA BallColour+1            ; CBAE
    JMP LCBDE                   ; CBB1
LCBB4:
    LDA BallInUse+2             ; CBB4
    CMP #$00                    ; CBB7
    BNE LCBC3                   ; CBB9
    LDA #$04                    ; CBBB
    STA BallColour+2            ; CBBD
    JMP LCBDE                   ; CBC0
LCBC3:
    LDA BallInUse+3             ; CBC3
    CMP #$00                    ; CBC6
    BNE LCBD2                   ; CBC8
    LDA #$00                    ; CBCA
    STA BallColour+3            ; CBCC
    JMP LCBDE                   ; CBCF
LCBD2:
    LDA Ball5InUse              ; CBD2
    CMP #$00                    ; CBD5
    BNE LCBDE                   ; CBD7
    LDA #$04                    ; CBD9
    STA BallColour+4            ; CBDB
LCBDE:
    LDA ColourPattern           ; CBDE
    CMP #$17                    ; CBE1
    BNE LCC2D                   ; CBE3
    LDA BallInUse               ; CBE5
    CMP #$00                    ; CBE8
    BNE LCBF4                   ; CBEA
    LDA #$00                    ; CBEC
    STA BallColour              ; CBEE
    JMP LCC2D                   ; CBF1
LCBF4:
    LDA BallInUse+1             ; CBF4
    CMP #$00                    ; CBF7
    BNE LCC03                   ; CBF9
    LDA #$01                    ; CBFB
    STA BallColour+1            ; CBFD
    JMP LCC2D                   ; CC00
LCC03:
    LDA BallInUse+2             ; CC03
    CMP #$00                    ; CC06
    BNE LCC12                   ; CC08
    LDA #$02                    ; CC0A
    STA BallColour+2            ; CC0C
    JMP LCC2D                   ; CC0F
LCC12:
    LDA BallInUse+3             ; CC12
    CMP #$00                    ; CC15
    BNE LCC21                   ; CC17
    LDA #$04                    ; CC19
    STA BallColour+3            ; CC1B
    JMP LCC2D                   ; CC1E
LCC21:
    LDA Ball5InUse              ; CC21
    CMP #$00                    ; CC24
    BNE LCC2D                   ; CC26
    LDA #$04                    ; CC28
    STA BallColour+4            ; CC2A
LCC2D:
    LDA ColourPattern           ; CC2D
    CMP #$07                    ; CC30
    BNE LCC7C                   ; CC32
    LDA BallInUse               ; CC34
    CMP #$00                    ; CC37
    BNE LCC43                   ; CC39
    LDA #$00                    ; CC3B
    STA BallColour              ; CC3D
    JMP LCC7C                   ; CC40
LCC43:
    LDA BallInUse+1             ; CC43
    CMP #$00                    ; CC46
    BNE LCC52                   ; CC48
    LDA #$01                    ; CC4A
    STA BallColour+1            ; CC4C
    JMP LCC7C                   ; CC4F
LCC52:
    LDA BallInUse+2             ; CC52
    CMP #$00                    ; CC55
    BNE LCC61                   ; CC57
    LDA #$02                    ; CC59
    STA BallColour+2            ; CC5B
    JMP LCC7C                   ; CC5E
LCC61:
    LDA BallInUse+3             ; CC61
    CMP #$00                    ; CC64
    BNE LCC70                   ; CC66
    LDA #$01                    ; CC68
    STA BallColour+3            ; CC6A
    JMP LCC7C                   ; CC6D
LCC70:
    LDA Ball5InUse              ; CC70
    CMP #$00                    ; CC73
    BNE LCC7C                   ; CC75
    LDA #$00                    ; CC77
    STA BallColour+4            ; CC79
LCC7C:
    LDA ColourPattern           ; CC7C
    CMP #$0F                    ; CC7F
    BNE LCCCB                   ; CC81
    LDA BallInUse               ; CC83
    CMP #$00                    ; CC86
    BNE LCC92                   ; CC88
    LDA #$00                    ; CC8A
    STA BallColour              ; CC8C
    JMP LCCCB                   ; CC8F
LCC92:
    LDA BallInUse+1             ; CC92
    CMP #$00                    ; CC95
    BNE LCCA1                   ; CC97
    LDA #$01                    ; CC99
    STA BallColour+1            ; CC9B
    JMP LCCCB                   ; CC9E
LCCA1:
    LDA BallInUse+2             ; CCA1
    CMP #$00                    ; CCA4
    BNE LCCB0                   ; CCA6
    LDA #$02                    ; CCA8
    STA BallColour+2            ; CCAA
    JMP LCCCB                   ; CCAD
LCCB0:
    LDA BallInUse+3             ; CCB0
    CMP #$00                    ; CCB3
    BNE LCCBF                   ; CCB5
    LDA #$03                    ; CCB7
    STA BallColour+3            ; CCB9
    JMP LCCCB                   ; CCBC
LCCBF:
    LDA Ball5InUse              ; CCBF
    CMP #$00                    ; CCC2
    BNE LCCCB                   ; CCC4
    LDA #$00                    ; CCC6
    STA BallColour+4            ; CCC8
LCCCB:
    LDA ColourPattern           ; CCCB
    CMP #$06                    ; CCCE
    BNE LCD1A                   ; CCD0
    LDA BallInUse               ; CCD2
    CMP #$00                    ; CCD5
    BNE LCCE1                   ; CCD7
    LDA #$01                    ; CCD9
    STA BallColour              ; CCDB
    JMP LCD1A                   ; CCDE
LCCE1:
    LDA BallInUse+1             ; CCE1
    CMP #$00                    ; CCE4
    BNE LCCF0                   ; CCE6
    LDA #$03                    ; CCE8
    STA BallColour+1            ; CCEA
    JMP LCD1A                   ; CCED
LCCF0:
    LDA BallInUse+2             ; CCF0
    CMP #$00                    ; CCF3
    BNE LCCFF                   ; CCF5
    LDA #$01                    ; CCF7
    STA BallColour+2            ; CCF9
    JMP LCD1A                   ; CCFC
LCCFF:
    LDA BallInUse+3             ; CCFF
    CMP #$00                    ; CD02
    BNE LCD0E                   ; CD04
    LDA #$03                    ; CD06
    STA BallColour+3            ; CD08
    JMP LCD1A                   ; CD0B
LCD0E:
    LDA Ball5InUse              ; CD0E
    CMP #$00                    ; CD11
    BNE LCD1A                   ; CD13
    LDA #$01                    ; CD15
    STA BallColour+4            ; CD17
LCD1A:
    LDA ColourPattern           ; CD1A
    CMP #$1F                    ; CD1D
    BNE LCD69                   ; CD1F
    LDA BallInUse               ; CD21
    CMP #$00                    ; CD24
    BNE LCD30                   ; CD26
    LDA #$00                    ; CD28
    STA BallColour              ; CD2A
    JMP LCD69                   ; CD2D
LCD30:
    LDA BallInUse+1             ; CD30
    CMP #$00                    ; CD33
    BNE LCD3F                   ; CD35
    LDA #$01                    ; CD37
    STA BallColour+1            ; CD39
    JMP LCD69                   ; CD3C
LCD3F:
    LDA BallInUse+2             ; CD3F
    CMP #$00                    ; CD42
    BNE LCD4E                   ; CD44
    LDA #$02                    ; CD46
    STA BallColour+2            ; CD48
    JMP LCD69                   ; CD4B
LCD4E:
    LDA BallInUse+3             ; CD4E
    CMP #$00                    ; CD51
    BNE LCD5D                   ; CD53
    LDA #$03                    ; CD55
    STA BallColour+3            ; CD57
    JMP LCD69                   ; CD5A
LCD5D:
    LDA Ball5InUse              ; CD5D
    CMP #$00                    ; CD60
    BNE LCD69                   ; CD62
    LDA #$04                    ; CD64
    STA BallColour+4            ; CD66
LCD69:
    LDA ColourPattern           ; CD69
    CMP #$18                    ; CD6C
    BNE LCDB8                   ; CD6E
    LDA BallInUse               ; CD70
    CMP #$00                    ; CD73
    BNE LCD7F                   ; CD75
    LDA #$00                    ; CD77
    STA BallColour              ; CD79
    JMP LCDB8                   ; CD7C
LCD7F:
    LDA BallInUse+1             ; CD7F
    CMP #$00                    ; CD82
    BNE LCD8E                   ; CD84
    LDA #$01                    ; CD86
    STA BallColour+1            ; CD88
    JMP LCDB8                   ; CD8B
LCD8E:
    LDA BallInUse+2             ; CD8E
    CMP #$00                    ; CD91
    BNE LCD9D                   ; CD93
    LDA #$03                    ; CD95
    STA BallColour+2            ; CD97
    JMP LCDB8                   ; CD9A
LCD9D:
    LDA BallInUse+3             ; CD9D
    CMP #$00                    ; CDA0
    BNE LCDAC                   ; CDA2
    LDA #$04                    ; CDA4
    STA BallColour+3            ; CDA6
    JMP LCDB8                   ; CDA9
LCDAC:
    LDA Ball5InUse              ; CDAC
    CMP #$00                    ; CDAF
    BNE LCDB8                   ; CDB1
    LDA #$04                    ; CDB3
    STA BallColour+4            ; CDB5
LCDB8:
    LDA ColourPattern           ; CDB8
    CMP #$0D                    ; CDBB
    BNE LCE07                   ; CDBD
    LDA BallInUse               ; CDBF
    CMP #$00                    ; CDC2
    BNE LCDCE                   ; CDC4
    LDA #$00                    ; CDC6
    STA BallColour              ; CDC8
    JMP LCE07                   ; CDCB
LCDCE:
    LDA BallInUse+1             ; CDCE
    CMP #$00                    ; CDD1
    BNE LCDDD                   ; CDD3
    LDA #$02                    ; CDD5
    STA BallColour+1            ; CDD7
    JMP LCE07                   ; CDDA
LCDDD:
    LDA BallInUse+2             ; CDDD
    CMP #$00                    ; CDE0
    BNE LCDEC                   ; CDE2
    LDA #$03                    ; CDE4
    STA BallColour+2            ; CDE6
    JMP LCE07                   ; CDE9
LCDEC:
    LDA BallInUse+3             ; CDEC
    CMP #$00                    ; CDEF
    BNE LCDFB                   ; CDF1
    LDA #$02                    ; CDF3
    STA BallColour+3            ; CDF5
    JMP LCE07                   ; CDF8
LCDFB:
    LDA Ball5InUse              ; CDFB
    CMP #$00                    ; CDFE
    BNE LCE07                   ; CE00
    LDA #$00                    ; CE02
    STA BallColour+4            ; CE04
LCE07:
    RTS                         ; CE07
DrawBall:
; sprite record for colour $0609 from the table picked by $063F, at the current ball position $060A/$060B; flags $0650-$0654
    LDA #$00                    ; CE08
    STA CurBallColourFlags      ; CE0A
    STA CurBallColourFlags+1    ; CE0D
    STA CurBallColourFlags+2    ; CE10
    STA CurBallColourFlags+3    ; CE13
    STA CurBallColourFlags+4    ; CE16
    LDA CurBallColour           ; CE19
    CMP #$00                    ; CE1C
    BNE LCE3B                   ; CE1E
    LDA #$00                    ; CE20
    STA Addr8000Bank            ; CE22
    JSR MapRom8000              ; CE24
    LDY BallAnimFrame           ; CE27
    LDA LDA4F,Y                 ; CE2A
    LDY BallY                   ; CE2D
    LDX BallX                   ; CE30
    JSR DrawSpriteAt            ; CE33
    LDA #$01                    ; CE36
    STA CurBallColourFlags      ; CE38
LCE3B:
    LDA CurBallColour           ; CE3B
    CMP #$01                    ; CE3E
    BNE LCE5D                   ; CE40
    LDA #$00                    ; CE42
    STA Addr8000Bank            ; CE44
    JSR MapRom8000              ; CE46
    LDY BallAnimFrame           ; CE49
    LDA LDA53,Y                 ; CE4C
    LDY BallY                   ; CE4F
    LDX BallX                   ; CE52
    JSR DrawSpriteAt            ; CE55
    LDA #$01                    ; CE58
    STA CurBallColourFlags+1    ; CE5A
LCE5D:
    LDA CurBallColour           ; CE5D
    CMP #$02                    ; CE60
    BNE LCE7F                   ; CE62
    LDA #$00                    ; CE64
    STA Addr8000Bank            ; CE66
    JSR MapRom8000              ; CE68
    LDY BallAnimFrame           ; CE6B
    LDA LDA57,Y                 ; CE6E
    LDY BallY                   ; CE71
    LDX BallX                   ; CE74
    JSR DrawSpriteAt            ; CE77
    LDA #$01                    ; CE7A
    STA CurBallColourFlags+2    ; CE7C
LCE7F:
    LDA CurBallColour           ; CE7F
    CMP #$03                    ; CE82
    BNE LCEA1                   ; CE84
    LDA #$00                    ; CE86
    STA Addr8000Bank            ; CE88
    JSR MapRom8000              ; CE8A
    LDY BallAnimFrame           ; CE8D
    LDA LDA5B,Y                 ; CE90
    LDY BallY                   ; CE93
    LDX BallX                   ; CE96
    JSR DrawSpriteAt            ; CE99
    LDA #$01                    ; CE9C
    STA CurBallColourFlags+3    ; CE9E
LCEA1:
    LDA CurBallColour           ; CEA1
    CMP #$04                    ; CEA4
    BNE LCEC3                   ; CEA6
    LDA #$00                    ; CEA8
    STA Addr8000Bank            ; CEAA
    JSR MapRom8000              ; CEAC
    LDY BallAnimFrame           ; CEAF
    LDA LDA5F,Y                 ; CEB2
    LDY BallY                   ; CEB5
    LDX BallX                   ; CEB8
    JSR DrawSpriteAt            ; CEBB
    LDA #$01                    ; CEBE
    STA CurBallColourFlags+4    ; CEC0
LCEC3:
    JSR CheckBallLanding        ; CEC3
    LDX PathSetOffset           ; CEC6
    LDA LD9B5,X                 ; CEC9
    STA $04                     ; CECC
    LDA LD9B5+1,X               ; CECE
    STA $05                     ; CED1
    LDY BallPathStep            ; CED3
    LDA ($04),Y                 ; CED6
    STA PathCommand             ; CED8
    LDX PathSetOffset           ; CEDB
    LDA LD9BD,X                 ; CEDE
    STA $04                     ; CEE1
    LDA LD9BD+1,X               ; CEE3
    STA $05                     ; CEE6
    LDY BallPathStep            ; CEE8
    LDA ($04),Y                 ; CEEB
    STA PathTarget              ; CEED
    LDA PathCommand             ; CEF0
    CMP #$00                    ; CEF3
    BNE LCF10                   ; CEF5
    LDA PathTarget              ; CEF7
    CMP BallX                   ; CEFA
    BEQ LCF05                   ; CEFD
    INC BallX                   ; CEFF
    JMP LCF10                   ; CF02
LCF05:
    INC BallPathStep            ; CF05
    LDA #$00                    ; CF08
    STA Unused060C              ; CF0A
    JMP LD027                   ; CF0D
LCF10:
    LDA PathCommand             ; CF10
    CMP #$01                    ; CF13
    BNE LCF30                   ; CF15
    LDA PathTarget              ; CF17
    CMP BallX                   ; CF1A
    BEQ LCF25                   ; CF1D
    DEC BallX                   ; CF1F
    JMP LCF30                   ; CF22
LCF25:
    INC BallPathStep            ; CF25
    LDA #$00                    ; CF28
    STA Unused060C              ; CF2A
    JMP LD027                   ; CF2D
LCF30:
    LDA PathCommand             ; CF30
    CMP #$10                    ; CF33
    BNE LCF50                   ; CF35
    LDA PathTarget              ; CF37
    CMP BallY                   ; CF3A
    BEQ LCF45                   ; CF3D
    INC BallY                   ; CF3F
    JMP LCF50                   ; CF42
LCF45:
    INC BallPathStep            ; CF45
    LDA #$00                    ; CF48
    STA Unused060C              ; CF4A
    JMP LD027                   ; CF4D
LCF50:
    LDA PathCommand             ; CF50
    CMP #$11                    ; CF53
    BNE LCF70                   ; CF55
    LDA PathTarget              ; CF57
    CMP BallY                   ; CF5A
    BEQ LCF65                   ; CF5D
    INC BallY                   ; CF5F
    JMP LCF70                   ; CF62
LCF65:
    INC BallPathStep            ; CF65
    LDA #$00                    ; CF68
    STA Unused060C              ; CF6A
    JMP LD027                   ; CF6D
LCF70:
    LDA PathCommand             ; CF70
    CMP #$08                    ; CF73
    BNE LCF90                   ; CF75
    LDA PathTarget              ; CF77
    CMP BallX                   ; CF7A
    BEQ LCF85                   ; CF7D
    INC BallX                   ; CF7F
    JMP LCF90                   ; CF82
LCF85:
    INC BallPathStep            ; CF85
    LDA #$00                    ; CF88
    STA Unused060C              ; CF8A
    JMP LD027                   ; CF8D
LCF90:
    LDA PathCommand             ; CF90
    CMP #$80                    ; CF93
    BNE LCFB0                   ; CF95
    LDA PathTarget              ; CF97
    CMP BallX                   ; CF9A
    BEQ LCFA5                   ; CF9D
    DEC BallX                   ; CF9F
    JMP LCFB0                   ; CFA2
LCFA5:
    INC BallPathStep            ; CFA5
    LDA #$00                    ; CFA8
    STA Unused060C              ; CFAA
    JMP LD027                   ; CFAD
LCFB0:
    LDA PathCommand             ; CFB0
    CMP #$FF                    ; CFB3
    BNE LD027                   ; CFB5
    LDA PathTarget              ; CFB7
    CMP #$00                    ; CFBA
    BNE LD00A                   ; CFBC
    LDA PaddlePosition          ; CFBE
    CMP #$01                    ; CFC1
    BNE LCFCB                   ; CFC3
    INC BallPathStep            ; CFC5
    JMP LCFEE                   ; CFC8
LCFCB:
    LDA PaddlePosition          ; CFCB
    CMP #$00                    ; CFCE
    BNE LCFDE                   ; CFD0
    LDA BallPathStep            ; CFD2
    CLC                         ; CFD5
    ADC #$02                    ; CFD6
    STA BallPathStep            ; CFD8
    JMP LCFEE                   ; CFDB
LCFDE:
    LDA PaddlePosition          ; CFDE
    CMP #$02                    ; CFE1
    BNE LCFEE                   ; CFE3
    LDA BallPathStep            ; CFE5
    CLC                         ; CFE8
    ADC #$03                    ; CFE9
    STA BallPathStep            ; CFEB
LCFEE:
    LDX PathSetOffset           ; CFEE
    LDA LD9BD,X                 ; CFF1
    STA $04                     ; CFF4
    LDA LD9BD+1,X               ; CFF6
    STA $05                     ; CFF9
    LDY BallPathStep            ; CFFB
    LDA ($04),Y                 ; CFFE
    CLC                         ; D000
    ADC BallPathStep            ; D001
    STA BallPathStep            ; D004
    JMP LD027                   ; D007
LD00A:
    LDA SecondPaddlePosition    ; D00A
    CMP #$00                    ; D00D
    BNE LD01D                   ; D00F
    LDA BallPathStep            ; D011
    CLC                         ; D014
    ADC #$03                    ; D015
    STA BallPathStep            ; D017
    JMP LD027                   ; D01A
LD01D:
    LDA SecondPaddlePosition    ; D01D
    CMP #$01                    ; D020
    BNE LD027                   ; D022
    INC BallPathStep            ; D024
LD027:
    RTS                         ; D027
CheckBallLanding:
; ball Y $060B = $D4: counts it in $063D and, for the level $0602, when its X $060A is in a bin's range and the bin's flag ($0650-$0654) is set, adds 1 to that bin's count $064B-$064F, draws the catch sprites and requests sound $10
    LDA BallY                   ; D028
    CMP #$D4                    ; D02B
    BCC LD039                   ; D02D
    LDA BallY                   ; D02F
    CMP #$D5                    ; D032
    BCS LD039                   ; D034
    JMP LD03C                   ; D036
LD039:
    JMP CheckBallLandingDone    ; D039
LD03C:
    INC BallsLanded             ; D03C
    LDA Level                   ; D03F
    CMP #$01                    ; D042
    BEQ LD049                   ; D044
    JMP LD0EB                   ; D046
LD049:
    LDA BallX                   ; D049
    CMP #$77                    ; D04C
    BCC LD07F                   ; D04E
    LDA BallX                   ; D050
    CMP #$97                    ; D053
    BCS LD07F                   ; D055
    LDA CurBallColourFlags+3    ; D057
    CMP #$01                    ; D05A
    BNE LD07F                   ; D05C
    INC BinCatchCount+3         ; D05E
    LDA #$00                    ; D061
    STA Addr8000Bank            ; D063
    JSR MapRom8000              ; D065
    LDY CatchSpriteIndex        ; D068
    LDA LDA64,Y                 ; D06B
    LDY BallY                   ; D06E
    LDX BallX                   ; D071
    JSR DrawSpriteAt            ; D074
    JSR DrawThreeSpritesAtBall  ; D077
    LDA #$10                    ; D07A
    STA SndRequest              ; D07C
LD07F:
    LDA BallX                   ; D07F
    CMP #$1F                    ; D082
    BCC LD0B5                   ; D084
    LDA BallX                   ; D086
    CMP #$3F                    ; D089
    BCS LD0B5                   ; D08B
    LDA CurBallColourFlags      ; D08D
    CMP #$01                    ; D090
    BNE LD0B5                   ; D092
    INC BinCatchCount           ; D094
    LDA #$00                    ; D097
    STA Addr8000Bank            ; D099
    JSR MapRom8000              ; D09B
    LDY CatchSpriteIndex        ; D09E
    LDA LDA64,Y                 ; D0A1
    LDY BallY                   ; D0A4
    LDX BallX                   ; D0A7
    JSR DrawSpriteAt            ; D0AA
    LDA #$10                    ; D0AD
    STA SndRequest              ; D0AF
    JSR DrawThreeSpritesAtBall  ; D0B2
LD0B5:
    LDA BallX                   ; D0B5
    CMP #$C7                    ; D0B8
    BCC LD0EB                   ; D0BA
    LDA BallX                   ; D0BC
    CMP #$E7                    ; D0BF
    BCS LD0EB                   ; D0C1
    LDA CurBallColourFlags+1    ; D0C3
    CMP #$01                    ; D0C6
    BNE LD0EB                   ; D0C8
    INC BinCatchCount+1         ; D0CA
    LDA #$00                    ; D0CD
    STA Addr8000Bank            ; D0CF
    JSR MapRom8000              ; D0D1
    LDY CatchSpriteIndex        ; D0D4
    LDA LDA64,Y                 ; D0D7
    LDY BallY                   ; D0DA
    LDX BallX                   ; D0DD
    JSR DrawSpriteAt            ; D0E0
    LDA #$10                    ; D0E3
    STA SndRequest              ; D0E5
    JSR DrawThreeSpritesAtBall  ; D0E8
LD0EB:
    LDA Level                   ; D0EB
    CMP #$01                    ; D0EE
    BNE LD0F5                   ; D0F0
    JMP CheckBallLandingLevel7  ; D0F2
LD0F5:
    LDA Level                   ; D0F5
    CMP #$08                    ; D0F8
    BNE LD0FF                   ; D0FA
    JMP CheckBallLandingLevel7  ; D0FC
LD0FF:
    LDA Level                   ; D0FF
    CMP #$07                    ; D102
    BNE LD109                   ; D104
    JMP CheckBallLandingLevel7  ; D106
LD109:
    LDA BallX                   ; D109
    CMP #$17                    ; D10C
    BCC LD11A                   ; D10E
    LDA BallX                   ; D110
    CMP #$27                    ; D113
    BCS LD11A                   ; D115
    JMP LD11D                   ; D117
LD11A:
    JMP LD1AA                   ; D11A
LD11D:
    LDA Level                   ; D11D
    CMP #$03                    ; D120
    BNE LD14C                   ; D122
    LDA CurBallColourFlags+1    ; D124
    CMP #$01                    ; D127
    BNE LD14C                   ; D129
    INC BinCatchCount+1         ; D12B
    LDA #$00                    ; D12E
    STA Addr8000Bank            ; D130
    JSR MapRom8000              ; D132
    LDY CatchSpriteIndex        ; D135
    LDA LDA64,Y                 ; D138
    LDY BallY                   ; D13B
    LDX BallX                   ; D13E
    JSR DrawSpriteAt            ; D141
    LDA #$10                    ; D144
    STA SndRequest              ; D146
    JSR DrawThreeSpritesAtBall  ; D149
LD14C:
    LDA Level                   ; D14C
    CMP #$05                    ; D14F
    BEQ LD15A                   ; D151
    LDA Level                   ; D153
    CMP #$07                    ; D156
    BNE LD182                   ; D158
LD15A:
    LDA CurBallColourFlags+3    ; D15A
    CMP #$01                    ; D15D
    BNE LD182                   ; D15F
    INC BinCatchCount+3         ; D161
    LDA #$00                    ; D164
    STA Addr8000Bank            ; D166
    JSR MapRom8000              ; D168
    LDY CatchSpriteIndex        ; D16B
    LDA LDA64,Y                 ; D16E
    LDY BallY                   ; D171
    LDX BallX                   ; D174
    JSR DrawSpriteAt            ; D177
    LDA #$10                    ; D17A
    STA SndRequest              ; D17C
    JSR DrawThreeSpritesAtBall  ; D17F
LD182:
    LDA CurBallColourFlags+4    ; D182
    CMP #$01                    ; D185
    BNE LD1AA                   ; D187
    INC BinCatchCount+4         ; D189
    LDA #$00                    ; D18C
    STA Addr8000Bank            ; D18E
    JSR MapRom8000              ; D190
    LDY CatchSpriteIndex        ; D193
    LDA LDA64,Y                 ; D196
    LDY BallY                   ; D199
    LDX BallX                   ; D19C
    JSR DrawSpriteAt            ; D19F
    LDA #$10                    ; D1A2
    STA SndRequest              ; D1A4
    JSR DrawThreeSpritesAtBall  ; D1A7
LD1AA:
    LDA BallX                   ; D1AA
    CMP #$57                    ; D1AD
    BCC LD212                   ; D1AF
    LDA BallX                   ; D1B1
    CMP #$67                    ; D1B4
    BCS LD212                   ; D1B6
    LDA Level                   ; D1B8
    CMP #$05                    ; D1BB
    BNE LD1EA                   ; D1BD
    LDA CurBallColourFlags+1    ; D1BF
    CMP #$01                    ; D1C2
    BNE LD1EA                   ; D1C4
    INC BinCatchCount+1         ; D1C6
    LDA #$00                    ; D1C9
    STA Addr8000Bank            ; D1CB
    JSR MapRom8000              ; D1CD
    LDY CatchSpriteIndex        ; D1D0
    LDA LDA64,Y                 ; D1D3
    LDY BallY                   ; D1D6
    LDX BallX                   ; D1D9
    JSR DrawSpriteAt            ; D1DC
    LDA #$10                    ; D1DF
    STA SndRequest              ; D1E1
    JSR DrawThreeSpritesAtBall  ; D1E4
    JMP LD212                   ; D1E7
LD1EA:
    LDA CurBallColourFlags      ; D1EA
    CMP #$01                    ; D1ED
    BNE LD212                   ; D1EF
    INC BinCatchCount           ; D1F1
    LDA #$00                    ; D1F4
    STA Addr8000Bank            ; D1F6
    JSR MapRom8000              ; D1F8
    LDY CatchSpriteIndex        ; D1FB
    LDA LDA64,Y                 ; D1FE
    LDY BallY                   ; D201
    LDX BallX                   ; D204
    JSR DrawSpriteAt            ; D207
    LDA #$10                    ; D20A
    STA SndRequest              ; D20C
    JSR DrawThreeSpritesAtBall  ; D20F
LD212:
    LDA BallX                   ; D212
    CMP #$97                    ; D215
    BCC LD223                   ; D217
    LDA BallX                   ; D219
    CMP #$A7                    ; D21C
    BCS LD223                   ; D21E
    JMP LD226                   ; D220
LD223:
    JMP LD2B2                   ; D223
LD226:
    LDA Level                   ; D226
    CMP #$02                    ; D229
    BNE LD255                   ; D22B
    LDA CurBallColourFlags+4    ; D22D
    CMP #$01                    ; D230
    BNE LD255                   ; D232
    INC BinCatchCount+4         ; D234
    LDA #$00                    ; D237
    STA Addr8000Bank            ; D239
    JSR MapRom8000              ; D23B
    LDY CatchSpriteIndex        ; D23E
    LDA LDA64,Y                 ; D241
    LDY BallY                   ; D244
    LDX BallX                   ; D247
    JSR DrawSpriteAt            ; D24A
    LDA #$10                    ; D24D
    STA SndRequest              ; D24F
    JSR DrawThreeSpritesAtBall  ; D252
LD255:
    LDA Level                   ; D255
    CMP #$05                    ; D258
    BNE LD287                   ; D25A
    LDA CurBallColourFlags+3    ; D25C
    CMP #$01                    ; D25F
    BNE LD287                   ; D261
    INC BinCatchCount+3         ; D263
    LDA #$00                    ; D266
    STA Addr8000Bank            ; D268
    JSR MapRom8000              ; D26A
    LDY CatchSpriteIndex        ; D26D
    LDA LDA64,Y                 ; D270
    LDY BallY                   ; D273
    LDX BallX                   ; D276
    JSR DrawSpriteAt            ; D279
    LDA #$10                    ; D27C
    STA SndRequest              ; D27E
    JSR DrawThreeSpritesAtBall  ; D281
    JMP LD2B2                   ; D284
LD287:
    LDA CurBallColourFlags+1    ; D287
    CMP #$01                    ; D28A
    BNE LD2B2                   ; D28C
    INC BinCatchCount+1         ; D28E
    LDA #$00                    ; D291
    STA Addr8000Bank            ; D293
    JSR MapRom8000              ; D295
    LDY CatchSpriteIndex        ; D298
    LDA LDA64,Y                 ; D29B
    LDY BallY                   ; D29E
    LDX BallX                   ; D2A1
    JSR DrawSpriteAt            ; D2A4
    LDA #$10                    ; D2A7
    STA SndRequest              ; D2A9
    JSR DrawThreeSpritesAtBall  ; D2AC
    JMP LD2B2                   ; D2AF
LD2B2:
    LDA BallX                   ; D2B2
    CMP #$D7                    ; D2B5
    BCC LD2C3                   ; D2B7
    LDA BallX                   ; D2B9
    CMP #$E7                    ; D2BC
    BCS LD2C3                   ; D2BE
    JMP LD2C6                   ; D2C0
LD2C3:
    JMP CheckBallLandingLevel7  ; D2C3
LD2C6:
    LDA Level                   ; D2C6
    CMP #$02                    ; D2C9
    BNE LD2F5                   ; D2CB
    LDA CurBallColourFlags      ; D2CD
    CMP #$01                    ; D2D0
    BNE LD2F5                   ; D2D2
    INC BinCatchCount           ; D2D4
    LDA #$00                    ; D2D7
    STA Addr8000Bank            ; D2D9
    JSR MapRom8000              ; D2DB
    LDY CatchSpriteIndex        ; D2DE
    LDA LDA64,Y                 ; D2E1
    LDY BallY                   ; D2E4
    LDX BallX                   ; D2E7
    JSR DrawSpriteAt            ; D2EA
    LDA #$10                    ; D2ED
    STA SndRequest              ; D2EF
    JSR DrawThreeSpritesAtBall  ; D2F2
LD2F5:
    LDA Level                   ; D2F5
    CMP #$06                    ; D2F8
    BNE LD324                   ; D2FA
    LDA CurBallColourFlags+3    ; D2FC
    CMP #$01                    ; D2FF
    BNE LD324                   ; D301
    INC BinCatchCount+3         ; D303
    LDA #$00                    ; D306
    STA Addr8000Bank            ; D308
    JSR MapRom8000              ; D30A
    LDY CatchSpriteIndex        ; D30D
    LDA LDA64,Y                 ; D310
    LDY BallY                   ; D313
    LDX BallX                   ; D316
    JSR DrawSpriteAt            ; D319
    LDA #$10                    ; D31C
    STA SndRequest              ; D31E
    JSR DrawThreeSpritesAtBall  ; D321
LD324:
    LDA Level                   ; D324
    CMP #$05                    ; D327
    BNE LD353                   ; D329
    LDA CurBallColourFlags+1    ; D32B
    CMP #$01                    ; D32E
    BNE LD353                   ; D330
    INC BinCatchCount+1         ; D332
    LDA #$00                    ; D335
    STA Addr8000Bank            ; D337
    JSR MapRom8000              ; D339
    LDY CatchSpriteIndex        ; D33C
    LDA LDA64,Y                 ; D33F
    LDY BallY                   ; D342
    LDX BallX                   ; D345
    JSR DrawSpriteAt            ; D348
    LDA #$10                    ; D34B
    STA SndRequest              ; D34D
    JSR DrawThreeSpritesAtBall  ; D350
LD353:
    LDA CurBallColourFlags+2    ; D353
    CMP #$01                    ; D356
    BNE CheckBallLandingLevel7  ; D358
    INC BinCatchCount+2         ; D35A
    LDA #$00                    ; D35D
    STA Addr8000Bank            ; D35F
    JSR MapRom8000              ; D361
    LDY CatchSpriteIndex        ; D364
    LDA LDA64,Y                 ; D367
    LDY BallY                   ; D36A
    LDX BallX                   ; D36D
    JSR DrawSpriteAt            ; D370
    LDA #$10                    ; D373
    STA SndRequest              ; D375
    JSR DrawThreeSpritesAtBall  ; D378
CheckBallLandingLevel7:
; part of CheckBallLanding (JMPs from $D0F2, $D2C3): the bin X ranges for levels 7 and 8 ($0602), each adding to its count $064B-$064F
    LDA Level                   ; D37B
    CMP #$07                    ; D37E
    BEQ LD38C                   ; D380
    LDA Level                   ; D382
    CMP #$08                    ; D385
    BEQ LD38C                   ; D387
    JMP LD4D0                   ; D389
LD38C:
    LDA BallX                   ; D38C
    CMP #$17                    ; D38F
    BCC LD3C2                   ; D391
    LDA BallX                   ; D393
    CMP #$27                    ; D396
    BCS LD3C2                   ; D398
    LDA CurBallColourFlags      ; D39A
    CMP #$01                    ; D39D
    BNE LD3C2                   ; D39F
    INC BinCatchCount           ; D3A1
    LDA #$00                    ; D3A4
    STA Addr8000Bank            ; D3A6
    JSR MapRom8000              ; D3A8
    LDY CatchSpriteIndex        ; D3AB
    LDA LDA64,Y                 ; D3AE
    LDY BallY                   ; D3B1
    LDX BallX                   ; D3B4
    JSR DrawSpriteAt            ; D3B7
    LDA #$10                    ; D3BA
    STA SndRequest              ; D3BC
    JSR DrawThreeSpritesAtBall  ; D3BF
LD3C2:
    LDA BallX                   ; D3C2
    CMP #$47                    ; D3C5
    BCC LD3F8                   ; D3C7
    LDA BallX                   ; D3C9
    CMP #$57                    ; D3CC
    BCS LD3F8                   ; D3CE
    LDA CurBallColourFlags+1    ; D3D0
    CMP #$01                    ; D3D3
    BNE LD3F8                   ; D3D5
    INC BinCatchCount+1         ; D3D7
    LDA #$00                    ; D3DA
    STA Addr8000Bank            ; D3DC
    JSR MapRom8000              ; D3DE
    LDY CatchSpriteIndex        ; D3E1
    LDA LDA64,Y                 ; D3E4
    LDY BallY                   ; D3E7
    LDX BallX                   ; D3EA
    JSR DrawSpriteAt            ; D3ED
    LDA #$10                    ; D3F0
    STA SndRequest              ; D3F2
    JSR DrawThreeSpritesAtBall  ; D3F5
LD3F8:
    LDA BallX                   ; D3F8
    CMP #$77                    ; D3FB
    BCC LD42E                   ; D3FD
    LDA BallX                   ; D3FF
    CMP #$87                    ; D402
    BCS LD42E                   ; D404
    LDA CurBallColourFlags+2    ; D406
    CMP #$01                    ; D409
    BNE LD42E                   ; D40B
    INC BinCatchCount+2         ; D40D
    LDA #$00                    ; D410
    STA Addr8000Bank            ; D412
    JSR MapRom8000              ; D414
    LDY CatchSpriteIndex        ; D417
    LDA LDA64,Y                 ; D41A
    LDY BallY                   ; D41D
    LDX BallX                   ; D420
    JSR DrawSpriteAt            ; D423
    LDA #$10                    ; D426
    STA SndRequest              ; D428
    JSR DrawThreeSpritesAtBall  ; D42B
LD42E:
    LDA BallX                   ; D42E
    CMP #$A7                    ; D431
    BCC LD464                   ; D433
    LDA BallX                   ; D435
    CMP #$B7                    ; D438
    BCS LD464                   ; D43A
    LDA CurBallColourFlags+3    ; D43C
    CMP #$01                    ; D43F
    BNE LD464                   ; D441
    INC BinCatchCount+3         ; D443
    LDA #$00                    ; D446
    STA Addr8000Bank            ; D448
    JSR MapRom8000              ; D44A
    LDY CatchSpriteIndex        ; D44D
    LDA LDA64,Y                 ; D450
    LDY BallY                   ; D453
    LDX BallX                   ; D456
    JSR DrawSpriteAt            ; D459
    LDA #$10                    ; D45C
    STA SndRequest              ; D45E
    JSR DrawThreeSpritesAtBall  ; D461
LD464:
    LDA BallX                   ; D464
    CMP #$D7                    ; D467
    BCC LD4D0                   ; D469
    LDA BallX                   ; D46B
    CMP #$E7                    ; D46E
    BCS LD4D0                   ; D470
    LDA Level                   ; D472
    CMP #$07                    ; D475
    BNE LD4A1                   ; D477
    LDA CurBallColourFlags      ; D479
    CMP #$01                    ; D47C
    BNE LD4A1                   ; D47E
    INC BinCatchCount           ; D480
    LDA #$00                    ; D483
    STA Addr8000Bank            ; D485
    JSR MapRom8000              ; D487
    LDY CatchSpriteIndex        ; D48A
    LDA LDA64,Y                 ; D48D
    LDY BallY                   ; D490
    LDX BallX                   ; D493
    JSR DrawSpriteAt            ; D496
    LDA #$10                    ; D499
    STA SndRequest              ; D49B
    JSR DrawThreeSpritesAtBall  ; D49E
LD4A1:
    LDA Level                   ; D4A1
    CMP #$08                    ; D4A4
    BNE LD4D0                   ; D4A6
    LDA CurBallColourFlags+4    ; D4A8
    CMP #$01                    ; D4AB
    BNE LD4D0                   ; D4AD
    INC BinCatchCount+4         ; D4AF
    LDA #$00                    ; D4B2
    STA Addr8000Bank            ; D4B4
    JSR MapRom8000              ; D4B6
    LDY CatchSpriteIndex        ; D4B9
    LDA LDA64,Y                 ; D4BC
    LDY BallY                   ; D4BF
    LDX BallX                   ; D4C2
    JSR DrawSpriteAt            ; D4C5
    LDA #$10                    ; D4C8
    STA SndRequest              ; D4CA
    JSR DrawThreeSpritesAtBall  ; D4CD
LD4D0:
    INC CatchSpriteIndex        ; D4D0
    LDA CatchSpriteIndex        ; D4D3
    CMP #$03                    ; D4D6
    BNE CheckBallLandingDone    ; D4D8
    LDA #$00                    ; D4DA
    STA CatchSpriteIndex        ; D4DC
CheckBallLandingDone:
; the RTS that ends CheckBallLanding (JMP from $D039 when the ball is not at Y $D4)
    RTS                         ; D4DF
DrawThreeSpritesAtBall:
; sprite records 1, 2 and 3 of the table at $DA64 at the current ball position $060A/$060B
    LDA #$00                    ; D4E0
    STA Addr8000Bank            ; D4E2
    JSR MapRom8000              ; D4E4
    LDY #$01                    ; D4E7
    LDA LDA64,Y                 ; D4E9
    LDY BallY                   ; D4EC
    LDX BallX                   ; D4EF
    JSR DrawSpriteAt            ; D4F2
    LDA #$00                    ; D4F5
    STA Addr8000Bank            ; D4F7
    JSR MapRom8000              ; D4F9
    LDY #$02                    ; D4FC
    LDA LDA64,Y                 ; D4FE
    LDY BallY                   ; D501
    LDX BallX                   ; D504
    JSR DrawSpriteAt            ; D507
    LDA #$00                    ; D50A
    STA Addr8000Bank            ; D50C
    JSR MapRom8000              ; D50E
    LDY #$03                    ; D511
    LDA LDA64,Y                 ; D513
    LDY BallY                   ; D516
    LDX BallX                   ; D519
    JSR DrawSpriteAt            ; D51C
    RTS                         ; D51F
EndGameAndRestart:
; sprite record $DA80 at ($88,$78) for $50 frames, then level $0602 = 0, StartLevel and D886
    LDA #$00                    ; D520
    STA GameOverTimer           ; D522
    LDA #$00                    ; D525
    STA Addr8000Bank            ; D527
    JSR MapRom8000              ; D529
    LDA LDA80                   ; D52C
    LDY #$78                    ; D52F
    LDX #$88                    ; D531
    JSR DrawSpriteAt            ; D533
LD536:
    INC GameOverTimer           ; D536
    JSR EndFrame                ; D539
    LDA GameOverTimer           ; D53C
    CMP #$50                    ; D53F
    BEQ LD546                   ; D541
    JMP LD536                   ; D543
LD546:
    LDA #$00                    ; D546
    STA PathSetOffset           ; D548
    LDA #$00                    ; D54B
    STA Level                   ; D54D
    JSR StartLevel              ; D550
    LDA #$00                    ; D553
    STA TaskBannerNumber        ; D555
    JSR ShowTaskBanner          ; D558
    RTS                         ; D55B
StartLevel:
; clear the play variables and ball positions, ScreenOff, JmpClrACTFun, then JumpTableA on level $0602 & 7
    LDA #$00                    ; D55C
    STA CatchTotal              ; D55E
    STA PaddlePosition          ; D561
    STA SecondPaddlePosition    ; D564
    STA ClearDelay              ; D567
    LDA #$00                    ; D56A
    STA CatchTens               ; D56C
    LDA #$00                    ; D56F
    STA BallsLanded             ; D571
    LDA #$00                    ; D574
    STA UnusedBinBytes          ; D576
    STA UnusedBinBytes+1        ; D579
    STA UnusedBinBytes+2        ; D57C
    STA UnusedBinBytes+3        ; D57F
    STA UnusedBinBytes+4        ; D582
    LDA #$00                    ; D585
    STA BinCatchCount           ; D587
    STA BinCatchCount+1         ; D58A
    STA BinCatchCount+2         ; D58D
    STA BinCatchCount+3         ; D590
    STA BinCatchCount+4         ; D593
    LDA #$00                    ; D596
    STA Ball1Step               ; D598
    STA Ball2Step               ; D59B
    STA Ball3Step               ; D59E
    STA Ball4Step               ; D5A1
    STA Ball5Step               ; D5A4
    LDA #$00                    ; D5A7
    STA BallInUse               ; D5A9
    STA BallInUse+1             ; D5AC
    STA BallInUse+2             ; D5AF
    STA BallInUse+3             ; D5B2
    STA Ball5InUse              ; D5B5
    LDA #$48                    ; D5B8
    STA Ball1X                  ; D5BA
    STA Ball2X                  ; D5BD
    STA Ball3X                  ; D5C0
    STA Ball4X                  ; D5C3
    STA Ball5X                  ; D5C6
    LDA #$23                    ; D5C9
    STA Ball1Y                  ; D5CB
    STA Ball2Y                  ; D5CE
    STA Ball3Y                  ; D5D1
    STA Ball4Y                  ; D5D4
    STA Ball5Y                  ; D5D7
    LDA #$30                    ; D5DA
    STA ReleaseTimer            ; D5DC
    LDA #$00                    ; D5DF
    STA NoMiddlePaddle          ; D5E1
    LDA #$00                    ; D5E4
    STA SinglePaddleLayout      ; D5E6
    LDA #$00                    ; D5E9
    STA PaddleLayout1           ; D5EB
    LDA #$00                    ; D5EE
    STA PaddleLayout2           ; D5F0
    LDA #$00                    ; D5F3
    STA PaddleLayout3           ; D5F5
    LDA #$00                    ; D5F8
    STA Unused0618              ; D5FA
    LDA #$00                    ; D5FD
    STA BallPathStep            ; D5FF
    LDA #$48                    ; D602
    STA BallX                   ; D604
    LDA #$23                    ; D607
    STA BallY                   ; D609
    LDA #$00                    ; D60C
    STA PaddlePosition          ; D60E
    JSR ScreenOff               ; D611
    JSR JmpClrACTFun            ; D614
    LDA Level                   ; D617
    AND #$07                    ; D61A
    JSR JumpTableA              ; D61C
    .word SetUpLevel0           ; D61F
; data region $1BD621-$1BD62E (table): jump table of 8 words after JSR JumpTableA at $D61C (bank 0DE), entries 1,2,3,4,5,6,7 not taken in recorded play; their targets $D679, $D6CC, $D716, $D760, $D7B1, $D7F3, $D844 decoded as code
    .word SetUpLevel1           ; D621
    .word SetUpLevel2           ; D623
    .word SetUpLevel3           ; D625
    .word SetUpLevel4           ; D627
    .word SetUpLevel5           ; D629
    .word SetUpLevel6           ; D62B
    .word SetUpLevel7           ; D62D
SetUpLevel0:
; LoadStageNumber 0, sprite CHR banks, palettes, ScreenOn, level $0602 += 1
    LDA #$00                    ; D62F
    STA StageStartScrollY       ; D631
    LDA #$00                    ; D633
    STA StageStartScrollX       ; D635
    LDA #$00                    ; D637
    JSR LoadStageNumber         ; D639
    LDA #$00                    ; D63C
    STA Addr8000Bank            ; D63E
    JSR MapRom8000              ; D640
    LDA #$00                    ; D643
    STA $00                     ; D645
    LDA #$00                    ; D647
    STA $01                     ; D649
    LDA #$0C                    ; D64B
    STA SprChrSetup             ; D64D
    JSR SetSpriteChrBanks       ; D64F
    LDA #<B0D0_872F             ; D652
    STA $04                     ; D654
    LDA #>B0D0_872F             ; D656
    STA $05                     ; D658
    JSR LoadPaletteBlocks       ; D65A
    JSR ScreenOn                ; D65D
    INC Level                   ; D660
    INC LevelsSetUp             ; D663
    LDA #$01                    ; D666
    STA SinglePaddleLayout      ; D668
    LDA #$00                    ; D66B
    STA PaddlePosition          ; D66D
    LDA #$09                    ; D670
    STA ColourPattern           ; D672
    JSR SetNewBallColour        ; D675
    RTS                         ; D678
SetUpLevel1:
; the same with stage 1
    LDA #$00                    ; D679
    STA StageStartScrollY       ; D67B
    LDA #$00                    ; D67D
    STA StageStartScrollX       ; D67F
    LDA #$01                    ; D681
    JSR LoadStageNumber         ; D683
    LDA #$00                    ; D686
    STA Addr8000Bank            ; D688
    JSR MapRom8000              ; D68A
    LDA #$00                    ; D68D
    STA $00                     ; D68F
    LDA #$00                    ; D691
    STA $01                     ; D693
    LDA #$0C                    ; D695
    STA SprChrSetup             ; D697
    JSR SetSpriteChrBanks       ; D699
    LDA #$2F                    ; D69C
    STA $04                     ; D69E
    LDA #$87                    ; D6A0
    STA $05                     ; D6A2
    JSR LoadPaletteBlocks       ; D6A4
    JSR ScreenOn                ; D6A7
    INC Level                   ; D6AA
    INC LevelsSetUp             ; D6AD
    LDA PathSetOffset           ; D6B0
    CLC                         ; D6B3
    ADC #$02                    ; D6B4
    STA PathSetOffset           ; D6B6
    LDA #$01                    ; D6B9
    STA PaddleLayout1           ; D6BB
    LDA #$01                    ; D6BE
    STA NoMiddlePaddle          ; D6C0
    LDA #$11                    ; D6C3
    STA ColourPattern           ; D6C5
    JSR SetNewBallColour        ; D6C8
    RTS                         ; D6CB
SetUpLevel2:
; the same with stage 3
    LDA #$00                    ; D6CC
    STA StageStartScrollY       ; D6CE
    LDA #$00                    ; D6D0
    STA StageStartScrollX       ; D6D2
    LDA #$03                    ; D6D4
    JSR LoadStageNumber         ; D6D6
    LDA #$00                    ; D6D9
    STA Addr8000Bank            ; D6DB
    JSR MapRom8000              ; D6DD
    LDA #$00                    ; D6E0
    STA $00                     ; D6E2
    LDA #$00                    ; D6E4
    STA $01                     ; D6E6
    LDA #$0C                    ; D6E8
    STA SprChrSetup             ; D6EA
    JSR SetSpriteChrBanks       ; D6EC
    LDA #$2F                    ; D6EF
    STA $04                     ; D6F1
    LDA #$87                    ; D6F3
    STA $05                     ; D6F5
    JSR LoadPaletteBlocks       ; D6F7
    JSR ScreenOn                ; D6FA
    INC Level                   ; D6FD
    INC LevelsSetUp             ; D700
    LDA #$01                    ; D703
    STA PaddleLayout1           ; D705
    LDA #$01                    ; D708
    STA NoMiddlePaddle          ; D70A
    LDA #$07                    ; D70D
    STA ColourPattern           ; D70F
    JSR SetNewBallColour        ; D712
    RTS                         ; D715
SetUpLevel3:
; the same with stage 2
    LDA #$00                    ; D716
    STA StageStartScrollY       ; D718
    LDA #$00                    ; D71A
    STA StageStartScrollX       ; D71C
    LDA #$02                    ; D71E
    JSR LoadStageNumber         ; D720
    LDA #$00                    ; D723
    STA Addr8000Bank            ; D725
    JSR MapRom8000              ; D727
    LDA #$00                    ; D72A
    STA $00                     ; D72C
    LDA #$00                    ; D72E
    STA $01                     ; D730
    LDA #$0C                    ; D732
    STA SprChrSetup             ; D734
    JSR SetSpriteChrBanks       ; D736
    LDA #$2F                    ; D739
    STA $04                     ; D73B
    LDA #$87                    ; D73D
    STA $05                     ; D73F
    JSR LoadPaletteBlocks       ; D741
    JSR ScreenOn                ; D744
    INC Level                   ; D747
    INC LevelsSetUp             ; D74A
    LDA #$01                    ; D74D
    STA PaddleLayout1           ; D74F
    LDA #$01                    ; D752
    STA NoMiddlePaddle          ; D754
    LDA #$17                    ; D757
    STA ColourPattern           ; D759
    JSR SetNewBallColour        ; D75C
    RTS                         ; D75F
SetUpLevel4:
; the same with stage 6
    LDA #$00                    ; D760
    STA StageStartScrollY       ; D762
    LDA #$00                    ; D764
    STA StageStartScrollX       ; D766
    LDA #$06                    ; D768
    JSR LoadStageNumber         ; D76A
    LDA #$00                    ; D76D
    STA Addr8000Bank            ; D76F
    JSR MapRom8000              ; D771
    LDA #$00                    ; D774
    STA $00                     ; D776
    LDA #$00                    ; D778
    STA $01                     ; D77A
    LDA #$0C                    ; D77C
    STA SprChrSetup             ; D77E
    JSR SetSpriteChrBanks       ; D780
    LDA #$2F                    ; D783
    STA $04                     ; D785
    LDA #$87                    ; D787
    STA $05                     ; D789
    JSR LoadPaletteBlocks       ; D78B
    JSR ScreenOn                ; D78E
    INC Level                   ; D791
    INC LevelsSetUp             ; D794
    LDA PathSetOffset           ; D797
    CLC                         ; D79A
    ADC #$02                    ; D79B
    STA PathSetOffset           ; D79D
    LDA #$01                    ; D7A0
    STA PaddleLayout2           ; D7A2
    LDA #$0D                    ; D7A5
    STA ColourPattern           ; D7A7
    LDA $5000                   ; D7AA
    JSR SetNewBallColour        ; D7AD
    RTS                         ; D7B0
SetUpLevel5:
; the same with stage 5
    LDA #$00                    ; D7B1
    STA StageStartScrollY       ; D7B3
    LDA #$00                    ; D7B5
    STA StageStartScrollX       ; D7B7
    LDA #$05                    ; D7B9
    JSR LoadStageNumber         ; D7BB
    LDA #$00                    ; D7BE
    STA Addr8000Bank            ; D7C0
    JSR MapRom8000              ; D7C2
    LDA #$00                    ; D7C5
    STA $00                     ; D7C7
    LDA #$00                    ; D7C9
    STA $01                     ; D7CB
    LDA #$0C                    ; D7CD
    STA SprChrSetup             ; D7CF
    JSR SetSpriteChrBanks       ; D7D1
    LDA #$2F                    ; D7D4
    STA $04                     ; D7D6
    LDA #$87                    ; D7D8
    STA $05                     ; D7DA
    JSR LoadPaletteBlocks       ; D7DC
    JSR ScreenOn                ; D7DF
    INC Level                   ; D7E2
    INC LevelsSetUp             ; D7E5
    LDA #$01                    ; D7E8
    STA PaddleLayout2           ; D7EA
    LDA #$18                    ; D7ED
    STA ColourPattern           ; D7EF
    RTS                         ; D7F2
SetUpLevel6:
; the same with stage 4
    LDA #$00                    ; D7F3
    STA StageStartScrollY       ; D7F5
    LDA #$00                    ; D7F7
    STA StageStartScrollX       ; D7F9
    LDA #$04                    ; D7FB
    JSR LoadStageNumber         ; D7FD
    LDA #$00                    ; D800
    STA Addr8000Bank            ; D802
    JSR MapRom8000              ; D804
    LDA #$00                    ; D807
    STA $00                     ; D809
    LDA #$00                    ; D80B
    STA $01                     ; D80D
    LDA #$0C                    ; D80F
    STA SprChrSetup             ; D811
    JSR SetSpriteChrBanks       ; D813
    LDA #$2F                    ; D816
    STA $04                     ; D818
    LDA #$87                    ; D81A
    STA $05                     ; D81C
    JSR LoadPaletteBlocks       ; D81E
    JSR ScreenOn                ; D821
    INC Level                   ; D824
    INC LevelsSetUp             ; D827
    LDA PathSetOffset           ; D82A
    CLC                         ; D82D
    ADC #$02                    ; D82E
    STA PathSetOffset           ; D830
    JSR SetNewBallColour        ; D833
    LDA #$01                    ; D836
    STA PaddleLayout3           ; D838
    LDA #$0F                    ; D83B
    STA ColourPattern           ; D83D
    JSR SetNewBallColour        ; D840
    RTS                         ; D843
SetUpLevel7:
; the same with stage 7
    LDA #$00                    ; D844
    STA StageStartScrollY       ; D846
    LDA #$00                    ; D848
    STA StageStartScrollX       ; D84A
    LDA #$07                    ; D84C
    JSR LoadStageNumber         ; D84E
    LDA #$00                    ; D851
    STA Addr8000Bank            ; D853
    JSR MapRom8000              ; D855
    LDA #$00                    ; D858
    STA $00                     ; D85A
    LDA #$00                    ; D85C
    STA $01                     ; D85E
    LDA #$0C                    ; D860
    STA SprChrSetup             ; D862
    JSR SetSpriteChrBanks       ; D864
    LDA #$2F                    ; D867
    STA $04                     ; D869
    LDA #$87                    ; D86B
    STA $05                     ; D86D
    JSR LoadPaletteBlocks       ; D86F
    JSR ScreenOn                ; D872
    INC Level                   ; D875
    LDA #$01                    ; D878
    STA PaddleLayout3           ; D87A
    LDA #$1F                    ; D87D
    STA ColourPattern           ; D87F
    JSR SetNewBallColour        ; D882
    RTS                         ; D885
ShowTaskBanner:
; $0606 < 8: sprite records $DA63 at ($80,$70) and $DA73+$0606 at ($A0,$70), $0606 += 1, held $20 frames; $0606 = 8: record $DA72 for $80 frames, then JSR GameMain (never returns)
    LDA TaskBannerNumber        ; D886
    CMP #$08                    ; D889
    BNE LD8BC                   ; D88B
    JSR JmpClrACTFun            ; D88D
    LDA #$00                    ; D890
    STA Addr8000Bank            ; D892
    JSR MapRom8000              ; D894
    LDA LDA72                   ; D897
    LDY #$70                    ; D89A
    LDX #$80                    ; D89C
    JSR DrawSpriteAt            ; D89E
LD8A1:
    LDA BannerTimer             ; D8A1
    CMP #$80                    ; D8A4
    BEQ LD8B1                   ; D8A6
    INC BannerTimer             ; D8A8
    JSR EndFrame                ; D8AB
    JMP LD8A1                   ; D8AE
LD8B1:
    LDA #$00                    ; D8B1
    STA PathSetOffset           ; D8B3
    JSR GameMain                ; D8B6
    JMP LD8F4                   ; D8B9
LD8BC:
    LDA #$00                    ; D8BC
    STA Addr8000Bank            ; D8BE
    JSR MapRom8000              ; D8C0
    LDA LDA63                   ; D8C3
    LDY #$70                    ; D8C6
    LDX #$80                    ; D8C8
    JSR DrawSpriteAt            ; D8CA
    LDA #$00                    ; D8CD
    STA Addr8000Bank            ; D8CF
    JSR MapRom8000              ; D8D1
    LDY TaskBannerNumber        ; D8D4
    LDA LDA73,Y                 ; D8D7
    LDY #$70                    ; D8DA
    LDX #$A0                    ; D8DC
    JSR DrawSpriteAt            ; D8DE
    INC TaskBannerNumber        ; D8E1
LD8E4:
    LDA BannerTimer             ; D8E4
    CMP #$20                    ; D8E7
    BEQ LD8F4                   ; D8E9
    INC BannerTimer             ; D8EB
    JSR EndFrame                ; D8EE
    JMP LD8E4                   ; D8F1
LD8F4:
    LDA #$00                    ; D8F4
    STA BannerTimer             ; D8F6
    JSR JmpClrACTFun            ; D8F9
    RTS                         ; D8FC
DrawPaddle:
; sprite record $DA7D + paddle position $0608 (set from the D-pad) at ($88,$60)
    LDA #$00                    ; D8FD
    STA Addr8000Bank            ; D8FF
    JSR MapRom8000              ; D901
    LDY PaddlePosition          ; D904
    LDA LDA7D,Y                 ; D907
    LDY #$60                    ; D90A
    LDX #$88                    ; D90C
    JSR DrawSpriteAt            ; D90E
    RTS                         ; D911
DrawPaddlesLayout1:
; levels 1-3 ($061D): sprite record $DA7B + paddle position $0608 at ($80,$60), ($40,$98) and ($BF,$98)
    LDA #$00                    ; D912
    STA Addr8000Bank            ; D914
    JSR MapRom8000              ; D916
    LDY PaddlePosition          ; D919
    LDA LDA7B,Y                 ; D91C
    LDX #$80                    ; D91F
    LDY #$60                    ; D921
    JSR DrawSpriteAt            ; D923
    LDA #$00                    ; D926
    STA Addr8000Bank            ; D928
    JSR MapRom8000              ; D92A
    LDY PaddlePosition          ; D92D
    LDA LDA7B,Y                 ; D930
    LDX #$40                    ; D933
    LDY #$98                    ; D935
    JSR DrawSpriteAt            ; D937
    LDA #$00                    ; D93A
    STA Addr8000Bank            ; D93C
    JSR MapRom8000              ; D93E
    LDY PaddlePosition          ; D941
    LDA LDA7B,Y                 ; D944
    LDX #$BF                    ; D947
    LDY #$98                    ; D949
    JSR DrawSpriteAt            ; D94B
    RTS                         ; D94E
DrawPaddlesLayout2:
; levels 4-5 ($061E): record $DA7D + $0608 at ($80,$60) and $DA7B + $0621 at ($7F,$90)
    LDA #$00                    ; D94F
    STA Addr8000Bank            ; D951
    JSR MapRom8000              ; D953
    LDY PaddlePosition          ; D956
    LDA LDA7D,Y                 ; D959
    LDX #$80                    ; D95C
    LDY #$60                    ; D95E
    JSR DrawSpriteAt            ; D960
    LDA #$00                    ; D963
    STA Addr8000Bank            ; D965
    JSR MapRom8000              ; D967
    LDY SecondPaddlePosition    ; D96A
    LDA LDA7B,Y                 ; D96D
    LDX #$7F                    ; D970
    LDY #$90                    ; D972
    JSR DrawSpriteAt            ; D974
    RTS                         ; D977
DrawPaddlesLayout3:
; levels 6-7 ($061F): record $DA7D + $0608 at ($80,$60) and $DA7B + $0621 at ($37,$98) and ($C7,$98)
    LDA #$00                    ; D978
    STA Addr8000Bank            ; D97A
    JSR MapRom8000              ; D97C
    LDY PaddlePosition          ; D97F
    LDA LDA7D,Y                 ; D982
    LDX #$80                    ; D985
    LDY #$60                    ; D987
    JSR DrawSpriteAt            ; D989
    LDA #$00                    ; D98C
    STA Addr8000Bank            ; D98E
    JSR MapRom8000              ; D990
    LDY SecondPaddlePosition    ; D993
    LDA LDA7B,Y                 ; D996
    LDX #$37                    ; D999
    LDY #$98                    ; D99B
    JSR DrawSpriteAt            ; D99D
    LDA #$00                    ; D9A0
    STA Addr8000Bank            ; D9A2
    JSR MapRom8000              ; D9A4
    LDY SecondPaddlePosition    ; D9A7
    LDA LDA7B,Y                 ; D9AA
    LDX #$C7                    ; D9AD
    LDY #$98                    ; D9AF
    JSR DrawSpriteAt            ; D9B1
    RTS                         ; D9B4
LD9B5:
; data region $1BD9B5-$1BD9B5 (table): first byte of a data block right after an RTS: the base of the table that the instruction at file $1BCEC9 reads; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr LD9C5                 ; D9B5
; data region $1BD9B7-$1BD9BC (table): bank 0DE: entries 1-3 ($D9D9, $DA03, $DA23) of the ball path table at $D9B5, indexed by $0617 (0; the set-up of tasks 2, 5 and 7 adds 2 at $D6B3-$D6B6, $D79A-$D79D and $D82D-$D830): path 1 on tasks 2-4, path 2 on tasks 5-6, path 3 on tasks 7-8
    .addr LD9D9                 ; D9B7
    .addr LDA03                 ; D9B9
    .addr LDA23                 ; D9BB
LD9BD:
    .addr LD9CF                 ; D9BD
; data region $1BD9BF-$1BD9C4 (table): bank 0DE: entries 1-3 ($D9EE, $DA13, $DA39) of the ball path table at $D9BD, indexed by $0617 like the one at $D9B5
    .addr LD9EE                 ; D9BF
    .addr LDA13                 ; D9C1
    .addr LDA39                 ; D9C3
LD9C5:
    .byte $00,$10,$FF,$88,$88,$88,$80,$10,$08,$10
LD9CF:
    .byte $87,$57,$00,$03,$04,$04,$2F,$DF,$D7,$DF
LD9D9:
; data region $1BD9D9-$1BDA4E (table): bank 0DE $D9D9-$DA4E: the six path records of ball paths 1-3 that the entries at $D9B7 and $D9BF point to, in the format of the records of path 0 at $D9C5 and $D9CF; used on tasks 2-8
    .byte $00,$10,$FF,$88,$88,$88,$80,$10,$FF,$80,$10,$08,$10,$08,$00,$10
    .byte $FF,$80,$10,$08,$10
LD9EE:
    .byte $80,$57,$00,$03,$09,$00,$3F,$8F,$03,$1F,$DF,$5F,$DF,$BF,$BF,$8F
    .byte $03,$9F,$DF,$DF,$DF
LDA03:
    .byte $00,$10,$FF,$88,$88,$88,$80,$10,$08,$10,$11,$FF,$80,$10,$08,$10
LDA13:
    .byte $80,$57,$00,$03,$04,$05,$1F,$DF,$DF,$DF,$87,$03,$5F,$DF,$9F,$DF
LDA23:
    .byte $00,$10,$FF,$88,$88,$88,$80,$10,$FF,$80,$10,$08,$10,$08,$10,$FF
    .byte $80,$10,$08,$10,$11,$10
LDA39:
    .byte $80,$57,$00,$03,$09,$0E,$37,$8F,$03,$1F,$DF,$4F,$DF,$C7,$8F,$03
    .byte $AF,$DF,$DF,$DF,$DF,$DF
LDA4F:
    .byte $00,$01,$02
; data region $1BDA52-$1BDA52 (unused): bank 0DE $DA52: fourth entry of the ball sprite table at $DA4F (colour 0); the index BallAnimFrame runs 0-2 (CMP #$03 at $C8B5), so it is never read
    .byte $03
LDA53:
    .byte $04,$05,$06
; data region $1BDA56-$1BDA56 (unused): bank 0DE $DA56: fourth entry of the ball sprite table at $DA53 (colour 1); BallAnimFrame runs 0-2
    .byte $07
LDA57:
; data region $1BDA57-$1BDA59 (table): bank 0DE: ball sprite table for colour 2 at $DA57, frames 0-2, read by LDA $DA57,Y at $CE6E with Y = BallAnimFrame (0-2)
    .byte $08,$09,$0A
; data region $1BDA5A-$1BDA5A (unused): bank 0DE $DA5A: fourth entry of the ball sprite table at $DA57; BallAnimFrame runs 0-2
    .byte $0B
LDA5B:
    .byte $0C,$0D,$0E
; data region $1BDA5E-$1BDA5E (unused): bank 0DE $DA5E: fourth entry of the ball sprite table at $DA5B (colour 3); BallAnimFrame runs 0-2
    .byte $0F
LDA5F:
; data region $1BDA5F-$1BDA61 (table): bank 0DE: ball sprite table for colour 4 at $DA5F, frames 0-2, read by LDA $DA5F,Y at $CEB2 with Y = BallAnimFrame (0-2)
    .byte $10,$11,$12
; data region $1BDA62-$1BDA62 (unused): bank 0DE $DA62: fourth entry of the ball sprite table at $DA5F; BallAnimFrame runs 0-2
    .byte $13
LDA63:
    .byte $14
LDA64:
    .byte $15,$16,$17,$18
LDA68:
    .byte $22,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
LDA72:
; data region $1BDA72-$1BDA72 (table): bank 0DE: sprite number read by LDA $DA72 at $D897
    .byte $2F
LDA73:
    .byte $23
; data region $1BDA74-$1BDA7A (table): bank 0DE: entries 1-7 of the banner sprite table at $DA73, read by LDA $DA73,Y at $D8D7 with Y = TaskBannerNumber (table up to $DA7B)
    .byte $24,$25,$26,$27,$28,$29,$2A
LDA7B:
; data region $1BDA7B-$1BDA7C (table): bank 0DE: paddle sprite table at $DA7B, read by LDA $DA7B,Y at $D91C/$D930/$D944/$D96D with Y = PaddlePosition
    .byte $2C,$2D
LDA7D:
    .byte $31,$32,$33
LDA80:
    .byte $34
LDA81:
    .byte $2E
LDA82:
    .byte $2B,$30
; data region $1BDA84-$1BDA84 (table): bank 0DE: entry 2 of the sprite table at $DA82, read by LDY #$02 / LDA $DA82,Y at $C97F
    .byte $36
LDA85:
    .byte $35,$00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5
    .byte $FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4
    .byte $FF,$9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78
    .byte $FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50
    .byte $FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F
    .byte $FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16
    .byte $FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07
    .byte $FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01
    .byte $FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04
    .byte $FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12
    .byte $FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28
    .byte $FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47
    .byte $FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D
    .byte $FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99
    .byte $FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8
    .byte $FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA
    .byte $FF,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B
    .byte $00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C
    .byte $00,$61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88
    .byte $00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0
    .byte $00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1
    .byte $00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA
    .byte $00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9
    .byte $00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF
    .byte $00
; data region $1BDC06-$1BDC07 (unused): the word $0100 at entry 192 of the library 256-word sine table $DA86 (the rest of the sine and cosine tables counts as copies of Pool Pro's, which has $00FF here; the same $0100 variant as Road Race $CED0 and Fungi); no instruction operand or immediate pair in Paddle Ball reaches $DA86-$DE85 (the nearest reads are LDA $DA80/$DA81/$DA85 at $D52C/$C943/$C922, before the table)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $1BDC86-$1BDC87 (unused): the word $0100, first entry of the library cosine table $DC86; same variant and same check as $DC06
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $1BDE86-$1BDF86 (unused): bank 0DE $DE86-$DF86: arctangent table, 257 bytes rising from 0 to $20 (an eighth of a turn) for the ratio smaller/larger x 256; the same bytes are Earth'sstarfighter's aim-angle table at $8E28 (bank 040, read by GetAimAngle, LDA $8E28,Y at $D929); nothing in Paddle Ball points to it
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02
    .byte $02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04
    .byte $05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07
    .byte $07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09
    .byte $09,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10
    .byte $10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12
    .byte $12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16
    .byte $16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
    .byte $18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A
    .byte $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B
    .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D
    .byte $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F
    .byte $20
; data region $1BDF87-$1BDFC6 (unused): bank 0DE $DF87-$DFC6: 64-byte table that follows the arctangent table in the library data (two runs of 32 values stepping by 8, $BC down to $C4 and $44 up to $3C); the same bytes sit after the same table in Road Race, Matching Diamonds, Globs, Space Shooter, Bird Craze and Go Bang; nothing in Paddle Ball points to it
    .byte $BC,$B4,$AC,$A4,$9C,$94,$8C,$84,$7C,$74,$6C,$64,$5C,$54,$4C,$44
    .byte $3C,$04,$2C,$24,$1C,$14,$0C,$04,$FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4
    .byte $44,$4C,$54,$5C,$64,$6C,$74,$7C,$84,$8C,$94,$9C,$A4,$AC,$B4,$BC
    .byte $C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC,$04,$0C,$14,$1C,$24,$2C,$34,$3C
; data region $1BDFC7-$1BDFE7 (other): bank 0DE $DFC7-$DFE7: $00 fill to the end of the bank after the last table
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
; data region $1BDFEA-$1BDFED (other): bank 0DE $DFEA-$DFED: $00 fill to the end of the bank
    .byte $00,$00,$00,$00,$00,$00
; data region $1BDFF0-$1BDFFD (other): bank 0DE $DFF0-$DFFD: $00 fill to the end of the bank
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
