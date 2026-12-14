; Smart Monkey -- bank $0EE, file $1DC000-$1DDFFF, CPU $C000-$DFFF
; code 6099 bytes, CPU data 356, graphics 0, untouched 2405
.segment "BANK_0EE"

    .byte $0E
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $21,$00,$16,$00,$28,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$29,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$06,$00,$0E,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $00,$12,$10,$0F,$00,$FF,$08,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$08,$00,$29,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $2C,$00,$16,$00,$3D,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $1D,$00,$17,$00,$18,$00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$13,$00
LC101:
    .byte $19
LC102:
    .byte $00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC11D:
    .byte $FA
LC11E:
    .byte $1A,$3A,$5A,$7A,$9A,$BA,$DA,$FA,$1A,$3A,$5A,$7A,$9A
LC12B:
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02
RunGame:
; frame routine called by ProMain: maps bank 1 at $A000, three lives $0628, clears both scores, PlayTurnPlayer1, PlayTurnPlayer2, repeats
    LDA #$FE                    ; C139
    STA $05CD                   ; C13B
    LDA #$01                    ; C13E
    STA AddrA000Bank            ; C140
    JSR MapRomA000              ; C142
    JSR SetSprites8x16          ; C145
    LDA #$FE                    ; C148
    STA $05CD                   ; C14A
    LDA $0703                   ; C14D
    CMP #$C0                    ; C150
    BNE LC159                   ; C152
    LDA #$03                    ; C154
    STA $0629                   ; C156
LC159:
    LDA #$03                    ; C159
    STA $0628                   ; C15B
    LDA #$00                    ; C15E
    STA $0620                   ; C160
    STA $0621                   ; C163
    STA $0622                   ; C166
    STA $0623                   ; C169
    STA $0624                   ; C16C
    STA $0625                   ; C16F
    STA $0626                   ; C172
    STA $0627                   ; C175
    LDA #$00                    ; C178
    STA $062A                   ; C17A
    STA $062B                   ; C17D
LC180:
    JSR PlayTurnPlayer1         ; C180
    JSR PlayTurnPlayer2         ; C183
    LDA $0628                   ; C186
    CLC                         ; C189
    ADC $0629                   ; C18A
    BEQ LC192                   ; C18D
    JMP LC180                   ; C18F
LC192:
    JMP RunGame                 ; C192
    .byte $60
PlayTurnPlayer1:
; copies player 1's lives and score digits to the working copies, then runs the level routine for level $062A (ten-entry table)
    LDA $0628                   ; C196
    BNE LC19E                   ; C199
    JMP LC23C                   ; C19B
LC19E:
    STA $0755                   ; C19E
    LDA $062A                   ; C1A1
    CMP #$0A                    ; C1A4
    BNE LC1AB                   ; C1A6
    JMP LC234                   ; C1A8
LC1AB:
    LDA $0620                   ; C1AB
    STA $07D7                   ; C1AE
    LDA $0622                   ; C1B1
    STA $07D6                   ; C1B4
    LDA $0624                   ; C1B7
    STA $07D5                   ; C1BA
    LDA $0626                   ; C1BD
    STA $07D4                   ; C1C0
    LDA #$01                    ; C1C3
    STA $062C                   ; C1C5
    LDA #$00                    ; C1C8
    STA $062D                   ; C1CA
    LDA $062A                   ; C1CD
    JSR JumpTableA              ; C1D0
    .word PlayLevel0            ; C1D3
    .word PlayLevel1            ; C1D5
    .word PlayLevel2            ; C1D7
    .word PlayLevel3            ; C1D9
    .word PlayLevel4            ; C1DB
    .word PlayLevel5            ; C1DD
    .word PlayLevel6            ; C1DF
    .word PlayLevel7            ; C1E1
    .word PlayLevel8            ; C1E3
    .word PlayLevel9            ; C1E5
FinishTurnPlayer1:
; end of every level routine for player 1: lives back to $0628; with no foxes left ($07AA) level $062A + 1 and PlayTurnPlayer1 again, else the score digits saved to $0620-$0626
    LDA $0755                   ; C1E7
    STA $0628                   ; C1EA
    LDA $07AA                   ; C1ED
    BNE LC210                   ; C1F0
    INC $062A                   ; C1F2
    LDA $07D7                   ; C1F5
    STA $0620                   ; C1F8
    LDA $07D6                   ; C1FB
    STA $0622                   ; C1FE
    LDA $07D5                   ; C201
    STA $0624                   ; C204
    LDA $07D4                   ; C207
    STA $0626                   ; C20A
    JMP PlayTurnPlayer1         ; C20D
LC210:
    LDA $0755                   ; C210
    STA $0628                   ; C213
    LDA $07D7                   ; C216
    STA $0620                   ; C219
LC21C:
    LDA $07D6                   ; C21C
    STA $0622                   ; C21F
    LDA $07D5                   ; C222
    STA $0624                   ; C225
    LDA $07D4                   ; C228
    STA $0626                   ; C22B
    JSR ShowGameOverScreen      ; C22E
    JMP LC23C                   ; C231
LC234:
    JSR ShowVictoryScreen       ; C234
    LDA #$00                    ; C237
    STA $0628                   ; C239
LC23C:
    RTS                         ; C23C
PlayTurnPlayer2:
; the same for player 2 ($0629 lives, level $062B); does nothing while $0629 is 0
    LDA $0629                   ; C23D
    BNE LC245                   ; C240
    JMP LC2C8                   ; C242
LC245:
    STA $0755                   ; C245
    LDA $062B                   ; C248
    CMP #$0A                    ; C24B
    BEQ LC2C0                   ; C24D
    LDA $0621                   ; C24F
    STA $07D7                   ; C252
    LDA $0623                   ; C255
    STA $07D6                   ; C258
    LDA $0625                   ; C25B
    STA $07D5                   ; C25E
    LDA $0627                   ; C261
    STA $07D4                   ; C264
    LDA #$02                    ; C267
    STA $062C                   ; C269
    LDA #$00                    ; C26C
    STA $062D                   ; C26E
    LDA $062B                   ; C271
    JSR JumpTableA              ; C274
    .word PlayLevel0            ; C277
    .word PlayLevel1            ; C279
    .word PlayLevel2            ; C27B
    .word PlayLevel3            ; C27D
    .word PlayLevel4            ; C27F
    .word PlayLevel5            ; C281
    .word PlayLevel6            ; C283
    .word PlayLevel7            ; C285
    .word PlayLevel8            ; C287
    .word PlayLevel9            ; C289
FinishTurnPlayer2:
; the same for player 2 ($0629, level $062B, score $0621-$0627)
    LDA $0755                   ; C28B
    STA $0629                   ; C28E
    LDA $07AA                   ; C291
    BNE LC29C                   ; C294
    INC $062B                   ; C296
    JMP PlayTurnPlayer2         ; C299
LC29C:
    LDA $0755                   ; C29C
    STA $0629                   ; C29F
    LDA $07D7                   ; C2A2
    STA $0621                   ; C2A5
    LDA $07D6                   ; C2A8
    STA $0623                   ; C2AB
    LDA $07D5                   ; C2AE
    STA $0625                   ; C2B1
    LDA $07D4                   ; C2B4
    STA $0627                   ; C2B7
    JSR ShowGameOverScreen      ; C2BA
    JMP LC2C8                   ; C2BD
LC2C0:
    JSR ShowVictoryScreen       ; C2C0
    LDA #$00                    ; C2C3
    STA $0629                   ; C2C5
LC2C8:
    RTS                         ; C2C8
    .byte $A9,$55,$8D,$02,$07,$A9,$B0,$8D,$03,$07,$A9,$22,$8D,$06,$07,$A9
    .byte $00,$8D,$0D,$06,$8D,$31,$06
    LDA #$00                    ; C2E0
    STA $58                     ; C2E2
    LDA #$00                    ; C2E4
    STA $59                     ; C2E6
    LDA #$01                    ; C2E8
    JSR LoadStageNumber         ; C2EA
    LDA #$00                    ; C2ED
    STA Addr8000Bank            ; C2EF
    JSR MapRom8000              ; C2F1
    LDA #$00                    ; C2F4
    STA $00                     ; C2F6
    LDA #$00                    ; C2F8
    STA $01                     ; C2FA
    LDA #$0C                    ; C2FC
    STA $B2                     ; C2FE
    JSR SetSpriteChrBanks       ; C300
    LDA #$A1                    ; C303
    STA $04                     ; C305
    LDA #$8B                    ; C307
    STA $05                     ; C309
    JSR LoadPaletteBlocks       ; C30B
    JSR ScreenOn                ; C30E
LC311:
    JSR JmpClrACTFun            ; C311
    JSR RedrawBlock0346Once     ; C314
    LDA $060D                   ; C317
    BNE LC375                   ; C31A
    LDA #$00                    ; C31C
    STA Addr8000Bank            ; C31E
    JSR MapRom8000              ; C320
    LDA $0706                   ; C323
    LDX $0702                   ; C326
    LDY $0703                   ; C329
    JSR DrawSpriteAt            ; C32C
    JSR JmpReadPadsTwice        ; C32F
    LDA PadHeld                 ; C332
    AND #$04                    ; C334
    BEQ LC349                   ; C336
    LDA $0703                   ; C338
    CMP #$C0                    ; C33B
    BEQ LC349                   ; C33D
    LDA #$15                    ; C33F
    STA $05CD                   ; C341
    LDA #$C0                    ; C344
    STA $0703                   ; C346
LC349:
    LDA PadHeld                 ; C349
    AND #$08                    ; C34B
    BEQ LC360                   ; C34D
    LDA $0703                   ; C34F
    CMP #$B0                    ; C352
    BEQ LC360                   ; C354
    LDA #$B0                    ; C356
    STA $0703                   ; C358
    LDA #$15                    ; C35B
    STA $05CD                   ; C35D
LC360:
    LDA PadPressed              ; C360
    AND #$80                    ; C362
    BEQ LC397                   ; C364
    LDA #$1D                    ; C366
    STA $05CD                   ; C368
    LDA #$01                    ; C36B
    STA $060D                   ; C36D
    LDA #$A0                    ; C370
    STA $060E                   ; C372
LC375:
    DEC $060E                   ; C375
    LDA $060E                   ; C378
    BEQ LC39D                   ; C37B
    AND #$10                    ; C37D
    BEQ LC384                   ; C37F
    JMP LC397                   ; C381
LC384:
    LDA #$00                    ; C384
    STA Addr8000Bank            ; C386
    JSR MapRom8000              ; C388
    LDA $0706                   ; C38B
    LDX $0702                   ; C38E
    LDY $0703                   ; C391
    JSR DrawSpriteAt            ; C394
LC397:
    JSR EndFrame                ; C397
    JMP LC311                   ; C39A
LC39D:
    LDA #$10                    ; C39D
    STA $05CD                   ; C39F
    JSR ScreenOff               ; C3A2
    RTS                         ; C3A5
InitLevelState:
; ResetFoxSlots, monkey at X $D8 Y $40, clears shots, throws and counters, foxes' throw timers and speeds
    JSR ResetFoxSlots           ; C3A6
    LDA #$D8                    ; C3A9
    STA $0708                   ; C3AB
    LDA #$40                    ; C3AE
    STA $0709                   ; C3B0
    LDA #$01                    ; C3B3
    STA $070D                   ; C3B5
    LDA #$07                    ; C3B8
    STA $070E                   ; C3BA
    LDA #$0A                    ; C3BD
    STA $074D                   ; C3BF
    LDA #$0A                    ; C3C2
    STA $074E                   ; C3C4
    LDA #$00                    ; C3C7
    STA $074A                   ; C3C9
    STA $074B                   ; C3CC
    STA $074C                   ; C3CF
    STA $070B                   ; C3D2
    LDA #$01                    ; C3D5
    STA $070A                   ; C3D7
    LDA #$90                    ; C3DA
    STA $0747                   ; C3DC
    STA $0749                   ; C3DF
    LDA #$01                    ; C3E2
    STA $07E3                   ; C3E4
    LDA #$2D                    ; C3E7
    STA $0766                   ; C3E9
    STA $0767                   ; C3EC
    STA $0768                   ; C3EF
    STA $0769                   ; C3F2
    LDA #$00                    ; C3F5
    STA $076A                   ; C3F7
    STA $076B                   ; C3FA
    STA $076C                   ; C3FD
    STA $076D                   ; C400
    STA $07A8                   ; C403
    STA $07A7                   ; C406
    STA $0605                   ; C409
    STA $0604                   ; C40C
    STA $07F0                   ; C40F
    LDA #$40                    ; C412
    STA $078A                   ; C414
    LDA #$01                    ; C417
    STA $078B                   ; C419
    LDA #$FF                    ; C41C
    STA $0707                   ; C41E
    LDA #$05                    ; C421
    STA $07DE                   ; C423
    LDA #$60                    ; C426
    STA $07DD                   ; C428
    LDA #$19                    ; C42B
    STA $07BC                   ; C42D
    STA $07BD                   ; C430
    STA $07BE                   ; C433
    STA $07BF                   ; C436
    LDA #$FE                    ; C439
    STA $07CE                   ; C43B
    STA $07CF                   ; C43E
    STA $07D0                   ; C441
    STA $07D1                   ; C444
    LDA #$02                    ; C447
    STA $07CA                   ; C449
    STA $07CB                   ; C44C
    STA $07CC                   ; C44F
    STA $07CD                   ; C452
    LDA #$00                    ; C455
    STA $07D2                   ; C457
    STA $07F5                   ; C45A
    STA $0630                   ; C45D
    LDA #$25                    ; C460
    STA $07D3                   ; C462
    STA $07FF                   ; C465
    LDA #$10                    ; C468
    STA $07F6                   ; C46A
    RTS                         ; C46D
ResetFoxSlots:
; the four fox slots: X $10, sprite $14, walking, timers 8 and 2, all other flags clear
    LDA #$14                    ; C46E
    STA $0722                   ; C470
    STA $0723                   ; C473
    STA $0724                   ; C476
    STA $0725                   ; C479
    LDA #$10                    ; C47C
    STA $071A                   ; C47E
    STA $071B                   ; C481
    STA $071C                   ; C484
    STA $071D                   ; C487
    LDA #$02                    ; C48A
    STA $072A                   ; C48C
    STA $072B                   ; C48F
    STA $072C                   ; C492
    STA $072D                   ; C495
    LDA #$08                    ; C498
    STA $0726                   ; C49A
    STA $0727                   ; C49D
    STA $0728                   ; C4A0
    STA $0729                   ; C4A3
    LDA #$01                    ; C4A6
    STA $0732                   ; C4A8
    STA $0733                   ; C4AB
    STA $0734                   ; C4AE
    STA $0735                   ; C4B1
    STA $072E                   ; C4B4
    STA $072F                   ; C4B7
    STA $0730                   ; C4BA
    STA $0731                   ; C4BD
    LDA #$00                    ; C4C0
    STA $073A                   ; C4C2
    STA $073B                   ; C4C5
    STA $073C                   ; C4C8
    STA $073D                   ; C4CB
    STA $0736                   ; C4CE
    STA $0737                   ; C4D1
    STA $0738                   ; C4D4
    STA $0739                   ; C4D7
    STA $0742                   ; C4DA
    STA $0743                   ; C4DD
    STA $0744                   ; C4E0
    STA $0745                   ; C4E3
    STA $07EC                   ; C4E6
    STA $07ED                   ; C4E9
    STA $07EE                   ; C4EC
    STA $07EF                   ; C4EF
    STA $0607                   ; C4F2
    STA $0608                   ; C4F5
    STA $0609                   ; C4F8
    STA $060A                   ; C4FB
    RTS                         ; C4FE
LoadPlayfield:
; loads stage 0, sprite CHR banks and palette, ScreenOn
    LDA #$00                    ; C4FF
    STA $58                     ; C501
    LDA #$00                    ; C503
    STA $59                     ; C505
    LDA #$00                    ; C507
    JSR LoadStageNumber         ; C509
    LDA #$00                    ; C50C
    STA Addr8000Bank            ; C50E
    JSR MapRom8000              ; C510
    LDA #$00                    ; C513
    STA $00                     ; C515
    LDA #$00                    ; C517
    STA $01                     ; C519
    LDA #$0C                    ; C51B
    STA $B2                     ; C51D
    JSR SetSpriteChrBanks       ; C51F
    LDA #$A1                    ; C522
    STA $04                     ; C524
    LDA #$8B                    ; C526
    STA $05                     ; C528
    JSR LoadPaletteBlocks       ; C52A
    JSR ScreenOn                ; C52D
    RTS                         ; C530
PlayLevel0:
; table entry 0: InitLevelState, InitTopBranchFoxes, LoadPlayfield, then the per-frame loop until no foxes or lives are left
    JSR InitLevelState          ; C531
    JSR InitTopBranchFoxes      ; C534
    JSR LoadPlayfield           ; C537
LC53A:
    LDA $07AA                   ; C53A
    BEQ LC588                   ; C53D
    LDA $0755                   ; C53F
    BEQ LC588                   ; C542
    LDA $062D                   ; C544
    BNE LC588                   ; C547
    JSR JmpClrACTFun            ; C549
    JSR DrawPlayerNumber        ; C54C
    JSR DrawPlayer              ; C54F
    JSR DrawRopeHolders         ; C552
    JSR UpdateFoxes             ; C555
    JSR UpdateComboPoints       ; C558
    JSR DrawLadderFox1          ; C55B
    JSR DrawLadderFox2          ; C55E
    JSR DrawLadderFox3          ; C561
    JSR DrawLadderFox4          ; C564
    JSR ReadPlayerInput         ; C567
    JSR MoveShots               ; C56A
    JSR UpdateItem              ; C56D
    JSR DrawLives               ; C570
    JSR RestoreRopeTile         ; C573
    JSR DrawFoxCount            ; C576
    JSR UpdateFoxThrows         ; C579
    JSR DrawScore               ; C57C
    JSR CheckExtraLifeScores    ; C57F
    JSR EndFrame                ; C582
    JMP LC53A                   ; C585
LC588:
    JSR ScreenOff               ; C588
    LDA $062C                   ; C58B
    CMP #$01                    ; C58E
    BEQ LC595                   ; C590
    JMP FinishTurnPlayer2       ; C592
LC595:
    JMP FinishTurnPlayer1       ; C595
InitTopBranchFoxes:
; fox start Y $1A (top branch), ladder timers, foxes left $07AA = 36, $060B = 1
    LDA #$1A                    ; C598
    STA $071E                   ; C59A
    STA $071F                   ; C59D
    STA $0720                   ; C5A0
    STA $0721                   ; C5A3
    LDA #$FF                    ; C5A6
    STA $0759                   ; C5A8
    STA $075D                   ; C5AB
    STA $0761                   ; C5AE
    STA $0765                   ; C5B1
    LDA #$1C                    ; C5B4
    STA $0756                   ; C5B6
    STA $075A                   ; C5B9
    STA $075E                   ; C5BC
    STA $0762                   ; C5BF
    LDA #$20                    ; C5C2
    STA $0757                   ; C5C4
    STA $075B                   ; C5C7
    STA $075F                   ; C5CA
    STA $0763                   ; C5CD
    LDA #$24                    ; C5D0
    STA $07AA                   ; C5D2
    LDA #$01                    ; C5D5
    STA $060B                   ; C5D7
    RTS                         ; C5DA
PlayLevel1:
; table entry 1, with InitLevel1
    JSR InitLevelState          ; C5DB
    JSR InitLevel1              ; C5DE
    JSR LoadPlayfield           ; C5E1
LC5E4:
    LDA $07AA                   ; C5E4
    BEQ LC635                   ; C5E7
    LDA $0755                   ; C5E9
    BEQ LC635                   ; C5EC
    LDA $062D                   ; C5EE
    BNE LC635                   ; C5F1
    JSR JmpClrACTFun            ; C5F3
    JSR DrawPlayerNumber        ; C5F6
    JSR DrawPlayer              ; C5F9
    JSR DrawRopeHolders         ; C5FC
    JSR UpdateFoxesBottomBranch ; C5FF
    JSR UpdateComboPoints       ; C602
    JSR UpdateFallingRock       ; C605
    JSR UpdateItem              ; C608
    JSR UpdateRisingObject      ; C60B
    JSR DrawShotHitPoints       ; C60E
    JSR UpdateRisingObjectB     ; C611
    JSR CheckShotsHitObjects    ; C614
    JSR ReadPlayerInput         ; C617
    JSR MoveShots               ; C61A
    JSR RestoreRopeTile         ; C61D
    JSR DrawLives               ; C620
    JSR UpdateFoxThrows         ; C623
    JSR DrawFoxCount            ; C626
    JSR DrawScore               ; C629
    JSR CheckExtraLifeScores    ; C62C
    JSR EndFrame                ; C62F
    JMP LC5E4                   ; C632
LC635:
    JSR ScreenOff               ; C635
    LDA $062C                   ; C638
    CMP #$01                    ; C63B
    BEQ LC642                   ; C63D
    JMP FinishTurnPlayer2       ; C63F
LC642:
    JMP FinishTurnPlayer1       ; C642
InitLevel1:
; fox start Y $C2 (bottom branch), extra objects at $074F-$0754 and $0781-$0787, foxes left 40; also used by level 4
    LDA #$C2                    ; C645
    STA $071E                   ; C647
    STA $071F                   ; C64A
    STA $0720                   ; C64D
    STA $0721                   ; C650
    LDA #$30                    ; C653
    STA $0751                   ; C655
    LDA #$50                    ; C658
    STA $074F                   ; C65A
    LDA #$C0                    ; C65D
    STA $0750                   ; C65F
    LDA #$32                    ; C662
    STA $0754                   ; C664
    LDA #$03                    ; C667
    STA $0753                   ; C669
    LDA #$10                    ; C66C
    STA $0752                   ; C66E
    LDA #$01                    ; C671
    STA $0783                   ; C673
    LDA #$90                    ; C676
    STA $0781                   ; C678
    LDA #$C0                    ; C67B
    STA $0782                   ; C67D
    LDA #$34                    ; C680
    STA $0786                   ; C682
    LDA #$03                    ; C685
    STA $0785                   ; C687
    LDA #$10                    ; C68A
    STA $0784                   ; C68C
    LDA #$00                    ; C68F
    STA $070B                   ; C691
    LDA #$01                    ; C694
    STA $070A                   ; C696
    LDA #$01                    ; C699
    STA $07E3                   ; C69B
    STA $078B                   ; C69E
    LDA #$1E                    ; C6A1
    STA $0776                   ; C6A3
    LDA #$78                    ; C6A6
    STA $0777                   ; C6A8
    LDA #$1A                    ; C6AB
    STA $0778                   ; C6AD
    LDA #$00                    ; C6B0
    STA $060B                   ; C6B2
    LDA #$26                    ; C6B5
    STA $0779                   ; C6B7
    LDA #$10                    ; C6BA
    STA $0787                   ; C6BC
    LDA #$40                    ; C6BF
    STA $078A                   ; C6C1
    LDA #$28                    ; C6C4
    STA $07AA                   ; C6C6
    LDA #$04                    ; C6C9
    STA $07F4                   ; C6CB
    RTS                         ; C6CE
PlayLevel2:
; table entry 2, with InitLevel2
    JSR InitLevelState          ; C6CF
    JSR InitLevel2              ; C6D2
    JSR LoadPlayfield           ; C6D5
LC6D8:
    LDA $0755                   ; C6D8
    BEQ LC717                   ; C6DB
    LDA $07AA                   ; C6DD
    BEQ LC717                   ; C6E0
    LDA $062D                   ; C6E2
    BNE LC717                   ; C6E5
    JSR JmpClrACTFun            ; C6E7
    JSR DrawPlayerNumber        ; C6EA
    JSR DrawPlayer              ; C6ED
    JSR DrawRopeHolders         ; C6F0
    JSR UpdateFoxesBottomBranch ; C6F3
    JSR UpdateComboPoints       ; C6F6
    JSR UpdateItem              ; C6F9
    JSR ReadPlayerInput         ; C6FC
    JSR MoveShots               ; C6FF
    JSR RestoreRopeTile         ; C702
    JSR DrawLives               ; C705
    JSR DrawFoxCount            ; C708
    JSR DrawScore               ; C70B
    JSR CheckExtraLifeScores    ; C70E
    JSR EndFrame                ; C711
    JMP LC6D8                   ; C714
LC717:
    JSR ScreenOff               ; C717
    LDA $062C                   ; C71A
    CMP #$01                    ; C71D
    BEQ LC724                   ; C71F
    JMP FinishTurnPlayer2       ; C721
LC724:
    JMP FinishTurnPlayer1       ; C724
InitLevel2:
; like InitLevel1 with foxes left 40 and $07F0 = 1
    LDA #$C2                    ; C727
    STA $071E                   ; C729
    STA $071F                   ; C72C
    STA $0720                   ; C72F
    STA $0721                   ; C732
    LDA #$30                    ; C735
    STA $0751                   ; C737
    LDA #$50                    ; C73A
    STA $074F                   ; C73C
    LDA #$C0                    ; C73F
    STA $0750                   ; C741
    LDA #$32                    ; C744
    STA $0754                   ; C746
    LDA #$03                    ; C749
    STA $0753                   ; C74B
    LDA #$10                    ; C74E
    STA $0752                   ; C750
    LDA #$01                    ; C753
    STA $0783                   ; C755
    LDA #$90                    ; C758
    STA $0781                   ; C75A
    LDA #$C0                    ; C75D
    STA $0782                   ; C75F
    LDA #$34                    ; C762
    STA $0786                   ; C764
    LDA #$03                    ; C767
    STA $0785                   ; C769
    LDA #$10                    ; C76C
    STA $0784                   ; C76E
    LDA #$00                    ; C771
    STA $070B                   ; C773
    LDA #$01                    ; C776
    STA $070A                   ; C778
    LDA #$01                    ; C77B
    STA $07E3                   ; C77D
    LDA #$00                    ; C780
    STA $076A                   ; C782
    STA $076B                   ; C785
    STA $076C                   ; C788
    STA $076D                   ; C78B
    LDA #$40                    ; C78E
    STA $078A                   ; C790
    LDA #$01                    ; C793
    STA $078B                   ; C795
    LDA #$28                    ; C798
    STA $07AA                   ; C79A
    LDA #$01                    ; C79D
    STA $07F0                   ; C79F
    RTS                         ; C7A2
PlayLevel3:
; table entry 3, with InitTopBranchFoxes and InitLevel3
    JSR InitLevelState          ; C7A3
    JSR InitTopBranchFoxes      ; C7A6
    JSR InitLevel3              ; C7A9
    LDA #$2C                    ; C7AC
    STA $07AA                   ; C7AE
    JSR LoadPlayfield           ; C7B1
LC7B4:
    LDA $0755                   ; C7B4
    BEQ LC80B                   ; C7B7
    LDA $07AA                   ; C7B9
    BEQ LC80B                   ; C7BC
    LDA $062D                   ; C7BE
    BNE LC80B                   ; C7C1
    JSR JmpClrACTFun            ; C7C3
    JSR DrawPlayerNumber        ; C7C6
    JSR DrawPlayer              ; C7C9
    JSR DrawRopeHolders         ; C7CC
    JSR UpdateFoxes             ; C7CF
    JSR UpdateComboPoints       ; C7D2
    JSR DrawLadderFox1          ; C7D5
    JSR DrawLadderFox2          ; C7D8
    JSR DrawLadderFox3          ; C7DB
    JSR DrawLadderFox4          ; C7DE
    JSR ReadPlayerInput         ; C7E1
    JSR MoveShots               ; C7E4
    JSR UpdateItem              ; C7E7
    JSR UpdateTopBranchWalker   ; C7EA
    JSR UpdateFallingApples     ; C7ED
    JSR RestoreRopeTile         ; C7F0
    JSR CheckShotsHitApples     ; C7F3
    JSR DrawFoxCount            ; C7F6
    JSR DrawScore               ; C7F9
    JSR DrawLives               ; C7FC
    JSR UpdateFoxThrows         ; C7FF
    JSR CheckExtraLifeScores    ; C802
    JSR EndFrame                ; C805
    JMP LC7B4                   ; C808
LC80B:
    JSR ScreenOff               ; C80B
    LDA $062C                   ; C80E
    CMP #$01                    ; C811
    BEQ LC818                   ; C813
    JMP FinishTurnPlayer2       ; C815
LC818:
    JMP FinishTurnPlayer1       ; C818
PlayLevel4:
; table entry 4, with InitLevel1
    JSR InitLevelState          ; C81B
    JSR InitLevel1              ; C81E
    LDA #$30                    ; C821
    STA $07AA                   ; C823
    JSR LoadPlayfield           ; C826
LC829:
    LDA $07AA                   ; C829
    BEQ LC87A                   ; C82C
    LDA $0755                   ; C82E
    BEQ LC87A                   ; C831
    LDA $062D                   ; C833
    BNE LC87A                   ; C836
    JSR JmpClrACTFun            ; C838
    JSR DrawPlayerNumber        ; C83B
    JSR DrawPlayer              ; C83E
    JSR DrawRopeHolders         ; C841
    JSR UpdateFoxesBottomBranch ; C844
    JSR UpdateComboPoints       ; C847
    JSR UpdateFallingRock       ; C84A
    JSR UpdateItem              ; C84D
    JSR UpdateRisingObject      ; C850
    JSR DrawShotHitPoints       ; C853
    JSR UpdateRisingObjectB     ; C856
    JSR CheckShotsHitObjects    ; C859
    JSR ReadPlayerInput         ; C85C
    JSR MoveShots               ; C85F
    JSR RestoreRopeTile         ; C862
    JSR DrawLives               ; C865
    JSR UpdateFoxThrows         ; C868
    JSR DrawFoxCount            ; C86B
    JSR DrawScore               ; C86E
    JSR CheckExtraLifeScores    ; C871
    JSR EndFrame                ; C874
    JMP LC829                   ; C877
LC87A:
    JSR ScreenOff               ; C87A
    LDA $062C                   ; C87D
    CMP #$01                    ; C880
    BEQ LC887                   ; C882
    JMP FinishTurnPlayer2       ; C884
LC887:
    JMP FinishTurnPlayer1       ; C887
PlayLevel5:
; table entry 5, with InitLevel3
    JSR InitLevelState          ; C88A
    JSR InitLevel3              ; C88D
    LDA #$20                    ; C890
    STA $060F                   ; C892
    JSR LoadPlayfield           ; C895
LC898:
    LDA $0755                   ; C898
    BEQ LC8E0                   ; C89B
    LDA $060F                   ; C89D
    STA $07AA                   ; C8A0
    LDA $07AA                   ; C8A3
    BEQ LC8E0                   ; C8A6
    LDA $062D                   ; C8A8
    BNE LC8E0                   ; C8AB
    JSR JmpClrACTFun            ; C8AD
    JSR DrawPlayerNumber        ; C8B0
    JSR DrawPlayer              ; C8B3
    JSR DrawRopeHolders         ; C8B6
    JSR ReadPlayerInput         ; C8B9
    JSR MoveShots               ; C8BC
    JSR DrawLives               ; C8BF
    JSR UpdateTopBranchWalker   ; C8C2
    JSR UpdateFallingApples     ; C8C5
    JSR RestoreRopeTile         ; C8C8
    JSR CheckShotsHitApples     ; C8CB
    JSR UpdateComboPoints       ; C8CE
    JSR DrawFoxCount            ; C8D1
    JSR DrawScore               ; C8D4
    JSR CheckExtraLifeScores    ; C8D7
    JSR EndFrame                ; C8DA
    JMP LC898                   ; C8DD
LC8E0:
    JSR ScreenOff               ; C8E0
    LDA $062C                   ; C8E3
    CMP #$01                    ; C8E6
    BEQ LC8ED                   ; C8E8
    JMP FinishTurnPlayer2       ; C8EA
LC8ED:
    JMP FinishTurnPlayer1       ; C8ED
InitLevel3:
; objects at $078C-$0798 and $07C6-$07C9, foxes left 16; also used by levels 5, 6 and 8
    LDA #$51                    ; C8F0
    STA $078E                   ; C8F2
    LDA #$10                    ; C8F5
    STA $078C                   ; C8F7
    LDA #$1A                    ; C8FA
    STA $078D                   ; C8FC
    LDA #$02                    ; C8FF
    STA $078F                   ; C901
    LDA #$08                    ; C904
    STA $0790                   ; C906
    LDA #$01                    ; C909
    STA $0792                   ; C90B
    LDA #$00                    ; C90E
    STA $0791                   ; C910
    STA $0793                   ; C913
    STA $0795                   ; C916
    STA $0796                   ; C919
    STA $0797                   ; C91C
    STA $0798                   ; C91F
    LDA #$03                    ; C922
    STA $07C6                   ; C924
    STA $07C7                   ; C927
    STA $07C8                   ; C92A
    STA $07C9                   ; C92D
    LDA #$00                    ; C930
    STA $07A4                   ; C932
    LDA #$10                    ; C935
    STA $07AA                   ; C937
    LDA #$01                    ; C93A
    STA $0630                   ; C93C
    RTS                         ; C93F
PlayLevel6:
; table entry 6, with InitTopBranchFoxes and InitLevel3
    JSR InitLevelState          ; C940
    JSR InitTopBranchFoxes      ; C943
    JSR InitLevel3              ; C946
    LDA #$30                    ; C949
    STA $07AA                   ; C94B
    JSR LoadPlayfield           ; C94E
LC951:
    LDA $0755                   ; C951
    BEQ LC9A8                   ; C954
    LDA $07AA                   ; C956
    BEQ LC9A8                   ; C959
    LDA $062D                   ; C95B
    BNE LC9A8                   ; C95E
    JSR JmpClrACTFun            ; C960
    JSR DrawPlayerNumber        ; C963
    JSR DrawPlayer              ; C966
    JSR DrawRopeHolders         ; C969
    JSR UpdateFoxes             ; C96C
    JSR UpdateComboPoints       ; C96F
    JSR UpdateFoxThrows         ; C972
    JSR DrawLadderFox1          ; C975
    JSR DrawLadderFox2          ; C978
    JSR DrawLadderFox3          ; C97B
    JSR DrawLadderFox4          ; C97E
    JSR ReadPlayerInput         ; C981
    JSR MoveShots               ; C984
    JSR UpdateItem              ; C987
    JSR DrawLives               ; C98A
    JSR UpdateTopBranchWalker   ; C98D
    JSR UpdateFallingApples     ; C990
    JSR RestoreRopeTile         ; C993
    JSR CheckShotsHitApples     ; C996
    JSR DrawFoxCount            ; C999
    JSR DrawScore               ; C99C
    JSR CheckExtraLifeScores    ; C99F
    JSR EndFrame                ; C9A2
    JMP LC951                   ; C9A5
LC9A8:
    JSR ScreenOff               ; C9A8
    LDA $062C                   ; C9AB
    CMP #$01                    ; C9AE
    BEQ LC9B5                   ; C9B0
    JMP FinishTurnPlayer2       ; C9B2
LC9B5:
    JMP FinishTurnPlayer1       ; C9B5
PlayLevel7:
; table entry 7, with InitLevel7
    JSR InitLevelState          ; C9B8
    JSR InitLevel7              ; C9BB
    LDA #$34                    ; C9BE
    STA $07AA                   ; C9C0
    JSR LoadPlayfield           ; C9C3
LC9C6:
    LDA $07AA                   ; C9C6
    BEQ LCA1A                   ; C9C9
    LDA $0755                   ; C9CB
    BEQ LCA1A                   ; C9CE
    LDA $062D                   ; C9D0
    BNE LCA1A                   ; C9D3
    JSR JmpClrACTFun            ; C9D5
    JSR DrawPlayerNumber        ; C9D8
    JSR DrawPlayer              ; C9DB
    JSR DrawRopeHolders         ; C9DE
    JSR UpdateFoxesBottomBranch ; C9E1
    JSR UpdateComboPoints       ; C9E4
    JSR UpdateFallingRock       ; C9E7
    JSR UpdateItem              ; C9EA
    JSR UpdateRisingObject      ; C9ED
    JSR DrawShotHitPoints       ; C9F0
    JSR UpdateRisingObjectB     ; C9F3
    JSR UpdateRisingObjectC     ; C9F6
    JSR CheckShotsHitObjects    ; C9F9
    JSR ReadPlayerInput         ; C9FC
    JSR MoveShots               ; C9FF
    JSR RestoreRopeTile         ; CA02
    JSR DrawLives               ; CA05
    JSR UpdateFoxThrows         ; CA08
    JSR DrawFoxCount            ; CA0B
    JSR DrawScore               ; CA0E
    JSR CheckExtraLifeScores    ; CA11
    JSR EndFrame                ; CA14
    JMP LC9C6                   ; CA17
LCA1A:
    JSR ScreenOff               ; CA1A
    LDA $062C                   ; CA1D
    CMP #$01                    ; CA20
    BEQ LCA27                   ; CA22
    JMP FinishTurnPlayer2       ; CA24
LCA27:
    JMP FinishTurnPlayer1       ; CA27
InitLevel7:
; like InitLevel1 with a second object at $07F7-$07FC, foxes left 52
    LDA #$C2                    ; CA2A
    STA $071E                   ; CA2C
    STA $071F                   ; CA2F
    STA $0720                   ; CA32
    STA $0721                   ; CA35
    LDA #$30                    ; CA38
    STA $0751                   ; CA3A
    LDA #$50                    ; CA3D
    STA $074F                   ; CA3F
    LDA #$C0                    ; CA42
    STA $0750                   ; CA44
    LDA #$32                    ; CA47
    STA $0754                   ; CA49
    LDA #$03                    ; CA4C
    STA $0753                   ; CA4E
    LDA #$10                    ; CA51
    STA $0752                   ; CA53
    LDA #$10                    ; CA56
    STA $07F9                   ; CA58
    LDA #$90                    ; CA5B
    STA $0781                   ; CA5D
    STA $07F7                   ; CA60
    LDA #$C0                    ; CA63
    STA $0782                   ; CA65
    STA $07F8                   ; CA68
    LDA #$34                    ; CA6B
    STA $0786                   ; CA6D
    STA $07FC                   ; CA70
    LDA #$03                    ; CA73
    STA $0785                   ; CA75
    STA $07FB                   ; CA78
    LDA #$10                    ; CA7B
    STA $0784                   ; CA7D
    STA $07FA                   ; CA80
    LDA #$00                    ; CA83
    STA $070B                   ; CA85
    STA $060B                   ; CA88
    LDA #$01                    ; CA8B
    STA $070A                   ; CA8D
    LDA #$01                    ; CA90
    STA $07E3                   ; CA92
    STA $078B                   ; CA95
    LDA #$1E                    ; CA98
    STA $0776                   ; CA9A
    LDA #$78                    ; CA9D
    STA $0777                   ; CA9F
    LDA #$1A                    ; CAA2
    STA $0778                   ; CAA4
    LDA #$00                    ; CAA7
    STA $0780                   ; CAA9
    LDA #$26                    ; CAAC
    STA $0779                   ; CAAE
    LDA #$10                    ; CAB1
    STA $0787                   ; CAB3
    LDA #$40                    ; CAB6
    STA $078A                   ; CAB8
    LDA #$02                    ; CABB
    STA $07F4                   ; CABD
    LDA #$34                    ; CAC0
    STA $07AA                   ; CAC2
    RTS                         ; CAC5
PlayLevel8:
; table entry 8, with InitTopBranchFoxes and InitLevel3; also runs UpdateFoxShot
    JSR InitLevelState          ; CAC6
    JSR InitTopBranchFoxes      ; CAC9
    JSR InitLevel3              ; CACC
    LDA #$00                    ; CACF
    STA $07F3                   ; CAD1
    STA $07F2                   ; CAD4
    STA $07FD                   ; CAD7
    STA $07FE                   ; CADA
    LDA #$38                    ; CADD
    STA $07AA                   ; CADF
    JSR LoadPlayfield           ; CAE2
LCAE5:
    LDA $0755                   ; CAE5
    BEQ LCB3F                   ; CAE8
    LDA $07AA                   ; CAEA
    BEQ LCB3F                   ; CAED
    LDA $062D                   ; CAEF
    BNE LCB3F                   ; CAF2
    JSR JmpClrACTFun            ; CAF4
    JSR DrawPlayerNumber        ; CAF7
    JSR DrawPlayer              ; CAFA
    JSR DrawRopeHolders         ; CAFD
    JSR UpdateFoxes             ; CB00
    JSR UpdateComboPoints       ; CB03
    JSR DrawLadderFox1          ; CB06
    JSR DrawLadderFox2          ; CB09
    JSR DrawLadderFox3          ; CB0C
    JSR DrawLadderFox4          ; CB0F
    JSR ReadPlayerInput         ; CB12
    JSR MoveShots               ; CB15
    JSR UpdateItem              ; CB18
    JSR DrawLives               ; CB1B
    JSR UpdateTopBranchWalker   ; CB1E
    JSR UpdateFallingApples     ; CB21
    JSR RestoreRopeTile         ; CB24
    JSR CheckShotsHitApples     ; CB27
    JSR UpdateFoxThrows         ; CB2A
    JSR DrawFoxCount            ; CB2D
    JSR DrawScore               ; CB30
    JSR UpdateFoxShot           ; CB33
    JSR CheckExtraLifeScores    ; CB36
    JSR EndFrame                ; CB39
    JMP LCAE5                   ; CB3C
LCB3F:
    JSR ScreenOff               ; CB3F
    LDA $062C                   ; CB42
    CMP #$01                    ; CB45
    BEQ LCB4C                   ; CB47
    JMP FinishTurnPlayer2       ; CB49
LCB4C:
    JMP FinishTurnPlayer1       ; CB4C
PlayLevel9:
; table entry 9, with InitLevel9; also runs UpdateFoxShot
    JSR InitLevelState          ; CB4F
    JSR InitLevel9              ; CB52
    JSR LoadPlayfield           ; CB55
LCB58:
    LDA $07AA                   ; CB58
    BEQ LCBAF                   ; CB5B
    LDA $0755                   ; CB5D
    BEQ LCBAF                   ; CB60
    LDA $062D                   ; CB62
    BNE LCBAF                   ; CB65
    JSR JmpClrACTFun            ; CB67
    JSR DrawPlayerNumber        ; CB6A
    JSR DrawPlayer              ; CB6D
    JSR DrawRopeHolders         ; CB70
    JSR UpdateFoxesBottomBranch ; CB73
    JSR UpdateComboPoints       ; CB76
    JSR UpdateFallingRock       ; CB79
    JSR UpdateItem              ; CB7C
    JSR UpdateRisingObject      ; CB7F
    JSR DrawShotHitPoints       ; CB82
    JSR UpdateRisingObjectB     ; CB85
    JSR UpdateRisingObjectC     ; CB88
    JSR CheckShotsHitObjects    ; CB8B
    JSR ReadPlayerInput         ; CB8E
    JSR MoveShots               ; CB91
    JSR RestoreRopeTile         ; CB94
    JSR DrawLives               ; CB97
    JSR UpdateFoxThrows         ; CB9A
    JSR DrawFoxCount            ; CB9D
    JSR DrawScore               ; CBA0
    JSR UpdateFoxShot           ; CBA3
    JSR CheckExtraLifeScores    ; CBA6
    JSR EndFrame                ; CBA9
    JMP LCB58                   ; CBAC
LCBAF:
    JSR ScreenOff               ; CBAF
    LDA $062C                   ; CBB2
    CMP #$01                    ; CBB5
    BEQ LCBBC                   ; CBB7
    JMP FinishTurnPlayer2       ; CBB9
LCBBC:
    JMP FinishTurnPlayer1       ; CBBC
InitLevel9:
; like InitLevel7 with foxes left 64
    LDA #$C2                    ; CBBF
    STA $071E                   ; CBC1
    STA $071F                   ; CBC4
    STA $0720                   ; CBC7
    STA $0721                   ; CBCA
    LDA #$30                    ; CBCD
    STA $0751                   ; CBCF
    LDA #$50                    ; CBD2
    STA $074F                   ; CBD4
    LDA #$C0                    ; CBD7
    STA $0750                   ; CBD9
    LDA #$32                    ; CBDC
    STA $0754                   ; CBDE
    LDA #$03                    ; CBE1
    STA $0753                   ; CBE3
    LDA #$10                    ; CBE6
    STA $0752                   ; CBE8
    LDA #$90                    ; CBEB
    STA $0781                   ; CBED
    STA $07F7                   ; CBF0
    LDA #$C0                    ; CBF3
    STA $0782                   ; CBF5
    STA $07F8                   ; CBF8
    LDA #$34                    ; CBFB
    STA $0786                   ; CBFD
    STA $07FC                   ; CC00
    LDA #$03                    ; CC03
    STA $0785                   ; CC05
    STA $07FB                   ; CC08
    LDA #$10                    ; CC0B
    STA $0784                   ; CC0D
    STA $07FA                   ; CC10
    LDA #$00                    ; CC13
    STA $070B                   ; CC15
    LDA #$01                    ; CC18
    STA $070A                   ; CC1A
    LDA #$01                    ; CC1D
    STA $07E3                   ; CC1F
    STA $078B                   ; CC22
    LDA #$1E                    ; CC25
    STA $0776                   ; CC27
    LDA #$78                    ; CC2A
    STA $0777                   ; CC2C
    LDA #$1A                    ; CC2F
    STA $0778                   ; CC31
    LDA #$00                    ; CC34
    STA $060B                   ; CC36
    STA $07F3                   ; CC39
    STA $07F2                   ; CC3C
    STA $07FD                   ; CC3F
    STA $07FE                   ; CC42
    LDA #$26                    ; CC45
    STA $0779                   ; CC47
    LDA #$10                    ; CC4A
    STA $0787                   ; CC4C
    LDA #$40                    ; CC4F
    STA $078A                   ; CC51
    LDA #$40                    ; CC54
    STA $07AA                   ; CC56
    LDA #$01                    ; CC59
    STA $07F4                   ; CC5B
    LDA #$30                    ; CC5E
    STA $07F9                   ; CC60
    RTS                         ; CC63
DrawPlayer:
; sprite $070A at $0708/$0709 while $070D is set, then the routines at $A1E8, $A333 and UpdatePlayerFall
    LDA $070D                   ; CC64
    BEQ LCC82                   ; CC67
    LDA #$00                    ; CC69
    STA Addr8000Bank            ; CC6B
    JSR MapRom8000              ; CC6D
    LDA $070A                   ; CC70
    LDX $0708                   ; CC73
    LDY $0709                   ; CC76
    JSR DrawSpriteAt            ; CC79
    JSR CheckLadderFoxesCatchPlayer; CC7C
    JSR CheckRockHitsPlayer     ; CC7F
LCC82:
    JSR UpdatePlayerFall        ; CC82
    RTS                         ; CC85
DrawRopeHolders:
; two sprites at X $E5 and $FC, Y $20; their frame $070E steps 7-8 every 10 frames while the rope moves ($074C)
    LDA $074C                   ; CC86
    BNE LCCAE                   ; CC89
    LDA #$00                    ; CC8B
    STA Addr8000Bank            ; CC8D
    JSR MapRom8000              ; CC8F
    LDA #$07                    ; CC92
    LDX #$E5                    ; CC94
    LDY #$20                    ; CC96
    JSR DrawSpriteAt            ; CC98
    LDA #$00                    ; CC9B
    STA Addr8000Bank            ; CC9D
    JSR MapRom8000              ; CC9F
    LDA #$07                    ; CCA2
    LDX #$FC                    ; CCA4
    LDY #$20                    ; CCA6
    JSR DrawSpriteAt            ; CCA8
    JMP LCCF1                   ; CCAB
LCCAE:
    DEC $074D                   ; CCAE
    LDA $074D                   ; CCB1
    BNE LCCCA                   ; CCB4
    LDA #$0A                    ; CCB6
    STA $074D                   ; CCB8
    INC $070E                   ; CCBB
    LDA $070E                   ; CCBE
    CMP #$09                    ; CCC1
    BCC LCCCA                   ; CCC3
    LDA #$07                    ; CCC5
    STA $070E                   ; CCC7
LCCCA:
    LDA #$00                    ; CCCA
    STA Addr8000Bank            ; CCCC
    JSR MapRom8000              ; CCCE
    LDA $070E                   ; CCD1
    LDX #$E5                    ; CCD4
    LDY #$20                    ; CCD6
    JSR DrawSpriteAt            ; CCD8
    LDA #$00                    ; CCDB
    STA Addr8000Bank            ; CCDD
    JSR MapRom8000              ; CCDF
    LDA $070E                   ; CCE2
    LDX #$FC                    ; CCE5
    LDY #$20                    ; CCE7
    JSR DrawSpriteAt            ; CCE9
    LDA #$00                    ; CCEC
    STA $074C                   ; CCEE
LCCF1:
    RTS                         ; CCF1
ReadPlayerInput:
; while $07E3: Down/Up move the monkey Y $0709 by 2 ($3A-$A8; Down also queues a tile $DA), A = FireShot, Start = PauseGame
    LDA #$00                    ; CCF2
    STA $0705                   ; CCF4
    LDA $07E3                   ; CCF7
    BNE LCCFF                   ; CCFA
    JMP LCD7F                   ; CCFC
LCCFF:
    JSR JmpReadPadsTwice        ; CCFF
    LDA PadHeld                 ; CD02
    AND #$04                    ; CD04
    BEQ LCD4D                   ; CD06
    LDA $0709                   ; CD08
    CMP #$A8                    ; CD0B
    BCS LCD4D                   ; CD0D
    INC $0709                   ; CD0F
    INC $0709                   ; CD12
    LDA #$01                    ; CD15
    STA $074C                   ; CD17
    LDA $0709                   ; CD1A
    CMP #$41                    ; CD1D
    BMI LCD4D                   ; CD1F
    SEC                         ; CD21
    SBC #$40                    ; CD22
    LSR A                       ; CD24
    LSR A                       ; CD25
    LSR A                       ; CD26
    CMP #$0E                    ; CD27
    BPL LCD4D                   ; CD29
    TAX                         ; CD2B
    LDA LC12B,X                 ; CD2C
    STA $0715                   ; CD2F
    LDA LC11D,X                 ; CD32
    STA $0714                   ; CD35
    LDA #$DA                    ; CD38
    STA $0716                   ; CD3A
    LDA #$00                    ; CD3D
    STA $0717                   ; CD3F
    LDA #$01                    ; CD42
    STA $0718                   ; CD44
    STA $0719                   ; CD47
    JSR QueueScreenBlockVars    ; CD4A
LCD4D:
    LDA PadHeld                 ; CD4D
    AND #$08                    ; CD4F
    BEQ LCD68                   ; CD51
    LDA $0709                   ; CD53
    CMP #$3A                    ; CD56
    BCC LCD68                   ; CD58
    DEC $0709                   ; CD5A
    DEC $0709                   ; CD5D
    LDA #$01                    ; CD60
    STA $074C                   ; CD62
    STA $0705                   ; CD65
LCD68:
    LDA PadPressed              ; CD68
    AND #$80                    ; CD6A
    BEQ LCD71                   ; CD6C
    JSR FireShot                ; CD6E
LCD71:
    LDA PadPressed              ; CD71
    AND #$10                    ; CD73
    BEQ LCD7F                   ; CD75
    LDA #$10                    ; CD77
    STA $060C                   ; CD79
    JSR PauseGame               ; CD7C
LCD7F:
    RTS                         ; CD7F
FireShot:
; starts the first free shot slot at the monkey's X, Y+4 (sound $16); with $07A7 set instead sets $07A8 (sound $19)
    LDA $07A7                   ; CD80
    BEQ LCD97                   ; CD83
    LDA #$19                    ; CD85
    STA $05CD                   ; CD87
    LDA #$00                    ; CD8A
    STA $07A7                   ; CD8C
    LDA #$01                    ; CD8F
    STA $07A8                   ; CD91
    JMP LCDDE                   ; CD94
LCD97:
    LDA $074A                   ; CD97
    BNE LCDBC                   ; CD9A
    LDA #$16                    ; CD9C
    STA $05CD                   ; CD9E
    LDA #$00                    ; CDA1
    STA $07D9                   ; CDA3
    LDA $0708                   ; CDA6
    STA $0746                   ; CDA9
    LDA $0709                   ; CDAC
    ADC #$04                    ; CDAF
    STA $0747                   ; CDB1
    LDA #$01                    ; CDB4
    STA $074A                   ; CDB6
    JMP LCDDE                   ; CDB9
LCDBC:
    LDA $074B                   ; CDBC
    BNE LCDDE                   ; CDBF
    LDA #$16                    ; CDC1
    STA $05CD                   ; CDC3
    LDA #$00                    ; CDC6
    STA $07DA                   ; CDC8
    LDA $0708                   ; CDCB
    STA $0748                   ; CDCE
    LDA $0709                   ; CDD1
    ADC #$04                    ; CDD4
    STA $0749                   ; CDD6
    LDA #$01                    ; CDD9
    STA $074B                   ; CDDB
LCDDE:
    RTS                         ; CDDE
MoveShots:
; each active shot moves left 2 px (or falls 3 px once its falling flag is set), sprite 0; freed at X < 5 or Y >= $D0
    LDA $074A                   ; CDDF
    BEQ LCE2B                   ; CDE2
    LDA $0746                   ; CDE4
    CMP #$05                    ; CDE7
    BCS LCDF3                   ; CDE9
    LDA #$00                    ; CDEB
    STA $074A                   ; CDED
    JMP LCE2B                   ; CDF0
LCDF3:
    LDA #$00                    ; CDF3
    STA Addr8000Bank            ; CDF5
    JSR MapRom8000              ; CDF7
    LDA #$00                    ; CDFA
    LDX $0746                   ; CDFC
    LDY $0747                   ; CDFF
    JSR DrawSpriteAt            ; CE02
    LDA $07D9                   ; CE05
    BEQ LCE25                   ; CE08
    INC $0747                   ; CE0A
    INC $0747                   ; CE0D
    INC $0747                   ; CE10
    LDA $0747                   ; CE13
    CMP #$D0                    ; CE16
    BCC LCE2B                   ; CE18
    LDA #$00                    ; CE1A
    STA $074A                   ; CE1C
    STA $07D9                   ; CE1F
    JMP LCE2B                   ; CE22
LCE25:
    DEC $0746                   ; CE25
    DEC $0746                   ; CE28
LCE2B:
    LDA $074B                   ; CE2B
    BEQ LCE77                   ; CE2E
    LDA $0748                   ; CE30
    CMP #$05                    ; CE33
    BCS LCE3F                   ; CE35
    LDA #$00                    ; CE37
    STA $074B                   ; CE39
    JMP LCE77                   ; CE3C
LCE3F:
    LDA #$00                    ; CE3F
    STA Addr8000Bank            ; CE41
    JSR MapRom8000              ; CE43
    LDA #$00                    ; CE46
    LDX $0748                   ; CE48
    LDY $0749                   ; CE4B
    JSR DrawSpriteAt            ; CE4E
    LDA $07DA                   ; CE51
    BEQ LCE71                   ; CE54
    INC $0749                   ; CE56
    INC $0749                   ; CE59
    INC $0749                   ; CE5C
    LDA $0749                   ; CE5F
    CMP #$D0                    ; CE62
    BCC LCE77                   ; CE64
    LDA #$00                    ; CE66
    STA $074B                   ; CE68
    STA $07DA                   ; CE6B
    JMP LCE77                   ; CE6E
LCE71:
    DEC $0748                   ; CE71
    DEC $0748                   ; CE74
LCE77:
    RTS                         ; CE77
UpdateFoxes:
; for each of the four fox slots: WalkFox, DescendFox, the routines at $A001/$A074/$A157, WalkLandedFox, $A0E9, then UpdateHitFox
    LDX #$00                    ; CE78
LCE7A:
    LDA $072E,X                 ; CE7A
    BEQ LCE94                   ; CE7D
    JSR WalkFox                 ; CE7F
    JSR DescendFox              ; CE82
    JSR CheckShot1HitsFox       ; CE85
    JSR CheckShot2HitsFox       ; CE88
    JSR CheckDroppedItemHitsFox ; CE8B
    JSR WalkLandedFox           ; CE8E
    JSR CheckShotsTouchFox      ; CE91
LCE94:
    JSR UpdateHitFox            ; CE94
    INX                         ; CE97
    TXA                         ; CE98
    CMP #$04                    ; CE99
    BNE LCE7A                   ; CE9B
    RTS                         ; CE9D
WalkFox:
; walking fox: X += 1 every 2 frames (one fox leaves at a time from X $10), sprite $14-$15; at the limit $AE49,X starts descending
    INC $07DC                   ; CE9E
    LDA $07DC                   ; CEA1
    AND #$03                    ; CEA4
    TAY                         ; CEA6
    LDA $071A,X                 ; CEA7
    CMP B0E1_AE49,X             ; CEAA
    BCC LCEB9                   ; CEAD
    LDA #$01                    ; CEAF
    STA $0736,X                 ; CEB1
    LDA #$00                    ; CEB4
    STA $0732,X                 ; CEB6
LCEB9:
    LDA $0732,X                 ; CEB9
    BNE LCEC1                   ; CEBC
    JMP WalkFoxExit             ; CEBE
LCEC1:
    LDA $071A,X                 ; CEC1
    CMP #$10                    ; CEC4
    BNE LCEF4                   ; CEC6
    LDA $07DE                   ; CEC8
    CMP #$05                    ; CECB
    BEQ LCEED                   ; CECD
    TXA                         ; CECF
    CMP $07DE                   ; CED0
    BNE WalkFoxExit             ; CED3
    DEC $07DD                   ; CED5
    LDA $07DD                   ; CED8
    BNE WalkFoxExit             ; CEDB
    LDA #$60                    ; CEDD
    STA $07DD                   ; CEDF
    LDA #$05                    ; CEE2
    STA $07DE                   ; CEE4
    INC $071A,X                 ; CEE7
    JMP LCEF4                   ; CEEA
LCEED:
    TXA                         ; CEED
    STA $07DE                   ; CEEE
    JMP WalkFoxExit             ; CEF1
LCEF4:
    DEC $072A,X                 ; CEF4
    LDA $072A,X                 ; CEF7
    BNE LCF04                   ; CEFA
    LDA #$02                    ; CEFC
    STA $072A,X                 ; CEFE
    INC $071A,X                 ; CF01
LCF04:
    DEC $0726,X                 ; CF04
    LDA $0726,X                 ; CF07
    BNE LCF20                   ; CF0A
    LDA #$08                    ; CF0C
    STA $0726,X                 ; CF0E
    INC $0722,X                 ; CF11
    LDA $0722,X                 ; CF14
    CMP #$16                    ; CF17
    BCC LCF20                   ; CF19
    LDA #$14                    ; CF1B
    STA $0722,X                 ; CF1D
LCF20:
    LDA $071A,X                 ; CF20
    STA $BA                     ; CF23
    LDA $071E,X                 ; CF25
    STA $BB                     ; CF28
    TXA                         ; CF2A
    STA $07A5                   ; CF2B
    LDA #$00                    ; CF2E
    STA Addr8000Bank            ; CF30
    JSR MapRom8000              ; CF32
    LDA $0722,X                 ; CF35
    LDX $BA                     ; CF38
    LDY $BB                     ; CF3A
    JSR DrawSpriteAt            ; CF3C
    LDA $07A5                   ; CF3F
    TAX                         ; CF42
WalkFoxExit:
; the RTS that ends WalkFox; WalkFoxOnBottomBranch jumps to it to return
    RTS                         ; CF43
DescendFox:
; descending fox: Y += 1 every 2 frames; at $AE4D,X starts a throw (sets $07B1,X, sound $14); at Y $BC it has landed
    LDA $071E,X                 ; CF44
    CMP #$BC                    ; CF47
    BCC LCF55                   ; CF49
    LDA #$01                    ; CF4B
    STA $073A,X                 ; CF4D
    LDA #$00                    ; CF50
    STA $0736,X                 ; CF52
LCF55:
    LDA $0736,X                 ; CF55
    BEQ LCFCA                   ; CF58
    DEC $072A,X                 ; CF5A
    LDA $072A,X                 ; CF5D
    BNE LCF88                   ; CF60
    LDA #$02                    ; CF62
    STA $072A,X                 ; CF64
    INC $071E,X                 ; CF67
    LDA $071E,X                 ; CF6A
    CMP B0E1_AE4D,X             ; CF6D
    BNE LCF88                   ; CF70
    LDA #$01                    ; CF72
    STA $07B1,X                 ; CF74
    LDA $071A,X                 ; CF77
    STA $07B5,X                 ; CF7A
    LDA $071E,X                 ; CF7D
    STA $07B9,X                 ; CF80
    LDA #$14                    ; CF83
    STA $05CD                   ; CF85
LCF88:
    DEC $0726,X                 ; CF88
    LDA $0726,X                 ; CF8B
    BNE LCFA4                   ; CF8E
    LDA #$08                    ; CF90
    STA $0726,X                 ; CF92
    INC $0722,X                 ; CF95
    LDA $0722,X                 ; CF98
    CMP #$0F                    ; CF9B
    BCC LCFA4                   ; CF9D
    LDA #$0C                    ; CF9F
    STA $0722,X                 ; CFA1
LCFA4:
    JSR SetFoxThrowFrame        ; CFA4
    LDA $071A,X                 ; CFA7
    STA $BA                     ; CFAA
    LDA $071E,X                 ; CFAC
    STA $BB                     ; CFAF
    TXA                         ; CFB1
    STA $07A5                   ; CFB2
    LDA #$00                    ; CFB5
    STA Addr8000Bank            ; CFB7
    JSR MapRom8000              ; CFB9
    LDA $0722,X                 ; CFBC
    LDX $BA                     ; CFBF
    LDY $BB                     ; CFC1
    JSR DrawSpriteAt            ; CFC3
    LDA $07A5                   ; CFC6
    TAX                         ; CFC9
LCFCA:
    LDA $073A,X                 ; CFCA
    BEQ LCFDF                   ; CFCD
    LDA $0722,X                 ; CFCF
    CMP #$14                    ; CFD2
    BEQ LCFDF                   ; CFD4
    CMP #$15                    ; CFD6
    BEQ LCFDF                   ; CFD8
    LDA #$14                    ; CFDA
    STA $0722,X                 ; CFDC
LCFDF:
    RTS                         ; CFDF
WalkLandedFox:
; landed fox: Y $C2, X += 1 every 2 frames; at X $E0 counts it in $0605 and sends it back to the start
    LDA $071A,X                 ; CFE0
    CMP #$E0                    ; CFE3
    BCC LCFFE                   ; CFE5
    INC $0605                   ; CFE7
    LDA #$10                    ; CFEA
    STA $071A,X                 ; CFEC
    LDA #$1A                    ; CFEF
    STA $071E,X                 ; CFF1
    LDA #$00                    ; CFF4
    STA $073A,X                 ; CFF6
    LDA #$01                    ; CFF9
    STA $0732,X                 ; CFFB
LCFFE:
    LDA $073A,X                 ; CFFE
    BEQ LD057                   ; D001
    LDA #$C2                    ; D003
    STA $071E,X                 ; D005
    DEC $072A,X                 ; D008
    LDA $072A,X                 ; D00B
    BNE LD018                   ; D00E
    LDA #$02                    ; D010
    STA $072A,X                 ; D012
    INC $071A,X                 ; D015
LD018:
    DEC $0726,X                 ; D018
    LDA $0726,X                 ; D01B
    BNE LD034                   ; D01E
    LDA #$08                    ; D020
    STA $0726,X                 ; D022
    INC $0722,X                 ; D025
    LDA $0722,X                 ; D028
    CMP #$16                    ; D02B
    BCC LD034                   ; D02D
    LDA #$14                    ; D02F
    STA $0722,X                 ; D031
LD034:
    LDA $071A,X                 ; D034
    STA $BA                     ; D037
    LDA $071E,X                 ; D039
    STA $BB                     ; D03C
    TXA                         ; D03E
    STA $07A5                   ; D03F
    LDA #$00                    ; D042
    STA Addr8000Bank            ; D044
    JSR MapRom8000              ; D046
    LDA $0722,X                 ; D049
    LDX $BA                     ; D04C
    LDY $BB                     ; D04E
    JSR DrawSpriteAt            ; D050
    LDA $07A5                   ; D053
    TAX                         ; D056
LD057:
    RTS                         ; D057
UpdateHitFox:
; hit fox: waits $073E, then falls 1 px a frame to Y $B4; then foxes left $07AA -= 1, the slot restarts, sound $18
    LDA $0742,X                 ; D058
    BNE LD060                   ; D05B
    JMP UpdateHitFoxExit        ; D05D
LD060:
    LDA $073E,X                 ; D060
    BEQ LD09A                   ; D063
    DEC $073E,X                 ; D065
    LDA $073E,X                 ; D068
    CMP #$10                    ; D06B
    BCS LD074                   ; D06D
    LDA #$12                    ; D06F
    STA $0722,X                 ; D071
LD074:
    LDA $071A,X                 ; D074
    STA $BA                     ; D077
    LDA $071E,X                 ; D079
    STA $BB                     ; D07C
    TXA                         ; D07E
    STA $07A5                   ; D07F
    LDA #$00                    ; D082
    STA Addr8000Bank            ; D084
    JSR MapRom8000              ; D086
    LDA $0722,X                 ; D089
    LDX $BA                     ; D08C
    LDY $BB                     ; D08E
    JSR DrawSpriteAt            ; D090
    LDA $07A5                   ; D093
    TAX                         ; D096
    JMP UpdateHitFoxExit        ; D097
LD09A:
    LDA #$13                    ; D09A
    STA $0722,X                 ; D09C
    LDA $071A,X                 ; D09F
    STA $BA                     ; D0A2
    LDA $071E,X                 ; D0A4
    STA $BB                     ; D0A7
    TXA                         ; D0A9
    STA $07A5                   ; D0AA
    LDA #$00                    ; D0AD
    STA Addr8000Bank            ; D0AF
    JSR MapRom8000              ; D0B1
    LDA $0722,X                 ; D0B4
    LDX $BA                     ; D0B7
    LDY $BB                     ; D0B9
    JSR DrawSpriteAt            ; D0BB
    LDA $07A5                   ; D0BE
    TAX                         ; D0C1
    INC $071E,X                 ; D0C2
    LDA $071E,X                 ; D0C5
    CMP #$B4                    ; D0C8
    BCC UpdateHitFoxExit        ; D0CA
    DEC $07AA                   ; D0CC
    LDA #$10                    ; D0CF
    STA $071A,X                 ; D0D1
    LDA #$1A                    ; D0D4
    STA $071E,X                 ; D0D6
    LDA #$14                    ; D0D9
    STA $0722,X                 ; D0DB
    LDA #$01                    ; D0DE
    STA $072E,X                 ; D0E0
    LDA #$00                    ; D0E3
    STA $0742,X                 ; D0E5
    LDA #$18                    ; D0E8
    STA $05CD                   ; D0EA
UpdateHitFoxExit:
; the RTS that ends UpdateHitFox; UpdateHitFoxBottomBranch jumps to it to return
    RTS                         ; D0ED
DrawLadderFox1:
; when $0605 >= 1: animated sprite at X $DF, Y $AD (frames $1C-$1D) after a $96-frame wait with sprite $16 at X $E8
    LDA $0605                   ; D0EE
    CMP #$01                    ; D0F1
    BCC LD14F                   ; D0F3
    LDA $0759                   ; D0F5
    BEQ LD115                   ; D0F8
    DEC $0759                   ; D0FA
    LDA #$96                    ; D0FD
    STA $0758                   ; D0FF
    LDA #$00                    ; D102
    STA Addr8000Bank            ; D104
    JSR MapRom8000              ; D106
    LDA #$16                    ; D109
    LDX #$E8                    ; D10B
    LDY #$AD                    ; D10D
    JSR DrawSpriteAt            ; D10F
    JMP LD14F                   ; D112
LD115:
    DEC $0757                   ; D115
    LDA $0757                   ; D118
    BNE LD131                   ; D11B
    LDA #$20                    ; D11D
    STA $0757                   ; D11F
    INC $0756                   ; D122
    LDA $0756                   ; D125
    CMP #$1E                    ; D128
    BCC LD131                   ; D12A
    LDA #$1C                    ; D12C
    STA $0756                   ; D12E
LD131:
    LDA #$00                    ; D131
    STA Addr8000Bank            ; D133
    JSR MapRom8000              ; D135
    LDA $0756                   ; D138
    LDX #$DF                    ; D13B
    LDY #$AD                    ; D13D
    JSR DrawSpriteAt            ; D13F
    DEC $0758                   ; D142
    LDA $0758                   ; D145
    BNE LD14F                   ; D148
    LDA #$FF                    ; D14A
    STA $0759                   ; D14C
LD14F:
    RTS                         ; D14F
DrawLadderFox2:
; the same when $0605 >= 2, at Y $8D
    LDA $0605                   ; D150
    CMP #$02                    ; D153
    BCC LD1B1                   ; D155
    LDA $075D                   ; D157
    BEQ LD177                   ; D15A
    DEC $075D                   ; D15C
    LDA #$96                    ; D15F
    STA $075C                   ; D161
    LDA #$00                    ; D164
    STA Addr8000Bank            ; D166
    JSR MapRom8000              ; D168
    LDA #$16                    ; D16B
    LDX #$E8                    ; D16D
    LDY #$8D                    ; D16F
    JSR DrawSpriteAt            ; D171
    JMP LD1B1                   ; D174
LD177:
    DEC $075B                   ; D177
    LDA $075B                   ; D17A
    BNE LD193                   ; D17D
    LDA #$20                    ; D17F
    STA $075B                   ; D181
    INC $075A                   ; D184
    LDA $075A                   ; D187
    CMP #$1E                    ; D18A
    BCC LD193                   ; D18C
    LDA #$1C                    ; D18E
    STA $075A                   ; D190
LD193:
    LDA #$00                    ; D193
    STA Addr8000Bank            ; D195
    JSR MapRom8000              ; D197
    LDA $075A                   ; D19A
    LDX #$DF                    ; D19D
    LDY #$8D                    ; D19F
    JSR DrawSpriteAt            ; D1A1
    DEC $075C                   ; D1A4
    LDA $075C                   ; D1A7
    BNE LD1B1                   ; D1AA
    LDA #$FF                    ; D1AC
    STA $075D                   ; D1AE
LD1B1:
    RTS                         ; D1B1
DrawLadderFox3:
; the same when $0605 >= 3, at Y $6D
    LDA $0605                   ; D1B2
    CMP #$03                    ; D1B5
    BCC LD213                   ; D1B7
    LDA $0761                   ; D1B9
    BEQ LD1D9                   ; D1BC
    DEC $0761                   ; D1BE
    LDA #$96                    ; D1C1
    STA $0760                   ; D1C3
    LDA #$00                    ; D1C6
    STA Addr8000Bank            ; D1C8
    JSR MapRom8000              ; D1CA
    LDA #$16                    ; D1CD
    LDX #$E8                    ; D1CF
    LDY #$6D                    ; D1D1
    JSR DrawSpriteAt            ; D1D3
    JMP LD213                   ; D1D6
LD1D9:
    DEC $075F                   ; D1D9
    LDA $075F                   ; D1DC
    BNE LD1F5                   ; D1DF
    LDA #$20                    ; D1E1
    STA $075F                   ; D1E3
    INC $075E                   ; D1E6
    LDA $075E                   ; D1E9
    CMP #$1E                    ; D1EC
    BCC LD1F5                   ; D1EE
    LDA #$1C                    ; D1F0
    STA $075E                   ; D1F2
LD1F5:
    LDA #$00                    ; D1F5
    STA Addr8000Bank            ; D1F7
    JSR MapRom8000              ; D1F9
    LDA $075E                   ; D1FC
    LDX #$DF                    ; D1FF
    LDY #$6D                    ; D201
    JSR DrawSpriteAt            ; D203
    DEC $0760                   ; D206
    LDA $0760                   ; D209
    BNE LD213                   ; D20C
    LDA #$FF                    ; D20E
    STA $0761                   ; D210
LD213:
    RTS                         ; D213
DrawLadderFox4:
; the same check for $0605 >= 4
    LDA $0605                   ; D214
    CMP #$04                    ; D217
    BCC LD275                   ; D219
    LDA $0765                   ; D21B
    BEQ LD23B                   ; D21E
    DEC $0765                   ; D220
    LDA #$96                    ; D223
    STA $0764                   ; D225
    LDA #$00                    ; D228
    STA Addr8000Bank            ; D22A
    JSR MapRom8000              ; D22C
    LDA #$16                    ; D22F
    LDX #$E8                    ; D231
    LDY #$4D                    ; D233
    JSR DrawSpriteAt            ; D235
    JMP LD275                   ; D238
LD23B:
    DEC $0763                   ; D23B
    LDA $0763                   ; D23E
    BNE LD257                   ; D241
    LDA #$20                    ; D243
    STA $0763                   ; D245
    INC $0762                   ; D248
    LDA $0762                   ; D24B
    CMP #$1E                    ; D24E
    BCC LD257                   ; D250
    LDA #$1C                    ; D252
    STA $0762                   ; D254
LD257:
    LDA #$00                    ; D257
    STA Addr8000Bank            ; D259
    JSR MapRom8000              ; D25B
    LDA $0762                   ; D25E
    LDX #$DF                    ; D261
    LDY #$4D                    ; D263
    JSR DrawSpriteAt            ; D265
    DEC $0764                   ; D268
    LDA $0764                   ; D26B
    BNE LD275                   ; D26E
    LDA #$FF                    ; D270
    STA $0765                   ; D272
LD275:
    RTS                         ; D275
DrawLives:
; digit $0755 at screen offset $0346 (QueueScreenBlockVars)
    LDA $0755                   ; D276
    STA $0716                   ; D279
    LDA #$04                    ; D27C
    STA $0717                   ; D27E
    LDA #$46                    ; D281
    STA $0714                   ; D283
    LDA #$03                    ; D286
    STA $0715                   ; D288
    LDA #$02                    ; D28B
    STA $0718                   ; D28D
    LDA #$01                    ; D290
    STA $0719                   ; D292
    JSR QueueScreenBlockVars    ; D295
    RTS                         ; D298
RestoreRopeTile:
; restores from the stage screen the tile at row ($A8 - Y)/8 of the rope (tables $AE55/$AE63)
    LDA $0709                   ; D299
    CMP #$A8                    ; D29C
    BCS LD2C7                   ; D29E
    LDA #$A8                    ; D2A0
    SEC                         ; D2A2
    SBC $0709                   ; D2A3
    LSR A                       ; D2A6
    LSR A                       ; D2A7
    LSR A                       ; D2A8
    TAX                         ; D2A9
    LDA #$01                    ; D2AA
    STA $0719                   ; D2AC
    STA $0718                   ; D2AF
    LDA B0E1_AE55,X             ; D2B2
    STA $0716                   ; D2B5
    STA $0714                   ; D2B8
    LDA B0E1_AE63,X             ; D2BB
    STA $0717                   ; D2BE
    STA $0715                   ; D2C1
    JSR QueueScreenBlockVars    ; D2C4
LD2C7:
    RTS                         ; D2C7
DrawFoxCount:
; SplitFoxCount, and if it changed queues the two digits at screen offsets $0359/$035A
    JSR SplitFoxCount           ; D2C8
    LDA $07AB                   ; D2CB
    CMP $07FF                   ; D2CE
    BEQ LD31A                   ; D2D1
    STA $07FF                   ; D2D3
    LDA $07AB                   ; D2D6
    STA $0716                   ; D2D9
    LDA #$04                    ; D2DC
    STA $0717                   ; D2DE
    LDA #$5A                    ; D2E1
    STA $0714                   ; D2E3
    LDA #$03                    ; D2E6
    STA $0715                   ; D2E8
    LDA #$02                    ; D2EB
    STA $0718                   ; D2ED
    LDA #$01                    ; D2F0
    STA $0719                   ; D2F2
    JSR QueueScreenBlockVars    ; D2F5
    LDA $07AC                   ; D2F8
    STA $0716                   ; D2FB
    LDA #$04                    ; D2FE
    STA $0717                   ; D300
    LDA #$59                    ; D303
    STA $0714                   ; D305
    LDA #$03                    ; D308
    STA $0715                   ; D30A
    LDA #$02                    ; D30D
    STA $0718                   ; D30F
    LDA #$01                    ; D312
    STA $0719                   ; D314
    JSR QueueScreenBlockVars    ; D317
LD31A:
    RTS                         ; D31A
SplitFoxCount:
; foxes left $07AA -> tens $07AC, units $07AB
    LDA #$00                    ; D31B
    STA $07AB                   ; D31D
    STA $07AC                   ; D320
    LDA $07AA                   ; D323
    STA $B4                     ; D326
LD328:
    LDA $B4                     ; D328
    CMP #$0A                    ; D32A
    BCS LD334                   ; D32C
    STA $07AB                   ; D32E
    JMP LD341                   ; D331
LD334:
    LDA $B4                     ; D334
    SEC                         ; D336
    SBC #$0A                    ; D337
    STA $B4                     ; D339
    INC $07AC                   ; D33B
    JMP LD328                   ; D33E
LD341:
    RTS                         ; D341
CheckShotsHitRisingObject:
; object $074F/$0750 within 4 px X / 8 px Y of shot 1 (AbsDiffBA): shot 1 ends, points display $07AE = $20 at the object, score digit $07D7 + 2, object back to $50/$C0, sound $13; the shot 2 test is never reached (BCS at $D37C with carry always set)
    LDA $074F                   ; D342
    STA $BA                     ; D345
    LDA $0746                   ; D347
    STA $BB                     ; D34A
    JSR AbsDiffBA               ; D34C
    LDA $07A6                   ; D34F
    CMP #$04                    ; D352
    BCS LD372                   ; D354
    LDA $0750                   ; D356
    STA $BA                     ; D359
    LDA $0747                   ; D35B
    STA $BB                     ; D35E
    JSR AbsDiffBA               ; D360
    LDA $07A6                   ; D363
    CMP #$08                    ; D366
    BCS LD372                   ; D368
    LDA #$00                    ; D36A
    STA $074A                   ; D36C
    JMP LD39F                   ; D36F
LD372:
    LDA $074F                   ; D372
    STA $BA                     ; D375
    LDA $0748                   ; D377
    STA $BB                     ; D37A
    BCS LD3C5                   ; D37C
    JSR AbsDiffBA               ; D37E
    LDA $07A6                   ; D381
    CMP #$04                    ; D384
    LDA $0750                   ; D386
    STA $BA                     ; D389
    LDA $0749                   ; D38B
    STA $BB                     ; D38E
    JSR AbsDiffBA               ; D390
    LDA $07A6                   ; D393
    CMP #$08                    ; D396
    BCS LD3C5                   ; D398
    LDA #$00                    ; D39A
    STA $074B                   ; D39C
LD39F:
    LDA #$20                    ; D39F
    STA $07AE                   ; D3A1
    INC $07D7                   ; D3A4
    INC $07D7                   ; D3A7
    LDA $074F                   ; D3AA
    STA $07AF                   ; D3AD
    LDA $0750                   ; D3B0
    STA $07B0                   ; D3B3
    LDA #$50                    ; D3B6
    STA $074F                   ; D3B8
    LDA #$C0                    ; D3BB
    STA $0750                   ; D3BD
    LDA #$13                    ; D3C0
    STA $05CD                   ; D3C2
LD3C5:
    RTS                         ; D3C5
CheckShotsHitObjects:
; each shot against the objects at $0781/$0782 and $07F7/$07F8 (AbsDiffBA); a hit sets the shot's falling flag (sound $1E)
    LDA $0781                   ; D3C6
    STA $BA                     ; D3C9
    LDA $0746                   ; D3CB
    STA $BB                     ; D3CE
    JSR AbsDiffBA               ; D3D0
    LDA $07A6                   ; D3D3
    CMP #$05                    ; D3D6
    BCS LD3F6                   ; D3D8
    LDA $0782                   ; D3DA
    STA $BA                     ; D3DD
    LDA $0747                   ; D3DF
    STA $BB                     ; D3E2
    JSR AbsDiffBA               ; D3E4
    LDA $07A6                   ; D3E7
    CMP #$08                    ; D3EA
    BCS LD3F6                   ; D3EC
    LDA #$01                    ; D3EE
    STA $07D9                   ; D3F0
    JMP LD48D                   ; D3F3
LD3F6:
    LDA $0781                   ; D3F6
    STA $BA                     ; D3F9
    LDA $0748                   ; D3FB
    STA $BB                     ; D3FE
    JSR AbsDiffBA               ; D400
    LDA $07A6                   ; D403
    CMP #$04                    ; D406
    BCS LD42B                   ; D408
    LDA $0782                   ; D40A
    STA $BA                     ; D40D
    LDA $0749                   ; D40F
    STA $BB                     ; D412
    JSR AbsDiffBA               ; D414
    LDA $07A6                   ; D417
    CMP #$08                    ; D41A
    BCS LD42B                   ; D41C
    LDA #$01                    ; D41E
    STA $07DA                   ; D420
    LDA #$1E                    ; D423
; data region $1DD425-$1DD42A (code): code that decoded code at $D423 (bank 0EE) branches, falls or calls into; not decoded by disasm.py
    STA $05CD                   ; D425
    JMP LD48D                   ; D428
LD42B:
    LDA $07F7                   ; D42B
    STA $BA                     ; D42E
    LDA $0746                   ; D430
    STA $BB                     ; D433
    JSR AbsDiffBA               ; D435
    LDA $07A6                   ; D438
    CMP #$05                    ; D43B
    BCS LD45B                   ; D43D
    LDA $07F8                   ; D43F
    STA $BA                     ; D442
    LDA $0747                   ; D444
    STA $BB                     ; D447
    JSR AbsDiffBA               ; D449
    LDA $07A6                   ; D44C
    CMP #$08                    ; D44F
    BCS LD45B                   ; D451
    LDA #$01                    ; D453
    STA $07D9                   ; D455
    JMP LD48D                   ; D458
LD45B:
    LDA $07F7                   ; D45B
    STA $BA                     ; D45E
    LDA $0748                   ; D460
    STA $BB                     ; D463
    JSR AbsDiffBA               ; D465
    LDA $07A6                   ; D468
    CMP #$04                    ; D46B
    BCS LD48D                   ; D46D
    LDA $07F8                   ; D46F
    STA $BA                     ; D472
    LDA $0749                   ; D474
    STA $BB                     ; D477
    JSR AbsDiffBA               ; D479
    LDA $07A6                   ; D47C
    CMP #$08                    ; D47F
    BCS LD48D                   ; D481
    LDA #$01                    ; D483
    STA $07DA                   ; D485
    LDA #$1E                    ; D488
    STA $05CD                   ; D48A
LD48D:
    RTS                         ; D48D
DrawShotHitPoints:
; while $07AE counts down (set to $20 with 2 points when shot 2 hits the object at $074F/$0750): sprite $2E at $07AF/$07B0
    LDA $07AE                   ; D48E
    BEQ LD4A8                   ; D491
    DEC $07AE                   ; D493
    LDA #$00                    ; D496
    STA Addr8000Bank            ; D498
    JSR MapRom8000              ; D49A
    LDA #$2E                    ; D49D
    LDX $07AF                   ; D49F
    LDY $07B0                   ; D4A2
    JSR DrawSpriteAt            ; D4A5
LD4A8:
    RTS                         ; D4A8
DrawThrowHitPoints:
; while $0610,X counts down: sprite $2E at $0614,X/$0618,X (a fox throw hit by a shot)
    LDA $0610,X                 ; D4A9
    BEQ LD4D3                   ; D4AC
    DEC $0610,X                 ; D4AE
    LDA $0614,X                 ; D4B1
    STA $B6                     ; D4B4
    LDA $0618,X                 ; D4B6
    STA $B7                     ; D4B9
    TXA                         ; D4BB
    STA $07A5                   ; D4BC
    LDA #$00                    ; D4BF
    STA Addr8000Bank            ; D4C1
    JSR MapRom8000              ; D4C3
    LDA #$2E                    ; D4C6
    LDX $B6                     ; D4C8
    LDY $B7                     ; D4CA
    JSR DrawSpriteAt            ; D4CC
    LDA $07A5                   ; D4CF
    TAX                         ; D4D2
LD4D3:
    RTS                         ; D4D3
UpdateFoxThrows:
; each active throw: sprite $18, CheckThrowHitByShot, ApplyThrowGravity, X += 2 until $E0, then DrawThrowSplash for 32 frames
    LDX #$00                    ; D4D4
LD4D6:
    LDA $07B1,X                 ; D4D6
    BEQ LD527                   ; D4D9
    LDA $07B5,X                 ; D4DB
    STA $BA                     ; D4DE
    LDA $07B9,X                 ; D4E0
    STA $BB                     ; D4E3
    TXA                         ; D4E5
    STA $07A5                   ; D4E6
    LDA #$00                    ; D4E9
    STA Addr8000Bank            ; D4EB
    JSR MapRom8000              ; D4ED
    LDA #$18                    ; D4F0
    LDX $BA                     ; D4F2
    LDY $BB                     ; D4F4
    JSR DrawSpriteAt            ; D4F6
    LDA $07A5                   ; D4F9
    TAX                         ; D4FC
    JSR CheckThrowHitByShot     ; D4FD
    JSR ApplyThrowGravity       ; D500
    JSR CheckFoxThrowHitsPlayer ; D503
    INC $07B5,X                 ; D506
    INC $07B5,X                 ; D509
    LDA $07B5,X                 ; D50C
    CMP #$E0                    ; D50F
    BCC LD527                   ; D511
    LDA #$20                    ; D513
    STA $07C0,X                 ; D515
    LDA #$FE                    ; D518
    STA $07CE,X                 ; D51A
    LDA #$03                    ; D51D
    STA $07CA,X                 ; D51F
    LDA #$00                    ; D522
    STA $07B1,X                 ; D524
LD527:
    JSR DrawThrowSplash         ; D527
    JSR DrawThrowHitPoints      ; D52A
    INX                         ; D52D
    TXA                         ; D52E
    CMP #$04                    ; D52F
    BNE LD4D6                   ; D531
    RTS                         ; D533
DrawThrowSplash:
; while $07C0,X counts down: sprite $19 then $1A at the throw's last position
    LDA $07C0,X                 ; D534
    BEQ LD570                   ; D537
    CMP #$10                    ; D539
    BCS LD545                   ; D53B
    LDA #$1A                    ; D53D
    STA $07BC,X                 ; D53F
    JMP LD54A                   ; D542
LD545:
    LDA #$19                    ; D545
    STA $07BC,X                 ; D547
LD54A:
    DEC $07C0,X                 ; D54A
    LDA $07B5,X                 ; D54D
    STA $BA                     ; D550
    LDA $07B9,X                 ; D552
    STA $BB                     ; D555
    TXA                         ; D557
    STA $07A5                   ; D558
    LDA #$00                    ; D55B
    STA Addr8000Bank            ; D55D
    JSR MapRom8000              ; D55F
    LDA $07BC,X                 ; D562
    LDX $BA                     ; D565
    LDY $BB                     ; D567
    JSR DrawSpriteAt            ; D569
    LDA $07A5                   ; D56C
    TAX                         ; D56F
LD570:
    RTS                         ; D570
CheckThrowHitByShot:
; throw X/Y against each shot X/Y within 4 px (AbsDiffBA)
    LDA $07B5,X                 ; D571
    STA $BA                     ; D574
    LDA $0746                   ; D576
    STA $BB                     ; D579
    JSR AbsDiffBA               ; D57B
    LDA $07A6                   ; D57E
    CMP #$04                    ; D581
    BCS LD5D1                   ; D583
    LDA $07B9,X                 ; D585
    STA $BA                     ; D588
    LDA $0747                   ; D58A
    STA $BB                     ; D58D
    JSR AbsDiffBA               ; D58F
    LDA $07A6                   ; D592
    CMP #$04                    ; D595
    BCS LD5D1                   ; D597
    LDA #$FE                    ; D599
    STA $07CE,X                 ; D59B
    LDA #$02                    ; D59E
    STA $07CA,X                 ; D5A0
    LDA #$20                    ; D5A3
    STA $07C0,X                 ; D5A5
    LDA #$00                    ; D5A8
    STA $07B1,X                 ; D5AA
    STA $074A                   ; D5AD
    LDA #$0C                    ; D5B0
    STA $0722                   ; D5B2
    LDA #$50                    ; D5B5
    STA $0610,X                 ; D5B7
    LDA $07B5,X                 ; D5BA
    STA $0614,X                 ; D5BD
    LDA $07B9,X                 ; D5C0
    SBC #$08                    ; D5C3
    STA $0618,X                 ; D5C5
    INC $07D7                   ; D5C8
    INC $07D7                   ; D5CB
    JMP LD62E                   ; D5CE
LD5D1:
    LDA $07B5,X                 ; D5D1
    STA $BA                     ; D5D4
    LDA $0748                   ; D5D6
    STA $BB                     ; D5D9
    JSR AbsDiffBA               ; D5DB
    LDA $07A6                   ; D5DE
    CMP #$04                    ; D5E1
    BCS LD62E                   ; D5E3
    LDA $07B9,X                 ; D5E5
    STA $BA                     ; D5E8
    LDA $0749                   ; D5EA
    STA $BB                     ; D5ED
    JSR AbsDiffBA               ; D5EF
    LDA $07A6                   ; D5F2
    CMP #$04                    ; D5F5
    BCS LD62E                   ; D5F7
    LDA #$FE                    ; D5F9
    STA $07CE,X                 ; D5FB
    LDA #$02                    ; D5FE
; data region $1DD600-$1DD62D (code): code that decoded code at $D5FE (bank 0EE) branches, falls or calls into; not decoded by disasm.py
    .byte $9D,$CA,$07,$A9,$20,$9D,$C0,$07,$A9,$00,$9D,$B1,$07,$8D,$4B,$07
    .byte $A9,$0C,$8D,$22,$07,$A9,$50,$BD,$B5,$07,$9D,$10,$06,$9D,$14,$06
    .byte $BD,$B9,$07,$E9,$08,$9D,$18,$06,$EE,$D7,$07,$EE,$D7,$07
LD62E:
    RTS                         ; D62E
ApplyThrowGravity:
; Y += Y speed $07CE,X; every $07CA,X frames the speed grows by 1 (reload from $AE71 or $AE75)
    LDA $07B9,X                 ; D62F
    CLC                         ; D632
    ADC $07CE,X                 ; D633
    STA $07B9,X                 ; D636
    DEC $07CA,X                 ; D639
    LDA $07CA,X                 ; D63C
    BNE LD658                   ; D63F
    INC $07CE,X                 ; D641
    LDA $060B                   ; D644
    BEQ LD652                   ; D647
    LDA B0E1_AE71,X             ; D649
    STA $07CA,X                 ; D64C
    JMP LD658                   ; D64F
LD652:
    LDA B0E1_AE75,X             ; D652
    STA $07CA,X                 ; D655
LD658:
    RTS                         ; D658
DrawScore:
; CarryScoreDigits, then queues two of the score digits $07D4-$07D7 (screen offsets $0350-$0353) each frame
    JSR CarryScoreDigits        ; D659
    INC $07D8                   ; D65C
    LDA $07D8                   ; D65F
    AND #$01                    ; D662
    BEQ LD6AD                   ; D664
    LDA $07D4                   ; D666
    STA $0716                   ; D669
    LDA #$04                    ; D66C
    STA $0717                   ; D66E
    LDA #$50                    ; D671
    STA $0714                   ; D673
    LDA #$03                    ; D676
    STA $0715                   ; D678
    LDA #$02                    ; D67B
    STA $0718                   ; D67D
    LDA #$01                    ; D680
    STA $0719                   ; D682
    JSR QueueScreenBlockVars    ; D685
    LDA $07D5                   ; D688
    STA $0716                   ; D68B
    LDA #$04                    ; D68E
    STA $0717                   ; D690
    LDA #$51                    ; D693
    STA $0714                   ; D695
    LDA #$03                    ; D698
    STA $0715                   ; D69A
    LDA #$02                    ; D69D
    STA $0718                   ; D69F
    LDA #$01                    ; D6A2
    STA $0719                   ; D6A4
    JSR QueueScreenBlockVars    ; D6A7
    JMP LD6F1                   ; D6AA
LD6AD:
    LDA $07D6                   ; D6AD
    STA $0716                   ; D6B0
    LDA #$04                    ; D6B3
    STA $0717                   ; D6B5
    LDA #$52                    ; D6B8
    STA $0714                   ; D6BA
    LDA #$03                    ; D6BD
    STA $0715                   ; D6BF
    LDA #$02                    ; D6C2
    STA $0718                   ; D6C4
    LDA #$01                    ; D6C7
    STA $0719                   ; D6C9
    JSR QueueScreenBlockVars    ; D6CC
    LDA $07D7                   ; D6CF
    STA $0716                   ; D6D2
    LDA #$04                    ; D6D5
    STA $0717                   ; D6D7
    LDA #$53                    ; D6DA
    STA $0714                   ; D6DC
    LDA #$03                    ; D6DF
    STA $0715                   ; D6E1
    LDA #$02                    ; D6E4
    STA $0718                   ; D6E6
    LDA #$01                    ; D6E9
    STA $0719                   ; D6EB
    JSR QueueScreenBlockVars    ; D6EE
LD6F1:
    RTS                         ; D6F1
CarryScoreDigits:
; checks score digits $07D7, $07D6, $07D5 for values of 10 or more
    LDA $07D7                   ; D6F2
    CMP #$0A                    ; D6F5
    BCC LD702                   ; D6F7
    INC $07D6                   ; D6F9
    SEC                         ; D6FC
    SBC #$0A                    ; D6FD
    STA $07D7                   ; D6FF
LD702:
    LDA $07D6                   ; D702
    CMP #$0A                    ; D705
    BCC LD712                   ; D707
    INC $07D5                   ; D709
    SEC                         ; D70C
    SBC #$0A                    ; D70D
    STA $07D6                   ; D70F
LD712:
    LDA $07D5                   ; D712
    CMP #$0A                    ; D715
    BCC LD722                   ; D717
    INC $07D4                   ; D719
    SEC                         ; D71C
    SBC #$0A                    ; D71D
    STA $07D5                   ; D71F
LD722:
    RTS                         ; D722
SetFoxThrowFrame:
; while the fox's throw is active (and not at X $C0): fox sprite $0F or $10 from the throw's X
    LDA $07B1,X                 ; D723
    BEQ LD742                   ; D726
    LDA $07B5,X                 ; D728
    CMP #$C0                    ; D72B
    BEQ LD742                   ; D72D
    AND #$0F                    ; D72F
    CMP #$08                    ; D731
    BCS LD73D                   ; D733
    LDA #$0F                    ; D735
    STA $0722,X                 ; D737
    JMP LD742                   ; D73A
LD73D:
    LDA #$10                    ; D73D
    STA $0722,X                 ; D73F
LD742:
    RTS                         ; D742
PauseGame:
; blinks the pause sprite $53 at $80/$80 every 16 frames until Start
    JSR JmpClrACTFun            ; D743
    INC $060C                   ; D746
    LDA $060C                   ; D749
    AND #$10                    ; D74C
    BEQ LD760                   ; D74E
    LDA #$00                    ; D750
    STA Addr8000Bank            ; D752
    JSR MapRom8000              ; D754
    LDA #$53                    ; D757
    LDX #$80                    ; D759
    LDY #$80                    ; D75B
    JSR DrawSpriteAt            ; D75D
LD760:
    JSR JmpReadPadsTwice        ; D760
    LDA PadPressed              ; D763
    AND #$10                    ; D765
    BEQ LD76C                   ; D767
    JMP PauseGameExit           ; D769
LD76C:
    JSR EndFrame                ; D76C
    JMP PauseGame               ; D76F
PauseGameExit:
; the RTS that ends PauseGame; ShowGameOverScreen and ShowVictoryScreen jump to it when A is pressed
    RTS                         ; D772
ResetFoxStartY:
; fox Y = $1A (top branch) if $060B, else $C2 (bottom)
    LDA $060B                   ; D773
    BEQ LD789                   ; D776
    LDA #$1A                    ; D778
    STA $071E                   ; D77A
    STA $071F                   ; D77D
    STA $0720                   ; D780
    STA $0721                   ; D783
    JMP LD797                   ; D786
LD789:
    LDA #$C2                    ; D789
    STA $071E                   ; D78B
    STA $071F                   ; D78E
    STA $0720                   ; D791
    STA $0721                   ; D794
LD797:
    RTS                         ; D797
UpdateFoxShot:
; a descending fox at the monkey's Y fires a shot (sound $10), then MoveFoxShot, CheckFoxShotHitsPlayer, DrawFoxShotHit
    LDX #$00                    ; D798
LD79A:
    LDA $0736,X                 ; D79A
    BEQ LD7A7                   ; D79D
    LDA $071E,X                 ; D79F
    CMP $0709                   ; D7A2
    BEQ LD7B0                   ; D7A5
LD7A7:
    INX                         ; D7A7
    TXA                         ; D7A8
    CMP #$04                    ; D7A9
    BNE LD79A                   ; D7AB
    JMP LD7CB                   ; D7AD
LD7B0:
    LDA $07F2                   ; D7B0
    BNE LD7CB                   ; D7B3
    LDA #$10                    ; D7B5
    STA $05CD                   ; D7B7
    LDA #$01                    ; D7BA
    STA $07F2                   ; D7BC
    LDA $071E,X                 ; D7BF
    STA $07FE                   ; D7C2
    LDA $071A,X                 ; D7C5
    STA $07FD                   ; D7C8
LD7CB:
    JSR MoveFoxShot             ; D7CB
    JSR CheckFoxShotHitsPlayer  ; D7CE
    JSR DrawFoxShotHit          ; D7D1
    RTS                         ; D7D4
MoveFoxShot:
; sprite $2A at $07FD/$07FE moving right 1 px a frame; at X $E0 ends and starts the 16-frame DrawFoxShotHit
    LDA $07F2                   ; D7D5
    BEQ LD803                   ; D7D8
    LDA #$00                    ; D7DA
    STA Addr8000Bank            ; D7DC
    JSR MapRom8000              ; D7DE
    LDA #$2A                    ; D7E1
    LDX $07FD                   ; D7E3
    LDY $07FE                   ; D7E6
    JSR DrawSpriteAt            ; D7E9
    INC $07FD                   ; D7EC
    LDA $07FD                   ; D7EF
    CMP #$E0                    ; D7F2
    BCC LD803                   ; D7F4
    LDA #$10                    ; D7F6
    STA $07F3                   ; D7F8
    STA $07FD                   ; D7FB
    LDA #$00                    ; D7FE
    STA $07F2                   ; D800
LD803:
    RTS                         ; D803
DrawFoxShotHit:
; sprite $2B at the shot position while $07F3 counts down
    LDA $07F3                   ; D804
    BEQ LD82B                   ; D807
    DEC $07F3                   ; D809
    LDA #$00                    ; D80C
    STA Addr8000Bank            ; D80E
    JSR MapRom8000              ; D810
    LDA #$2B                    ; D813
    LDX $07FD                   ; D815
    LDY $07FE                   ; D818
    JSR DrawSpriteAt            ; D81B
    LDA $07F3                   ; D81E
    BNE LD82B                   ; D821
    LDA #$00                    ; D823
    STA $07F2                   ; D825
    STA $07FD                   ; D828
LD82B:
    RTS                         ; D82B
CheckFoxShotHitsPlayer:
; shot within 8 px of the monkey: hit flag $070B, timer $070C = $40, sprite 2, input off, $07F3 = 16
    LDA $07FD                   ; D82C
    STA $BA                     ; D82F
    LDA $0708                   ; D831
    STA $BB                     ; D834
    JSR AbsDiffBA               ; D836
    LDA $07A6                   ; D839
    CMP #$08                    ; D83C
    BCS LD86D                   ; D83E
    LDA $07FE                   ; D840
    STA $BA                     ; D843
    LDA $0709                   ; D845
    STA $BB                     ; D848
    JSR AbsDiffBA               ; D84A
    LDA $07A6                   ; D84D
    CMP #$08                    ; D850
    BCS LD86D                   ; D852
    LDA #$01                    ; D854
    STA $070B                   ; D856
    LDA #$40                    ; D859
    STA $070C                   ; D85B
    LDA #$02                    ; D85E
    STA $070A                   ; D860
    LDA #$00                    ; D863
    STA $07E3                   ; D865
    LDA #$10                    ; D868
    STA $07F3                   ; D86A
LD86D:
    RTS                         ; D86D
CheckExtraLifeScores:
; score digit $07D5 reaching 1 or 5 and $07D4 reaching 1 or 2 each add one life $0755 once (flags $061C-$061F)
    LDA $07D5                   ; D86E
    CMP #$01                    ; D871
    BNE LD882                   ; D873
    LDA $061C                   ; D875
    BNE LD882                   ; D878
    INC $0755                   ; D87A
    LDA #$01                    ; D87D
    STA $061C                   ; D87F
LD882:
    LDA $07D5                   ; D882
    CMP #$05                    ; D885
    BNE LD896                   ; D887
    LDA $061D                   ; D889
    BNE LD896                   ; D88C
    INC $0755                   ; D88E
    LDA #$01                    ; D891
    STA $061D                   ; D893
LD896:
    LDA $07D4                   ; D896
    CMP #$01                    ; D899
    BNE LD8AA                   ; D89B
    LDA $061E                   ; D89D
    BNE LD8AA                   ; D8A0
    INC $0755                   ; D8A2
    LDA #$01                    ; D8A5
    STA $061E                   ; D8A7
LD8AA:
    LDA $07D4                   ; D8AA
    CMP #$02                    ; D8AD
    BNE LD8BE                   ; D8AF
    LDA $061F                   ; D8B1
    BNE LD8BE                   ; D8B4
    INC $0755                   ; D8B6
    LDA #$01                    ; D8B9
    STA $061F                   ; D8BB
LD8BE:
    RTS                         ; D8BE
DrawPlayerNumber:
; digit $062C at screen offset $034D
    LDA $062C                   ; D8BF
    STA $0716                   ; D8C2
    LDA #$04                    ; D8C5
    STA $0717                   ; D8C7
    LDA #$4D                    ; D8CA
    STA $0714                   ; D8CC
    LDA #$03                    ; D8CF
    STA $0715                   ; D8D1
    LDA #$02                    ; D8D4
    STA $0718                   ; D8D6
    LDA #$01                    ; D8D9
    STA $0719                   ; D8DB
    JSR QueueScreenBlockVars    ; D8DE
    RTS                         ; D8E1
RedrawBlock0346Once:
; title routine: once ($0631), the 16 x 2 block at screen offset $0346 queued back from the stage screen (QueueScreenBlockVars)
    LDA $0631                   ; D8E2
    BNE LD90B                   ; D8E5
    LDA #$46                    ; D8E7
    STA $0716                   ; D8E9
    LDA #$03                    ; D8EC
    STA $0717                   ; D8EE
    LDA #$46                    ; D8F1
    STA $0714                   ; D8F3
    LDA #$03                    ; D8F6
    STA $0715                   ; D8F8
    LDA #$02                    ; D8FB
    STA $0718                   ; D8FD
    LDA #$10                    ; D900
    STA $0719                   ; D902
    JSR QueueScreenBlockVars    ; D905
    INC $0631                   ; D908
LD90B:
    RTS                         ; D90B
LD90C:
    .byte $00
LD90D:
    .byte $00
LD90E:
    .byte $00
LD90F:
    .byte $00
LD910:
    .byte $00
LD911:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D912
    CLD                         ; D914
    SEI                         ; D915
    LDX #$FF                    ; D916
    TXS                         ; D918
    LDA #$00                    ; D919
    STA PPUCTRL                 ; D91B
    STA PPUMASK                 ; D91E
    STA PPUSCROLL               ; D921
    STA PPUSCROLL               ; D924
    STA VT_TIMER_IRQOFF         ; D927
    LDA #$00                    ; D92A
    STA SND_CHN                 ; D92C
    LDA #$C0                    ; D92F
    STA JOY2                    ; D931
LD934:
    LDA PPUSTATUS               ; D934
    BMI LD934                   ; D937
LD939:
    LDA PPUSTATUS               ; D939
    BPL LD939                   ; D93C
    LDA #$3F                    ; D93E
    STA PPUADDR                 ; D940
    LDA #$00                    ; D943
    STA PPUADDR                 ; D945
    LDX #$00                    ; D948
LD94A:
    LDA #$0E                    ; D94A
    STA PPUDATA                 ; D94C
    INX                         ; D94F
    BNE LD94A                   ; D950
    TYA                         ; D952
    PHA                         ; D953
    LDA LD90C,Y                 ; D954
    PHA                         ; D957
    LDA LD90D,Y                 ; D958
    PHA                         ; D95B
    LDA LD90E,Y                 ; D95C
    PHA                         ; D95F
    LDA LD90F,Y                 ; D960
    PHA                         ; D963
    LDA LD910,Y                 ; D964
    PHA                         ; D967
    LDA LD911,Y                 ; D968
    PHA                         ; D96B
    LDX #$00                    ; D96C
LD96E:
    LDA LD980,X                 ; D96E
    STA $0100,X                 ; D971
    INX                         ; D974
    TXA                         ; D975
    CLC                         ; D976
    ADC #$80                    ; D977
    CMP #$AC                    ; D979
    BNE LD96E                   ; D97B
    JMP $0100                   ; D97D
LD980:
    .incbin "baserom.bin", $1DD980, $0680   ; never accessed in recorded play
