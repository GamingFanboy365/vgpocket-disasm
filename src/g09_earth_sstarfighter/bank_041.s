; Earth'sstarfighter -- bank $041, file $082000-$083FFF, CPU $8000-$9FFF
; code 944 bytes, CPU data 4612, graphics 0, untouched 2686
.segment "BANK_041"

    .incbin "baserom.bin", $082000, $0899   ; 100% read by CPU
TitleSetup:
    LDA #$04                    ; 8899
    STA $0500                   ; 889B
    LDA #$20                    ; 889E
    STA $0510                   ; 88A0
    STA PPUCTRL                 ; 88A3
    LDA #$00                    ; 88A6
    STA $50                     ; 88A8
    STA $52                     ; 88AA
    STA $58                     ; 88AC
    STA $5A                     ; 88AE
    STA $0512                   ; 88B0
    LDA #$00                    ; 88B3
    STA PPUSCROLL               ; 88B5
    STA PPUSCROLL               ; 88B8
    LDA #$00                    ; 88BB
    STA $063C                   ; 88BD
    LDA #$80                    ; 88C0
    STA $063B                   ; 88C2
    LDA #$00                    ; 88C5
    STA $23                     ; 88C7
    STA $21                     ; 88C9
    LDA #$00                    ; 88CB
    STA $45                     ; 88CD
    JSR HideUnusedSprites       ; 88CF
    LDA #$02                    ; 88D2
    STA OAMDMA                  ; 88D4
    RTS                         ; 88D7
TitleRun:
    LDA #$00                    ; 88D8
    STA $0ECD                   ; 88DA
B041_88DD:
    JSR WaitVBlankStart         ; 88DD
    LDA $0510                   ; 88E0
    STA PPUCTRL                 ; 88E3
    LDA #$1E                    ; 88E6
    STA PPUMASK                 ; 88E8
    LDA $50                     ; 88EB
    STA PPUSCROLL               ; 88ED
    LDA $0512                   ; 88F0
    STA PPUSCROLL               ; 88F3
    JSR UpdateSound             ; 88F6
    JSR CountDownWaitTimer      ; 88F9
    LDA $063D                   ; 88FC
    CMP #$00                    ; 88FF
    BEQ B041_8906               ; 8901
    JSR ReadPads                ; 8903
B041_8906:
    LDA $23                     ; 8906
    AND #$40                    ; 8908
    BEQ B041_890F               ; 890A
    JMP StopSceneSound          ; 890C
B041_890F:
    LDA $23                     ; 890F
    LDA $21                     ; 8911
    AND #$80                    ; 8913
    BEQ B041_891A               ; 8915
    JMP StopSceneSound          ; 8917
B041_891A:
    LDA $21                     ; 891A
    AND #$10                    ; 891C
    BEQ B041_8923               ; 891E
    JMP StopSceneSound          ; 8920
B041_8923:
    LDA $61                     ; 8923
    CMP #$08                    ; 8925
    BCC B041_8938               ; 8927
    LDA #$00                    ; 8929
    STA $60                     ; 892B
    STA $61                     ; 892D
    LDA #$FE                    ; 892F
    STA $0ECD                   ; 8931
    JSR UpdateSound             ; 8934
    RTS                         ; 8937
B041_8938:
    LDA $60                     ; 8938
    CLC                         ; 893A
    ADC #$01                    ; 893B
    STA $60                     ; 893D
    LDA $61                     ; 893F
    ADC #$00                    ; 8941
    STA $61                     ; 8943
    LDA #$00                    ; 8945
    STA $45                     ; 8947
    STA $01C0                   ; 8949
    JSR RotateOamOffset         ; 894C
    JSR HideUnusedSprites       ; 894F
    JMP B041_88DD               ; 8952
StopSceneSound:
; $60/$61 = 0, sound request $FE (stop), UpdateSound
    LDA #$00                    ; 8955
    STA $60                     ; 8957
    STA $61                     ; 8959
    LDA #$FE                    ; 895B
    STA $0ECD                   ; 895D
    JSR UpdateSound             ; 8960
    RTS                         ; 8963
    .incbin "baserom.bin", $082964, $04AD   ; 99% read by CPU
SelectSetup:
    LDA #$04                    ; 8E11
    STA $0500                   ; 8E13
    LDA #$08                    ; 8E16
    STA $0510                   ; 8E18
    STA PPUCTRL                 ; 8E1B
    LDA #$00                    ; 8E1E
    STA $50                     ; 8E20
    STA $52                     ; 8E22
    STA $58                     ; 8E24
    STA $5A                     ; 8E26
    STA $0512                   ; 8E28
    LDA #$00                    ; 8E2B
    STA PPUSCROLL               ; 8E2D
    STA PPUSCROLL               ; 8E30
    LDA #$00                    ; 8E33
    STA $062A                   ; 8E35
    LDA #$00                    ; 8E38
    STA $063C                   ; 8E3A
    LDA #$20                    ; 8E3D
    STA $063B                   ; 8E3F
    LDA #$00                    ; 8E42
    STA $23                     ; 8E44
    STA $21                     ; 8E46
    RTS                         ; 8E48
SelectRun:
    JSR WaitVBlankStart         ; 8E49
    LDA $0510                   ; 8E4C
    STA PPUCTRL                 ; 8E4F
    LDA #$1E                    ; 8E52
    STA PPUMASK                 ; 8E54
    LDA $50                     ; 8E57
    STA PPUSCROLL               ; 8E59
    LDA $0512                   ; 8E5C
    STA PPUSCROLL               ; 8E5F
    LDA #$02                    ; 8E62
    STA OAMDMA                  ; 8E64
    JSR UpdateSound             ; 8E67
    JSR CountDownWaitTimer      ; 8E6A
    LDA $063D                   ; 8E6D
    CMP #$00                    ; 8E70
    BEQ B041_8E77               ; 8E72
    JSR ReadPads                ; 8E74
B041_8E77:
    LDA $23                     ; 8E77
    AND #$20                    ; 8E79
    BEQ B041_8E80               ; 8E7B
    JSR SelectCursorNext        ; 8E7D
B041_8E80:
    LDA $23                     ; 8E80
    AND #$08                    ; 8E82
    BEQ B041_8E89               ; 8E84
    JSR SelectCursorUp          ; 8E86
B041_8E89:
    LDA $23                     ; 8E89
    AND #$04                    ; 8E8B
    BEQ B041_8E92               ; 8E8D
    JSR SelectCursorDown        ; 8E8F
B041_8E92:
    LDA $23                     ; 8E92
    AND #$40                    ; 8E94
    BEQ B041_8E9B               ; 8E96
    JMP B041_8F6E               ; 8E98
B041_8E9B:
    LDA $23                     ; 8E9B
    LDA $21                     ; 8E9D
    AND #$80                    ; 8E9F
    BEQ B041_8EA6               ; 8EA1
    JMP SelectChoose            ; 8EA3
B041_8EA6:
    LDA $21                     ; 8EA6
    AND #$10                    ; 8EA8
    BEQ B041_8EAF               ; 8EAA
    JMP B041_8F71               ; 8EAC
B041_8EAF:
    LDA #$00                    ; 8EAF
    STA $45                     ; 8EB1
    STA $01C0                   ; 8EB3
    JSR RotateOamOffset         ; 8EB6
    JSR DrawSelectCursor        ; 8EB9
    JSR HideUnusedSprites       ; 8EBC
    LDA $61                     ; 8EBF
    CMP #$08                    ; 8EC1
    BCC B041_8EDD               ; 8EC3
    JSR StartDemo               ; 8EC5
    LDX #$FF                    ; 8EC8
    TXS                         ; 8ECA
    LDA #$88                    ; 8ECB
    STA $0510                   ; 8ECD
    STA PPUCTRL                 ; 8ED0
    LDA #$00                    ; 8ED3
    STA $33                     ; 8ED5
    JSR ClearPaletteToBlack     ; 8ED7
    JMP Main                    ; 8EDA
B041_8EDD:
    LDA $60                     ; 8EDD
    CLC                         ; 8EDF
    ADC #$01                    ; 8EE0
    STA $60                     ; 8EE2
    LDA $61                     ; 8EE4
    ADC #$00                    ; 8EE6
    STA $61                     ; 8EE8
    JMP SelectRun               ; 8EEA
DrawSelectCursor:
; through the table at $8F00 by cursor $062A: metasprite 0 at X $52 and the row's Y ($73, $83, ...)
    LDA $062A                   ; 8EED
    ASL A                       ; 8EF0
    TAY                         ; 8EF1
    LDA B041_8F00,Y             ; 8EF2
    STA $06                     ; 8EF5
    LDA B041_8F00+1,Y           ; 8EF7
    STA $07                     ; 8EFA
    JSR JumpIndirect06          ; 8EFC
    RTS                         ; 8EFF
B041_8F00:
    .addr B041_8F08             ; 8F00
    .addr B041_8F18             ; 8F02
    .addr B041_8F28             ; 8F04
    .addr B041_8F38             ; 8F06
B041_8F08:
    LDA #$52                    ; 8F08
    STA $46                     ; 8F0A
    LDA #$73                    ; 8F0C
    STA $48                     ; 8F0E
    LDA #$00                    ; 8F10
    STA $40                     ; 8F12
    JSR DrawMetasprite          ; 8F14
    RTS                         ; 8F17
B041_8F18:
    LDA #$52                    ; 8F18
    STA $46                     ; 8F1A
    LDA #$83                    ; 8F1C
    STA $48                     ; 8F1E
    LDA #$00                    ; 8F20
    STA $40                     ; 8F22
    JSR DrawMetasprite          ; 8F24
    RTS                         ; 8F27
B041_8F28:
    LDA #$52                    ; 8F28
    STA $46                     ; 8F2A
    LDA #$93                    ; 8F2C
    STA $48                     ; 8F2E
    LDA #$00                    ; 8F30
    STA $40                     ; 8F32
    JSR DrawMetasprite          ; 8F34
    RTS                         ; 8F37
B041_8F38:
    LDA #$52                    ; 8F38
    STA $46                     ; 8F3A
    LDA #$A3                    ; 8F3C
    STA $48                     ; 8F3E
    LDA #$00                    ; 8F40
    STA $40                     ; 8F42
    JSR DrawMetasprite          ; 8F44
    RTS                         ; 8F47
B041_8F48:
    RTS                         ; 8F48
SelectCursorUp:
    LDA $062A                   ; 8F49
    BEQ B041_8F48               ; 8F4C
    SEC                         ; 8F4E
    SBC #$01                    ; 8F4F
    STA $062A                   ; 8F51
    LDA #$14                    ; 8F54
    STA $0ECD                   ; 8F56
    RTS                         ; 8F59
B041_8F5A:
    RTS                         ; 8F5A
SelectCursorDown:
    LDA $062A                   ; 8F5B
    CMP #$03                    ; 8F5E
    BEQ B041_8F5A               ; 8F60
    CLC                         ; 8F62
    ADC #$01                    ; 8F63
    STA $062A                   ; 8F65
    LDA #$14                    ; 8F68
    STA $0ECD                   ; 8F6A
    RTS                         ; 8F6D
B041_8F6E:
    JMP SelectChoose            ; 8F6E
B041_8F71:
    JMP SelectChoose            ; 8F71
SelectChoose:
    LDA #$00                    ; 8F74
    STA $45                     ; 8F76
    JSR HideUnusedSprites       ; 8F78
    LDA $062A                   ; 8F7B
    ASL A                       ; 8F7E
    TAY                         ; 8F7F
    LDA SelectActions,Y         ; 8F80
    STA $06                     ; 8F83
    LDA SelectActions+1,Y       ; 8F85
    STA $07                     ; 8F88
    JSR JumpIndirect06          ; 8F8A
    RTS                         ; 8F8D
SelectActions:
    .addr SelectOnePlayer       ; 8F8E
    .addr SelectTwoPlayers      ; 8F90
    .addr SelectTopScore        ; 8F92
    .addr SelectExit            ; 8F94
SelectOnePlayer:
    LDA #$01                    ; 8F96
    STA $0400                   ; 8F98
    JSR InitPlayers             ; 8F9B
    LDA #$00                    ; 8F9E
    STA $0423                   ; 8FA0
    STA $0636                   ; 8FA3
    RTS                         ; 8FA6
SelectTwoPlayers:
    LDA #$02                    ; 8FA7
    STA $0400                   ; 8FA9
    JSR InitPlayers             ; 8FAC
    LDA #$00                    ; 8FAF
    STA $0423                   ; 8FB1
    STA $0636                   ; 8FB4
    RTS                         ; 8FB7
SelectTopScore:
    LDA #$00                    ; 8FB8
    STA $041A                   ; 8FBA
    STA $041B                   ; 8FBD
    LDA #$01                    ; 8FC0
    STA $0423                   ; 8FC2
    LDA #$03                    ; 8FC5
    STA $30                     ; 8FC7
    JSR ClearPaletteToBlack     ; 8FC9
    JMP RunScene                ; 8FCC
SelectExit:
    LDA #$00                    ; 8FCF
    STA $0423                   ; 8FD1
    JMP ReturnToMenu            ; 8FD4
InitPlayers:
    LDA #$01                    ; 8FD7
    STA $0401                   ; 8FD9
    LDA #$05                    ; 8FDC
    STA $0402                   ; 8FDE
    STA $0403                   ; 8FE1
    LDA #$00                    ; 8FE4
    STA $0404                   ; 8FE6
    STA $0405                   ; 8FE9
    STA $0406                   ; 8FEC
    STA $0407                   ; 8FEF
    LDA #$00                    ; 8FF2
    STA $0655                   ; 8FF4
    LDA #$03                    ; 8FF7
    STA $0656                   ; 8FF9
    LDA #$00                    ; 8FFC
    STA $0661                   ; 8FFE
    LDA #$00                    ; 9001
    STA $0601                   ; 9003
    STA $80                     ; 9006
    RTS                         ; 9008
StartDemo:
; after the SELECT menu idles ($61 reaches 8): one player, InitPlayers, lives $0402 = 2, $0423 = 0, demo flag $0636 = 1; the caller then restarts Main
    LDA #$01                    ; 9009
    STA $0400                   ; 900B
    JSR InitPlayers             ; 900E
    LDA #$02                    ; 9011
    STA $0402                   ; 9013
    LDA #$00                    ; 9016
    STA $0423                   ; 9018
    LDA #$01                    ; 901B
    STA $0636                   ; 901D
    RTS                         ; 9020
SelectCursorNext:
; Select pressed on the SELECT menu: sound $14, cursor $062A + 1, wrapping from 3 to 0
    LDA #$14                    ; 9021
    STA $0ECD                   ; 9023
    LDA $062A                   ; 9026
    CMP #$03                    ; 9029
    BEQ B041_9034               ; 902B
    CLC                         ; 902D
    ADC #$01                    ; 902E
    STA $062A                   ; 9030
    RTS                         ; 9033
B041_9034:
    LDA #$00                    ; 9034
    STA $062A                   ; 9036
    RTS                         ; 9039
    .incbin "baserom.bin", $08303A, $04AD   ; 99% read by CPU
TopScoreSetup:
    LDA #$04                    ; 94E7
    STA $0500                   ; 94E9
    LDA #$08                    ; 94EC
    STA $0510                   ; 94EE
    STA PPUCTRL                 ; 94F1
    LDA #$00                    ; 94F4
    STA $50                     ; 94F6
    STA $52                     ; 94F8
    STA $58                     ; 94FA
    STA $5A                     ; 94FC
    STA $0512                   ; 94FE
    LDA #$00                    ; 9501
    STA PPUSCROLL               ; 9503
    STA PPUSCROLL               ; 9506
    LDA $0423                   ; 9509
    CMP #$01                    ; 950C
    BEQ B041_9513               ; 950E
    JSR UpdateTopScores         ; 9510
B041_9513:
    JSR DrawTopScoreTable       ; 9513
    LDA #$00                    ; 9516
    STA $60                     ; 9518
    STA $61                     ; 951A
    LDA #$00                    ; 951C
    STA $063C                   ; 951E
    LDA #$20                    ; 9521
    STA $063B                   ; 9523
    LDA #$00                    ; 9526
    STA $23                     ; 9528
    STA $21                     ; 952A
    RTS                         ; 952C
TopScoreRun:
    JSR WaitVBlankStart         ; 952D
    LDA $0510                   ; 9530
    STA PPUCTRL                 ; 9533
    LDA #$1E                    ; 9536
    STA PPUMASK                 ; 9538
    LDA $50                     ; 953B
    STA PPUSCROLL               ; 953D
    LDA $0512                   ; 9540
    STA PPUSCROLL               ; 9543
    LDA #$02                    ; 9546
    STA OAMDMA                  ; 9548
    JSR CountDownWaitTimer      ; 954B
    LDA $063D                   ; 954E
    CMP #$00                    ; 9551
    BEQ B041_9558               ; 9553
    JSR ReadPads                ; 9555
B041_9558:
    LDA $23                     ; 9558
    AND #$40                    ; 955A
    BEQ B041_9561               ; 955C
    JMP RestartAtSelectMenu     ; 955E
B041_9561:
    LDA $23                     ; 9561
    LDA $21                     ; 9563
    AND #$80                    ; 9565
    BEQ B041_956C               ; 9567
    JMP RestartAtSelectMenu     ; 9569
B041_956C:
    LDA $21                     ; 956C
    AND #$10                    ; 956E
    BEQ B041_9575               ; 9570
    JMP RestartAtSelectMenu     ; 9572
B041_9575:
    LDA #$00                    ; 9575
    STA $45                     ; 9577
    STA $01C0                   ; 9579
    JSR RotateOamOffset         ; 957C
    JSR DrawRankMarks           ; 957F
    JSR HideUnusedSprites       ; 9582
    LDA $61                     ; 9585
    CMP #$01                    ; 9587
    BCC B041_959A               ; 9589
    LDA #$00                    ; 958B
    STA $60                     ; 958D
    STA $61                     ; 958F
    LDX #$FF                    ; 9591
    TXS                         ; 9593
    JSR ClearPaletteToBlack     ; 9594
    JMP RunTitleAndSelect       ; 9597
B041_959A:
    LDA $60                     ; 959A
    CLC                         ; 959C
    ADC #$01                    ; 959D
    STA $60                     ; 959F
    LDA $61                     ; 95A1
    ADC #$00                    ; 95A3
    STA $61                     ; 95A5
    JMP TopScoreRun             ; 95A7
RestartAtSelectMenu:
; resets the stack, ClearPaletteToBlack, jumps to RunSelectThenMain
    LDX #$FF                    ; 95AA
    TXS                         ; 95AC
    JSR ClearPaletteToBlack     ; 95AD
    JMP RunSelectThenMain       ; 95B0
    .incbin "baserom.bin", $0835B3, $0A4D   ; never accessed in recorded play
