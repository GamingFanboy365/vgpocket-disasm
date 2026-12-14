; Earth'sstarfighter -- bank $05F, file $0BE000-$0BFFFF, CPU $E000-$FFFF
; code 6610 bytes, CPU data 518, graphics 0, untouched 1753
.segment "BANK_05F"

CountDownWaitTimer:
; 16-bit $063B/$063C minus 1; $063D = 1 once it is zero
    LDA $063B                   ; E000
    ORA $063C                   ; E003
    BEQ LE01F                   ; E006
    LDA $063B                   ; E008
    SEC                         ; E00B
    SBC #$01                    ; E00C
    STA $063B                   ; E00E
    LDA $063C                   ; E011
    SBC #$00                    ; E014
    STA $063C                   ; E016
    LDA #$00                    ; E019
    STA $063D                   ; E01B
    RTS                         ; E01E
LE01F:
    LDA #$01                    ; E01F
    STA $063D                   ; E021
    RTS                         ; E024
InitRoundVariables:
; scroll Y $52/$53 = $1EF0, player X $0651 = $80, Y $0653 = $CC, clears the round flags $0631-$065B, then $DBF6 and LoadPlayerScoreDigits
    JSR ClearAllObjectSlots     ; E025
    LDA #$1E                    ; E028
    STA $53                     ; E02A
    LDA #$F0                    ; E02C
    STA $52                     ; E02E
    LDA #$CC                    ; E030
    STA $0653                   ; E032
    LDA #$80                    ; E035
    STA $0651                   ; E037
    LDA #$00                    ; E03A
    STA $0652                   ; E03C
    STA $0654                   ; E03F
    LDA #$00                    ; E042
    STA $0657                   ; E044
    STA $0658                   ; E047
    STA $0659                   ; E04A
    STA $065A                   ; E04D
    STA $065B                   ; E050
    LDA #$03                    ; E053
    STA $065C                   ; E055
    LDA #$06                    ; E058
    STA $065D                   ; E05A
    LDA #$00                    ; E05D
    STA $062E                   ; E05F
    STA $0646                   ; E062
    STA $0631                   ; E065
    STA $0632                   ; E068
    STA $0638                   ; E06B
    STA $0639                   ; E06E
    STA $0644                   ; E071
    LDA #$07                    ; E074
    STA $065E                   ; E076
    JSR InitStatusBarSprites    ; E079
    JSR LoadPlayerScoreDigits   ; E07C
    RTS                         ; E07F
ExitDemoToSelect:
; resets the stack, ClearPaletteToBlack, jumps to RunSelectThenMain; reached when the demo ($0636 = 1) is ended
    LDX #$FF                    ; E080
    TXS                         ; E082
    JSR ClearPaletteToBlack     ; E083
    JMP RunSelectThenMain       ; E086
LE089:
    RTS                         ; E089
MovePlayerRight:
; player X $0651 += speed $0656, below $E8; not while $065C = $13
    LDA $0637                   ; E08A
    CMP #$01                    ; E08D
    BEQ LE09B                   ; E08F
    LDA $0636                   ; E091
    CMP #$01                    ; E094
    BNE LE09B                   ; E096
    JMP ExitDemoToSelect        ; E098
LE09B:
    LDA $065C                   ; E09B
    CMP #$13                    ; E09E
    BEQ LE089                   ; E0A0
    LDA $0651                   ; E0A2
    CLC                         ; E0A5
    ADC $0656                   ; E0A6
    CMP #$E8                    ; E0A9
    BCS LE089                   ; E0AB
    STA $0651                   ; E0AD
    RTS                         ; E0B0
LE0B1:
    RTS                         ; E0B1
MovePlayerLeft:
; player X $0651 -= speed $0656, at least $18; not while $065C = $13
    LDA $0637                   ; E0B2
    CMP #$01                    ; E0B5
    BEQ LE0C3                   ; E0B7
    LDA $0636                   ; E0B9
    CMP #$01                    ; E0BC
    BNE LE0C3                   ; E0BE
    JMP ExitDemoToSelect        ; E0C0
LE0C3:
    LDA $065C                   ; E0C3
    CMP #$13                    ; E0C6
    BEQ LE0B1                   ; E0C8
    LDA $0651                   ; E0CA
    SEC                         ; E0CD
    SBC $0656                   ; E0CE
    CMP #$18                    ; E0D1
    BCC LE0B1                   ; E0D3
    STA $0651                   ; E0D5
    RTS                         ; E0D8
LE0D9:
    RTS                         ; E0D9
MovePlayerUp:
; player Y $0653 -= speed $0656, at least $20; not while $065C = $13
    LDA $0637                   ; E0DA
    CMP #$01                    ; E0DD
    BEQ LE0EB                   ; E0DF
    LDA $0636                   ; E0E1
    CMP #$01                    ; E0E4
    BNE LE0EB                   ; E0E6
    JMP ExitDemoToSelect        ; E0E8
LE0EB:
    LDA $065C                   ; E0EB
    CMP #$13                    ; E0EE
    BEQ LE0D9                   ; E0F0
    LDA $0653                   ; E0F2
    SEC                         ; E0F5
    SBC $0656                   ; E0F6
    CMP #$20                    ; E0F9
    BCC LE0D9                   ; E0FB
    STA $0653                   ; E0FD
    RTS                         ; E100
LE101:
    RTS                         ; E101
MovePlayerDown:
; player Y $0653 += speed $0656, below $CC; not while $065C = $13
    LDA $0637                   ; E102
    CMP #$01                    ; E105
    BEQ LE113                   ; E107
    LDA $0636                   ; E109
    CMP #$01                    ; E10C
    BNE LE113                   ; E10E
    JMP ExitDemoToSelect        ; E110
LE113:
    LDA $065C                   ; E113
    CMP #$13                    ; E116
    BEQ LE101                   ; E118
    LDA $0653                   ; E11A
    CLC                         ; E11D
    ADC $0656                   ; E11E
    CMP #$CC                    ; E121
    BCS LE101                   ; E123
    STA $0653                   ; E125
    RTS                         ; E128
LE129:
    JSR PlayRoundMusic          ; E129
    RTS                         ; E12C
PauseGame:
; Start pressed: unless game over ($062E) or $0646; in the demo ExitDemoToSelect; else a loop of WaitFrame/ReadPads drawing the frozen scene and DrawPauseMessage until Start is pressed again, then PlayRoundMusic
    LDA $062E                   ; E12D
    BNE LE129                   ; E130
    LDA $0646                   ; E132
    BNE LE129                   ; E135
    LDA $0637                   ; E137
    CMP #$01                    ; E13A
    BEQ LE14D                   ; E13C
    LDA $0636                   ; E13E
    CMP #$01                    ; E141
    BNE LE14D                   ; E143
    JMP ExitDemoToSelect        ; E145
    .byte $A9,$FE,$8D,$CD,$0E
LE14D:
    JSR WaitFrame               ; E14D
    LDA #$01                    ; E150
    STA $33                     ; E152
    JSR ReadPads                ; E154
    LDX $0401                   ; E157
    DEX                         ; E15A
    LDA $23,X                   ; E15B
    AND #$10                    ; E15D
    BNE LE129                   ; E15F
    LDA #$00                    ; E161
    STA $45                     ; E163
    STA $01C0                   ; E165
    JSR RotateOamOffset         ; E168
    JSR DrawStatusBarFrame      ; E16B
    JSR DrawPlayer              ; E16E
    JSR DrawAllObjects          ; E171
    JSR DrawPauseMessage        ; E174
    JSR HideUnusedSprites       ; E177
    JMP LE14D                   ; E17A
DrawPauseMessage:
; toggles $0644 each frame; metasprite $48 + $0644 at X $80, Y $70
    LDA $0644                   ; E17D
    EOR #$01                    ; E180
    STA $0644                   ; E182
    JSR ResetBank8000           ; E185
    LDA #$80                    ; E188
    STA $46                     ; E18A
    LDA #$70                    ; E18C
    STA $48                     ; E18E
    LDA $0644                   ; E190
    CLC                         ; E193
    ADC #$48                    ; E194
    STA $40                     ; E196
    JSR DrawMetasprite          ; E198
    JSR MapRoundBank            ; E19B
    RTS                         ; E19E
BuildStatusBarDigits:
; player number $0401, lives $0402/$0403 and score digits $063F-$0643 (+$0F) into the status bar buffer $0701-$0721
    LDA $0401                   ; E19F
    CLC                         ; E1A2
    ADC #$0F                    ; E1A3
    STA $0701                   ; E1A5
    LDY $0401                   ; E1A8
    LDA $0401,Y                 ; E1AB
    CLC                         ; E1AE
    ADC #$0F                    ; E1AF
    STA $0721                   ; E1B1
    LDA $0643                   ; E1B4
    CLC                         ; E1B7
    ADC #$0F                    ; E1B8
    STA $0709                   ; E1BA
    LDA $0642                   ; E1BD
    CLC                         ; E1C0
    ADC #$0F                    ; E1C1
    STA $070D                   ; E1C3
    LDA $0641                   ; E1C6
    CLC                         ; E1C9
    ADC #$0F                    ; E1CA
    STA $0711                   ; E1CC
    LDA $0640                   ; E1CF
    CLC                         ; E1D2
    ADC #$0F                    ; E1D3
    STA $0715                   ; E1D5
    LDA $063F                   ; E1D8
    CLC                         ; E1DB
    ADC #$0F                    ; E1DC
    STA $0719                   ; E1DE
    RTS                         ; E1E1
AddFiftyPoints:
; adds 5 to the tens digit $0640, carrying into $0641-$0643
    LDA $0640                   ; E1E2
    CLC                         ; E1E5
    ADC #$05                    ; E1E6
    CMP #$0A                    ; E1E8
    BEQ LE1F0                   ; E1EA
    STA $0640                   ; E1EC
    RTS                         ; E1EF
LE1F0:
    LDA #$00                    ; E1F0
    STA $0640                   ; E1F2
    LDA $0641                   ; E1F5
    CLC                         ; E1F8
    ADC #$01                    ; E1F9
    CMP #$0A                    ; E1FB
    BEQ LE203                   ; E1FD
    STA $0641                   ; E1FF
    RTS                         ; E202
LE203:
    LDA #$00                    ; E203
    STA $0641                   ; E205
    LDA $0642                   ; E208
    CLC                         ; E20B
    ADC #$01                    ; E20C
    CMP #$0A                    ; E20E
    BEQ LE216                   ; E210
    STA $0642                   ; E212
    RTS                         ; E215
LE216:
    LDA #$00                    ; E216
    STA $0642                   ; E218
    LDA $0643                   ; E21B
    CLC                         ; E21E
    ADC #$01                    ; E21F
    STA $0643                   ; E221
    STA $0643                   ; E224
    RTS                         ; E227
LE228:
    RTS                         ; E228
RunRoundIntro:
; once per round ($0631): draws the intro message (DrawRoundIntroMessage) every frame; after $20 frames (CountDownWaitTimer) B pressed or A held ends it
    LDA $0631                   ; E229
    CMP #$01                    ; E22C
    BEQ LE228                   ; E22E
    LDA #$00                    ; E230
    STA $063C                   ; E232
    LDA #$20                    ; E235
    STA $063B                   ; E237
    LDX #$00                    ; E23A
    LDA #$00                    ; E23C
    STA $23,X                   ; E23E
    STA $21,X                   ; E240
    LDX #$01                    ; E242
    LDA #$00                    ; E244
    STA $23,X                   ; E246
    STA $21,X                   ; E248
LE24A:
    JSR WaitFrame               ; E24A
    LDA #$01                    ; E24D
    STA $33                     ; E24F
    JSR CountDownWaitTimer      ; E251
    LDA $063D                   ; E254
    CMP #$00                    ; E257
    BEQ LE25E                   ; E259
    JSR ReadPads                ; E25B
LE25E:
    LDX $0401                   ; E25E
    DEX                         ; E261
    LDA $23,X                   ; E262
    AND #$40                    ; E264
    BEQ LE26B                   ; E266
    JMP LE459                   ; E268
LE26B:
    LDX $0401                   ; E26B
    DEX                         ; E26E
    LDA $21,X                   ; E26F
    AND #$80                    ; E271
    BEQ LE278                   ; E273
    JMP LE459                   ; E275
LE278:
    LDA #$00                    ; E278
    STA $45                     ; E27A
    STA $01C0                   ; E27C
    JSR RotateOamOffset         ; E27F
    JSR DrawRoundIntroMessage   ; E282
    JSR HideUnusedSprites       ; E285
    LDA $61                     ; E288
    CMP #$02                    ; E28A
    BCC LE297                   ; E28C
    LDA #$00                    ; E28E
    STA $60                     ; E290
    STA $61                     ; E292
    JMP LE459                   ; E294
LE297:
    LDA $60                     ; E297
    CLC                         ; E299
    ADC #$01                    ; E29A
    STA $60                     ; E29C
    LDA $61                     ; E29E
    ADC #$00                    ; E2A0
    STA $61                     ; E2A2
    JMP LE24A                   ; E2A4
DrawRoundIntroMessage:
; jumps through a table by player $0401, then by round $0601; draws metasprites $37/$38 and $4A at X $70 with DrawMetasprite
    LDA $0401                   ; E2A7
    SEC                         ; E2AA
    SBC #$01                    ; E2AB
    ASL A                       ; E2AD
    TAY                         ; E2AE
    LDA LE2BD,Y                 ; E2AF
    STA $06                     ; E2B2
    LDA LE2BD+1,Y               ; E2B4
    STA $07                     ; E2B7
    JSR JumpIndirect06          ; E2B9
    RTS                         ; E2BC
LE2BD:
    .addr LE2C1                 ; E2BD
    .addr LE38D                 ; E2BF
LE2C1:
    LDA $0601                   ; E2C1
    ASL A                       ; E2C4
    TAY                         ; E2C5
    LDA LE2D4,Y                 ; E2C6
    STA $06                     ; E2C9
    LDA LE2D4+1,Y               ; E2CB
    STA $07                     ; E2CE
    JSR JumpIndirect06          ; E2D0
    RTS                         ; E2D3
LE2D4:
    .addr LE2DE                 ; E2D4
    .addr LE301                 ; E2D6
    .addr LE324                 ; E2D8
    .addr LE347                 ; E2DA
    .addr LE36A                 ; E2DC
LE2DE:
    JSR ResetBank8000           ; E2DE
    LDA #$70                    ; E2E1
    STA $46                     ; E2E3
    STA $48                     ; E2E5
    LDA #$37                    ; E2E7
    STA $40                     ; E2E9
    JSR DrawMetasprite          ; E2EB
    LDA #$70                    ; E2EE
    STA $46                     ; E2F0
    LDA #$60                    ; E2F2
    STA $48                     ; E2F4
    LDA #$4A                    ; E2F6
    STA $40                     ; E2F8
    JSR DrawMetasprite          ; E2FA
    JSR MapRoundBank            ; E2FD
    RTS                         ; E300
LE301:
    JSR ResetBank8000           ; E301
    LDA #$70                    ; E304
    STA $46                     ; E306
    STA $48                     ; E308
    LDA #$37                    ; E30A
    STA $40                     ; E30C
    JSR DrawMetasprite          ; E30E
    LDA #$70                    ; E311
    STA $46                     ; E313
    LDA #$60                    ; E315
    STA $48                     ; E317
    LDA #$4B                    ; E319
    STA $40                     ; E31B
    JSR DrawMetasprite          ; E31D
    JSR MapRoundBank            ; E320
    RTS                         ; E323
LE324:
    JSR ResetBank8000           ; E324
    LDA #$70                    ; E327
    STA $46                     ; E329
    STA $48                     ; E32B
    LDA #$37                    ; E32D
    STA $40                     ; E32F
    JSR DrawMetasprite          ; E331
    LDA #$70                    ; E334
    STA $46                     ; E336
    LDA #$60                    ; E338
    STA $48                     ; E33A
    LDA #$4C                    ; E33C
    STA $40                     ; E33E
    JSR DrawMetasprite          ; E340
    JSR MapRoundBank            ; E343
    RTS                         ; E346
LE347:
    JSR ResetBank8000           ; E347
    LDA #$70                    ; E34A
    STA $46                     ; E34C
    STA $48                     ; E34E
    LDA #$37                    ; E350
    STA $40                     ; E352
    JSR DrawMetasprite          ; E354
    LDA #$70                    ; E357
    STA $46                     ; E359
    LDA #$60                    ; E35B
    STA $48                     ; E35D
    LDA #$4D                    ; E35F
    STA $40                     ; E361
    JSR DrawMetasprite          ; E363
    JSR MapRoundBank            ; E366
    RTS                         ; E369
LE36A:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$37,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9,$4E,$85,$40,$20,$EE,$FA,$20
    .byte $AB,$ED,$60
LE38D:
    LDA $0601                   ; E38D
    ASL A                       ; E390
    TAY                         ; E391
    LDA LE3A0,Y                 ; E392
    STA $06                     ; E395
    LDA LE3A0+1,Y               ; E397
    STA $07                     ; E39A
    JSR JumpIndirect06          ; E39C
    RTS                         ; E39F
LE3A0:
    .addr LE3AA                 ; E3A0
    .addr LE3CD                 ; E3A2
    .addr LE3F0                 ; E3A4
    .addr LE413                 ; E3A6
    .addr LE436                 ; E3A8
LE3AA:
    JSR ResetBank8000           ; E3AA
    LDA #$70                    ; E3AD
    STA $46                     ; E3AF
    STA $48                     ; E3B1
    LDA #$38                    ; E3B3
    STA $40                     ; E3B5
    JSR DrawMetasprite          ; E3B7
    LDA #$70                    ; E3BA
    STA $46                     ; E3BC
    LDA #$60                    ; E3BE
    STA $48                     ; E3C0
    LDA #$4A                    ; E3C2
    STA $40                     ; E3C4
    JSR DrawMetasprite          ; E3C6
    JSR MapRoundBank            ; E3C9
    RTS                         ; E3CC
LE3CD:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$38,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9,$4B,$85,$40,$20,$EE,$FA,$20
    .byte $AB,$ED,$60
LE3F0:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$38,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9,$4C,$85,$40,$20,$EE,$FA,$20
    .byte $AB,$ED,$60
LE413:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$38,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9,$4D,$85,$40,$20,$EE,$FA,$20
    .byte $AB,$ED,$60
LE436:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$38,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9,$4E,$85,$40,$20,$EE,$FA,$20
    .byte $AB,$ED,$60
LE459:
    LDA #$01                    ; E459
    STA $0631                   ; E45B
    RTS                         ; E45E
LE45F:
    RTS                         ; E45F
UpdatePlayer1GameOver:
; while $0632 is set: counts $0633/$0634 down drawing metasprite $39; at zero switches to player 2 ($0401 = 2, round 0), stops the sound and restarts Main
    LDA $0632                   ; E460
    BEQ LE45F                   ; E463
    LDA $0633                   ; E465
    ORA $0634                   ; E468
    BEQ LE492                   ; E46B
    LDA $0633                   ; E46D
    SEC                         ; E470
    SBC #$01                    ; E471
    STA $0633                   ; E473
    LDA $0634                   ; E476
    SBC #$00                    ; E479
    STA $0634                   ; E47B
    JSR ResetBank8000           ; E47E
    LDA #$70                    ; E481
    STA $46                     ; E483
    STA $48                     ; E485
    LDA #$39                    ; E487
    STA $40                     ; E489
    JSR DrawMetasprite          ; E48B
    JSR MapRoundBank            ; E48E
    RTS                         ; E491
LE492:
    LDA #$02                    ; E492
    STA $0401                   ; E494
    LDA #$00                    ; E497
    STA $0661                   ; E499
    STA $80                     ; E49C
    STA $0601                   ; E49E
    STA $0655                   ; E4A1
    STA $52                     ; E4A4
    LDA $50                     ; E4A6
    STA PPUSCROLL               ; E4A8
    LDA $52                     ; E4AB
    STA PPUSCROLL               ; E4AD
    LDA #$00                    ; E4B0
    STA $45                     ; E4B2
    JSR HideUnusedSprites       ; E4B4
    LDA #$FE                    ; E4B7
    STA $0ECD                   ; E4B9
    JSR UpdateSound             ; E4BC
    LDA #$00                    ; E4BF
    STA $33                     ; E4C1
    LDX #$FF                    ; E4C3
    TXS                         ; E4C5
    LDA #$08                    ; E4C6
    STA $0510                   ; E4C8
    STA PPUCTRL                 ; E4CB
    JSR ClearPaletteToBlack     ; E4CE
    JMP Main                    ; E4D1
LE4D4:
    RTS                         ; E4D4
ReadDemoInput:
; only when $0636 = 1: any real input ends it, else feeds $21/$23 from the input table at $E52C (code never seen running)
    LDA $0636                   ; E4D5
    CMP #$01                    ; E4D8
    BNE LE4D4                   ; E4DA
    LDA #$00                    ; E4DC
    STA $0637                   ; E4DE
    LDA $21                     ; E4E1
    CMP #$00                    ; E4E3
    BEQ LE4EA                   ; E4E5
    JMP LE4D4                   ; E4E7
LE4EA:
    LDA $23                     ; E4EA
    CMP #$00                    ; E4EC
    BEQ LE4F3                   ; E4EE
    JMP LE4D4                   ; E4F0
LE4F3:
    LDA #$01                    ; E4F3
    STA $0637                   ; E4F5
    LDA $0639                   ; E4F8
    BNE LE50B                   ; E4FB
    LDY $0638                   ; E4FD
    INY                         ; E500
    INY                         ; E501
    STY $0638                   ; E502
    LDA LE52D,Y                 ; E505
    STA $0639                   ; E508
LE50B:
    LDA $0639                   ; E50B
    SEC                         ; E50E
    SBC #$01                    ; E50F
    STA $0639                   ; E511
    LDY $0638                   ; E514
    LDA LE52C,Y                 ; E517
    CMP #$01                    ; E51A
    BEQ LE526                   ; E51C
    CMP #$80                    ; E51E
    BEQ LE529                   ; E520
    CMP #$40                    ; E522
    BEQ LE529                   ; E524
LE526:
    STA $21                     ; E526
    RTS                         ; E528
LE529:
    STA $23                     ; E529
    RTS                         ; E52B
LE52C:
    .byte $01
LE52D:
    .byte $00,$00,$B0,$02,$10,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$00,$10,$01
    .byte $10,$00,$64,$01,$0A,$40,$01,$00,$50,$02,$18,$80,$01,$00,$08,$80
    .byte $01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80
    .byte $01,$00,$08,$01,$0C,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$00,$30,$02
    .byte $0C,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$01,$10,$00,$10,$02,$10,$80,$01,$00,$08,$80,$01,$00,$08,$80
    .byte $01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$01,$18,$00,$20,$80
    .byte $01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$02
    .byte $06,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00
    .byte $08,$02,$10,$80,$01,$00,$08,$80,$01,$00,$08,$80,$01,$00,$08,$80
    .byte $01,$00,$08,$01,$08,$00,$F0,$00,$F0,$00,$F0,$00,$F0,$00,$F0
LoadPlayerScoreDigits:
; player number and lives tiles into $0701/$0721; score of player $0401 ($0404/$0405 or $0406/$0407) to digits $063F-$0643 with NumberToDigits
    LDA $0401                   ; E62C
    CLC                         ; E62F
    ADC #$F2                    ; E630
    STA $0701                   ; E632
    LDY $0401                   ; E635
    LDA $0401,Y                 ; E638
    CLC                         ; E63B
    ADC #$F2                    ; E63C
    STA $0721                   ; E63E
    LDA $0401                   ; E641
    CMP #$02                    ; E644
    BEQ LE65B                   ; E646
    LDA $0404                   ; E648
    STA $60                     ; E64B
    LDA $0405                   ; E64D
    STA $61                     ; E650
    LDA #$00                    ; E652
    STA $62                     ; E654
    STA $63                     ; E656
    JMP LE66B                   ; E658
LE65B:
    LDA $0406                   ; E65B
    STA $60                     ; E65E
    LDA $0407                   ; E660
    STA $61                     ; E663
    LDA #$00                    ; E665
    STA $62                     ; E667
    STA $63                     ; E669
LE66B:
    JSR NumberToDigits          ; E66B
    LDA $6F                     ; E66E
    STA $0643                   ; E670
    LDA $6E                     ; E673
    STA $0642                   ; E675
    LDA $6D                     ; E678
    STA $0641                   ; E67A
    LDA $6C                     ; E67D
    STA $0640                   ; E67F
    LDA $6B                     ; E682
    STA $063F                   ; E684
    RTS                         ; E687
AddThousandPoints:
; current player's score $0404/$0405 or $0406/$0407 + 1000, then AddThousandDigit
    LDA $0401                   ; E688
    CMP #$01                    ; E68B
    BEQ LE692                   ; E68D
    JMP LE6A7                   ; E68F
LE692:
    LDA $0404                   ; E692
    CLC                         ; E695
    ADC #$E8                    ; E696
    STA $0404                   ; E698
    LDA $0405                   ; E69B
    ADC #$03                    ; E69E
    STA $0405                   ; E6A0
    JSR AddThousandDigit        ; E6A3
    RTS                         ; E6A6
LE6A7:
    LDA $0406                   ; E6A7
    CLC                         ; E6AA
    ADC #$E8                    ; E6AB
    STA $0406                   ; E6AD
    LDA $0407                   ; E6B0
    ADC #$03                    ; E6B3
    STA $0407                   ; E6B5
    JSR AddThousandDigit        ; E6B8
    RTS                         ; E6BB
AddThousandDigit:
; score digit $0642 + 1, carrying into $0643
    LDA $0642                   ; E6BC
    CLC                         ; E6BF
    ADC #$01                    ; E6C0
    CMP #$0A                    ; E6C2
    BEQ LE6CA                   ; E6C4
    STA $0642                   ; E6C6
    RTS                         ; E6C9
LE6CA:
    LDA #$00                    ; E6CA
    STA $0642                   ; E6CC
    LDA $0643                   ; E6CF
    CLC                         ; E6D2
    ADC #$01                    ; E6D3
    STA $0643                   ; E6D5
    STA $0643                   ; E6D8
    RTS                         ; E6DB
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
Main:
    LDA #$00                    ; E700
    STA $34                     ; E702
    SEI                         ; E704
    LDA #$00                    ; E705
    STA PPUCTRL                 ; E707
    LDA #$00                    ; E70A
    STA $45                     ; E70C
    JSR HideUnusedSprites       ; E70E
    LDA #$02                    ; E711
    STA OAMDMA                  ; E713
    LDA #$00                    ; E716
    STA PPUMASK                 ; E718
    JSR LoadRoundPointers       ; E71B
    JSR InitRoundScreen         ; E71E
    JSR SetScrollFromPosition   ; E721
    JSR UploadPaletteNow        ; E724
    LDA #$2C                    ; E727
    STA PPUADDR                 ; E729
    LDA #$00                    ; E72C
    STA PPUADDR                 ; E72E
    LDY #$08                    ; E731
    JSR ClearVram               ; E733
    LDA #$2F                    ; E736
    STA PPUADDR                 ; E738
    LDA #$C0                    ; E73B
    STA PPUADDR                 ; E73D
    LDY #$04                    ; E740
    JSR ClearVram               ; E742
    LDA #$88                    ; E745
    STA $0510                   ; E747
    STA PPUCTRL                 ; E74A
    LDA #$01                    ; E74D
    STA $33                     ; E74F
    JSR WaitFrame               ; E751
    LDA #$01                    ; E754
    STA $33                     ; E756
    JSR WaitFrame               ; E758
    LDA #$01                    ; E75B
    STA $33                     ; E75D
    JSR WaitFrame               ; E75F
    LDA #$01                    ; E762
    STA $33                     ; E764
    JSR WaitFrame               ; E766
    LDA #$1E                    ; E769
    STA PPUMASK                 ; E76B
    LDA #$01                    ; E76E
    STA $34                     ; E770
    CLI                         ; E772
    LDA #$00                    ; E773
    STA $81                     ; E775
    JSR PlayRoundMusic          ; E777
LE77A:
    JSR RunRoundIntro           ; E77A
    LDA #$01                    ; E77D
    STA $33                     ; E77F
    JSR WaitFrame               ; E781
    LDA #$01                    ; E784
    STA $33                     ; E786
    JSR ReadPads                ; E788
    JSR ReadDemoInput           ; E78B
    LDA $82                     ; E78E
    BEQ LE795                   ; E790
    JMP LE7F6                   ; E792
LE795:
    LDX $0401                   ; E795
    DEX                         ; E798
    LDA $21,X                   ; E799
    AND #$01                    ; E79B
    BEQ LE7A2                   ; E79D
    JSR MovePlayerRight         ; E79F
LE7A2:
    LDX $0401                   ; E7A2
    DEX                         ; E7A5
    LDA $21,X                   ; E7A6
    AND #$02                    ; E7A8
    BEQ LE7AF                   ; E7AA
    JSR MovePlayerLeft          ; E7AC
LE7AF:
    LDX $0401                   ; E7AF
    DEX                         ; E7B2
    LDA $21,X                   ; E7B3
    AND #$08                    ; E7B5
    BEQ LE7BC                   ; E7B7
    JSR MovePlayerUp            ; E7B9
LE7BC:
    LDX $0401                   ; E7BC
    DEX                         ; E7BF
    LDA $21,X                   ; E7C0
    AND #$04                    ; E7C2
    BEQ LE7C9                   ; E7C4
    JSR MovePlayerDown          ; E7C6
LE7C9:
    JSR MapRoundBank            ; E7C9
    JSR UpdateMapScroll         ; E7CC
    LDX $0401                   ; E7CF
    DEX                         ; E7D2
    LDA $21,X                   ; E7D3
    AND #$20                    ; E7D5
    BEQ LE7DC                   ; E7D7
    JSR SelectButtonStub        ; E7D9
LE7DC:
    LDX $0401                   ; E7DC
    DEX                         ; E7DF
    LDA $23,X                   ; E7E0
    AND #$40                    ; E7E2
    BEQ LE7E9                   ; E7E4
    JSR DropBomb                ; E7E6
LE7E9:
    LDX $0401                   ; E7E9
    DEX                         ; E7EC
    LDA $23,X                   ; E7ED
    AND #$80                    ; E7EF
    BEQ LE7F6                   ; E7F1
    JSR FirePlayerShot          ; E7F3
LE7F6:
    LDX $0401                   ; E7F6
    DEX                         ; E7F9
    LDA $23,X                   ; E7FA
    AND #$10                    ; E7FC
    BEQ LE803                   ; E7FE
    JSR PauseGame               ; E800
LE803:
    LDA #$00                    ; E803
    STA $45                     ; E805
    STA $01C0                   ; E807
    JSR RotateOamOffset         ; E80A
    JSR UpdatePlayerAndStatus   ; E80D
    JSR RunAndDrawObjects       ; E810
    JSR HideUnusedSprites       ; E813
    JSR CullOffscreenObjects    ; E816
    JSR CheckCollisions         ; E819
    JSR UpdateEnemySpawns       ; E81C
    JSR UpdateScrollAndRoundEnd ; E81F
    JSR SetScrollFromPosition   ; E822
    LDA $81                     ; E825
    BNE LE82C                   ; E827
    JMP LE77A                   ; E829
LE82C:
    LDA #$00                    ; E82C
    STA $33                     ; E82E
    JSR ClearPaletteToBlack     ; E830
    JMP Main                    ; E833
LoadRoundPalette:
; MapRoundBank, palette data at ($98) -> LoadPaletteData
    JSR MapRoundBank            ; E836
    LDA $98                     ; E839
    STA $0A                     ; E83B
    LDA $99                     ; E83D
    STA $0B                     ; E83F
    JMP LoadPaletteData         ; E841
LoadRoundChrBanks:
; MapRoundBank, LoadChrBankList with the list at ($96)
    LDA $96                     ; E844
    STA $06                     ; E846
    LDA $97                     ; E848
    STA $07                     ; E84A
    JSR MapRoundBank            ; E84C
    JSR LoadChrBankList         ; E84F
    RTS                         ; E852
ReadMapSize:
; MapRoundBank; two bytes at ($90) -> $56/$57, $90/$91 += 2
    JSR MapRoundBank            ; E853
    LDY #$00                    ; E856
    LDA ($90),Y                 ; E858
    STA $56                     ; E85A
    INY                         ; E85C
    LDA ($90),Y                 ; E85D
    STA $57                     ; E85F
    LDA $90                     ; E861
    CLC                         ; E863
    ADC #$02                    ; E864
    STA $90                     ; E866
    LDA $91                     ; E868
    ADC #$00                    ; E86A
    STA $91                     ; E86C
    RTS                         ; E86E
DrawInitialMapScreen:
; copies the scroll position (CopyScrollToMapPosition), then builds and writes 15 metatile rows straight to the PPU ($0522 += $10 per row)
    JSR CopyScrollToMapPosition ; E86F
    LDA #$0F                    ; E872
    STA $052A                   ; E874
LE877:
    JSR SplitMapPosition        ; E877
    JSR GetRowVramAddresses     ; E87A
    JSR GetMapRowPointer        ; E87D
    JSR BuildMetatileRow        ; E880
    JSR FlushTileBuffer         ; E883
    JSR FlushAttributeBuffer    ; E886
    DEC $052A                   ; E889
    BEQ LE8A2                   ; E88C
    LDA $0522                   ; E88E
    CLC                         ; E891
    ADC #$10                    ; E892
    STA $0522                   ; E894
    LDA $0523                   ; E897
    ADC #$00                    ; E89A
    STA $0523                   ; E89C
    JMP LE877                   ; E89F
LE8A2:
    LDA $52                     ; E8A2
    AND #$F0                    ; E8A4
    STA $053A                   ; E8A6
    STA $053B                   ; E8A9
    RTS                         ; E8AC
GetMapRowPointer:
; screen $0527 times map width $56 plus $0521 selects the screen from ($90); ($0A) = row $0526 of that screen in the map data $92/$93
    LDA #$00                    ; E8AD
    STA $61                     ; E8AF
    STA $65                     ; E8B1
    LDA $0527                   ; E8B3
    STA $60                     ; E8B6
    LDA $56                     ; E8B8
    STA $64                     ; E8BA
    JSR Multiply8x8To68         ; E8BC
    LDA $68                     ; E8BF
    CLC                         ; E8C1
    ADC $0521                   ; E8C2
    TAY                         ; E8C5
    LDA $0526                   ; E8C6
    AND #$F0                    ; E8C9
    CLC                         ; E8CB
    ADC $92                     ; E8CC
    STA $0A                     ; E8CE
    LDA $93                     ; E8D0
    ADC ($90),Y                 ; E8D2
    STA $0B                     ; E8D4
    RTS                         ; E8D6
BuildMetatileRow:
; 16 metatiles from ($0A): 5-byte records from the table at $94/$95 -> tile buffer $0560-$059F, attributes merged into $05A0-$05A7
    LDX #$00                    ; E8D7
LE8D9:
    TXA                         ; E8D9
    TAY                         ; E8DA
    LDA ($0A),Y                 ; E8DB
    STA $0528                   ; E8DD
    LDA #$00                    ; E8E0
    STA $0D                     ; E8E2
    STA $0F                     ; E8E4
    LDA $0528                   ; E8E6
    STA $0C                     ; E8E9
    STA $0E                     ; E8EB
    ASL $0E                     ; E8ED
    ROL $0F                     ; E8EF
    ASL $0E                     ; E8F1
    ROL $0F                     ; E8F3
    LDA $0E                     ; E8F5
    CLC                         ; E8F7
    ADC $0C                     ; E8F8
    STA $0E                     ; E8FA
    LDA $0F                     ; E8FC
    ADC $0D                     ; E8FE
    STA $0F                     ; E900
    LDA $94                     ; E902
    CLC                         ; E904
    ADC $0E                     ; E905
    STA $0E                     ; E907
    LDA $95                     ; E909
    ADC $0F                     ; E90B
    STA $0F                     ; E90D
    LDY #$00                    ; E90F
    LDA ($0E),Y                 ; E911
    STA $0560,X                 ; E913
    INY                         ; E916
    LDA ($0E),Y                 ; E917
    STA $0570,X                 ; E919
    INY                         ; E91C
    LDA ($0E),Y                 ; E91D
    STA $0580,X                 ; E91F
    INY                         ; E922
    LDA ($0E),Y                 ; E923
    STA $0590,X                 ; E925
    INY                         ; E928
    LDA ($0E),Y                 ; E929
    STA $054B                   ; E92B
    TXA                         ; E92E
    LSR A                       ; E92F
    TAY                         ; E930
    LDA $054C                   ; E931
    CMP #$F0                    ; E934
    BEQ LE93B                   ; E936
    JMP LE96F                   ; E938
LE93B:
    TXA                         ; E93B
    AND #$01                    ; E93C
    BEQ LE943                   ; E93E
    JMP LE95F                   ; E940
LE943:
    LDA $054B                   ; E943
    AND #$03                    ; E946
    STA $054B                   ; E948
    LDA $05A0,Y                 ; E94B
    AND #$0C                    ; E94E
LE950:
    ORA $054B                   ; E950
    STA $05A0,Y                 ; E953
    INX                         ; E956
    CPX #$10                    ; E957
    BEQ LE95E                   ; E959
    JMP LE8D9                   ; E95B
LE95E:
    RTS                         ; E95E
LE95F:
    LDA $054B                   ; E95F
    AND #$0C                    ; E962
    STA $054B                   ; E964
    LDA $05A0,Y                 ; E967
    AND #$03                    ; E96A
    JMP LE950                   ; E96C
LE96F:
    TXA                         ; E96F
    AND #$01                    ; E970
    BEQ LE977                   ; E972
    JMP LE987                   ; E974
LE977:
    LDA $054B                   ; E977
    AND #$30                    ; E97A
    STA $054B                   ; E97C
    LDA $05A0,Y                 ; E97F
    AND #$C0                    ; E982
    JMP LE950                   ; E984
LE987:
    LDA $054B                   ; E987
    AND #$C0                    ; E98A
    STA $054B                   ; E98C
    LDA $05A0,Y                 ; E98F
    AND #$30                    ; E992
    JMP LE950                   ; E994
CopyScrollToMapPosition:
; scroll $50-$53 -> map position $0520-$0523
    LDA $50                     ; E997
    STA $0520                   ; E999
    LDA $51                     ; E99C
    STA $0521                   ; E99E
    LDA $52                     ; E9A1
    STA $0522                   ; E9A3
    LDA $53                     ; E9A6
    STA $0523                   ; E9A8
    RTS                         ; E9AB
LE9AC:
    RTS                         ; E9AC
UpdateMapScroll:
; while the scroll speed $0542/$0543 is set: StepScrollPosition, $0542 -= $0544, CheckNewMapRow
    LDA $0543                   ; E9AD
    AND #$7F                    ; E9B0
    ORA $0542                   ; E9B2
    BEQ LE9AC                   ; E9B5
    JSR StepScrollPosition      ; E9B7
    LDA $0542                   ; E9BA
    SEC                         ; E9BD
    SBC $0544                   ; E9BE
    STA $0542                   ; E9C1
    JSR CheckNewMapRow          ; E9C4
    RTS                         ; E9C7
CheckNewMapRow:
; BuildNewMapRow when the scroll row $053A differs from $053B
    LDA $053A                   ; E9C8
    CMP $053B                   ; E9CB
    BEQ LE9D3                   ; E9CE
    JSR BuildNewMapRow          ; E9D0
LE9D3:
    RTS                         ; E9D3
StepScrollPosition:
; $0543 bit 7 set: ScrollMapUp; clear: scroll Y $52/$53 += $0544 (code never seen running)
    LDA $0543                   ; E9D4
    BMI LE9DD                   ; E9D7
    JSR ScrollMapDown           ; E9D9
    RTS                         ; E9DC
LE9DD:
    JSR ScrollMapUp             ; E9DD
    RTS                         ; E9E0
ScrollMapDown:
; scroll Y $52/$53 += $0544; row $053A = $52 & $F0
    LDA $52                     ; E9E1
    CLC                         ; E9E3
    ADC $0544                   ; E9E4
    STA $52                     ; E9E7
    LDA $53                     ; E9E9
    ADC #$00                    ; E9EB
    STA $53                     ; E9ED
    LDA $52                     ; E9EF
    AND #$F0                    ; E9F1
    STA $053A                   ; E9F3
    RTS                         ; E9F6
ScrollMapUp:
; scroll Y $52/$53 -= $0544; row $053A = $52 & $F0
    LDA $52                     ; E9F7
    SEC                         ; E9F9
    SBC $0544                   ; E9FA
    STA $52                     ; E9FD
    LDA $53                     ; E9FF
    SBC #$00                    ; EA01
    STA $53                     ; EA03
    LDA $52                     ; EA05
    AND #$F0                    ; EA07
    STA $053A                   ; EA09
    RTS                         ; EA0C
BuildNewMapRow:
; $053B = $053A; the row at the scroll position (scrolling up) or $F0 below it; builds it and sets $0545 for the NMI (NmiFlushVram)
    LDA $053A                   ; EA0D
    STA $053B                   ; EA10
    LDA $0543                   ; EA13
    BPL LEA1C                   ; EA16
    JSR BuildMapRowAtScroll     ; EA18
    RTS                         ; EA1B
LEA1C:
    JSR BuildMapRowBelow        ; EA1C
    RTS                         ; EA1F
BuildMapRowBelow:
; map position = scroll Y $52/$53 + $F0, then builds that row
    LDA $52                     ; EA20
    CLC                         ; EA22
    ADC #$F0                    ; EA23
    STA $0522                   ; EA25
    LDA $53                     ; EA28
    ADC #$00                    ; EA2A
    STA $0523                   ; EA2C
    JMP LEA3C                   ; EA2F
BuildMapRowAtScroll:
; map position = scroll Y $52/$53, then builds that row
    LDA $52                     ; EA32
    STA $0522                   ; EA34
    LDA $53                     ; EA37
    STA $0523                   ; EA39
LEA3C:
    LDA $50                     ; EA3C
    STA $0520                   ; EA3E
    LDA $51                     ; EA41
    STA $0521                   ; EA43
    LDA $1000                   ; EA46
    JSR SplitMapPosition        ; EA49
    JSR GetRowVramAddresses     ; EA4C
    JSR GetMapRowPointer        ; EA4F
    JSR BuildMetatileRow        ; EA52
    LDA #$01                    ; EA55
    STA $0545                   ; EA57
    RTS                         ; EA5A
FlushTileBuffer:
    LDA $0548                   ; EA5B
    STA PPUADDR                 ; EA5E
    LDA $0547                   ; EA61
    STA PPUADDR                 ; EA64
    LDA $0560                   ; EA67
    STA PPUDATA                 ; EA6A
    LDA $0570                   ; EA6D
    STA PPUDATA                 ; EA70
    LDA $0561                   ; EA73
    STA PPUDATA                 ; EA76
    LDA $0571                   ; EA79
    STA PPUDATA                 ; EA7C
    LDA $0562                   ; EA7F
    STA PPUDATA                 ; EA82
    LDA $0572                   ; EA85
    STA PPUDATA                 ; EA88
    LDA $0563                   ; EA8B
    STA PPUDATA                 ; EA8E
    LDA $0573                   ; EA91
    STA PPUDATA                 ; EA94
    LDA $0564                   ; EA97
    STA PPUDATA                 ; EA9A
    LDA $0574                   ; EA9D
    STA PPUDATA                 ; EAA0
    LDA $0565                   ; EAA3
    STA PPUDATA                 ; EAA6
    LDA $0575                   ; EAA9
    STA PPUDATA                 ; EAAC
    LDA $0566                   ; EAAF
    STA PPUDATA                 ; EAB2
    LDA $0576                   ; EAB5
    STA PPUDATA                 ; EAB8
    LDA $0567                   ; EABB
    STA PPUDATA                 ; EABE
    LDA $0577                   ; EAC1
    STA PPUDATA                 ; EAC4
    LDA $0568                   ; EAC7
    STA PPUDATA                 ; EACA
    LDA $0578                   ; EACD
    STA PPUDATA                 ; EAD0
    LDA $0569                   ; EAD3
    STA PPUDATA                 ; EAD6
    LDA $0579                   ; EAD9
    STA PPUDATA                 ; EADC
    LDA $056A                   ; EADF
    STA PPUDATA                 ; EAE2
    LDA $057A                   ; EAE5
    STA PPUDATA                 ; EAE8
    LDA $056B                   ; EAEB
    STA PPUDATA                 ; EAEE
    LDA $057B                   ; EAF1
    STA PPUDATA                 ; EAF4
    LDA $056C                   ; EAF7
    STA PPUDATA                 ; EAFA
    LDA $057C                   ; EAFD
    STA PPUDATA                 ; EB00
    LDA $056D                   ; EB03
    STA PPUDATA                 ; EB06
    LDA $057D                   ; EB09
    STA PPUDATA                 ; EB0C
    LDA $056E                   ; EB0F
    STA PPUDATA                 ; EB12
    LDA $057E                   ; EB15
    STA PPUDATA                 ; EB18
    LDA $056F                   ; EB1B
    STA PPUDATA                 ; EB1E
    LDA $057F                   ; EB21
    STA PPUDATA                 ; EB24
    LDA $0580                   ; EB27
    STA PPUDATA                 ; EB2A
    LDA $0590                   ; EB2D
    STA PPUDATA                 ; EB30
    LDA $0581                   ; EB33
    STA PPUDATA                 ; EB36
    LDA $0591                   ; EB39
    STA PPUDATA                 ; EB3C
    LDA $0582                   ; EB3F
    STA PPUDATA                 ; EB42
    LDA $0592                   ; EB45
    STA PPUDATA                 ; EB48
    LDA $0583                   ; EB4B
    STA PPUDATA                 ; EB4E
    LDA $0593                   ; EB51
    STA PPUDATA                 ; EB54
    LDA $0584                   ; EB57
    STA PPUDATA                 ; EB5A
    LDA $0594                   ; EB5D
    STA PPUDATA                 ; EB60
    LDA $0585                   ; EB63
    STA PPUDATA                 ; EB66
    LDA $0595                   ; EB69
    STA PPUDATA                 ; EB6C
    LDA $0586                   ; EB6F
    STA PPUDATA                 ; EB72
    LDA $0596                   ; EB75
    STA PPUDATA                 ; EB78
    LDA $0587                   ; EB7B
    STA PPUDATA                 ; EB7E
    LDA $0597                   ; EB81
    STA PPUDATA                 ; EB84
    LDA $0588                   ; EB87
    STA PPUDATA                 ; EB8A
    LDA $0598                   ; EB8D
    STA PPUDATA                 ; EB90
    LDA $0589                   ; EB93
    STA PPUDATA                 ; EB96
    LDA $0599                   ; EB99
    STA PPUDATA                 ; EB9C
    LDA $058A                   ; EB9F
    STA PPUDATA                 ; EBA2
    LDA $059A                   ; EBA5
    STA PPUDATA                 ; EBA8
    LDA $058B                   ; EBAB
    STA PPUDATA                 ; EBAE
    LDA $059B                   ; EBB1
    STA PPUDATA                 ; EBB4
    LDA $058C                   ; EBB7
    STA PPUDATA                 ; EBBA
    LDA $059C                   ; EBBD
    STA PPUDATA                 ; EBC0
    LDA $058D                   ; EBC3
    STA PPUDATA                 ; EBC6
    LDA $059D                   ; EBC9
    STA PPUDATA                 ; EBCC
    LDA $058E                   ; EBCF
    STA PPUDATA                 ; EBD2
    LDA $059E                   ; EBD5
    STA PPUDATA                 ; EBD8
    LDA $058F                   ; EBDB
    STA PPUDATA                 ; EBDE
    LDA $059F                   ; EBE1
    STA PPUDATA                 ; EBE4
    RTS                         ; EBE7
FlushAttributeBuffer:
    LDX $054A                   ; EBE8
    STX PPUADDR                 ; EBEB
    LDY $0549                   ; EBEE
    STY PPUADDR                 ; EBF1
    LDA PPUDATA                 ; EBF4
    LDA PPUDATA                 ; EBF7
    AND $054C                   ; EBFA
    ORA $05A0                   ; EBFD
    STX PPUADDR                 ; EC00
    STY PPUADDR                 ; EC03
    STA PPUDATA                 ; EC06
    INY                         ; EC09
    STX PPUADDR                 ; EC0A
    STY PPUADDR                 ; EC0D
    LDA PPUDATA                 ; EC10
    LDA PPUDATA                 ; EC13
    AND $054C                   ; EC16
    ORA $05A1                   ; EC19
    STX PPUADDR                 ; EC1C
    STY PPUADDR                 ; EC1F
    STA PPUDATA                 ; EC22
    INY                         ; EC25
    STX PPUADDR                 ; EC26
    STY PPUADDR                 ; EC29
    LDA PPUDATA                 ; EC2C
    LDA PPUDATA                 ; EC2F
    AND $054C                   ; EC32
    ORA $05A2                   ; EC35
    STX PPUADDR                 ; EC38
    STY PPUADDR                 ; EC3B
    STA PPUDATA                 ; EC3E
    INY                         ; EC41
    STX PPUADDR                 ; EC42
    STY PPUADDR                 ; EC45
    LDA PPUDATA                 ; EC48
    LDA PPUDATA                 ; EC4B
    AND $054C                   ; EC4E
    ORA $05A3                   ; EC51
    STX PPUADDR                 ; EC54
    STY PPUADDR                 ; EC57
    STA PPUDATA                 ; EC5A
    INY                         ; EC5D
    STX PPUADDR                 ; EC5E
    STY PPUADDR                 ; EC61
    LDA PPUDATA                 ; EC64
    LDA PPUDATA                 ; EC67
    AND $054C                   ; EC6A
    ORA $05A4                   ; EC6D
    STX PPUADDR                 ; EC70
    STY PPUADDR                 ; EC73
    STA PPUDATA                 ; EC76
    INY                         ; EC79
    STX PPUADDR                 ; EC7A
    STY PPUADDR                 ; EC7D
    LDA PPUDATA                 ; EC80
    LDA PPUDATA                 ; EC83
    AND $054C                   ; EC86
    ORA $05A5                   ; EC89
    STX PPUADDR                 ; EC8C
    STY PPUADDR                 ; EC8F
    STA PPUDATA                 ; EC92
    INY                         ; EC95
    STX PPUADDR                 ; EC96
    STY PPUADDR                 ; EC99
    LDA PPUDATA                 ; EC9C
    LDA PPUDATA                 ; EC9F
    AND $054C                   ; ECA2
    ORA $05A6                   ; ECA5
    STX PPUADDR                 ; ECA8
    STY PPUADDR                 ; ECAB
    STA PPUDATA                 ; ECAE
    INY                         ; ECB1
    STX PPUADDR                 ; ECB2
    STY PPUADDR                 ; ECB5
    LDA PPUDATA                 ; ECB8
    LDA PPUDATA                 ; ECBB
    AND $054C                   ; ECBE
    ORA $05A7                   ; ECC1
    STX PPUADDR                 ; ECC4
    STY PPUADDR                 ; ECC7
    STA PPUDATA                 ; ECCA
    RTS                         ; ECCD
LECCE:
    RTS                         ; ECCE
NmiFlushVram:
    LDA $0545                   ; ECCF
    BEQ LECCE                   ; ECD2
    LDA #$00                    ; ECD4
    STA $0545                   ; ECD6
    JSR FlushTileBuffer         ; ECD9
    JSR FlushAttributeBuffer    ; ECDC
    RTS                         ; ECDF
GetRowVramAddresses:
; GetRowTileAddress and GetRowAttributeAddress
    JSR GetRowTileAddress       ; ECE0
    JSR GetRowAttributeAddress  ; ECE3
    RTS                         ; ECE6
LECE7:
    .byte $00
LECE8:
    .byte $20,$40,$20,$80,$20,$C0,$20,$00,$21,$40,$21,$80,$21,$C0,$21,$00
    .byte $22,$40,$22,$80,$22,$C0,$22,$00,$23,$40,$23,$80,$23
GetRowTileAddress:
; PPU address of map row $0526 from the word table at $ECE7 -> $0547/$0548
    LDA $0526                   ; ED05
    LSR A                       ; ED08
    LSR A                       ; ED09
    LSR A                       ; ED0A
    LSR A                       ; ED0B
    ASL A                       ; ED0C
    TAX                         ; ED0D
    LDA LECE7,X                 ; ED0E
    STA $0547                   ; ED11
    LDA LECE8,X                 ; ED14
    STA $0548                   ; ED17
    RTS                         ; ED1A
GetRowAttributeAddress:
; $23C0 + (row $0526 / 32) * 8 -> $0549/$054A
    LDA $0526                   ; ED1B
    LSR A                       ; ED1E
    LSR A                       ; ED1F
    LSR A                       ; ED20
    LSR A                       ; ED21
    LSR A                       ; ED22
    ASL A                       ; ED23
    ASL A                       ; ED24
    ASL A                       ; ED25
    CLC                         ; ED26
    ADC #$C0                    ; ED27
    STA $0549                   ; ED29
    LDA #$23                    ; ED2C
    STA $054A                   ; ED2E
    RTS                         ; ED31
SetScrollFromPosition:
; SetNametableXBit and SetScrollY
    JSR SetNametableXBit        ; ED32
    JSR SetScrollY              ; ED35
    RTS                         ; ED38
SplitMapPosition:
; map Y $0522/$0523 / $F0: remainder -> row $0526, quotient -> screen $0527; attribute mask $054C by row bit 4
    LDA $0522                   ; ED39
    STA $60                     ; ED3C
    LDA $0523                   ; ED3E
    STA $61                     ; ED41
    LDA #$F0                    ; ED43
    STA $64                     ; ED45
    LDA #$00                    ; ED47
    STA $65                     ; ED49
    JSR Divide32by16            ; ED4B
    LDA $68                     ; ED4E
    STA $0526                   ; ED50
    LDA $60                     ; ED53
    STA $0527                   ; ED55
    LDA $0526                   ; ED58
    AND #$10                    ; ED5B
    BEQ LED65                   ; ED5D
    LDA #$0F                    ; ED5F
    STA $054C                   ; ED61
    RTS                         ; ED64
LED65:
    LDA #$F0                    ; ED65
    STA $054C                   ; ED67
    RTS                         ; ED6A
SetScrollY:
; scroll Y $52/$53 mod $F0 -> $0512; row $053A = $52 & $F0
    LDA $52                     ; ED6B
    STA $60                     ; ED6D
    LDA $53                     ; ED6F
    STA $61                     ; ED71
    LDA #$F0                    ; ED73
    STA $64                     ; ED75
    LDA #$00                    ; ED77
    STA $65                     ; ED79
    JSR Divide32by16            ; ED7B
    LDA $68                     ; ED7E
    STA $0512                   ; ED80
    LDA $52                     ; ED83
    AND #$F0                    ; ED85
    STA $053A                   ; ED87
    RTS                         ; ED8A
LED8B:
    LDA $0510                   ; ED8B
    AND #$FE                    ; ED8E
    STA $0510                   ; ED90
    RTS                         ; ED93
SetNametableXBit:
; bit 0 of $51 -> bit 0 of the PPUCTRL copy $0510
    LDA $51                     ; ED94
    AND #$01                    ; ED96
    BEQ LED8B                   ; ED98
    LDA $0510                   ; ED9A
    ORA #$01                    ; ED9D
    STA $0510                   ; ED9F
    RTS                         ; EDA2
MapBank0At8000Direct:
; $32 = 0 and bank 0 straight to $4107 (same as MapBank0At8000)
    LDA #$00                    ; EDA3
    STA $32                     ; EDA5
    STA VT_PRG_8000             ; EDA7
    RTS                         ; EDAA
MapRoundBank:
; bank $83 (set by LoadRoundPointers from the table at $8F55) -> $32 and $4107
    LDA $83                     ; EDAB
    STA $32                     ; EDAD
    STA VT_PRG_8000             ; EDAF
    RTS                         ; EDB2
    .byte $A9,$FE,$8D,$CD,$0E,$A9,$01,$8D,$45,$06,$60
PlayRoundMusic:
; sound request $0ECD = round $0601 + 2
    LDA $0601                   ; EDBE
    CLC                         ; EDC1
    ADC #$02                    ; EDC2
    STA $0ECD                   ; EDC4
    RTS                         ; EDC7
    .byte $A9,$00,$8D,$45,$06,$60
ClearVram:
    LDA #$00                    ; EDCE
    STA PPUDATA                 ; EDD0
    STA PPUDATA                 ; EDD3
    STA PPUDATA                 ; EDD6
    STA PPUDATA                 ; EDD9
    STA PPUDATA                 ; EDDC
    STA PPUDATA                 ; EDDF
    STA PPUDATA                 ; EDE2
    STA PPUDATA                 ; EDE5
    STA PPUDATA                 ; EDE8
    STA PPUDATA                 ; EDEB
    STA PPUDATA                 ; EDEE
    STA PPUDATA                 ; EDF1
    STA PPUDATA                 ; EDF4
    STA PPUDATA                 ; EDF7
    STA PPUDATA                 ; EDFA
    STA PPUDATA                 ; EDFD
    DEY                         ; EE00
    BNE ClearVram               ; EE01
    RTS                         ; EE03
RESET:
    CLD                         ; EE04
    SEI                         ; EE05
    LDX #$FF                    ; EE06
    TXS                         ; EE08
    LDA #$00                    ; EE09
    STA PPUCTRL                 ; EE0B
    STA PPUMASK                 ; EE0E
    LDX #$02                    ; EE11
LEE13:
    LDA PPUSTATUS               ; EE13
    BPL LEE13                   ; EE16
LEE18:
    LDA PPUSTATUS               ; EE18
    BMI LEE18                   ; EE1B
    DEX                         ; EE1D
    BNE LEE13                   ; EE1E
    LDA #$C0                    ; EE20
    STA JOY2                    ; EE22
    LDA PPUSTATUS               ; EE25
    LDA #$00                    ; EE28
    STA PPUSCROLL               ; EE2A
    STA PPUSCROLL               ; EE2D
    LDX #$00                    ; EE30
    LDA #$00                    ; EE32
LEE34:
    STA $00,X                   ; EE34
    STA $0200,X                 ; EE36
    STA $0300,X                 ; EE39
    STA $0400,X                 ; EE3C
    STA $0500,X                 ; EE3F
    STA $0600,X                 ; EE42
    STA $0700,X                 ; EE45
    STA $6000,X                 ; EE48
    STA $6100,X                 ; EE4B
    STA $6200,X                 ; EE4E
    STA $6300,X                 ; EE51
    STA $6400,X                 ; EE54
    STA $6500,X                 ; EE57
    STA $6600,X                 ; EE5A
    STA $6700,X                 ; EE5D
    STA $6800,X                 ; EE60
    STA $6900,X                 ; EE63
    STA $6A00,X                 ; EE66
    STA $6B00,X                 ; EE69
    STA $6C00,X                 ; EE6C
    STA $6D00,X                 ; EE6F
    STA $6E00,X                 ; EE72
    STA $6F00,X                 ; EE75
    STA $7000,X                 ; EE78
    STA $7100,X                 ; EE7B
    STA $7200,X                 ; EE7E
    STA $7300,X                 ; EE81
    STA $7400,X                 ; EE84
    STA $7500,X                 ; EE87
    STA $7600,X                 ; EE8A
    STA $7700,X                 ; EE8D
    STA $7800,X                 ; EE90
    STA $7900,X                 ; EE93
    STA $7A00,X                 ; EE96
    STA $7B00,X                 ; EE99
    STA $7C00,X                 ; EE9C
    STA $7D00,X                 ; EE9F
    STA $7E00,X                 ; EEA2
    INX                         ; EEA5
    CPX #$00                    ; EEA6
    BNE LEE34                   ; EEA8
    LDA $01FD                   ; EEAA
    STA $2C                     ; EEAD
    LDA $01FE                   ; EEAF
    STA $2D                     ; EEB2
    LDA $01FF                   ; EEB4
    STA $2E                     ; EEB7
    LDA #$5E                    ; EEB9
    STA VT_GFXCTRL1             ; EEBB
RunTitleAndSelect:
; RunScene 0 (title), then RunSelectThenMain; jumped to from bank $041
    LDA #$00                    ; EEBE
    STA $30                     ; EEC0
    JSR RunScene                ; EEC2
RunSelectThenMain:
; RunScene 1 (SELECT menu), PPUCTRL $88, $33 = 0, jumps to Main
    LDA #$01                    ; EEC5
    STA $30                     ; EEC7
    JSR RunScene                ; EEC9
    LDA #$88                    ; EECC
    STA $0510                   ; EECE
    STA PPUCTRL                 ; EED1
    LDA #$00                    ; EED4
    STA $33                     ; EED6
    JMP Main                    ; EED8
NMI:
    PHP                         ; EEDB
    PHA                         ; EEDC
    TXA                         ; EEDD
    PHA                         ; EEDE
    TYA                         ; EEDF
    PHA                         ; EEE0
    LDA PPUSTATUS               ; EEE1
    LDA $0510                   ; EEE4
    AND #$7F                    ; EEE7
    STA PPUCTRL                 ; EEE9
    LDA $33                     ; EEEC
    BEQ LEEFF                   ; EEEE
    JSR UploadPaletteDma        ; EEF0
    JSR NmiFlushVram            ; EEF3
    LDA #$02                    ; EEF6
    STA OAMDMA                  ; EEF8
    LDA #$00                    ; EEFB
    STA $33                     ; EEFD
LEEFF:
    LDX $34                     ; EEFF
    LDA #$D8                    ; EF01
    STA VT_TIMER_PRELOAD        ; EF03
    STX VT_TIMER_RELOAD         ; EF06
    LDA #$00                    ; EF09
    STA VT_TIMER_IRQOFF,X       ; EF0B
    LDA $0510                   ; EF0E
    ORA #$80                    ; EF11
    STA PPUCTRL                 ; EF13
    LDA $50                     ; EF16
    STA PPUSCROLL               ; EF18
    LDA $0512                   ; EF1B
    STA PPUSCROLL               ; EF1E
    JSR UpdateSound             ; EF21
    PLA                         ; EF24
    TAY                         ; EF25
    PLA                         ; EF26
    TAX                         ; EF27
    PLA                         ; EF28
    PLP                         ; EF29
    RTI                         ; EF2A
IRQ:
    PHP                         ; EF2B
    PHA                         ; EF2C
    TXA                         ; EF2D
    PHA                         ; EF2E
    TYA                         ; EF2F
    PHA                         ; EF30
    LDY #$0A                    ; EF31
LEF33:
    DEY                         ; EF33
    BNE LEF33                   ; EF34
    LDA #$00                    ; EF36
    STA VT_TIMER_IRQOFF         ; EF38
    LDA #$00                    ; EF3B
    STA VT_TIMER_PRELOAD        ; EF3D
    LDA $0510                   ; EF40
    ORA #$01                    ; EF43
    STA PPUCTRL                 ; EF45
    LDA #$2C                    ; EF48
    STA PPUADDR                 ; EF4A
    LDA #$00                    ; EF4D
    STA PPUADDR                 ; EF4F
    STA PPUSCROLL               ; EF52
    STA PPUSCROLL               ; EF55
    PLA                         ; EF58
    TAY                         ; EF59
    PLA                         ; EF5A
    TAX                         ; EF5B
    PLA                         ; EF5C
    PLP                         ; EF5D
    RTI                         ; EF5E
UpdateSound:
    LDA $32                     ; EF5F
    PHA                         ; EF61
    JSR MapSoundBank            ; EF62
    JSR $8CB5                   ; EF65
    PLA                         ; EF68
    STA $32                     ; EF69
    JSR SetBank8000             ; EF6B
    RTS                         ; EF6E
MapSoundBank:
    LDA #$14                    ; EF6F
    STA $32                     ; EF71
    JSR SetBank8000             ; EF73
    RTS                         ; EF76
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
SpawnForwardShots:
; while fewer than 3 forward shots ($0657): count + 1 and SpawnForwardShot; $0657 = 4 jumps to an endless loop at $F013
    LDY $0657                   ; F000
    CPY #$04                    ; F003
    BEQ LF013                   ; F005
    CPY #$03                    ; F007
    BCS LF012                   ; F009
    INY                         ; F00B
    STY $0657                   ; F00C
    JSR SpawnForwardShot        ; F00F
LF012:
    RTS                         ; F012
LF013:
    JMP LF013                   ; F013
SpawnDoubleShots:
; shot power $0661 = 1: while the shot count $0657 is below 6: count + 2 and SpawnDoubleShot
    LDY $0657                   ; F016
    CPY #$06                    ; F019
    BCS LF025                   ; F01B
    INY                         ; F01D
    INY                         ; F01E
    STY $0657                   ; F01F
    JSR SpawnDoubleShot         ; F022
LF025:
    RTS                         ; F025
SpawnTripleShots:
; shot power 2: SpawnForwardShot while $0657 < 3, SpawnLeftShot while $0658 < 3, SpawnRightShot while $0659 < 3 (each count + 1)
    LDY $0657                   ; F026
    CPY #$03                    ; F029
    BCS LF034                   ; F02B
    INY                         ; F02D
    STY $0657                   ; F02E
    JSR SpawnForwardShot        ; F031
LF034:
    LDY $0658                   ; F034
    CPY #$03                    ; F037
    BCS LF042                   ; F039
    INY                         ; F03B
    STY $0658                   ; F03C
    JSR SpawnLeftShot           ; F03F
LF042:
    LDY $0659                   ; F042
    CPY #$03                    ; F045
    BCS LF050                   ; F047
    INY                         ; F049
    STY $0659                   ; F04A
    JSR SpawnRightShot          ; F04D
LF050:
    RTS                         ; F050
SpawnForwardShot:
; first free slot from 25: type $13 shot at player X - 2, Y - $10
    LDY #$19                    ; F051
LF053:
    LDA $0800,Y                 ; F053
    AND #$01                    ; F056
    BNE LF0A2                   ; F058
    LDA #$01                    ; F05A
    STA $0800,Y                 ; F05C
    LDA $0651                   ; F05F
    SEC                         ; F062
    SBC #$02                    ; F063
    STA $0850,Y                 ; F065
    LDA $0653                   ; F068
    SEC                         ; F06B
    SBC #$10                    ; F06C
    STA $08A0,Y                 ; F06E
    LDA LF0A6                   ; F071
    STA $08C8,Y                 ; F074
    LDA LF0A7                   ; F077
    STA $08F0,Y                 ; F07A
    LDA LF0A8                   ; F07D
    STA $0918,Y                 ; F080
    LDA LF0A9                   ; F083
    STA $0940,Y                 ; F086
    LDA LF0AA                   ; F089
    STA $09E0,Y                 ; F08C
    LDA LF0AB                   ; F08F
    STA $0A58,Y                 ; F092
    LDA LF0AC                   ; F095
    STA $0A80,Y                 ; F098
    LDA LF0AD                   ; F09B
    STA $0AA8,Y                 ; F09E
    RTS                         ; F0A1
LF0A2:
    INY                         ; F0A2
    JMP LF053                   ; F0A3
LF0A6:
    .byte $20
LF0A7:
    .byte $40
LF0A8:
    .byte $00
LF0A9:
    .byte $13
LF0AA:
    .byte $F0
LF0AB:
    .byte $05
LF0AC:
    .byte $04
LF0AD:
    .byte $03
LF0AE:
    RTS                         ; F0AE
SpawnDoubleShot:
; two type $13 shots in the first free slots from 25, at player X - 4 and X + 3, Y - $10
    LDX #$02                    ; F0AF
    LDY #$19                    ; F0B1
LF0B3:
    LDA $0800,Y                 ; F0B3
    AND #$01                    ; F0B6
    BNE LF128                   ; F0B8
    CPX #$02                    ; F0BA
    BEQ LF0C6                   ; F0BC
    CPX #$01                    ; F0BE
    BEQ LF0E0                   ; F0C0
    CPX #$00                    ; F0C2
    BEQ LF0AE                   ; F0C4
LF0C6:
    LDA #$01                    ; F0C6
    STA $0800,Y                 ; F0C8
    LDA $0651                   ; F0CB
    SEC                         ; F0CE
    SBC #$04                    ; F0CF
    STA $0850,Y                 ; F0D1
    LDA $0653                   ; F0D4
    SEC                         ; F0D7
    SBC #$10                    ; F0D8
    STA $08A0,Y                 ; F0DA
    JMP LF0F7                   ; F0DD
LF0E0:
    LDA #$01                    ; F0E0
    STA $0800,Y                 ; F0E2
    LDA $0651                   ; F0E5
    SEC                         ; F0E8
    ADC #$02                    ; F0E9
    STA $0850,Y                 ; F0EB
    LDA $0653                   ; F0EE
    SEC                         ; F0F1
    SBC #$10                    ; F0F2
    STA $08A0,Y                 ; F0F4
LF0F7:
    LDA LF12C                   ; F0F7
    STA $08C8,Y                 ; F0FA
    LDA LF12D                   ; F0FD
    STA $08F0,Y                 ; F100
    LDA LF12E                   ; F103
    STA $0918,Y                 ; F106
    LDA LF12F                   ; F109
    STA $0940,Y                 ; F10C
    LDA LF130                   ; F10F
    STA $09E0,Y                 ; F112
    LDA LF131                   ; F115
    STA $0A58,Y                 ; F118
    LDA LF132                   ; F11B
    STA $0A80,Y                 ; F11E
    LDA LF133                   ; F121
    STA $0AA8,Y                 ; F124
    DEX                         ; F127
LF128:
    INY                         ; F128
    JMP LF0B3                   ; F129
LF12C:
    .byte $20
LF12D:
    .byte $40
LF12E:
    .byte $00
LF12F:
    .byte $13
LF130:
    .byte $F0
LF131:
    .byte $05
LF132:
    .byte $04
LF133:
    .byte $03
SpawnLeftShot:
; first free slot from 25: type $14 shot, frame $21, direction $50, at player X - $10, Y - 8
    LDY #$19                    ; F134
LF136:
    LDA $0800,Y                 ; F136
    AND #$01                    ; F139
    BNE LF185                   ; F13B
    LDA #$01                    ; F13D
    STA $0800,Y                 ; F13F
    LDA $0651                   ; F142
    SEC                         ; F145
    SBC #$10                    ; F146
    STA $0850,Y                 ; F148
    LDA $0653                   ; F14B
    SEC                         ; F14E
    SBC #$08                    ; F14F
    STA $08A0,Y                 ; F151
    LDA LF189                   ; F154
    STA $08C8,Y                 ; F157
    LDA LF18A                   ; F15A
    STA $08F0,Y                 ; F15D
    LDA LF18B                   ; F160
    STA $0918,Y                 ; F163
    LDA LF18C                   ; F166
    STA $0940,Y                 ; F169
    LDA LF18D                   ; F16C
    STA $09E0,Y                 ; F16F
    LDA LF18E                   ; F172
    STA $0A58,Y                 ; F175
    LDA LF18F                   ; F178
    STA $0A80,Y                 ; F17B
    LDA LF190                   ; F17E
    STA $0AA8,Y                 ; F181
    RTS                         ; F184
LF185:
    INY                         ; F185
    JMP LF136                   ; F186
LF189:
    .byte $21
LF18A:
    .byte $50
LF18B:
    .byte $00
LF18C:
    .byte $14
LF18D:
    .byte $F0
LF18E:
    .byte $05
LF18F:
    .byte $04
LF190:
    .byte $03
SpawnRightShot:
; first free slot from 25: type $15 shot, frame $21, direction $30, at player X + $11, Y - 8
    LDY #$19                    ; F191
LF193:
    LDA $0800,Y                 ; F193
    AND #$01                    ; F196
    BNE LF1E2                   ; F198
    LDA #$01                    ; F19A
    STA $0800,Y                 ; F19C
    LDA $0651                   ; F19F
    SEC                         ; F1A2
    ADC #$10                    ; F1A3
    STA $0850,Y                 ; F1A5
    LDA $0653                   ; F1A8
    SEC                         ; F1AB
    SBC #$08                    ; F1AC
    STA $08A0,Y                 ; F1AE
    LDA LF1E6                   ; F1B1
    STA $08C8,Y                 ; F1B4
    LDA LF1E7                   ; F1B7
    STA $08F0,Y                 ; F1BA
    LDA LF1E8                   ; F1BD
    STA $0918,Y                 ; F1C0
    LDA LF1E9                   ; F1C3
    STA $0940,Y                 ; F1C6
    LDA LF1EA                   ; F1C9
    STA $09E0,Y                 ; F1CC
    LDA LF1EB                   ; F1CF
    STA $0A58,Y                 ; F1D2
    LDA LF1EC                   ; F1D5
    STA $0A80,Y                 ; F1D8
    LDA LF1ED                   ; F1DB
    STA $0AA8,Y                 ; F1DE
    RTS                         ; F1E1
LF1E2:
    INY                         ; F1E2
    JMP LF193                   ; F1E3
LF1E6:
    .byte $21
LF1E7:
    .byte $30
LF1E8:
    .byte $00
LF1E9:
    .byte $15
LF1EA:
    .byte $F0
LF1EB:
    .byte $05
LF1EC:
    .byte $04
LF1ED:
    .byte $03
SpawnBombAndSight:
; player Y at least $58 and no bomb out ($065A/$065B): SpawnBombSight and SpawnBomb
    LDA $0653                   ; F1EE
    CMP #$58                    ; F1F1
    BCC LF211                   ; F1F3
    LDY $065A                   ; F1F5
    CPY #$01                    ; F1F8
    BCS LF211                   ; F1FA
    LDY $065B                   ; F1FC
    CPY #$01                    ; F1FF
    BCS LF211                   ; F201
    LDA #$01                    ; F203
    STA $065A                   ; F205
    STA $065B                   ; F208
    JSR SpawnBombSight          ; F20B
    JSR SpawnBomb               ; F20E
LF211:
    RTS                         ; F211
SpawnBombSight:
; first free slot from 22: type $16, frame $22, at player X, Y - $50
    LDY #$16                    ; F212
LF214:
    LDA $0800,Y                 ; F214
    AND #$01                    ; F217
    BNE LF261                   ; F219
    LDA #$01                    ; F21B
    STA $0800,Y                 ; F21D
    LDA $0651                   ; F220
    STA $0850,Y                 ; F223
    LDA $0653                   ; F226
    SEC                         ; F229
    SBC LF265                   ; F22A
    STA $08A0,Y                 ; F22D
    LDA LF266                   ; F230
    STA $08C8,Y                 ; F233
    LDA LF267                   ; F236
    STA $08F0,Y                 ; F239
    LDA LF268                   ; F23C
    STA $0918,Y                 ; F23F
    LDA LF269                   ; F242
    STA $0940,Y                 ; F245
    LDA LF26A                   ; F248
    STA $09E0,Y                 ; F24B
    LDA LF26B                   ; F24E
    STA $0A58,Y                 ; F251
    LDA LF26C                   ; F254
    STA $0A80,Y                 ; F257
    LDA LF26D                   ; F25A
    STA $0AA8,Y                 ; F25D
    RTS                         ; F260
LF261:
    INY                         ; F261
    JMP LF214                   ; F262
LF265:
    .byte $50
LF266:
    .byte $22
LF267:
    .byte $C0
LF268:
    .byte $00
LF269:
    .byte $16
LF26A:
    .byte $10
LF26B:
    .byte $00
LF26C:
    .byte $17
LF26D:
    .byte $06
SpawnBomb:
; first free slot from 22: type $17, frame $23, class $15, at player X, Y - 4
    LDY #$16                    ; F26E
LF270:
    LDA $0800,Y                 ; F270
    AND #$01                    ; F273
    BNE LF2BD                   ; F275
    LDA #$01                    ; F277
    STA $0800,Y                 ; F279
    LDA $0651                   ; F27C
    STA $0850,Y                 ; F27F
    LDA $0653                   ; F282
    SEC                         ; F285
    SBC LF2C1                   ; F286
    STA $08A0,Y                 ; F289
    LDA LF2C2                   ; F28C
    STA $08C8,Y                 ; F28F
    LDA LF2C3                   ; F292
    STA $08F0,Y                 ; F295
    LDA LF2C4                   ; F298
    STA $0918,Y                 ; F29B
    LDA LF2C5                   ; F29E
    STA $0940,Y                 ; F2A1
    LDA LF2C6                   ; F2A4
    STA $09E0,Y                 ; F2A7
    LDA LF2C7                   ; F2AA
    STA $0A58,Y                 ; F2AD
    LDA LF2C8                   ; F2B0
    STA $0A80,Y                 ; F2B3
    LDA LF2C9                   ; F2B6
    STA $0AA8,Y                 ; F2B9
    RTS                         ; F2BC
LF2BD:
    INY                         ; F2BD
    JMP LF270                   ; F2BE
LF2C1:
    .byte $04
LF2C2:
    .byte $23
LF2C3:
    .byte $40
LF2C4:
    .byte $00
LF2C5:
    .byte $17
LF2C6:
    .byte $0F
LF2C7:
    .byte $03
LF2C8:
    .byte $15
LF2C9:
    .byte $03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$60
InsertPlayer1Score:
; player 1's score $0404/$0405 against the five top scores $0410-$0419; rank -> $041A, lower entries moved down (ShiftTopScoresDown)
    LDA $0404                   ; F301
    STA $041C                   ; F304
    LDA $0405                   ; F307
    STA $041D                   ; F30A
    LDA $0410                   ; F30D
    STA $041E                   ; F310
    LDA $0411                   ; F313
    STA $041F                   ; F316
    JSR CompareScoreWithEntry   ; F319
    LDA $0420                   ; F31C
    STA $0410                   ; F31F
    LDA $0421                   ; F322
    STA $0411                   ; F325
    LDA $0422                   ; F328
    BNE LF330                   ; F32B
    JMP LF33D                   ; F32D
LF330:
    LDA #$01                    ; F330
    STA $041A                   ; F332
    LDX #$08                    ; F335
    LDY #$00                    ; F337
    JSR ShiftTopScoresDown      ; F339
    RTS                         ; F33C
LF33D:
    LDA $0404                   ; F33D
    STA $041C                   ; F340
    LDA $0405                   ; F343
    STA $041D                   ; F346
    LDA $0412                   ; F349
    STA $041E                   ; F34C
    LDA $0413                   ; F34F
    STA $041F                   ; F352
    JSR CompareScoreWithEntry   ; F355
    LDA $0420                   ; F358
    STA $0412                   ; F35B
    LDA $0421                   ; F35E
    STA $0413                   ; F361
    LDA $0422                   ; F364
    BNE LF36C                   ; F367
    JMP LF379                   ; F369
LF36C:
    LDA #$02                    ; F36C
    STA $041A                   ; F36E
    LDX #$06                    ; F371
    LDY #$02                    ; F373
    JSR ShiftTopScoresDown      ; F375
    RTS                         ; F378
LF379:
    LDA $0404                   ; F379
    STA $041C                   ; F37C
    LDA $0405                   ; F37F
    STA $041D                   ; F382
    LDA $0414                   ; F385
    STA $041E                   ; F388
    LDA $0415                   ; F38B
    STA $041F                   ; F38E
    JSR CompareScoreWithEntry   ; F391
    LDA $0420                   ; F394
    STA $0414                   ; F397
    LDA $0421                   ; F39A
    STA $0415                   ; F39D
    LDA $0422                   ; F3A0
    BNE LF3A8                   ; F3A3
    JMP LF3B5                   ; F3A5
LF3A8:
    LDA #$03                    ; F3A8
    STA $041A                   ; F3AA
    LDX #$04                    ; F3AD
    LDY #$04                    ; F3AF
    JSR ShiftTopScoresDown      ; F3B1
    RTS                         ; F3B4
LF3B5:
    LDA $0404                   ; F3B5
    STA $041C                   ; F3B8
    LDA $0405                   ; F3BB
    STA $041D                   ; F3BE
    LDA $0416                   ; F3C1
    STA $041E                   ; F3C4
    LDA $0417                   ; F3C7
    STA $041F                   ; F3CA
    JSR CompareScoreWithEntry   ; F3CD
    LDA $0420                   ; F3D0
    STA $0416                   ; F3D3
    LDA $0421                   ; F3D6
    STA $0417                   ; F3D9
    LDA $0422                   ; F3DC
    BNE LF3E4                   ; F3DF
    JMP LF3F1                   ; F3E1
LF3E4:
    LDA #$04                    ; F3E4
    STA $041A                   ; F3E6
    LDX #$02                    ; F3E9
    LDY #$06                    ; F3EB
    JSR ShiftTopScoresDown      ; F3ED
    RTS                         ; F3F0
LF3F1:
    LDA $0404                   ; F3F1
    STA $041C                   ; F3F4
    LDA $0405                   ; F3F7
    STA $041D                   ; F3FA
    LDA $0418                   ; F3FD
    STA $041E                   ; F400
    LDA $0419                   ; F403
    STA $041F                   ; F406
    JSR CompareScoreWithEntry   ; F409
    LDA $0420                   ; F40C
    STA $0418                   ; F40F
    LDA $0421                   ; F412
    STA $0419                   ; F415
    LDA $0422                   ; F418
    BNE LF420                   ; F41B
    JMP LF426                   ; F41D
LF420:
    LDA #$05                    ; F420
    STA $041A                   ; F422
    RTS                         ; F425
LF426:
    LDA #$00                    ; F426
    STA $041A                   ; F428
    RTS                         ; F42B
InsertBothScores:
; InsertPlayer1Score, BackupTopScores, then player 2's score $0406/$0407; rank -> $041B
    JSR InsertPlayer1Score      ; F42C
    JSR BackupTopScores         ; F42F
    LDA $0406                   ; F432
    STA $041C                   ; F435
    LDA $0407                   ; F438
    STA $041D                   ; F43B
    LDA $0410                   ; F43E
    STA $041E                   ; F441
    LDA $0411                   ; F444
    STA $041F                   ; F447
    JSR CompareScoreWithEntry   ; F44A
    LDA $0420                   ; F44D
    STA $0410                   ; F450
    LDA $0421                   ; F453
    STA $0411                   ; F456
    LDA $0422                   ; F459
    BNE LF461                   ; F45C
    JMP LF46E                   ; F45E
LF461:
    LDA #$01                    ; F461
    STA $041B                   ; F463
    LDX #$08                    ; F466
    LDY #$00                    ; F468
    JSR ShiftTopScoresDown      ; F46A
    RTS                         ; F46D
LF46E:
    LDA $0406                   ; F46E
    STA $041C                   ; F471
    LDA $0407                   ; F474
    STA $041D                   ; F477
    LDA $0412                   ; F47A
    STA $041E                   ; F47D
    LDA $0413                   ; F480
    STA $041F                   ; F483
    JSR CompareScoreWithEntry   ; F486
    LDA $0420                   ; F489
    STA $0412                   ; F48C
    LDA $0421                   ; F48F
    STA $0413                   ; F492
    LDA $0422                   ; F495
    BNE LF49D                   ; F498
    JMP LF4AA                   ; F49A
LF49D:
    LDA #$02                    ; F49D
    STA $041B                   ; F49F
    LDX #$06                    ; F4A2
    LDY #$02                    ; F4A4
    JSR ShiftTopScoresDown      ; F4A6
    RTS                         ; F4A9
LF4AA:
    LDA $0406                   ; F4AA
    STA $041C                   ; F4AD
    LDA $0407                   ; F4B0
    STA $041D                   ; F4B3
    LDA $0414                   ; F4B6
    STA $041E                   ; F4B9
    LDA $0415                   ; F4BC
    STA $041F                   ; F4BF
    JSR CompareScoreWithEntry   ; F4C2
    LDA $0420                   ; F4C5
    STA $0414                   ; F4C8
    LDA $0421                   ; F4CB
    STA $0415                   ; F4CE
    LDA $0422                   ; F4D1
    BNE LF4D9                   ; F4D4
    JMP LF4E6                   ; F4D6
LF4D9:
    LDA #$03                    ; F4D9
    STA $041B                   ; F4DB
    LDX #$04                    ; F4DE
    LDY #$04                    ; F4E0
    JSR ShiftTopScoresDown      ; F4E2
    RTS                         ; F4E5
LF4E6:
    LDA $0406                   ; F4E6
    STA $041C                   ; F4E9
    LDA $0407                   ; F4EC
    STA $041D                   ; F4EF
    LDA $0416                   ; F4F2
    STA $041E                   ; F4F5
    LDA $0417                   ; F4F8
    STA $041F                   ; F4FB
    JSR CompareScoreWithEntry   ; F4FE
    LDA $0420                   ; F501
    STA $0416                   ; F504
    LDA $0421                   ; F507
    STA $0417                   ; F50A
    LDA $0422                   ; F50D
    BNE LF515                   ; F510
    JMP LF522                   ; F512
LF515:
    LDA #$04                    ; F515
    STA $041B                   ; F517
    LDX #$02                    ; F51A
    LDY #$06                    ; F51C
    JSR ShiftTopScoresDown      ; F51E
    RTS                         ; F521
LF522:
    LDA $0406                   ; F522
    STA $041C                   ; F525
    LDA $0407                   ; F528
    STA $041D                   ; F52B
    LDA $0418                   ; F52E
    STA $041E                   ; F531
    LDA $0419                   ; F534
    STA $041F                   ; F537
    JSR CompareScoreWithEntry   ; F53A
    LDA $0420                   ; F53D
    STA $0418                   ; F540
    LDA $0421                   ; F543
    STA $0419                   ; F546
    LDA $0422                   ; F549
    BNE LF551                   ; F54C
    JMP LF557                   ; F54E
LF551:
    LDA #$05                    ; F551
    STA $041B                   ; F553
    RTS                         ; F556
LF557:
    LDA #$00                    ; F557
    STA $041B                   ; F559
    RTS                         ; F55C
UpdateTopScores:
; clears the ranks $041A/$041B, BackupTopScores, by player count $0400 through the table at $F57E, then ResolveSameRank
    LDA #$00                    ; F55D
    STA $041A                   ; F55F
    STA $041B                   ; F562
    JSR BackupTopScores         ; F565
    LDA $0400                   ; F568
    ASL A                       ; F56B
    TAY                         ; F56C
    LDA LF57E,Y                 ; F56D
    STA $06                     ; F570
    LDA LF57F,Y                 ; F572
    STA $07                     ; F575
    JSR JumpIndirect06b         ; F577
    JSR ResolveSameRank         ; F57A
    RTS                         ; F57D
LF57E:
    .byte $00
LF57F:
    .byte $F3,$01,$F3,$2C,$F4
LF584:
    LDA #$00                    ; F584
    STA $041A                   ; F586
    RTS                         ; F589
LF58A:
    RTS                         ; F58A
ResolveSameRank:
; two players with the same rank: player 1's rank $041A moves down one (0 past 5)
    LDA $0400                   ; F58B
    CMP #$02                    ; F58E
    BNE LF58A                   ; F590
    LDA $041B                   ; F592
    BEQ LF58A                   ; F595
    CMP $041A                   ; F597
    BEQ LF59D                   ; F59A
    RTS                         ; F59C
LF59D:
    LDA $041A                   ; F59D
    CMP #$05                    ; F5A0
    BEQ LF584                   ; F5A2
    CLC                         ; F5A4
    ADC #$01                    ; F5A5
    STA $041A                   ; F5A7
    RTS                         ; F5AA
LF5AB:
    LDA $041C                   ; F5AB
    CMP $041E                   ; F5AE
    BCS LF5B6                   ; F5B1
    JMP LF5C8                   ; F5B3
LF5B6:
    LDA $041D                   ; F5B6
    STA $0421                   ; F5B9
    LDA $041C                   ; F5BC
    STA $0420                   ; F5BF
    LDA #$01                    ; F5C2
    STA $0422                   ; F5C4
    RTS                         ; F5C7
LF5C8:
    LDA $041F                   ; F5C8
    STA $0421                   ; F5CB
    LDA $041E                   ; F5CE
    STA $0420                   ; F5D1
    LDA #$00                    ; F5D4
    STA $0422                   ; F5D6
    RTS                         ; F5D9
CompareScoreWithEntry:
; 16-bit $041C/$041D against $041E/$041F: larger -> $0420/$0421; $0422 = 1 if the first is not smaller
    LDA $041D                   ; F5DA
    CMP $041F                   ; F5DD
    BEQ LF5AB                   ; F5E0
    BCS LF5B6                   ; F5E2
    BCC LF5C8                   ; F5E4
    RTS                         ; F5E6
JumpIndirect06b:
; JMP ($0006), same as JumpIndirect06
    JMP ($0006)                 ; F5E7
LF5EA:
    RTS                         ; F5EA
BackupTopScores:
; $0410-$0419 -> $0430-$0439
    LDY #$00                    ; F5EB
LF5ED:
    CPY #$0A                    ; F5ED
    BEQ LF5EA                   ; F5EF
    LDA $0410,Y                 ; F5F1
    STA $0430,Y                 ; F5F4
    INY                         ; F5F7
    JMP LF5ED                   ; F5F8
LF5FB:
    RTS                         ; F5FB
ShiftTopScoresDown:
; X bytes from the backup $0430,Y -> $0412,Y
    CPX #$00                    ; F5FC
    BEQ LF5FB                   ; F5FE
    DEX                         ; F600
    LDA $0430,Y                 ; F601
    STA $0412,Y                 ; F604
    INY                         ; F607
    JMP ShiftTopScoresDown      ; F608
DrawTopScoreTable:
; the five top scores $0410-$0419 with DrawBigScore at PPU $2150, $21B0, $2210, $2270, $22D0
    LDA $0410                   ; F60B
    STA $60                     ; F60E
    LDA $0411                   ; F610
    STA $61                     ; F613
    LDA #$50                    ; F615
    STA $0440                   ; F617
    LDA #$21                    ; F61A
    STA $0441                   ; F61C
    JSR DrawBigScore            ; F61F
    LDA $0412                   ; F622
    STA $60                     ; F625
    LDA $0413                   ; F627
    STA $61                     ; F62A
    LDA #$B0                    ; F62C
    STA $0440                   ; F62E
    LDA #$21                    ; F631
    STA $0441                   ; F633
    JSR DrawBigScore            ; F636
    LDA $0414                   ; F639
    STA $60                     ; F63C
    LDA $0415                   ; F63E
    STA $61                     ; F641
    LDA #$10                    ; F643
    STA $0440                   ; F645
    LDA #$22                    ; F648
    STA $0441                   ; F64A
    JSR DrawBigScore            ; F64D
    LDA $0416                   ; F650
    STA $60                     ; F653
    LDA $0417                   ; F655
    STA $61                     ; F658
    LDA #$70                    ; F65A
    STA $0440                   ; F65C
    LDA #$22                    ; F65F
    STA $0441                   ; F661
    JSR DrawBigScore            ; F664
    LDA $0418                   ; F667
    STA $60                     ; F66A
    LDA $0419                   ; F66C
    STA $61                     ; F66F
    LDA #$D0                    ; F671
    STA $0440                   ; F673
    LDA #$22                    ; F676
    STA $0441                   ; F678
    JSR DrawBigScore            ; F67B
    RTS                         ; F67E
DrawBigScore:
; number $60/$61 -> five digits of 2x2 tiles (table at $F891) at PPU address $0440/$0441, WaitVBlankStart before each
    LDA #$00                    ; F67F
    STA $62                     ; F681
    STA $63                     ; F683
    JSR NumberToDigits          ; F685
    JSR WaitVBlankStart         ; F688
    LDA $6F                     ; F68B
    ASL A                       ; F68D
    ASL A                       ; F68E
    ASL A                       ; F68F
    TAY                         ; F690
    LDA LF891,Y                 ; F691
    STA $60                     ; F694
    LDA LF892,Y                 ; F696
    STA $61                     ; F699
    LDA LF893,Y                 ; F69B
    STA $62                     ; F69E
    LDA LF894,Y                 ; F6A0
    STA $63                     ; F6A3
    LDA $0440                   ; F6A5
    TAX                         ; F6A8
    LDA $0441                   ; F6A9
    STA PPUADDR                 ; F6AC
    STX PPUADDR                 ; F6AF
    LDA $60                     ; F6B2
    STA PPUDATA                 ; F6B4
    LDA $62                     ; F6B7
    STA PPUDATA                 ; F6B9
    LDA LF895,Y                 ; F6BC
    STA $60                     ; F6BF
    LDA LF896,Y                 ; F6C1
    STA $61                     ; F6C4
    LDA LF897,Y                 ; F6C6
    STA $62                     ; F6C9
    LDA LF898,Y                 ; F6CB
    STA $63                     ; F6CE
    LDA $0440                   ; F6D0
    CLC                         ; F6D3
    ADC #$20                    ; F6D4
    TAX                         ; F6D6
    LDA $0441                   ; F6D7
    ADC #$00                    ; F6DA
    STA PPUADDR                 ; F6DC
    STX PPUADDR                 ; F6DF
    LDA $60                     ; F6E2
    STA PPUDATA                 ; F6E4
    LDA $62                     ; F6E7
    STA PPUDATA                 ; F6E9
    JSR WaitVBlankStart         ; F6EC
    LDA $6E                     ; F6EF
    ASL A                       ; F6F1
    ASL A                       ; F6F2
    ASL A                       ; F6F3
    TAY                         ; F6F4
    LDA LF891,Y                 ; F6F5
    STA $60                     ; F6F8
    LDA LF892,Y                 ; F6FA
    STA $61                     ; F6FD
    LDA LF893,Y                 ; F6FF
    STA $62                     ; F702
    LDA LF894,Y                 ; F704
    STA $63                     ; F707
    LDA $0440                   ; F709
    CLC                         ; F70C
    ADC #$02                    ; F70D
    TAX                         ; F70F
    LDA $0441                   ; F710
    ADC #$00                    ; F713
    STA PPUADDR                 ; F715
    STX PPUADDR                 ; F718
    LDA $60                     ; F71B
    STA PPUDATA                 ; F71D
    LDA $62                     ; F720
    STA PPUDATA                 ; F722
    LDA LF895,Y                 ; F725
    STA $60                     ; F728
    LDA LF896,Y                 ; F72A
    STA $61                     ; F72D
    LDA LF897,Y                 ; F72F
    STA $62                     ; F732
    LDA LF898,Y                 ; F734
    STA $63                     ; F737
    LDA $0440                   ; F739
    CLC                         ; F73C
    ADC #$22                    ; F73D
    TAX                         ; F73F
    LDA $0441                   ; F740
    ADC #$00                    ; F743
    STA PPUADDR                 ; F745
    STX PPUADDR                 ; F748
    LDA $60                     ; F74B
    STA PPUDATA                 ; F74D
    LDA $62                     ; F750
    STA PPUDATA                 ; F752
    JSR WaitVBlankStart         ; F755
    LDA $6D                     ; F758
    ASL A                       ; F75A
    ASL A                       ; F75B
    ASL A                       ; F75C
    TAY                         ; F75D
    LDA LF891,Y                 ; F75E
    STA $60                     ; F761
    LDA LF892,Y                 ; F763
    STA $61                     ; F766
    LDA LF893,Y                 ; F768
    STA $62                     ; F76B
    LDA LF894,Y                 ; F76D
    STA $63                     ; F770
    LDA $0440                   ; F772
    CLC                         ; F775
    ADC #$04                    ; F776
    TAX                         ; F778
    LDA $0441                   ; F779
    ADC #$00                    ; F77C
    STA PPUADDR                 ; F77E
    STX PPUADDR                 ; F781
    LDA $60                     ; F784
    STA PPUDATA                 ; F786
    LDA $62                     ; F789
    STA PPUDATA                 ; F78B
    LDA LF895,Y                 ; F78E
    STA $60                     ; F791
    LDA LF896,Y                 ; F793
    STA $61                     ; F796
    LDA LF897,Y                 ; F798
    STA $62                     ; F79B
    LDA LF898,Y                 ; F79D
    STA $63                     ; F7A0
    LDA $0440                   ; F7A2
    CLC                         ; F7A5
    ADC #$24                    ; F7A6
    TAX                         ; F7A8
    LDA $0441                   ; F7A9
    ADC #$00                    ; F7AC
    STA PPUADDR                 ; F7AE
    STX PPUADDR                 ; F7B1
    LDA $60                     ; F7B4
    STA PPUDATA                 ; F7B6
    LDA $62                     ; F7B9
    STA PPUDATA                 ; F7BB
    JSR WaitVBlankStart         ; F7BE
    LDA $6C                     ; F7C1
    ASL A                       ; F7C3
    ASL A                       ; F7C4
    ASL A                       ; F7C5
    TAY                         ; F7C6
    LDA LF891,Y                 ; F7C7
    STA $60                     ; F7CA
    LDA LF892,Y                 ; F7CC
    STA $61                     ; F7CF
    LDA LF893,Y                 ; F7D1
    STA $62                     ; F7D4
    LDA LF894,Y                 ; F7D6
    STA $63                     ; F7D9
    LDA $0440                   ; F7DB
    CLC                         ; F7DE
    ADC #$06                    ; F7DF
    TAX                         ; F7E1
    LDA $0441                   ; F7E2
    ADC #$00                    ; F7E5
    STA PPUADDR                 ; F7E7
    STX PPUADDR                 ; F7EA
    LDA $60                     ; F7ED
    STA PPUDATA                 ; F7EF
    LDA $62                     ; F7F2
    STA PPUDATA                 ; F7F4
    LDA LF895,Y                 ; F7F7
    STA $60                     ; F7FA
    LDA LF896,Y                 ; F7FC
    STA $61                     ; F7FF
    LDA LF897,Y                 ; F801
    STA $62                     ; F804
    LDA LF898,Y                 ; F806
    STA $63                     ; F809
    LDA $0440                   ; F80B
    CLC                         ; F80E
    ADC #$26                    ; F80F
    TAX                         ; F811
    LDA $0441                   ; F812
    ADC #$00                    ; F815
    STA PPUADDR                 ; F817
    STX PPUADDR                 ; F81A
    LDA $60                     ; F81D
    STA PPUDATA                 ; F81F
    LDA $62                     ; F822
    STA PPUDATA                 ; F824
    JSR WaitVBlankStart         ; F827
    LDA $6B                     ; F82A
    ASL A                       ; F82C
    ASL A                       ; F82D
    ASL A                       ; F82E
    TAY                         ; F82F
    LDA LF891,Y                 ; F830
    STA $60                     ; F833
    LDA LF892,Y                 ; F835
    STA $61                     ; F838
    LDA LF893,Y                 ; F83A
    STA $62                     ; F83D
    LDA LF894,Y                 ; F83F
    STA $63                     ; F842
    LDA $0440                   ; F844
    CLC                         ; F847
    ADC #$08                    ; F848
    TAX                         ; F84A
    LDA $0441                   ; F84B
    ADC #$00                    ; F84E
    STA PPUADDR                 ; F850
    STX PPUADDR                 ; F853
    LDA $60                     ; F856
    STA PPUDATA                 ; F858
    LDA $62                     ; F85B
    STA PPUDATA                 ; F85D
    LDA LF895,Y                 ; F860
    STA $60                     ; F863
    LDA LF896,Y                 ; F865
    STA $61                     ; F868
    LDA LF897,Y                 ; F86A
    STA $62                     ; F86D
    LDA LF898,Y                 ; F86F
    STA $63                     ; F872
    LDA $0440                   ; F874
    CLC                         ; F877
    ADC #$28                    ; F878
    TAX                         ; F87A
    LDA $0441                   ; F87B
    ADC #$00                    ; F87E
    STA PPUADDR                 ; F880
    STX PPUADDR                 ; F883
    LDA $60                     ; F886
    STA PPUDATA                 ; F888
    LDA $62                     ; F88B
    STA PPUDATA                 ; F88D
    RTS                         ; F890
LF891:
    .byte $01
LF892:
    .byte $09
LF893:
    .byte $02
LF894:
    .byte $09
LF895:
    .byte $03
LF896:
    .byte $09
LF897:
    .byte $04
LF898:
    .byte $09,$05,$09,$06,$09,$07,$09,$08,$09,$09,$09,$0A,$09,$0B,$09,$0C
    .byte $09,$0D,$09,$0E,$09,$0F,$09,$04,$09,$10,$09,$11,$09,$12,$09,$13
    .byte $09,$14,$09,$15,$09,$0F,$09,$04,$09,$16,$09,$17,$09,$03,$09,$18
    .byte $09,$19,$09,$1A,$09,$1B,$09,$1C,$09,$1D,$09,$1E,$09,$1F,$09,$20
    .byte $09,$01,$09,$02,$09,$21,$09,$22,$09
DrawRankMarks:
; DrawPlayer1RankMark, DrawPlayer2RankMark
    JSR DrawPlayer1RankMark     ; F8E1
    JSR DrawPlayer2RankMark     ; F8E4
    RTS                         ; F8E7
DrawPlayer1RankMark:
; by rank $041A: metasprite $3A at X $28 beside that table row
    LDA $041A                   ; F8E8
    ASL A                       ; F8EB
    TAY                         ; F8EC
    LDA LF8FB,Y                 ; F8ED
    STA $06                     ; F8F0
    LDA LF8FB+1,Y               ; F8F2
    STA $07                     ; F8F5
    JSR JumpIndirect06b         ; F8F7
    RTS                         ; F8FA
LF8FB:
    .addr LF907                 ; F8FB
    .addr LF908                 ; F8FD
    .addr LF912                 ; F8FF
    .addr LF91C                 ; F901
    .addr LF926                 ; F903
    .addr LF930                 ; F905
LF907:
    RTS                         ; F907
LF908:
    JSR ResetBank8000           ; F908
    LDA #$54                    ; F90B
    STA $48                     ; F90D
    JMP LF93B                   ; F90F
LF912:
    JSR ResetBank8000           ; F912
    LDA #$6C                    ; F915
    STA $48                     ; F917
    JMP LF93B                   ; F919
LF91C:
    JSR ResetBank8000           ; F91C
    LDA #$84                    ; F91F
    STA $48                     ; F921
    JMP LF93B                   ; F923
LF926:
    .byte $20,$83,$C0,$A9,$9C,$85,$48,$4C,$3B,$F9
LF930:
    .byte $20,$83,$C0,$A9,$B4,$85,$48,$4C,$3B,$F9,$60
LF93B:
    LDA #$28                    ; F93B
    STA $46                     ; F93D
    LDA #$3A                    ; F93F
    STA $40                     ; F941
    JSR DrawMetasprite          ; F943
    JSR MapSceneBank            ; F946
    RTS                         ; F949
DrawPlayer2RankMark:
; by rank $041B: metasprite $3B at X $28 beside that table row
    LDA $041B                   ; F94A
    ASL A                       ; F94D
    TAY                         ; F94E
    LDA LF95D,Y                 ; F94F
    STA $06                     ; F952
    LDA LF95D+1,Y               ; F954
    STA $07                     ; F957
    JSR JumpIndirect06b         ; F959
    RTS                         ; F95C
LF95D:
    .addr LF969                 ; F95D
    .addr LF96A                 ; F95F
    .addr LF974                 ; F961
    .addr LF97E                 ; F963
    .addr LF988                 ; F965
    .addr LF992                 ; F967
LF969:
    RTS                         ; F969
LF96A:
    JSR ResetBank8000           ; F96A
    LDA #$54                    ; F96D
    STA $48                     ; F96F
    JMP LF99C                   ; F971
LF974:
    .byte $20,$83,$C0,$A9,$6C,$85,$48,$4C,$9C,$F9
LF97E:
    JSR ResetBank8000           ; F97E
    LDA #$84                    ; F981
    STA $48                     ; F983
    JMP LF99C                   ; F985
LF988:
    .byte $20,$83,$C0,$A9,$9C,$85,$48,$4C,$9C,$F9
LF992:
    .byte $20,$83,$C0,$A9,$B4,$85,$48,$4C,$9C,$F9
LF99C:
    LDA #$28                    ; F99C
    STA $46                     ; F99E
    LDA #$3B                    ; F9A0
    STA $40                     ; F9A2
    JSR DrawMetasprite          ; F9A4
    JSR MapSceneBank            ; F9A7
    RTS                         ; F9AA
LF9AB:
    .byte $00
LF9AC:
    .byte $00
LF9AD:
    .byte $00
LF9AE:
    .byte $00
LF9AF:
    .byte $08
LF9B0:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; F9B1
    CLD                         ; F9B3
    SEI                         ; F9B4
    LDX #$FF                    ; F9B5
    TXS                         ; F9B7
    LDA #$00                    ; F9B8
    STA PPUCTRL                 ; F9BA
    STA PPUMASK                 ; F9BD
    STA PPUSCROLL               ; F9C0
    STA PPUSCROLL               ; F9C3
    STA VT_TIMER_IRQOFF         ; F9C6
    LDA #$00                    ; F9C9
    STA SND_CHN                 ; F9CB
    LDA #$C0                    ; F9CE
    STA JOY2                    ; F9D0
LF9D3:
    LDA PPUSTATUS               ; F9D3
    BMI LF9D3                   ; F9D6
LF9D8:
    LDA PPUSTATUS               ; F9D8
    BPL LF9D8                   ; F9DB
    LDA #$3F                    ; F9DD
    STA PPUADDR                 ; F9DF
    LDA #$00                    ; F9E2
    STA PPUADDR                 ; F9E4
    LDX #$FF                    ; F9E7
LF9E9:
    LDA #$3F                    ; F9E9
    STA PPUDATA                 ; F9EB
    DEX                         ; F9EE
    BPL LF9E9                   ; F9EF
    TYA                         ; F9F1
    PHA                         ; F9F2
    LDA LF9AB,Y                 ; F9F3
    PHA                         ; F9F6
    LDA LF9AC,Y                 ; F9F7
    PHA                         ; F9FA
    LDA LF9AD,Y                 ; F9FB
    PHA                         ; F9FE
    LDA LF9AE,Y                 ; F9FF
    PHA                         ; FA02
    LDA LF9AF,Y                 ; FA03
    PHA                         ; FA06
    LDA LF9B0,Y                 ; FA07
    PHA                         ; FA0A
    LDX #$00                    ; FA0B
LFA0D:
    LDA LFA1F,X                 ; FA0D
    STA $0100,X                 ; FA10
    INX                         ; FA13
    TXA                         ; FA14
    CLC                         ; FA15
    ADC #$1F                    ; FA16
    CMP #$4B                    ; FA18
    BNE LFA0D                   ; FA1A
    JMP $0100                   ; FA1C
LFA1F:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$A2,$00,$A9,$F8,$9D,$00,$02,$E8,$E8,$E8,$E8,$E0,$00,$D0,$F3
    .byte $A9,$02,$8D,$14,$40,$60
BlackOutPalette:
    LDA #$00                    ; FA95
    STA $0C                     ; FA97
    LDA #$03                    ; FA99
    STA $0D                     ; FA9B
    LDA #$7F                    ; FA9D
    STA $0E                     ; FA9F
    LDA #$00                    ; FAA1
    STA $0F                     ; FAA3
    LDX #$0F                    ; FAA5
    JSR FillMemory              ; FAA7
    LDA #$7F                    ; FAAA
    STA $0E                     ; FAAC
    LDA #$00                    ; FAAE
    STA $0F                     ; FAB0
    LDX #$00                    ; FAB2
    JSR FillMemory              ; FAB4
    JSR WaitVBlankStart         ; FAB7
    JSR UploadPaletteDma        ; FABA
    RTS                         ; FABD
RotateOamOffset:
; $4F = ($4F + $4C) & $FC, $4E = $4F - $C4
    LDA $4F                     ; FABE
    CLC                         ; FAC0
    ADC #$4C                    ; FAC1
    AND #$FC                    ; FAC3
    STA $4F                     ; FAC5
    SEC                         ; FAC7
    SBC #$C4                    ; FAC8
    STA $4E                     ; FACA
    RTS                         ; FACC
LFACD:
    RTS                         ; FACD
    .byte $A5,$45,$C9,$40,$B0,$F9,$A5,$41,$38,$E5,$50,$85,$46,$A5,$42,$E5
    .byte $51,$85,$47,$A5,$43,$38,$E5,$52,$85,$48,$A5,$44,$E5,$53,$85,$49
DrawMetasprite:
    LDA $40                     ; FAEE
    ASL A                       ; FAF0
    TAY                         ; FAF1
    LDA $8000,Y                 ; FAF2
    STA $06                     ; FAF5
    LDA $8001,Y                 ; FAF7
    STA $07                     ; FAFA
    LDY #$00                    ; FAFC
LFAFE:
    LDX $4E                     ; FAFE
    LDA ($06),Y                 ; FB00
    CMP #$80                    ; FB02
    BEQ LFACD                   ; FB04
    BCS LFB21                   ; FB06
    LDA $48                     ; FB08
    CLC                         ; FB0A
    ADC ($06),Y                 ; FB0B
    STA $4C                     ; FB0D
    LDA $49                     ; FB0F
    ADC #$00                    ; FB11
    BNE LFB34                   ; FB13
    LDA $4C                     ; FB15
    CMP #$F0                    ; FB17
    BCC LFB1E                   ; FB19
    JMP LFB34                   ; FB1B
LFB1E:
    JMP LFB62                   ; FB1E
LFB21:
    LDA $48                     ; FB21
    CLC                         ; FB23
    ADC ($06),Y                 ; FB24
    STA $4C                     ; FB26
    LDA $49                     ; FB28
    ADC #$FF                    ; FB2A
    BNE LFB34                   ; FB2C
    LDA $4C                     ; FB2E
    CMP #$F0                    ; FB30
    BCC LFB1E                   ; FB32
LFB34:
    INY                         ; FB34
    INY                         ; FB35
    INY                         ; FB36
    INY                         ; FB37
    JMP LFAFE                   ; FB38
LFB3B:
    STA $0200,X                 ; FB3B
    DEX                         ; FB3E
    DEY                         ; FB3F
    LDA ($06),Y                 ; FB40
    STA $0200,X                 ; FB42
    DEY                         ; FB45
    DEX                         ; FB46
    LDA ($06),Y                 ; FB47
    STA $0200,X                 ; FB49
    INY                         ; FB4C
    INY                         ; FB4D
    INY                         ; FB4E
    LDA $4E                     ; FB4F
    CLC                         ; FB51
    ADC #$C4                    ; FB52
    STA $4E                     ; FB54
    LDA $45                     ; FB56
    CLC                         ; FB58
    ADC #$01                    ; FB59
    STA $45                     ; FB5B
    CMP #$40                    ; FB5D
    BNE LFAFE                   ; FB5F
    RTS                         ; FB61
LFB62:
    LDA $4C                     ; FB62
    STA $0200,X                 ; FB64
    INX                         ; FB67
    INX                         ; FB68
    INX                         ; FB69
    INY                         ; FB6A
    INY                         ; FB6B
    INY                         ; FB6C
    LDA ($06),Y                 ; FB6D
    STA $4A                     ; FB6F
    CMP #$80                    ; FB71
    BCS LFB8B                   ; FB73
    LDA $46                     ; FB75
    CLC                         ; FB77
    ADC ($06),Y                 ; FB78
    STA $4A                     ; FB7A
    LDA $47                     ; FB7C
    ADC #$00                    ; FB7E
    BNE LFB9E                   ; FB80
    LDA $4A                     ; FB82
    CMP #$F9                    ; FB84
    BCC LFB3B                   ; FB86
    JMP LFB9E                   ; FB88
LFB8B:
    LDA $46                     ; FB8B
    CLC                         ; FB8D
    ADC ($06),Y                 ; FB8E
    STA $4A                     ; FB90
    LDA $47                     ; FB92
    ADC #$FF                    ; FB94
    BNE LFB9E                   ; FB96
    LDA $4A                     ; FB98
    CMP #$F9                    ; FB9A
    BCC LFB3B                   ; FB9C
LFB9E:
    INY                         ; FB9E
    JMP LFAFE                   ; FB9F
LFBA2:
    RTS                         ; FBA2
HideUnusedSprites:
    LDA $45                     ; FBA3
    CMP #$40                    ; FBA5
    BCS LFBA2                   ; FBA7
    LDX $4E                     ; FBA9
    LDA #$F8                    ; FBAB
    STA $0200,X                 ; FBAD
    LDA $4E                     ; FBB0
    CLC                         ; FBB2
    ADC #$C4                    ; FBB3
    STA $4E                     ; FBB5
    LDA $45                     ; FBB7
    CLC                         ; FBB9
    ADC #$01                    ; FBBA
    STA $45                     ; FBBC
    JMP HideUnusedSprites       ; FBBE
ReadPads:
    LDX #$00                    ; FBC1
    LDA #$00                    ; FBC3
    STA $21,X                   ; FBC5
    JSR ReadPad                 ; FBC7
    LDA $25,X                   ; FBCA
    EOR $21,X                   ; FBCC
    AND $21,X                   ; FBCE
    STA $23,X                   ; FBD0
    LDA $21,X                   ; FBD2
    STA $25,X                   ; FBD4
    LDX #$01                    ; FBD6
    LDA #$00                    ; FBD8
    STA $21,X                   ; FBDA
    JSR ReadPad                 ; FBDC
    LDA $25,X                   ; FBDF
    EOR $21,X                   ; FBE1
    AND $21,X                   ; FBE3
    STA $23,X                   ; FBE5
    LDA $21,X                   ; FBE7
    STA $25,X                   ; FBE9
    LDA $21                     ; FBEB
    ORA $22                     ; FBED
    STA $21                     ; FBEF
    STA $22                     ; FBF1
    LDA $25                     ; FBF3
    ORA $26                     ; FBF5
    STA $25                     ; FBF7
    STA $26                     ; FBF9
    LDA $23                     ; FBFB
    ORA $24                     ; FBFD
    STA $23                     ; FBFF
    STA $24                     ; FC01
    RTS                         ; FC03
ReadPad:
    LDA #$01                    ; FC04
    STA JOY1                    ; FC06
    LDA #$00                    ; FC09
    STA JOY1                    ; FC0B
    LDY #$08                    ; FC0E
LFC10:
    LDA JOY1,X                  ; FC10
    LSR A                       ; FC13
    ROL $21,X                   ; FC14
    AND #$01                    ; FC16
    ORA $21,X                   ; FC18
    STA $21,X                   ; FC1A
    DEY                         ; FC1C
    BNE LFC10                   ; FC1D
    RTS                         ; FC1F
WaitVBlankStart:
    LDA PPUSTATUS               ; FC20
    BMI WaitVBlankStart         ; FC23
LFC25:
    LDA PPUSTATUS               ; FC25
    BPL LFC25                   ; FC28
    RTS                         ; FC2A
WaitFrame:
    LDA $33                     ; FC2B
    BNE WaitFrame               ; FC2D
    RTS                         ; FC2F
UploadPaletteNow:
    JSR WaitVBlankStart         ; FC30
    JSR UploadPaletteDma        ; FC33
    RTS                         ; FC36
ClearPaletteToBlack:
; only calls BlackOutPalette
    JSR BlackOutPalette         ; FC37
    RTS                         ; FC3A
    .byte $4E,$02,$05,$90,$03,$20,$45,$FD,$60
CopyToVram:
    LDA $0D                     ; FC44
    STA PPUADDR                 ; FC46
    LDA $0C                     ; FC49
    STA PPUADDR                 ; FC4B
    LDY #$00                    ; FC4E
LFC50:
    LDA ($0A),Y                 ; FC50
    STA PPUDATA                 ; FC52
    JSR IncSourcePointer        ; FC55
    LDA $0E                     ; FC58
    SEC                         ; FC5A
    SBC #$01                    ; FC5B
    STA $0E                     ; FC5D
    LDA $0F                     ; FC5F
    SBC #$00                    ; FC61
    STA $0F                     ; FC63
    BCS LFC50                   ; FC65
    RTS                         ; FC67
    .byte $A0,$00,$B1,$0A,$18,$65,$10,$91,$0C,$20,$87,$FC,$20,$8E,$FC,$A5
    .byte $0E,$38,$E9,$01,$85,$0E,$A5,$0F,$E9,$00,$85,$0F,$B0,$E4,$60
IncSourcePointer:
    INC $0A                     ; FC87
    BNE LFC8D                   ; FC89
    INC $0B                     ; FC8B
LFC8D:
    RTS                         ; FC8D
IncDestPointer:
    INC $0C                     ; FC8E
    BNE LFC94                   ; FC90
    INC $0D                     ; FC92
LFC94:
    RTS                         ; FC94
FillMemory:
    LDY #$00                    ; FC95
LFC97:
    TXA                         ; FC97
    STA ($0C),Y                 ; FC98
    JSR IncDestPointer          ; FC9A
    LDA $0E                     ; FC9D
    SEC                         ; FC9F
    SBC #$01                    ; FCA0
    STA $0E                     ; FCA2
    LDA $0F                     ; FCA4
    SBC #$00                    ; FCA6
    STA $0F                     ; FCA8
    BCS LFC97                   ; FCAA
    RTS                         ; FCAC
IncPointer06:
; $06/$07 + 1
    LDA $06                     ; FCAD
    CLC                         ; FCAF
    ADC #$01                    ; FCB0
    STA $06                     ; FCB2
    LDA $07                     ; FCB4
    ADC #$00                    ; FCB6
    STA $07                     ; FCB8
    RTS                         ; FCBA
LFCBB:
    RTS                         ; FCBB
DrawVramBlockList:
; 6-byte records at ($06) (source, PPU address, count) until $FF -> CopyToVram
    LDY #$00                    ; FCBC
LFCBE:
    LDA ($06),Y                 ; FCBE
    CMP #$FF                    ; FCC0
    BEQ LFCBB                   ; FCC2
    JSR IncPointer06            ; FCC4
    LDA ($06),Y                 ; FCC7
    STA $0A                     ; FCC9
    JSR IncPointer06            ; FCCB
    LDA ($06),Y                 ; FCCE
    STA $0B                     ; FCD0
    JSR IncPointer06            ; FCD2
    LDA ($06),Y                 ; FCD5
    STA $0C                     ; FCD7
    JSR IncPointer06            ; FCD9
    LDA ($06),Y                 ; FCDC
    STA $0D                     ; FCDE
    JSR IncPointer06            ; FCE0
    LDA ($06),Y                 ; FCE3
    STA $0E                     ; FCE5
    JSR IncPointer06            ; FCE7
    LDA ($06),Y                 ; FCEA
    STA $0F                     ; FCEC
    JSR IncPointer06            ; FCEE
    JSR CopyToVram              ; FCF1
    JMP LFCBE                   ; FCF4
LFCF7:
    LDA $2C                     ; FCF7
    ORA #$08                    ; FCF9
    STA VT_CHR_VA18             ; FCFB
    RTS                         ; FCFE
LFCFF:
    LDA $2C                     ; FCFF
    AND #$F7                    ; FD01
    STA VT_CHR_VA18             ; FD03
    RTS                         ; FD06
LoadChrBankList:
; (register, bank) pairs at ($06): bank + 2 * $2D to $2016/$2017/$2012-$2015 (table $FD39); $FF sets and $FE clears $2018 bit 3
    LDY #$00                    ; FD07
LFD09:
    LDA $2D                     ; FD09
    STA $2F                     ; FD0B
    LDA ($06),Y                 ; FD0D
    CMP #$FF                    ; FD0F
    BEQ LFCF7                   ; FD11
    CMP #$FE                    ; FD13
    BEQ LFCFF                   ; FD15
    ASL $2F                     ; FD17
    ASL A                       ; FD19
    TAX                         ; FD1A
    LDA LFD39,X                 ; FD1B
    STA $08                     ; FD1E
    LDA LFD3A,X                 ; FD20
    STA $09                     ; FD23
    INY                         ; FD25
    LDA ($06),Y                 ; FD26
    PHA                         ; FD28
    TYA                         ; FD29
    TAX                         ; FD2A
    LDY #$00                    ; FD2B
    PLA                         ; FD2D
    CLC                         ; FD2E
    ADC $2F                     ; FD2F
    STA ($08),Y                 ; FD31
    TXA                         ; FD33
    TAY                         ; FD34
    INY                         ; FD35
    JMP LFD09                   ; FD36
LFD39:
    .byte $16
LFD3A:
    .byte $20,$17,$20,$12,$20,$13,$20,$14,$20,$15,$20
UploadPaletteDma:
    LDA #$0F                    ; FD45
    STA VT_DMACTRL              ; FD47
    LDA #$3F                    ; FD4A
    STA PPUADDR                 ; FD4C
    LDA #$00                    ; FD4F
    STA PPUADDR                 ; FD51
    LDA #$03                    ; FD54
    STA OAMDMA                  ; FD56
    LDA #$00                    ; FD59
    STA VT_DMACTRL              ; FD5B
    RTS                         ; FD5E
    .byte $A9,$0F,$8D,$34,$40,$A9,$3F,$8D,$06,$20,$A9,$01,$8D,$06,$20,$A9
    .byte $03,$8D,$14,$40,$A9,$3F,$8D,$06,$20,$A9,$FF,$8D,$06,$20,$AD,$FF
    .byte $03,$8D,$07,$20,$A9,$00,$8D,$34,$40,$60,$98,$48,$A0,$00,$B1,$0A
    .byte $A0,$03,$18,$71,$0A,$A0,$00,$91,$0A,$A0,$04,$B1,$0A,$A0,$01,$71
    .byte $0A,$91,$0A,$A0,$04,$B1,$0A,$10,$05,$A9,$FF,$4C,$AF,$FD,$A9,$00
    .byte $A0,$02,$71,$0A,$91,$0A,$68,$A8,$60,$A9,$70,$38,$E5,$70,$85,$0A
    .byte $A9,$00,$85,$0B,$85,$0D,$A9,$68,$85,$0C,$A9,$07,$85,$0E,$A9,$00
    .byte $85,$0F,$A9,$00,$85,$10,$20,$68,$FC,$A5,$71,$C9,$02,$F0,$01,$60
    .byte $A2,$00,$B5,$68,$D0,$0A,$E8,$E4,$70,$D0,$F7,$A9,$30,$85,$68,$60
    .byte $8A,$48,$85,$0E,$18,$69,$68,$85,$0A,$A9,$00,$85,$0B,$A9,$68,$85
    .byte $0C,$A9,$00,$85,$0D,$A5,$70,$18,$E5,$0E,$85,$0E,$A9,$00,$85,$0F
    .byte $A9,$30,$85,$10,$20,$68,$FC,$68,$85,$0E,$F0,$09,$C6,$0E,$A2,$00
    .byte $86,$0F,$20,$95,$FC,$60,$A5,$71,$F0,$05,$C9,$01,$F0,$10,$60,$A2
    .byte $00,$B5,$68,$18,$69,$30,$95,$68,$E8,$E4,$70,$D0,$F4,$60,$A0,$00
    .byte $A2,$00,$B5,$68,$D0,$0E,$C0,$01,$F0,$0A,$E4,$70,$F0,$06,$E8,$E4
    .byte $70,$D0,$EF,$60,$18,$69,$30,$95,$68,$A0,$01,$4C,$4D,$FE,$60,$A9
    .byte $68,$85,$0A,$A9,$00,$85,$0B,$A5,$72,$85,$0D,$A5,$73,$85,$0C,$A5
    .byte $70,$85,$0E,$C6,$0E,$A9,$00,$85,$0F,$20,$44,$FC,$60
    LDA #$10                    ; FE7C
    STA $64                     ; FE7E
    LDA #$27                    ; FE80
    STA $65                     ; FE82
    JSR Divide32by16            ; FE84
    LDA $66                     ; FE87
    STA $6C                     ; FE89
    LDA $67                     ; FE8B
    STA $6D                     ; FE8D
    LDA #$E8                    ; FE8F
    STA $64                     ; FE91
    LDA #$03                    ; FE93
    STA $65                     ; FE95
    JSR Divide32by16            ; FE97
    LDA $60                     ; FE9A
    STA $68                     ; FE9C
    JSR CopyWord66ToDividend    ; FE9E
    LDA #$64                    ; FEA1
    STA $64                     ; FEA3
    LDA #$00                    ; FEA5
    STA $65                     ; FEA7
    JSR Divide32by16            ; FEA9
    LDA $60                     ; FEAC
    STA $69                     ; FEAE
    JSR CopyWord66ToDividend    ; FEB0
    LDA #$0A                    ; FEB3
    STA $64                     ; FEB5
    LDA #$00                    ; FEB7
    STA $65                     ; FEB9
    JSR Divide32by16            ; FEBB
    LDA $60                     ; FEBE
    STA $6A                     ; FEC0
    LDA $66                     ; FEC2
    STA $6B                     ; FEC4
    LDA #$00                    ; FEC6
    STA $62                     ; FEC8
    STA $63                     ; FECA
    LDA $6C                     ; FECC
    STA $60                     ; FECE
    LDA $6D                     ; FED0
    STA $61                     ; FED2
    LDA #$E8                    ; FED4
    STA $64                     ; FED6
    LDA #$03                    ; FED8
    STA $65                     ; FEDA
    JSR Divide32by16            ; FEDC
    LDA $60                     ; FEDF
    STA $6C                     ; FEE1
    JSR CopyWord66ToDividend    ; FEE3
    LDA #$64                    ; FEE6
    STA $64                     ; FEE8
    LDA #$00                    ; FEEA
    STA $65                     ; FEEC
    JSR Divide32by16            ; FEEE
    LDA $60                     ; FEF1
    STA $6D                     ; FEF3
    JSR CopyWord66ToDividend    ; FEF5
    LDA #$0A                    ; FEF8
    STA $64                     ; FEFA
    LDA #$00                    ; FEFC
    STA $65                     ; FEFE
    JSR Divide32by16            ; FF00
    LDA $60                     ; FF03
    STA $6E                     ; FF05
    LDA $66                     ; FF07
    STA $6F                     ; FF09
    RTS                         ; FF0B
CopyWord66ToDividend:
; $66/$67 -> $60/$61, $62/$63 = 0 (used only by the number routine around $FE84)
    LDA #$00                    ; FF0C
    STA $62                     ; FF0E
    STA $63                     ; FF10
    LDA $66                     ; FF12
    STA $60                     ; FF14
    LDA $67                     ; FF16
    STA $61                     ; FF18
    RTS                         ; FF1A
Divide32by16:
    LDA #$00                    ; FF1B
    STA $68                     ; FF1D
    STA $69                     ; FF1F
    LDX #$20                    ; FF21
    CLC                         ; FF23
    ROL $60                     ; FF24
    ROL $61                     ; FF26
    ROL $62                     ; FF28
    ROL $63                     ; FF2A
LFF2C:
    ROL $68                     ; FF2C
    ROL $69                     ; FF2E
    BCS LFF42                   ; FF30
    LDA $69                     ; FF32
    CMP $65                     ; FF34
    BEQ LFF3C                   ; FF36
    BCC LFF4F                   ; FF38
    BCS LFF42                   ; FF3A
LFF3C:
    LDA $68                     ; FF3C
    CMP $64                     ; FF3E
    BCC LFF4F                   ; FF40
LFF42:
    LDA $68                     ; FF42
    SBC $64                     ; FF44
    STA $68                     ; FF46
    LDA $69                     ; FF48
    SBC $65                     ; FF4A
    STA $69                     ; FF4C
    SEC                         ; FF4E
LFF4F:
    ROL $60                     ; FF4F
    ROL $61                     ; FF51
    ROL $62                     ; FF53
    ROL $63                     ; FF55
    DEX                         ; FF57
    BNE LFF2C                   ; FF58
    RTS                         ; FF5A
Multiply8x8To68:
; $60 times $64 -> $68/$69 (shift-and-add)
    LDA #$00                    ; FF5B
    STA $68                     ; FF5D
    LDX #$08                    ; FF5F
LFF61:
    LSR $60                     ; FF61
    BCC LFF68                   ; FF63
    CLC                         ; FF65
    ADC $64                     ; FF66
LFF68:
    ROR A                       ; FF68
    ROR $68                     ; FF69
    DEX                         ; FF6B
    BNE LFF61                   ; FF6C
    STA $69                     ; FF6E
    RTS                         ; FF70
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr NMI                   ; FFFA
    .addr RESET                 ; FFFC
    .addr IRQ                   ; FFFE
