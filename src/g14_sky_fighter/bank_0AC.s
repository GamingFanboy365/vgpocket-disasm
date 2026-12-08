; Sky Fighter -- bank $0AC, file $158000-$159FFF, CPU $8000-$9FFF
; code 3125 bytes, CPU data 757, graphics 0, untouched 5547
.segment "BANK_0AC"

    .incbin "baserom.bin", $158000, $0E89   ; 17% read by CPU
StopAllChannels:
; clears the sound number of the six channels ($0507-$050C) and $056A, then falls into SilenceApu
    LDA #$00                    ; 8E89
    STX $F2                     ; 8E8B
    TAX                         ; 8E8D
B0AC_8E8E:
    STA $0507,X                 ; 8E8E
    INX                         ; 8E91
    CPX #$06                    ; 8E92
    BCC B0AC_8E8E               ; 8E94
    STA $056A                   ; 8E96
    LDX $F2                     ; 8E99
SilenceApu:
; $4015 = $0B then $0F, triangle linear 0, square 1/2 and noise volume $30, both sweeps $7F
    LDA #$0B                    ; 8E9B
    STA SND_CHN                 ; 8E9D
    LDA #$00                    ; 8EA0
    STA TRI_LINEAR              ; 8EA2
    LDA #$0F                    ; 8EA5
    STA SND_CHN                 ; 8EA7
    LDA #$30                    ; 8EAA
    STA SQ1_VOL                 ; 8EAC
    JSR DelayAfterApuWrite      ; 8EAF
    STA SQ2_VOL                 ; 8EB2
    JSR DelayAfterApuWrite      ; 8EB5
    STA NOISE_VOL               ; 8EB8
    JSR DelayAfterApuWrite      ; 8EBB
    LDA #$7F                    ; 8EBE
    JSR DelayAfterApuWrite      ; 8EC0
    STA SQ1_SWEEP               ; 8EC3
    JSR DelayAfterApuWrite      ; 8EC6
    STA SQ2_SWEEP               ; 8EC9
    RTS                         ; 8ECC
StartSound:
; A = sound number ($055E); numbers $28 and up stop all channels first; header from the table at $9F54 sets each listed channel's data pointer $0525/$052B if its priority allows
    STA $055E                   ; 8ECD
    CMP #$37                    ; 8ED0
    BCC B0AC_8ED7               ; 8ED2
    JMP B0AC_93EF               ; 8ED4
B0AC_8ED7:
    CMP #$28                    ; 8ED7
    BCC B0AC_8EDE               ; 8ED9
    JSR StopAllChannels         ; 8EDB
B0AC_8EDE:
    JMP B0AC_8EE1               ; 8EDE
B0AC_8EE1:
    STX $F4                     ; 8EE1
    STY $F5                     ; 8EE3
    LDA $055E                   ; 8EE5
    ASL A                       ; 8EE8
    TAY                         ; 8EE9
    LDA B0AC_9F54,Y             ; 8EEA
    STA $F8                     ; 8EED
    INY                         ; 8EEF
    LDA B0AC_9F54,Y             ; 8EF0
    STA $F9                     ; 8EF3
    LDY #$00                    ; 8EF5
    LDA ($F8),Y                 ; 8EF7
    STA $FA                     ; 8EF9
B0AC_8EFB:
    INY                         ; 8EFB
    LDA ($F8),Y                 ; 8EFC
    TAX                         ; 8EFE
    LDA $055E                   ; 8EFF
    CMP $0507,X                 ; 8F02
    BCS B0AC_8F0C               ; 8F05
    INY                         ; 8F07
    INY                         ; 8F08
    JMP B0AC_8F72               ; 8F09
B0AC_8F0C:
    INY                         ; 8F0C
    LDA ($F8),Y                 ; 8F0D
    STA $0525,X                 ; 8F0F
    STA $F6                     ; 8F12
    INY                         ; 8F14
    LDA ($F8),Y                 ; 8F15
    STA $052B,X                 ; 8F17
    STA $F7                     ; 8F1A
    LDA #$00                    ; 8F1C
    STA $0519,X                 ; 8F1E
    LDA #$01                    ; 8F21
    STA $0501,X                 ; 8F23
    CPX #$03                    ; 8F26
    BEQ B0AC_8F56               ; 8F28
    LDA #$F8                    ; 8F2A
    STA $0555,X                 ; 8F2C
    CPX #$05                    ; 8F2F
    BEQ B0AC_8F56               ; 8F31
    LDA #$00                    ; 8F33
    STA $0572,X                 ; 8F35
    STA $056D,X                 ; 8F38
    STA $0586,X                 ; 8F3B
    CPX #$04                    ; 8F3E
    BEQ B0AC_8F56               ; 8F40
    STA $058E,X                 ; 8F42
    CPX #$02                    ; 8F45
    BEQ B0AC_8F56               ; 8F47
    STA $05B9,X                 ; 8F49
    LDA #$01                    ; 8F4C
    STA $05AD,X                 ; 8F4E
    LDA #$80                    ; 8F51
    STA $05BB,X                 ; 8F53
B0AC_8F56:
    STY $F2                     ; 8F56
    LDY #$00                    ; 8F58
    LDA ($F6),Y                 ; 8F5A
    INY                         ; 8F5C
    CMP #$10                    ; 8F5D
    BCC B0AC_8F66               ; 8F5F
    CPX #$04                    ; 8F61
    BEQ B0AC_8F66               ; 8F63
    DEY                         ; 8F65
B0AC_8F66:
    TYA                         ; 8F66
    STA $0513,X                 ; 8F67
    LDY $F2                     ; 8F6A
    LDA $055E                   ; 8F6C
    STA $0507,X                 ; 8F6F
B0AC_8F72:
    DEC $FA                     ; 8F72
    BMI B0AC_8F79               ; 8F74
    JMP B0AC_8EFB               ; 8F76
B0AC_8F79:
    LDX $F4                     ; 8F79
    LDY $F5                     ; 8F7B
    RTS                         ; 8F7D
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$9B,$8E,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$A4,$8F,$60
B0AC_8F9A:
    LDA #$30                    ; 8F9A
    STA SQ1_VOL,X               ; 8F9C
    JSR DelayAfterApuWrite      ; 8F9F
    BNE B0AC_8FB6               ; 8FA2
RewriteSquareRegisters:
; writes a square's volume (WriteChannelVolume) and period ($05A9, $0555) again, or volume $30 if the channel is muted ($0513 & $41 or $0569)
    LDA $0513,X                 ; 8FA4
    AND #$41                    ; 8FA7
    ORA $0569                   ; 8FA9
    BNE B0AC_8F9A               ; 8FAC
    LDA $055B,X                 ; 8FAE
    JSR WriteChannelVolume      ; 8FB1
    LDX #$00                    ; 8FB4
B0AC_8FB6:
    LDA $05A9,X                 ; 8FB6
    STA SQ1_LO,Y                ; 8FB9
    JSR DelayAfterApuWrite      ; 8FBC
    LDA $0555,X                 ; 8FBF
    ORA #$08                    ; 8FC2
    STA SQ1_HI,Y                ; 8FC4
    JMP DelayAfterApuWrite      ; 8FC7
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$7E
    .byte $8F
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for every channel whose sound number $0507,X is not zero; Y = its APU register offset
    LDX #$00                    ; 8FEB
    LDY #$00                    ; 8FED
B0AC_8FEF:
    STX $0558                   ; 8FEF
    STY $055D                   ; 8FF2
    LDA $0507,X                 ; 8FF5
    BEQ B0AC_8FFD               ; 8FF8
    JSR UpdateSoundChannel      ; 8FFA
B0AC_8FFD:
    INX                         ; 8FFD
    CPX #$06                    ; 8FFE
    BEQ B0AC_9009               ; 9000
    LDA B0AC_9C4F,X             ; 9002
    TAY                         ; 9005
    JMP B0AC_8FEF               ; 9006
B0AC_9009:
    RTS                         ; 9009
UpdateSoundChannel:
; counts down the note length $0501,X; when it runs out reads the next commands from the channel pointer $0525/$052B, else steps the envelope
    JSR B0AC_9B94               ; 900A
    LDA $0569                   ; 900D
    BEQ B0AC_9019               ; 9010
    LDA $0507,X                 ; 9012
    CMP #$27                    ; 9015
    BNE B0AC_9009               ; 9017
B0AC_9019:
    DEC $0501,X                 ; 9019
    BNE B0AC_9030               ; 901C
    LDY #$00                    ; 901E
    LDA $0525,X                 ; 9020
    STA $F0                     ; 9023
    LDA $052B,X                 ; 9025
    STA $F1                     ; 9028
    LDA $0513,X                 ; 902A
    JMP ReadChannelCommands     ; 902D
B0AC_9030:
    CPX #$02                    ; 9030
    BEQ B0AC_90A5               ; 9032
    BCS B0AC_9009               ; 9034
    LDA $0513,X                 ; 9036
    AND #$41                    ; 9039
    BNE B0AC_9009               ; 903B
    LDA $05BB,X                 ; 903D
    BMI B0AC_9066               ; 9040
    LDA $050D,X                 ; 9042
    .byte $85,$F2,$BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01
    .byte $05,$38,$E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06,$C9,$06,$F0
    .byte $0F
B0AC_9066:
    LDA $0572,X                 ; 9066
    AND #$10                    ; 9069
    BEQ B0AC_9075               ; 906B
    DEC $05AD,X                 ; 906D
    BNE B0AC_9075               ; 9070
    INC $05AD,X                 ; 9072
B0AC_9075:
    DEC $0599,X                 ; 9075
    BNE B0AC_9094               ; 9078
    INC $0599,X                 ; 907A
    JSR CheckNoteRelease        ; 907D
    LDA $0513,X                 ; 9080
    AND #$06                    ; 9083
    TAY                         ; 9085
    LDA B0AC_9C55,Y             ; 9086
    STA $F2                     ; 9089
    INY                         ; 908B
    LDA B0AC_9C55,Y             ; 908C
    STA $F3                     ; 908F
    JMP ($00F2)                 ; 9091
B0AC_9094:
    RTS                         ; 9094
    .byte $BD,$91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$BA,$96,$4C,$5D,$90
B0AC_90A5:
    INC $0564                   ; 90A5
    LDA $0564                   ; 90A8
    AND #$40                    ; 90AB
    BNE B0AC_90D0               ; 90AD
    LDA $0564                   ; 90AF
    AND #$0F                    ; 90B2
    BNE B0AC_90D0               ; 90B4
    LDA $0561,X                 ; 90B6
    BEQ B0AC_90D0               ; 90B9
    CMP #$80                    ; 90BB
    BCS B0AC_90D0               ; 90BD
    LDA $0589                   ; 90BF
    SEC                         ; 90C2
    SBC #$40                    ; 90C3
    BCC B0AC_90D0               ; 90C5
    STA $0589                   ; 90C7
    STA TRI_LINEAR              ; 90CA
    JSR DelayAfterApuWrite      ; 90CD
B0AC_90D0:
    RTS                         ; 90D0
StepVolumeEnvelope:
; envelope $0597,X (table at $9CCD), position $059B,X: high nibble = duration $0599, low nibble - fade $05BF = volume; $FB-$FF loop/end codes
    LDA $0597,X                 ; 90D1
    ASL A                       ; 90D4
    TAY                         ; 90D5
    LDA B0AC_9CCD,Y             ; 90D6
    STA $F2                     ; 90D9
    INY                         ; 90DB
    LDA B0AC_9CCD,Y             ; 90DC
    STA $F3                     ; 90DF
B0AC_90E1:
    LDA $059B,X                 ; 90E1
    TAY                         ; 90E4
    LDA ($F2),Y                 ; 90E5
    CMP #$FB                    ; 90E7
    BCS B0AC_9146               ; 90E9
    CMP #$10                    ; 90EB
    BCC B0AC_90F6               ; 90ED
    LSR A                       ; 90EF
    LSR A                       ; 90F0
    LSR A                       ; 90F1
    LSR A                       ; 90F2
    STA $0599,X                 ; 90F3
B0AC_90F6:
    INC $059B,X                 ; 90F6
    LDA ($F2),Y                 ; 90F9
    AND #$0F                    ; 90FB
    BEQ SetChannelVolume        ; 90FD
    SEC                         ; 90FF
    SBC $05BF,X                 ; 9100
    BCC B0AC_9109               ; 9103
    BEQ B0AC_9109               ; 9105
    BNE SetChannelVolume        ; 9107
B0AC_9109:
    LDA #$01                    ; 9109
SetChannelVolume:
; A -> $055B,X, then WriteChannelVolume
    STA $055B,X                 ; 910B
WriteChannelVolume:
; volume minus attenuation $056D,X (at least 1), OR duty $0567,X, to the channel's APU volume register
    ORA $055B,X                 ; 910E
    BEQ B0AC_911B               ; 9111
    SEC                         ; 9113
    SBC $056D,X                 ; 9114
    BCC B0AC_9138               ; 9117
    BEQ B0AC_9138               ; 9119
B0AC_911B:
    STA $F2                     ; 911B
    LDA $0572,X                 ; 911D
    AND #$20                    ; 9120
    BNE B0AC_913C               ; 9122
    LDA $F2                     ; 9124
    ORA $0567,X                 ; 9126
B0AC_9129:
    JSR GetApuRegOffset         ; 9129
    BCS B0AC_9134               ; 912C
    STA SQ1_VOL,X               ; 912E
    JSR DelayAfterApuWrite      ; 9131
B0AC_9134:
    LDX $0558                   ; 9134
    RTS                         ; 9137
B0AC_9138:
    LDA #$01                    ; 9138
    BNE B0AC_911B               ; 913A
B0AC_913C:
    LDA $05B9,X                 ; 913C
    AND #$F0                    ; 913F
    ORA $F2                     ; 9141
    JMP B0AC_9129               ; 9143
B0AC_9146:
    CMP #$FE                    ; 9146
    BEQ B0AC_9158               ; 9148
    BCS B0AC_91CB               ; 914A
    INC $059B,X                 ; 914C
    LDA $059B,X                 ; 914F
    STA $059F,X                 ; 9152
    JMP B0AC_90E1               ; 9155
B0AC_9158:
    INY                         ; 9158
    INC $059D,X                 ; 9159
    LDA ($F2),Y                 ; 915C
    CMP $059D,X                 ; 915E
    BNE B0AC_9174               ; 9161
    LDA #$00                    ; 9163
    STA $059D,X                 ; 9165
    STA $059F,X                 ; 9168
    INC $059B,X                 ; 916B
    INC $059B,X                 ; 916E
    JMP B0AC_90E1               ; 9171
B0AC_9174:
    LDA $059F,X                 ; 9174
    STA $059B,X                 ; 9177
    JMP B0AC_90E1               ; 917A
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$0B,$91
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 9191
    AND #$02                    ; 9194
    BNE B0AC_91E2               ; 9196
CheckNoteRelease:
; once the note length left $0501,X drops below the release point $05A1,X sets bits 1-2 of the channel flags $0513,X
    LDA $0513,X                 ; 9198
    AND #$06                    ; 919B
    CMP #$06                    ; 919D
    BEQ B0AC_91D5               ; 919F
    LDA $0501,X                 ; 91A1
    CMP $05A1,X                 ; 91A4
    BCS B0AC_91D5               ; 91A7
    LDA $0513,X                 ; 91A9
    ORA #$06                    ; 91AC
    STA $0513,X                 ; 91AE
    LDA $05B9,X                 ; 91B1
    AND #$0C                    ; 91B4
    BNE B0AC_91D6               ; 91B6
    JMP B0AC_91BB               ; 91B8
B0AC_91BB:
    LDA $05B9,X                 ; 91BB
    AND #$02                    ; 91BE
    BEQ B0AC_91CA               ; 91C0
    LDA $0572,X                 ; 91C2
    ORA #$20                    ; 91C5
    STA $0572,X                 ; 91C7
B0AC_91CA:
    RTS                         ; 91CA
B0AC_91CB:
    LDA $0513,X                 ; 91CB
    ORA #$04                    ; 91CE
    AND #$FD                    ; 91D0
    STA $0513,X                 ; 91D2
B0AC_91D5:
    RTS                         ; 91D5
B0AC_91D6:
    LSR A                       ; 91D6
    LSR A                       ; 91D7
    STA $F2                     ; 91D8
    JSR B0AC_91BB               ; 91DA
    LDA $F2                     ; 91DD
    JMP SetChannelVolume        ; 91DF
B0AC_91E2:
    LDA $05BB,X                 ; 91E2
    BMI B0AC_9211               ; 91E5
    STY $F2                     ; 91E7
    LDA $05BB,X                 ; 91E9
    AND #$0F                    ; 91EC
    STA $F4                     ; 91EE
    LDA $05BD,X                 ; 91F0
    SEC                         ; 91F3
    SBC #$01                    ; 91F4
    AND #$03                    ; 91F6
    SEC                         ; 91F8
    SBC $F4                     ; 91F9
    AND #$03                    ; 91FB
    CPX #$01                    ; 91FD
    BNE B0AC_9203               ; 91FF
    ORA #$04                    ; 9201
B0AC_9203:
    TAY                         ; 9203
    LDA $05C1,Y                 ; 9204
    STA $FC                     ; 9207
    LDA $05C9,Y                 ; 9209
    STA $FD                     ; 920C
    JSR B0AC_968D               ; 920E
B0AC_9211:
    LDA $05B9,X                 ; 9211
    AND #$0C                    ; 9214
    BNE B0AC_91D5               ; 9216
    LDA $0597,X                 ; 9218
    BMI B0AC_9242               ; 921B
    LDA $059B,X                 ; 921D
    BMI B0AC_9242               ; 9220
    DEC $05A7,X                 ; 9222
    BEQ B0AC_922A               ; 9225
    JMP StepVolumeEnvelope      ; 9227
B0AC_922A:
    INC $05BF,X                 ; 922A
    LDA $05BF,X                 ; 922D
    CMP #$10                    ; 9230
    BCC B0AC_9239               ; 9232
    LDA #$0F                    ; 9234
    STA $05BF,X                 ; 9236
B0AC_9239:
    LDA $05A5,X                 ; 9239
    STA $05A7,X                 ; 923C
    JMP StepVolumeEnvelope      ; 923F
B0AC_9242:
    DEC $05A7,X                 ; 9242
    BNE B0AC_91D5               ; 9245
    LDA $05A5,X                 ; 9247
    STA $05A7,X                 ; 924A
    DEC $055B,X                 ; 924D
    BMI B0AC_925B               ; 9250
    LDA #$01                    ; 9252
    CMP $055B,X                 ; 9254
    BEQ B0AC_925B               ; 9257
    BCS B0AC_9261               ; 9259
B0AC_925B:
    LDA $055B,X                 ; 925B
    JMP WriteChannelVolume      ; 925E
B0AC_9261:
    INC $055B,X                 ; 9261
    RTS                         ; 9264
B0AC_9265:
    LDA $05B1,X                 ; 9265
    ASL A                       ; 9268
    TAY                         ; 9269
    LDA B0AC_9CCD,Y             ; 926A
    STA $F2                     ; 926D
    INY                         ; 926F
    LDA B0AC_9CCD,Y             ; 9270
    STA $F3                     ; 9273
    LDA $05B3,X                 ; 9275
    TAY                         ; 9278
    LDA ($F2),Y                 ; 9279
    CMP #$FB                    ; 927B
    BCS B0AC_92F1               ; 927D
    CMP #$10                    ; 927F
    BCC B0AC_928A               ; 9281
    LSR A                       ; 9283
    LSR A                       ; 9284
    LSR A                       ; 9285
    LSR A                       ; 9286
    STA $05AD,X                 ; 9287
B0AC_928A:
    INC $05B3,X                 ; 928A
    LDA ($F2),Y                 ; 928D
    AND #$0F                    ; 928F
    STA $F2                     ; 9291
    CMP #$08                    ; 9293
    BCS B0AC_929E               ; 9295
    JSR B0AC_92AC               ; 9297
    JSR B0AC_92C1               ; 929A
    RTS                         ; 929D
B0AC_929E:
    LDA #$10                    ; 929E
    SEC                         ; 92A0
    SBC $F2                     ; 92A1
    STA $F2                     ; 92A3
    JSR B0AC_92AC               ; 92A5
    JSR B0AC_92D7               ; 92A8
    RTS                         ; 92AB
B0AC_92AC:
    LDA $05AF,X                 ; 92AC
    TAX                         ; 92AF
    LDA $F2                     ; 92B0
B0AC_92B2:
    DEX                         ; 92B2
    BEQ B0AC_92BB               ; 92B3
    CLC                         ; 92B5
    ADC $F2                     ; 92B6
    JMP B0AC_92B2               ; 92B8
B0AC_92BB:
    LDX $0558                   ; 92BB
    STA $F2                     ; 92BE
    RTS                         ; 92C0
B0AC_92C1:
    CLC                         ; 92C1
    ADC $0591,X                 ; 92C2
    STA $FC                     ; 92C5
    BCC B0AC_92D1               ; 92C7
    LDA $0594,X                 ; 92C9
    STA $FD                     ; 92CC
    INC $FD                     ; 92CE
    RTS                         ; 92D0
B0AC_92D1:
    LDA $0594,X                 ; 92D1
    STA $FD                     ; 92D4
    RTS                         ; 92D6
B0AC_92D7:
    LDA $0591,X                 ; 92D7
    SEC                         ; 92DA
    SBC $F2                     ; 92DB
    BCS B0AC_92E9               ; 92DD
    STA $FC                     ; 92DF
    LDA $0594,X                 ; 92E1
    STA $FD                     ; 92E4
    DEC $FD                     ; 92E6
    RTS                         ; 92E8
B0AC_92E9:
    STA $FC                     ; 92E9
    LDA $0594,X                 ; 92EB
    STA $FD                     ; 92EE
    RTS                         ; 92F0
B0AC_92F1:
    CMP #$FE                    ; 92F1
    BEQ B0AC_9303               ; 92F3
    BCS B0AC_9328               ; 92F5
    INC $05B3,X                 ; 92F7
    LDA $05B3,X                 ; 92FA
    STA $05B5,X                 ; 92FD
    JMP B0AC_9265               ; 9300
B0AC_9303:
    INY                         ; 9303
    INC $05B7,X                 ; 9304
    LDA ($F2),Y                 ; 9307
    CMP $05B7,X                 ; 9309
    BNE B0AC_931F               ; 930C
    LDA #$00                    ; 930E
    STA $05B7,X                 ; 9310
    STA $05B5,X                 ; 9313
    INC $05B3,X                 ; 9316
    INC $05B3,X                 ; 9319
    JMP B0AC_9265               ; 931C
B0AC_931F:
    LDA $05B5,X                 ; 931F
    STA $05B3,X                 ; 9322
    JMP B0AC_9265               ; 9325
B0AC_9328:
    LDA #$FF                    ; 9328
    STA $05AD,X                 ; 932A
    RTS                         ; 932D
ReadChannelCommands:
; channel flags $0513,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($F0),Y
    LSR A                       ; 932E
    BCC ParseCommandsFormat0    ; 932F
    JMP ParseCommandsFormat1    ; 9331
ParseCommandsFormat0:
; channel data with $0513 bit 0 clear: $C0-$FF commands through the table at $9C69, other bytes are notes
    LDA $0558                   ; 9334
    CMP #$03                    ; 9337
    BEQ B0AC_9361               ; 9339
    LDA ($F0),Y                 ; 933B
    AND #$F0                    ; 933D
    CMP #$C0                    ; 933F
    BCS B0AC_9346               ; 9341
    JMP B0AC_95B4               ; 9343
B0AC_9346:
    AND #$30                    ; 9346
    LSR A                       ; 9348
    LSR A                       ; 9349
    LSR A                       ; 934A
    TAX                         ; 934B
    LDA B0AC_9C69,X             ; 934C
    STA $F2                     ; 934F
    INX                         ; 9351
    LDA B0AC_9C69,X             ; 9352
    STA $F3                     ; 9355
    LDX $0558                   ; 9357
    LDA ($F0),Y                 ; 935A
    AND #$0F                    ; 935C
    JMP ($00F2)                 ; 935E
B0AC_9361:
    LDA ($F0),Y                 ; 9361
    AND #$F0                    ; 9363
    CMP #$F0                    ; 9365
    BNE B0AC_9377               ; 9367
    LDA ($F0),Y                 ; 9369
    AND #$0F                    ; 936B
    CMP #$0B                    ; 936D
    BCS B0AC_9374               ; 936F
    JMP SetNoteLengthFromData   ; 9371
B0AC_9374:
    JMP RunFlowCommand          ; 9374
B0AC_9377:
    CMP #$E0                    ; 9377
    BEQ B0AC_93BD               ; 9379
    CMP #$D0                    ; 937B
    BEQ B0AC_9382               ; 937D
    JMP SetNoteLengthFromData   ; 937F
B0AC_9382:
    LDA ($F0),Y                 ; 9382
    AND #$0F                    ; 9384
    STA $050D,X                 ; 9386
    LDA $0513,X                 ; 9389
    AND #$7F                    ; 938C
    STA $0513,X                 ; 938E
    INY                         ; 9391
    JMP B0AC_9361               ; 9392
B0AC_9395:
    LDA ($F0),Y                 ; 9395
    LSR A                       ; 9397
    LSR A                       ; 9398
    LSR A                       ; 9399
    LSR A                       ; 939A
    CMP #$0F                    ; 939B
    BNE B0AC_93A5               ; 939D
    LDA #$0F                    ; 939F
    STA SND_CHN                 ; 93A1
    RTS                         ; 93A4
B0AC_93A5:
    CMP #$0C                    ; 93A5
    BNE B0AC_93AA               ; 93A7
    RTS                         ; 93A9
B0AC_93AA:
    TAX                         ; 93AA
    LDA $0516                   ; 93AB
    BMI B0AC_93E8               ; 93AE
    LDA B0AC_9C43,X             ; 93B0
    LDX $0558                   ; 93B3
    CMP #$37                    ; 93B6
    BCS B0AC_93EF               ; 93B8
    JMP B0AC_9B82               ; 93BA
B0AC_93BD:
    LDA $0513,X                 ; 93BD
    ORA #$80                    ; 93C0
    STA $0513,X                 ; 93C2
    LDA ($F0),Y                 ; 93C5
    AND #$0F                    ; 93C7
    CMP #$04                    ; 93C9
    BNE B0AC_93D6               ; 93CB
    LDA #$03                    ; 93CD
    STA $0584                   ; 93CF
B0AC_93D2:
    INY                         ; 93D2
    JMP B0AC_9361               ; 93D3
B0AC_93D6:
    CMP #$03                    ; 93D6
    BNE B0AC_93DF               ; 93D8
    LDA #$0F                    ; 93DA
    STA $0584                   ; 93DC
B0AC_93DF:
    BNE B0AC_93D2               ; 93DF
    LDA #$1B                    ; 93E1
    STA $0584                   ; 93E3
    BNE B0AC_93D2               ; 93E6
B0AC_93E8:
    TXA                         ; 93E8
    CLC                         ; 93E9
    ADC $0584                   ; 93EA
    BNE B0AC_93F8               ; 93ED
B0AC_93EF:
    SEC                         ; 93EF
    SBC #$35                    ; 93F0
    STA $055E                   ; 93F2
    LDA $055E                   ; 93F5
B0AC_93F8:
    ASL A                       ; 93F8
    ASL A                       ; 93F9
    TAX                         ; 93FA
    LDA #$0F                    ; 93FB
    STA SND_CHN                 ; 93FD
    LDA B0AC_9E97,X             ; 9400
    .byte $8D,$10,$40,$BD,$98,$9E,$8D,$11,$40,$BD,$99,$9E,$8D,$12,$40,$BD
    .byte $9A,$9E,$8D,$13,$40,$A9,$1F,$8D,$15,$40,$A2,$03,$60
ParseCommandsFormat1:
; channel data with $0513 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunFlowCommand), high nibble 0 sets length/duty/sweep
    LDA ($F0),Y                 ; 9420
    CMP #$E6                    ; 9422
    BCS B0AC_9429               ; 9424
    JMP B0AC_943E               ; 9426
B0AC_9429:
    CMP #$F0                    ; 9429
    BCC B0AC_943A               ; 942B
    AND #$0F                    ; 942D
    CMP #$0B                    ; 942F
    BCC B0AC_9436               ; 9431
    JMP RunFlowCommand          ; 9433
B0AC_9436:
    LDA ($F0),Y                 ; 9436
    BNE B0AC_943E               ; 9438
B0AC_943A:
    CPX #$05                    ; 943A
    BEQ B0AC_943E               ; 943C
B0AC_943E:
    AND #$F0                    ; 943E
    CMP #$00                    ; 9440
    BNE B0AC_94B7               ; 9442
    LDA ($F0),Y                 ; 9444
    AND #$0F                    ; 9446
    BNE B0AC_944D               ; 9448
    JMP B0AC_94B7               ; 944A
B0AC_944D:
    STA $050D,X                 ; 944D
    LDA $0513,X                 ; 9450
    AND #$F9                    ; 9453
    STA $0513,X                 ; 9455
    INY                         ; 9458
    LDA ($F0),Y                 ; 9459
    CPX #$02                    ; 945B
    BEQ B0AC_94A5               ; 945D
    CPX #$05                    ; 945F
    BNE B0AC_946B               ; 9461
    LDA #$30                    ; 9463
    STA $0567,X                 ; 9465
    JMP B0AC_94AF               ; 9468
B0AC_946B:
    STA $0567,X                 ; 946B
    INY                         ; 946E
    LDA ($F0),Y                 ; 946F
    CMP #$88                    ; 9471
    BEQ B0AC_9498               ; 9473
    LDA $0513,X                 ; 9475
    ORA #$80                    ; 9478
    STA $0513,X                 ; 947A
    LDA ($F0),Y                 ; 947D
B0AC_947F:
    CPX #$04                    ; 947F
    BNE B0AC_9486               ; 9481
    STA $057A                   ; 9483
B0AC_9486:
    JSR GetApuRegOffset         ; 9486
    BCS B0AC_9491               ; 9489
    STA SQ1_SWEEP,X             ; 948B
    JSR DelayAfterApuWrite      ; 948E
B0AC_9491:
    LDX $0558                   ; 9491
    INY                         ; 9494
B0AC_9495:
    JMP ParseCommandsFormat1    ; 9495
B0AC_9498:
    LDA $0513,X                 ; 9498
    AND #$7F                    ; 949B
    STA $0513,X                 ; 949D
    LDA #$7F                    ; 94A0
    JMP B0AC_947F               ; 94A2
B0AC_94A5:
    STA TRI_LINEAR              ; 94A5
    JSR DelayAfterApuWrite      ; 94A8
    INY                         ; 94AB
    JMP ParseCommandsFormat1    ; 94AC
B0AC_94AF:
    CMP #$00                    ; 94AF
    BNE B0AC_9495               ; 94B1
    INY                         ; 94B3
    JMP ParseCommandsFormat1    ; 94B4
B0AC_94B7:
    CPX #$05                    ; 94B7
    BNE B0AC_94C2               ; 94B9
    LDA ($F0),Y                 ; 94BB
    CMP #$10                    ; 94BD
    BNE B0AC_94C2               ; 94BF
    INY                         ; 94C1
B0AC_94C2:
    LDA $050D,X                 ; 94C2
    STA $0501,X                 ; 94C5
    LDA ($F0),Y                 ; 94C8
    CPX #$02                    ; 94CA
    BEQ B0AC_94F1               ; 94CC
    LSR A                       ; 94CE
    LSR A                       ; 94CF
    LSR A                       ; 94D0
    LSR A                       ; 94D1
    STA $0561,X                 ; 94D2
    CPX #$05                    ; 94D5
    BEQ B0AC_94E3               ; 94D7
    LDA $0567,X                 ; 94D9
    AND #$10                    ; 94DC
    BEQ B0AC_950D               ; 94DE
    LDA $0561,X                 ; 94E0
B0AC_94E3:
    ORA $0567,X                 ; 94E3
B0AC_94E6:
    JSR GetApuRegOffset         ; 94E6
    BCS B0AC_94F1               ; 94E9
    STA SQ1_VOL,X               ; 94EB
    JSR DelayAfterApuWrite      ; 94EE
B0AC_94F1:
    LDX $0558                   ; 94F1
    LDA ($F0),Y                 ; 94F4
    AND #$0F                    ; 94F6
    CPX #$05                    ; 94F8
    BEQ B0AC_9505               ; 94FA
    STA $FD                     ; 94FC
    LDA ($F0),Y                 ; 94FE
    BEQ B0AC_9505               ; 9500
    INY                         ; 9502
    LDA ($F0),Y                 ; 9503
B0AC_9505:
    STA $FC                     ; 9505
    JSR WriteChannelPeriod      ; 9507
    JMP AdvanceChannelPointer   ; 950A
B0AC_950D:
    LDA $0567,X                 ; 950D
    JMP B0AC_94E6               ; 9510
B0AC_9513:
    LDA ($F0),Y                 ; 9513
    AND #$0F                    ; 9515
    TAX                         ; 9517
    INX                         ; 9518
    LDA #$00                    ; 9519
    STA $0564                   ; 951B
    LDA $0563                   ; 951E
    STA $F2                     ; 9521
    BEQ B0AC_953C               ; 9523
    CMP #$80                    ; 9525
    BCS B0AC_9553               ; 9527
    INC $F2                     ; 9529
    LDA $F2                     ; 952B
B0AC_952D:
    DEX                         ; 952D
    BEQ B0AC_9538               ; 952E
    CLC                         ; 9530
    ADC $F2                     ; 9531
    BCS B0AC_953C               ; 9533
    JMP B0AC_952D               ; 9535
B0AC_9538:
    CMP #$80                    ; 9538
    BCC B0AC_953E               ; 953A
B0AC_953C:
    LDA #$90                    ; 953C
B0AC_953E:
    STA TRI_LINEAR              ; 953E
    JSR DelayAfterApuWrite      ; 9541
    STA $0589                   ; 9544
    LDX $0558                   ; 9547
    LDA $0572,X                 ; 954A
    BPL B0AC_9550               ; 954D
    RTS                         ; 954F
B0AC_9550:
    JMP B0AC_95F1               ; 9550
B0AC_9553:
    SEC                         ; 9553
    SBC #$80                    ; 9554
    JMP B0AC_953E               ; 9556
B0AC_9559:
    LDA #$01                    ; 9559
    STA $0599,X                 ; 955B
    LDA $0561,X                 ; 955E
    JSR SetChannelVolume        ; 9561
    LDA $0597,X                 ; 9564
    AND #$0F                    ; 9567
    STA $059B,X                 ; 9569
    LDA $0513,X                 ; 956C
    AND #$BB                    ; 956F
    ORA #$02                    ; 9571
    STA $0513,X                 ; 9573
    LDA $0572,X                 ; 9576
    AND #$DF                    ; 9579
    STA $0572,X                 ; 957B
    JMP B0AC_95F1               ; 957E
B0AC_9581:
    LDA $0572,X                 ; 9581
    AND #$DF                    ; 9584
    STA $0572,X                 ; 9586
    LDA $05B9,X                 ; 9589
    LSR A                       ; 958C
    BCC B0AC_9597               ; 958D
    LDA $0572,X                 ; 958F
    ORA #$20                    ; 9592
    STA $0572,X                 ; 9594
B0AC_9597:
    RTS                         ; 9597
B0AC_9598:
    AND #$7F                    ; 9598
    STA $F4                     ; 959A
    TXA                         ; 959C
    SEC                         ; 959D
    SBC $F4                     ; 959E
    BCS B0AC_960A               ; 95A0
    SEC                         ; 95A2
    SBC #$E8                    ; 95A3
    TAX                         ; 95A5
    LDA B0AC_9C71,X             ; 95A6
    STA $FC                     ; 95A9
    INX                         ; 95AB
    LDA B0AC_9C71,X             ; 95AC
    STA $FD                     ; 95AF
    JMP B0AC_9616               ; 95B1
B0AC_95B4:
    JSR SetNoteLengthFromData   ; 95B4
    CPX #$02                    ; 95B7
    BNE B0AC_95BE               ; 95B9
    JMP B0AC_9513               ; 95BB
B0AC_95BE:
    JSR B0AC_9581               ; 95BE
    LDA $0597,X                 ; 95C1
    BMI B0AC_9559               ; 95C4
    LDA #$00                    ; 95C6
    STA $05BF,X                 ; 95C8
    STA $059B,X                 ; 95CB
    STA $059F,X                 ; 95CE
    STA $059D,X                 ; 95D1
    STA $0599,X                 ; 95D4
    INC $0599,X                 ; 95D7
    STY $F4                     ; 95DA
    JSR StepVolumeEnvelope      ; 95DC
    LDY $F4                     ; 95DF
    LDA $0513,X                 ; 95E1
    AND #$B9                    ; 95E4
    STA $0513,X                 ; 95E6
    LDA $0572,X                 ; 95E9
    AND #$DF                    ; 95EC
    STA $0572,X                 ; 95EE
B0AC_95F1:
    LDA ($F0),Y                 ; 95F1
    AND #$F0                    ; 95F3
    LSR A                       ; 95F5
    LSR A                       ; 95F6
    LSR A                       ; 95F7
    TAX                         ; 95F8
    TYA                         ; 95F9
    PHA                         ; 95FA
    LDY $0558                   ; 95FB
    LDA $058E,Y                 ; 95FE
    BEQ B0AC_960B               ; 9601
    BMI B0AC_9598               ; 9603
    TXA                         ; 9605
    CLC                         ; 9606
    ADC $058E,Y                 ; 9607
B0AC_960A:
    TAX                         ; 960A
B0AC_960B:
    LDA B0AC_9C89,X             ; 960B
    STA $FC                     ; 960E
    INX                         ; 9610
    LDA B0AC_9C89,X             ; 9611
    STA $FD                     ; 9614
B0AC_9616:
    PLA                         ; 9616
    TAY                         ; 9617
    LDX $0558                   ; 9618
    LDA $058B,X                 ; 961B
    TAX                         ; 961E
B0AC_961F:
    CPX #$05                    ; 961F
    BEQ B0AC_962A               ; 9621
    LSR $FD                     ; 9623
    ROR $FC                     ; 9625
    INX                         ; 9627
    BNE B0AC_961F               ; 9628
B0AC_962A:
    LDX $0558                   ; 962A
    LDA $FC                     ; 962D
    STA $0591,X                 ; 962F
    LDA $FD                     ; 9632
    STA $0594,X                 ; 9634
    CPX #$02                    ; 9637
    BEQ B0AC_9656               ; 9639
    LDA $05BB,X                 ; 963B
    BMI B0AC_9643               ; 963E
    JSR B0AC_96BA               ; 9640
B0AC_9643:
    LDA $0572,X                 ; 9643
    AND #$10                    ; 9646
    BEQ B0AC_9656               ; 9648
    LDA $05AB,X                 ; 964A
    BNE B0AC_9656               ; 964D
    TYA                         ; 964F
    PHA                         ; 9650
    JSR B0AC_9265               ; 9651
    PLA                         ; 9654
    TAY                         ; 9655
B0AC_9656:
    JSR WriteChannelPeriod      ; 9656
    JMP AdvanceChannelPointer   ; 9659
WriteChannelPeriod:
; period $FC/$FD to the channel's APU timer registers (high byte only when it changed, $0555,X); keeps the low byte in $05A9,X
    CPX #$05                    ; 965C
    BEQ B0AC_968D               ; 965E
    JSR B0AC_9700               ; 9660
    CPX #$02                    ; 9663
    BEQ B0AC_968D               ; 9665
    LDA $0572,X                 ; 9667
    AND #$10                    ; 966A
    BEQ B0AC_9676               ; 966C
    LDA $05AD,X                 ; 966E
    CMP #$FF                    ; 9671
    BNE B0AC_9676               ; 9673
    RTS                         ; 9675
B0AC_9676:
    LDA $FD                     ; 9676
    CMP $0555,X                 ; 9678
    BNE B0AC_968F               ; 967B
    LDA $0513,X                 ; 967D
    AND #$81                    ; 9680
    CMP #$81                    ; 9682
    BEQ B0AC_968D               ; 9684
    LDA $0567,X                 ; 9686
    AND #$10                    ; 9689
    BNE B0AC_969F               ; 968B
B0AC_968D:
    LDA $FD                     ; 968D
B0AC_968F:
    STA $0555,X                 ; 968F
    ORA #$08                    ; 9692
    JSR GetApuRegOffset         ; 9694
    BCS B0AC_969F               ; 9697
    STA SQ1_HI,X                ; 9699
    JSR DelayAfterApuWrite      ; 969C
B0AC_969F:
    LDA $FC                     ; 969F
    LDX $0558                   ; 96A1
    CPX #$02                    ; 96A4
    BCS B0AC_96AB               ; 96A6
    STA $05A9,X                 ; 96A8
B0AC_96AB:
    JSR GetApuRegOffset         ; 96AB
    BCS B0AC_96B6               ; 96AE
    STA SQ1_LO,X                ; 96B0
    JSR DelayAfterApuWrite      ; 96B3
B0AC_96B6:
    LDX $0558                   ; 96B6
    RTS                         ; 96B9
B0AC_96BA:
    STY $F2                     ; 96BA
    LDA $05BD,X                 ; 96BC
    CPX #$01                    ; 96BF
    BNE B0AC_96C5               ; 96C1
    ORA #$04                    ; 96C3
B0AC_96C5:
    TAY                         ; 96C5
    LDA $FD                     ; 96C6
    STA $05C9,Y                 ; 96C8
    LDA $FC                     ; 96CB
    STA $05C1,Y                 ; 96CD
    LDA $05BB,X                 ; 96D0
    AND #$40                    ; 96D3
    BEQ B0AC_96F2               ; 96D5
    LDA $05BB,X                 ; 96D7
    AND #$BF                    ; 96DA
    STA $05BB,X                 ; 96DC
    LDA #$03                    ; 96DF
    STA $F4                     ; 96E1
B0AC_96E3:
    INY                         ; 96E3
    LDA $FD                     ; 96E4
    STA $05C9,Y                 ; 96E6
    LDA $FC                     ; 96E9
    STA $05C1,Y                 ; 96EB
    DEC $F4                     ; 96EE
    BNE B0AC_96E3               ; 96F0
B0AC_96F2:
    LDY $F2                     ; 96F2
    INC $05BD,X                 ; 96F4
    LDA $05BD,X                 ; 96F7
    AND #$03                    ; 96FA
    STA $05BD,X                 ; 96FC
    RTS                         ; 96FF
B0AC_9700:
    LDA $0586,X                 ; 9700
    STA $F2                     ; 9703
    BEQ B0AC_9718               ; 9705
    BPL B0AC_9719               ; 9707
    AND #$7F                    ; 9709
    STA $F2                     ; 970B
    LDA $FC                     ; 970D
    CLC                         ; 970F
    ADC $F2                     ; 9710
    STA $FC                     ; 9712
    BCC B0AC_9718               ; 9714
    INC $FD                     ; 9716
B0AC_9718:
    RTS                         ; 9718
B0AC_9719:
    LDA $FC                     ; 9719
    SEC                         ; 971B
    SBC $F2                     ; 971C
    STA $FC                     ; 971E
    BCS B0AC_9724               ; 9720
    DEC $FD                     ; 9722
B0AC_9724:
    RTS                         ; 9724
B0AC_9725:
    JSR AdvanceChannelPointer   ; 9725
    DEY                         ; 9728
    JMP B0AC_9395               ; 9729
SetNoteLengthFromData:
; low nibble of ($F0),Y -> SetNoteLength
    LDA ($F0),Y                 ; 972C
    AND #$0F                    ; 972E
SetNoteLength:
; $0501,X = base length $050D,X times A (A = 0: once); squares also get the release point $05A1,X (ScaleNoteLength)
    STA $F2                     ; 9730
    BEQ B0AC_9741               ; 9732
    LDA $050D,X                 ; 9734
B0AC_9737:
    CLC                         ; 9737
    ADC $050D,X                 ; 9738
    DEC $F2                     ; 973B
    BNE B0AC_9737               ; 973D
    BEQ B0AC_9744               ; 973F
B0AC_9741:
    LDA $050D,X                 ; 9741
B0AC_9744:
    STA $0501,X                 ; 9744
    CPX #$02                    ; 9747
    BCS B0AC_9766               ; 9749
    LDA $0572,X                 ; 974B
    AND #$10                    ; 974E
    BEQ B0AC_9766               ; 9750
    LDA $05AB,X                 ; 9752
    STA $05AD,X                 ; 9755
    INC $05AD,X                 ; 9758
    LDA #$00                    ; 975B
    STA $05B3,X                 ; 975D
    STA $05B7,X                 ; 9760
    STA $05B5,X                 ; 9763
B0AC_9766:
    CPX #$02                    ; 9766
    BEQ B0AC_977C               ; 9768
    CPX #$03                    ; 976A
    BEQ B0AC_9725               ; 976C
    LDA $05A3,X                 ; 976E
    JSR ScaleNoteLength         ; 9771
    STA $05A1,X                 ; 9774
    LDA #$01                    ; 9777
    STA $05A7,X                 ; 9779
B0AC_977C:
    RTS                         ; 977C
ScaleNoteLength:
; ($0501,X * (A & $0F)) / 16 -> A
    AND #$0F                    ; 977D
    STA $F2                     ; 977F
    LDA #$00                    ; 9781
    STA $F4                     ; 9783
    STA $F5                     ; 9785
B0AC_9787:
    DEC $F2                     ; 9787
    BMI B0AC_9799               ; 9789
    CLC                         ; 978B
    LDA $0501,X                 ; 978C
    ADC $F4                     ; 978F
    STA $F4                     ; 9791
    BCC B0AC_9787               ; 9793
    INC $F5                     ; 9795
    BNE B0AC_9787               ; 9797
B0AC_9799:
    ASL A                       ; 9799
    ROL $F5                     ; 979A
    ASL A                       ; 979C
    ROL $F5                     ; 979D
    ASL A                       ; 979F
    ROL $F5                     ; 97A0
    ASL A                       ; 97A2
    ROL $F5                     ; 97A3
    LDA $F5                     ; 97A5
    RTS                         ; 97A7
GetApuRegOffset:
; X = channel -> APU register offset (table $9C4F: 0,4,8,$C,0,$C); carry set for channel 0 while channel 4 ($050B) plays
    PHA                         ; 97A8
    CPX #$00                    ; 97A9
    BEQ B0AC_97B4               ; 97AB
B0AC_97AD:
    CLC                         ; 97AD
B0AC_97AE:
    LDA B0AC_9C4F,X             ; 97AE
    TAX                         ; 97B1
    PLA                         ; 97B2
    RTS                         ; 97B3
B0AC_97B4:
    LDA $050B                   ; 97B4
    BEQ B0AC_97AD               ; 97B7
    SEC                         ; 97B9
    BNE B0AC_97AE               ; 97BA
    JSR SetNoteLength           ; 97BC
    LDA #$00                    ; 97BF
    CPX #$02                    ; 97C1
    BNE B0AC_97CB               ; 97C3
    JSR SilenceTriangle         ; 97C5
    JMP B0AC_97D8               ; 97C8
B0AC_97CB:
    LDA #$30                    ; 97CB
    JSR GetApuRegOffset         ; 97CD
    BCS B0AC_97D8               ; 97D0
    STA SQ1_VOL,X               ; 97D2
    JSR DelayAfterApuWrite      ; 97D5
B0AC_97D8:
    LDX $0558                   ; 97D8
    LDA $0513,X                 ; 97DB
    ORA #$40                    ; 97DE
    STA $0513,X                 ; 97E0
    JMP AdvanceChannelPointer   ; 97E3
    STA $050D,X                 ; 97E6
    INY                         ; 97E9
    LDA ($F0),Y                 ; 97EA
    CPX #$02                    ; 97EC
    BEQ B0AC_9845               ; 97EE
    AND #$F0                    ; 97F0
    STA $0567,X                 ; 97F2
    LDA ($F0),Y                 ; 97F5
    AND #$0F                    ; 97F7
    STA $0561,X                 ; 97F9
    INY                         ; 97FC
    LDA ($F0),Y                 ; 97FD
    AND #$40                    ; 97FF
    BNE B0AC_9808               ; 9801
    LDA ($F0),Y                 ; 9803
    JMP B0AC_9814               ; 9805
B0AC_9808:
    LDA $0572,X                 ; 9808
    ORA #$80                    ; 980B
    STA $0572,X                 ; 980D
    LDA ($F0),Y                 ; 9810
    AND #$BF                    ; 9812
B0AC_9814:
    STA $0597,X                 ; 9814
    BPL B0AC_981D               ; 9817
    LDA #$00                    ; 9819
    BEQ B0AC_9820               ; 981B
B0AC_981D:
    LDA $0561,X                 ; 981D
B0AC_9820:
    STA $056D,X                 ; 9820
    INY                         ; 9823
    LDA ($F0),Y                 ; 9824
    AND #$0F                    ; 9826
    STA $05A3,X                 ; 9828
    LDA ($F0),Y                 ; 982B
    LSR A                       ; 982D
    LSR A                       ; 982E
    LSR A                       ; 982F
    LSR A                       ; 9830
    STA $05A5,X                 ; 9831
    LDA $05A5,X                 ; 9834
    BNE B0AC_983E               ; 9837
    LDA #$01                    ; 9839
    STA $05A5,X                 ; 983B
B0AC_983E:
    STA $05A7,X                 ; 983E
    INY                         ; 9841
    JMP ParseCommandsFormat0    ; 9842
B0AC_9845:
    STA $0563                   ; 9845
    INY                         ; 9848
    JMP ParseCommandsFormat0    ; 9849
    STA $F2                     ; 984C
    LDA $0572,X                 ; 984E
    AND #$7F                    ; 9851
    STA $0572,X                 ; 9853
    LDA $F2                     ; 9856
    CMP #$06                    ; 9858
    BCS B0AC_9863               ; 985A
    STA $058B,X                 ; 985C
    INY                         ; 985F
    JMP ParseCommandsFormat0    ; 9860
B0AC_9863:
    AND #$0F                    ; 9863
    SEC                         ; 9865
    SBC #$06                    ; 9866
    ASL A                       ; 9868
    TAX                         ; 9869
    LDA B0AC_987B,X             ; 986A
    STA $F2                     ; 986D
    INX                         ; 986F
    LDA B0AC_987B,X             ; 9870
    STA $F3                     ; 9873
    LDX $0558                   ; 9875
    JMP ($00F2)                 ; 9878
B0AC_987B:
    .byte $8F,$98,$A6,$98,$B8,$98,$BC,$98,$EE,$98,$01,$99,$51,$99,$81,$99
    .byte $8E,$99,$81,$99,$C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD
    .byte $0D,$05,$29,$0F,$9D,$0D,$05,$C8,$4C,$34,$93,$C8,$B1,$F0,$9D,$97
    .byte $05,$BD,$72,$05,$29,$7F,$9D,$72,$05,$C8,$4C,$34,$93,$C8,$4C,$24
    .byte $98
    INY                         ; 98BC
    LDA ($F0),Y                 ; 98BD
    BEQ B0AC_98D6               ; 98BF
    AND #$0F                    ; 98C1
    BEQ B0AC_98E6               ; 98C3
    LDA ($F0),Y                 ; 98C5
    STA $05B9,X                 ; 98C7
    LDA $0572,X                 ; 98CA
    ORA #$20                    ; 98CD
    STA $0572,X                 ; 98CF
B0AC_98D2:
    INY                         ; 98D2
    JMP ParseCommandsFormat0    ; 98D3
B0AC_98D6:
    LDA $0572,X                 ; 98D6
    AND #$DF                    ; 98D9
    STA $0572,X                 ; 98DB
    LDA #$00                    ; 98DE
    STA $05B9,X                 ; 98E0
    JMP B0AC_98D2               ; 98E3
B0AC_98E6:
    LDA ($F0),Y                 ; 98E6
    STA $0567,X                 ; 98E8
    JMP B0AC_98D2               ; 98EB
    INY                         ; 98EE
    LDA ($F0),Y                 ; 98EF
    BMI B0AC_98FB               ; 98F1
    ASL A                       ; 98F3
B0AC_98F4:
    STA $058E,X                 ; 98F4
    INY                         ; 98F7
    JMP ParseCommandsFormat0    ; 98F8
B0AC_98FB:
    ASL A                       ; 98FB
    ORA #$80                    ; 98FC
    JMP B0AC_98F4               ; 98FE
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$34,$93,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$34,$93
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$34,$93,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$34,$93,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$34,$93
B0AC_999D:
    LDA $0531,X                 ; 999D
    STA $0525,X                 ; 99A0
    LDA $0537,X                 ; 99A3
    STA $052B,X                 ; 99A6
    JMP B0AC_99DF               ; 99A9
B0AC_99AC:
    INY                         ; 99AC
    LDA ($F0),Y                 ; 99AD
    CMP #$FF                    ; 99AF
    BNE B0AC_99D5               ; 99B1
    INY                         ; 99B3
    LDA ($F0),Y                 ; 99B4
    STA $0525,X                 ; 99B6
    STA $F2                     ; 99B9
    INY                         ; 99BB
    LDA ($F0),Y                 ; 99BC
    STA $052B,X                 ; 99BE
    STA $F1                     ; 99C1
    LDA $F2                     ; 99C3
    STA $F0                     ; 99C5
    LDY #$00                    ; 99C7
B0AC_99C9:
    LDA $0513,X                 ; 99C9
    LSR A                       ; 99CC
    BCS B0AC_99D2               ; 99CD
    JMP ParseCommandsFormat0    ; 99CF
B0AC_99D2:
    JMP ParseCommandsFormat1    ; 99D2
B0AC_99D5:
    INC $0519,X                 ; 99D5
    CMP $0519,X                 ; 99D8
    BEQ B0AC_99ED               ; 99DB
    BCS B0AC_999D               ; 99DD
B0AC_99DF:
    LDY #$00                    ; 99DF
    LDA $0525,X                 ; 99E1
    STA $F0                     ; 99E4
    LDA $052B,X                 ; 99E6
    STA $F1                     ; 99E9
    BNE B0AC_99C9               ; 99EB
B0AC_99ED:
    LDA #$00                    ; 99ED
    STA $0519,X                 ; 99EF
    LDA $0513,X                 ; 99F2
    AND #$F7                    ; 99F5
    STA $0513,X                 ; 99F7
    INY                         ; 99FA
    TYA                         ; 99FB
    CLC                         ; 99FC
    ADC $F0                     ; 99FD
    STA $F0                     ; 99FF
    LDA #$00                    ; 9A01
    TAY                         ; 9A03
    ADC $F1                     ; 9A04
    STA $F1                     ; 9A06
    LDA $0513,X                 ; 9A08
    LSR A                       ; 9A0B
    BCS B0AC_9A11               ; 9A0C
    JMP ParseCommandsFormat0    ; 9A0E
B0AC_9A11:
    LDA $0513,X                 ; 9A11
    AND #$FB                    ; 9A14
    STA $0513,X                 ; 9A16
    JMP ParseCommandsFormat1    ; 9A19
RunFlowCommand:
; command byte low nibble $B set loop point, $C clear call flag, $D call/return, $E repeat or jump ($FF + address), $F end (EndChannelSound)
    CMP #$0E                    ; 9A1C
    BEQ B0AC_99AC               ; 9A1E
    BCC B0AC_9A25               ; 9A20
    JMP EndChannelSound         ; 9A22
B0AC_9A25:
    CMP #$0D                    ; 9A25
    BEQ B0AC_9A62               ; 9A27
    CMP #$0C                    ; 9A29
    BEQ B0AC_9A56               ; 9A2B
    CMP #$0B                    ; 9A2D
    BEQ B0AC_9A3C               ; 9A2F
    LDA ($F0),Y                 ; 9A31
    AND #$0F                    ; 9A33
    STA $056D,X                 ; 9A35
    INY                         ; 9A38
    JMP ParseCommandsFormat0    ; 9A39
B0AC_9A3C:
    INY                         ; 9A3C
    TYA                         ; 9A3D
    CLC                         ; 9A3E
    ADC $F0                     ; 9A3F
    STA $0531,X                 ; 9A41
    LDA #$00                    ; 9A44
    ADC $F1                     ; 9A46
    STA $0537,X                 ; 9A48
    LDA $0513,X                 ; 9A4B
    ORA #$08                    ; 9A4E
    STA $0513,X                 ; 9A50
    JMP ReadChannelCommands     ; 9A53
B0AC_9A56:
    INY                         ; 9A56
    LDA $0513,X                 ; 9A57
    AND #$DF                    ; 9A5A
    STA $0513,X                 ; 9A5C
    JMP ReadChannelCommands     ; 9A5F
B0AC_9A62:
    LDA $0513,X                 ; 9A62
    AND #$20                    ; 9A65
    BEQ B0AC_9A6C               ; 9A67
    JMP B0AC_9A8A               ; 9A69
B0AC_9A6C:
    JSR ReadChannelPointer      ; 9A6C
    INY                         ; 9A6F
    TYA                         ; 9A70
    CLC                         ; 9A71
    ADC $F0                     ; 9A72
    STA $0549,X                 ; 9A74
    LDA #$00                    ; 9A77
    TAY                         ; 9A79
    ADC $F1                     ; 9A7A
    STA $054F,X                 ; 9A7C
    LDA $0513,X                 ; 9A7F
    ORA #$20                    ; 9A82
    STA $0513,X                 ; 9A84
    JMP B0AC_99DF               ; 9A87
B0AC_9A8A:
    LDA $0549,X                 ; 9A8A
    STA $F0                     ; 9A8D
    LDA $054F,X                 ; 9A8F
    STA $F1                     ; 9A92
    LDA $0513,X                 ; 9A94
    AND #$DF                    ; 9A97
    STA $0513,X                 ; 9A99
    LDY #$00                    ; 9A9C
    JMP ReadChannelCommands     ; 9A9E
EndChannelSound:
; clears the channel's sound number $0507,X and jumps through the per-channel stop table at $9C5D
    LDA $0507,X                 ; 9AA1
    STA $F4                     ; 9AA4
    LDA #$00                    ; 9AA6
    STA $0507,X                 ; 9AA8
    TXA                         ; 9AAB
    ASL A                       ; 9AAC
    TAX                         ; 9AAD
    LDA B0AC_9C5D,X             ; 9AAE
    STA $F2                     ; 9AB1
    INX                         ; 9AB3
    LDA B0AC_9C5D,X             ; 9AB4
    STA $F3                     ; 9AB7
    LDX $0558                   ; 9AB9
    JMP ($00F2)                 ; 9ABC
    LDA #$30                    ; 9ABF
    JSR GetApuRegOffset         ; 9AC1
    BCS B0AC_9ACC               ; 9AC4
    STA SQ1_VOL,X               ; 9AC6
    JSR DelayAfterApuWrite      ; 9AC9
B0AC_9ACC:
    LDX $0558                   ; 9ACC
    RTS                         ; 9ACF
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 9AD0
    STA SND_CHN                 ; 9AD2
    LDA #$00                    ; 9AD5
    STA TRI_LINEAR              ; 9AD7
    LDA #$0F                    ; 9ADA
    STA SND_CHN                 ; 9ADC
    RTS                         ; 9ADF
    LDX $055D                   ; 9AE0
    LDA #$30                    ; 9AE3
    STA SQ1_VOL,X               ; 9AE5
    JSR DelayAfterApuWrite      ; 9AE8
    LDA #$7F                    ; 9AEB
    STA SQ1_SWEEP,X             ; 9AED
    JSR DelayAfterApuWrite      ; 9AF0
    LDA $0517                   ; 9AF3
    AND #$F9                    ; 9AF6
    STA $0517                   ; 9AF8
    STX $058A                   ; 9AFB
    LDA $0507,X                 ; 9AFE
    BEQ B0AC_9B09               ; 9B01
    LDY $055D                   ; 9B03
    JSR RewriteSquareRegisters  ; 9B06
B0AC_9B09:
    LDX $0558                   ; 9B09
    RTS                         ; 9B0C
    .byte $A9,$30,$8D,$0C,$40,$20,$33,$9B,$60
AdvanceChannelPointer:
; channel data pointer $0525/$052B,X = ($F0) + Y + 1
    INY                         ; 9B16
    TYA                         ; 9B17
    CLC                         ; 9B18
    ADC $F0                     ; 9B19
    STA $0525,X                 ; 9B1B
    LDA #$00                    ; 9B1E
    ADC $F1                     ; 9B20
    STA $052B,X                 ; 9B22
    RTS                         ; 9B25
ReadChannelPointer:
; channel data pointer $0525/$052B,X = the two bytes after ($F0),Y
    INY                         ; 9B26
    LDA ($F0),Y                 ; 9B27
    STA $0525,X                 ; 9B29
    INY                         ; 9B2C
    LDA ($F0),Y                 ; 9B2D
    STA $052B,X                 ; 9B2F
    RTS                         ; 9B32
DelayAfterApuWrite:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 9B33
    NOP                         ; 9B34
    NOP                         ; 9B35
    NOP                         ; 9B36
    NOP                         ; 9B37
    NOP                         ; 9B38
    NOP                         ; 9B39
    NOP                         ; 9B3A
    NOP                         ; 9B3B
    NOP                         ; 9B3C
    RTS                         ; 9B3D
RunSoundDriver:
; once per frame: UpdatePowerControl, then the request in $05CD ($FF none, $FE HandleStopRequest, else PlayRequestedSound) and UpdateSoundChannels
    JSR UpdatePowerControl      ; 9B3E
    LDA $05CD                   ; 9B41
    CMP #$FF                    ; 9B44
    BEQ B0AC_9B54               ; 9B46
    CMP #$FE                    ; 9B48
    BEQ HandleStopRequest       ; 9B4A
    JSR PlayRequestedSound      ; 9B4C
    LDA #$FF                    ; 9B4F
    STA $05CD                   ; 9B51
B0AC_9B54:
    JSR UpdateSoundChannels     ; 9B54
    RTS                         ; 9B57
HandleStopRequest:
; clears the six channel sound numbers, SilenceApu, UpdateSoundChannels, request $05CD = $FF
    LDA #$00                    ; 9B58
    STA $0507                   ; 9B5A
    STA $0508                   ; 9B5D
    STA $0509                   ; 9B60
    STA $050A                   ; 9B63
    STA $050B                   ; 9B66
    STA $050C                   ; 9B69
    JSR SilenceApu              ; 9B6C
    JSR UpdateSoundChannels     ; 9B6F
    LDA #$FF                    ; 9B72
    STA $05CD                   ; 9B74
    RTS                         ; 9B77
PlayRequestedSound:
; StartSound with the byte at $9F24 + request $05CD
    LDY $05CD                   ; 9B78
    LDA B0AC_9F24,Y             ; 9B7B
    JSR StartSound              ; 9B7E
    RTS                         ; 9B81
B0AC_9B82:
    STA $05CB                   ; 9B82
    LDA #$3D                    ; 9B85
    JSR B0AC_9B94               ; 9B87
    LDA $05CB                   ; 9B8A
    JSR StartSound              ; 9B8D
    TAY                         ; 9B90
    LDA #$07                    ; 9B91
    RTS                         ; 9B93
B0AC_9B94:
    LDY #$31                    ; 9B94
    CMP #$32                    ; 9B96
    BEQ B0AC_9BA0               ; 9B98
    CMP #$36                    ; 9B9A
    BEQ B0AC_9BA0               ; 9B9C
    LDY #$3D                    ; 9B9E
B0AC_9BA0:
    LDA #$07                    ; 9BA0
    RTS                         ; 9BA2
UpdatePowerControl:
; CheckPowerSwitch, then UpdateAutoPowerOff
    JSR CheckPowerSwitch        ; 9BA3
    JSR UpdateAutoPowerOff      ; 9BA6
    RTS                         ; 9BA9
CheckPowerSwitch:
; acts when $412C bit 7 differs from the copy in $0FF0 (the menu's power input)
    LDA $0FF0                   ; 9BAA
    EOR VT_412C                 ; 9BAD
    AND #$80                    ; 9BB0
    BEQ B0AC_9BE8               ; 9BB2
    LDA VT_412C                 ; 9BB4
    AND #$80                    ; 9BB7
    STA $0FF0                   ; 9BB9
    LDA $0FF0                   ; 9BBC
    AND #$80                    ; 9BBF
    BNE B0AC_9BE2               ; 9BC1
    LDA $0FF1                   ; 9BC3
    CMP $0FF4                   ; 9BC6
    BCS B0AC_9BCE               ; 9BC9
    JMP ReturnToMenu            ; 9BCB
B0AC_9BCE:
    LDA #$04                    ; 9BCE
    STA VT_411C                 ; 9BD0
    LDA #$00                    ; 9BD3
    STA $0FFC                   ; 9BD5
    STA $0FFD                   ; 9BD8
    STA $0FFE                   ; 9BDB
    STA $0FFF                   ; 9BDE
    RTS                         ; 9BE1
B0AC_9BE2:
    LDA #$00                    ; 9BE2
    STA $0FF1                   ; 9BE4
    RTS                         ; 9BE7
B0AC_9BE8:
    LDA $0FF0                   ; 9BE8
    BEQ B0AC_9BF7               ; 9BEB
    LDA $0FF1                   ; 9BED
    CMP #$FF                    ; 9BF0
    BEQ B0AC_9BF7               ; 9BF2
    INC $0FF1                   ; 9BF4
B0AC_9BF7:
    RTS                         ; 9BF7
UpdateAutoPowerOff:
; while $412C bit 7 is clear: any held button (PadHeld) resets the idle counter $0FF2/$0FF3, else counts it up and compares it with $0FF6/$0FF7 (then $411C = 4, warm-boot signature cleared)
    LDA VT_412C                 ; 9BF8
    AND #$80                    ; 9BFB
    BNE B0AC_9C42               ; 9BFD
    LDA PadHeld                 ; 9BFF
    BEQ B0AC_9C0C               ; 9C01
    LDA #$00                    ; 9C03
    STA $0FF2                   ; 9C05
    STA $0FF3                   ; 9C08
    RTS                         ; 9C0B
B0AC_9C0C:
    LDA $0FF2                   ; 9C0C
    CLC                         ; 9C0F
    ADC #$01                    ; 9C10
    STA $0FF2                   ; 9C12
    LDA $0FF3                   ; 9C15
    ADC #$00                    ; 9C18
    STA $0FF3                   ; 9C1A
    LDA $0FF3                   ; 9C1D
    CMP $0FF7                   ; 9C20
    BCC B0AC_9C42               ; 9C23
    BNE B0AC_9C2F               ; 9C25
    LDA $0FF2                   ; 9C27
    CMP $0FF6                   ; 9C2A
    BCC B0AC_9C42               ; 9C2D
B0AC_9C2F:
    LDA #$04                    ; 9C2F
    STA VT_411C                 ; 9C31
    LDA #$00                    ; 9C34
    STA $0FFC                   ; 9C36
    STA $0FFD                   ; 9C39
    STA $0FFE                   ; 9C3C
    STA $0FFF                   ; 9C3F
B0AC_9C42:
    RTS                         ; 9C42
B0AC_9C43:
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0AC_9C4F:
    .byte $00,$04,$08,$0C,$00,$0C
B0AC_9C55:
    .byte $D1,$90,$7D,$91,$91,$91,$E2,$91
B0AC_9C5D:
    .byte $BF,$9A,$BF,$9A,$D0,$9A,$0D,$9B,$E0,$9A,$BF,$9A
B0AC_9C69:
    .byte $BC,$97,$E6,$97,$4C,$98,$1C,$9A
B0AC_9C71:
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0AC_9C89:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
    .byte $00,$05,$07,$9F,$00,$05,$07,$9F,$00,$05,$0D,$9F,$00,$05,$1A,$9F
    .byte $00,$05,$1A,$9F
B0AC_9CCD:
    .byte $2F,$9D,$35,$9D,$3B,$9D,$41,$9D,$47,$9D,$4E,$9D,$54,$9D,$5A,$9D
    .byte $60,$9D,$67,$9D,$6B,$9D,$71,$9D,$77,$9D,$81,$9D,$87,$9D,$8D,$9D
    .byte $92,$9D,$99,$9D,$A0,$9D,$A6,$9D,$AB,$9D,$B1,$9D,$B8,$9D,$BE,$9D
    .byte $C5,$9D,$CB,$9D,$D4,$9D,$D9,$9D,$E0,$9D,$E6,$9D,$ED,$9D,$F3,$9D
    .byte $F9,$9D,$02,$9E,$0A,$9E,$10,$9E,$15,$9E,$1B,$9E,$22,$9E,$29,$9E
    .byte $2F,$9E,$36,$9E,$45,$9E,$54,$9E,$63,$9E,$72,$9E,$77,$9E,$78,$9E
    .byte $88,$9E,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
    .byte $15,$14,$13,$FF,$14,$25,$34,$43,$52,$FF,$18,$17,$16,$15,$14,$13
    .byte $FF,$14,$25,$36,$35,$34,$FF,$17,$28,$37,$30,$12,$FF,$17,$16,$15
    .byte $14,$13,$FF,$14,$15,$16,$15,$14,$13,$FF,$16,$25,$34,$FF,$16,$15
    .byte $34,$43,$52,$FF,$14,$14,$34,$43,$52,$FF,$17,$16,$25,$44,$63,$FB
    .byte $53,$52,$FE,$FF,$16,$15,$34,$43,$52,$FF,$1A,$24,$23,$12,$11,$FF
    .byte $19,$25,$34,$43,$FF,$1A,$16,$15,$44,$30,$11,$FF,$1F,$17,$26,$35
    .byte $44,$53,$FF,$16,$15,$24,$33,$43,$FF,$17,$15,$14,$43,$FF,$1B,$16
    .byte $25,$34,$43,$FF,$1F,$18,$27,$36,$45,$54,$FF,$19,$16,$25,$34,$43
    .byte $FF,$1B,$17,$26,$35,$44,$53,$FF,$16,$16,$15,$14,$13,$FF,$1F,$19
    .byte $28,$37,$46,$55,$64,$73,$FF,$18,$35,$24,$13,$FF,$17,$16,$35,$34
    .byte $33,$12,$FF,$15,$16,$15,$14,$13,$FF,$1B,$17,$26,$35,$44,$53,$FF
    .byte $1A,$18,$17,$16,$15,$FF,$18,$16,$25,$34,$43,$FF,$1F,$17,$26,$35
    .byte $44,$33,$20,$12,$FF,$1B,$18,$26,$35,$44,$53,$62,$FF,$16,$15,$24
    .byte $33,$42,$FF,$14,$25,$34,$43,$FF,$15,$27,$16,$15,$14,$FF,$1D,$29
    .byte $28,$37,$46,$55,$FF,$1C,$18,$17,$16,$15,$14,$FF,$14,$16,$15,$14
    .byte $13,$FF,$14,$14,$35,$44,$53,$42,$FF,$FB,$11,$12,$13,$12,$11,$10
    .byte $1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$23,$12,$11,$20,$1F
    .byte $1E,$2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E
    .byte $2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D
    .byte $1E,$1F,$20,$FE,$FF,$FB,$10,$17,$FE,$FF,$FF,$50,$FB,$11,$12,$13
    .byte $12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$14,$12
    .byte $11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0AC_9E97:
    .byte $0F,$00,$05,$20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14
    .byte $0F,$00,$00,$14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C
    .byte $0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C
    .byte $0D,$00,$2F,$2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C
    .byte $0D,$00,$50,$2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
    .byte $01,$45,$24,$21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51
    .byte $50,$41,$FF,$01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0AC_9F24:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B0AC_9F54:
    .byte $00,$00,$B9,$9C,$BD,$9C,$C1,$9C,$C5,$9C,$C9,$9C,$83,$FD,$A1,$FD
    .byte $B9,$FD,$99,$FD,$6F,$FF,$2F,$FE,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $4E,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
