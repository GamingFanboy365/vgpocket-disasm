; Earth'sstarfighter -- bank $05F, file $0BE000-$0BFFFF, CPU $E000-$FFFF
; code 6765 bytes, CPU data 534, graphics 0, untouched 1277
.segment "BANK_05F"

CountDownWaitTimer:
; 16-bit $063B/$063C minus 1; $063D = 1 once it is zero
    LDA WaitTimer               ; E000
    ORA WaitTimer+1             ; E003
    BEQ LE01F                   ; E006
    LDA WaitTimer               ; E008
    SEC                         ; E00B
    SBC #$01                    ; E00C
    STA WaitTimer               ; E00E
    LDA WaitTimer+1             ; E011
    SBC #$00                    ; E014
    STA WaitTimer+1             ; E016
    LDA #$00                    ; E019
    STA WaitTimerDone           ; E01B
    RTS                         ; E01E
LE01F:
    LDA #$01                    ; E01F
    STA WaitTimerDone           ; E021
    RTS                         ; E024
InitRoundVariables:
; scroll Y $52/$53 = $1EF0, player X $0651 = $80, Y $0653 = $CC, clears the round flags $0631-$065B, then $DBF6 and LoadPlayerScoreDigits
    JSR ClearAllObjectSlots     ; E025
    LDA #$1E                    ; E028
    STA ScrollYPos+1            ; E02A
    LDA #$F0                    ; E02C
    STA ScrollYPos              ; E02E
    LDA #$CC                    ; E030
    STA PlayerY                 ; E032
    LDA #$80                    ; E035
    STA PlayerX                 ; E037
    LDA #$00                    ; E03A
    STA PlayerXHi               ; E03C
    STA PlayerYHi               ; E03F
    LDA #$00                    ; E042
    STA ForwardShots            ; E044
    STA LeftShots               ; E047
    STA RightShots              ; E04A
    STA BombSlots               ; E04D
    STA BombSlots+1             ; E050
    LDA #$03                    ; E053
    STA PlayerFlags             ; E055
    LDA #$06                    ; E058
    STA PlayerSize              ; E05A
    LDA #$00                    ; E05D
    STA GameOver                ; E05F
    STA PauseLocked             ; E062
    STA IntroDone               ; E065
    STA Player1Over             ; E068
    STA DemoInputIndex          ; E06B
    STA DemoInputTimer          ; E06E
    STA PauseBlink              ; E071
    LDA #$07                    ; E074
    STA PlayerState             ; E076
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
    LDA DemoIdleFlag            ; E08A
    CMP #$01                    ; E08D
    BEQ LE09B                   ; E08F
    LDA DemoMode                ; E091
    CMP #$01                    ; E094
    BNE LE09B                   ; E096
    JMP ExitDemoToSelect        ; E098
LE09B:
    LDA PlayerFlags             ; E09B
    CMP #$13                    ; E09E
    BEQ LE089                   ; E0A0
    LDA PlayerX                 ; E0A2
    CLC                         ; E0A5
    ADC PlayerSpeed             ; E0A6
    CMP #$E8                    ; E0A9
    BCS LE089                   ; E0AB
    STA PlayerX                 ; E0AD
    RTS                         ; E0B0
LE0B1:
    RTS                         ; E0B1
MovePlayerLeft:
; player X $0651 -= speed $0656, at least $18; not while $065C = $13
    LDA DemoIdleFlag            ; E0B2
    CMP #$01                    ; E0B5
    BEQ LE0C3                   ; E0B7
    LDA DemoMode                ; E0B9
    CMP #$01                    ; E0BC
    BNE LE0C3                   ; E0BE
    JMP ExitDemoToSelect        ; E0C0
LE0C3:
    LDA PlayerFlags             ; E0C3
    CMP #$13                    ; E0C6
    BEQ LE0B1                   ; E0C8
    LDA PlayerX                 ; E0CA
    SEC                         ; E0CD
    SBC PlayerSpeed             ; E0CE
    CMP #$18                    ; E0D1
    BCC LE0B1                   ; E0D3
    STA PlayerX                 ; E0D5
    RTS                         ; E0D8
LE0D9:
    RTS                         ; E0D9
MovePlayerUp:
; player Y $0653 -= speed $0656, at least $20; not while $065C = $13
    LDA DemoIdleFlag            ; E0DA
    CMP #$01                    ; E0DD
    BEQ LE0EB                   ; E0DF
    LDA DemoMode                ; E0E1
    CMP #$01                    ; E0E4
    BNE LE0EB                   ; E0E6
    JMP ExitDemoToSelect        ; E0E8
LE0EB:
    LDA PlayerFlags             ; E0EB
    CMP #$13                    ; E0EE
    BEQ LE0D9                   ; E0F0
    LDA PlayerY                 ; E0F2
    SEC                         ; E0F5
    SBC PlayerSpeed             ; E0F6
    CMP #$20                    ; E0F9
    BCC LE0D9                   ; E0FB
    STA PlayerY                 ; E0FD
    RTS                         ; E100
LE101:
    RTS                         ; E101
MovePlayerDown:
; player Y $0653 += speed $0656, below $CC; not while $065C = $13
    LDA DemoIdleFlag            ; E102
    CMP #$01                    ; E105
    BEQ LE113                   ; E107
    LDA DemoMode                ; E109
    CMP #$01                    ; E10C
    BNE LE113                   ; E10E
    JMP ExitDemoToSelect        ; E110
LE113:
    LDA PlayerFlags             ; E113
    CMP #$13                    ; E116
    BEQ LE101                   ; E118
    LDA PlayerY                 ; E11A
    CLC                         ; E11D
    ADC PlayerSpeed             ; E11E
    CMP #$CC                    ; E121
    BCS LE101                   ; E123
    STA PlayerY                 ; E125
    RTS                         ; E128
LE129:
    JSR PlayRoundMusic          ; E129
    RTS                         ; E12C
PauseGame:
; Start pressed: unless game over ($062E) or $0646; in the demo ExitDemoToSelect; else a loop of WaitFrame/ReadPads drawing the frozen scene and DrawPauseMessage until Start is pressed again, then PlayRoundMusic
    LDA GameOver                ; E12D
    BNE LE129                   ; E130
    LDA PauseLocked             ; E132
    BNE LE129                   ; E135
    LDA DemoIdleFlag            ; E137
    CMP #$01                    ; E13A
    BEQ LE14D                   ; E13C
    LDA DemoMode                ; E13E
    CMP #$01                    ; E141
    BNE LE14D                   ; E143
    JMP ExitDemoToSelect        ; E145
; data region $0BE148-$0BE14C (unused): never-run code from $E148 (after the JMP at $E145): LDA #$FE, STA $0ECD (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives $E148, and no decoded code branches into it
    .byte $A9,$FE,$8D,$CD,$0E
LE14D:
    JSR WaitFrame               ; E14D
    LDA #$01                    ; E150
    STA FrameReady              ; E152
    JSR ReadPads                ; E154
    LDX CurrentPlayer           ; E157
    DEX                         ; E15A
    LDA PadPressed12,X          ; E15B
    AND #$10                    ; E15D
    BNE LE129                   ; E15F
    LDA #$00                    ; E161
    STA SpriteCount             ; E163
    STA ClearedAtFrameStart     ; E165
    JSR RotateOamOffset         ; E168
    JSR DrawStatusBarFrame      ; E16B
    JSR DrawPlayer              ; E16E
    JSR DrawAllObjects          ; E171
    JSR DrawPauseMessage        ; E174
    JSR HideUnusedSprites       ; E177
    JMP LE14D                   ; E17A
DrawPauseMessage:
; toggles $0644 each frame; metasprite $48 + $0644 at X $80, Y $70
    LDA PauseBlink              ; E17D
    EOR #$01                    ; E180
    STA PauseBlink              ; E182
    JSR ResetBank8000           ; E185
    LDA #$80                    ; E188
    STA MetaspriteX             ; E18A
    LDA #$70                    ; E18C
    STA MetaspriteY             ; E18E
    LDA PauseBlink              ; E190
    CLC                         ; E193
    ADC #$48                    ; E194
    STA MetaspriteNumber        ; E196
    JSR DrawMetasprite          ; E198
    JSR MapRoundBank            ; E19B
    RTS                         ; E19E
BuildStatusBarDigits:
; player number $0401, lives $0402/$0403 and score digits $063F-$0643 (+$0F) into the status bar buffer $0701-$0721
    LDA CurrentPlayer           ; E19F
    CLC                         ; E1A2
    ADC #$0F                    ; E1A3
    STA StatusBarSprites+1      ; E1A5
    LDY CurrentPlayer           ; E1A8
    LDA CurrentPlayer,Y         ; E1AB
    CLC                         ; E1AE
    ADC #$0F                    ; E1AF
    STA StatusBarSprites+33     ; E1B1
    LDA ScoreDigits+4           ; E1B4
    CLC                         ; E1B7
    ADC #$0F                    ; E1B8
    STA StatusBarSprites+9      ; E1BA
    LDA ScoreDigits+3           ; E1BD
    CLC                         ; E1C0
    ADC #$0F                    ; E1C1
    STA StatusBarSprites+13     ; E1C3
    LDA ScoreDigits+2           ; E1C6
    CLC                         ; E1C9
    ADC #$0F                    ; E1CA
    STA StatusBarSprites+17     ; E1CC
    LDA ScoreDigits+1           ; E1CF
    CLC                         ; E1D2
    ADC #$0F                    ; E1D3
    STA StatusBarSprites+21     ; E1D5
    LDA ScoreDigits             ; E1D8
    CLC                         ; E1DB
    ADC #$0F                    ; E1DC
    STA StatusBarSprites+25     ; E1DE
    RTS                         ; E1E1
AddFiftyPoints:
; adds 5 to the tens digit $0640, carrying into $0641-$0643
    LDA ScoreDigits+1           ; E1E2
    CLC                         ; E1E5
    ADC #$05                    ; E1E6
    CMP #$0A                    ; E1E8
    BEQ LE1F0                   ; E1EA
    STA ScoreDigits+1           ; E1EC
    RTS                         ; E1EF
LE1F0:
    LDA #$00                    ; E1F0
    STA ScoreDigits+1           ; E1F2
    LDA ScoreDigits+2           ; E1F5
    CLC                         ; E1F8
    ADC #$01                    ; E1F9
    CMP #$0A                    ; E1FB
    BEQ LE203                   ; E1FD
    STA ScoreDigits+2           ; E1FF
    RTS                         ; E202
LE203:
    LDA #$00                    ; E203
    STA ScoreDigits+2           ; E205
    LDA ScoreDigits+3           ; E208
    CLC                         ; E20B
    ADC #$01                    ; E20C
    CMP #$0A                    ; E20E
    BEQ LE216                   ; E210
    STA ScoreDigits+3           ; E212
    RTS                         ; E215
LE216:
    LDA #$00                    ; E216
    STA ScoreDigits+3           ; E218
    LDA ScoreDigits+4           ; E21B
    CLC                         ; E21E
    ADC #$01                    ; E21F
    STA ScoreDigits+4           ; E221
    STA ScoreDigits+4           ; E224
    RTS                         ; E227
LE228:
    RTS                         ; E228
RunRoundIntro:
; once per round ($0631): draws the intro message (DrawRoundIntroMessage) every frame; after $20 frames (CountDownWaitTimer) B pressed or A held ends it
    LDA IntroDone               ; E229
    CMP #$01                    ; E22C
    BEQ LE228                   ; E22E
    LDA #$00                    ; E230
    STA WaitTimer+1             ; E232
    LDA #$20                    ; E235
    STA WaitTimer               ; E237
    LDX #$00                    ; E23A
    LDA #$00                    ; E23C
    STA PadPressed12,X          ; E23E
    STA PadHeld12,X             ; E240
    LDX #$01                    ; E242
    LDA #$00                    ; E244
    STA PadPressed12,X          ; E246
    STA PadHeld12,X             ; E248
LE24A:
    JSR WaitFrame               ; E24A
    LDA #$01                    ; E24D
    STA FrameReady              ; E24F
    JSR CountDownWaitTimer      ; E251
    LDA WaitTimerDone           ; E254
    CMP #$00                    ; E257
    BEQ LE25E                   ; E259
    JSR ReadPads                ; E25B
LE25E:
    LDX CurrentPlayer           ; E25E
    DEX                         ; E261
    LDA PadPressed12,X          ; E262
    AND #$40                    ; E264
    BEQ LE26B                   ; E266
    JMP LE459                   ; E268
LE26B:
    LDX CurrentPlayer           ; E26B
    DEX                         ; E26E
    LDA PadHeld12,X             ; E26F
    AND #$80                    ; E271
    BEQ LE278                   ; E273
    JMP LE459                   ; E275
LE278:
    LDA #$00                    ; E278
    STA SpriteCount             ; E27A
    STA ClearedAtFrameStart     ; E27C
    JSR RotateOamOffset         ; E27F
    JSR DrawRoundIntroMessage   ; E282
    JSR HideUnusedSprites       ; E285
    LDA DivDividend+1           ; E288
    CMP #$02                    ; E28A
    BCC LE297                   ; E28C
    LDA #$00                    ; E28E
    STA DivDividend             ; E290
    STA DivDividend+1           ; E292
    JMP LE459                   ; E294
LE297:
    LDA DivDividend             ; E297
    CLC                         ; E299
    ADC #$01                    ; E29A
    STA DivDividend             ; E29C
    LDA DivDividend+1           ; E29E
    ADC #$00                    ; E2A0
    STA DivDividend+1           ; E2A2
    JMP LE24A                   ; E2A4
DrawRoundIntroMessage:
; jumps through a table by player $0401, then by round $0601; draws metasprites $37/$38 and $4A at X $70 with DrawMetasprite
    LDA CurrentPlayer           ; E2A7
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
; data region $0BE2BD-$0BE2BD (table): bank 05F $E2BD: low byte of entry 0 ($E2C1, player 1) of the two-word jump table $E2BD, read by LDA $E2BD,Y at $E2AF in DrawRoundIntroMessage $E2A7 with Y = (CurrentPlayer - 1) * 2; a traced run of Earth'sstarfighter reads it there with Y = 0
    .addr LE2C1                 ; E2BD
    .addr LE38D                 ; E2BF
LE2C1:
    LDA Round                   ; E2C1
    ASL A                       ; E2C4
    TAY                         ; E2C5
    LDA LE2D4,Y                 ; E2C6
    STA $06                     ; E2C9
    LDA LE2D4+1,Y               ; E2CB
    STA $07                     ; E2CE
    JSR JumpIndirect06          ; E2D0
    RTS                         ; E2D3
LE2D4:
; data region $0BE2D4-$0BE2D4 (table): bank 05F $E2D4: low byte of entry 0 ($E2DE, round 0) of the player 1 round-intro jump table $E2D4, read by LDA $E2D4,Y at $E2C6 with Y = Round * 2; a traced run of Earth'sstarfighter reads it there with Y = 0
    .addr LE2DE                 ; E2D4
    .addr LE301                 ; E2D6
    .addr LE324                 ; E2D8
    .addr LE347                 ; E2DA
; data region $0BE2DC-$0BE2DD (unused): entry 4 of the round-intro table LE2D4 (Y = Round*2, rounds 0-3)
    .addr LE36A                 ; E2DC
LE2DE:
    JSR ResetBank8000           ; E2DE
    LDA #$70                    ; E2E1
    STA MetaspriteX             ; E2E3
    STA MetaspriteY             ; E2E5
    LDA #$37                    ; E2E7
    STA MetaspriteNumber        ; E2E9
    JSR DrawMetasprite          ; E2EB
    LDA #$70                    ; E2EE
    STA MetaspriteX             ; E2F0
    LDA #$60                    ; E2F2
    STA MetaspriteY             ; E2F4
    LDA #$4A                    ; E2F6
    STA MetaspriteNumber        ; E2F8
    JSR DrawMetasprite          ; E2FA
    JSR MapRoundBank            ; E2FD
    RTS                         ; E300
LE301:
    JSR ResetBank8000           ; E301
    LDA #$70                    ; E304
    STA MetaspriteX             ; E306
    STA MetaspriteY             ; E308
    LDA #$37                    ; E30A
    STA MetaspriteNumber        ; E30C
    JSR DrawMetasprite          ; E30E
    LDA #$70                    ; E311
    STA MetaspriteX             ; E313
    LDA #$60                    ; E315
    STA MetaspriteY             ; E317
    LDA #$4B                    ; E319
    STA MetaspriteNumber        ; E31B
    JSR DrawMetasprite          ; E31D
    JSR MapRoundBank            ; E320
    RTS                         ; E323
LE324:
    JSR ResetBank8000           ; E324
    LDA #$70                    ; E327
    STA MetaspriteX             ; E329
    STA MetaspriteY             ; E32B
    LDA #$37                    ; E32D
    STA MetaspriteNumber        ; E32F
    JSR DrawMetasprite          ; E331
    LDA #$70                    ; E334
    STA MetaspriteX             ; E336
    LDA #$60                    ; E338
    STA MetaspriteY             ; E33A
    LDA #$4C                    ; E33C
    STA MetaspriteNumber        ; E33E
    JSR DrawMetasprite          ; E340
    JSR MapRoundBank            ; E343
    RTS                         ; E346
LE347:
    JSR ResetBank8000           ; E347
    LDA #$70                    ; E34A
    STA MetaspriteX             ; E34C
    STA MetaspriteY             ; E34E
    LDA #$37                    ; E350
    STA MetaspriteNumber        ; E352
    JSR DrawMetasprite          ; E354
    LDA #$70                    ; E357
    STA MetaspriteX             ; E359
    LDA #$60                    ; E35B
    STA MetaspriteY             ; E35D
    LDA #$4D                    ; E35F
    STA MetaspriteNumber        ; E361
    JSR DrawMetasprite          ; E363
    JSR MapRoundBank            ; E366
    RTS                         ; E369
LE36A:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$37,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9
; data region $0BE383-$0BE38C (unused): tail of the round-4 intro handler LE36A (LDA #$4E / STA $40 / JSR $FAEE / JSR $EDAB...): reached only through the round 4 entries of LE2D4/LE3A0, which are never read (Round is 0-3)
    .byte $4E,$85,$40,$20,$EE,$FA,$20,$AB,$ED,$60
LE38D:
    LDA Round                   ; E38D
    ASL A                       ; E390
    TAY                         ; E391
    LDA LE3A0,Y                 ; E392
    STA $06                     ; E395
    LDA LE3A0+1,Y               ; E397
    STA $07                     ; E39A
    JSR JumpIndirect06          ; E39C
    RTS                         ; E39F
LE3A0:
; data region $0BE3A0-$0BE3A0 (table): bank 05F $E3A0: low byte of entry 0 ($E3AA, round 0) of the player 2 round-intro jump table $E3A0 (entries 1-3 are the table line at $0BE3A2), read by LDA $E3A0,Y at $E392 with Y = Round * 2; a traced run of Earth'sstarfighter reads it there with Y = 0 (a two-player game)
    .addr LE3AA                 ; E3A0
; data region $0BE3A2-$0BE3A7 (table): LE3A0 entries 1-3 (player 2 intro handlers for rounds 1-3), read by LDA $E3A0,Y at $E392
    .addr LE3CD                 ; E3A2
    .addr LE3F0                 ; E3A4
    .addr LE413                 ; E3A6
; data region $0BE3A8-$0BE3A9 (unused): LE3A0 entry 4 (round 4): Round is 0-3
    .addr LE436                 ; E3A8
LE3AA:
    JSR ResetBank8000           ; E3AA
    LDA #$70                    ; E3AD
    STA MetaspriteX             ; E3AF
    STA MetaspriteY             ; E3B1
    LDA #$38                    ; E3B3
    STA MetaspriteNumber        ; E3B5
    JSR DrawMetasprite          ; E3B7
    LDA #$70                    ; E3BA
    STA MetaspriteX             ; E3BC
    LDA #$60                    ; E3BE
    STA MetaspriteY             ; E3C0
    LDA #$4A                    ; E3C2
    STA MetaspriteNumber        ; E3C4
    JSR DrawMetasprite          ; E3C6
    JSR MapRoundBank            ; E3C9
    RTS                         ; E3CC
LE3CD:
; data region $0BE3CD-$0BE3EF (code): bank 05F $E3CD: player 2 round intro handler for Round 1 (entry 1 of the jump table $E3A0, read at $E392/$E397 with Y = Round * 2): JSR $C083, the ship and message data, LDA #$4B / STA $40 / JSR $FAEE / JSR $EDAB / RTS
    JSR ResetBank8000           ; E3CD
    LDA #$70                    ; E3D0
    STA MetaspriteX             ; E3D2
    STA MetaspriteY             ; E3D4
    LDA #$38                    ; E3D6
    STA MetaspriteNumber        ; E3D8
    JSR DrawMetasprite          ; E3DA
    LDA #$70                    ; E3DD
    STA MetaspriteX             ; E3DF
    LDA #$60                    ; E3E1
    STA MetaspriteY             ; E3E3
    LDA #$4B                    ; E3E5
    STA MetaspriteNumber        ; E3E7
    JSR DrawMetasprite          ; E3E9
    JSR MapRoundBank            ; E3EC
    RTS                         ; E3EF
LE3F0:
; data region $0BE3F0-$0BE412 (code): bank 05F $E3F0: the same handler for Round 2 (entry 2 of $E3A0), with LDA #$4C / STA $40
    JSR ResetBank8000           ; E3F0
    LDA #$70                    ; E3F3
    STA MetaspriteX             ; E3F5
    STA MetaspriteY             ; E3F7
    LDA #$38                    ; E3F9
    STA MetaspriteNumber        ; E3FB
    JSR DrawMetasprite          ; E3FD
    LDA #$70                    ; E400
    STA MetaspriteX             ; E402
    LDA #$60                    ; E404
    STA MetaspriteY             ; E406
    LDA #$4C                    ; E408
    STA MetaspriteNumber        ; E40A
    JSR DrawMetasprite          ; E40C
    JSR MapRoundBank            ; E40F
    RTS                         ; E412
LE413:
; data region $0BE413-$0BE435 (code): bank 05F $E413: the same handler for Round 3 (entry 3 of $E3A0), with LDA #$4D / STA $40
    JSR ResetBank8000           ; E413
    LDA #$70                    ; E416
    STA MetaspriteX             ; E418
    STA MetaspriteY             ; E41A
    LDA #$38                    ; E41C
    STA MetaspriteNumber        ; E41E
    JSR DrawMetasprite          ; E420
    LDA #$70                    ; E423
    STA MetaspriteX             ; E425
    LDA #$60                    ; E427
    STA MetaspriteY             ; E429
    LDA #$4D                    ; E42B
    STA MetaspriteNumber        ; E42D
    JSR DrawMetasprite          ; E42F
    JSR MapRoundBank            ; E432
    RTS                         ; E435
LE436:
    .byte $20,$83,$C0,$A9,$70,$85,$46,$85,$48,$A9,$38,$85,$40,$20,$EE,$FA
    .byte $A9,$70,$85,$46,$A9,$60,$85,$48,$A9
; data region $0BE44F-$0BE458 (unused): tail of the player 2 round-4 intro handler (LDA #$4E ...): round 4 is never reached
    .byte $4E,$85,$40,$20,$EE,$FA,$20,$AB,$ED,$60
LE459:
    LDA #$01                    ; E459
    STA IntroDone               ; E45B
    RTS                         ; E45E
LE45F:
    RTS                         ; E45F
UpdatePlayer1GameOver:
; while $0632 is set: counts $0633/$0634 down drawing metasprite $39; at zero switches to player 2 ($0401 = 2, round 0), stops the sound and restarts Main
    LDA Player1Over             ; E460
    BEQ LE45F                   ; E463
    LDA Player1OverTimer        ; E465
    ORA Player1OverTimer+1      ; E468
    BEQ LE492                   ; E46B
    LDA Player1OverTimer        ; E46D
    SEC                         ; E470
    SBC #$01                    ; E471
    STA Player1OverTimer        ; E473
    LDA Player1OverTimer+1      ; E476
    SBC #$00                    ; E479
    STA Player1OverTimer+1      ; E47B
    JSR ResetBank8000           ; E47E
    LDA #$70                    ; E481
    STA MetaspriteX             ; E483
    STA MetaspriteY             ; E485
    LDA #$39                    ; E487
    STA MetaspriteNumber        ; E489
    JSR DrawMetasprite          ; E48B
    JSR MapRoundBank            ; E48E
    RTS                         ; E491
LE492:
    LDA #$02                    ; E492
    STA CurrentPlayer           ; E494
    LDA #$00                    ; E497
    STA ShotPower               ; E499
    STA RoundNumber             ; E49C
    STA Round                   ; E49E
    STA PlayerMetasprite        ; E4A1
    STA ScrollYPos              ; E4A4
    LDA ScrollXPos              ; E4A6
    STA PPUSCROLL               ; E4A8
    LDA ScrollYPos              ; E4AB
    STA PPUSCROLL               ; E4AD
    LDA #$00                    ; E4B0
    STA SpriteCount             ; E4B2
    JSR HideUnusedSprites       ; E4B4
    LDA #$FE                    ; E4B7
    STA SndRequest              ; E4B9
    JSR UpdateSound             ; E4BC
    LDA #$00                    ; E4BF
    STA FrameReady              ; E4C1
    LDX #$FF                    ; E4C3
    TXS                         ; E4C5
    LDA #$08                    ; E4C6
    STA PpuCtrlCopy             ; E4C8
    STA PPUCTRL                 ; E4CB
    JSR ClearPaletteToBlack     ; E4CE
    JMP Main                    ; E4D1
LE4D4:
    RTS                         ; E4D4
ReadDemoInput:
; only when $0636 = 1: any real input ends it, else feeds $21/$23 from the input table at $E52C
    LDA DemoMode                ; E4D5
    CMP #$01                    ; E4D8
    BNE LE4D4                   ; E4DA
    LDA #$00                    ; E4DC
    STA DemoIdleFlag            ; E4DE
    LDA PadHeld12               ; E4E1
    CMP #$00                    ; E4E3
    BEQ LE4EA                   ; E4E5
    JMP LE4D4                   ; E4E7
LE4EA:
    LDA PadPressed12            ; E4EA
    CMP #$00                    ; E4EC
    BEQ LE4F3                   ; E4EE
    JMP LE4D4                   ; E4F0
LE4F3:
    LDA #$01                    ; E4F3
    STA DemoIdleFlag            ; E4F5
    LDA DemoInputTimer          ; E4F8
    BNE LE50B                   ; E4FB
    LDY DemoInputIndex          ; E4FD
    INY                         ; E500
    INY                         ; E501
    STY DemoInputIndex          ; E502
    LDA LE52D,Y                 ; E505
    STA DemoInputTimer          ; E508
LE50B:
    LDA DemoInputTimer          ; E50B
    SEC                         ; E50E
    SBC #$01                    ; E50F
    STA DemoInputTimer          ; E511
    LDY DemoInputIndex          ; E514
    LDA LE52C,Y                 ; E517
    CMP #$01                    ; E51A
    BEQ LE526                   ; E51C
    CMP #$80                    ; E51E
    BEQ LE529                   ; E520
    CMP #$40                    ; E522
    BEQ LE529                   ; E524
LE526:
    STA PadHeld12               ; E526
    RTS                         ; E528
LE529:
    STA PadPressed12            ; E529
    RTS                         ; E52B
LE52C:
; data region $0BE52C-$0BE52C (unused): bank 05F $E52C: input byte ($01) of entry 0 of the demo input table $E52C (2-byte input/timer entries), read only by LDA $E52C,Y at $E517 with Y = DemoInputIndex; the index and DemoInputTimer are both cleared at $E06B/$E06E, so the first call takes the timer-zero path at $E4FD, which adds 2 to the index (INY / INY / STY at $E500-$E502) before any read, and the index never goes down (its only stores are $E06B and $E502), so Y is 2 or more at $E517; the timer byte of the same entry is the unused region at $0BE52D; its CPU-read flag alone is the discarded read after the RTS at $E52B
    .byte $01
LE52D:
; data region $0BE52D-$0BE52D (unused): timer byte of demo input entry 0: DemoInputIndex is set to 0 at $E06B and raised by 2 at $E500 before the first LDA $E52D,Y at $E505, so entry 0's timer is skipped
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
    .byte $01,$00,$08,$01,$08,$00,$F0,$00,$F0
; data region $0BE626-$0BE62B (table): last entries ($00/$F0 x3) of the demo input table read by $E505 as the demo goes on (the table has no end mark; the demo ends on a timer)
    .byte $00,$F0,$00,$F0,$00,$F0
LoadPlayerScoreDigits:
; player number and lives tiles into $0701/$0721; score of player $0401 ($0404/$0405 or $0406/$0407) to digits $063F-$0643 with NumberToDigits
    LDA CurrentPlayer           ; E62C
    CLC                         ; E62F
    ADC #$F2                    ; E630
    STA StatusBarSprites+1      ; E632
    LDY CurrentPlayer           ; E635
    LDA CurrentPlayer,Y         ; E638
    CLC                         ; E63B
    ADC #$F2                    ; E63C
    STA StatusBarSprites+33     ; E63E
    LDA CurrentPlayer           ; E641
    CMP #$02                    ; E644
    BEQ LE65B                   ; E646
    LDA PlayerScores            ; E648
    STA DivDividend             ; E64B
    LDA PlayerScores+1          ; E64D
    STA DivDividend+1           ; E650
    LDA #$00                    ; E652
    STA DivDividend+2           ; E654
    STA DivDividend+3           ; E656
    JMP LE66B                   ; E658
LE65B:
    LDA PlayerScores+2          ; E65B
    STA DivDividend             ; E65E
    LDA PlayerScores+3          ; E660
    STA DivDividend+1           ; E663
    LDA #$00                    ; E665
    STA DivDividend+2           ; E667
    STA DivDividend+3           ; E669
LE66B:
    JSR NumberToDigits          ; E66B
    LDA NumberDigits+4          ; E66E
    STA ScoreDigits+4           ; E670
    LDA NumberDigits+3          ; E673
    STA ScoreDigits+3           ; E675
    LDA NumberDigits+2          ; E678
    STA ScoreDigits+2           ; E67A
    LDA NumberDigits+1          ; E67D
    STA ScoreDigits+1           ; E67F
    LDA NumberDigits            ; E682
    STA ScoreDigits             ; E684
    RTS                         ; E687
AddThousandPoints:
; current player's score $0404/$0405 or $0406/$0407 + 1000, then AddThousandDigit
    LDA CurrentPlayer           ; E688
    CMP #$01                    ; E68B
    BEQ LE692                   ; E68D
    JMP LE6A7                   ; E68F
LE692:
    LDA PlayerScores            ; E692
    CLC                         ; E695
    ADC #$E8                    ; E696
    STA PlayerScores            ; E698
    LDA PlayerScores+1          ; E69B
    ADC #$03                    ; E69E
    STA PlayerScores+1          ; E6A0
    JSR AddThousandDigit        ; E6A3
    RTS                         ; E6A6
LE6A7:
    LDA PlayerScores+2          ; E6A7
    CLC                         ; E6AA
    ADC #$E8                    ; E6AB
    STA PlayerScores+2          ; E6AD
    LDA PlayerScores+3          ; E6B0
    ADC #$03                    ; E6B3
    STA PlayerScores+3          ; E6B5
    JSR AddThousandDigit        ; E6B8
    RTS                         ; E6BB
AddThousandDigit:
; score digit $0642 + 1, carrying into $0643
    LDA ScoreDigits+3           ; E6BC
    CLC                         ; E6BF
    ADC #$01                    ; E6C0
    CMP #$0A                    ; E6C2
    BEQ LE6CA                   ; E6C4
    STA ScoreDigits+3           ; E6C6
    RTS                         ; E6C9
LE6CA:
    LDA #$00                    ; E6CA
    STA ScoreDigits+3           ; E6CC
    LDA ScoreDigits+4           ; E6CF
    CLC                         ; E6D2
    ADC #$01                    ; E6D3
    STA ScoreDigits+4           ; E6D5
    STA ScoreDigits+4           ; E6D8
    RTS                         ; E6DB
; data region $0BE6DC-$0BE6DC (unused): bank 05F $E6DC: first byte of the $00 fill between the RTS at $E6DB and $E700 (the other 35 bytes are the region at $0BE6DD); no instruction operand, table word or lo/hi immediate pair in banks 040-05F gives $E6DC; that it is assembler fill is inferred from the unbroken run of $00; its CPU-read flag alone is the discarded read after the RTS at $E6DB
    .byte $00
; data region $0BE6DD-$0BE6FF (other): 35 bytes of $00 fill before $E700
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
Main:
    LDA #$00                    ; E700
    STA IrqTimerReload          ; E702
    SEI                         ; E704
    LDA #$00                    ; E705
    STA PPUCTRL                 ; E707
    LDA #$00                    ; E70A
    STA SpriteCount             ; E70C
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
    STA PpuCtrlCopy             ; E747
    STA PPUCTRL                 ; E74A
    LDA #$01                    ; E74D
    STA FrameReady              ; E74F
    JSR WaitFrame               ; E751
    LDA #$01                    ; E754
    STA FrameReady              ; E756
    JSR WaitFrame               ; E758
    LDA #$01                    ; E75B
    STA FrameReady              ; E75D
    JSR WaitFrame               ; E75F
    LDA #$01                    ; E762
    STA FrameReady              ; E764
    JSR WaitFrame               ; E766
    LDA #$1E                    ; E769
    STA PPUMASK                 ; E76B
    LDA #$01                    ; E76E
    STA IrqTimerReload          ; E770
    CLI                         ; E772
    LDA #$00                    ; E773
    STA MainLoopExit            ; E775
    JSR PlayRoundMusic          ; E777
LE77A:
    JSR RunRoundIntro           ; E77A
    LDA #$01                    ; E77D
    STA FrameReady              ; E77F
    JSR WaitFrame               ; E781
    LDA #$01                    ; E784
    STA FrameReady              ; E786
    JSR ReadPads                ; E788
    JSR ReadDemoInput           ; E78B
    LDA MainLoopSkip            ; E78E
    BEQ LE795                   ; E790
    JMP LE7F6                   ; E792
LE795:
    LDX CurrentPlayer           ; E795
    DEX                         ; E798
    LDA PadHeld12,X             ; E799
    AND #$01                    ; E79B
    BEQ LE7A2                   ; E79D
    JSR MovePlayerRight         ; E79F
LE7A2:
    LDX CurrentPlayer           ; E7A2
    DEX                         ; E7A5
    LDA PadHeld12,X             ; E7A6
    AND #$02                    ; E7A8
    BEQ LE7AF                   ; E7AA
    JSR MovePlayerLeft          ; E7AC
LE7AF:
    LDX CurrentPlayer           ; E7AF
    DEX                         ; E7B2
    LDA PadHeld12,X             ; E7B3
    AND #$08                    ; E7B5
    BEQ LE7BC                   ; E7B7
    JSR MovePlayerUp            ; E7B9
LE7BC:
    LDX CurrentPlayer           ; E7BC
    DEX                         ; E7BF
    LDA PadHeld12,X             ; E7C0
    AND #$04                    ; E7C2
    BEQ LE7C9                   ; E7C4
    JSR MovePlayerDown          ; E7C6
LE7C9:
    JSR MapRoundBank            ; E7C9
    JSR UpdateMapScroll         ; E7CC
    LDX CurrentPlayer           ; E7CF
    DEX                         ; E7D2
    LDA PadHeld12,X             ; E7D3
    AND #$20                    ; E7D5
    BEQ LE7DC                   ; E7D7
    JSR SelectButtonStub        ; E7D9
LE7DC:
    LDX CurrentPlayer           ; E7DC
    DEX                         ; E7DF
    LDA PadPressed12,X          ; E7E0
    AND #$40                    ; E7E2
    BEQ LE7E9                   ; E7E4
    JSR DropBomb                ; E7E6
LE7E9:
    LDX CurrentPlayer           ; E7E9
    DEX                         ; E7EC
    LDA PadPressed12,X          ; E7ED
    AND #$80                    ; E7EF
    BEQ LE7F6                   ; E7F1
    JSR FirePlayerShot          ; E7F3
LE7F6:
    LDX CurrentPlayer           ; E7F6
    DEX                         ; E7F9
    LDA PadPressed12,X          ; E7FA
    AND #$10                    ; E7FC
    BEQ LE803                   ; E7FE
    JSR PauseGame               ; E800
LE803:
    LDA #$00                    ; E803
    STA SpriteCount             ; E805
    STA ClearedAtFrameStart     ; E807
    JSR RotateOamOffset         ; E80A
    JSR UpdatePlayerAndStatus   ; E80D
    JSR RunAndDrawObjects       ; E810
    JSR HideUnusedSprites       ; E813
    JSR CullOffscreenObjects    ; E816
    JSR CheckCollisions         ; E819
    JSR UpdateEnemySpawns       ; E81C
    JSR UpdateScrollAndRoundEnd ; E81F
    JSR SetScrollFromPosition   ; E822
    LDA MainLoopExit            ; E825
    BNE LE82C                   ; E827
    JMP LE77A                   ; E829
LE82C:
    LDA #$00                    ; E82C
    STA FrameReady              ; E82E
    JSR ClearPaletteToBlack     ; E830
    JMP Main                    ; E833
LoadRoundPalette:
; MapRoundBank, palette data at ($98) -> LoadPaletteData
    JSR MapRoundBank            ; E836
    LDA PalettePtr              ; E839
    STA $0A                     ; E83B
    LDA PalettePtr+1            ; E83D
    STA $0B                     ; E83F
    JMP LoadPaletteData         ; E841
LoadRoundChrBanks:
; MapRoundBank, LoadChrBankList with the list at ($96)
    LDA ChrListPtr              ; E844
    STA $06                     ; E846
    LDA ChrListPtr+1            ; E848
    STA $07                     ; E84A
    JSR MapRoundBank            ; E84C
    JSR LoadChrBankList         ; E84F
    RTS                         ; E852
ReadMapSize:
; MapRoundBank; two bytes at ($90) -> $56/$57, $90/$91 += 2
    JSR MapRoundBank            ; E853
    LDY #$00                    ; E856
    LDA (MapDataPtr),Y          ; E858
    STA MapWidth                ; E85A
    INY                         ; E85C
    LDA (MapDataPtr),Y          ; E85D
    STA MapHeight               ; E85F
    LDA MapDataPtr              ; E861
    CLC                         ; E863
    ADC #$02                    ; E864
    STA MapDataPtr              ; E866
    LDA MapDataPtr+1            ; E868
    ADC #$00                    ; E86A
    STA MapDataPtr+1            ; E86C
    RTS                         ; E86E
DrawInitialMapScreen:
; copies the scroll position (CopyScrollToMapPosition), then builds and writes 15 metatile rows straight to the PPU ($0522 += $10 per row)
    JSR CopyScrollToMapPosition ; E86F
    LDA #$0F                    ; E872
    STA RowsLeft                ; E874
LE877:
    JSR SplitMapPosition        ; E877
    JSR GetRowVramAddresses     ; E87A
    JSR GetMapRowPointer        ; E87D
    JSR BuildMetatileRow        ; E880
    JSR FlushTileBuffer         ; E883
    JSR FlushAttributeBuffer    ; E886
    DEC RowsLeft                ; E889
    BEQ LE8A2                   ; E88C
    LDA MapPosition+2           ; E88E
    CLC                         ; E891
    ADC #$10                    ; E892
    STA MapPosition+2           ; E894
    LDA MapPosition+3           ; E897
    ADC #$00                    ; E89A
    STA MapPosition+3           ; E89C
    JMP LE877                   ; E89F
LE8A2:
    LDA ScrollYPos              ; E8A2
    AND #$F0                    ; E8A4
    STA ScrollRow               ; E8A6
    STA LastBuiltRow            ; E8A9
    RTS                         ; E8AC
GetMapRowPointer:
; screen $0527 times map width $56 plus $0521 selects the screen from ($90); ($0A) = row $0526 of that screen in the map data $92/$93
    LDA #$00                    ; E8AD
    STA DivDividend+1           ; E8AF
    STA DivDivisor+1            ; E8B1
    LDA MapScreen               ; E8B3
    STA DivDividend             ; E8B6
    LDA MapWidth                ; E8B8
    STA DivDivisor              ; E8BA
    JSR Multiply8x8To68         ; E8BC
    LDA MulProduct              ; E8BF
    CLC                         ; E8C1
    ADC MapPosition+1           ; E8C2
    TAY                         ; E8C5
    LDA MapRow                  ; E8C6
    AND #$F0                    ; E8C9
    CLC                         ; E8CB
    ADC MapRowsPtr              ; E8CC
    STA $0A                     ; E8CE
    LDA MapRowsPtr+1            ; E8D0
    ADC (MapDataPtr),Y          ; E8D2
    STA $0B                     ; E8D4
    RTS                         ; E8D6
BuildMetatileRow:
; 16 metatiles from ($0A): 5-byte records from the table at $94/$95 -> tile buffer $0560-$059F, attributes merged into $05A0-$05A7
    LDX #$00                    ; E8D7
LE8D9:
    TXA                         ; E8D9
    TAY                         ; E8DA
    LDA ($0A),Y                 ; E8DB
    STA MetatileCount           ; E8DD
    LDA #$00                    ; E8E0
    STA $0D                     ; E8E2
    STA $0F                     ; E8E4
    LDA MetatileCount           ; E8E6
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
    LDA MetatileTablePtr        ; E902
    CLC                         ; E904
    ADC $0E                     ; E905
    STA $0E                     ; E907
    LDA MetatileTablePtr+1      ; E909
    ADC $0F                     ; E90B
    STA $0F                     ; E90D
    LDY #$00                    ; E90F
    LDA ($0E),Y                 ; E911
    STA RowTileBuffer,X         ; E913
    INY                         ; E916
    LDA ($0E),Y                 ; E917
    STA RowTileBuffer+16,X      ; E919
    INY                         ; E91C
    LDA ($0E),Y                 ; E91D
    STA RowTileBuffer+32,X      ; E91F
    INY                         ; E922
    LDA ($0E),Y                 ; E923
    STA RowTileBuffer+48,X      ; E925
    INY                         ; E928
    LDA ($0E),Y                 ; E929
    STA MetatileAttr            ; E92B
    TXA                         ; E92E
    LSR A                       ; E92F
    TAY                         ; E930
    LDA AttrMask                ; E931
    CMP #$F0                    ; E934
    BEQ LE93B                   ; E936
    JMP LE96F                   ; E938
LE93B:
    TXA                         ; E93B
    AND #$01                    ; E93C
    BEQ LE943                   ; E93E
    JMP LE95F                   ; E940
LE943:
    LDA MetatileAttr            ; E943
    AND #$03                    ; E946
    STA MetatileAttr            ; E948
    LDA RowAttrBuffer,Y         ; E94B
    AND #$0C                    ; E94E
LE950:
    ORA MetatileAttr            ; E950
    STA RowAttrBuffer,Y         ; E953
    INX                         ; E956
    CPX #$10                    ; E957
    BEQ LE95E                   ; E959
    JMP LE8D9                   ; E95B
LE95E:
    RTS                         ; E95E
LE95F:
    LDA MetatileAttr            ; E95F
    AND #$0C                    ; E962
    STA MetatileAttr            ; E964
    LDA RowAttrBuffer,Y         ; E967
    AND #$03                    ; E96A
    JMP LE950                   ; E96C
LE96F:
    TXA                         ; E96F
    AND #$01                    ; E970
    BEQ LE977                   ; E972
    JMP LE987                   ; E974
LE977:
    LDA MetatileAttr            ; E977
    AND #$30                    ; E97A
    STA MetatileAttr            ; E97C
    LDA RowAttrBuffer,Y         ; E97F
    AND #$C0                    ; E982
    JMP LE950                   ; E984
LE987:
    LDA MetatileAttr            ; E987
    AND #$C0                    ; E98A
    STA MetatileAttr            ; E98C
    LDA RowAttrBuffer,Y         ; E98F
    AND #$30                    ; E992
    JMP LE950                   ; E994
CopyScrollToMapPosition:
; scroll $50-$53 -> map position $0520-$0523
    LDA ScrollXPos              ; E997
    STA MapPosition             ; E999
    LDA ScrollXPos+1            ; E99C
    STA MapPosition+1           ; E99E
    LDA ScrollYPos              ; E9A1
    STA MapPosition+2           ; E9A3
    LDA ScrollYPos+1            ; E9A6
    STA MapPosition+3           ; E9A8
    RTS                         ; E9AB
LE9AC:
    RTS                         ; E9AC
UpdateMapScroll:
; while the scroll speed $0542/$0543 is set: StepScrollPosition, $0542 -= $0544, CheckNewMapRow
    LDA ScrollDirection         ; E9AD
    AND #$7F                    ; E9B0
    ORA ScrollDistance          ; E9B2
    BEQ LE9AC                   ; E9B5
    JSR StepScrollPosition      ; E9B7
    LDA ScrollDistance          ; E9BA
    SEC                         ; E9BD
    SBC ScrollStep              ; E9BE
    STA ScrollDistance          ; E9C1
    JSR CheckNewMapRow          ; E9C4
    RTS                         ; E9C7
CheckNewMapRow:
; BuildNewMapRow when the scroll row $053A differs from $053B
    LDA ScrollRow               ; E9C8
    CMP LastBuiltRow            ; E9CB
    BEQ LE9D3                   ; E9CE
    JSR BuildNewMapRow          ; E9D0
LE9D3:
    RTS                         ; E9D3
StepScrollPosition:
; $0543 bit 7 set: ScrollMapUp; clear: scroll Y $52/$53 += $0544 (only bit 7 set, up, is ever used)
    LDA ScrollDirection         ; E9D4
    BMI LE9DD                   ; E9D7
    JSR ScrollMapDown           ; E9D9
    RTS                         ; E9DC
LE9DD:
    JSR ScrollMapUp             ; E9DD
    RTS                         ; E9E0
ScrollMapDown:
; scroll Y $52/$53 += $0544; row $053A = $52 & $F0
    LDA ScrollYPos              ; E9E1
    CLC                         ; E9E3
    ADC ScrollStep              ; E9E4
    STA ScrollYPos              ; E9E7
    LDA ScrollYPos+1            ; E9E9
    ADC #$00                    ; E9EB
    STA ScrollYPos+1            ; E9ED
    LDA ScrollYPos              ; E9EF
    AND #$F0                    ; E9F1
    STA ScrollRow               ; E9F3
    RTS                         ; E9F6
ScrollMapUp:
; scroll Y $52/$53 -= $0544; row $053A = $52 & $F0
    LDA ScrollYPos              ; E9F7
    SEC                         ; E9F9
    SBC ScrollStep              ; E9FA
    STA ScrollYPos              ; E9FD
    LDA ScrollYPos+1            ; E9FF
    SBC #$00                    ; EA01
    STA ScrollYPos+1            ; EA03
    LDA ScrollYPos              ; EA05
    AND #$F0                    ; EA07
    STA ScrollRow               ; EA09
    RTS                         ; EA0C
BuildNewMapRow:
; $053B = $053A; the row at the scroll position (scrolling up) or $F0 below it; builds it and sets $0545 for the NMI (NmiFlushVram)
    LDA ScrollRow               ; EA0D
    STA LastBuiltRow            ; EA10
    LDA ScrollDirection         ; EA13
    BPL LEA1C                   ; EA16
    JSR BuildMapRowAtScroll     ; EA18
    RTS                         ; EA1B
LEA1C:
    JSR BuildMapRowBelow        ; EA1C
    RTS                         ; EA1F
BuildMapRowBelow:
; map position = scroll Y $52/$53 + $F0, then builds that row
    LDA ScrollYPos              ; EA20
    CLC                         ; EA22
    ADC #$F0                    ; EA23
    STA MapPosition+2           ; EA25
    LDA ScrollYPos+1            ; EA28
    ADC #$00                    ; EA2A
    STA MapPosition+3           ; EA2C
    JMP LEA3C                   ; EA2F
BuildMapRowAtScroll:
; map position = scroll Y $52/$53, then builds that row
    LDA ScrollYPos              ; EA32
    STA MapPosition+2           ; EA34
    LDA ScrollYPos+1            ; EA37
    STA MapPosition+3           ; EA39
LEA3C:
    LDA ScrollXPos              ; EA3C
    STA MapPosition             ; EA3E
    LDA ScrollXPos+1            ; EA41
    STA MapPosition+1           ; EA43
    LDA $1000                   ; EA46
    JSR SplitMapPosition        ; EA49
    JSR GetRowVramAddresses     ; EA4C
    JSR GetMapRowPointer        ; EA4F
    JSR BuildMetatileRow        ; EA52
    LDA #$01                    ; EA55
    STA RowReady                ; EA57
    RTS                         ; EA5A
FlushTileBuffer:
    LDA RowTilePpuAddr+1        ; EA5B
    STA PPUADDR                 ; EA5E
    LDA RowTilePpuAddr          ; EA61
    STA PPUADDR                 ; EA64
    LDA RowTileBuffer           ; EA67
    STA PPUDATA                 ; EA6A
    LDA RowTileBuffer+16        ; EA6D
    STA PPUDATA                 ; EA70
    LDA RowTileBuffer+1         ; EA73
    STA PPUDATA                 ; EA76
    LDA RowTileBuffer+17        ; EA79
    STA PPUDATA                 ; EA7C
    LDA RowTileBuffer+2         ; EA7F
    STA PPUDATA                 ; EA82
    LDA RowTileBuffer+18        ; EA85
    STA PPUDATA                 ; EA88
    LDA RowTileBuffer+3         ; EA8B
    STA PPUDATA                 ; EA8E
    LDA RowTileBuffer+19        ; EA91
    STA PPUDATA                 ; EA94
    LDA RowTileBuffer+4         ; EA97
    STA PPUDATA                 ; EA9A
    LDA RowTileBuffer+20        ; EA9D
    STA PPUDATA                 ; EAA0
    LDA RowTileBuffer+5         ; EAA3
    STA PPUDATA                 ; EAA6
    LDA RowTileBuffer+21        ; EAA9
    STA PPUDATA                 ; EAAC
    LDA RowTileBuffer+6         ; EAAF
    STA PPUDATA                 ; EAB2
    LDA RowTileBuffer+22        ; EAB5
    STA PPUDATA                 ; EAB8
    LDA RowTileBuffer+7         ; EABB
    STA PPUDATA                 ; EABE
    LDA RowTileBuffer+23        ; EAC1
    STA PPUDATA                 ; EAC4
    LDA RowTileBuffer+8         ; EAC7
    STA PPUDATA                 ; EACA
    LDA RowTileBuffer+24        ; EACD
    STA PPUDATA                 ; EAD0
    LDA RowTileBuffer+9         ; EAD3
    STA PPUDATA                 ; EAD6
    LDA RowTileBuffer+25        ; EAD9
    STA PPUDATA                 ; EADC
    LDA RowTileBuffer+10        ; EADF
    STA PPUDATA                 ; EAE2
    LDA RowTileBuffer+26        ; EAE5
    STA PPUDATA                 ; EAE8
    LDA RowTileBuffer+11        ; EAEB
    STA PPUDATA                 ; EAEE
    LDA RowTileBuffer+27        ; EAF1
    STA PPUDATA                 ; EAF4
    LDA RowTileBuffer+12        ; EAF7
    STA PPUDATA                 ; EAFA
    LDA RowTileBuffer+28        ; EAFD
    STA PPUDATA                 ; EB00
    LDA RowTileBuffer+13        ; EB03
    STA PPUDATA                 ; EB06
    LDA RowTileBuffer+29        ; EB09
    STA PPUDATA                 ; EB0C
    LDA RowTileBuffer+14        ; EB0F
    STA PPUDATA                 ; EB12
    LDA RowTileBuffer+30        ; EB15
    STA PPUDATA                 ; EB18
    LDA RowTileBuffer+15        ; EB1B
    STA PPUDATA                 ; EB1E
    LDA RowTileBuffer+31        ; EB21
    STA PPUDATA                 ; EB24
    LDA RowTileBuffer+32        ; EB27
    STA PPUDATA                 ; EB2A
    LDA RowTileBuffer+48        ; EB2D
    STA PPUDATA                 ; EB30
    LDA RowTileBuffer+33        ; EB33
    STA PPUDATA                 ; EB36
    LDA RowTileBuffer+49        ; EB39
    STA PPUDATA                 ; EB3C
    LDA RowTileBuffer+34        ; EB3F
    STA PPUDATA                 ; EB42
    LDA RowTileBuffer+50        ; EB45
    STA PPUDATA                 ; EB48
    LDA RowTileBuffer+35        ; EB4B
    STA PPUDATA                 ; EB4E
    LDA RowTileBuffer+51        ; EB51
    STA PPUDATA                 ; EB54
    LDA RowTileBuffer+36        ; EB57
    STA PPUDATA                 ; EB5A
    LDA RowTileBuffer+52        ; EB5D
    STA PPUDATA                 ; EB60
    LDA RowTileBuffer+37        ; EB63
    STA PPUDATA                 ; EB66
    LDA RowTileBuffer+53        ; EB69
    STA PPUDATA                 ; EB6C
    LDA RowTileBuffer+38        ; EB6F
    STA PPUDATA                 ; EB72
    LDA RowTileBuffer+54        ; EB75
    STA PPUDATA                 ; EB78
    LDA RowTileBuffer+39        ; EB7B
    STA PPUDATA                 ; EB7E
    LDA RowTileBuffer+55        ; EB81
    STA PPUDATA                 ; EB84
    LDA RowTileBuffer+40        ; EB87
    STA PPUDATA                 ; EB8A
    LDA RowTileBuffer+56        ; EB8D
    STA PPUDATA                 ; EB90
    LDA RowTileBuffer+41        ; EB93
    STA PPUDATA                 ; EB96
    LDA RowTileBuffer+57        ; EB99
    STA PPUDATA                 ; EB9C
    LDA RowTileBuffer+42        ; EB9F
    STA PPUDATA                 ; EBA2
    LDA RowTileBuffer+58        ; EBA5
    STA PPUDATA                 ; EBA8
    LDA RowTileBuffer+43        ; EBAB
    STA PPUDATA                 ; EBAE
    LDA RowTileBuffer+59        ; EBB1
    STA PPUDATA                 ; EBB4
    LDA RowTileBuffer+44        ; EBB7
    STA PPUDATA                 ; EBBA
    LDA RowTileBuffer+60        ; EBBD
    STA PPUDATA                 ; EBC0
    LDA RowTileBuffer+45        ; EBC3
    STA PPUDATA                 ; EBC6
    LDA RowTileBuffer+61        ; EBC9
    STA PPUDATA                 ; EBCC
    LDA RowTileBuffer+46        ; EBCF
    STA PPUDATA                 ; EBD2
    LDA RowTileBuffer+62        ; EBD5
    STA PPUDATA                 ; EBD8
    LDA RowTileBuffer+47        ; EBDB
    STA PPUDATA                 ; EBDE
    LDA RowTileBuffer+63        ; EBE1
    STA PPUDATA                 ; EBE4
    RTS                         ; EBE7
FlushAttributeBuffer:
    LDX RowAttrPpuAddr+1        ; EBE8
    STX PPUADDR                 ; EBEB
    LDY RowAttrPpuAddr          ; EBEE
    STY PPUADDR                 ; EBF1
    LDA PPUDATA                 ; EBF4
    LDA PPUDATA                 ; EBF7
    AND AttrMask                ; EBFA
    ORA RowAttrBuffer           ; EBFD
    STX PPUADDR                 ; EC00
    STY PPUADDR                 ; EC03
    STA PPUDATA                 ; EC06
    INY                         ; EC09
    STX PPUADDR                 ; EC0A
    STY PPUADDR                 ; EC0D
    LDA PPUDATA                 ; EC10
    LDA PPUDATA                 ; EC13
    AND AttrMask                ; EC16
    ORA RowAttrBuffer+1         ; EC19
    STX PPUADDR                 ; EC1C
    STY PPUADDR                 ; EC1F
    STA PPUDATA                 ; EC22
    INY                         ; EC25
    STX PPUADDR                 ; EC26
    STY PPUADDR                 ; EC29
    LDA PPUDATA                 ; EC2C
    LDA PPUDATA                 ; EC2F
    AND AttrMask                ; EC32
    ORA RowAttrBuffer+2         ; EC35
    STX PPUADDR                 ; EC38
    STY PPUADDR                 ; EC3B
    STA PPUDATA                 ; EC3E
    INY                         ; EC41
    STX PPUADDR                 ; EC42
    STY PPUADDR                 ; EC45
    LDA PPUDATA                 ; EC48
    LDA PPUDATA                 ; EC4B
    AND AttrMask                ; EC4E
    ORA RowAttrBuffer+3         ; EC51
    STX PPUADDR                 ; EC54
    STY PPUADDR                 ; EC57
    STA PPUDATA                 ; EC5A
    INY                         ; EC5D
    STX PPUADDR                 ; EC5E
    STY PPUADDR                 ; EC61
    LDA PPUDATA                 ; EC64
    LDA PPUDATA                 ; EC67
    AND AttrMask                ; EC6A
    ORA RowAttrBuffer+4         ; EC6D
    STX PPUADDR                 ; EC70
    STY PPUADDR                 ; EC73
    STA PPUDATA                 ; EC76
    INY                         ; EC79
    STX PPUADDR                 ; EC7A
    STY PPUADDR                 ; EC7D
    LDA PPUDATA                 ; EC80
    LDA PPUDATA                 ; EC83
    AND AttrMask                ; EC86
    ORA RowAttrBuffer+5         ; EC89
    STX PPUADDR                 ; EC8C
    STY PPUADDR                 ; EC8F
    STA PPUDATA                 ; EC92
    INY                         ; EC95
    STX PPUADDR                 ; EC96
    STY PPUADDR                 ; EC99
    LDA PPUDATA                 ; EC9C
    LDA PPUDATA                 ; EC9F
    AND AttrMask                ; ECA2
    ORA RowAttrBuffer+6         ; ECA5
    STX PPUADDR                 ; ECA8
    STY PPUADDR                 ; ECAB
    STA PPUDATA                 ; ECAE
    INY                         ; ECB1
    STX PPUADDR                 ; ECB2
    STY PPUADDR                 ; ECB5
    LDA PPUDATA                 ; ECB8
    LDA PPUDATA                 ; ECBB
    AND AttrMask                ; ECBE
    ORA RowAttrBuffer+7         ; ECC1
    STX PPUADDR                 ; ECC4
    STY PPUADDR                 ; ECC7
    STA PPUDATA                 ; ECCA
    RTS                         ; ECCD
LECCE:
    RTS                         ; ECCE
NmiFlushVram:
    LDA RowReady                ; ECCF
    BEQ LECCE                   ; ECD2
    LDA #$00                    ; ECD4
    STA RowReady                ; ECD6
    JSR FlushTileBuffer         ; ECD9
    JSR FlushAttributeBuffer    ; ECDC
    RTS                         ; ECDF
GetRowVramAddresses:
; GetRowTileAddress and GetRowAttributeAddress
    JSR GetRowTileAddress       ; ECE0
    JSR GetRowAttributeAddress  ; ECE3
    RTS                         ; ECE6
LECE7:
; data region $0BECE7-$0BECE7 (table): bank 05F $ECE7: low byte of entry 0 ($2000) of the 15-word name table row address table $ECE7-$ED04 ($2000-$2380 in steps of $40), read by LDA $ECE7,X at $ED0E with X = (MapRow >> 4) * 2, the result stored to RowTilePpuAddr; a traced run of Earth'sstarfighter reads it there with X = 0
    .byte $00
LECE8:
    .byte $20,$40,$20,$80,$20,$C0,$20,$00,$21,$40,$21,$80,$21,$C0,$21,$00
    .byte $22,$40,$22,$80,$22,$C0,$22,$00,$23,$40,$23,$80,$23
GetRowTileAddress:
; PPU address of map row $0526 from the word table at $ECE7 -> $0547/$0548
    LDA MapRow                  ; ED05
    LSR A                       ; ED08
    LSR A                       ; ED09
    LSR A                       ; ED0A
    LSR A                       ; ED0B
    ASL A                       ; ED0C
    TAX                         ; ED0D
    LDA LECE7,X                 ; ED0E
    STA RowTilePpuAddr          ; ED11
    LDA LECE8,X                 ; ED14
    STA RowTilePpuAddr+1        ; ED17
    RTS                         ; ED1A
GetRowAttributeAddress:
; $23C0 + (row $0526 / 32) * 8 -> $0549/$054A
    LDA MapRow                  ; ED1B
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
    STA RowAttrPpuAddr          ; ED29
    LDA #$23                    ; ED2C
    STA RowAttrPpuAddr+1        ; ED2E
    RTS                         ; ED31
SetScrollFromPosition:
; SetNametableXBit and SetScrollY
    JSR SetNametableXBit        ; ED32
    JSR SetScrollY              ; ED35
    RTS                         ; ED38
SplitMapPosition:
; map Y $0522/$0523 / $F0: remainder -> row $0526, quotient -> screen $0527; attribute mask $054C by row bit 4
    LDA MapPosition+2           ; ED39
    STA DivDividend             ; ED3C
    LDA MapPosition+3           ; ED3E
    STA DivDividend+1           ; ED41
    LDA #$F0                    ; ED43
    STA DivDivisor              ; ED45
    LDA #$00                    ; ED47
    STA DivDivisor+1            ; ED49
    JSR Divide32by16            ; ED4B
    LDA MulProduct              ; ED4E
    STA MapRow                  ; ED50
    LDA DivDividend             ; ED53
    STA MapScreen               ; ED55
    LDA MapRow                  ; ED58
    AND #$10                    ; ED5B
    BEQ LED65                   ; ED5D
    LDA #$0F                    ; ED5F
    STA AttrMask                ; ED61
    RTS                         ; ED64
LED65:
    LDA #$F0                    ; ED65
    STA AttrMask                ; ED67
    RTS                         ; ED6A
SetScrollY:
; scroll Y $52/$53 mod $F0 -> $0512; row $053A = $52 & $F0
    LDA ScrollYPos              ; ED6B
    STA DivDividend             ; ED6D
    LDA ScrollYPos+1            ; ED6F
    STA DivDividend+1           ; ED71
    LDA #$F0                    ; ED73
    STA DivDivisor              ; ED75
    LDA #$00                    ; ED77
    STA DivDivisor+1            ; ED79
    JSR Divide32by16            ; ED7B
    LDA MulProduct              ; ED7E
    STA ScrollYScreen           ; ED80
    LDA ScrollYPos              ; ED83
    AND #$F0                    ; ED85
    STA ScrollRow               ; ED87
    RTS                         ; ED8A
LED8B:
    LDA PpuCtrlCopy             ; ED8B
    AND #$FE                    ; ED8E
    STA PpuCtrlCopy             ; ED90
    RTS                         ; ED93
SetNametableXBit:
; bit 0 of $51 -> bit 0 of the PPUCTRL copy $0510
    LDA ScrollXPos+1            ; ED94
    AND #$01                    ; ED96
    BEQ LED8B                   ; ED98
    LDA PpuCtrlCopy             ; ED9A
    ORA #$01                    ; ED9D
    STA PpuCtrlCopy             ; ED9F
    RTS                         ; EDA2
MapBank0At8000Direct:
; $32 = 0 and bank 0 straight to $4107 (same as MapBank0At8000)
    LDA #$00                    ; EDA3
    STA Bank8000Copy            ; EDA5
    STA VT_PRG_8000             ; EDA7
    RTS                         ; EDAA
MapRoundBank:
; bank $83 (set by LoadRoundPointers from the table at $8F55) -> $32 and $4107
    LDA RoundBank               ; EDAB
    STA Bank8000Copy            ; EDAD
    STA VT_PRG_8000             ; EDAF
    RTS                         ; EDB2
; data region $0BEDB3-$0BEDB3 (unused): bank 05F $EDB3: opcode of LDA #$FE, the first instruction of the never-run routine $EDB3-$EDBD (LDA #$FE / STA $0ECD / LDA #$01 / STA $0645 / RTS) whose remaining bytes are the unused region at $0BEDB4; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $EDB3 (the indexed reads LDA $ECE7,X / $ECE8,X at $ED0E/$ED14 take X = (MapRow >> 4) * 2 and stay below $ED07), and it follows an RTS, so nothing runs into it; its CPU-read flag alone is the discarded read after the RTS at $EDB2
    .byte $A9
; data region $0BEDB4-$0BEDBD (unused): never-run code inside a routine whose bytes before $EDB4 are identified: (operand of LDA #$FE), STA $0ECD, LDA #$01, STA $0645, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives an address in it, and no decoded code branches into it
    .byte $FE,$8D,$CD,$0E,$A9,$01,$8D,$45,$06,$60
PlayRoundMusic:
; sound request $0ECD = round $0601 + 2
    LDA Round                   ; EDBE
    CLC                         ; EDC1
    ADC #$02                    ; EDC2
    STA SndRequest              ; EDC4
    RTS                         ; EDC7
; data region $0BEDC8-$0BEDC8 (unused): bank 05F $EDC8: opcode of LDA #$00, the first instruction of the never-run routine $EDC8-$EDCD (LDA #$00 / STA $0645 / RTS) whose remaining bytes are the unused region at $0BEDC9; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $EDC8, and it follows an RTS, so nothing runs into it; its CPU-read flag alone is the discarded read after the RTS at $EDC7
    .byte $A9
; data region $0BEDC9-$0BEDCD (unused): never-run code inside a routine whose bytes before $EDC9 are identified: (operand of LDA #$00), STA $0645, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives an address in it, and no decoded code branches into it
    .byte $00,$8D,$45,$06,$60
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
    STA OAMSprites,X            ; EE36
    STA PaletteBuffer2,X        ; EE39
    STA PlayerCount,X           ; EE3C
    STA RoundScreenFlag,X       ; EE3F
    STA ScrollStarted,X         ; EE42
    STA StatusBarSprites,X      ; EE45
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
    LDA MenuArg2018             ; EEAA
    STA MenuArg2018Copy         ; EEAD
    LDA MenuArgChrBase          ; EEAF
    STA ChrBankBase             ; EEB2
    LDA MenuArgSubGame          ; EEB4
    STA SubGameCopy             ; EEB7
    LDA #$5E                    ; EEB9
    STA VT_GFXCTRL1             ; EEBB
RunTitleAndSelect:
; RunScene 0 (title), then RunSelectThenMain; jumped to from bank $041
    LDA #$00                    ; EEBE
    STA SceneNumber             ; EEC0
    JSR RunScene                ; EEC2
RunSelectThenMain:
; RunScene 1 (SELECT menu), PPUCTRL $88, $33 = 0, jumps to Main
    LDA #$01                    ; EEC5
    STA SceneNumber             ; EEC7
    JSR RunScene                ; EEC9
    LDA #$88                    ; EECC
    STA PpuCtrlCopy             ; EECE
    STA PPUCTRL                 ; EED1
    LDA #$00                    ; EED4
    STA FrameReady              ; EED6
    JMP Main                    ; EED8
NMI:
    PHP                         ; EEDB
    PHA                         ; EEDC
    TXA                         ; EEDD
    PHA                         ; EEDE
    TYA                         ; EEDF
    PHA                         ; EEE0
    LDA PPUSTATUS               ; EEE1
    LDA PpuCtrlCopy             ; EEE4
    AND #$7F                    ; EEE7
    STA PPUCTRL                 ; EEE9
    LDA FrameReady              ; EEEC
    BEQ LEEFF                   ; EEEE
    JSR UploadPaletteDma        ; EEF0
    JSR NmiFlushVram            ; EEF3
    LDA #$02                    ; EEF6
    STA OAMDMA                  ; EEF8
    LDA #$00                    ; EEFB
    STA FrameReady              ; EEFD
LEEFF:
    LDX IrqTimerReload          ; EEFF
    LDA #$D8                    ; EF01
    STA VT_TIMER_PRELOAD        ; EF03
    STX VT_TIMER_RELOAD         ; EF06
    LDA #$00                    ; EF09
    STA VT_TIMER_IRQOFF,X       ; EF0B
    LDA PpuCtrlCopy             ; EF0E
    ORA #$80                    ; EF11
    STA PPUCTRL                 ; EF13
    LDA ScrollXPos              ; EF16
    STA PPUSCROLL               ; EF18
    LDA ScrollYScreen           ; EF1B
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
    LDA PpuCtrlCopy             ; EF40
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
    LDA Bank8000Copy            ; EF5F
    PHA                         ; EF61
    JSR MapSoundBank            ; EF62
    JSR RunSoundDriver          ; EF65
    PLA                         ; EF68
    STA Bank8000Copy            ; EF69
    JSR SetBank8000             ; EF6B
    RTS                         ; EF6E
MapSoundBank:
    LDA #$14                    ; EF6F
    STA Bank8000Copy            ; EF71
    JSR SetBank8000             ; EF73
    RTS                         ; EF76
; data region $0BEF77-$0BEF77 (unused): bank 05F $EF77: first byte of the $00 fill between the RTS at $EF76 and $F000 (the other 136 bytes are the region at $0BEF78); no instruction operand, table word or lo/hi immediate pair in banks 040-05F gives $EF77; that it is assembler fill is inferred from the unbroken run of $00; its CPU-read flag alone is the discarded read after the RTS at $EF76
    .byte $00
; data region $0BEF78-$0BEFFF (other): 136 bytes of $00 fill before $F000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
SpawnForwardShots:
; while fewer than 3 forward shots ($0657): count + 1 and SpawnForwardShot; $0657 = 4 jumps to an endless loop at $F013
    LDY ForwardShots            ; F000
    CPY #$04                    ; F003
    BEQ LF013                   ; F005
    CPY #$03                    ; F007
    BCS LF012                   ; F009
    INY                         ; F00B
    STY ForwardShots            ; F00C
    JSR SpawnForwardShot        ; F00F
LF012:
    RTS                         ; F012
LF013:
    JMP LF013                   ; F013
SpawnDoubleShots:
; shot power $0661 = 1: while the shot count $0657 is below 6: count + 2 and SpawnDoubleShot
    LDY ForwardShots            ; F016
    CPY #$06                    ; F019
    BCS LF025                   ; F01B
    INY                         ; F01D
    INY                         ; F01E
    STY ForwardShots            ; F01F
    JSR SpawnDoubleShot         ; F022
LF025:
    RTS                         ; F025
SpawnTripleShots:
; shot power 2: SpawnForwardShot while $0657 < 3, SpawnLeftShot while $0658 < 3, SpawnRightShot while $0659 < 3 (each count + 1)
    LDY ForwardShots            ; F026
    CPY #$03                    ; F029
    BCS LF034                   ; F02B
    INY                         ; F02D
    STY ForwardShots            ; F02E
    JSR SpawnForwardShot        ; F031
LF034:
    LDY LeftShots               ; F034
    CPY #$03                    ; F037
    BCS LF042                   ; F039
    INY                         ; F03B
    STY LeftShots               ; F03C
    JSR SpawnLeftShot           ; F03F
LF042:
    LDY RightShots              ; F042
    CPY #$03                    ; F045
    BCS LF050                   ; F047
    INY                         ; F049
    STY RightShots              ; F04A
    JSR SpawnRightShot          ; F04D
LF050:
    RTS                         ; F050
SpawnForwardShot:
; first free slot from 25: type $13 shot at player X - 2, Y - $10
    LDY #$19                    ; F051
LF053:
    LDA ObjActive,Y             ; F053
    AND #$01                    ; F056
    BNE LF0A2                   ; F058
    LDA #$01                    ; F05A
    STA ObjActive,Y             ; F05C
    LDA PlayerX                 ; F05F
    SEC                         ; F062
    SBC #$02                    ; F063
    STA ObjX,Y                  ; F065
    LDA PlayerY                 ; F068
    SEC                         ; F06B
    SBC #$10                    ; F06C
    STA ObjY,Y                  ; F06E
    LDA LF0A6                   ; F071
    STA ObjFrame,Y              ; F074
    LDA LF0A7                   ; F077
    STA ObjDirection,Y          ; F07A
    LDA LF0A8                   ; F07D
    STA ObjState,Y              ; F080
    LDA LF0A9                   ; F083
    STA ObjType,Y               ; F086
    LDA LF0AA                   ; F089
    STA ObjTimerReload,Y        ; F08C
    LDA LF0AB                   ; F08F
    STA ObjSpeed,Y              ; F092
    LDA LF0AC                   ; F095
    STA ObjClass,Y              ; F098
    LDA LF0AD                   ; F09B
    STA ObjSize,Y               ; F09E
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
    LDA ObjActive,Y             ; F0B3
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
    STA ObjActive,Y             ; F0C8
    LDA PlayerX                 ; F0CB
    SEC                         ; F0CE
    SBC #$04                    ; F0CF
    STA ObjX,Y                  ; F0D1
    LDA PlayerY                 ; F0D4
    SEC                         ; F0D7
    SBC #$10                    ; F0D8
    STA ObjY,Y                  ; F0DA
    JMP LF0F7                   ; F0DD
LF0E0:
    LDA #$01                    ; F0E0
    STA ObjActive,Y             ; F0E2
    LDA PlayerX                 ; F0E5
    SEC                         ; F0E8
    ADC #$02                    ; F0E9
    STA ObjX,Y                  ; F0EB
    LDA PlayerY                 ; F0EE
    SEC                         ; F0F1
    SBC #$10                    ; F0F2
    STA ObjY,Y                  ; F0F4
LF0F7:
    LDA LF12C                   ; F0F7
    STA ObjFrame,Y              ; F0FA
    LDA LF12D                   ; F0FD
    STA ObjDirection,Y          ; F100
    LDA LF12E                   ; F103
    STA ObjState,Y              ; F106
    LDA LF12F                   ; F109
    STA ObjType,Y               ; F10C
    LDA LF130                   ; F10F
    STA ObjTimerReload,Y        ; F112
    LDA LF131                   ; F115
    STA ObjSpeed,Y              ; F118
    LDA LF132                   ; F11B
    STA ObjClass,Y              ; F11E
    LDA LF133                   ; F121
    STA ObjSize,Y               ; F124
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
    LDA ObjActive,Y             ; F136
    AND #$01                    ; F139
    BNE LF185                   ; F13B
    LDA #$01                    ; F13D
    STA ObjActive,Y             ; F13F
    LDA PlayerX                 ; F142
    SEC                         ; F145
    SBC #$10                    ; F146
    STA ObjX,Y                  ; F148
    LDA PlayerY                 ; F14B
    SEC                         ; F14E
    SBC #$08                    ; F14F
    STA ObjY,Y                  ; F151
    LDA LF189                   ; F154
    STA ObjFrame,Y              ; F157
    LDA LF18A                   ; F15A
    STA ObjDirection,Y          ; F15D
    LDA LF18B                   ; F160
    STA ObjState,Y              ; F163
    LDA LF18C                   ; F166
    STA ObjType,Y               ; F169
    LDA LF18D                   ; F16C
    STA ObjTimerReload,Y        ; F16F
    LDA LF18E                   ; F172
    STA ObjSpeed,Y              ; F175
    LDA LF18F                   ; F178
    STA ObjClass,Y              ; F17B
    LDA LF190                   ; F17E
    STA ObjSize,Y               ; F181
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
    LDA ObjActive,Y             ; F193
    AND #$01                    ; F196
    BNE LF1E2                   ; F198
    LDA #$01                    ; F19A
    STA ObjActive,Y             ; F19C
    LDA PlayerX                 ; F19F
    SEC                         ; F1A2
    ADC #$10                    ; F1A3
    STA ObjX,Y                  ; F1A5
    LDA PlayerY                 ; F1A8
    SEC                         ; F1AB
    SBC #$08                    ; F1AC
    STA ObjY,Y                  ; F1AE
    LDA LF1E6                   ; F1B1
    STA ObjFrame,Y              ; F1B4
    LDA LF1E7                   ; F1B7
    STA ObjDirection,Y          ; F1BA
    LDA LF1E8                   ; F1BD
    STA ObjState,Y              ; F1C0
    LDA LF1E9                   ; F1C3
    STA ObjType,Y               ; F1C6
    LDA LF1EA                   ; F1C9
    STA ObjTimerReload,Y        ; F1CC
    LDA LF1EB                   ; F1CF
    STA ObjSpeed,Y              ; F1D2
    LDA LF1EC                   ; F1D5
    STA ObjClass,Y              ; F1D8
    LDA LF1ED                   ; F1DB
    STA ObjSize,Y               ; F1DE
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
    LDA PlayerY                 ; F1EE
    CMP #$58                    ; F1F1
    BCC LF211                   ; F1F3
    LDY BombSlots               ; F1F5
    CPY #$01                    ; F1F8
    BCS LF211                   ; F1FA
    LDY BombSlots+1             ; F1FC
    CPY #$01                    ; F1FF
    BCS LF211                   ; F201
    LDA #$01                    ; F203
    STA BombSlots               ; F205
    STA BombSlots+1             ; F208
    JSR SpawnBombSight          ; F20B
    JSR SpawnBomb               ; F20E
LF211:
    RTS                         ; F211
SpawnBombSight:
; first free slot from 22: type $16, frame $22, at player X, Y - $50
    LDY #$16                    ; F212
LF214:
    LDA ObjActive,Y             ; F214
    AND #$01                    ; F217
    BNE LF261                   ; F219
    LDA #$01                    ; F21B
    STA ObjActive,Y             ; F21D
    LDA PlayerX                 ; F220
    STA ObjX,Y                  ; F223
    LDA PlayerY                 ; F226
    SEC                         ; F229
    SBC LF265                   ; F22A
    STA ObjY,Y                  ; F22D
    LDA LF266                   ; F230
    STA ObjFrame,Y              ; F233
    LDA LF267                   ; F236
    STA ObjDirection,Y          ; F239
    LDA LF268                   ; F23C
    STA ObjState,Y              ; F23F
    LDA LF269                   ; F242
    STA ObjType,Y               ; F245
    LDA LF26A                   ; F248
    STA ObjTimerReload,Y        ; F24B
    LDA LF26B                   ; F24E
    STA ObjSpeed,Y              ; F251
    LDA LF26C                   ; F254
    STA ObjClass,Y              ; F257
    LDA LF26D                   ; F25A
    STA ObjSize,Y               ; F25D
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
    LDA ObjActive,Y             ; F270
    AND #$01                    ; F273
    BNE LF2BD                   ; F275
    LDA #$01                    ; F277
    STA ObjActive,Y             ; F279
    LDA PlayerX                 ; F27C
    STA ObjX,Y                  ; F27F
    LDA PlayerY                 ; F282
    SEC                         ; F285
    SBC LF2C1                   ; F286
    STA ObjY,Y                  ; F289
    LDA LF2C2                   ; F28C
    STA ObjFrame,Y              ; F28F
    LDA LF2C3                   ; F292
    STA ObjDirection,Y          ; F295
    LDA LF2C4                   ; F298
    STA ObjState,Y              ; F29B
    LDA LF2C5                   ; F29E
    STA ObjType,Y               ; F2A1
    LDA LF2C6                   ; F2A4
    STA ObjTimerReload,Y        ; F2A7
    LDA LF2C7                   ; F2AA
    STA ObjSpeed,Y              ; F2AD
    LDA LF2C8                   ; F2B0
    STA ObjClass,Y              ; F2B3
    LDA LF2C9                   ; F2B6
    STA ObjSize,Y               ; F2B9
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
    .byte $03
; data region $0BF2CA-$0BF2FF (other): 54 bytes of $00 fill before the aligned $F300
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
; data region $0BF300-$0BF300 (unused): RTS pointed to only by entry 0 of the jump table $F57E, which is never used (Y = PlayerCount*2, PlayerCount is 1 or 2)
    .byte $60
InsertPlayer1Score:
; player 1's score $0404/$0405 against the five top scores $0410-$0419; rank -> $041A, lower entries moved down (ShiftTopScoresDown)
    LDA PlayerScores            ; F301
    STA CompareA                ; F304
    LDA PlayerScores+1          ; F307
    STA CompareA+1              ; F30A
    LDA TopScores               ; F30D
    STA CompareB                ; F310
    LDA TopScores+1             ; F313
    STA CompareB+1              ; F316
    JSR CompareScoreWithEntry   ; F319
    LDA CompareLarger           ; F31C
    STA TopScores               ; F31F
    LDA CompareLarger+1         ; F322
    STA TopScores+1             ; F325
    LDA CompareResult           ; F328
    BNE LF330                   ; F32B
    JMP LF33D                   ; F32D
LF330:
    LDA #$01                    ; F330
    STA Player1Rank             ; F332
    LDX #$08                    ; F335
    LDY #$00                    ; F337
    JSR ShiftTopScoresDown      ; F339
    RTS                         ; F33C
LF33D:
    LDA PlayerScores            ; F33D
    STA CompareA                ; F340
    LDA PlayerScores+1          ; F343
    STA CompareA+1              ; F346
    LDA TopScores+2             ; F349
    STA CompareB                ; F34C
    LDA TopScores+3             ; F34F
    STA CompareB+1              ; F352
    JSR CompareScoreWithEntry   ; F355
    LDA CompareLarger           ; F358
    STA TopScores+2             ; F35B
    LDA CompareLarger+1         ; F35E
    STA TopScores+3             ; F361
    LDA CompareResult           ; F364
    BNE LF36C                   ; F367
    JMP LF379                   ; F369
LF36C:
    LDA #$02                    ; F36C
    STA Player1Rank             ; F36E
    LDX #$06                    ; F371
    LDY #$02                    ; F373
    JSR ShiftTopScoresDown      ; F375
    RTS                         ; F378
LF379:
    LDA PlayerScores            ; F379
    STA CompareA                ; F37C
    LDA PlayerScores+1          ; F37F
    STA CompareA+1              ; F382
    LDA TopScores+4             ; F385
    STA CompareB                ; F388
    LDA TopScores+5             ; F38B
    STA CompareB+1              ; F38E
    JSR CompareScoreWithEntry   ; F391
    LDA CompareLarger           ; F394
    STA TopScores+4             ; F397
    LDA CompareLarger+1         ; F39A
    STA TopScores+5             ; F39D
    LDA CompareResult           ; F3A0
    BNE LF3A8                   ; F3A3
    JMP LF3B5                   ; F3A5
LF3A8:
    LDA #$03                    ; F3A8
    STA Player1Rank             ; F3AA
    LDX #$04                    ; F3AD
    LDY #$04                    ; F3AF
    JSR ShiftTopScoresDown      ; F3B1
    RTS                         ; F3B4
LF3B5:
    LDA PlayerScores            ; F3B5
    STA CompareA                ; F3B8
    LDA PlayerScores+1          ; F3BB
    STA CompareA+1              ; F3BE
    LDA TopScores+6             ; F3C1
    STA CompareB                ; F3C4
    LDA TopScores+7             ; F3C7
    STA CompareB+1              ; F3CA
    JSR CompareScoreWithEntry   ; F3CD
    LDA CompareLarger           ; F3D0
    STA TopScores+6             ; F3D3
    LDA CompareLarger+1         ; F3D6
    STA TopScores+7             ; F3D9
    LDA CompareResult           ; F3DC
    BNE LF3E4                   ; F3DF
    JMP LF3F1                   ; F3E1
LF3E4:
    LDA #$04                    ; F3E4
    STA Player1Rank             ; F3E6
    LDX #$02                    ; F3E9
    LDY #$06                    ; F3EB
    JSR ShiftTopScoresDown      ; F3ED
    RTS                         ; F3F0
LF3F1:
    LDA PlayerScores            ; F3F1
    STA CompareA                ; F3F4
    LDA PlayerScores+1          ; F3F7
    STA CompareA+1              ; F3FA
    LDA TopScores+8             ; F3FD
    STA CompareB                ; F400
    LDA TopScores+9             ; F403
    STA CompareB+1              ; F406
    JSR CompareScoreWithEntry   ; F409
    LDA CompareLarger           ; F40C
    STA TopScores+8             ; F40F
    LDA CompareLarger+1         ; F412
    STA TopScores+9             ; F415
    LDA CompareResult           ; F418
    BNE LF420                   ; F41B
    JMP LF426                   ; F41D
LF420:
    LDA #$05                    ; F420
    STA Player1Rank             ; F422
    RTS                         ; F425
LF426:
    LDA #$00                    ; F426
    STA Player1Rank             ; F428
    RTS                         ; F42B
InsertBothScores:
; InsertPlayer1Score, BackupTopScores, then player 2's score $0406/$0407; rank -> $041B
    JSR InsertPlayer1Score      ; F42C
    JSR BackupTopScores         ; F42F
    LDA PlayerScores+2          ; F432
    STA CompareA                ; F435
    LDA PlayerScores+3          ; F438
    STA CompareA+1              ; F43B
    LDA TopScores               ; F43E
    STA CompareB                ; F441
    LDA TopScores+1             ; F444
    STA CompareB+1              ; F447
    JSR CompareScoreWithEntry   ; F44A
    LDA CompareLarger           ; F44D
    STA TopScores               ; F450
    LDA CompareLarger+1         ; F453
    STA TopScores+1             ; F456
    LDA CompareResult           ; F459
    BNE LF461                   ; F45C
    JMP LF46E                   ; F45E
LF461:
    LDA #$01                    ; F461
    STA Player2Rank             ; F463
    LDX #$08                    ; F466
    LDY #$00                    ; F468
    JSR ShiftTopScoresDown      ; F46A
    RTS                         ; F46D
LF46E:
    LDA PlayerScores+2          ; F46E
    STA CompareA                ; F471
    LDA PlayerScores+3          ; F474
    STA CompareA+1              ; F477
    LDA TopScores+2             ; F47A
    STA CompareB                ; F47D
    LDA TopScores+3             ; F480
    STA CompareB+1              ; F483
    JSR CompareScoreWithEntry   ; F486
    LDA CompareLarger           ; F489
    STA TopScores+2             ; F48C
    LDA CompareLarger+1         ; F48F
    STA TopScores+3             ; F492
    LDA CompareResult           ; F495
    BNE LF49D                   ; F498
    JMP LF4AA                   ; F49A
LF49D:
    LDA #$02                    ; F49D
    STA Player2Rank             ; F49F
    LDX #$06                    ; F4A2
    LDY #$02                    ; F4A4
    JSR ShiftTopScoresDown      ; F4A6
    RTS                         ; F4A9
LF4AA:
    LDA PlayerScores+2          ; F4AA
    STA CompareA                ; F4AD
    LDA PlayerScores+3          ; F4B0
    STA CompareA+1              ; F4B3
    LDA TopScores+4             ; F4B6
    STA CompareB                ; F4B9
    LDA TopScores+5             ; F4BC
    STA CompareB+1              ; F4BF
    JSR CompareScoreWithEntry   ; F4C2
    LDA CompareLarger           ; F4C5
    STA TopScores+4             ; F4C8
    LDA CompareLarger+1         ; F4CB
    STA TopScores+5             ; F4CE
    LDA CompareResult           ; F4D1
    BNE LF4D9                   ; F4D4
    JMP LF4E6                   ; F4D6
LF4D9:
    LDA #$03                    ; F4D9
    STA Player2Rank             ; F4DB
    LDX #$04                    ; F4DE
    LDY #$04                    ; F4E0
    JSR ShiftTopScoresDown      ; F4E2
    RTS                         ; F4E5
LF4E6:
    LDA PlayerScores+2          ; F4E6
    STA CompareA                ; F4E9
    LDA PlayerScores+3          ; F4EC
    STA CompareA+1              ; F4EF
    LDA TopScores+6             ; F4F2
    STA CompareB                ; F4F5
    LDA TopScores+7             ; F4F8
    STA CompareB+1              ; F4FB
    JSR CompareScoreWithEntry   ; F4FE
    LDA CompareLarger           ; F501
    STA TopScores+6             ; F504
    LDA CompareLarger+1         ; F507
    STA TopScores+7             ; F50A
    LDA CompareResult           ; F50D
    BNE LF515                   ; F510
    JMP LF522                   ; F512
LF515:
    LDA #$04                    ; F515
    STA Player2Rank             ; F517
    LDX #$02                    ; F51A
    LDY #$06                    ; F51C
    JSR ShiftTopScoresDown      ; F51E
    RTS                         ; F521
LF522:
    LDA PlayerScores+2          ; F522
    STA CompareA                ; F525
    LDA PlayerScores+3          ; F528
    STA CompareA+1              ; F52B
    LDA TopScores+8             ; F52E
    STA CompareB                ; F531
    LDA TopScores+9             ; F534
    STA CompareB+1              ; F537
    JSR CompareScoreWithEntry   ; F53A
    LDA CompareLarger           ; F53D
    STA TopScores+8             ; F540
    LDA CompareLarger+1         ; F543
    STA TopScores+9             ; F546
    LDA CompareResult           ; F549
    BNE LF551                   ; F54C
    JMP LF557                   ; F54E
LF551:
    LDA #$05                    ; F551
    STA Player2Rank             ; F553
    RTS                         ; F556
LF557:
    LDA #$00                    ; F557
    STA Player2Rank             ; F559
    RTS                         ; F55C
UpdateTopScores:
; clears the ranks $041A/$041B, BackupTopScores, by player count $0400 through the table at $F57E, then ResolveSameRank
    LDA #$00                    ; F55D
    STA Player1Rank             ; F55F
    STA Player2Rank             ; F562
    JSR BackupTopScores         ; F565
    LDA PlayerCount             ; F568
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
; data region $0BF57E-$0BF57E (unused): bank 05F $F57E: low byte of entry 0 of the jump table $F57E, read by LDA $F57E,Y at $F56D in UpdateTopScores $F55D with Y = PlayerCount * 2; PlayerCount $0400 is stored as 1 or 2 by the select screen ($8F98, $8FA9, $900B in bank 041) before any game, so Y is 2 or 4 and entry 0 is never fetched; its high byte is the unused region at $0BF57F; its CPU-read flag alone is the discarded read after the RTS at $F57D
    .byte $00
LF57F:
; data region $0BF57F-$0BF57F (unused): high byte of entry 0 of the jump table $F57E (LDA $F57E,Y / $F57F,Y at $F56D/$F572, Y = PlayerCount*2 = 2 or 4)
    .byte $F3
    .addr InsertPlayer1Score    ; F580
    .addr InsertBothScores      ; F582
LF584:
    LDA #$00                    ; F584
    STA Player1Rank             ; F586
    RTS                         ; F589
LF58A:
    RTS                         ; F58A
ResolveSameRank:
; two players with the same rank: player 1's rank $041A moves down one (0 past 5)
    LDA PlayerCount             ; F58B
    CMP #$02                    ; F58E
    BNE LF58A                   ; F590
    LDA Player2Rank             ; F592
    BEQ LF58A                   ; F595
    CMP Player1Rank             ; F597
    BEQ LF59D                   ; F59A
    RTS                         ; F59C
LF59D:
    LDA Player1Rank             ; F59D
    CMP #$05                    ; F5A0
    BEQ LF584                   ; F5A2
    CLC                         ; F5A4
    ADC #$01                    ; F5A5
    STA Player1Rank             ; F5A7
    RTS                         ; F5AA
LF5AB:
    LDA CompareA                ; F5AB
    CMP CompareB                ; F5AE
    BCS LF5B6                   ; F5B1
    JMP LF5C8                   ; F5B3
LF5B6:
    LDA CompareA+1              ; F5B6
    STA CompareLarger+1         ; F5B9
    LDA CompareA                ; F5BC
    STA CompareLarger           ; F5BF
    LDA #$01                    ; F5C2
    STA CompareResult           ; F5C4
    RTS                         ; F5C7
LF5C8:
    LDA CompareB+1              ; F5C8
    STA CompareLarger+1         ; F5CB
    LDA CompareB                ; F5CE
    STA CompareLarger           ; F5D1
    LDA #$00                    ; F5D4
    STA CompareResult           ; F5D6
    RTS                         ; F5D9
CompareScoreWithEntry:
; 16-bit $041C/$041D against $041E/$041F: larger -> $0420/$0421; $0422 = 1 if the first is not smaller
    LDA CompareA+1              ; F5DA
    CMP CompareB+1              ; F5DD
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
    LDA TopScores,Y             ; F5F1
    STA TopScoresBackup,Y       ; F5F4
    INY                         ; F5F7
    JMP LF5ED                   ; F5F8
LF5FB:
    RTS                         ; F5FB
ShiftTopScoresDown:
; X bytes from the backup $0430,Y -> $0412,Y
    CPX #$00                    ; F5FC
    BEQ LF5FB                   ; F5FE
    DEX                         ; F600
    LDA TopScoresBackup,Y       ; F601
    STA TopScores+2,Y           ; F604
    INY                         ; F607
    JMP ShiftTopScoresDown      ; F608
DrawTopScoreTable:
; the five top scores $0410-$0419 with DrawBigScore at PPU $2150, $21B0, $2210, $2270, $22D0
    LDA TopScores               ; F60B
    STA DivDividend             ; F60E
    LDA TopScores+1             ; F610
    STA DivDividend+1           ; F613
    LDA #$50                    ; F615
    STA BigScorePpuAddr         ; F617
    LDA #$21                    ; F61A
    STA BigScorePpuAddr+1       ; F61C
    JSR DrawBigScore            ; F61F
    LDA TopScores+2             ; F622
    STA DivDividend             ; F625
    LDA TopScores+3             ; F627
    STA DivDividend+1           ; F62A
    LDA #$B0                    ; F62C
    STA BigScorePpuAddr         ; F62E
    LDA #$21                    ; F631
    STA BigScorePpuAddr+1       ; F633
    JSR DrawBigScore            ; F636
    LDA TopScores+4             ; F639
    STA DivDividend             ; F63C
    LDA TopScores+5             ; F63E
    STA DivDividend+1           ; F641
    LDA #$10                    ; F643
    STA BigScorePpuAddr         ; F645
    LDA #$22                    ; F648
    STA BigScorePpuAddr+1       ; F64A
    JSR DrawBigScore            ; F64D
    LDA TopScores+6             ; F650
    STA DivDividend             ; F653
    LDA TopScores+7             ; F655
    STA DivDividend+1           ; F658
    LDA #$70                    ; F65A
    STA BigScorePpuAddr         ; F65C
    LDA #$22                    ; F65F
    STA BigScorePpuAddr+1       ; F661
    JSR DrawBigScore            ; F664
    LDA TopScores+8             ; F667
    STA DivDividend             ; F66A
    LDA TopScores+9             ; F66C
    STA DivDividend+1           ; F66F
    LDA #$D0                    ; F671
    STA BigScorePpuAddr         ; F673
    LDA #$22                    ; F676
    STA BigScorePpuAddr+1       ; F678
    JSR DrawBigScore            ; F67B
    RTS                         ; F67E
DrawBigScore:
; number $60/$61 -> five digits of 2x2 tiles (table at $F891) at PPU address $0440/$0441, WaitVBlankStart before each
    LDA #$00                    ; F67F
    STA DivDividend+2           ; F681
    STA DivDividend+3           ; F683
    JSR NumberToDigits          ; F685
    JSR WaitVBlankStart         ; F688
    LDA NumberDigits+4          ; F68B
    ASL A                       ; F68D
    ASL A                       ; F68E
    ASL A                       ; F68F
    TAY                         ; F690
    LDA LF891,Y                 ; F691
    STA DivDividend             ; F694
    LDA LF892,Y                 ; F696
    STA DivDividend+1           ; F699
    LDA LF893,Y                 ; F69B
    STA DivDividend+2           ; F69E
    LDA LF894,Y                 ; F6A0
    STA DivDividend+3           ; F6A3
    LDA BigScorePpuAddr         ; F6A5
    TAX                         ; F6A8
    LDA BigScorePpuAddr+1       ; F6A9
    STA PPUADDR                 ; F6AC
    STX PPUADDR                 ; F6AF
    LDA DivDividend             ; F6B2
    STA PPUDATA                 ; F6B4
    LDA DivDividend+2           ; F6B7
    STA PPUDATA                 ; F6B9
    LDA LF895,Y                 ; F6BC
    STA DivDividend             ; F6BF
    LDA LF896,Y                 ; F6C1
    STA DivDividend+1           ; F6C4
    LDA LF897,Y                 ; F6C6
    STA DivDividend+2           ; F6C9
    LDA LF898,Y                 ; F6CB
    STA DivDividend+3           ; F6CE
    LDA BigScorePpuAddr         ; F6D0
    CLC                         ; F6D3
    ADC #$20                    ; F6D4
    TAX                         ; F6D6
    LDA BigScorePpuAddr+1       ; F6D7
    ADC #$00                    ; F6DA
    STA PPUADDR                 ; F6DC
    STX PPUADDR                 ; F6DF
    LDA DivDividend             ; F6E2
    STA PPUDATA                 ; F6E4
    LDA DivDividend+2           ; F6E7
    STA PPUDATA                 ; F6E9
    JSR WaitVBlankStart         ; F6EC
    LDA NumberDigits+3          ; F6EF
    ASL A                       ; F6F1
    ASL A                       ; F6F2
    ASL A                       ; F6F3
    TAY                         ; F6F4
    LDA LF891,Y                 ; F6F5
    STA DivDividend             ; F6F8
    LDA LF892,Y                 ; F6FA
    STA DivDividend+1           ; F6FD
    LDA LF893,Y                 ; F6FF
    STA DivDividend+2           ; F702
    LDA LF894,Y                 ; F704
    STA DivDividend+3           ; F707
    LDA BigScorePpuAddr         ; F709
    CLC                         ; F70C
    ADC #$02                    ; F70D
    TAX                         ; F70F
    LDA BigScorePpuAddr+1       ; F710
    ADC #$00                    ; F713
    STA PPUADDR                 ; F715
    STX PPUADDR                 ; F718
    LDA DivDividend             ; F71B
    STA PPUDATA                 ; F71D
    LDA DivDividend+2           ; F720
    STA PPUDATA                 ; F722
    LDA LF895,Y                 ; F725
    STA DivDividend             ; F728
    LDA LF896,Y                 ; F72A
    STA DivDividend+1           ; F72D
    LDA LF897,Y                 ; F72F
    STA DivDividend+2           ; F732
    LDA LF898,Y                 ; F734
    STA DivDividend+3           ; F737
    LDA BigScorePpuAddr         ; F739
    CLC                         ; F73C
    ADC #$22                    ; F73D
    TAX                         ; F73F
    LDA BigScorePpuAddr+1       ; F740
    ADC #$00                    ; F743
    STA PPUADDR                 ; F745
    STX PPUADDR                 ; F748
    LDA DivDividend             ; F74B
    STA PPUDATA                 ; F74D
    LDA DivDividend+2           ; F750
    STA PPUDATA                 ; F752
    JSR WaitVBlankStart         ; F755
    LDA NumberDigits+2          ; F758
    ASL A                       ; F75A
    ASL A                       ; F75B
    ASL A                       ; F75C
    TAY                         ; F75D
    LDA LF891,Y                 ; F75E
    STA DivDividend             ; F761
    LDA LF892,Y                 ; F763
    STA DivDividend+1           ; F766
    LDA LF893,Y                 ; F768
    STA DivDividend+2           ; F76B
    LDA LF894,Y                 ; F76D
    STA DivDividend+3           ; F770
    LDA BigScorePpuAddr         ; F772
    CLC                         ; F775
    ADC #$04                    ; F776
    TAX                         ; F778
    LDA BigScorePpuAddr+1       ; F779
    ADC #$00                    ; F77C
    STA PPUADDR                 ; F77E
    STX PPUADDR                 ; F781
    LDA DivDividend             ; F784
    STA PPUDATA                 ; F786
    LDA DivDividend+2           ; F789
    STA PPUDATA                 ; F78B
    LDA LF895,Y                 ; F78E
    STA DivDividend             ; F791
    LDA LF896,Y                 ; F793
    STA DivDividend+1           ; F796
    LDA LF897,Y                 ; F798
    STA DivDividend+2           ; F79B
    LDA LF898,Y                 ; F79D
    STA DivDividend+3           ; F7A0
    LDA BigScorePpuAddr         ; F7A2
    CLC                         ; F7A5
    ADC #$24                    ; F7A6
    TAX                         ; F7A8
    LDA BigScorePpuAddr+1       ; F7A9
    ADC #$00                    ; F7AC
    STA PPUADDR                 ; F7AE
    STX PPUADDR                 ; F7B1
    LDA DivDividend             ; F7B4
    STA PPUDATA                 ; F7B6
    LDA DivDividend+2           ; F7B9
    STA PPUDATA                 ; F7BB
    JSR WaitVBlankStart         ; F7BE
    LDA NumberDigits+1          ; F7C1
    ASL A                       ; F7C3
    ASL A                       ; F7C4
    ASL A                       ; F7C5
    TAY                         ; F7C6
    LDA LF891,Y                 ; F7C7
    STA DivDividend             ; F7CA
    LDA LF892,Y                 ; F7CC
    STA DivDividend+1           ; F7CF
    LDA LF893,Y                 ; F7D1
    STA DivDividend+2           ; F7D4
    LDA LF894,Y                 ; F7D6
    STA DivDividend+3           ; F7D9
    LDA BigScorePpuAddr         ; F7DB
    CLC                         ; F7DE
    ADC #$06                    ; F7DF
    TAX                         ; F7E1
    LDA BigScorePpuAddr+1       ; F7E2
    ADC #$00                    ; F7E5
    STA PPUADDR                 ; F7E7
    STX PPUADDR                 ; F7EA
    LDA DivDividend             ; F7ED
    STA PPUDATA                 ; F7EF
    LDA DivDividend+2           ; F7F2
    STA PPUDATA                 ; F7F4
    LDA LF895,Y                 ; F7F7
    STA DivDividend             ; F7FA
    LDA LF896,Y                 ; F7FC
    STA DivDividend+1           ; F7FF
    LDA LF897,Y                 ; F801
    STA DivDividend+2           ; F804
    LDA LF898,Y                 ; F806
    STA DivDividend+3           ; F809
    LDA BigScorePpuAddr         ; F80B
    CLC                         ; F80E
    ADC #$26                    ; F80F
    TAX                         ; F811
    LDA BigScorePpuAddr+1       ; F812
    ADC #$00                    ; F815
    STA PPUADDR                 ; F817
    STX PPUADDR                 ; F81A
    LDA DivDividend             ; F81D
    STA PPUDATA                 ; F81F
    LDA DivDividend+2           ; F822
    STA PPUDATA                 ; F824
    JSR WaitVBlankStart         ; F827
    LDA NumberDigits            ; F82A
    ASL A                       ; F82C
    ASL A                       ; F82D
    ASL A                       ; F82E
    TAY                         ; F82F
    LDA LF891,Y                 ; F830
    STA DivDividend             ; F833
    LDA LF892,Y                 ; F835
    STA DivDividend+1           ; F838
    LDA LF893,Y                 ; F83A
    STA DivDividend+2           ; F83D
    LDA LF894,Y                 ; F83F
    STA DivDividend+3           ; F842
    LDA BigScorePpuAddr         ; F844
    CLC                         ; F847
    ADC #$08                    ; F848
    TAX                         ; F84A
    LDA BigScorePpuAddr+1       ; F84B
    ADC #$00                    ; F84E
    STA PPUADDR                 ; F850
    STX PPUADDR                 ; F853
    LDA DivDividend             ; F856
    STA PPUDATA                 ; F858
    LDA DivDividend+2           ; F85B
    STA PPUDATA                 ; F85D
    LDA LF895,Y                 ; F860
    STA DivDividend             ; F863
    LDA LF896,Y                 ; F865
    STA DivDividend+1           ; F868
    LDA LF897,Y                 ; F86A
    STA DivDividend+2           ; F86D
    LDA LF898,Y                 ; F86F
    STA DivDividend+3           ; F872
    LDA BigScorePpuAddr         ; F874
    CLC                         ; F877
    ADC #$28                    ; F878
    TAX                         ; F87A
    LDA BigScorePpuAddr+1       ; F87B
    ADC #$00                    ; F87E
    STA PPUADDR                 ; F880
    STX PPUADDR                 ; F883
    LDA DivDividend             ; F886
    STA PPUDATA                 ; F888
    LDA DivDividend+2           ; F88B
    STA PPUDATA                 ; F88D
    RTS                         ; F890
LF891:
; data region $0BF891-$0BF891 (table): bank 05F $F891: first byte ($01) of the digit table $F891 (8 bytes per digit), read by LDA $F891,Y at $F691, $F6F5, $F75E, $F7C7 and $F830 in the number drawing code at $F68B-$F83F with Y = digit * 8 (three ASL A of a NumberDigits byte); a traced run of Earth'sstarfighter reads it there with Y = 0 (digit 0) at all five places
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
    .byte $09
; data region $0BF8D9-$0BF8E0 (table): digit 9 (8 bytes) of the big-digit table $F891, read by DrawBigScore (Y = digit*8)
    .byte $01,$09,$02,$09,$21,$09,$22,$09
DrawRankMarks:
; DrawPlayer1RankMark, DrawPlayer2RankMark
    JSR DrawPlayer1RankMark     ; F8E1
    JSR DrawPlayer2RankMark     ; F8E4
    RTS                         ; F8E7
DrawPlayer1RankMark:
; by rank $041A: metasprite $3A at X $28 beside that table row
    LDA Player1Rank             ; F8E8
    ASL A                       ; F8EB
    TAY                         ; F8EC
    LDA LF8FB,Y                 ; F8ED
    STA $06                     ; F8F0
    LDA LF8FB+1,Y               ; F8F2
    STA $07                     ; F8F5
    JSR JumpIndirect06b         ; F8F7
    RTS                         ; F8FA
LF8FB:
; data region $0BF8FB-$0BF8FB (table): bank 05F $F8FB: low byte of entry 0 ($F907, a lone RTS for no rank) of the jump table $F8FB (6 words), read by LDA $F8FB,Y at $F8ED in DrawPlayer1RankMark $F8E8 with Y = Player1Rank * 2; a traced run of Earth'sstarfighter reads it there with Y = 0
    .addr LF907                 ; F8FB
    .addr LF908                 ; F8FD
    .addr LF912                 ; F8FF
    .addr LF91C                 ; F901
; data region $0BF903-$0BF906 (table): LF8FB entries 4-5 (Player1Rank 0-5)
    .addr LF926                 ; F903
    .addr LF930                 ; F905
LF907:
    RTS                         ; F907
LF908:
    JSR ResetBank8000           ; F908
    LDA #$54                    ; F90B
    STA MetaspriteY             ; F90D
    JMP LF93B                   ; F90F
LF912:
    JSR ResetBank8000           ; F912
    LDA #$6C                    ; F915
    STA MetaspriteY             ; F917
    JMP LF93B                   ; F919
LF91C:
    JSR ResetBank8000           ; F91C
    LDA #$84                    ; F91F
    STA MetaspriteY             ; F921
    JMP LF93B                   ; F923
LF926:
; data region $0BF926-$0BF939 (code): rank 4/5 handlers for player 1 (words in LF8FB entries 4-5)
    JSR ResetBank8000           ; F926
    LDA #$9C                    ; F929
    STA MetaspriteY             ; F92B
    JMP LF93B                   ; F92D
LF930:
    JSR ResetBank8000           ; F930
    LDA #$B4                    ; F933
    STA MetaspriteY             ; F935
    JMP LF93B                   ; F937
; data region $0BF93A-$0BF93A (unused): RTS after the JMP that ends the rank-5 handler: no branch or word gives $F93A
    .byte $60
LF93B:
    LDA #$28                    ; F93B
    STA MetaspriteX             ; F93D
    LDA #$3A                    ; F93F
    STA MetaspriteNumber        ; F941
    JSR DrawMetasprite          ; F943
    JSR MapSceneBank            ; F946
    RTS                         ; F949
DrawPlayer2RankMark:
; by rank $041B: metasprite $3B at X $28 beside that table row
    LDA Player2Rank             ; F94A
    ASL A                       ; F94D
    TAY                         ; F94E
    LDA LF95D,Y                 ; F94F
    STA $06                     ; F952
    LDA LF95D+1,Y               ; F954
    STA $07                     ; F957
    JSR JumpIndirect06b         ; F959
    RTS                         ; F95C
LF95D:
; data region $0BF95D-$0BF95D (table): bank 05F $F95D: low byte of entry 0 ($F969) of the jump table $F95D, read by LDA $F95D,Y at $F94F in DrawPlayer2RankMark $F94A with Y = Player2Rank * 2; a traced run of Earth'sstarfighter reads it there with Y = 0
    .addr LF969                 ; F95D
    .addr LF96A                 ; F95F
    .addr LF974                 ; F961
    .addr LF97E                 ; F963
; data region $0BF965-$0BF968 (table): LF95D entries 4-5 (Player2Rank 0-5)
    .addr LF988                 ; F965
    .addr LF992                 ; F967
LF969:
    RTS                         ; F969
LF96A:
    JSR ResetBank8000           ; F96A
    LDA #$54                    ; F96D
    STA MetaspriteY             ; F96F
    JMP LF99C                   ; F971
LF974:
; data region $0BF974-$0BF97D (code): rank 2 handler for player 2 (word in LF95D)
    JSR ResetBank8000           ; F974
    LDA #$6C                    ; F977
    STA MetaspriteY             ; F979
    JMP LF99C                   ; F97B
LF97E:
    JSR ResetBank8000           ; F97E
    LDA #$84                    ; F981
    STA MetaspriteY             ; F983
    JMP LF99C                   ; F985
LF988:
; data region $0BF988-$0BF99B (code): rank 4/5 handlers for player 2 (words in LF95D entries 4-5)
    JSR ResetBank8000           ; F988
    LDA #$9C                    ; F98B
    STA MetaspriteY             ; F98D
    JMP LF99C                   ; F98F
LF992:
    JSR ResetBank8000           ; F992
    LDA #$B4                    ; F995
    STA MetaspriteY             ; F997
    JMP LF99C                   ; F999
LF99C:
    LDA #$28                    ; F99C
    STA MetaspriteX             ; F99E
    LDA #$3B                    ; F9A0
    STA MetaspriteNumber        ; F9A2
    JSR DrawMetasprite          ; F9A4
    JSR MapSceneBank            ; F9A7
    RTS                         ; F9AA
LF9AB:
; data region $0BF9AB-$0BF9AB (table): bank 05F $F9AB: first of the six bytes $F9AB-$F9B0 ($00,$00,$00,$00,$08,$00) that ReturnToMenu $F9B1 pushes on the stack with LDA $F9AB,Y / PHA at $F9F3 through LDA $F9B0,Y / PHA at $FA07; Y is 0 from the LDY #$00 at $F9B1 and no instruction between changes it, and the instruction at $F9F3 runs in recordings; its CPU-read flag alone is the discarded read after the RTS at $F9AA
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
    STA ReturnStub,X            ; FA10
    INX                         ; FA13
    TXA                         ; FA14
    CLC                         ; FA15
    ADC #$1F                    ; FA16
    CMP #$4B                    ; FA18
    BNE LFA0D                   ; FA1A
    JMP ReturnStub              ; FA1C
LFA1F:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
; data region $0BFA4B-$0BFA7F (other): 53 bytes of $00 fill after JMP ($FFFC)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
; data region $0BFA80-$0BFA94 (unused): uncalled routine $FA80: fills OAM buffer with $F8 then does OAM DMA via $4014; no JSR/JMP operand, word or pointer gives $FA80
    .byte $A2,$00,$A9,$F8,$9D,$00,$02,$E8,$E8,$E8,$E8,$E0,$00,$D0,$F3,$A9
    .byte $02,$8D,$14,$40,$60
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
    LDA OamRotateBase           ; FABE
    CLC                         ; FAC0
    ADC #$4C                    ; FAC1
    AND #$FC                    ; FAC3
    STA OamRotateBase           ; FAC5
    SEC                         ; FAC7
    SBC #$C4                    ; FAC8
    STA OamOffset               ; FACA
    RTS                         ; FACC
LFACD:
    RTS                         ; FACD
; data region $0BFACE-$0BFACE (unused): bank 05F $FACE: opcode of LDA $45, the first instruction of the never-run entry $FACE-$FAED in front of DrawMetasprite $FAEE (LDA $45 / CMP #$40 / BCS $FACD, then the position $41-$44 minus $50-$53 into $46-$49, falling into DrawMetasprite) whose remaining bytes are the unused region at $0BFACF; every caller uses JSR $FAEE; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $FACE (the copy loop LDA $FA1F,X at $FA0D stops at $FA4A), and it follows the RTS at $FACD; its CPU-read flag alone is the discarded read after the RTS at $FACD
    .byte $A5
; data region $0BFACF-$0BFAED (unused): never-run code inside a routine whose bytes before $FACF are identified: (operand of LDA $45), CMP #$40, BCS $FACD, LDA $41, SEC, SBC $50, STA $46, LDA $42, SBC $51, STA $47, LDA $43, SEC, SBC $52, STA $48, LDA $44, SBC $53, STA $49 (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives an address in it, and no decoded code branches into it
    .byte $45,$C9,$40,$B0,$F9,$A5,$41,$38,$E5,$50,$85,$46,$A5,$42,$E5,$51
    .byte $85,$47,$A5,$43,$38,$E5,$52,$85,$48,$A5,$44,$E5,$53,$85,$49
DrawMetasprite:
    LDA MetaspriteNumber        ; FAEE
    ASL A                       ; FAF0
    TAY                         ; FAF1
    LDA MetaspriteTable,Y       ; FAF2
    STA $06                     ; FAF5
    LDA MetaspriteTable+$1,Y    ; FAF7
    STA $07                     ; FAFA
    LDY #$00                    ; FAFC
LFAFE:
    LDX OamOffset               ; FAFE
    LDA ($06),Y                 ; FB00
    CMP #$80                    ; FB02
    BEQ LFACD                   ; FB04
    BCS LFB21                   ; FB06
    LDA MetaspriteY             ; FB08
    CLC                         ; FB0A
    ADC ($06),Y                 ; FB0B
    STA SpriteYWork             ; FB0D
    LDA MetaspriteY+1           ; FB0F
    ADC #$00                    ; FB11
    BNE LFB34                   ; FB13
    LDA SpriteYWork             ; FB15
    CMP #$F0                    ; FB17
    BCC LFB1E                   ; FB19
    JMP LFB34                   ; FB1B
LFB1E:
    JMP LFB62                   ; FB1E
LFB21:
    LDA MetaspriteY             ; FB21
    CLC                         ; FB23
    ADC ($06),Y                 ; FB24
    STA SpriteYWork             ; FB26
    LDA MetaspriteY+1           ; FB28
    ADC #$FF                    ; FB2A
    BNE LFB34                   ; FB2C
    LDA SpriteYWork             ; FB2E
    CMP #$F0                    ; FB30
    BCC LFB1E                   ; FB32
LFB34:
    INY                         ; FB34
    INY                         ; FB35
    INY                         ; FB36
    INY                         ; FB37
    JMP LFAFE                   ; FB38
LFB3B:
    STA OAMSprites,X            ; FB3B
    DEX                         ; FB3E
    DEY                         ; FB3F
    LDA ($06),Y                 ; FB40
    STA OAMSprites,X            ; FB42
    DEY                         ; FB45
    DEX                         ; FB46
    LDA ($06),Y                 ; FB47
    STA OAMSprites,X            ; FB49
    INY                         ; FB4C
    INY                         ; FB4D
    INY                         ; FB4E
    LDA OamOffset               ; FB4F
    CLC                         ; FB51
    ADC #$C4                    ; FB52
    STA OamOffset               ; FB54
    LDA SpriteCount             ; FB56
    CLC                         ; FB58
    ADC #$01                    ; FB59
    STA SpriteCount             ; FB5B
    CMP #$40                    ; FB5D
    BNE LFAFE                   ; FB5F
    RTS                         ; FB61
LFB62:
    LDA SpriteYWork             ; FB62
    STA OAMSprites,X            ; FB64
    INX                         ; FB67
    INX                         ; FB68
    INX                         ; FB69
    INY                         ; FB6A
    INY                         ; FB6B
    INY                         ; FB6C
    LDA ($06),Y                 ; FB6D
    STA SpriteXWork             ; FB6F
    CMP #$80                    ; FB71
    BCS LFB8B                   ; FB73
    LDA MetaspriteX             ; FB75
    CLC                         ; FB77
    ADC ($06),Y                 ; FB78
    STA SpriteXWork             ; FB7A
    LDA MetaspriteX+1           ; FB7C
    ADC #$00                    ; FB7E
    BNE LFB9E                   ; FB80
    LDA SpriteXWork             ; FB82
    CMP #$F9                    ; FB84
    BCC LFB3B                   ; FB86
    JMP LFB9E                   ; FB88
LFB8B:
    LDA MetaspriteX             ; FB8B
    CLC                         ; FB8D
    ADC ($06),Y                 ; FB8E
    STA SpriteXWork             ; FB90
    LDA MetaspriteX+1           ; FB92
    ADC #$FF                    ; FB94
    BNE LFB9E                   ; FB96
    LDA SpriteXWork             ; FB98
    CMP #$F9                    ; FB9A
    BCC LFB3B                   ; FB9C
LFB9E:
    INY                         ; FB9E
    JMP LFAFE                   ; FB9F
LFBA2:
    RTS                         ; FBA2
HideUnusedSprites:
    LDA SpriteCount             ; FBA3
    CMP #$40                    ; FBA5
    BCS LFBA2                   ; FBA7
    LDX OamOffset               ; FBA9
    LDA #$F8                    ; FBAB
    STA OAMSprites,X            ; FBAD
    LDA OamOffset               ; FBB0
    CLC                         ; FBB2
    ADC #$C4                    ; FBB3
    STA OamOffset               ; FBB5
    LDA SpriteCount             ; FBB7
    CLC                         ; FBB9
    ADC #$01                    ; FBBA
    STA SpriteCount             ; FBBC
    JMP HideUnusedSprites       ; FBBE
ReadPads:
    LDX #$00                    ; FBC1
    LDA #$00                    ; FBC3
    STA PadHeld12,X             ; FBC5
    JSR ReadPad                 ; FBC7
    LDA PadPrevious12,X         ; FBCA
    EOR PadHeld12,X             ; FBCC
    AND PadHeld12,X             ; FBCE
    STA PadPressed12,X          ; FBD0
    LDA PadHeld12,X             ; FBD2
    STA PadPrevious12,X         ; FBD4
    LDX #$01                    ; FBD6
    LDA #$00                    ; FBD8
    STA PadHeld12,X             ; FBDA
    JSR ReadPad                 ; FBDC
    LDA PadPrevious12,X         ; FBDF
    EOR PadHeld12,X             ; FBE1
    AND PadHeld12,X             ; FBE3
    STA PadPressed12,X          ; FBE5
    LDA PadHeld12,X             ; FBE7
    STA PadPrevious12,X         ; FBE9
    LDA PadHeld12               ; FBEB
    ORA PadHeld12+1             ; FBED
    STA PadHeld12               ; FBEF
    STA PadHeld12+1             ; FBF1
    LDA PadPrevious12           ; FBF3
    ORA PadPrevious12+1         ; FBF5
    STA PadPrevious12           ; FBF7
    STA PadPrevious12+1         ; FBF9
    LDA PadPressed12            ; FBFB
    ORA PadPressed12+1          ; FBFD
    STA PadPressed12            ; FBFF
    STA PadPressed12+1          ; FC01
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
    ROL PadHeld12,X             ; FC14
    AND #$01                    ; FC16
    ORA PadHeld12,X             ; FC18
    STA PadHeld12,X             ; FC1A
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
    LDA FrameReady              ; FC2B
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
; data region $0BFC3B-$0BFC3B (unused): bank 05F $FC3B: opcode of LSR $0502, the first instruction of the never-run routine $FC3B-$FC43 (LSR $0502 / BCC $FC43 / JSR $FD45 / RTS) whose remaining bytes are the unused region at $0BFC3C; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $FC3B, and it follows the RTS at $FC3A; its CPU-read flag alone is the discarded read after the RTS at $FC3A
    .byte $4E
; data region $0BFC3C-$0BFC43 (unused): never-run code inside a routine whose bytes before $FC3C are identified: (operand of LSR $0502), BCC $FC43, JSR $FD45, RTS; decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 040-05F outside this run gives an address in it, and no decoded code branches into it
    .byte $02,$05,$90,$03,$20,$45,$FD,$60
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
; data region $0BFC68-$0BFC68 (unused): bank 05F $FC68: opcode of LDY #$00, the first instruction of the routine $FC68 whose remaining bytes are the unused region at $0BFC69; its only callers are the JSR $FC68 at $FDD5 and $FE13, both inside the uncalled library block $FD5F-$FE7B; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $FC68 apart from those two; its CPU-read flag alone is the discarded read after the RTS at $FC67
    .byte $A0
; data region $0BFC69-$0BFC86 (unused): routine $FC68, called only by the JSRs at $FDD5 and $FE13 inside the uncalled library block $FD5F-$FE7B
    .byte $00,$B1,$0A,$18,$65,$10,$91,$0C,$20,$87,$FC,$20,$8E,$FC,$A5,$0E
    .byte $38,$E9,$01,$85,$0E,$A5,$0F,$E9,$00,$85,$0F,$B0,$E4,$60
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
    LDA MenuArg2018Copy         ; FCF7
    ORA #$08                    ; FCF9
    STA VT_CHR_VA18             ; FCFB
    RTS                         ; FCFE
LFCFF:
    LDA MenuArg2018Copy         ; FCFF
    AND #$F7                    ; FD01
    STA VT_CHR_VA18             ; FD03
    RTS                         ; FD06
LoadChrBankList:
; (register, bank) pairs at ($06): bank + 2 * $2D to $2016/$2017/$2012-$2015 (table $FD39); $FF sets and $FE clears $2018 bit 3
    LDY #$00                    ; FD07
LFD09:
    LDA ChrBankBase             ; FD09
    STA ChrBankOffset           ; FD0B
    LDA ($06),Y                 ; FD0D
    CMP #$FF                    ; FD0F
    BEQ LFCF7                   ; FD11
    CMP #$FE                    ; FD13
    BEQ LFCFF                   ; FD15
    ASL ChrBankOffset           ; FD17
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
    ADC ChrBankOffset           ; FD2F
    STA ($08),Y                 ; FD31
    TXA                         ; FD33
    TAY                         ; FD34
    INY                         ; FD35
    JMP LFD09                   ; FD36
LFD39:
    .byte $16
LFD3A:
    .byte $20,$17,$20,$12,$20
; data region $0BFD3F-$0BFD44 (unused): LoadChrBankList register table $FD39 entries 3-5 ($2013-$2015): its only callers ($DFA7 scene lists from $8F45, $E84F round lists from $8F71) use lists that name registers 0 and 2 only (rounds: 0,6/2,11 and 0,8/2,11; scenes in bank 041: 0,2 / 0,2+2,12 / 0,4+2,11)
    .byte $13,$20,$14,$20,$15,$20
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
; data region $0BFD5F-$0BFDFF (unused): bank 05F $FD5F-$FDFF: first part of the uncalled library block $FD5F-$FE7B (its rest is the unused region at $0BFE00), decoded in full with legal opcodes: $FD5F-$FD88 writes $0F to $4034, sets PPU address $3F01, writes $03 to $4014, sets PPU address $3FFF, copies $03FF to $2007 and clears $4034; $FD89-$FDB7 adds the signed 16-bit value at ($0A)+3/+4 to the 24-bit value at ($0A)+0..+2; $FDB8-$FDDE sets up $0A-$10 from $70 and calls $FC68; $FDDF-$FDEE looks for the first non-zero byte of $68,X and stores $30 when all are zero; $FDEF onwards continues into the next region; no byte of it is flagged as executed, no JSR/JMP operand or branch outside the block gives an address in it, and the only byte pairs in banks 040-05F equal to an entry address ($FD5F, $FD89, $FDB8, $FDDF, $FDEF) are $FD89 in tile graphics (bank 044 $8D3C, PPU-fetched, and bank 046 $81FC); LoadChrBankList's LDA $FD39,X at $FD1B takes X = 0-5 only; the three CPU-read flags in the run are discarded reads: $FD5F after the RTS at $FD5E, $FDF7 and $FDFF the wrong-page reads of the taken branches at $FD11 and $FD15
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
    .byte $0C
; data region $0BFE00-$0BFE7B (unused): rest of the uncalled library block $FD5F-$FE7B: entry points $FD5F,$FD89,$FDB8,$FDDF,$FDEF,$FE25,$FE5E have no JSR/JMP/word refs; the code is not used anywhere in the ROM
    .byte $A9,$00,$85,$0D,$A5,$70,$18,$E5,$0E,$85,$0E,$A9,$00,$85,$0F,$A9
    .byte $30,$85,$10,$20,$68,$FC,$68,$85,$0E,$F0,$09,$C6,$0E,$A2,$00,$86
    .byte $0F,$20,$95,$FC,$60,$A5,$71,$F0,$05,$C9,$01,$F0,$10,$60,$A2,$00
    .byte $B5,$68,$18,$69,$30,$95,$68,$E8,$E4,$70,$D0,$F4,$60,$A0,$00,$A2
    .byte $00,$B5,$68,$D0,$0E,$C0,$01,$F0,$0A,$E4,$70,$F0,$06,$E8,$E4,$70
    .byte $D0,$EF,$60,$18,$69,$30,$95,$68,$A0,$01,$4C,$4D,$FE,$60,$A9,$68
    .byte $85,$0A,$A9,$00,$85,$0B,$A5,$72,$85,$0D,$A5,$73,$85,$0C,$A5,$70
    .byte $85,$0E,$C6,$0E,$A9,$00,$85,$0F,$20,$44,$FC,$60
    LDA #$10                    ; FE7C
    STA DivDivisor              ; FE7E
    LDA #$27                    ; FE80
    STA DivDivisor+1            ; FE82
    JSR Divide32by16            ; FE84
    LDA DivRemainder            ; FE87
    STA NumberDigits+1          ; FE89
    LDA DivRemainder+1          ; FE8B
    STA NumberDigits+2          ; FE8D
    LDA #$E8                    ; FE8F
    STA DivDivisor              ; FE91
    LDA #$03                    ; FE93
    STA DivDivisor+1            ; FE95
    JSR Divide32by16            ; FE97
    LDA DivDividend             ; FE9A
    STA MulProduct              ; FE9C
    JSR CopyWord66ToDividend    ; FE9E
    LDA #$64                    ; FEA1
    STA DivDivisor              ; FEA3
    LDA #$00                    ; FEA5
    STA DivDivisor+1            ; FEA7
    JSR Divide32by16            ; FEA9
    LDA DivDividend             ; FEAC
    STA MulProduct+1            ; FEAE
    JSR CopyWord66ToDividend    ; FEB0
    LDA #$0A                    ; FEB3
    STA DivDivisor              ; FEB5
    LDA #$00                    ; FEB7
    STA DivDivisor+1            ; FEB9
    JSR Divide32by16            ; FEBB
    LDA DivDividend             ; FEBE
    STA ScaleVelocityHi         ; FEC0
    LDA DivRemainder            ; FEC2
    STA NumberDigits            ; FEC4
    LDA #$00                    ; FEC6
    STA DivDividend+2           ; FEC8
    STA DivDividend+3           ; FECA
    LDA NumberDigits+1          ; FECC
    STA DivDividend             ; FECE
    LDA NumberDigits+2          ; FED0
    STA DivDividend+1           ; FED2
    LDA #$E8                    ; FED4
    STA DivDivisor              ; FED6
    LDA #$03                    ; FED8
    STA DivDivisor+1            ; FEDA
    JSR Divide32by16            ; FEDC
    LDA DivDividend             ; FEDF
    STA NumberDigits+1          ; FEE1
    JSR CopyWord66ToDividend    ; FEE3
    LDA #$64                    ; FEE6
    STA DivDivisor              ; FEE8
    LDA #$00                    ; FEEA
    STA DivDivisor+1            ; FEEC
    JSR Divide32by16            ; FEEE
    LDA DivDividend             ; FEF1
    STA NumberDigits+2          ; FEF3
    JSR CopyWord66ToDividend    ; FEF5
    LDA #$0A                    ; FEF8
    STA DivDivisor              ; FEFA
    LDA #$00                    ; FEFC
    STA DivDivisor+1            ; FEFE
    JSR Divide32by16            ; FF00
    LDA DivDividend             ; FF03
    STA NumberDigits+3          ; FF05
    LDA DivRemainder            ; FF07
    STA NumberDigits+4          ; FF09
    RTS                         ; FF0B
CopyWord66ToDividend:
; $66/$67 -> $60/$61, $62/$63 = 0 (used only by the number routine around $FE84)
    LDA #$00                    ; FF0C
    STA DivDividend+2           ; FF0E
    STA DivDividend+3           ; FF10
    LDA DivRemainder            ; FF12
    STA DivDividend             ; FF14
    LDA DivRemainder+1          ; FF16
    STA DivDividend+1           ; FF18
    RTS                         ; FF1A
Divide32by16:
    LDA #$00                    ; FF1B
    STA MulProduct              ; FF1D
    STA MulProduct+1            ; FF1F
    LDX #$20                    ; FF21
    CLC                         ; FF23
    ROL DivDividend             ; FF24
    ROL DivDividend+1           ; FF26
    ROL DivDividend+2           ; FF28
    ROL DivDividend+3           ; FF2A
LFF2C:
    ROL MulProduct              ; FF2C
    ROL MulProduct+1            ; FF2E
    BCS LFF42                   ; FF30
    LDA MulProduct+1            ; FF32
    CMP DivDivisor+1            ; FF34
    BEQ LFF3C                   ; FF36
    BCC LFF4F                   ; FF38
    BCS LFF42                   ; FF3A
LFF3C:
    LDA MulProduct              ; FF3C
    CMP DivDivisor              ; FF3E
    BCC LFF4F                   ; FF40
LFF42:
    LDA MulProduct              ; FF42
    SBC DivDivisor              ; FF44
    STA MulProduct              ; FF46
    LDA MulProduct+1            ; FF48
    SBC DivDivisor+1            ; FF4A
    STA MulProduct+1            ; FF4C
    SEC                         ; FF4E
LFF4F:
    ROL DivDividend             ; FF4F
    ROL DivDividend+1           ; FF51
    ROL DivDividend+2           ; FF53
    ROL DivDividend+3           ; FF55
    DEX                         ; FF57
    BNE LFF2C                   ; FF58
    RTS                         ; FF5A
Multiply8x8To68:
; $60 times $64 -> $68/$69 (shift-and-add)
    LDA #$00                    ; FF5B
    STA MulProduct              ; FF5D
    LDX #$08                    ; FF5F
LFF61:
    LSR DivDividend             ; FF61
    BCC LFF68                   ; FF63
    CLC                         ; FF65
    ADC DivDivisor              ; FF66
LFF68:
    ROR A                       ; FF68
    ROR MulProduct              ; FF69
    DEX                         ; FF6B
    BNE LFF61                   ; FF6C
    STA MulProduct+1            ; FF6E
    RTS                         ; FF70
; data region $0BFF71-$0BFFF9 (unused): bank 05F $FF71-$FFF9: 137 bytes of $00 between the RTS at $FF70 that ends Multiply8x8To68 and the vectors at $FFFA; no instruction operand in banks 040-05F addresses the run, and the lo/hi immediate pairs that would form an address in it are unrelated instructions (LDX #$FF / TXS with LDA #$88 at $8EC8 in bank 041, CMP #$FF with AND #$80 at $8D67 in bank 054, ADC #$FF with CMP #$F0 / CMP #$F9 at $FB2A / $FB94); that it is assembler fill is inferred from the unbroken run of $00; the CPU-read flag of $FF71 alone is the discarded read after the RTS at $FF70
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
