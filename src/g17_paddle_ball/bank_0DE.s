; Paddle Ball -- bank $0DE, file $1BC000-$1BDFFF, CPU $C000-$DFFF
; code 5363 bytes, CPU data 1222, graphics 6, untouched 4336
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
    .byte $60
InitGameVars:
; level $0602 = 0, flags cleared, the five ball positions ($0623/$0624 ...) at ($48,$23)
    LDA #$00                    ; C49A
    STA $0602                   ; C49C
    LDA #$00                    ; C49F
    STA $0605                   ; C4A1
    LDA #$00                    ; C4A4
    STA $061D                   ; C4A6
    LDA #$00                    ; C4A9
    STA $061E                   ; C4AB
    LDA #$00                    ; C4AE
    STA $061F                   ; C4B0
    LDA #$00                    ; C4B3
    STA $063E                   ; C4B5
    LDA #$00                    ; C4B8
    STA $0603                   ; C4BA
    STA $0604                   ; C4BD
    LDA #$00                    ; C4C0
    STA $063D                   ; C4C2
    LDA #$48                    ; C4C5
    STA $0623                   ; C4C7
    STA $0626                   ; C4CA
    STA $0629                   ; C4CD
    STA $062C                   ; C4D0
    STA $0638                   ; C4D3
    LDA #$23                    ; C4D6
    STA $0624                   ; C4D8
    STA $0627                   ; C4DB
    STA $062A                   ; C4DE
    STA $062D                   ; C4E1
    STA $0639                   ; C4E4
    LDA #$00                    ; C4E7
    STA $0606                   ; C4E9
    LDA #$00                    ; C4EC
    STA $0607                   ; C4EE
    LDA #$02                    ; C4F1
    STA $0608                   ; C4F3
    LDA #$00                    ; C4F6
    STA $0609                   ; C4F8
    LDA #$00                    ; C4FB
    STA $060A                   ; C4FD
    LDA #$00                    ; C500
    STA $060B                   ; C502
    LDA #$00                    ; C505
    STA $060C                   ; C507
    LDA #$00                    ; C50A
    STA $060D                   ; C50C
    LDA #$00                    ; C50F
    STA $060E                   ; C511
    LDA #$00                    ; C514
    STA $060F                   ; C516
    LDA #$00                    ; C519
    STA $0610                   ; C51B
    LDA #$00                    ; C51E
    STA $0611                   ; C520
    LDA #$00                    ; C523
    STA $0612                   ; C525
    LDA #$00                    ; C528
    STA $0613                   ; C52A
    LDA #$00                    ; C52D
    STA $0615                   ; C52F
    LDA #$00                    ; C532
    STA $0614                   ; C534
    LDA #$00                    ; C537
    STA $0616                   ; C539
    LDA #$00                    ; C53C
    STA $0617                   ; C53E
    LDA #$00                    ; C541
    STA $0618                   ; C543
    LDA #$00                    ; C546
    STA $0619                   ; C548
    LDA #$00                    ; C54B
    STA $061B                   ; C54D
    LDA #$00                    ; C550
    STA $061C                   ; C552
    LDA #$00                    ; C555
    STA $0620                   ; C557
    LDA #$00                    ; C55A
    STA $0621                   ; C55C
    LDA #$00                    ; C55F
    STA $062E                   ; C561
    STA $0633                   ; C564
    STA $0634                   ; C567
    STA $0635                   ; C56A
    STA $0636                   ; C56D
LC570:
    LDA #$00                    ; C570
LC572:
    STA $062F                   ; C572
    STA $0630                   ; C575
    STA $0631                   ; C578
    STA $0632                   ; C57B
    STA $063A                   ; C57E
    LDA #$00                    ; C581
    STA $0622                   ; C583
    STA $0625                   ; C586
    STA $0628                   ; C589
    STA $062B                   ; C58C
    STA $0637                   ; C58F
    LDA #$00                    ; C592
    STA $063B                   ; C594
    STA $063C                   ; C597
    LDA #$00                    ; C59A
    STA $063F                   ; C59C
    LDA #$00                    ; C59F
    STA $0640                   ; C5A1
    STA $0641                   ; C5A4
    STA $0642                   ; C5A7
    STA $0643                   ; C5AA
    STA $0644                   ; C5AD
    STA $0645                   ; C5B0
    LDA #$00                    ; C5B3
    STA $0646                   ; C5B5
    STA $0647                   ; C5B8
    STA $0648                   ; C5BB
    STA $0649                   ; C5BE
    STA $064A                   ; C5C1
    LDA #$00                    ; C5C4
    STA $0655                   ; C5C6
    LDA #$00                    ; C5C9
    STA $0656                   ; C5CB
    STA $0656                   ; C5CE
    LDA #$00                    ; C5D1
    STA $0659                   ; C5D3
    STA $0602                   ; C5D6
    RTS                         ; C5D9
    LDA #$00                    ; C5DA
    STA $58                     ; C5DC
    LDA #$00                    ; C5DE
    STA $59                     ; C5E0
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
    STA $B3                     ; C5F8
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
    STA $58                     ; C623
    LDA #$00                    ; C625
    STA $59                     ; C627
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
    STA $05CD                   ; C68C
RunGameFrameLoop:
; top of RunGame's frame loop (JMP from its end at $C8FD): JmpClrACTFun, paddles, balls, pause test
    JSR JmpClrACTFun            ; C68F
    LDA $0605                   ; C692
    CMP #$01                    ; C695
    BNE LC69C                   ; C697
    JSR DrawPaddle              ; C699
LC69C:
    LDA $061D                   ; C69C
    CMP #$01                    ; C69F
    BNE LC6A6                   ; C6A1
    JSR DrawPaddlesLayout1      ; C6A3
LC6A6:
    LDA $061E                   ; C6A6
    CMP #$01                    ; C6A9
    BNE LC6B0                   ; C6AB
    JSR DrawPaddlesLayout2      ; C6AD
LC6B0:
    LDA $061F                   ; C6B0
    CMP #$01                    ; C6B3
    BNE LC6BA                   ; C6B5
    JSR DrawPaddlesLayout3      ; C6B7
LC6BA:
    JSR JmpBiosKeyFun           ; C6BA
    LDA PadPressed              ; C6BD
    AND #$02                    ; C6BF
    BEQ LC6CB                   ; C6C1
    LDA #$00                    ; C6C3
    STA $0608                   ; C6C5
    STA $0621                   ; C6C8
LC6CB:
    LDA PadPressed              ; C6CB
    AND #$01                    ; C6CD
    BEQ LC6D9                   ; C6CF
    LDA #$01                    ; C6D1
    STA $0608                   ; C6D3
    STA $0621                   ; C6D6
LC6D9:
    LDA $0620                   ; C6D9
    CMP #$00                    ; C6DC
    BNE LC6F6                   ; C6DE
    LDA PadPressed              ; C6E0
    AND #$08                    ; C6E2
    BEQ LC6EB                   ; C6E4
    LDA #$02                    ; C6E6
    STA $0608                   ; C6E8
LC6EB:
    LDA PadPressed              ; C6EB
    AND #$04                    ; C6ED
    BEQ LC6F6                   ; C6EF
    LDA #$02                    ; C6F1
    STA $0608                   ; C6F3
LC6F6:
    JSR ReleaseBallOnTimer      ; C6F6
    LDA $062F                   ; C6F9
    CMP #$01                    ; C6FC
    BNE LC74D                   ; C6FE
    LDA $0622                   ; C700
    STA $0613                   ; C703
    LDA $0623                   ; C706
    STA $060A                   ; C709
    LDA $0624                   ; C70C
    STA $060B                   ; C70F
    LDA $0640                   ; C712
    STA $063F                   ; C715
    JSR DrawBall                ; C718
    LDA $060A                   ; C71B
    STA $0623                   ; C71E
    LDA $060B                   ; C721
    STA $0624                   ; C724
    CMP #$DF                    ; C727
    BNE LC747                   ; C729
    LDA #$00                    ; C72B
    STA $0622                   ; C72D
    LDA #$00                    ; C730
    STA $062F                   ; C732
    LDA #$00                    ; C735
    STA $063F                   ; C737
    LDA #$48                    ; C73A
    STA $0623                   ; C73C
    LDA #$23                    ; C73F
    STA $0624                   ; C741
    JMP LC74D                   ; C744
LC747:
    LDA $0613                   ; C747
    STA $0622                   ; C74A
LC74D:
    LDA $0630                   ; C74D
    CMP #$01                    ; C750
    BNE LC7A1                   ; C752
    LDA $0625                   ; C754
    STA $0613                   ; C757
    LDA $0626                   ; C75A
    STA $060A                   ; C75D
    LDA $0627                   ; C760
    STA $060B                   ; C763
    LDA $0641                   ; C766
    STA $063F                   ; C769
    JSR DrawBall                ; C76C
    LDA $060A                   ; C76F
    STA $0626                   ; C772
    LDA $060B                   ; C775
    STA $0627                   ; C778
    CMP #$DF                    ; C77B
    BNE LC79B                   ; C77D
    LDA #$00                    ; C77F
    STA $0625                   ; C781
    LDA #$00                    ; C784
    STA $0630                   ; C786
    LDA #$00                    ; C789
    STA $063F                   ; C78B
    LDA #$48                    ; C78E
    STA $0626                   ; C790
    LDA #$23                    ; C793
    STA $0627                   ; C795
    JMP LC7A1                   ; C798
LC79B:
    LDA $0613                   ; C79B
    STA $0625                   ; C79E
LC7A1:
    LDA $0631                   ; C7A1
    CMP #$01                    ; C7A4
    BNE LC7F5                   ; C7A6
    LDA $0628                   ; C7A8
    STA $0613                   ; C7AB
    LDA $0629                   ; C7AE
    STA $060A                   ; C7B1
    LDA $062A                   ; C7B4
    STA $060B                   ; C7B7
    LDA $0642                   ; C7BA
    STA $063F                   ; C7BD
    JSR DrawBall                ; C7C0
    LDA $060A                   ; C7C3
    STA $0629                   ; C7C6
    LDA $060B                   ; C7C9
    STA $062A                   ; C7CC
    CMP #$DF                    ; C7CF
    BNE LC7EF                   ; C7D1
    LDA #$00                    ; C7D3
    STA $0628                   ; C7D5
    LDA #$00                    ; C7D8
    STA $0631                   ; C7DA
    LDA #$00                    ; C7DD
    STA $063F                   ; C7DF
    LDA #$48                    ; C7E2
    STA $0629                   ; C7E4
    LDA #$23                    ; C7E7
    STA $062A                   ; C7E9
    JMP LC7F5                   ; C7EC
LC7EF:
    LDA $0613                   ; C7EF
    STA $0628                   ; C7F2
LC7F5:
    LDA $0632                   ; C7F5
    CMP #$01                    ; C7F8
    BNE LC849                   ; C7FA
    LDA $062B                   ; C7FC
    STA $0613                   ; C7FF
    LDA $062C                   ; C802
    STA $060A                   ; C805
    LDA $062D                   ; C808
    STA $060B                   ; C80B
    LDA $0643                   ; C80E
    STA $063F                   ; C811
    JSR DrawBall                ; C814
    LDA $060A                   ; C817
    STA $062C                   ; C81A
    LDA $060B                   ; C81D
    STA $062D                   ; C820
    CMP #$DF                    ; C823
    BNE LC843                   ; C825
    LDA #$00                    ; C827
    STA $062B                   ; C829
    LDA #$00                    ; C82C
    STA $0632                   ; C82E
    LDA #$00                    ; C831
    STA $063F                   ; C833
    LDA #$48                    ; C836
    STA $062C                   ; C838
    LDA #$23                    ; C83B
    STA $062D                   ; C83D
    JMP LC849                   ; C840
LC843:
    LDA $0613                   ; C843
    STA $062B                   ; C846
LC849:
    LDA $063A                   ; C849
    CMP #$01                    ; C84C
    BNE LC89D                   ; C84E
    LDA $0637                   ; C850
    STA $0613                   ; C853
    LDA $0638                   ; C856
    STA $060A                   ; C859
    LDA $0639                   ; C85C
    STA $060B                   ; C85F
    LDA $0644                   ; C862
    STA $063F                   ; C865
    JSR DrawBall                ; C868
    LDA $060A                   ; C86B
    STA $0638                   ; C86E
    LDA $060B                   ; C871
    STA $0639                   ; C874
    CMP #$DF                    ; C877
    BNE LC897                   ; C879
    LDA #$00                    ; C87B
    STA $0637                   ; C87D
    LDA #$00                    ; C880
    STA $063A                   ; C882
    LDA #$00                    ; C885
    STA $063F                   ; C887
    LDA #$48                    ; C88A
    STA $0638                   ; C88C
    LDA #$23                    ; C88F
    STA $0639                   ; C891
    JMP LC89D                   ; C894
LC897:
    LDA $0613                   ; C897
    STA $0637                   ; C89A
LC89D:
    JSR UpdateTaskStatus        ; C89D
    INC $0610                   ; C8A0
    LDA $0610                   ; C8A3
    CMP #$05                    ; C8A6
    BNE LC8BE                   ; C8A8
    LDA #$00                    ; C8AA
    STA $0610                   ; C8AC
    INC $0609                   ; C8AF
    LDA $0609                   ; C8B2
    CMP #$03                    ; C8B5
    BNE LC8BE                   ; C8B7
    LDA #$00                    ; C8B9
    STA $0609                   ; C8BB
LC8BE:
    JSR EndFrame                ; C8BE
    LDA $063E                   ; C8C1
    CMP #$01                    ; C8C4
    BNE LC8E3                   ; C8C6
    LDA #$00                    ; C8C8
    STA $063E                   ; C8CA
    LDA $0602                   ; C8CD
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
    STA $0650                   ; C8E5
    STA $0651                   ; C8E8
    STA $0652                   ; C8EB
    STA $0653                   ; C8EE
    STA $0654                   ; C8F1
    LDA PadPressed              ; C8F4
    AND #$10                    ; C8F6
    BEQ LC8FD                   ; C8F8
    JSR WaitWhilePaused         ; C8FA
LC8FD:
    JMP RunGameFrameLoop        ; C8FD
    .byte $AD,$02,$06,$C9,$08,$F0,$03,$20,$5C,$D5,$20,$86,$D8,$4C,$8F,$C6
    .byte $20,$F6,$E4,$A9,$00,$85,$47,$60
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
    LDA $0602                   ; C960
    CMP #$03                    ; C963
    BEQ LC978                   ; C965
    LDA $0602                   ; C967
    CMP #$04                    ; C96A
    BEQ LC978                   ; C96C
    LDA $0602                   ; C96E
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
    LDA $064B                   ; C9A1
    CLC                         ; C9A4
    ADC $064C                   ; C9A5
    CLC                         ; C9A8
    ADC $064D                   ; C9A9
    CLC                         ; C9AC
    ADC $064E                   ; C9AD
    CLC                         ; C9B0
    ADC $064F                   ; C9B1
    STA $0656                   ; C9B4
    STA $065D                   ; C9B7
    CMP #$0A                    ; C9BA
    BCC LC9CC                   ; C9BC
    LDA $0656                   ; C9BE
    CLC                         ; C9C1
    SBC #$09                    ; C9C2
    STA $0656                   ; C9C4
    LDA #$01                    ; C9C7
    STA $0657                   ; C9C9
LC9CC:
    LDA #$00                    ; C9CC
    STA Addr8000Bank            ; C9CE
    JSR MapRom8000              ; C9D0
    LDY $0656                   ; C9D3
    LDA LDA68,Y                 ; C9D6
    LDY #$33                    ; C9D9
    LDX #$D5                    ; C9DB
    JSR DrawSpriteAt            ; C9DD
    LDA #$00                    ; C9E0
    STA Addr8000Bank            ; C9E2
    JSR MapRom8000              ; C9E4
    LDY $0657                   ; C9E7
    LDA LDA68,Y                 ; C9EA
    LDY #$33                    ; C9ED
    LDX #$CD                    ; C9EF
    JSR DrawSpriteAt            ; C9F1
    LDA $063B                   ; C9F4
    CMP #$0A                    ; C9F7
    BNE LCA03                   ; C9F9
    LDA #$00                    ; C9FB
    STA $063B                   ; C9FD
    INC $063C                   ; CA00
LCA03:
    LDA $063D                   ; CA03
    CMP #$14                    ; CA06
    BEQ LCA0D                   ; CA08
    JMP LCABC                   ; CA0A
LCA0D:
    LDA #$00                    ; CA0D
    STA $063D                   ; CA0F
    STA $063B                   ; CA12
    STA $063C                   ; CA15
    JSR JmpClrACTFun            ; CA18
    LDA $065D                   ; CA1B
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
    LDY $0656                   ; CA50
    LDA LDA68,Y                 ; CA53
    LDY #$33                    ; CA56
    LDX #$D5                    ; CA58
    JSR DrawSpriteAt            ; CA5A
    LDA #$00                    ; CA5D
    STA Addr8000Bank            ; CA5F
    JSR MapRom8000              ; CA61
    LDY $0657                   ; CA64
    LDA LDA68,Y                 ; CA67
    LDY #$33                    ; CA6A
    LDX #$CD                    ; CA6C
    JSR DrawSpriteAt            ; CA6E
LCA71:
    LDA $0657                   ; CA71
    CMP #$01                    ; CA74
    BNE LCAB9                   ; CA76
    LDA $0602                   ; CA78
    CMP #$03                    ; CA7B
    BEQ LCA90                   ; CA7D
    LDA $0602                   ; CA7F
    CMP #$04                    ; CA82
    BEQ LCA90                   ; CA84
    LDA $0602                   ; CA86
    CMP #$05                    ; CA89
    BEQ LCA90                   ; CA8B
    JMP LCA9A                   ; CA8D
LCA90:
    LDA $0656                   ; CA90
    CMP #$06                    ; CA93
    BCC LCAB9                   ; CA95
    JMP LCAA1                   ; CA97
LCA9A:
    LDA $0656                   ; CA9A
    CMP #$07                    ; CA9D
    BCC LCAB9                   ; CA9F
LCAA1:
    LDA $0659                   ; CAA1
    CMP #$60                    ; CAA4
    BEQ LCAB1                   ; CAA6
    JSR EndFrame                ; CAA8
    INC $0659                   ; CAAB
    JMP LCAA1                   ; CAAE
LCAB1:
    LDA #$01                    ; CAB1
    STA $063E                   ; CAB3
    JMP LCABC                   ; CAB6
LCAB9:
    JSR EndGameAndRestart       ; CAB9
LCABC:
    RTS                         ; CABC
ReleaseBallOnTimer:
; every $48 frames (unless $063C = 2): the first free ball slot of five ($062F-$0632, $063A) gets SetNewBallColour, is marked in use, and $063B counts up
    INC $062E                   ; CABD
    LDA $062E                   ; CAC0
    CMP #$48                    ; CAC3
    BEQ LCACA                   ; CAC5
    JMP LCB3F                   ; CAC7
LCACA:
    LDA #$00                    ; CACA
    STA $062E                   ; CACC
    LDA $063C                   ; CACF
    CMP #$02                    ; CAD2
    BNE LCAD9                   ; CAD4
    JMP LCB3F                   ; CAD6
LCAD9:
    LDA $062F                   ; CAD9
    CMP #$00                    ; CADC
    BNE LCAEE                   ; CADE
    JSR SetNewBallColour        ; CAE0
    LDA #$01                    ; CAE3
    STA $062F                   ; CAE5
    INC $063B                   ; CAE8
    JMP LCB3F                   ; CAEB
LCAEE:
    LDA $0630                   ; CAEE
    CMP #$00                    ; CAF1
    BNE LCB03                   ; CAF3
    JSR SetNewBallColour        ; CAF5
    LDA #$01                    ; CAF8
    STA $0630                   ; CAFA
    INC $063B                   ; CAFD
    JMP LCB3F                   ; CB00
LCB03:
    LDA $0631                   ; CB03
    CMP #$00                    ; CB06
    BNE LCB18                   ; CB08
    JSR SetNewBallColour        ; CB0A
    LDA #$01                    ; CB0D
    STA $0631                   ; CB0F
    INC $063B                   ; CB12
    JMP LCB3F                   ; CB15
LCB18:
    LDA $0632                   ; CB18
    CMP #$00                    ; CB1B
    BNE LCB2D                   ; CB1D
    JSR SetNewBallColour        ; CB1F
    LDA #$01                    ; CB22
    STA $0632                   ; CB24
    INC $063B                   ; CB27
    JMP LCB3F                   ; CB2A
LCB2D:
    LDA $063A                   ; CB2D
    CMP #$00                    ; CB30
    BNE LCB3F                   ; CB32
    JSR SetNewBallColour        ; CB34
    LDA #$01                    ; CB37
    STA $063A                   ; CB39
    INC $063B                   ; CB3C
LCB3F:
    RTS                         ; CB3F
SetNewBallColour:
; by level pattern $0645: the record/colour of the first free ball slot ($0640-$0644) from a fixed sequence
    LDA $0645                   ; CB40
    CMP #$09                    ; CB43
    BNE LCB8F                   ; CB45
    LDA $062F                   ; CB47
    CMP #$00                    ; CB4A
    BNE LCB56                   ; CB4C
    LDA #$00                    ; CB4E
    STA $0640                   ; CB50
    JMP LCB8F                   ; CB53
LCB56:
    LDA $0630                   ; CB56
    CMP #$00                    ; CB59
    BNE LCB65                   ; CB5B
    LDA #$01                    ; CB5D
    STA $0641                   ; CB5F
    JMP LCB8F                   ; CB62
LCB65:
    LDA $0631                   ; CB65
    CMP #$00                    ; CB68
    BNE LCB74                   ; CB6A
    LDA #$03                    ; CB6C
    STA $0642                   ; CB6E
    JMP LCB8F                   ; CB71
LCB74:
    LDA $0632                   ; CB74
    CMP #$00                    ; CB77
    BNE LCB83                   ; CB79
    LDA #$00                    ; CB7B
    STA $0643                   ; CB7D
    JMP LCB8F                   ; CB80
LCB83:
    LDA $063A                   ; CB83
    CMP #$00                    ; CB86
    BNE LCB8F                   ; CB88
    LDA #$01                    ; CB8A
    STA $0644                   ; CB8C
LCB8F:
    LDA $0645                   ; CB8F
    CMP #$11                    ; CB92
    BNE LCBDE                   ; CB94
    LDA $062F                   ; CB96
    CMP #$00                    ; CB99
    BNE LCBA5                   ; CB9B
    LDA #$04                    ; CB9D
    STA $0640                   ; CB9F
    JMP LCBDE                   ; CBA2
LCBA5:
    LDA $0630                   ; CBA5
    CMP #$00                    ; CBA8
    BNE LCBB4                   ; CBAA
    LDA #$00                    ; CBAC
    STA $0641                   ; CBAE
    JMP LCBDE                   ; CBB1
LCBB4:
    LDA $0631                   ; CBB4
    CMP #$00                    ; CBB7
    BNE LCBC3                   ; CBB9
    LDA #$04                    ; CBBB
    STA $0642                   ; CBBD
    JMP LCBDE                   ; CBC0
LCBC3:
    LDA $0632                   ; CBC3
    CMP #$00                    ; CBC6
    BNE LCBD2                   ; CBC8
    LDA #$00                    ; CBCA
    STA $0643                   ; CBCC
    JMP LCBDE                   ; CBCF
LCBD2:
    LDA $063A                   ; CBD2
    CMP #$00                    ; CBD5
    BNE LCBDE                   ; CBD7
    LDA #$04                    ; CBD9
    STA $0644                   ; CBDB
LCBDE:
    LDA $0645                   ; CBDE
    CMP #$17                    ; CBE1
    BNE LCC2D                   ; CBE3
    LDA $062F                   ; CBE5
    CMP #$00                    ; CBE8
    BNE LCBF4                   ; CBEA
    LDA #$00                    ; CBEC
    STA $0640                   ; CBEE
    JMP LCC2D                   ; CBF1
LCBF4:
    LDA $0630                   ; CBF4
    CMP #$00                    ; CBF7
    BNE LCC03                   ; CBF9
    LDA #$01                    ; CBFB
    STA $0641                   ; CBFD
    JMP LCC2D                   ; CC00
LCC03:
    LDA $0631                   ; CC03
    CMP #$00                    ; CC06
    BNE LCC12                   ; CC08
    LDA #$02                    ; CC0A
    STA $0642                   ; CC0C
    JMP LCC2D                   ; CC0F
LCC12:
    LDA $0632                   ; CC12
    CMP #$00                    ; CC15
    BNE LCC21                   ; CC17
    .byte $A9,$04,$8D,$43,$06,$4C,$2D,$CC
LCC21:
    LDA $063A                   ; CC21
    CMP #$00                    ; CC24
    BNE LCC2D                   ; CC26
    LDA #$04                    ; CC28
    STA $0644                   ; CC2A
LCC2D:
    LDA $0645                   ; CC2D
    CMP #$07                    ; CC30
    BNE LCC7C                   ; CC32
    LDA $062F                   ; CC34
    CMP #$00                    ; CC37
    BNE LCC43                   ; CC39
    LDA #$00                    ; CC3B
    STA $0640                   ; CC3D
    JMP LCC7C                   ; CC40
LCC43:
    LDA $0630                   ; CC43
    CMP #$00                    ; CC46
    BNE LCC52                   ; CC48
    LDA #$01                    ; CC4A
    STA $0641                   ; CC4C
    JMP LCC7C                   ; CC4F
LCC52:
    LDA $0631                   ; CC52
    CMP #$00                    ; CC55
    BNE LCC61                   ; CC57
    LDA #$02                    ; CC59
    STA $0642                   ; CC5B
    JMP LCC7C                   ; CC5E
LCC61:
    LDA $0632                   ; CC61
    CMP #$00                    ; CC64
    BNE LCC70                   ; CC66
    LDA #$01                    ; CC68
    STA $0643                   ; CC6A
    JMP LCC7C                   ; CC6D
LCC70:
    LDA $063A                   ; CC70
    CMP #$00                    ; CC73
    BNE LCC7C                   ; CC75
    LDA #$00                    ; CC77
    STA $0644                   ; CC79
LCC7C:
    LDA $0645                   ; CC7C
    CMP #$0F                    ; CC7F
    BNE LCCCB                   ; CC81
    LDA $062F                   ; CC83
    CMP #$00                    ; CC86
    BNE LCC92                   ; CC88
    LDA #$00                    ; CC8A
    STA $0640                   ; CC8C
    JMP LCCCB                   ; CC8F
LCC92:
    LDA $0630                   ; CC92
    CMP #$00                    ; CC95
    BNE LCCA1                   ; CC97
    LDA #$01                    ; CC99
    STA $0641                   ; CC9B
    JMP LCCCB                   ; CC9E
LCCA1:
    LDA $0631                   ; CCA1
    CMP #$00                    ; CCA4
    BNE LCCB0                   ; CCA6
    LDA #$02                    ; CCA8
    STA $0642                   ; CCAA
    JMP LCCCB                   ; CCAD
LCCB0:
    LDA $0632                   ; CCB0
    CMP #$00                    ; CCB3
    BNE LCCBF                   ; CCB5
    LDA #$03                    ; CCB7
    STA $0643                   ; CCB9
    JMP LCCCB                   ; CCBC
LCCBF:
    LDA $063A                   ; CCBF
    CMP #$00                    ; CCC2
    BNE LCCCB                   ; CCC4
    LDA #$00                    ; CCC6
    STA $0644                   ; CCC8
LCCCB:
    LDA $0645                   ; CCCB
    CMP #$06                    ; CCCE
    BNE LCD1A                   ; CCD0
    LDA $062F                   ; CCD2
    CMP #$00                    ; CCD5
    BNE LCCE1                   ; CCD7
    LDA #$01                    ; CCD9
    STA $0640                   ; CCDB
    JMP LCD1A                   ; CCDE
LCCE1:
    LDA $0630                   ; CCE1
    CMP #$00                    ; CCE4
    BNE LCCF0                   ; CCE6
    LDA #$03                    ; CCE8
    STA $0641                   ; CCEA
    JMP LCD1A                   ; CCED
LCCF0:
    LDA $0631                   ; CCF0
    CMP #$00                    ; CCF3
    BNE LCCFF                   ; CCF5
    LDA #$01                    ; CCF7
    STA $0642                   ; CCF9
    JMP LCD1A                   ; CCFC
LCCFF:
    LDA $0632                   ; CCFF
    CMP #$00                    ; CD02
    BNE LCD0E                   ; CD04
    .byte $A9,$03,$8D,$43,$06,$4C,$1A,$CD
LCD0E:
    LDA $063A                   ; CD0E
    CMP #$00                    ; CD11
    BNE LCD1A                   ; CD13
    LDA #$01                    ; CD15
    STA $0644                   ; CD17
LCD1A:
    LDA $0645                   ; CD1A
    CMP #$1F                    ; CD1D
    BNE LCD69                   ; CD1F
    LDA $062F                   ; CD21
    CMP #$00                    ; CD24
    BNE LCD30                   ; CD26
    LDA #$00                    ; CD28
    STA $0640                   ; CD2A
    JMP LCD69                   ; CD2D
LCD30:
    LDA $0630                   ; CD30
    CMP #$00                    ; CD33
    BNE LCD3F                   ; CD35
    LDA #$01                    ; CD37
    STA $0641                   ; CD39
    JMP LCD69                   ; CD3C
LCD3F:
    LDA $0631                   ; CD3F
    CMP #$00                    ; CD42
    BNE LCD4E                   ; CD44
    LDA #$02                    ; CD46
    STA $0642                   ; CD48
    JMP LCD69                   ; CD4B
LCD4E:
    LDA $0632                   ; CD4E
    CMP #$00                    ; CD51
    BNE LCD5D                   ; CD53
    LDA #$03                    ; CD55
    STA $0643                   ; CD57
    JMP LCD69                   ; CD5A
LCD5D:
    LDA $063A                   ; CD5D
    CMP #$00                    ; CD60
    BNE LCD69                   ; CD62
    LDA #$04                    ; CD64
    STA $0644                   ; CD66
LCD69:
    LDA $0645                   ; CD69
    CMP #$18                    ; CD6C
    BNE LCDB8                   ; CD6E
    LDA $062F                   ; CD70
    CMP #$00                    ; CD73
    BNE LCD7F                   ; CD75
    LDA #$00                    ; CD77
    STA $0640                   ; CD79
    JMP LCDB8                   ; CD7C
LCD7F:
    LDA $0630                   ; CD7F
    CMP #$00                    ; CD82
    BNE LCD8E                   ; CD84
    LDA #$01                    ; CD86
    STA $0641                   ; CD88
    JMP LCDB8                   ; CD8B
LCD8E:
    LDA $0631                   ; CD8E
    CMP #$00                    ; CD91
    BNE LCD9D                   ; CD93
    LDA #$03                    ; CD95
    STA $0642                   ; CD97
    JMP LCDB8                   ; CD9A
LCD9D:
    LDA $0632                   ; CD9D
    CMP #$00                    ; CDA0
    BNE LCDAC                   ; CDA2
    LDA #$04                    ; CDA4
    STA $0643                   ; CDA6
    JMP LCDB8                   ; CDA9
LCDAC:
    LDA $063A                   ; CDAC
    CMP #$00                    ; CDAF
    BNE LCDB8                   ; CDB1
    LDA #$04                    ; CDB3
    STA $0644                   ; CDB5
LCDB8:
    LDA $0645                   ; CDB8
    CMP #$0D                    ; CDBB
    BNE LCE07                   ; CDBD
    LDA $062F                   ; CDBF
    CMP #$00                    ; CDC2
    BNE LCDCE                   ; CDC4
    LDA #$00                    ; CDC6
    STA $0640                   ; CDC8
    JMP LCE07                   ; CDCB
LCDCE:
    LDA $0630                   ; CDCE
    CMP #$00                    ; CDD1
    BNE LCDDD                   ; CDD3
    LDA #$02                    ; CDD5
    STA $0641                   ; CDD7
    JMP LCE07                   ; CDDA
LCDDD:
    LDA $0631                   ; CDDD
    CMP #$00                    ; CDE0
    BNE LCDEC                   ; CDE2
    LDA #$03                    ; CDE4
    STA $0642                   ; CDE6
    JMP LCE07                   ; CDE9
LCDEC:
    LDA $0632                   ; CDEC
    CMP #$00                    ; CDEF
    BNE LCDFB                   ; CDF1
    LDA #$02                    ; CDF3
    STA $0643                   ; CDF5
    JMP LCE07                   ; CDF8
LCDFB:
    LDA $063A                   ; CDFB
    CMP #$00                    ; CDFE
    BNE LCE07                   ; CE00
    LDA #$00                    ; CE02
    .byte $8D,$44,$06
LCE07:
    RTS                         ; CE07
DrawBall:
; sprite record for colour $0609 from the table picked by $063F, at the current ball position $060A/$060B; flags $0650-$0654
    LDA #$00                    ; CE08
    STA $0650                   ; CE0A
    STA $0651                   ; CE0D
    STA $0652                   ; CE10
    STA $0653                   ; CE13
    STA $0654                   ; CE16
    LDA $063F                   ; CE19
    CMP #$00                    ; CE1C
    BNE LCE3B                   ; CE1E
    LDA #$00                    ; CE20
    STA Addr8000Bank            ; CE22
    JSR MapRom8000              ; CE24
    LDY $0609                   ; CE27
    LDA LDA4F,Y                 ; CE2A
    LDY $060B                   ; CE2D
    LDX $060A                   ; CE30
    JSR DrawSpriteAt            ; CE33
    LDA #$01                    ; CE36
    STA $0650                   ; CE38
LCE3B:
    LDA $063F                   ; CE3B
    CMP #$01                    ; CE3E
    BNE LCE5D                   ; CE40
    LDA #$00                    ; CE42
    STA Addr8000Bank            ; CE44
    JSR MapRom8000              ; CE46
    LDY $0609                   ; CE49
    LDA LDA53,Y                 ; CE4C
    LDY $060B                   ; CE4F
    LDX $060A                   ; CE52
    JSR DrawSpriteAt            ; CE55
    LDA #$01                    ; CE58
    STA $0651                   ; CE5A
LCE5D:
    LDA $063F                   ; CE5D
    CMP #$02                    ; CE60
    BNE LCE7F                   ; CE62
    LDA #$00                    ; CE64
    STA Addr8000Bank            ; CE66
    JSR MapRom8000              ; CE68
    LDY $0609                   ; CE6B
    LDA LDA57,Y                 ; CE6E
    LDY $060B                   ; CE71
    LDX $060A                   ; CE74
    JSR DrawSpriteAt            ; CE77
    LDA #$01                    ; CE7A
    STA $0652                   ; CE7C
LCE7F:
    LDA $063F                   ; CE7F
    CMP #$03                    ; CE82
    BNE LCEA1                   ; CE84
    LDA #$00                    ; CE86
    STA Addr8000Bank            ; CE88
    JSR MapRom8000              ; CE8A
    LDY $0609                   ; CE8D
    LDA LDA5B,Y                 ; CE90
    LDY $060B                   ; CE93
    LDX $060A                   ; CE96
    JSR DrawSpriteAt            ; CE99
    LDA #$01                    ; CE9C
    STA $0653                   ; CE9E
LCEA1:
    LDA $063F                   ; CEA1
    CMP #$04                    ; CEA4
    BNE LCEC3                   ; CEA6
    LDA #$00                    ; CEA8
    STA Addr8000Bank            ; CEAA
    JSR MapRom8000              ; CEAC
    LDY $0609                   ; CEAF
    LDA LDA5F,Y                 ; CEB2
    LDY $060B                   ; CEB5
    LDX $060A                   ; CEB8
    JSR DrawSpriteAt            ; CEBB
    LDA #$01                    ; CEBE
    STA $0654                   ; CEC0
LCEC3:
    JSR CheckBallLanding        ; CEC3
    LDX $0617                   ; CEC6
    LDA LD9B5,X                 ; CEC9
    STA $04                     ; CECC
    LDA LD9B5+1,X               ; CECE
    STA $05                     ; CED1
    LDY $0613                   ; CED3
    LDA ($04),Y                 ; CED6
    STA $0614                   ; CED8
    LDX $0617                   ; CEDB
    LDA LD9BD,X                 ; CEDE
    STA $04                     ; CEE1
    LDA LD9BD+1,X               ; CEE3
    STA $05                     ; CEE6
    LDY $0613                   ; CEE8
    LDA ($04),Y                 ; CEEB
    STA $0615                   ; CEED
    LDA $0614                   ; CEF0
    CMP #$00                    ; CEF3
    BNE LCF10                   ; CEF5
    LDA $0615                   ; CEF7
    CMP $060A                   ; CEFA
    BEQ LCF05                   ; CEFD
    INC $060A                   ; CEFF
    JMP LCF10                   ; CF02
LCF05:
    INC $0613                   ; CF05
    LDA #$00                    ; CF08
    STA $060C                   ; CF0A
    JMP LD027                   ; CF0D
LCF10:
    LDA $0614                   ; CF10
    CMP #$01                    ; CF13
    BNE LCF30                   ; CF15
    LDA $0615                   ; CF17
    CMP $060A                   ; CF1A
    BEQ LCF25                   ; CF1D
    DEC $060A                   ; CF1F
    JMP LCF30                   ; CF22
LCF25:
    .byte $EE,$13,$06,$A9,$00,$8D,$0C,$06,$4C,$27,$D0
LCF30:
    LDA $0614                   ; CF30
    CMP #$10                    ; CF33
    BNE LCF50                   ; CF35
    LDA $0615                   ; CF37
    CMP $060B                   ; CF3A
    BEQ LCF45                   ; CF3D
    INC $060B                   ; CF3F
    JMP LCF50                   ; CF42
LCF45:
    INC $0613                   ; CF45
    LDA #$00                    ; CF48
    STA $060C                   ; CF4A
    JMP LD027                   ; CF4D
LCF50:
    LDA $0614                   ; CF50
    CMP #$11                    ; CF53
    BNE LCF70                   ; CF55
    LDA $0615                   ; CF57
    CMP $060B                   ; CF5A
    BEQ LCF65                   ; CF5D
    INC $060B                   ; CF5F
    JMP LCF70                   ; CF62
LCF65:
    INC $0613                   ; CF65
    LDA #$00                    ; CF68
    STA $060C                   ; CF6A
    JMP LD027                   ; CF6D
LCF70:
    LDA $0614                   ; CF70
    CMP #$08                    ; CF73
    BNE LCF90                   ; CF75
    LDA $0615                   ; CF77
    CMP $060A                   ; CF7A
    BEQ LCF85                   ; CF7D
    INC $060A                   ; CF7F
    JMP LCF90                   ; CF82
LCF85:
    INC $0613                   ; CF85
    LDA #$00                    ; CF88
    STA $060C                   ; CF8A
    JMP LD027                   ; CF8D
LCF90:
    LDA $0614                   ; CF90
    CMP #$80                    ; CF93
    BNE LCFB0                   ; CF95
    LDA $0615                   ; CF97
    CMP $060A                   ; CF9A
    BEQ LCFA5                   ; CF9D
    DEC $060A                   ; CF9F
    JMP LCFB0                   ; CFA2
LCFA5:
    INC $0613                   ; CFA5
    LDA #$00                    ; CFA8
    STA $060C                   ; CFAA
    JMP LD027                   ; CFAD
LCFB0:
    LDA $0614                   ; CFB0
    CMP #$FF                    ; CFB3
    BNE LD027                   ; CFB5
    LDA $0615                   ; CFB7
    CMP #$00                    ; CFBA
    BNE LD00A                   ; CFBC
    LDA $0608                   ; CFBE
    CMP #$01                    ; CFC1
    BNE LCFCB                   ; CFC3
    INC $0613                   ; CFC5
    JMP LCFEE                   ; CFC8
LCFCB:
    LDA $0608                   ; CFCB
    CMP #$00                    ; CFCE
    BNE LCFDE                   ; CFD0
    LDA $0613                   ; CFD2
    CLC                         ; CFD5
    ADC #$02                    ; CFD6
    STA $0613                   ; CFD8
    JMP LCFEE                   ; CFDB
LCFDE:
    LDA $0608                   ; CFDE
    CMP #$02                    ; CFE1
    BNE LCFEE                   ; CFE3
    LDA $0613                   ; CFE5
    CLC                         ; CFE8
    ADC #$03                    ; CFE9
    STA $0613                   ; CFEB
LCFEE:
    LDX $0617                   ; CFEE
    LDA LD9BD,X                 ; CFF1
    STA $04                     ; CFF4
    LDA LD9BD+1,X               ; CFF6
    STA $05                     ; CFF9
    LDY $0613                   ; CFFB
    LDA ($04),Y                 ; CFFE
    CLC                         ; D000
    ADC $0613                   ; D001
    STA $0613                   ; D004
    JMP LD027                   ; D007
LD00A:
    LDA $0621                   ; D00A
    CMP #$00                    ; D00D
    BNE LD01D                   ; D00F
    LDA $0613                   ; D011
    CLC                         ; D014
    ADC #$03                    ; D015
    STA $0613                   ; D017
    JMP LD027                   ; D01A
LD01D:
    LDA $0621                   ; D01D
    CMP #$01                    ; D020
    BNE LD027                   ; D022
    INC $0613                   ; D024
LD027:
    RTS                         ; D027
CheckBallLanding:
; ball Y $060B = $D4: counts it in $063D and, for the level $0602, when its X $060A is in a bin's range and the bin's flag ($0650-$0654) is set, adds 1 to that bin's count $064B-$064F, draws the catch sprites and requests sound $10
    LDA $060B                   ; D028
    CMP #$D4                    ; D02B
    BCC LD039                   ; D02D
    LDA $060B                   ; D02F
    CMP #$D5                    ; D032
    BCS LD039                   ; D034
    JMP LD03C                   ; D036
LD039:
    JMP CheckBallLandingDone    ; D039
LD03C:
    INC $063D                   ; D03C
    LDA $0602                   ; D03F
    CMP #$01                    ; D042
    BEQ LD049                   ; D044
    JMP LD0EB                   ; D046
LD049:
    LDA $060A                   ; D049
    CMP #$77                    ; D04C
    BCC LD07F                   ; D04E
    LDA $060A                   ; D050
    CMP #$97                    ; D053
    BCS LD07F                   ; D055
    LDA $0653                   ; D057
    CMP #$01                    ; D05A
    BNE LD07F                   ; D05C
    INC $064E                   ; D05E
    LDA #$00                    ; D061
    STA Addr8000Bank            ; D063
    JSR MapRom8000              ; D065
    LDY $0616                   ; D068
    LDA LDA64,Y                 ; D06B
    LDY $060B                   ; D06E
    LDX $060A                   ; D071
    JSR DrawSpriteAt            ; D074
    JSR DrawThreeSpritesAtBall  ; D077
    LDA #$10                    ; D07A
    STA $05CD                   ; D07C
LD07F:
    LDA $060A                   ; D07F
    CMP #$1F                    ; D082
    BCC LD0B5                   ; D084
    LDA $060A                   ; D086
    CMP #$3F                    ; D089
    BCS LD0B5                   ; D08B
    LDA $0650                   ; D08D
    CMP #$01                    ; D090
    BNE LD0B5                   ; D092
    INC $064B                   ; D094
    LDA #$00                    ; D097
    STA Addr8000Bank            ; D099
    JSR MapRom8000              ; D09B
    LDY $0616                   ; D09E
    LDA LDA64,Y                 ; D0A1
    LDY $060B                   ; D0A4
    LDX $060A                   ; D0A7
    JSR DrawSpriteAt            ; D0AA
    LDA #$10                    ; D0AD
    STA $05CD                   ; D0AF
    JSR DrawThreeSpritesAtBall  ; D0B2
LD0B5:
    LDA $060A                   ; D0B5
    CMP #$C7                    ; D0B8
    BCC LD0EB                   ; D0BA
    LDA $060A                   ; D0BC
    CMP #$E7                    ; D0BF
    BCS LD0EB                   ; D0C1
    LDA $0651                   ; D0C3
    CMP #$01                    ; D0C6
    BNE LD0EB                   ; D0C8
    INC $064C                   ; D0CA
    LDA #$00                    ; D0CD
    STA Addr8000Bank            ; D0CF
    JSR MapRom8000              ; D0D1
    LDY $0616                   ; D0D4
    LDA LDA64,Y                 ; D0D7
    LDY $060B                   ; D0DA
    LDX $060A                   ; D0DD
    JSR DrawSpriteAt            ; D0E0
    LDA #$10                    ; D0E3
    STA $05CD                   ; D0E5
    JSR DrawThreeSpritesAtBall  ; D0E8
LD0EB:
    LDA $0602                   ; D0EB
    CMP #$01                    ; D0EE
    BNE LD0F5                   ; D0F0
    JMP CheckBallLandingLevel7  ; D0F2
LD0F5:
    LDA $0602                   ; D0F5
    CMP #$08                    ; D0F8
    BNE LD0FF                   ; D0FA
    JMP CheckBallLandingLevel7  ; D0FC
LD0FF:
    LDA $0602                   ; D0FF
    CMP #$07                    ; D102
    BNE LD109                   ; D104
    JMP CheckBallLandingLevel7  ; D106
LD109:
    LDA $060A                   ; D109
    CMP #$17                    ; D10C
    BCC LD11A                   ; D10E
    LDA $060A                   ; D110
    CMP #$27                    ; D113
    BCS LD11A                   ; D115
    JMP LD11D                   ; D117
LD11A:
    JMP LD1AA                   ; D11A
LD11D:
    LDA $0602                   ; D11D
    CMP #$03                    ; D120
    BNE LD14C                   ; D122
    LDA $0651                   ; D124
    CMP #$01                    ; D127
    BNE LD14C                   ; D129
    INC $064C                   ; D12B
    LDA #$00                    ; D12E
    STA Addr8000Bank            ; D130
    JSR MapRom8000              ; D132
    LDY $0616                   ; D135
    LDA LDA64,Y                 ; D138
    LDY $060B                   ; D13B
    LDX $060A                   ; D13E
    JSR DrawSpriteAt            ; D141
    LDA #$10                    ; D144
    STA $05CD                   ; D146
    JSR DrawThreeSpritesAtBall  ; D149
LD14C:
    LDA $0602                   ; D14C
    CMP #$05                    ; D14F
    BEQ LD15A                   ; D151
    LDA $0602                   ; D153
    CMP #$07                    ; D156
    BNE LD182                   ; D158
LD15A:
    LDA $0653                   ; D15A
    CMP #$01                    ; D15D
    BNE LD182                   ; D15F
    INC $064E                   ; D161
    LDA #$00                    ; D164
    STA Addr8000Bank            ; D166
    JSR MapRom8000              ; D168
    LDY $0616                   ; D16B
    LDA LDA64,Y                 ; D16E
    LDY $060B                   ; D171
    LDX $060A                   ; D174
    JSR DrawSpriteAt            ; D177
    LDA #$10                    ; D17A
    STA $05CD                   ; D17C
    JSR DrawThreeSpritesAtBall  ; D17F
LD182:
    LDA $0654                   ; D182
    CMP #$01                    ; D185
    BNE LD1AA                   ; D187
    INC $064F                   ; D189
    LDA #$00                    ; D18C
    STA Addr8000Bank            ; D18E
    JSR MapRom8000              ; D190
    LDY $0616                   ; D193
    LDA LDA64,Y                 ; D196
    LDY $060B                   ; D199
    LDX $060A                   ; D19C
    JSR DrawSpriteAt            ; D19F
    LDA #$10                    ; D1A2
    STA $05CD                   ; D1A4
    JSR DrawThreeSpritesAtBall  ; D1A7
LD1AA:
    LDA $060A                   ; D1AA
    CMP #$57                    ; D1AD
    BCC LD212                   ; D1AF
    LDA $060A                   ; D1B1
    CMP #$67                    ; D1B4
    BCS LD212                   ; D1B6
    LDA $0602                   ; D1B8
    CMP #$05                    ; D1BB
    BNE LD1EA                   ; D1BD
    LDA $0651                   ; D1BF
    CMP #$01                    ; D1C2
    BNE LD1EA                   ; D1C4
    INC $064C                   ; D1C6
    LDA #$00                    ; D1C9
    STA Addr8000Bank            ; D1CB
    JSR MapRom8000              ; D1CD
    LDY $0616                   ; D1D0
    LDA LDA64,Y                 ; D1D3
    LDY $060B                   ; D1D6
    LDX $060A                   ; D1D9
    JSR DrawSpriteAt            ; D1DC
    LDA #$10                    ; D1DF
    STA $05CD                   ; D1E1
    JSR DrawThreeSpritesAtBall  ; D1E4
    JMP LD212                   ; D1E7
LD1EA:
    LDA $0650                   ; D1EA
    CMP #$01                    ; D1ED
    BNE LD212                   ; D1EF
    INC $064B                   ; D1F1
    LDA #$00                    ; D1F4
    STA Addr8000Bank            ; D1F6
    JSR MapRom8000              ; D1F8
    LDY $0616                   ; D1FB
    LDA LDA64,Y                 ; D1FE
    LDY $060B                   ; D201
    LDX $060A                   ; D204
    JSR DrawSpriteAt            ; D207
    LDA #$10                    ; D20A
    STA $05CD                   ; D20C
    JSR DrawThreeSpritesAtBall  ; D20F
LD212:
    LDA $060A                   ; D212
    CMP #$97                    ; D215
    BCC LD223                   ; D217
    LDA $060A                   ; D219
    CMP #$A7                    ; D21C
    BCS LD223                   ; D21E
    JMP LD226                   ; D220
LD223:
    JMP LD2B2                   ; D223
LD226:
    LDA $0602                   ; D226
    CMP #$02                    ; D229
    BNE LD255                   ; D22B
    LDA $0654                   ; D22D
    CMP #$01                    ; D230
    BNE LD255                   ; D232
    INC $064F                   ; D234
    LDA #$00                    ; D237
    STA Addr8000Bank            ; D239
    JSR MapRom8000              ; D23B
    LDY $0616                   ; D23E
    LDA LDA64,Y                 ; D241
    LDY $060B                   ; D244
    LDX $060A                   ; D247
    JSR DrawSpriteAt            ; D24A
    LDA #$10                    ; D24D
    STA $05CD                   ; D24F
    JSR DrawThreeSpritesAtBall  ; D252
LD255:
    LDA $0602                   ; D255
    CMP #$05                    ; D258
    BNE LD287                   ; D25A
    LDA $0653                   ; D25C
    CMP #$01                    ; D25F
    BNE LD287                   ; D261
    INC $064E                   ; D263
    LDA #$00                    ; D266
    STA Addr8000Bank            ; D268
    JSR MapRom8000              ; D26A
    LDY $0616                   ; D26D
    LDA LDA64,Y                 ; D270
    LDY $060B                   ; D273
    LDX $060A                   ; D276
    JSR DrawSpriteAt            ; D279
    LDA #$10                    ; D27C
    STA $05CD                   ; D27E
    JSR DrawThreeSpritesAtBall  ; D281
    JMP LD2B2                   ; D284
LD287:
    LDA $0651                   ; D287
    CMP #$01                    ; D28A
    BNE LD2B2                   ; D28C
    INC $064C                   ; D28E
    LDA #$00                    ; D291
    STA Addr8000Bank            ; D293
    JSR MapRom8000              ; D295
    LDY $0616                   ; D298
    LDA LDA64,Y                 ; D29B
    LDY $060B                   ; D29E
    LDX $060A                   ; D2A1
    JSR DrawSpriteAt            ; D2A4
    LDA #$10                    ; D2A7
    STA $05CD                   ; D2A9
    JSR DrawThreeSpritesAtBall  ; D2AC
    JMP LD2B2                   ; D2AF
LD2B2:
    LDA $060A                   ; D2B2
    CMP #$D7                    ; D2B5
    BCC LD2C3                   ; D2B7
    LDA $060A                   ; D2B9
    CMP #$E7                    ; D2BC
    BCS LD2C3                   ; D2BE
    JMP LD2C6                   ; D2C0
LD2C3:
    JMP CheckBallLandingLevel7  ; D2C3
LD2C6:
    LDA $0602                   ; D2C6
    CMP #$02                    ; D2C9
    BNE LD2F5                   ; D2CB
    LDA $0650                   ; D2CD
    CMP #$01                    ; D2D0
    BNE LD2F5                   ; D2D2
    INC $064B                   ; D2D4
    LDA #$00                    ; D2D7
    STA Addr8000Bank            ; D2D9
    JSR MapRom8000              ; D2DB
    LDY $0616                   ; D2DE
    LDA LDA64,Y                 ; D2E1
    LDY $060B                   ; D2E4
    LDX $060A                   ; D2E7
    JSR DrawSpriteAt            ; D2EA
    LDA #$10                    ; D2ED
    STA $05CD                   ; D2EF
    JSR DrawThreeSpritesAtBall  ; D2F2
LD2F5:
    LDA $0602                   ; D2F5
    CMP #$06                    ; D2F8
    BNE LD324                   ; D2FA
    LDA $0653                   ; D2FC
    CMP #$01                    ; D2FF
    BNE LD324                   ; D301
    INC $064E                   ; D303
    LDA #$00                    ; D306
    STA Addr8000Bank            ; D308
    JSR MapRom8000              ; D30A
    LDY $0616                   ; D30D
    LDA LDA64,Y                 ; D310
    LDY $060B                   ; D313
    LDX $060A                   ; D316
    JSR DrawSpriteAt            ; D319
    LDA #$10                    ; D31C
    STA $05CD                   ; D31E
    JSR DrawThreeSpritesAtBall  ; D321
LD324:
    LDA $0602                   ; D324
    CMP #$05                    ; D327
    BNE LD353                   ; D329
    LDA $0651                   ; D32B
    CMP #$01                    ; D32E
    BNE LD353                   ; D330
    INC $064C                   ; D332
    LDA #$00                    ; D335
    STA Addr8000Bank            ; D337
    JSR MapRom8000              ; D339
    LDY $0616                   ; D33C
    LDA LDA64,Y                 ; D33F
    LDY $060B                   ; D342
    LDX $060A                   ; D345
    JSR DrawSpriteAt            ; D348
    LDA #$10                    ; D34B
    STA $05CD                   ; D34D
    JSR DrawThreeSpritesAtBall  ; D350
LD353:
    LDA $0652                   ; D353
    CMP #$01                    ; D356
    BNE CheckBallLandingLevel7  ; D358
    INC $064D                   ; D35A
    LDA #$00                    ; D35D
    STA Addr8000Bank            ; D35F
    JSR MapRom8000              ; D361
    LDY $0616                   ; D364
    LDA LDA64,Y                 ; D367
    LDY $060B                   ; D36A
    LDX $060A                   ; D36D
    JSR DrawSpriteAt            ; D370
    LDA #$10                    ; D373
    STA $05CD                   ; D375
    JSR DrawThreeSpritesAtBall  ; D378
CheckBallLandingLevel7:
; part of CheckBallLanding (JMPs from $D0F2, $D2C3): the bin X ranges for levels 7 and 8 ($0602), each adding to its count $064B-$064F
    LDA $0602                   ; D37B
    CMP #$07                    ; D37E
    BEQ LD38C                   ; D380
    LDA $0602                   ; D382
    CMP #$08                    ; D385
    BEQ LD38C                   ; D387
    JMP LD4D0                   ; D389
LD38C:
    LDA $060A                   ; D38C
    CMP #$17                    ; D38F
    BCC LD3C2                   ; D391
    LDA $060A                   ; D393
    CMP #$27                    ; D396
    BCS LD3C2                   ; D398
    LDA $0650                   ; D39A
    CMP #$01                    ; D39D
    BNE LD3C2                   ; D39F
    INC $064B                   ; D3A1
    LDA #$00                    ; D3A4
    STA Addr8000Bank            ; D3A6
    JSR MapRom8000              ; D3A8
    LDY $0616                   ; D3AB
    LDA LDA64,Y                 ; D3AE
    LDY $060B                   ; D3B1
    LDX $060A                   ; D3B4
    JSR DrawSpriteAt            ; D3B7
    LDA #$10                    ; D3BA
    STA $05CD                   ; D3BC
    JSR DrawThreeSpritesAtBall  ; D3BF
LD3C2:
    LDA $060A                   ; D3C2
    CMP #$47                    ; D3C5
    BCC LD3F8                   ; D3C7
    LDA $060A                   ; D3C9
    CMP #$57                    ; D3CC
    BCS LD3F8                   ; D3CE
    LDA $0651                   ; D3D0
    CMP #$01                    ; D3D3
    BNE LD3F8                   ; D3D5
    INC $064C                   ; D3D7
    LDA #$00                    ; D3DA
    STA Addr8000Bank            ; D3DC
    JSR MapRom8000              ; D3DE
    LDY $0616                   ; D3E1
    LDA LDA64,Y                 ; D3E4
    LDY $060B                   ; D3E7
    LDX $060A                   ; D3EA
    JSR DrawSpriteAt            ; D3ED
    LDA #$10                    ; D3F0
    STA $05CD                   ; D3F2
    JSR DrawThreeSpritesAtBall  ; D3F5
LD3F8:
    LDA $060A                   ; D3F8
    CMP #$77                    ; D3FB
    BCC LD42E                   ; D3FD
    LDA $060A                   ; D3FF
    CMP #$87                    ; D402
    BCS LD42E                   ; D404
    LDA $0652                   ; D406
    CMP #$01                    ; D409
    BNE LD42E                   ; D40B
    INC $064D                   ; D40D
    LDA #$00                    ; D410
    STA Addr8000Bank            ; D412
    JSR MapRom8000              ; D414
    LDY $0616                   ; D417
    LDA LDA64,Y                 ; D41A
    LDY $060B                   ; D41D
    LDX $060A                   ; D420
    JSR DrawSpriteAt            ; D423
    LDA #$10                    ; D426
    STA $05CD                   ; D428
    JSR DrawThreeSpritesAtBall  ; D42B
LD42E:
    LDA $060A                   ; D42E
    CMP #$A7                    ; D431
    BCC LD464                   ; D433
    LDA $060A                   ; D435
    CMP #$B7                    ; D438
    BCS LD464                   ; D43A
    LDA $0653                   ; D43C
    CMP #$01                    ; D43F
    BNE LD464                   ; D441
    INC $064E                   ; D443
    LDA #$00                    ; D446
    STA Addr8000Bank            ; D448
    JSR MapRom8000              ; D44A
    LDY $0616                   ; D44D
    LDA LDA64,Y                 ; D450
    LDY $060B                   ; D453
    LDX $060A                   ; D456
    JSR DrawSpriteAt            ; D459
    LDA #$10                    ; D45C
    STA $05CD                   ; D45E
    JSR DrawThreeSpritesAtBall  ; D461
LD464:
    LDA $060A                   ; D464
    CMP #$D7                    ; D467
    BCC LD4D0                   ; D469
    LDA $060A                   ; D46B
    CMP #$E7                    ; D46E
    BCS LD4D0                   ; D470
    LDA $0602                   ; D472
    CMP #$07                    ; D475
    BNE LD4A1                   ; D477
    LDA $0650                   ; D479
    CMP #$01                    ; D47C
    BNE LD4A1                   ; D47E
    INC $064B                   ; D480
    LDA #$00                    ; D483
    STA Addr8000Bank            ; D485
    JSR MapRom8000              ; D487
    LDY $0616                   ; D48A
    LDA LDA64,Y                 ; D48D
    LDY $060B                   ; D490
    LDX $060A                   ; D493
    JSR DrawSpriteAt            ; D496
    LDA #$10                    ; D499
    STA $05CD                   ; D49B
    JSR DrawThreeSpritesAtBall  ; D49E
LD4A1:
    LDA $0602                   ; D4A1
    CMP #$08                    ; D4A4
    BNE LD4D0                   ; D4A6
    LDA $0654                   ; D4A8
    CMP #$01                    ; D4AB
    BNE LD4D0                   ; D4AD
    INC $064F                   ; D4AF
    LDA #$00                    ; D4B2
    STA Addr8000Bank            ; D4B4
    JSR MapRom8000              ; D4B6
    LDY $0616                   ; D4B9
    LDA LDA64,Y                 ; D4BC
    LDY $060B                   ; D4BF
    LDX $060A                   ; D4C2
    JSR DrawSpriteAt            ; D4C5
    LDA #$10                    ; D4C8
    STA $05CD                   ; D4CA
    JSR DrawThreeSpritesAtBall  ; D4CD
LD4D0:
    INC $0616                   ; D4D0
    LDA $0616                   ; D4D3
    CMP #$03                    ; D4D6
    BNE CheckBallLandingDone    ; D4D8
    LDA #$00                    ; D4DA
    STA $0616                   ; D4DC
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
    LDY $060B                   ; D4EC
    LDX $060A                   ; D4EF
    JSR DrawSpriteAt            ; D4F2
    LDA #$00                    ; D4F5
    STA Addr8000Bank            ; D4F7
    JSR MapRom8000              ; D4F9
    LDY #$02                    ; D4FC
    LDA LDA64,Y                 ; D4FE
    LDY $060B                   ; D501
    LDX $060A                   ; D504
    JSR DrawSpriteAt            ; D507
    LDA #$00                    ; D50A
    STA Addr8000Bank            ; D50C
    JSR MapRom8000              ; D50E
    LDY #$03                    ; D511
    LDA LDA64,Y                 ; D513
    LDY $060B                   ; D516
    LDX $060A                   ; D519
    JSR DrawSpriteAt            ; D51C
    RTS                         ; D51F
EndGameAndRestart:
; sprite record $DA80 at ($88,$78) for $50 frames, then level $0602 = 0, StartLevel and D886
    LDA #$00                    ; D520
    STA $0658                   ; D522
    LDA #$00                    ; D525
    STA Addr8000Bank            ; D527
    JSR MapRom8000              ; D529
    LDA LDA80                   ; D52C
    LDY #$78                    ; D52F
    LDX #$88                    ; D531
    JSR DrawSpriteAt            ; D533
LD536:
    INC $0658                   ; D536
    JSR EndFrame                ; D539
    LDA $0658                   ; D53C
    CMP #$50                    ; D53F
    BEQ LD546                   ; D541
    JMP LD536                   ; D543
LD546:
    LDA #$00                    ; D546
    STA $0617                   ; D548
    LDA #$00                    ; D54B
    STA $0602                   ; D54D
    JSR StartLevel              ; D550
    LDA #$00                    ; D553
    STA $0606                   ; D555
    JSR ShowTaskBanner          ; D558
    RTS                         ; D55B
StartLevel:
; clear the play variables and ball positions, ScreenOff, JmpClrACTFun, then JumpTableA on level $0602 & 7
    LDA #$00                    ; D55C
    STA $065D                   ; D55E
    STA $0608                   ; D561
    STA $0621                   ; D564
    STA $0659                   ; D567
    LDA #$00                    ; D56A
    STA $0657                   ; D56C
    LDA #$00                    ; D56F
    STA $063D                   ; D571
    LDA #$00                    ; D574
    STA $0646                   ; D576
    STA $0647                   ; D579
    STA $0648                   ; D57C
    STA $0649                   ; D57F
    STA $064A                   ; D582
    LDA #$00                    ; D585
    STA $064B                   ; D587
    STA $064C                   ; D58A
    STA $064D                   ; D58D
    STA $064E                   ; D590
    STA $064F                   ; D593
    LDA #$00                    ; D596
    STA $0622                   ; D598
    STA $0625                   ; D59B
    STA $0628                   ; D59E
    STA $062B                   ; D5A1
    STA $0637                   ; D5A4
    LDA #$00                    ; D5A7
    STA $062F                   ; D5A9
    STA $0630                   ; D5AC
    STA $0631                   ; D5AF
    STA $0632                   ; D5B2
    STA $063A                   ; D5B5
    LDA #$48                    ; D5B8
    STA $0623                   ; D5BA
    STA $0626                   ; D5BD
    STA $0629                   ; D5C0
    STA $062C                   ; D5C3
    STA $0638                   ; D5C6
    LDA #$23                    ; D5C9
    STA $0624                   ; D5CB
    STA $0627                   ; D5CE
    STA $062A                   ; D5D1
    STA $062D                   ; D5D4
    STA $0639                   ; D5D7
    LDA #$30                    ; D5DA
    STA $062E                   ; D5DC
    LDA #$00                    ; D5DF
    STA $0620                   ; D5E1
    LDA #$00                    ; D5E4
    STA $0605                   ; D5E6
    LDA #$00                    ; D5E9
    STA $061D                   ; D5EB
    LDA #$00                    ; D5EE
    STA $061E                   ; D5F0
    LDA #$00                    ; D5F3
    STA $061F                   ; D5F5
    LDA #$00                    ; D5F8
    STA $0618                   ; D5FA
    LDA #$00                    ; D5FD
    STA $0613                   ; D5FF
    LDA #$48                    ; D602
    STA $060A                   ; D604
    LDA #$23                    ; D607
    STA $060B                   ; D609
    LDA #$00                    ; D60C
    STA $0608                   ; D60E
    JSR ScreenOff               ; D611
    JSR JmpClrACTFun            ; D614
    LDA $0602                   ; D617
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
    STA $58                     ; D631
    LDA #$00                    ; D633
    STA $59                     ; D635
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
    STA $B3                     ; D64D
    JSR SetSpriteChrBanks       ; D64F
    LDA #$2F                    ; D652
    STA $04                     ; D654
    LDA #$87                    ; D656
    STA $05                     ; D658
    JSR LoadPaletteBlocks       ; D65A
    JSR ScreenOn                ; D65D
    INC $0602                   ; D660
    INC $065E                   ; D663
    LDA #$01                    ; D666
    STA $0605                   ; D668
    LDA #$00                    ; D66B
    STA $0608                   ; D66D
    LDA #$09                    ; D670
    STA $0645                   ; D672
    JSR SetNewBallColour        ; D675
    RTS                         ; D678
SetUpLevel1:
; the same with stage 1
    LDA #$00                    ; D679
    STA $58                     ; D67B
    LDA #$00                    ; D67D
    STA $59                     ; D67F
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
    STA $B3                     ; D697
    JSR SetSpriteChrBanks       ; D699
    LDA #$2F                    ; D69C
    STA $04                     ; D69E
    LDA #$87                    ; D6A0
    STA $05                     ; D6A2
    JSR LoadPaletteBlocks       ; D6A4
    JSR ScreenOn                ; D6A7
    INC $0602                   ; D6AA
    INC $065E                   ; D6AD
    LDA $0617                   ; D6B0
    CLC                         ; D6B3
    ADC #$02                    ; D6B4
    STA $0617                   ; D6B6
    LDA #$01                    ; D6B9
    STA $061D                   ; D6BB
    LDA #$01                    ; D6BE
    STA $0620                   ; D6C0
    LDA #$11                    ; D6C3
    STA $0645                   ; D6C5
    JSR SetNewBallColour        ; D6C8
    RTS                         ; D6CB
SetUpLevel2:
; the same with stage 3
    LDA #$00                    ; D6CC
    STA $58                     ; D6CE
    LDA #$00                    ; D6D0
    STA $59                     ; D6D2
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
    STA $B3                     ; D6EA
    JSR SetSpriteChrBanks       ; D6EC
    LDA #$2F                    ; D6EF
    STA $04                     ; D6F1
    LDA #$87                    ; D6F3
    STA $05                     ; D6F5
    JSR LoadPaletteBlocks       ; D6F7
    JSR ScreenOn                ; D6FA
    INC $0602                   ; D6FD
    INC $065E                   ; D700
    LDA #$01                    ; D703
    STA $061D                   ; D705
    LDA #$01                    ; D708
    STA $0620                   ; D70A
    LDA #$07                    ; D70D
    STA $0645                   ; D70F
    JSR SetNewBallColour        ; D712
    RTS                         ; D715
SetUpLevel3:
; the same with stage 2
    LDA #$00                    ; D716
    STA $58                     ; D718
    LDA #$00                    ; D71A
    STA $59                     ; D71C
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
    STA $B3                     ; D734
    JSR SetSpriteChrBanks       ; D736
    LDA #$2F                    ; D739
    STA $04                     ; D73B
    LDA #$87                    ; D73D
    STA $05                     ; D73F
    JSR LoadPaletteBlocks       ; D741
    JSR ScreenOn                ; D744
    INC $0602                   ; D747
    INC $065E                   ; D74A
    LDA #$01                    ; D74D
    STA $061D                   ; D74F
    LDA #$01                    ; D752
    STA $0620                   ; D754
    LDA #$17                    ; D757
    STA $0645                   ; D759
    JSR SetNewBallColour        ; D75C
    RTS                         ; D75F
SetUpLevel4:
; the same with stage 6
    LDA #$00                    ; D760
    STA $58                     ; D762
    LDA #$00                    ; D764
    STA $59                     ; D766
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
    STA $B3                     ; D77E
    JSR SetSpriteChrBanks       ; D780
    LDA #$2F                    ; D783
    STA $04                     ; D785
    LDA #$87                    ; D787
    STA $05                     ; D789
    JSR LoadPaletteBlocks       ; D78B
    JSR ScreenOn                ; D78E
    INC $0602                   ; D791
    INC $065E                   ; D794
    LDA $0617                   ; D797
    CLC                         ; D79A
    ADC #$02                    ; D79B
    STA $0617                   ; D79D
    LDA #$01                    ; D7A0
    STA $061E                   ; D7A2
    LDA #$0D                    ; D7A5
    STA $0645                   ; D7A7
    LDA $5000                   ; D7AA
    JSR SetNewBallColour        ; D7AD
    RTS                         ; D7B0
SetUpLevel5:
; the same with stage 5
    LDA #$00                    ; D7B1
    STA $58                     ; D7B3
    LDA #$00                    ; D7B5
    STA $59                     ; D7B7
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
    STA $B3                     ; D7CF
    JSR SetSpriteChrBanks       ; D7D1
    LDA #$2F                    ; D7D4
    STA $04                     ; D7D6
    LDA #$87                    ; D7D8
    STA $05                     ; D7DA
    JSR LoadPaletteBlocks       ; D7DC
    JSR ScreenOn                ; D7DF
    INC $0602                   ; D7E2
    INC $065E                   ; D7E5
    LDA #$01                    ; D7E8
    STA $061E                   ; D7EA
    LDA #$18                    ; D7ED
    STA $0645                   ; D7EF
    RTS                         ; D7F2
SetUpLevel6:
; the same with stage 4
    LDA #$00                    ; D7F3
    STA $58                     ; D7F5
    LDA #$00                    ; D7F7
    STA $59                     ; D7F9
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
    STA $B3                     ; D811
    JSR SetSpriteChrBanks       ; D813
    LDA #$2F                    ; D816
    STA $04                     ; D818
    LDA #$87                    ; D81A
    STA $05                     ; D81C
    JSR LoadPaletteBlocks       ; D81E
    JSR ScreenOn                ; D821
    INC $0602                   ; D824
    INC $065E                   ; D827
    LDA $0617                   ; D82A
    CLC                         ; D82D
    ADC #$02                    ; D82E
    STA $0617                   ; D830
    JSR SetNewBallColour        ; D833
    LDA #$01                    ; D836
    STA $061F                   ; D838
    LDA #$0F                    ; D83B
    STA $0645                   ; D83D
    JSR SetNewBallColour        ; D840
    RTS                         ; D843
SetUpLevel7:
; the same with stage 7
    LDA #$00                    ; D844
    STA $58                     ; D846
    LDA #$00                    ; D848
    STA $59                     ; D84A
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
    STA $B3                     ; D862
    JSR SetSpriteChrBanks       ; D864
    LDA #$2F                    ; D867
    STA $04                     ; D869
    LDA #$87                    ; D86B
    STA $05                     ; D86D
    JSR LoadPaletteBlocks       ; D86F
    JSR ScreenOn                ; D872
    INC $0602                   ; D875
    LDA #$01                    ; D878
    STA $061F                   ; D87A
    LDA #$1F                    ; D87D
    STA $0645                   ; D87F
    JSR SetNewBallColour        ; D882
    RTS                         ; D885
ShowTaskBanner:
; $0606 < 8: sprite records $DA63 at ($80,$70) and $DA73+$0606 at ($A0,$70), $0606 += 1, held $20 frames; $0606 = 8: record $DA72 for $80 frames, then JSR GameMain (never returns)
    LDA $0606                   ; D886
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
    LDA $0607                   ; D8A1
    CMP #$80                    ; D8A4
    BEQ LD8B1                   ; D8A6
    INC $0607                   ; D8A8
    JSR EndFrame                ; D8AB
    JMP LD8A1                   ; D8AE
LD8B1:
    LDA #$00                    ; D8B1
    STA $0617                   ; D8B3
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
    LDY $0606                   ; D8D4
    LDA LDA73,Y                 ; D8D7
    LDY #$70                    ; D8DA
    LDX #$A0                    ; D8DC
    JSR DrawSpriteAt            ; D8DE
    INC $0606                   ; D8E1
LD8E4:
    LDA $0607                   ; D8E4
    CMP #$20                    ; D8E7
    BEQ LD8F4                   ; D8E9
    INC $0607                   ; D8EB
    JSR EndFrame                ; D8EE
    JMP LD8E4                   ; D8F1
LD8F4:
    LDA #$00                    ; D8F4
    STA $0607                   ; D8F6
    JSR JmpClrACTFun            ; D8F9
    RTS                         ; D8FC
DrawPaddle:
; sprite record $DA7D + paddle position $0608 (set from the D-pad) at ($88,$60)
    LDA #$00                    ; D8FD
    STA Addr8000Bank            ; D8FF
    JSR MapRom8000              ; D901
    LDY $0608                   ; D904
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
    LDY $0608                   ; D919
    LDA LDA7B,Y                 ; D91C
    LDX #$80                    ; D91F
    LDY #$60                    ; D921
    JSR DrawSpriteAt            ; D923
    LDA #$00                    ; D926
    STA Addr8000Bank            ; D928
    JSR MapRom8000              ; D92A
    LDY $0608                   ; D92D
    LDA LDA7B,Y                 ; D930
    LDX #$40                    ; D933
    LDY #$98                    ; D935
    JSR DrawSpriteAt            ; D937
    LDA #$00                    ; D93A
    STA Addr8000Bank            ; D93C
    JSR MapRom8000              ; D93E
    LDY $0608                   ; D941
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
    LDY $0608                   ; D956
    LDA LDA7D,Y                 ; D959
    LDX #$80                    ; D95C
    LDY #$60                    ; D95E
    JSR DrawSpriteAt            ; D960
    LDA #$00                    ; D963
    STA Addr8000Bank            ; D965
    JSR MapRom8000              ; D967
    LDY $0621                   ; D96A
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
    LDY $0608                   ; D97F
    LDA LDA7D,Y                 ; D982
    LDX #$80                    ; D985
    LDY #$60                    ; D987
    JSR DrawSpriteAt            ; D989
    LDA #$00                    ; D98C
    STA Addr8000Bank            ; D98E
    JSR MapRom8000              ; D990
    LDY $0621                   ; D993
    LDA LDA7B,Y                 ; D996
    LDX #$37                    ; D999
    LDY #$98                    ; D99B
    JSR DrawSpriteAt            ; D99D
    LDA #$00                    ; D9A0
    STA Addr8000Bank            ; D9A2
    JSR MapRom8000              ; D9A4
    LDY $0621                   ; D9A7
    LDA LDA7B,Y                 ; D9AA
    LDX #$C7                    ; D9AD
    LDY #$98                    ; D9AF
    JSR DrawSpriteAt            ; D9B1
    RTS                         ; D9B4
LD9B5:
    .addr LD9C5                 ; D9B5
    .addr LD9D9                 ; D9B7
    .addr LDA03                 ; D9B9
    .addr LDA23                 ; D9BB
LD9BD:
    .addr LD9CF                 ; D9BD
    .addr LD9EE                 ; D9BF
    .addr LDA13                 ; D9C1
    .addr LDA39                 ; D9C3
LD9C5:
    .byte $00,$10,$FF,$88,$88,$88,$80,$10,$08,$10
LD9CF:
    .byte $87,$57,$00,$03,$04,$04,$2F,$DF,$D7,$DF
LD9D9:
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
    .byte $00,$01,$02,$03
LDA53:
    .byte $04,$05,$06,$07
LDA57:
    .byte $08,$09,$0A,$0B
LDA5B:
    .byte $0C,$0D,$0E,$0F
LDA5F:
    .byte $10,$11,$12,$13
LDA63:
    .byte $14
LDA64:
    .byte $15,$16,$17,$18
LDA68:
    .byte $22,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
LDA72:
    .byte $2F
LDA73:
    .byte $23,$24,$25,$26,$27,$28,$29,$2A
LDA7B:
    .byte $2C,$2D
LDA7D:
    .byte $31,$32,$33
LDA80:
    .byte $34
LDA81:
    .byte $2E
LDA82:
    .byte $2B,$30,$36
LDA85:
    .incbin "baserom.bin", $1BDA85, $057B   ; 0% drawn as graphics, 0% read by CPU
