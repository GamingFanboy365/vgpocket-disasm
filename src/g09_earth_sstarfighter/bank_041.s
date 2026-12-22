; Earth'sstarfighter -- bank $041, file $082000-$083FFF, CPU $8000-$9FFF
; code 944 bytes, CPU data 4608, graphics 0, untouched 2643
.segment "BANK_041"

Bank041 = *                  ; bank start, for the .assert lines below
    .assert * - Bank041 = MetaspriteTable - $8000, error, "MetaspriteTable must stay at $8000: code reads it there in every bank mapped at $8000 (data/banks)"
    .addr B041_8002             ; 8000
B041_8002:
    .byte $FC,$01,$00,$FD,$80
B041_8007:
    .incbin "baserom.bin", $082007, $0400   ; 100% read by CPU
B041_8407:
    .incbin "baserom.bin", $082407, $0401   ; 100% read by CPU
    .addr B041_8007             ; 8808
    .byte $00,$20,$FF,$03,$00
    .addr B041_8407             ; 880F
    .byte $00,$24,$FF,$03,$FF,$30,$00,$12,$00,$22,$00,$02,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$30,$00,$07,$00,$27,$00,$09,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$30,$00,$0F,$00,$12,$00,$16,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$38,$00,$19,$00,$29,$00,$39,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$00,$02,$FE
TitleSetup:
    LDA #$04                    ; 8899
    STA RoundScreenFlag         ; 889B
    LDA #$20                    ; 889E
    STA PpuCtrlCopy             ; 88A0
    STA PPUCTRL                 ; 88A3
    LDA #$00                    ; 88A6
    STA ScrollXPos              ; 88A8
    STA ScrollYPos              ; 88AA
    STA SceneValue58            ; 88AC
    STA SceneValue5A            ; 88AE
    STA ScrollYScreen           ; 88B0
    LDA #$00                    ; 88B3
    STA PPUSCROLL               ; 88B5
    STA PPUSCROLL               ; 88B8
    LDA #$00                    ; 88BB
    STA WaitTimer+1             ; 88BD
    LDA #$80                    ; 88C0
    STA WaitTimer               ; 88C2
    LDA #$00                    ; 88C5
    STA PadPressed12            ; 88C7
    STA PadHeld12               ; 88C9
    LDA #$00                    ; 88CB
    STA SpriteCount             ; 88CD
    JSR HideUnusedSprites       ; 88CF
    LDA #$02                    ; 88D2
    STA OAMDMA                  ; 88D4
    RTS                         ; 88D7
TitleRun:
    LDA #$00                    ; 88D8
    STA SndRequest              ; 88DA
B041_88DD:
    JSR WaitVBlankStart         ; 88DD
    LDA PpuCtrlCopy             ; 88E0
    STA PPUCTRL                 ; 88E3
    LDA #$1E                    ; 88E6
    STA PPUMASK                 ; 88E8
    LDA ScrollXPos              ; 88EB
    STA PPUSCROLL               ; 88ED
    LDA ScrollYScreen           ; 88F0
    STA PPUSCROLL               ; 88F3
    JSR UpdateSound             ; 88F6
    JSR CountDownWaitTimer      ; 88F9
    LDA WaitTimerDone           ; 88FC
    CMP #$00                    ; 88FF
    BEQ B041_8906               ; 8901
    JSR ReadPads                ; 8903
B041_8906:
    LDA PadPressed12            ; 8906
    AND #$40                    ; 8908
    BEQ B041_890F               ; 890A
    JMP StopSceneSound          ; 890C
B041_890F:
    LDA PadPressed12            ; 890F
    LDA PadHeld12               ; 8911
    AND #$80                    ; 8913
    BEQ B041_891A               ; 8915
    JMP StopSceneSound          ; 8917
B041_891A:
    LDA PadHeld12               ; 891A
    AND #$10                    ; 891C
    BEQ B041_8923               ; 891E
    JMP StopSceneSound          ; 8920
B041_8923:
    LDA DivDividend+1           ; 8923
    CMP #$08                    ; 8925
    BCC B041_8938               ; 8927
    LDA #$00                    ; 8929
    STA DivDividend             ; 892B
    STA DivDividend+1           ; 892D
    LDA #$FE                    ; 892F
    STA SndRequest              ; 8931
    JSR UpdateSound             ; 8934
    RTS                         ; 8937
B041_8938:
    LDA DivDividend             ; 8938
    CLC                         ; 893A
    ADC #$01                    ; 893B
    STA DivDividend             ; 893D
    LDA DivDividend+1           ; 893F
    ADC #$00                    ; 8941
    STA DivDividend+1           ; 8943
    LDA #$00                    ; 8945
    STA SpriteCount             ; 8947
    STA ClearedAtFrameStart     ; 8949
    JSR RotateOamOffset         ; 894C
    JSR HideUnusedSprites       ; 894F
    JMP B041_88DD               ; 8952
StopSceneSound:
; $60/$61 = 0, sound request $FE (stop), UpdateSound
    LDA #$00                    ; 8955
    STA DivDividend             ; 8957
    STA DivDividend+1           ; 8959
    LDA #$FE                    ; 895B
    STA SndRequest              ; 895D
    JSR UpdateSound             ; 8960
    RTS                         ; 8963
B041_8964:
; data region $082964-$082964 (map): bank 041 $8964: first byte ($01) of the $0400-byte name table $8964-$8D63 of scene 1: the 7-byte block record at $8D64 (source $8964, PPU address $2000, count $03FF) is entry 1 of the scene table $8F3D (bank 040), which DrawSceneScreens $DF7B hands to DrawVramBlockList $FCBC, and CopyToVram's LDA ($0A),Y at $FC50 reads the block from its first byte; a traced run of Earth'sstarfighter reads it there with Y = 0, bank 041 mapped and the PPU address at $2000
    .incbin "baserom.bin", $082964, $0401   ; 100% read by CPU
    .addr B041_8964             ; 8D65
    .byte $00,$20,$FF,$03,$FF,$07,$00,$17,$00,$27,$00,$38,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$07,$00,$30,$00,$06,$00,$0E,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$07,$00,$0E,$00,$17,$00,$28,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$07,$00,$38,$00,$17,$00,$28,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$10,$00,$11,$00,$3C,$00,$0E,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$00,$02,$02,$0C,$FF
SelectSetup:
    LDA #$04                    ; 8E11
    STA RoundScreenFlag         ; 8E13
    LDA #$08                    ; 8E16
    STA PpuCtrlCopy             ; 8E18
    STA PPUCTRL                 ; 8E1B
    LDA #$00                    ; 8E1E
    STA ScrollXPos              ; 8E20
    STA ScrollYPos              ; 8E22
    STA SceneValue58            ; 8E24
    STA SceneValue5A            ; 8E26
    STA ScrollYScreen           ; 8E28
    LDA #$00                    ; 8E2B
    STA PPUSCROLL               ; 8E2D
    STA PPUSCROLL               ; 8E30
    LDA #$00                    ; 8E33
    STA SelectCursor            ; 8E35
    LDA #$00                    ; 8E38
    STA WaitTimer+1             ; 8E3A
    LDA #$20                    ; 8E3D
    STA WaitTimer               ; 8E3F
    LDA #$00                    ; 8E42
    STA PadPressed12            ; 8E44
    STA PadHeld12               ; 8E46
    RTS                         ; 8E48
SelectRun:
    JSR WaitVBlankStart         ; 8E49
    LDA PpuCtrlCopy             ; 8E4C
    STA PPUCTRL                 ; 8E4F
    LDA #$1E                    ; 8E52
    STA PPUMASK                 ; 8E54
    LDA ScrollXPos              ; 8E57
    STA PPUSCROLL               ; 8E59
    LDA ScrollYScreen           ; 8E5C
    STA PPUSCROLL               ; 8E5F
    LDA #$02                    ; 8E62
    STA OAMDMA                  ; 8E64
    JSR UpdateSound             ; 8E67
    JSR CountDownWaitTimer      ; 8E6A
    LDA WaitTimerDone           ; 8E6D
    CMP #$00                    ; 8E70
    BEQ B041_8E77               ; 8E72
    JSR ReadPads                ; 8E74
B041_8E77:
    LDA PadPressed12            ; 8E77
    AND #$20                    ; 8E79
    BEQ B041_8E80               ; 8E7B
    JSR SelectCursorNext        ; 8E7D
B041_8E80:
    LDA PadPressed12            ; 8E80
    AND #$08                    ; 8E82
    BEQ B041_8E89               ; 8E84
    JSR SelectCursorUp          ; 8E86
B041_8E89:
    LDA PadPressed12            ; 8E89
    AND #$04                    ; 8E8B
    BEQ B041_8E92               ; 8E8D
    JSR SelectCursorDown        ; 8E8F
B041_8E92:
    LDA PadPressed12            ; 8E92
    AND #$40                    ; 8E94
    BEQ B041_8E9B               ; 8E96
    JMP B041_8F6E               ; 8E98
B041_8E9B:
    LDA PadPressed12            ; 8E9B
    LDA PadHeld12               ; 8E9D
    AND #$80                    ; 8E9F
    BEQ B041_8EA6               ; 8EA1
    JMP SelectChoose            ; 8EA3
B041_8EA6:
    LDA PadHeld12               ; 8EA6
    AND #$10                    ; 8EA8
    BEQ B041_8EAF               ; 8EAA
    JMP B041_8F71               ; 8EAC
B041_8EAF:
    LDA #$00                    ; 8EAF
    STA SpriteCount             ; 8EB1
    STA ClearedAtFrameStart     ; 8EB3
    JSR RotateOamOffset         ; 8EB6
    JSR DrawSelectCursor        ; 8EB9
    JSR HideUnusedSprites       ; 8EBC
    LDA DivDividend+1           ; 8EBF
    CMP #$08                    ; 8EC1
    BCC B041_8EDD               ; 8EC3
    JSR StartDemo               ; 8EC5
    LDX #$FF                    ; 8EC8
    TXS                         ; 8ECA
    LDA #$88                    ; 8ECB
    STA PpuCtrlCopy             ; 8ECD
    STA PPUCTRL                 ; 8ED0
    LDA #$00                    ; 8ED3
    STA FrameReady              ; 8ED5
    JSR ClearPaletteToBlack     ; 8ED7
    JMP Main                    ; 8EDA
B041_8EDD:
    LDA DivDividend             ; 8EDD
    CLC                         ; 8EDF
    ADC #$01                    ; 8EE0
    STA DivDividend             ; 8EE2
    LDA DivDividend+1           ; 8EE4
    ADC #$00                    ; 8EE6
    STA DivDividend+1           ; 8EE8
    JMP SelectRun               ; 8EEA
DrawSelectCursor:
; through the table at $8F00 by cursor $062A: metasprite 0 at X $52 and the row's Y ($73, $83, ...)
    LDA SelectCursor            ; 8EED
    ASL A                       ; 8EF0
    TAY                         ; 8EF1
    LDA B041_8F00,Y             ; 8EF2
    STA $06                     ; 8EF5
    LDA B041_8F00+1,Y           ; 8EF7
    STA $07                     ; 8EFA
    JSR JumpIndirect06          ; 8EFC
    RTS                         ; 8EFF
B041_8F00:
; data region $082F00-$082F00 (table): bank 041 $8F00: low byte of entry 0 ($8F08) of the cursor-drawing jump table $8F00, read by LDA $8F00,Y at $8EF2 in DrawSelectCursor $8EED with Y = SelectCursor * 2; a traced run of Earth'sstarfighter reads it there with Y = 0 (cursor on the first choice)
    .addr B041_8F08             ; 8F00
    .addr B041_8F18             ; 8F02
    .addr B041_8F28             ; 8F04
    .addr B041_8F38             ; 8F06
B041_8F08:
    LDA #$52                    ; 8F08
    STA MetaspriteX             ; 8F0A
    LDA #$73                    ; 8F0C
    STA MetaspriteY             ; 8F0E
    LDA #$00                    ; 8F10
    STA MetaspriteNumber        ; 8F12
    JSR DrawMetasprite          ; 8F14
    RTS                         ; 8F17
B041_8F18:
    LDA #$52                    ; 8F18
    STA MetaspriteX             ; 8F1A
    LDA #$83                    ; 8F1C
    STA MetaspriteY             ; 8F1E
    LDA #$00                    ; 8F20
    STA MetaspriteNumber        ; 8F22
    JSR DrawMetasprite          ; 8F24
    RTS                         ; 8F27
B041_8F28:
    LDA #$52                    ; 8F28
    STA MetaspriteX             ; 8F2A
    LDA #$93                    ; 8F2C
    STA MetaspriteY             ; 8F2E
    LDA #$00                    ; 8F30
    STA MetaspriteNumber        ; 8F32
    JSR DrawMetasprite          ; 8F34
    RTS                         ; 8F37
B041_8F38:
    LDA #$52                    ; 8F38
    STA MetaspriteX             ; 8F3A
    LDA #$A3                    ; 8F3C
    STA MetaspriteY             ; 8F3E
    LDA #$00                    ; 8F40
    STA MetaspriteNumber        ; 8F42
    JSR DrawMetasprite          ; 8F44
    RTS                         ; 8F47
B041_8F48:
    RTS                         ; 8F48
SelectCursorUp:
    LDA SelectCursor            ; 8F49
    BEQ B041_8F48               ; 8F4C
    SEC                         ; 8F4E
    SBC #$01                    ; 8F4F
    STA SelectCursor            ; 8F51
    LDA #$14                    ; 8F54
    STA SndRequest              ; 8F56
    RTS                         ; 8F59
B041_8F5A:
    RTS                         ; 8F5A
SelectCursorDown:
    LDA SelectCursor            ; 8F5B
    CMP #$03                    ; 8F5E
    BEQ B041_8F5A               ; 8F60
    CLC                         ; 8F62
    ADC #$01                    ; 8F63
    STA SelectCursor            ; 8F65
    LDA #$14                    ; 8F68
    STA SndRequest              ; 8F6A
    RTS                         ; 8F6D
B041_8F6E:
    JMP SelectChoose            ; 8F6E
B041_8F71:
    JMP SelectChoose            ; 8F71
SelectChoose:
    LDA #$00                    ; 8F74
    STA SpriteCount             ; 8F76
    JSR HideUnusedSprites       ; 8F78
    LDA SelectCursor            ; 8F7B
    ASL A                       ; 8F7E
    TAY                         ; 8F7F
    LDA SelectActions,Y         ; 8F80
    STA $06                     ; 8F83
    LDA SelectActions+1,Y       ; 8F85
    STA $07                     ; 8F88
    JSR JumpIndirect06          ; 8F8A
    RTS                         ; 8F8D
SelectActions:
; data region $082F8E-$082F8E (table): bank 041 $8F8E: low byte of entry 0 ($8F96) of the SelectActions jump table $8F8E, read by LDA $8F8E,Y at $8F80 in SelectChoose $8F74 with Y = SelectCursor * 2; a traced run of Earth'sstarfighter reads it there with Y = 0 (first choice picked)
    .addr SelectOnePlayer       ; 8F8E
    .addr SelectTwoPlayers      ; 8F90
    .addr SelectTopScore        ; 8F92
    .addr SelectExit            ; 8F94
SelectOnePlayer:
    LDA #$01                    ; 8F96
    STA PlayerCount             ; 8F98
    JSR InitPlayers             ; 8F9B
    LDA #$00                    ; 8F9E
    STA SelectChoice            ; 8FA0
    STA DemoMode                ; 8FA3
    RTS                         ; 8FA6
SelectTwoPlayers:
    LDA #$02                    ; 8FA7
    STA PlayerCount             ; 8FA9
    JSR InitPlayers             ; 8FAC
    LDA #$00                    ; 8FAF
    STA SelectChoice            ; 8FB1
    STA DemoMode                ; 8FB4
    RTS                         ; 8FB7
SelectTopScore:
    LDA #$00                    ; 8FB8
    STA Player1Rank             ; 8FBA
    STA Player2Rank             ; 8FBD
    LDA #$01                    ; 8FC0
    STA SelectChoice            ; 8FC2
    LDA #$03                    ; 8FC5
    STA SceneNumber             ; 8FC7
    JSR ClearPaletteToBlack     ; 8FC9
    JMP RunScene                ; 8FCC
SelectExit:
    LDA #$00                    ; 8FCF
    STA SelectChoice            ; 8FD1
    JMP ReturnToMenu            ; 8FD4
InitPlayers:
    LDA #$01                    ; 8FD7
    STA CurrentPlayer           ; 8FD9
    LDA #$05                    ; 8FDC
    STA Lives                   ; 8FDE
    STA Lives+1                 ; 8FE1
    LDA #$00                    ; 8FE4
    STA PlayerScores            ; 8FE6
    STA PlayerScores+1          ; 8FE9
    STA PlayerScores+2          ; 8FEC
    STA PlayerScores+3          ; 8FEF
    LDA #$00                    ; 8FF2
    STA PlayerMetasprite        ; 8FF4
    LDA #$03                    ; 8FF7
    STA PlayerSpeed             ; 8FF9
    LDA #$00                    ; 8FFC
    STA ShotPower               ; 8FFE
    LDA #$00                    ; 9001
    STA Round                   ; 9003
    STA RoundNumber             ; 9006
    RTS                         ; 9008
StartDemo:
; after the SELECT menu idles ($61 reaches 8): one player, InitPlayers, lives $0402 = 2, $0423 = 0, demo flag $0636 = 1; the caller then restarts Main
    LDA #$01                    ; 9009
    STA PlayerCount             ; 900B
    JSR InitPlayers             ; 900E
    LDA #$02                    ; 9011
    STA Lives                   ; 9013
    LDA #$00                    ; 9016
    STA SelectChoice            ; 9018
    LDA #$01                    ; 901B
    STA DemoMode                ; 901D
    RTS                         ; 9020
SelectCursorNext:
; Select pressed on the SELECT menu: sound $14, cursor $062A + 1, wrapping from 3 to 0
    LDA #$14                    ; 9021
    STA SndRequest              ; 9023
    LDA SelectCursor            ; 9026
    CMP #$03                    ; 9029
    BEQ B041_9034               ; 902B
    CLC                         ; 902D
    ADC #$01                    ; 902E
    STA SelectCursor            ; 9030
    RTS                         ; 9033
B041_9034:
    LDA #$00                    ; 9034
    STA SelectCursor            ; 9036
    RTS                         ; 9039
B041_903A:
; data region $08303A-$08303A (table): first byte of a data block right after an RTS: the word at file $08343B points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .incbin "baserom.bin", $08303A, $0401   ; 100% read by CPU
    .addr B041_903A             ; 943B
    .byte $00,$20,$FF,$03,$FF,$33,$00,$0F,$00,$1A,$00,$30,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$33,$00,$0F,$00,$16,$00,$06,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F
    .byte $00,$0F,$00,$0F,$00,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B,$06,$3B
    .byte $06,$3B,$06,$3B,$06,$10,$00,$0F,$00,$03,$00,$32,$00,$10,$00,$0F
    .byte $00,$28,$00,$17,$00,$10,$00,$0F,$00,$27,$00,$38,$00,$10,$00,$0F
    .byte $00,$19,$00,$2A,$00,$00,$04,$02,$0B,$FE
TopScoreSetup:
    LDA #$04                    ; 94E7
    STA RoundScreenFlag         ; 94E9
    LDA #$08                    ; 94EC
    STA PpuCtrlCopy             ; 94EE
    STA PPUCTRL                 ; 94F1
    LDA #$00                    ; 94F4
    STA ScrollXPos              ; 94F6
    STA ScrollYPos              ; 94F8
    STA SceneValue58            ; 94FA
    STA SceneValue5A            ; 94FC
    STA ScrollYScreen           ; 94FE
    LDA #$00                    ; 9501
    STA PPUSCROLL               ; 9503
    STA PPUSCROLL               ; 9506
    LDA SelectChoice            ; 9509
    CMP #$01                    ; 950C
    BEQ B041_9513               ; 950E
    JSR UpdateTopScores         ; 9510
B041_9513:
    JSR DrawTopScoreTable       ; 9513
    LDA #$00                    ; 9516
    STA DivDividend             ; 9518
    STA DivDividend+1           ; 951A
    LDA #$00                    ; 951C
    STA WaitTimer+1             ; 951E
    LDA #$20                    ; 9521
    STA WaitTimer               ; 9523
    LDA #$00                    ; 9526
    STA PadPressed12            ; 9528
    STA PadHeld12               ; 952A
    RTS                         ; 952C
TopScoreRun:
    JSR WaitVBlankStart         ; 952D
    LDA PpuCtrlCopy             ; 9530
    STA PPUCTRL                 ; 9533
    LDA #$1E                    ; 9536
    STA PPUMASK                 ; 9538
    LDA ScrollXPos              ; 953B
    STA PPUSCROLL               ; 953D
    LDA ScrollYScreen           ; 9540
    STA PPUSCROLL               ; 9543
    LDA #$02                    ; 9546
    STA OAMDMA                  ; 9548
    JSR CountDownWaitTimer      ; 954B
    LDA WaitTimerDone           ; 954E
    CMP #$00                    ; 9551
    BEQ B041_9558               ; 9553
    JSR ReadPads                ; 9555
B041_9558:
    LDA PadPressed12            ; 9558
    AND #$40                    ; 955A
    BEQ B041_9561               ; 955C
    JMP RestartAtSelectMenu     ; 955E
B041_9561:
    LDA PadPressed12            ; 9561
    LDA PadHeld12               ; 9563
    AND #$80                    ; 9565
    BEQ B041_956C               ; 9567
    JMP RestartAtSelectMenu     ; 9569
B041_956C:
    LDA PadHeld12               ; 956C
    AND #$10                    ; 956E
    BEQ B041_9575               ; 9570
    JMP RestartAtSelectMenu     ; 9572
B041_9575:
    LDA #$00                    ; 9575
    STA SpriteCount             ; 9577
    STA ClearedAtFrameStart     ; 9579
    JSR RotateOamOffset         ; 957C
    JSR DrawRankMarks           ; 957F
    JSR HideUnusedSprites       ; 9582
    LDA DivDividend+1           ; 9585
    CMP #$01                    ; 9587
    BCC B041_959A               ; 9589
    LDA #$00                    ; 958B
    STA DivDividend             ; 958D
    STA DivDividend+1           ; 958F
    LDX #$FF                    ; 9591
    TXS                         ; 9593
    JSR ClearPaletteToBlack     ; 9594
    JMP RunTitleAndSelect       ; 9597
B041_959A:
    LDA DivDividend             ; 959A
    CLC                         ; 959C
    ADC #$01                    ; 959D
    STA DivDividend             ; 959F
    LDA DivDividend+1           ; 95A1
    ADC #$00                    ; 95A3
    STA DivDividend+1           ; 95A5
    JMP TopScoreRun             ; 95A7
RestartAtSelectMenu:
; resets the stack, ClearPaletteToBlack, jumps to RunSelectThenMain
    LDX #$FF                    ; 95AA
    TXS                         ; 95AC
    JSR ClearPaletteToBlack     ; 95AD
    JMP RunSelectThenMain       ; 95B0
    .incbin "baserom.bin", $0835B3, $0A4D   ; never accessed in recorded play
