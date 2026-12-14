; Chuck Holes -- bank $141, file $282000-$283FFF, CPU $A000-$BFFF
; code 5937 bytes, CPU data 508, graphics 0, untouched 4108
.segment "BANK_141"

    .byte $02
    .addr B141_A025             ; A001
    .addr B141_A22D             ; A003
    .addr B141_A354             ; A005
    .addr B141_A46C             ; A007
    .addr B141_A584             ; A009
    .addr B141_A69C             ; A00B
    .addr B141_A805             ; A00D
    .addr B141_A96E             ; A00F
    .addr B141_AAD7             ; A011
    .addr B141_AC40             ; A013
; data region $282015-$282016 (table): bank 141: object type table at $A001, 18 words up to the first descriptor, read by EVTCVTFun with the object type * 2
    .addr B141_B32B             ; A015
    .addr B141_AC92             ; A017
    .addr B141_AD48             ; A019
    .addr B141_AF98             ; A01B
    .addr B141_B0A5             ; A01D
    .addr B141_B1B2             ; A01F
    .addr B141_B2BF             ; A021
    .addr B141_B2E5             ; A023
B141_A025:
    .byte $27,$A0,$29,$A0,$2D,$A0,$0B,$A2,$3E,$A0,$07,$02,$00,$00,$00,$00
B141_A035:
    .byte $04,$05
B141_A037:
    .byte $06,$07
B141_A039:
    .byte $02,$03
B141_A03B:
    .byte $00,$01
B141_A03D:
    RTS                         ; A03D
    LDA $0585                   ; A03E
    BEQ B141_A03D               ; A041
    JSR CheckPlayerHitClass6    ; A043
    LDA $0578                   ; A046
    CMP #$0F                    ; A049
    BCS B141_A050               ; A04B
    JMP ContinuePlayerStep      ; A04D
B141_A050:
    LDA #$00                    ; A050
    STA $0588                   ; A052
    LDA $057A                   ; A055
    STA $0571                   ; A058
    LDA $057B                   ; A05B
    STA $0572                   ; A05E
    JSR CheckPlayerHitObject    ; A061
    LDA PadHeld                 ; A064
    AND #$80                    ; A066
    BEQ B141_A070               ; A068
    LDA #$01                    ; A06A
    JSR SetObjectAction         ; A06C
    RTS                         ; A06F
B141_A070:
    LDA PadHeld                 ; A070
    AND #$08                    ; A072
    BEQ B141_A0D4               ; A074
    JSR ReadCellsAbovePlayer    ; A076
    LDA $0586                   ; A079
    AND #$0F                    ; A07C
    CMP #$03                    ; A07E
    BEQ B141_A091               ; A080
    CMP #$06                    ; A082
    BEQ B141_A091               ; A084
    CMP #$04                    ; A086
    BNE B141_A099               ; A088
    LDA $0587                   ; A08A
    CMP #$11                    ; A08D
    BEQ B141_A094               ; A08F
B141_A091:
    JMP B141_A0CB               ; A091
B141_A094:
    LDA #$01                    ; A094
    STA $0588                   ; A096
B141_A099:
    LDA $0586                   ; A099
    BEQ B141_A0CB               ; A09C
    CMP #$11                    ; A09E
    BEQ B141_A0CB               ; A0A0
    LDA $0586                   ; A0A2
    AND #$0F                    ; A0A5
    CMP #$05                    ; A0A7
    BEQ B141_A0CB               ; A0A9
    JSR StartPlayerStepUp       ; A0AB
SetPlayerMovingUp:
; player animation pointer $0B40/$0B5A,X = $A037, StopObjectX, Y speed $09BA/$09D4/$09EE = -1; after StartPlayerStepUp and from ContinuePlayerStep
    LDA #<B141_A037             ; A0AE
    STA $0B40,X                 ; A0B0
    LDA #>B141_A037             ; A0B3
    STA $0B5A,X                 ; A0B5
    JSR StopObjectX             ; A0B8
    LDA #$00                    ; A0BB
    STA $09BA,X                 ; A0BD
    LDA #$FF                    ; A0C0
    STA $09D4,X                 ; A0C2
    LDA #$FF                    ; A0C5
    STA $09EE,X                 ; A0C7
    RTS                         ; A0CA
B141_A0CB:
    LDA #$00                    ; A0CB
    STA $0586                   ; A0CD
    JSR StopObject              ; A0D0
    RTS                         ; A0D3
B141_A0D4:
    LDA PadHeld                 ; A0D4
    AND #$04                    ; A0D6
    BEQ B141_A13C               ; A0D8
    JSR ReadCellsBelowPlayer    ; A0DA
    LDA $0586                   ; A0DD
    AND #$0F                    ; A0E0
    CMP #$03                    ; A0E2
    BEQ B141_A0F5               ; A0E4
    CMP #$06                    ; A0E6
    BEQ B141_A0F5               ; A0E8
    CMP #$04                    ; A0EA
    BNE B141_A101               ; A0EC
    LDA $0587                   ; A0EE
    CMP #$11                    ; A0F1
    BEQ B141_A0FC               ; A0F3
B141_A0F5:
    LDA $0587                   ; A0F5
    CMP #$01                    ; A0F8
    BNE B141_A133               ; A0FA
B141_A0FC:
    LDA #$01                    ; A0FC
    STA $0588                   ; A0FE
B141_A101:
    LDA $0586                   ; A101
    BEQ B141_A133               ; A104
    CMP #$11                    ; A106
    BEQ B141_A133               ; A108
    LDA $0586                   ; A10A
    AND #$0F                    ; A10D
    CMP #$05                    ; A10F
    BEQ B141_A133               ; A111
    JSR StartPlayerStepDown     ; A113
SetPlayerMovingDown:
; animation $A035, StopObjectX, Y speed +1
    LDA #<B141_A035             ; A116
    STA $0B40,X                 ; A118
    LDA #>B141_A035             ; A11B
    STA $0B5A,X                 ; A11D
    JSR StopObjectX             ; A120
    LDA #$00                    ; A123
    STA $09BA,X                 ; A125
    LDA #$01                    ; A128
    STA $09D4,X                 ; A12A
    LDA #$00                    ; A12D
    STA $09EE,X                 ; A12F
    RTS                         ; A132
B141_A133:
    LDA #$00                    ; A133
    STA $0586                   ; A135
    JSR StopObject              ; A138
    RTS                         ; A13B
B141_A13C:
    LDA PadHeld                 ; A13C
    AND #$02                    ; A13E
    BEQ B141_A19F               ; A140
    JSR ReadCellsLeftOfPlayer   ; A142
    LDA $0586                   ; A145
    AND #$0F                    ; A148
    CMP #$03                    ; A14A
    BEQ B141_A15D               ; A14C
    CMP #$06                    ; A14E
    BEQ B141_A15D               ; A150
    CMP #$04                    ; A152
    BNE B141_A169               ; A154
    LDA $0587                   ; A156
    CMP #$11                    ; A159
    BEQ B141_A164               ; A15B
B141_A15D:
    LDA $0587                   ; A15D
    CMP #$01                    ; A160
    BNE B141_A196               ; A162
B141_A164:
    LDA #$01                    ; A164
    STA $0588                   ; A166
B141_A169:
    LDA $0586                   ; A169
    BEQ B141_A196               ; A16C
    CMP #$11                    ; A16E
    BEQ B141_A196               ; A170
    LDA $0586                   ; A172
    AND #$0F                    ; A175
    CMP #$05                    ; A177
    BEQ B141_A196               ; A179
    JSR StartPlayerStepLeft     ; A17B
SetPlayerMovingLeft:
; animation $A039, StopObjectY, X speed $0A08/$0A22/$0A3C = -1
    LDA #<B141_A039             ; A17E
    STA $0B40,X                 ; A180
    LDA #>B141_A039             ; A183
    STA $0B5A,X                 ; A185
    JSR StopObjectY             ; A188
    LDA #$FF                    ; A18B
    STA $0A22,X                 ; A18D
    LDA #$FF                    ; A190
    STA $0A3C,X                 ; A192
    RTS                         ; A195
B141_A196:
    LDA #$00                    ; A196
    STA $0586                   ; A198
    JSR StopObject              ; A19B
    RTS                         ; A19E
B141_A19F:
    LDA PadHeld                 ; A19F
    AND #$01                    ; A1A1
    BEQ B141_A202               ; A1A3
    JSR ReadCellsRightOfPlayer  ; A1A5
    LDA $0586                   ; A1A8
    AND #$0F                    ; A1AB
    CMP #$03                    ; A1AD
    BEQ B141_A1C0               ; A1AF
    CMP #$06                    ; A1B1
    BEQ B141_A1C0               ; A1B3
    CMP #$04                    ; A1B5
    BNE B141_A1CC               ; A1B7
    LDA $0587                   ; A1B9
    CMP #$11                    ; A1BC
    BEQ B141_A1C7               ; A1BE
B141_A1C0:
    LDA $0587                   ; A1C0
    CMP #$01                    ; A1C3
    BNE B141_A1F9               ; A1C5
B141_A1C7:
    LDA #$01                    ; A1C7
    STA $0588                   ; A1C9
B141_A1CC:
    LDA $0586                   ; A1CC
    BEQ B141_A1F9               ; A1CF
    CMP #$11                    ; A1D1
    BEQ B141_A1F9               ; A1D3
    LDA $0586                   ; A1D5
    AND #$0F                    ; A1D8
    CMP #$05                    ; A1DA
    BEQ B141_A1F9               ; A1DC
    JSR StartPlayerStepRight    ; A1DE
SetPlayerMovingRight:
; animation $A03B, StopObjectY, X speed +1
    LDA #<B141_A03B             ; A1E1
    STA $0B40,X                 ; A1E3
    LDA #>B141_A03B             ; A1E6
    STA $0B5A,X                 ; A1E8
    JSR StopObjectY             ; A1EB
    LDA #$01                    ; A1EE
    STA $0A22,X                 ; A1F0
    LDA #$00                    ; A1F3
    STA $0A3C,X                 ; A1F5
    RTS                         ; A1F8
B141_A1F9:
    LDA #$00                    ; A1F9
    STA $0586                   ; A1FB
    JSR StopObject              ; A1FE
    RTS                         ; A201
B141_A202:
    LDA #$00                    ; A202
    STA $0586                   ; A204
    JSR StopObject              ; A207
    RTS                         ; A20A
    .byte $17,$A2,$10,$04,$00,$00,$00,$00,$0A,$FF,$0D,$FF
    LDA #$01                    ; A217
    STA $05D3                   ; A219
    LDA #$16                    ; A21C
    STA $0F5F                   ; A21E
    JSR CheckAnimLastTick       ; A221
    BEQ B141_A227               ; A224
    RTS                         ; A226
B141_A227:
    LDA #$01                    ; A227
    STA $05B4                   ; A229
    RTS                         ; A22C
B141_A22D:
    .byte $2F,$A2,$31,$A2,$37,$A2,$EE,$A2
; data region $282235-$282236 (table): bank 141: object action list at $A231, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $46,$A3,$40,$A2,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A240
    CMP #$03                    ; A243
    BNE B141_A256               ; A245
    LDA $0592                   ; A247
    STA $057F                   ; A24A
    LDA $0593                   ; A24D
    STA $0580                   ; A250
    JSR PlaceObjectAtCell       ; A253
B141_A256:
    LDA $0578                   ; A256
    CMP #$0F                    ; A259
    BCC B141_A2C4               ; A25B
    LDA $05D2                   ; A25D
    CMP #$03                    ; A260
    BNE B141_A26A               ; A262
    LDA #$02                    ; A264
    JSR SetObjectAction         ; A266
    RTS                         ; A269
B141_A26A:
    LDA $0580                   ; A26A
    STA $0573                   ; A26D
    LDA $057F                   ; A270
    STA $0574                   ; A273
    JSR CheckFallingObjectHit   ; A276
    JSR CountOpenCellsBelowType1; A279
    LDA $058A                   ; A27C
    CMP #$00                    ; A27F
    BEQ B141_A2C5               ; A281
    LDA $0868,X                 ; A283
    CLC                         ; A286
    ADC $058B                   ; A287
    STA $058B                   ; A28A
    LDA $0580                   ; A28D
    STA $0573                   ; A290
    LDA $057F                   ; A293
    STA $0574                   ; A296
    JSR DrawCellType1           ; A299
    LDA $0580                   ; A29C
    CLC                         ; A29F
    ADC $058A                   ; A2A0
    STA $0580                   ; A2A3
    LDA $0580                   ; A2A6
    STA $0573                   ; A2A9
    LDA $057F                   ; A2AC
    STA $0574                   ; A2AF
    LDA #$03                    ; A2B2
    STA $0594                   ; A2B4
    JSR WriteGridCell           ; A2B7
    LDA #$02                    ; A2BA
    STA $0AF2,X                 ; A2BC
    LDA #$01                    ; A2BF
    JSR SetObjectAction         ; A2C1
B141_A2C4:
    RTS                         ; A2C4
B141_A2C5:
    LDA $057F                   ; A2C5
    STA $0574                   ; A2C8
    LDA $0580                   ; A2CB
    STA $0573                   ; A2CE
    JSR CheckCellBelowIsTypeDtoF; A2D1
    LDA $05C5                   ; A2D4
    BEQ B141_A2C4               ; A2D7
    LDA $057F                   ; A2D9
    STA $0574                   ; A2DC
    LDA $0580                   ; A2DF
    STA $0573                   ; A2E2
    JSR DrawCellType1           ; A2E5
    LDA #$02                    ; A2E8
    JSR SetObjectAction         ; A2EA
    RTS                         ; A2ED
    .byte $F7,$A2,$10,$01,$00,$00,$00,$00,$11
    LDA $0580                   ; A2F7
    STA $0573                   ; A2FA
    LDA $057F                   ; A2FD
    STA $0574                   ; A300
    JSR CheckFallingObjectHit   ; A303
    LDA $0868,X                 ; A306
    CMP $058B                   ; A309
    BCS B141_A31E               ; A30C
    LDA #$40                    ; A30E
    STA $0D48,X                 ; A310
    LDA #$00                    ; A313
    STA $0D62,X                 ; A315
    LDA #$00                    ; A318
    STA $0D7C,X                 ; A31A
    RTS                         ; A31D
B141_A31E:
    JSR StopObjectY             ; A31E
    LDA $058B                   ; A321
    STA $0868,X                 ; A324
    LDA $0580                   ; A327
    STA $0573                   ; A32A
    LDA $057F                   ; A32D
    STA $0574                   ; A330
    LDA #$03                    ; A333
    STA $0594                   ; A335
    JSR DrawCellBlockA84        ; A338
    LDA #$11                    ; A33B
    STA $0F5F                   ; A33D
    LDA #$00                    ; A340
    JSR SetObjectAction         ; A342
    RTS                         ; A345
    .byte $50
; data region $282347-$282349 (table): bank 141: object action record at $A346 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $A3,$01,$01,$00,$00,$00,$00
; data region $28234E-$28234E (table): bank 141: object action record at $A346: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282350-$282353 (code): bank 141: object handler code from $A350, the handler word of the action record at $A346, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A354:
    .byte $56,$A3,$58,$A3,$5E,$A3,$06,$A4
; data region $28235C-$28235D (table): bank 141: object action list at $A358, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $5E,$A4,$67,$A3,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A367
    CMP #$13                    ; A36A
    BNE B141_A37D               ; A36C
    LDA $0592                   ; A36E
    STA $0595                   ; A371
    LDA $0593                   ; A374
    STA $0596                   ; A377
    JSR PlaceObjectAtCell       ; A37A
B141_A37D:
    LDA $0578                   ; A37D
    CMP #$0F                    ; A380
    BCC B141_A3DC               ; A382
    LDA $05D2                   ; A384
    CMP #$13                    ; A387
    BNE B141_A391               ; A389
    LDA #$02                    ; A38B
    JSR SetObjectAction         ; A38D
    RTS                         ; A390
B141_A391:
    JSR CountOpenCellsBelowType2; A391
    LDA $059B                   ; A394
    CMP #$00                    ; A397
    BEQ B141_A3DD               ; A399
    LDA $0868,X                 ; A39B
    CLC                         ; A39E
    ADC $059C                   ; A39F
    STA $059C                   ; A3A2
    LDA $0596                   ; A3A5
    STA $0573                   ; A3A8
    LDA $0595                   ; A3AB
    STA $0574                   ; A3AE
    JSR DrawCellType1           ; A3B1
    LDA $0596                   ; A3B4
    CLC                         ; A3B7
    ADC $059B                   ; A3B8
    STA $0596                   ; A3BB
    LDA $0596                   ; A3BE
    STA $0573                   ; A3C1
    LDA $0595                   ; A3C4
    STA $0574                   ; A3C7
    LDA #$13                    ; A3CA
    STA $0594                   ; A3CC
    JSR WriteGridCell           ; A3CF
    LDA #$02                    ; A3D2
    STA $0AF2,X                 ; A3D4
    LDA #$01                    ; A3D7
    JSR SetObjectAction         ; A3D9
B141_A3DC:
    RTS                         ; A3DC
B141_A3DD:
    LDA $0595                   ; A3DD
    STA $0574                   ; A3E0
    LDA $0596                   ; A3E3
    STA $0573                   ; A3E6
    JSR CheckCellBelowIsTypeDtoF; A3E9
    LDA $05C5                   ; A3EC
    BEQ B141_A3DC               ; A3EF
    LDA $0595                   ; A3F1
    STA $0574                   ; A3F4
    LDA $0596                   ; A3F7
    STA $0573                   ; A3FA
    JSR DrawCellType1           ; A3FD
    LDA #$02                    ; A400
    JSR SetObjectAction         ; A402
    RTS                         ; A405
    .byte $0F,$A4,$10,$01,$00,$00,$00,$00,$11
    LDA $0596                   ; A40F
    STA $0573                   ; A412
    LDA $0595                   ; A415
    STA $0574                   ; A418
    JSR CheckFallingObjectHit   ; A41B
    LDA $0868,X                 ; A41E
    CMP $059C                   ; A421
    BCS B141_A436               ; A424
    LDA #$40                    ; A426
    STA $0D48,X                 ; A428
    LDA #$00                    ; A42B
    STA $0D62,X                 ; A42D
    LDA #$00                    ; A430
    STA $0D7C,X                 ; A432
    RTS                         ; A435
B141_A436:
    JSR StopObjectY             ; A436
    LDA $059C                   ; A439
    STA $0868,X                 ; A43C
    LDA $0596                   ; A43F
    STA $0573                   ; A442
    LDA $0595                   ; A445
    STA $0574                   ; A448
    LDA #$13                    ; A44B
    STA $0594                   ; A44D
    JSR DrawCellBlockA84        ; A450
    LDA #$11                    ; A453
    STA $0F5F                   ; A455
    LDA #$00                    ; A458
    JSR SetObjectAction         ; A45A
    RTS                         ; A45D
    .byte $68
; data region $28245F-$282461 (table): bank 141: object action record at $A45E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $A4,$01,$01,$00,$00,$00,$00
; data region $282466-$282466 (table): bank 141: object action record at $A45E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282468-$28246B (code): bank 141: object handler code from $A468, the handler word of the action record at $A45E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A46C:
    .byte $6E,$A4,$70,$A4,$76,$A4
; data region $282472-$282475 (table): bank 141: object action list at $A470, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $1E,$A5,$76,$A5,$7F,$A4,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A47F
    CMP #$23                    ; A482
    BNE B141_A495               ; A484
    LDA $0592                   ; A486
    STA $0597                   ; A489
    LDA $0593                   ; A48C
    STA $0598                   ; A48F
    JSR PlaceObjectAtCell       ; A492
B141_A495:
    LDA $0578                   ; A495
    CMP #$0F                    ; A498
    BCC B141_A4F4               ; A49A
    LDA $05D2                   ; A49C
    CMP #$23                    ; A49F
    BNE B141_A4A9               ; A4A1
    LDA #$02                    ; A4A3
    JSR SetObjectAction         ; A4A5
    RTS                         ; A4A8
B141_A4A9:
    JSR CountOpenCellsBelowType3; A4A9
    LDA $059D                   ; A4AC
    CMP #$00                    ; A4AF
    BEQ B141_A4F5               ; A4B1
    LDA $0868,X                 ; A4B3
    CLC                         ; A4B6
    ADC $059E                   ; A4B7
    STA $059E                   ; A4BA
    LDA $0598                   ; A4BD
    STA $0573                   ; A4C0
    LDA $0597                   ; A4C3
    STA $0574                   ; A4C6
    JSR DrawCellType1           ; A4C9
    LDA $0598                   ; A4CC
    CLC                         ; A4CF
    ADC $059D                   ; A4D0
    STA $0598                   ; A4D3
    LDA $0598                   ; A4D6
    STA $0573                   ; A4D9
    LDA $0597                   ; A4DC
    STA $0574                   ; A4DF
    LDA #$23                    ; A4E2
    STA $0594                   ; A4E4
    JSR WriteGridCell           ; A4E7
    LDA #$02                    ; A4EA
    STA $0AF2,X                 ; A4EC
    LDA #$01                    ; A4EF
    JSR SetObjectAction         ; A4F1
B141_A4F4:
    RTS                         ; A4F4
B141_A4F5:
    LDA $0597                   ; A4F5
    STA $0574                   ; A4F8
    LDA $0598                   ; A4FB
    STA $0573                   ; A4FE
    JSR CheckCellBelowIsTypeDtoF; A501
    LDA $05C5                   ; A504
    BEQ B141_A4F4               ; A507
    LDA $0597                   ; A509
    .byte $8D,$74
; data region $28250E-$28251D (code): code that decoded code at $A509 (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $05,$AD,$98,$05,$8D,$73,$05,$20,$1D,$B4,$A9,$02,$20,$38,$BF,$60
; data region $28251E-$282521 (table): bank 141: object action record at $A51E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $27,$A5,$10,$01,$00,$00,$00,$00
; data region $282526-$282526 (table): bank 141: object action record at $A51E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $11
; data region $282527-$282575 (code): bank 141: object handler code from $A527, the handler word of the action record at $A51E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$98,$05,$8D,$73,$05,$AD,$97,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$9E,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$9E,$05,$9D,$68,$08
    .byte $AD,$98,$05,$8D,$73,$05,$AD,$97,$05,$8D,$74,$05,$A9,$23,$8D,$94
    .byte $05,$20,$5D,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38,$BF,$60
; data region $282576-$282579 (table): bank 141: object action record at $A576 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $80,$A5,$01,$01,$00,$00,$00,$00
; data region $28257E-$28257E (table): bank 141: object action record at $A576: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282580-$282583 (code): bank 141: object handler code from $A580, the handler word of the action record at $A576, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A584:
    .byte $86,$A5,$88,$A5,$8E,$A5
; data region $28258A-$28258D (table): bank 141: object action list at $A588, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $36,$A6,$8E,$A6,$97,$A5,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A597
    CMP #$33                    ; A59A
    BNE B141_A5AD               ; A59C
    LDA $0592                   ; A59E
    STA $0599                   ; A5A1
    LDA $0593                   ; A5A4
    STA $059A                   ; A5A7
    JSR PlaceObjectAtCell       ; A5AA
B141_A5AD:
    LDA $0578                   ; A5AD
    CMP #$0F                    ; A5B0
    BCC B141_A60C               ; A5B2
    LDA $05D2                   ; A5B4
    CMP #$33                    ; A5B7
    BNE B141_A5C1               ; A5B9
    LDA #$02                    ; A5BB
    JSR SetObjectAction         ; A5BD
    RTS                         ; A5C0
B141_A5C1:
    JSR CountOpenCellsBelowType4; A5C1
    LDA $059F                   ; A5C4
    CMP #$00                    ; A5C7
    BEQ B141_A60D               ; A5C9
    LDA $0868,X                 ; A5CB
    CLC                         ; A5CE
    ADC $05A0                   ; A5CF
    STA $05A0                   ; A5D2
    LDA $059A                   ; A5D5
    STA $0573                   ; A5D8
    LDA $0599                   ; A5DB
    STA $0574                   ; A5DE
    JSR DrawCellType1           ; A5E1
    LDA $059A                   ; A5E4
    CLC                         ; A5E7
    ADC $059F                   ; A5E8
    STA $059A                   ; A5EB
    LDA $059A                   ; A5EE
    STA $0573                   ; A5F1
    .byte $AD
; data region $2825F5-$28260B (code): code that decoded code at $A5F1 (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $99,$05,$8D,$74,$05,$A9,$33,$8D,$94,$05,$20,$4E,$B8,$A9,$02,$9D
    .byte $F2,$0A,$A9,$01,$20,$38,$BF
B141_A60C:
    RTS                         ; A60C
B141_A60D:
    LDA $0599                   ; A60D
    STA $0574                   ; A610
    LDA $059A                   ; A613
    STA $0573                   ; A616
    JSR CheckCellBelowIsTypeDtoF; A619
    LDA $05C5                   ; A61C
    BEQ B141_A60C               ; A61F
    LDA $0599                   ; A621
    STA $0574                   ; A624
    LDA $059A                   ; A627
    STA $0573                   ; A62A
    JSR DrawCellType1           ; A62D
    LDA #$02                    ; A630
; data region $282632-$282635 (code): code that decoded code at $A630 (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $20,$38,$BF,$60
; data region $282636-$282639 (table): bank 141: object action record at $A636 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $3F,$A6,$10,$01,$00,$00,$00,$00
; data region $28263E-$28263E (table): bank 141: object action record at $A636: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $11
; data region $28263F-$28268D (code): bank 141: object handler code from $A63F, the handler word of the action record at $A636, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$9A,$05,$8D,$73,$05,$AD,$99,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$A0,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$A0,$05,$9D,$68,$08
    .byte $AD,$9A,$05,$8D,$73,$05,$AD,$99,$05,$8D,$74,$05,$A9,$33,$8D,$94
    .byte $05,$20,$5D,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38,$BF,$60
; data region $28268E-$282691 (table): bank 141: object action record at $A68E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $98,$A6,$01,$01,$00,$00,$00,$00
; data region $282696-$282696 (table): bank 141: object action record at $A68E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282698-$28269B (code): bank 141: object handler code from $A698, the handler word of the action record at $A68E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A69C:
    .byte $9E,$A6,$A0,$A6,$A6,$A6
; data region $2826A2-$2826A5 (table): bank 141: object action list at $A6A0, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $5D,$A7,$F7,$A7,$AF,$A6,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A6AF
    CMP #$04                    ; A6B2
    BNE B141_A6C5               ; A6B4
    LDA $0592                   ; A6B6
    STA $058C                   ; A6B9
    LDA $0593                   ; A6BC
    STA $058D                   ; A6BF
    JSR PlaceObjectAtCell       ; A6C2
B141_A6C5:
    LDA $0578                   ; A6C5
    CMP #$0F                    ; A6C8
    BCC B141_A733               ; A6CA
    LDA $05D4                   ; A6CC
    CMP #$04                    ; A6CF
    BNE B141_A6D9               ; A6D1
    LDA #$02                    ; A6D3
    JSR SetObjectAction         ; A6D5
    RTS                         ; A6D8
B141_A6D9:
    LDA $058D                   ; A6D9
    STA $0573                   ; A6DC
    LDA $058C                   ; A6DF
    STA $0574                   ; A6E2
    JSR CheckFallingObjectHit   ; A6E5
    JSR CountOpenCellsBelowType5; A6E8
    LDA $058E                   ; A6EB
    CMP #$00                    ; A6EE
    BEQ B141_A734               ; A6F0
    LDA $0868,X                 ; A6F2
    CLC                         ; A6F5
    ADC $058F                   ; A6F6
    STA $058F                   ; A6F9
    LDA $058D                   ; A6FC
    STA $0573                   ; A6FF
    LDA $058C                   ; A702
    STA $0574                   ; A705
    JSR DrawCellType1           ; A708
    LDA $058D                   ; A70B
    CLC                         ; A70E
    ADC $058E                   ; A70F
    STA $058D                   ; A712
    LDA $058D                   ; A715
    STA $0573                   ; A718
    LDA $058C                   ; A71B
    STA $0574                   ; A71E
    LDA #$04                    ; A721
    STA $0594                   ; A723
    JSR WriteGridCell           ; A726
    LDA #$03                    ; A729
    STA $0AF2,X                 ; A72B
    LDA #$01                    ; A72E
    JSR SetObjectAction         ; A730
B141_A733:
    RTS                         ; A733
B141_A734:
    LDA $058C                   ; A734
    STA $0574                   ; A737
    LDA $058D                   ; A73A
    STA $0573                   ; A73D
    JSR CheckCellBelowIsTypeDtoF; A740
    LDA $05C5                   ; A743
    BEQ B141_A733               ; A746
    LDA $058C                   ; A748
    STA $0574                   ; A74B
    LDA $058D                   ; A74E
    STA $0573                   ; A751
    JSR DrawCellType1           ; A754
    LDA #$02                    ; A757
    JSR SetObjectAction         ; A759
    RTS                         ; A75C
; data region $28275D-$282760 (table): bank 141: object action record at $A75D (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $66,$A7,$10,$01,$00,$00,$00,$00
; data region $282765-$282765 (table): bank 141: object action record at $A75D: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
; data region $282766-$2827F6 (code): bank 141: object handler code from $A766, the handler word of the action record at $A75D, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$8D,$05,$8D,$73,$05,$AD,$8C,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$8F,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$8D,$05,$8D,$73,$05
    .byte $AD,$8C,$05,$8D,$74,$05,$AD,$7C,$05,$0A,$A8,$B9,$22,$BF,$CD,$74
    .byte $05,$D0,$29,$B9,$23,$BF,$CD,$73,$05,$D0,$21,$AD,$CD,$05,$F0,$1B
    .byte $CE,$CD,$05,$A9,$11,$8D,$94,$05,$20,$4E,$B8,$20,$C1,$BD,$20,$EB
    .byte $BD,$A9,$12,$8D,$5F,$0F,$A9,$02,$20,$38,$BF,$60,$AD,$8F,$05,$9D
    .byte $68,$08,$AD,$8D,$05,$8D,$73,$05,$AD,$8C,$05,$8D,$74,$05,$A9,$04
    .byte $8D,$94,$05,$20,$93,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38,$BF
    .byte $60
; data region $2827F7-$2827FA (table): bank 141: object action record at $A7F7 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $01,$A8,$01,$01,$00,$00,$00,$00
; data region $2827FF-$2827FF (table): bank 141: object action record at $A7F7: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282801-$282804 (code): bank 141: object handler code from $A801, the handler word of the action record at $A7F7, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A805:
    .byte $07,$A8,$09,$A8,$0F,$A8
; data region $28280B-$28280E (table): bank 141: object action list at $A809, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $C6,$A8,$60,$A9,$18,$A8,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A818
    CMP #$14                    ; A81B
    BNE B141_A82E               ; A81D
    LDA $0592                   ; A81F
    STA $05A8                   ; A822
    LDA $0593                   ; A825
    STA $05A9                   ; A828
    JSR PlaceObjectAtCell       ; A82B
B141_A82E:
    LDA $0578                   ; A82E
    CMP #$0F                    ; A831
    BCC B141_A89C               ; A833
    LDA $05D4                   ; A835
    CMP #$14                    ; A838
    BNE B141_A842               ; A83A
    LDA #$02                    ; A83C
    JSR SetObjectAction         ; A83E
    RTS                         ; A841
B141_A842:
    LDA $05A9                   ; A842
    STA $0573                   ; A845
    LDA $05A8                   ; A848
    STA $0574                   ; A84B
    JSR CheckFallingObjectHit   ; A84E
    JSR CountOpenCellsBelowType6; A851
    LDA $05AA                   ; A854
    CMP #$00                    ; A857
    BEQ B141_A89D               ; A859
    LDA $0868,X                 ; A85B
    CLC                         ; A85E
    ADC $05AB                   ; A85F
    STA $05AB                   ; A862
    LDA $05A9                   ; A865
    STA $0573                   ; A868
    LDA $05A8                   ; A86B
    STA $0574                   ; A86E
    JSR DrawCellType1           ; A871
    LDA $05A9                   ; A874
    CLC                         ; A877
    ADC $05AA                   ; A878
    STA $05A9                   ; A87B
    LDA $05A9                   ; A87E
    STA $0573                   ; A881
    LDA $05A8                   ; A884
    STA $0574                   ; A887
    LDA #$14                    ; A88A
    STA $0594                   ; A88C
    JSR WriteGridCell           ; A88F
    LDA #$03                    ; A892
    STA $0AF2,X                 ; A894
    LDA #$01                    ; A897
    JSR SetObjectAction         ; A899
B141_A89C:
    RTS                         ; A89C
B141_A89D:
    LDA $05A8                   ; A89D
    STA $0574                   ; A8A0
    LDA $05A9                   ; A8A3
    STA $0573                   ; A8A6
    JSR CheckCellBelowIsTypeDtoF; A8A9
    LDA $05C5                   ; A8AC
    BEQ B141_A89C               ; A8AF
    LDA $05A8                   ; A8B1
    STA $0574                   ; A8B4
    LDA $05A9                   ; A8B7
    STA $0573                   ; A8BA
    JSR DrawCellType1           ; A8BD
    LDA #$02                    ; A8C0
    JSR SetObjectAction         ; A8C2
    RTS                         ; A8C5
; data region $2828C6-$2828C9 (table): bank 141: object action record at $A8C6 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $CF,$A8,$10,$01,$00,$00,$00,$00
; data region $2828CE-$2828CE (table): bank 141: object action record at $A8C6: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24,$AD,$A9,$05,$8D,$73,$05,$AD,$A8,$05,$8D,$74,$05,$20,$2E,$BB
    .byte $BD,$68,$08,$CD,$AB,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D
    .byte $62,$0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$A9,$05,$8D,$73
    .byte $05,$AD,$A8,$05,$8D,$74,$05,$AD,$7C,$05,$0A,$A8,$B9,$22,$BF,$CD
    .byte $74,$05,$D0,$29,$B9,$23,$BF,$CD,$73,$05,$D0,$21,$AD,$CD,$05,$F0
    .byte $1B,$CE,$CD,$05,$A9,$11,$8D,$94,$05,$20,$4E,$B8,$20,$C1,$BD,$20
    .byte $EB,$BD,$A9,$12,$8D,$5F,$0F,$A9,$02,$20,$38,$BF,$60,$AD,$AB,$05
    .byte $9D,$68,$08,$AD,$A9,$05,$8D,$73,$05,$AD,$A8,$05,$8D,$74,$05,$A9
    .byte $14,$8D,$94,$05,$20,$93,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38
    .byte $BF,$60
; data region $282960-$282963 (table): bank 141: object action record at $A960 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $6A,$A9,$01,$01,$00,$00,$00,$00
; data region $282968-$282968 (table): bank 141: object action record at $A960: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $28296A-$28296D (code): bank 141: object handler code from $A96A, the handler word of the action record at $A960, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_A96E:
    .byte $70,$A9,$72,$A9,$78,$A9
; data region $282974-$282977 (table): bank 141: object action list at $A972, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $2F,$AA,$C9,$AA,$81,$A9,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; A981
    CMP #$24                    ; A984
    BNE B141_A997               ; A986
    LDA $0592                   ; A988
    STA $05AC                   ; A98B
    LDA $0593                   ; A98E
    STA $05AD                   ; A991
    JSR PlaceObjectAtCell       ; A994
B141_A997:
    LDA $0578                   ; A997
    CMP #$0F                    ; A99A
    BCC B141_AA05               ; A99C
    LDA $05D4                   ; A99E
    CMP #$24                    ; A9A1
    BNE B141_A9AB               ; A9A3
    LDA #$02                    ; A9A5
    JSR SetObjectAction         ; A9A7
    RTS                         ; A9AA
B141_A9AB:
    LDA $05AD                   ; A9AB
    STA $0573                   ; A9AE
    LDA $05AC                   ; A9B1
    STA $0574                   ; A9B4
    JSR CheckFallingObjectHit   ; A9B7
    JSR CountOpenCellsBelowType7; A9BA
    LDA $05AE                   ; A9BD
    CMP #$00                    ; A9C0
    BEQ B141_AA06               ; A9C2
    LDA $0868,X                 ; A9C4
    CLC                         ; A9C7
    ADC $05AF                   ; A9C8
    STA $05AF                   ; A9CB
    LDA $05AD                   ; A9CE
    STA $0573                   ; A9D1
    LDA $05AC                   ; A9D4
    STA $0574                   ; A9D7
    JSR DrawCellType1           ; A9DA
    LDA $05AD                   ; A9DD
    CLC                         ; A9E0
    ADC $05AE                   ; A9E1
    STA $05AD                   ; A9E4
    LDA $05AD                   ; A9E7
    STA $0573                   ; A9EA
    LDA $05AC                   ; A9ED
    STA $0574                   ; A9F0
    LDA #$24                    ; A9F3
    STA $0594                   ; A9F5
    JSR WriteGridCell           ; A9F8
    LDA #$03                    ; A9FB
    STA $0AF2,X                 ; A9FD
    .byte $A9
; data region $282A01-$282A04 (code): code that decoded code at $A9FD (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $01,$20,$38,$BF
B141_AA05:
    RTS                         ; AA05
B141_AA06:
    LDA $05AC                   ; AA06
    STA $0574                   ; AA09
    LDA $05AD                   ; AA0C
    STA $0573                   ; AA0F
    JSR CheckCellBelowIsTypeDtoF; AA12
    LDA $05C5                   ; AA15
    BEQ B141_AA05               ; AA18
    LDA $05AC                   ; AA1A
    STA $0574                   ; AA1D
    LDA $05AD                   ; AA20
    STA $0573                   ; AA23
    JSR DrawCellType1           ; AA26
    LDA #$02                    ; AA29
    JSR SetObjectAction         ; AA2B
    RTS                         ; AA2E
; data region $282A2F-$282A32 (table): bank 141: object action record at $AA2F (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $38,$AA,$10,$01,$00,$00,$00,$00
; data region $282A37-$282A37 (table): bank 141: object action record at $AA2F: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
; data region $282A38-$282AC8 (code): bank 141: object handler code from $AA38, the handler word of the action record at $AA2F, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$AD,$05,$8D,$73,$05,$AD,$AC,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$AF,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$AD,$05,$8D,$73,$05
    .byte $AD,$AC,$05,$8D,$74,$05,$AD,$7C,$05,$0A,$A8,$B9,$22,$BF,$CD,$74
    .byte $05,$D0,$29,$B9,$23,$BF,$CD,$73,$05,$D0,$21,$AD,$CD,$05,$F0,$1B
    .byte $CE,$CD,$05,$A9,$11,$8D,$94,$05,$20,$4E,$B8,$20,$C1,$BD,$20,$EB
    .byte $BD,$A9,$12,$8D,$5F,$0F,$A9,$02,$20,$38,$BF,$60,$AD,$AF,$05,$9D
    .byte $68,$08,$AD,$AD,$05,$8D,$73,$05,$AD,$AC,$05,$8D,$74,$05,$A9,$24
    .byte $8D,$94,$05,$20,$93,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38,$BF
    .byte $60
; data region $282AC9-$282ACC (table): bank 141: object action record at $AAC9 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $D3,$AA,$01,$01,$00,$00,$00,$00
; data region $282AD1-$282AD1 (table): bank 141: object action record at $AAC9: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282AD3-$282AD6 (code): bank 141: object handler code from $AAD3, the handler word of the action record at $AAC9, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_AAD7:
    .byte $D9,$AA,$DB,$AA,$E1,$AA
; data region $282ADD-$282AE0 (table): bank 141: object action list at $AADB, 3 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $98,$AB,$32,$AC,$EA,$AA,$10,$01,$00,$00,$00,$00,$FF
    LDA $0586                   ; AAEA
    CMP #$34                    ; AAED
    BNE B141_AB00               ; AAEF
    LDA $0592                   ; AAF1
    STA $05B0                   ; AAF4
    LDA $0593                   ; AAF7
    STA $05B1                   ; AAFA
    JSR PlaceObjectAtCell       ; AAFD
B141_AB00:
    LDA $0578                   ; AB00
    CMP #$0F                    ; AB03
    BCC B141_AB6E               ; AB05
    LDA $05D4                   ; AB07
    CMP #$34                    ; AB0A
    BNE B141_AB14               ; AB0C
    LDA #$02                    ; AB0E
    JSR SetObjectAction         ; AB10
    RTS                         ; AB13
B141_AB14:
    LDA $05B1                   ; AB14
    STA $0573                   ; AB17
    LDA $05B0                   ; AB1A
    STA $0574                   ; AB1D
    JSR CheckFallingObjectHit   ; AB20
    JSR CountOpenCellsBelowType8; AB23
    LDA $05B2                   ; AB26
    CMP #$00                    ; AB29
    BEQ B141_AB6F               ; AB2B
    LDA $0868,X                 ; AB2D
    CLC                         ; AB30
    ADC $05B3                   ; AB31
    STA $05B3                   ; AB34
    LDA $05B1                   ; AB37
    STA $0573                   ; AB3A
    LDA $05B0                   ; AB3D
    STA $0574                   ; AB40
    JSR DrawCellType1           ; AB43
    LDA $05B1                   ; AB46
    CLC                         ; AB49
    ADC $05B2                   ; AB4A
    STA $05B1                   ; AB4D
    LDA $05B1                   ; AB50
    STA $0573                   ; AB53
    LDA $05B0                   ; AB56
    STA $0574                   ; AB59
    LDA #$34                    ; AB5C
    STA $0594                   ; AB5E
    JSR WriteGridCell           ; AB61
    LDA #$03                    ; AB64
    STA $0AF2,X                 ; AB66
    LDA #$01                    ; AB69
    JSR SetObjectAction         ; AB6B
B141_AB6E:
    RTS                         ; AB6E
B141_AB6F:
    LDA $05B0                   ; AB6F
    STA $0574                   ; AB72
    LDA $05B1                   ; AB75
    STA $0573                   ; AB78
    JSR CheckCellBelowIsTypeDtoF; AB7B
    LDA $05C5                   ; AB7E
    BEQ B141_AB6E               ; AB81
    LDA $05B0                   ; AB83
    STA $0574                   ; AB86
    LDA $05B1                   ; AB89
    STA $0573                   ; AB8C
    JSR DrawCellType1           ; AB8F
    LDA #$02                    ; AB92
    JSR SetObjectAction         ; AB94
    RTS                         ; AB97
; data region $282B98-$282B9B (table): bank 141: object action record at $AB98 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $A1,$AB,$10,$01,$00,$00,$00,$00
; data region $282BA0-$282BA0 (table): bank 141: object action record at $AB98: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $24
; data region $282BA1-$282C31 (code): bank 141: object handler code from $ABA1, the handler word of the action record at $AB98, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E; single stray data read at $AC08 (no reader known; a dummy read)
    .byte $AD,$B1,$05,$8D,$73,$05,$AD,$B0,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$B3,$05,$B0,$10,$A9,$40,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$B1,$05,$8D,$73,$05
    .byte $AD,$B0,$05,$8D,$74,$05,$AD,$7C,$05,$0A,$A8,$B9,$22,$BF,$CD,$74
    .byte $05,$D0,$29,$B9,$23,$BF,$CD,$73,$05,$D0,$21,$AD,$CD,$05,$F0,$1B
    .byte $CE,$CD,$05,$A9,$11,$8D,$94,$05,$20,$4E,$B8,$20,$C1,$BD,$20,$EB
    .byte $BD,$A9,$12,$8D,$5F,$0F,$A9,$02,$20,$38,$BF,$60,$AD,$B3,$05,$9D
    .byte $68,$08,$AD,$B1,$05,$8D,$73,$05,$AD,$B0,$05,$8D,$74,$05,$A9,$34
    .byte $8D,$94,$05,$20,$93,$B3,$A9,$11,$8D,$5F,$0F,$A9,$00,$20,$38,$BF
    .byte $60
; data region $282C32-$282C35 (table): bank 141: object action record at $AC32 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $3C,$AC,$01,$01,$00,$00,$00,$00
; data region $282C3A-$282C3A (table): bank 141: object action record at $AC32: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282C3C-$282C3F (code): bank 141: object handler code from $AC3C, the handler word of the action record at $AC32, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $20,$56,$BE,$60
B141_AC40:
    .byte $42,$AC,$44,$AC,$4A,$AC,$69,$AC,$83,$AC,$54,$AC,$15,$02,$00,$00
    .byte $00,$00,$0E,$FF
    INC $0584                   ; AC54
    LDA $0584                   ; AC57
    CMP #$60                    ; AC5A
    BCC B141_AC68               ; AC5C
    LDA #$01                    ; AC5E
    JSR SetObjectAction         ; AC60
    LDA #$00                    ; AC63
    STA $0584                   ; AC65
B141_AC68:
    RTS                         ; AC68
    .byte $73,$AC,$30,$02,$00,$00,$00,$00,$0F,$FF
    INC $0584                   ; AC73
    LDA $0584                   ; AC76
    CMP #$60                    ; AC79
    BCC B141_AC82               ; AC7B
    LDA #$02                    ; AC7D
    JSR SetObjectAction         ; AC7F
B141_AC82:
    RTS                         ; AC82
    .byte $8C,$AC,$20,$01,$00,$00,$00,$00,$FF
    LDA #$01                    ; AC8C
    STA $0585                   ; AC8E
    RTS                         ; AC91
B141_AC92:
    .byte $94,$AC,$96,$AC,$9E,$AC,$DE,$AC
; data region $282C9A-$282C9D (table): bank 141: object action list at $AC96, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $18,$AD,$38,$AD,$A9,$AC,$05,$02,$00,$00,$00,$00,$14,$15
B141_ACA8:
    RTS                         ; ACA8
    LDA $0585                   ; ACA9
    BEQ B141_ACA8               ; ACAC
    LDA #$00                    ; ACAE
    STA $05D1                   ; ACB0
    JSR CheckHitClearSideCells  ; ACB3
    LDA $0868,X                 ; ACB6
    CMP $057D                   ; ACB9
    BCC B141_ACCE               ; ACBC
    LDA #$00                    ; ACBE
    STA $09BA,X                 ; ACC0
    LDA #$FF                    ; ACC3
    STA $09D4,X                 ; ACC5
    LDA #$FF                    ; ACC8
    STA $09EE,X                 ; ACCA
    RTS                         ; ACCD
B141_ACCE:
    LDA #$01                    ; ACCE
    STA $081A,X                 ; ACD0
    LDA $0A56,X                 ; ACD3
    AND #$8F                    ; ACD6
    ORA #$B0                    ; ACD8
    STA $0A56,X                 ; ACDA
    RTS                         ; ACDD
    .byte $E8,$AC,$05,$02,$00,$00,$00,$00,$12,$13
    LDA #$00                    ; ACE8
    STA $05D1                   ; ACEA
    JSR CheckHitClearSideCells  ; ACED
    LDA $0868,X                 ; ACF0
    CMP $057E                   ; ACF3
    BCS B141_AD08               ; ACF6
    LDA #$00                    ; ACF8
    STA $09BA,X                 ; ACFA
    LDA #$01                    ; ACFD
    STA $09D4,X                 ; ACFF
    LDA #$00                    ; AD02
    STA $09EE,X                 ; AD04
    RTS                         ; AD07
B141_AD08:
    LDA #$00                    ; AD08
    STA $081A,X                 ; AD0A
    LDA $0A56,X                 ; AD0D
    AND #$8F                    ; AD10
    ORA #$B0                    ; AD12
    STA $0A56,X                 ; AD14
    RTS                         ; AD17
    .byte $22
; data region $282D19-$282D1B (table): bank 141: object action record at $AD18 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $AD,$10,$02,$00,$00,$00,$00
; data region $282D20-$282D21 (table): bank 141: object action record at $AD18: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $16,$17
; data region $282D22-$282D37 (code): bank 141: object handler code from $AD22, the handler word of the action record at $AD18, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$16,$8D,$5F,$0F,$A9,$00,$8D,$D0,$05,$20,$E3,$ED,$F0,$01,$60
    .byte $A9,$03,$20,$38,$BF,$60
; data region $282D38-$282D3B (table): bank 141: object action record at $AD38 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $42,$AD,$01,$01,$00,$00,$00,$00
; data region $282D40-$282D40 (table): bank 141: object action record at $AD38: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $282D42-$282D47 (code): bank 141: object handler code from $AD42, the handler word of the action record at $AD38, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$00,$9D,$F2,$0A,$60
B141_AD48:
    .byte $4A,$AD,$4C,$AD,$54,$AD
; data region $282D4E-$282D53 (table): bank 141: object action list at $AD4C, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $89,$AF,$69,$AF,$89,$AF,$69,$AD,$05,$03,$00,$00,$00,$00
B141_AD5C:
    .byte $18,$19,$1A
B141_AD5F:
    .byte $1B,$1C,$1D,$1E,$1F,$1E
B141_AD65:
    .byte $20,$21,$20
B141_AD68:
    RTS                         ; AD68
    LDA $0585                   ; AD69
    BEQ B141_AD68               ; AD6C
    LDA #$01                    ; AD6E
    STA $05D1                   ; AD70
    JSR CheckHitClearSideCells  ; AD73
    LDA $05CA                   ; AD76
    CMP #$1F                    ; AD79
    BCS B141_AD80               ; AD7B
    JMP ContinueTypeCStep       ; AD7D
B141_AD80:
    LDA $05C7                   ; AD80
    STA $05C9                   ; AD83
    LDA $05C6                   ; AD86
    STA $05C8                   ; AD89
    LDA $05CB                   ; AD8C
    CMP #$01                    ; AD8F
    BNE B141_AD96               ; AD91
    JMP B141_AED0               ; AD93
B141_AD96:
    CMP #$02                    ; AD96
    BNE B141_AD9D               ; AD98
    JMP B141_AE33               ; AD9A
B141_AD9D:
    LDA $05CB                   ; AD9D
    CMP #$04                    ; ADA0
    BNE B141_ADA7               ; ADA2
    JMP B141_ADED               ; ADA4
B141_ADA7:
    CMP #$08                    ; ADA7
    BNE B141_ADAE               ; ADA9
    JMP B141_ADAF               ; ADAB
B141_ADAE:
    RTS                         ; ADAE
B141_ADAF:
    DEC $05C9                   ; ADAF
    LDA $05C9                   ; ADB2
    STA $0573                   ; ADB5
    LDA $05C8                   ; ADB8
    STA $0574                   ; ADBB
    JSR ReadGridCell            ; ADBE
    LDA $0577                   ; ADC1
    CMP #$01                    ; ADC4
    BNE B141_ADE6               ; ADC6
    JSR StartTypeCStepUp        ; ADC8
SetTypeCMovingUp:
; type C object: animation $AD65, StopObjectX, Y speed -1/2 ($80/$FF/$FF)
    LDA #<B141_AD65             ; ADCB
    STA $0B40,X                 ; ADCD
    LDA #>B141_AD65             ; ADD0
    STA $0B5A,X                 ; ADD2
    JSR StopObjectX             ; ADD5
    LDA #$80                    ; ADD8
    STA $09BA,X                 ; ADDA
    LDA #$FF                    ; ADDD
    STA $09D4,X                 ; ADDF
    STA $09EE,X                 ; ADE2
    RTS                         ; ADE5
B141_ADE6:
    JSR StopObjectSaveTypeCCell ; ADE6
    JSR ChooseTypeCChaseDirection; ADE9
    RTS                         ; ADEC
B141_ADED:
    INC $05C9                   ; ADED
    LDA $05C9                   ; ADF0
    STA $0573                   ; ADF3
    LDA $05C8                   ; ADF6
    STA $0574                   ; ADF9
    JSR ReadGridCell            ; ADFC
    LDA $0577                   ; ADFF
    CMP #$01                    ; AE02
    BNE B141_AE2C               ; AE04
    LDA $05C7                   ; AE06
    CMP $057A                   ; AE09
    BEQ B141_AE2C               ; AE0C
    JSR StartTypeCStepDown      ; AE0E
SetTypeCMovingDown:
; animation $AD62, StopObjectX, Y speed +1/2
    LDA #$62                    ; AE11
    STA $0B40,X                 ; AE13
    LDA #$AD                    ; AE16
    STA $0B5A,X                 ; AE18
    JSR StopObjectX             ; AE1B
    LDA #$80                    ; AE1E
    STA $09BA,X                 ; AE20
    LDA #$00                    ; AE23
    STA $09D4,X                 ; AE25
    STA $09EE,X                 ; AE28
    RTS                         ; AE2B
B141_AE2C:
    JSR StopObjectSaveTypeCCell ; AE2C
    JSR ChooseTypeCChaseDirection; AE2F
    RTS                         ; AE32
B141_AE33:
    DEC $05C8                   ; AE33
    JSR LoadSavedTypeCCell      ; AE36
    JSR ReadGridCell            ; AE39
    LDA $0577                   ; AE3C
    CMP #$01                    ; AE3F
    BNE B141_AE69               ; AE41
    LDA $05C6                   ; AE43
    CMP $057B                   ; AE46
    BEQ B141_AE69               ; AE49
    JSR StartTypeCStepLeft      ; AE4B
SetTypeCMovingLeft:
; animation $AD5C, StopObjectY, X speed -1/2
    LDA #<B141_AD5C             ; AE4E
    STA $0B40,X                 ; AE50
    LDA #>B141_AD5C             ; AE53
    STA $0B5A,X                 ; AE55
    JSR StopObjectY             ; AE58
    LDA #$80                    ; AE5B
    STA $0A08,X                 ; AE5D
    LDA #$FF                    ; AE60
    STA $0A22,X                 ; AE62
    STA $0A3C,X                 ; AE65
    RTS                         ; AE68
B141_AE69:
    LDA $5010                   ; AE69
    LDA $0577                   ; AE6C
    AND #$0F                    ; AE6F
    CMP #$03                    ; AE71
    BEQ B141_AE7D               ; AE73
    CMP #$06                    ; AE75
    BEQ B141_AE7D               ; AE77
    CMP #$04                    ; AE79
    BNE B141_AEC9               ; AE7B
B141_AE7D:
    INC $05C8                   ; AE7D
    INC $05C8                   ; AE80
    JSR LoadSavedTypeCCell      ; AE83
    JSR ReadGridCell            ; AE86
    LDA $0577                   ; AE89
    CMP #$01                    ; AE8C
    BNE B141_AE96               ; AE8E
    JSR StopObjectSaveTypeCCell ; AE90
    JMP B141_AED0               ; AE93
B141_AE96:
    DEC $05C8                   ; AE96
    DEC $05C9                   ; AE99
    JSR LoadSavedTypeCCell      ; AE9C
    JSR ReadGridCell            ; AE9F
    LDA $0577                   ; AEA2
    CMP #$01                    ; AEA5
    BNE B141_AEAF               ; AEA7
    JSR StopObjectSaveTypeCCell ; AEA9
    JMP B141_ADAF               ; AEAC
B141_AEAF:
    INC $05C9                   ; AEAF
    INC $05C9                   ; AEB2
    JSR LoadSavedTypeCCell      ; AEB5
    JSR ReadGridCell            ; AEB8
    LDA $0577                   ; AEBB
    CMP #$01                    ; AEBE
    BNE B141_AEC8               ; AEC0
    JSR StopObjectSaveTypeCCell ; AEC2
    JMP B141_ADED               ; AEC5
B141_AEC8:
    RTS                         ; AEC8
B141_AEC9:
    JSR StopObjectSaveTypeCCell ; AEC9
    JSR ChooseTypeCVerticalDirection; AECC
    RTS                         ; AECF
B141_AED0:
    INC $05C8                   ; AED0
    JSR LoadSavedTypeCCell      ; AED3
    JSR ReadGridCell            ; AED6
    LDA $0577                   ; AED9
    CMP #$01                    ; AEDC
    BNE B141_AF08               ; AEDE
    LDA $05C6                   ; AEE0
    CMP $057B                   ; AEE3
    BEQ B141_AF08               ; AEE6
    JSR StartTypeCStepRight     ; AEE8
SetTypeCMovingRight:
; animation $AD5F, StopObjectY, X speed +1/2
    LDA #<B141_AD5F             ; AEEB
    STA $0B40,X                 ; AEED
    LDA #>B141_AD5F             ; AEF0
    STA $0B5A,X                 ; AEF2
    JSR StopObjectY             ; AEF5
    LDA #$80                    ; AEF8
    STA $0A08,X                 ; AEFA
    LDA #$00                    ; AEFD
    STA $0A22,X                 ; AEFF
    LDA #$00                    ; AF02
    STA $0A3C,X                 ; AF04
    RTS                         ; AF07
B141_AF08:
    LDA $0577                   ; AF08
    AND #$0F                    ; AF0B
    CMP #$03                    ; AF0D
    BEQ B141_AF19               ; AF0F
    CMP #$06                    ; AF11
    .byte $F0
; data region $282F14-$282F18 (code): code reached by the fall-through of the instruction at $AF11 (bank 141) (decoded code) at $AF13; not decoded by disasm.py; single stray data read at $AF13 (no reader known; a dummy read)
    .byte $04,$C9,$04,$D0,$49
B141_AF19:
    DEC $05C8                   ; AF19
    DEC $05C9                   ; AF1C
    JSR LoadSavedTypeCCell      ; AF1F
    JSR ReadGridCell            ; AF22
    LDA $0577                   ; AF25
    CMP #$01                    ; AF28
    BNE B141_AF32               ; AF2A
    JSR StopObjectSaveTypeCCell ; AF2C
    JMP B141_ADAF               ; AF2F
B141_AF32:
    DEC $05C8                   ; AF32
    INC $05C9                   ; AF35
    JSR LoadSavedTypeCCell      ; AF38
    JSR ReadGridCell            ; AF3B
    LDA $0577                   ; AF3E
    CMP #$01                    ; AF41
    BNE B141_AF4B               ; AF43
    JSR StopObjectSaveTypeCCell ; AF45
    JMP B141_ADAF               ; AF48
B141_AF4B:
    INC $05C8                   ; AF4B
    JSR LoadSavedTypeCCell      ; AF4E
    JSR ReadGridCell            ; AF51
    LDA $0577                   ; AF54
    CMP #$01                    ; AF57
    BNE B141_AF61               ; AF59
    JSR StopObjectSaveTypeCCell ; AF5B
    JMP B141_ADED               ; AF5E
B141_AF61:
    RTS                         ; AF61
; data region $282F62-$282F68 (code): code reached by the fall-through of the instruction at $AF11 (bank 141) (decoded code) at $AF13; not decoded by disasm.py; single stray data read at $AF13 (no reader known; a dummy read)
    .byte $20,$7D,$BF,$20,$D9,$BE,$60
; data region $282F69-$282F6C (table): bank 141: object action record at $AF69 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $73,$AF,$10,$02,$00,$00,$00,$00
; data region $282F71-$282F72 (table): bank 141: object action record at $AF69: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
; data region $282F73-$282F88 (code): bank 141: object handler code from $AF73, the handler word of the action record at $AF69, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$16,$8D,$5F,$0F,$A9,$00,$8D,$D0,$05,$20,$E3,$ED,$F0,$01,$60
    .byte $A9,$03,$20,$38,$BF,$60
; data region $282F89-$282F8C (table): bank 141: object action record at $AF89 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $92,$AF,$05,$01,$00,$00,$00,$00
; data region $282F91-$282F91 (table): bank 141: object action record at $AF89: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $282F92-$282F97 (code): bank 141: object handler code from $AF92, the handler word of the action record at $AF89, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$00,$9D,$F2,$0A,$60
B141_AF98:
    .byte $9A,$AF,$9C,$AF,$A4,$AF
; data region $282F9E-$282FA3 (table): bank 141: object action list at $AF9C, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $14,$B0,$6C,$B0,$9B,$B0,$AD,$AF,$60,$01,$00,$00,$00,$00,$FF
    LDA $05CC                   ; AFAD
    CMP #$06                    ; AFB0
    BNE B141_AFC9               ; AFB2
    LDA $05B8                   ; AFB4
    STA $0573                   ; AFB7
    LDA $05B7                   ; AFBA
    STA $0574                   ; AFBD
    JSR DrawCellType1           ; AFC0
    LDA #$02                    ; AFC3
    JSR SetObjectAction         ; AFC5
    RTS                         ; AFC8
B141_AFC9:
    LDA $0586                   ; AFC9
    CMP #$06                    ; AFCC
    BNE B141_AFDF               ; AFCE
    LDA $0592                   ; AFD0
    STA $05B7                   ; AFD3
    LDA $0593                   ; AFD6
    STA $05B8                   ; AFD9
    JSR PlaceObjectAtCell       ; AFDC
B141_AFDF:
    LDA $0578                   ; AFDF
    CMP #$0F                    ; AFE2
    BCC B141_B013               ; AFE4
    JSR CountOpenCellsBelowTypeD; AFE6
    LDA $05B9                   ; AFE9
    CMP #$00                    ; AFEC
    BEQ B141_B013               ; AFEE
    LDA $0868,X                 ; AFF0
    CLC                         ; AFF3
    ADC $05BA                   ; AFF4
    STA $05BA                   ; AFF7
    LDA $05B8                   ; AFFA
    STA $0573                   ; AFFD
    LDA $05B7                   ; B000
    STA $0574                   ; B003
    JSR DrawCellType1           ; B006
    LDA #$09                    ; B009
    STA $0AF2,X                 ; B00B
    LDA #$01                    ; B00E
    JSR SetObjectAction         ; B010
B141_B013:
    RTS                         ; B013
    .byte $1D
; data region $283015-$283017 (table): bank 141: object action record at $B014 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $B0,$10,$01,$00,$00,$00,$00
; data region $28301C-$28301C (table): bank 141: object action record at $B014: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
; data region $28301D-$28306B (code): bank 141: object handler code from $B01D, the handler word of the action record at $B014, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E; single stray data read at $B020 (no reader known; a dummy read)
    .byte $AD,$B8,$05,$8D,$73,$05,$AD,$B7,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$BA,$05,$B0,$10,$A9,$30,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$BA,$05,$9D,$68,$08
    .byte $AD,$B8,$05,$18,$6D,$B9,$05,$8D,$B8,$05,$AD,$B8,$05,$8D,$73,$05
    .byte $AD,$B7,$05,$8D,$74,$05,$20,$1D,$B4,$A9,$02,$20,$38,$BF,$60
; data region $28306C-$28306F (table): bank 141: object action record at $B06C (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $76,$B0,$10,$02,$00,$00,$00,$00
; data region $283074-$283075 (table): bank 141: object action record at $B06C: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
; data region $283076-$28309A (code): bank 141: object handler code from $B076, the handler word of the action record at $B06C, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$16,$8D,$5F,$0F,$20,$E3,$ED,$F0,$01,$60,$A9,$00,$9D,$F2,$0A
    .byte $AD,$B8,$05,$8D,$C4,$05,$AD,$B7,$05,$8D,$C3,$05,$20,$07,$BD,$A9
    .byte $03,$20,$38,$BF,$60
; data region $28309B-$28309E (table): bank 141: object action record at $B09B (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $A4,$B0,$10,$01,$00,$00,$00,$00
; data region $2830A3-$2830A3 (table): bank 141: object action record at $B09B: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $2830A4-$2830A4 (code): bank 141: object handler code from $B0A4, the handler word of the action record at $B09B, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $60
B141_B0A5:
    .byte $A7,$B0,$A9,$B0,$B1,$B0
; data region $2830AB-$2830B0 (table): bank 141: object action list at $B0A9, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $21,$B1,$79,$B1,$A8,$B1,$BA,$B0,$60,$01,$00,$00,$00,$00,$FF
    LDA $05CC                   ; B0BA
    CMP #$16                    ; B0BD
    BNE B141_B0D6               ; B0BF
    LDA $05BC                   ; B0C1
    STA $0573                   ; B0C4
    LDA $05BB                   ; B0C7
    STA $0574                   ; B0CA
    JSR DrawCellType1           ; B0CD
    LDA #$02                    ; B0D0
    JSR SetObjectAction         ; B0D2
    RTS                         ; B0D5
B141_B0D6:
    LDA $0586                   ; B0D6
    CMP #$16                    ; B0D9
    BNE B141_B0EC               ; B0DB
    LDA $0592                   ; B0DD
    STA $05BB                   ; B0E0
    LDA $0593                   ; B0E3
    STA $05BC                   ; B0E6
    JSR PlaceObjectAtCell       ; B0E9
B141_B0EC:
    LDA $0578                   ; B0EC
    CMP #$0F                    ; B0EF
    BCC B141_B120               ; B0F1
    JSR CountOpenCellsBelowTypeE; B0F3
    LDA $05BD                   ; B0F6
    CMP #$00                    ; B0F9
    BEQ B141_B120               ; B0FB
    LDA $0868,X                 ; B0FD
    CLC                         ; B100
    ADC $05BE                   ; B101
    STA $05BE                   ; B104
    LDA $05BC                   ; B107
    STA $0573                   ; B10A
    LDA $05BB                   ; B10D
    STA $0574                   ; B110
    JSR DrawCellType1           ; B113
    LDA #$09                    ; B116
    STA $0AF2,X                 ; B118
    LDA #$01                    ; B11B
    JSR SetObjectAction         ; B11D
B141_B120:
    RTS                         ; B120
    .byte $2A
; data region $283122-$283124 (table): bank 141: object action record at $B121 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $B1,$10,$01,$00,$00,$00,$00
; data region $283129-$283129 (table): bank 141: object action record at $B121: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
; data region $28312A-$283178 (code): bank 141: object handler code from $B12A, the handler word of the action record at $B121, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$BC,$05,$8D,$73,$05,$AD,$BB,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$BE,$05,$B0,$10,$A9,$30,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$BE,$05,$9D,$68,$08
    .byte $AD,$BC,$05,$18,$6D,$BD,$05,$8D,$BC,$05,$AD,$BC,$05,$8D,$73,$05
    .byte $AD,$BB,$05,$8D,$74,$05,$20,$1D,$B4,$A9,$02,$20,$38,$BF,$60
; data region $283179-$28317C (table): bank 141: object action record at $B179 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $83,$B1,$10,$02,$00,$00,$00,$00
; data region $283181-$283182 (table): bank 141: object action record at $B179: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
; data region $283183-$2831A7 (code): bank 141: object handler code from $B183, the handler word of the action record at $B179, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$16,$8D,$5F,$0F,$20,$E3,$ED,$F0,$01,$60,$A9,$00,$9D,$F2,$0A
    .byte $AD,$BC,$05,$8D,$C4,$05,$AD,$BB,$05,$8D,$C3,$05,$20,$07,$BD,$A9
    .byte $03,$20,$38,$BF,$60
; data region $2831A8-$2831AB (table): bank 141: object action record at $B1A8 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $B1,$B1,$10,$01,$00,$00,$00,$00
; data region $2831B0-$2831B0 (table): bank 141: object action record at $B1A8: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $2831B1-$2831B1 (code): bank 141: object handler code from $B1B1, the handler word of the action record at $B1A8, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $60
B141_B1B2:
    .byte $B4,$B1,$B6,$B1,$BE,$B1
; data region $2831B8-$2831BD (table): bank 141: object action list at $B1B6, 4 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $2E,$B2,$86,$B2,$B5,$B2,$C7,$B1,$60,$01,$00,$00,$00,$00,$FF
    LDA $05CC                   ; B1C7
    CMP #$26                    ; B1CA
    BNE B141_B1E3               ; B1CC
    LDA $05C0                   ; B1CE
    STA $0573                   ; B1D1
    LDA $05BF                   ; B1D4
    STA $0574                   ; B1D7
    JSR DrawCellType1           ; B1DA
    LDA #$02                    ; B1DD
    JSR SetObjectAction         ; B1DF
    RTS                         ; B1E2
B141_B1E3:
    LDA $0586                   ; B1E3
    CMP #$26                    ; B1E6
    BNE B141_B1F9               ; B1E8
    LDA $0592                   ; B1EA
    STA $05BF                   ; B1ED
    LDA $0593                   ; B1F0
    STA $05C0                   ; B1F3
    JSR PlaceObjectAtCell       ; B1F6
B141_B1F9:
    LDA $0578                   ; B1F9
    CMP #$0F                    ; B1FC
    BCC B141_B22D               ; B1FE
    JSR CountOpenCellsBelowTypeF; B200
    LDA $05C1                   ; B203
    CMP #$00                    ; B206
    BEQ B141_B22D               ; B208
    LDA $0868,X                 ; B20A
    CLC                         ; B20D
    ADC $05C2                   ; B20E
    STA $05C2                   ; B211
    LDA $05C0                   ; B214
    STA $0573                   ; B217
    LDA $05BF                   ; B21A
    STA $0574                   ; B21D
    .byte $20
; data region $283221-$28322C (code): code that decoded code at $B21D (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $1D,$B4,$A9,$09,$9D,$F2,$0A,$A9,$01,$20,$38,$BF
B141_B22D:
    RTS                         ; B22D
    .byte $37
; data region $28322F-$283231 (table): bank 141: object action record at $B22E (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $B2,$10,$01,$00,$00,$00,$00
; data region $283236-$283236 (table): bank 141: object action record at $B22E: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $25
; data region $283237-$283285 (code): bank 141: object handler code from $B237, the handler word of the action record at $B22E, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $AD,$C0,$05,$8D,$73,$05,$AD,$BF,$05,$8D,$74,$05,$20,$2E,$BB,$BD
    .byte $68,$08,$CD,$C2,$05,$B0,$10,$A9,$30,$9D,$48,$0D,$A9,$00,$9D,$62
    .byte $0D,$A9,$00,$9D,$7C,$0D,$60,$20,$5F,$EC,$AD,$C2,$05,$9D,$68,$08
    .byte $AD,$C0,$05,$18,$6D,$C1,$05,$8D,$C0,$05,$AD,$C0,$05,$8D,$73,$05
    .byte $AD,$BF,$05,$8D,$74,$05,$20,$1D,$B4,$A9,$02,$20,$38,$BF,$60
; data region $283286-$283289 (table): bank 141: object action record at $B286 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $90,$B2,$10,$02,$00,$00,$00,$00
; data region $28328E-$28328F (table): bank 141: object action record at $B286: 2 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $22,$23
; data region $283290-$2832B4 (code): bank 141: object handler code from $B290, the handler word of the action record at $B286, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$16,$8D,$5F,$0F,$20,$E3,$ED,$F0,$01,$60,$A9,$00,$9D,$F2,$0A
    .byte $AD,$C0,$05,$8D,$C4,$05,$AD,$BF,$05,$8D,$C3,$05,$20,$07,$BD,$A9
    .byte $03,$20,$38,$BF,$60
; data region $2832B5-$2832B8 (table): bank 141: object action record at $B2B5 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $BE,$B2,$10,$01,$00,$00,$00,$00
; data region $2832BD-$2832BD (table): bank 141: object action record at $B2B5: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF
; data region $2832BE-$2832BE (code): bank 141: object handler code from $B2BE, the handler word of the action record at $B2B5, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $60
B141_B2BF:
    .byte $C1,$B2,$C3,$B2,$C7,$B2
; data region $2832C5-$2832C6 (table): bank 141: object action list at $B2C3, 2 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $D5,$B2,$D1,$B2,$10,$02,$00,$00,$00,$00,$08,$09
    JSR CheckPlayerTouchOpensCell; B2D1
    RTS                         ; B2D4
    .byte $DF
; data region $2832D6-$2832D8 (table): bank 141: object action record at $B2D5 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $B2,$01,$01,$00,$00,$00,$00
; data region $2832DD-$2832DD (table): bank 141: object action record at $B2D5: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $FF,$FF
; data region $2832DF-$2832E4 (code): bank 141: object handler code from $B2DF, the handler word of the action record at $B2D5, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$00,$9D,$F2,$0A,$60
B141_B2E5:
    .byte $E7,$B2,$E9,$B2,$EB,$B2,$F7,$B2,$30,$02,$00,$00,$00,$00
B141_B2F3:
    .byte $0B,$0C
B141_B2F5:
    .byte $FF,$FF
    LDA $05CD                   ; B2F7
    BNE B141_B320               ; B2FA
    LDA #<B141_B2F3             ; B2FC
    STA $0B40,X                 ; B2FE
    LDA #>B141_B2F3             ; B301
    STA $0B5A,X                 ; B303
    LDA $057C                   ; B306
    ASL A                       ; B309
    TAY                         ; B30A
    LDA B141_BF22,Y             ; B30B
    STA $0574                   ; B30E
    LDA B141_BF23,Y             ; B311
    STA $0573                   ; B314
    LDA #$21                    ; B317
    STA $0594                   ; B319
    JSR WriteGridCell           ; B31C
    RTS                         ; B31F
B141_B320:
    LDA #<B141_B2F5             ; B320
    STA $0B40,X                 ; B322
    LDA #>B141_B2F5             ; B325
    STA $0B5A,X                 ; B327
    RTS                         ; B32A
B141_B32B:
    .byte $2D
; data region $28332C-$28332C (table): bank 141: object descriptor at $B32B (from the type table $A001), 1 pointers up to the next table, read by EVTCVTFun with the object direction byte (high nibble * 2)
    .byte $B3
; data region $28332D-$28332E (table): bank 141: object direction list at $B32D, 1 pointers up to the next table, read by EVTCVTFun with the low nibble of the object direction byte * 2
    .addr B141_B32F             ; B32D
B141_B32F:
; data region $28332F-$283330 (table): bank 141: object action list at $B32F, 1 record pointers up to the next table, read by EVTCVTFun with the object action number * 2
    .byte $31,$B3
; data region $283331-$283334 (table): bank 141: object action record at $B331 (from an action list): +0/+1 handler, +2 frame time, +3 frame count, read by EVTCVTFun
    .byte $3A,$B3,$10,$01,$00,$00,$00,$00
; data region $283339-$283339 (table): bank 141: object action record at $B331: 1 animation frame bytes at +8, read by the kernel animation step (EVTActFun) through the record + 8 pointer that EVTCVTFun stores, with the frame index below the count at +3
    .byte $10
; data region $28333A-$28335B (code): bank 141: object handler code from $B33A, the handler word of the action record at $B331, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    LDA $3F                     ; B33A
    BNE B141_B342               ; B33C
    JSR ClearObject             ; B33E
    RTS                         ; B341
B141_B342:
    LDA #$80                    ; B342
    STA $0A8A,X                 ; B344
    LDA #$88                    ; B347
    STA $08EA,X                 ; B349
    LDA #$80                    ; B34C
    STA $0904,X                 ; B34E
    LDA $091E,X                 ; B351
    CMP #$FF                    ; B354
    BEQ B141_B35C               ; B356
    LDA #$80                    ; B358
    STA $3F                     ; B35A
B141_B35C:
    RTS                         ; B35C
DrawCellBlockA84:
; 2 x 2 block at screen offset $0A84 at the screen position of grid row $0573, column $0574; WriteGridCell
    LDA $0573                   ; B35D
    ASL A                       ; B360
    TAY                         ; B361
    LDA B141_B458,Y             ; B362
    STA $03                     ; B365
    LDA B141_B459,Y             ; B367
    STA $02                     ; B36A
    LDA $0574                   ; B36C
    ASL A                       ; B36F
    ASL A                       ; B370
    CLC                         ; B371
    ADC $02                     ; B372
    STA $02                     ; B374
    LDA $03                     ; B376
    ADC #$00                    ; B378
    STA $03                     ; B37A
    LDA #$84                    ; B37C
    STA $04                     ; B37E
    LDA #$0A                    ; B380
    STA $05                     ; B382
    LDA #$02                    ; B384
    STA $06                     ; B386
    LDA #$02                    ; B388
    STA $07                     ; B38A
    JSR QueueScreenBlockX2      ; B38C
    JSR WriteGridCell           ; B38F
    RTS                         ; B392
DrawCellBlockA88:
; 2 x 2 block at screen offset $0A88 at the position of grid row $0573, column $0574 (table $B458); WriteGridCell with $0594
    LDA $0573                   ; B393
    ASL A                       ; B396
    TAY                         ; B397
    LDA B141_B458,Y             ; B398
    STA $03                     ; B39B
    LDA B141_B459,Y             ; B39D
    STA $02                     ; B3A0
    LDA $0574                   ; B3A2
    ASL A                       ; B3A5
    ASL A                       ; B3A6
    CLC                         ; B3A7
    ADC $02                     ; B3A8
    STA $02                     ; B3AA
    LDA $03                     ; B3AC
    ADC #$00                    ; B3AE
    STA $03                     ; B3B0
    LDA #$88                    ; B3B2
    STA $04                     ; B3B4
    LDA #$0A                    ; B3B6
    STA $05                     ; B3B8
    LDA #$02                    ; B3BA
    STA $06                     ; B3BC
    LDA #$02                    ; B3BE
    STA $07                     ; B3C0
    JSR QueueScreenBlockX2      ; B3C2
    JSR WriteGridCell           ; B3C5
    RTS                         ; B3C8
DrawCellBlockA8C:
; the same with screen offset $0A8C
    LDA $0573                   ; B3C9
    ASL A                       ; B3CC
    TAY                         ; B3CD
    LDA B141_B458,Y             ; B3CE
    STA $03                     ; B3D1
    LDA B141_B459,Y             ; B3D3
    STA $02                     ; B3D6
    LDA $0574                   ; B3D8
    ASL A                       ; B3DB
    ASL A                       ; B3DC
    CLC                         ; B3DD
    ADC $02                     ; B3DE
    STA $02                     ; B3E0
    LDA $03                     ; B3E2
    ADC #$00                    ; B3E4
    STA $03                     ; B3E6
    LDA #$8C                    ; B3E8
    STA $04                     ; B3EA
    LDA #$0A                    ; B3EC
    STA $05                     ; B3EE
    LDA #$02                    ; B3F0
    STA $06                     ; B3F2
    LDA #$02                    ; B3F4
    STA $07                     ; B3F6
    JSR QueueScreenBlockX2      ; B3F8
    JSR WriteGridCell           ; B3FB
    RTS                         ; B3FE
ClearCellOrMarkLevelSpot:
; if the cursor $0574/$0573 is the level's spot from table $BF22 ($057C * 2): grid cell = $11 (WriteGridCell, not drawn); else DrawCellType1
    LDA $057C                   ; B3FF
    ASL A                       ; B402
    TAY                         ; B403
    LDA B141_BF22,Y             ; B404
    CMP $0574                   ; B407
    BNE DrawCellType1           ; B40A
    LDA B141_BF23,Y             ; B40C
    CMP $0573                   ; B40F
    BNE DrawCellType1           ; B412
    LDA #$11                    ; B414
    STA $0594                   ; B416
    JSR WriteGridCell           ; B419
    RTS                         ; B41C
DrawCellType1:
; 2 x 2 block at screen offset $0A80 at row $0573, column $0574; WriteGridCell with 1
    LDA $0573                   ; B41D
    ASL A                       ; B420
    TAY                         ; B421
    LDA B141_B458,Y             ; B422
    STA $03                     ; B425
    LDA B141_B459,Y             ; B427
    STA $02                     ; B42A
    LDA $0574                   ; B42C
    ASL A                       ; B42F
    ASL A                       ; B430
    CLC                         ; B431
    ADC $02                     ; B432
    STA $02                     ; B434
    LDA $03                     ; B436
    ADC #$00                    ; B438
    STA $03                     ; B43A
    LDA #$80                    ; B43C
    STA $04                     ; B43E
    LDA #$0A                    ; B440
    STA $05                     ; B442
    LDA #$02                    ; B444
    STA $06                     ; B446
    LDA #$02                    ; B448
    STA $07                     ; B44A
    JSR QueueScreenBlockX2      ; B44C
    LDA #$01                    ; B44F
    STA $0594                   ; B451
    JSR WriteGridCell           ; B454
    RTS                         ; B457
B141_B458:
    .byte $00
B141_B459:
    .byte $00,$00,$80,$01,$00,$01,$80,$02,$00,$02,$80,$03,$00,$03,$80,$04
    .byte $00,$04,$80,$05,$00,$05,$80,$06,$00,$06,$80,$07,$00,$07,$80
ReadNearCell:
; grid cell at the cursor $0571 (row) / $0572 (column) into $0586
    LDA $0571                   ; B478
    STA $0573                   ; B47B
    LDA $0572                   ; B47E
    STA $0574                   ; B481
    JSR ReadGridCell            ; B484
    LDA $0577                   ; B487
    STA $0586                   ; B48A
    RTS                         ; B48D
ReadFarCellResetCursor:
; grid cell at the cursor into $0587, then the cursor back to the player cell $057A/$057B
    LDA $0571                   ; B48E
    STA $0573                   ; B491
    LDA $0572                   ; B494
    STA $0574                   ; B497
    JSR ReadGridCell            ; B49A
    LDA $0577                   ; B49D
    STA $0587                   ; B4A0
    LDA $057A                   ; B4A3
    STA $0571                   ; B4A6
    LDA $057B                   ; B4A9
    STA $0572                   ; B4AC
    RTS                         ; B4AF
ReadGridCell:
; $0577 = grid cell $0600 + row $0573 * 16 + column $0574
    LDA $0573                   ; B4B0
    BEQ B141_B4CC               ; B4B3
    LDA $0575                   ; B4B5
    CLC                         ; B4B8
    ADC #$10                    ; B4B9
    STA $0575                   ; B4BB
    LDA $0576                   ; B4BE
    ADC #$00                    ; B4C1
    STA $0576                   ; B4C3
    DEC $0573                   ; B4C6
    JMP ReadGridCell            ; B4C9
B141_B4CC:
    LDA $0575                   ; B4CC
    CLC                         ; B4CF
    ADC $0574                   ; B4D0
    STA $0575                   ; B4D3
    LDA $0576                   ; B4D6
    ADC #$00                    ; B4D9
    STA $0576                   ; B4DB
    LDA $0575                   ; B4DE
    CLC                         ; B4E1
    ADC #$00                    ; B4E2
    STA $00                     ; B4E4
    LDA $0576                   ; B4E6
    ADC #$06                    ; B4E9
    STA $01                     ; B4EB
    LDY #$00                    ; B4ED
    LDA ($00),Y                 ; B4EF
    STA $0577                   ; B4F1
    LDA #$00                    ; B4F4
    STA $0576                   ; B4F6
    STA $0575                   ; B4F9
    RTS                         ; B4FC
ReadCellsAbovePlayer:
; Up in the player handler: cursor 2 rows up (also into $0593/$0592), ReadFarCellResetCursor; 1 row up, ReadNearCell
    DEC $0571                   ; B4FD
    DEC $0571                   ; B500
    LDA $0571                   ; B503
    STA $0593                   ; B506
    LDA $0572                   ; B509
    STA $0592                   ; B50C
    JSR ReadFarCellResetCursor  ; B50F
    DEC $0571                   ; B512
    JSR ReadNearCell            ; B515
    RTS                         ; B518
ReadCellsBelowPlayer:
; Down: the same 2 and 1 rows down
    INC $0571                   ; B519
    INC $0571                   ; B51C
    LDA $0571                   ; B51F
    STA $0593                   ; B522
    LDA $0572                   ; B525
    STA $0592                   ; B528
    JSR ReadFarCellResetCursor  ; B52B
    INC $0571                   ; B52E
    JSR ReadNearCell            ; B531
    RTS                         ; B534
ReadCellsLeftOfPlayer:
; Left: the same 2 and 1 columns left
    DEC $0572                   ; B535
    DEC $0572                   ; B538
    LDA $0571                   ; B53B
    STA $0593                   ; B53E
    LDA $0572                   ; B541
    STA $0592                   ; B544
    JSR ReadFarCellResetCursor  ; B547
    DEC $0572                   ; B54A
    JSR ReadNearCell            ; B54D
    RTS                         ; B550
ReadCellsRightOfPlayer:
; Right: the same 2 and 1 columns right
    INC $0572                   ; B551
    INC $0572                   ; B554
    LDA $0571                   ; B557
    STA $0593                   ; B55A
    LDA $0572                   ; B55D
    STA $0592                   ; B560
    JSR ReadFarCellResetCursor  ; B563
    INC $0572                   ; B566
    JSR ReadNearCell            ; B569
    RTS                         ; B56C
StartPlayerStepUp:
; step counter $0578 = 0, direction $0579 = 8, player row $057A - 1
    LDA #$00                    ; B56D
    STA $0578                   ; B56F
    LDA #$08                    ; B572
    STA $0579                   ; B574
    DEC $057A                   ; B577
    RTS                         ; B57A
StartPlayerStepDown:
; $0578 = 0, $0579 = 4, player row $057A + 1
    LDA #$00                    ; B57B
    STA $0578                   ; B57D
    LDA #$04                    ; B580
    STA $0579                   ; B582
    INC $057A                   ; B585
    RTS                         ; B588
StartPlayerStepLeft:
; $0578 = 0, $0579 = 2, player column $057B - 1
    LDA #$00                    ; B589
    STA $0578                   ; B58B
    LDA #$02                    ; B58E
    STA $0579                   ; B590
    DEC $057B                   ; B593
    RTS                         ; B596
StartPlayerStepRight:
; $0578 = 0, $0579 = 1, player column $057B + 1
    LDA #$00                    ; B597
    STA $0578                   ; B599
    LDA #$01                    ; B59C
    STA $0579                   ; B59E
    INC $057B                   ; B5A1
    RTS                         ; B5A4
StartTypeCStepUp:
; type C object: step counter $05CA = 0, direction $05CB = 8, grid row $05C7 - 1
    LDA #$00                    ; B5A5
    STA $05CA                   ; B5A7
    LDA #$08                    ; B5AA
    STA $05CB                   ; B5AC
    DEC $05C7                   ; B5AF
    RTS                         ; B5B2
StartTypeCStepDown:
; $05CA = 0, $05CB = 4, row $05C7 + 1
    LDA #$00                    ; B5B3
    STA $05CA                   ; B5B5
    LDA #$04                    ; B5B8
    STA $05CB                   ; B5BA
    INC $05C7                   ; B5BD
    RTS                         ; B5C0
StartTypeCStepLeft:
; $05CA = 0, $05CB = 2, column $05C6 - 1
    LDA #$00                    ; B5C1
    STA $05CA                   ; B5C3
    LDA #$02                    ; B5C6
    STA $05CB                   ; B5C8
    DEC $05C6                   ; B5CB
    RTS                         ; B5CE
StartTypeCStepRight:
; $05CA = 0, $05CB = 1, column $05C6 + 1
    LDA #$00                    ; B5CF
    STA $05CA                   ; B5D1
    LDA #$01                    ; B5D4
    STA $05CB                   ; B5D6
    INC $05C6                   ; B5D9
    RTS                         ; B5DC
StopObject:
; StopObjectY and StopObjectX
    JSR StopObjectY             ; B5DD
    JSR StopObjectX             ; B5E0
    RTS                         ; B5E3
B141_B5E4:
    LDA $0578                   ; B5E4
    CMP #$0D                    ; B5E7
    BNE B141_B65E               ; B5E9
    LDA $0588                   ; B5EB
    BEQ B141_B65E               ; B5EE
    LDA $057A                   ; B5F0
    STA $0573                   ; B5F3
    LDA $057B                   ; B5F6
    STA $0574                   ; B5F9
    JSR DrawCellType1           ; B5FC
    LDA $0593                   ; B5FF
    STA $0573                   ; B602
    LDA $0592                   ; B605
    STA $0574                   ; B608
    LDA $0586                   ; B60B
    AND #$0F                    ; B60E
    CMP #$03                    ; B610
    BNE B141_B620               ; B612
    LDA $0586                   ; B614
    STA $0594                   ; B617
    JSR DrawCellBlockA84        ; B61A
    JMP B141_B65E               ; B61D
B141_B620:
    LDA $0586                   ; B620
    AND #$0F                    ; B623
    CMP #$04                    ; B625
    BNE B141_B635               ; B627
    LDA $0586                   ; B629
    STA $0594                   ; B62C
    JSR DrawCellBlockA88        ; B62F
    JMP B141_B65E               ; B632
B141_B635:
    LDA $0586                   ; B635
    STA $0594                   ; B638
    JSR DrawCellBlockA8C        ; B63B
    JMP B141_B65E               ; B63E
ContinuePlayerStep:
; player handler ($A03E) while the step counter $0578 < $0F: at step 8 or $0D redraws passed cells (DrawCellType1 and the $0A84/$0A88/$0A8C blocks), then by direction $0579 step + 1 and SetPlayerMovingUp/Down/Left/Right
    LDA $0578                   ; B641
    CMP #$08                    ; B644
    BNE B141_B5E4               ; B646
    LDA $0586                   ; B648
    CMP #$02                    ; B64B
    BNE B141_B65E               ; B64D
    LDA $057A                   ; B64F
    STA $0573                   ; B652
    LDA $057B                   ; B655
    STA $0574                   ; B658
    JSR DrawCellType1           ; B65B
B141_B65E:
    LDA $0579                   ; B65E
    AND #$08                    ; B661
    BEQ B141_B66B               ; B663
    INC $0578                   ; B665
    JMP SetPlayerMovingUp       ; B668
B141_B66B:
    LDA $0579                   ; B66B
    AND #$04                    ; B66E
    BEQ B141_B678               ; B670
    INC $0578                   ; B672
    JMP SetPlayerMovingDown     ; B675
B141_B678:
    LDA $0579                   ; B678
    AND #$02                    ; B67B
    BEQ B141_B685               ; B67D
    INC $0578                   ; B67F
    JMP SetPlayerMovingLeft     ; B682
B141_B685:
    LDA $0579                   ; B685
    AND #$01                    ; B688
    BEQ B141_B692               ; B68A
    INC $0578                   ; B68C
    JMP SetPlayerMovingRight    ; B68F
B141_B692:
    RTS                         ; B692
B141_B693:
    RTS                         ; B693
CheckPlayerHitObject:
; on a hit ($0B0C bit 6) by hit class 2, 3, 4, 6 or 9: $05B4 = 1 (life lost), sound $13; by class 5 (if $05CD = 0): $05A7 = 1 (level done), sound $12, ClearAllObjects
    LDA $0B0C,X                 ; B694
    AND #$40                    ; B697
    BEQ B141_B693               ; B699
    LDA $0B0C,X                 ; B69B
    AND #$3F                    ; B69E
    TAY                         ; B6A0
    LDA $0AF2,Y                 ; B6A1
    AND #$0F                    ; B6A4
    CMP #$04                    ; B6A6
    BEQ B141_B6BE               ; B6A8
    CMP #$06                    ; B6AA
    BEQ B141_B6BE               ; B6AC
    CMP #$05                    ; B6AE
    BEQ B141_B6C9               ; B6B0
    CMP #$02                    ; B6B2
    BEQ B141_B6BE               ; B6B4
    CMP #$03                    ; B6B6
    BEQ B141_B6BE               ; B6B8
    CMP #$09                    ; B6BA
    BNE B141_B693               ; B6BC
B141_B6BE:
    LDA #$01                    ; B6BE
    STA $05B4                   ; B6C0
    LDA #$13                    ; B6C3
    STA $0F5F                   ; B6C5
    RTS                         ; B6C8
B141_B6C9:
    LDA $05CD                   ; B6C9
    BNE B141_B6E2               ; B6CC
    LDA #$01                    ; B6CE
    STA $05A7                   ; B6D0
    LDA #$12                    ; B6D3
    STA $0F5F                   ; B6D5
    JSR ClearAllObjects         ; B6D8
    LDA $057C                   ; B6DB
    CMP #$0B                    ; B6DE
    BCC B141_B6E3               ; B6E0
B141_B6E2:
    RTS                         ; B6E2
B141_B6E3:
; data region $2836E3-$2836E6 (code): code that decoded code at $B6E0 (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $20,$61,$BF,$60
B141_B6E7:
    RTS                         ; B6E7
CheckPlayerHitClass6:
; on a hit by hit class 6 only: $05B4 = 1, sound $13
    LDA $0B0C,X                 ; B6E8
    AND #$40                    ; B6EB
    BEQ B141_B6E7               ; B6ED
    LDA $0B0C,X                 ; B6EF
    AND #$3F                    ; B6F2
    TAY                         ; B6F4
    LDA $0AF2,Y                 ; B6F5
    AND #$0F                    ; B6F8
    CMP #$06                    ; B6FA
    BNE B141_B6E7               ; B6FC
    LDA #$01                    ; B6FE
    STA $05B4                   ; B700
    LDA #$13                    ; B703
    STA $0F5F                   ; B705
    RTS                         ; B708
CountOpenCellsBelowType1:
; while the player moves ($0579) and is not right below: cells of value 1 under column $057F, row $0580 counted into $058A, 16 px each into $058B
    LDA $0579                   ; B709
    BEQ B141_B75D               ; B70C
    LDA $057F                   ; B70E
    CMP $057B                   ; B711
    BNE B141_B721               ; B714
    LDA $0580                   ; B716
    CLC                         ; B719
    ADC #$01                    ; B71A
    CMP $057A                   ; B71C
    BEQ B141_B75D               ; B71F
B141_B721:
    LDA #$00                    ; B721
    STA $058A                   ; B723
    STA $058B                   ; B726
    LDA $057F                   ; B729
    STA $0590                   ; B72C
    LDA $0580                   ; B72F
    STA $0591                   ; B732
B141_B735:
    INC $0591                   ; B735
    LDA $0590                   ; B738
    STA $0574                   ; B73B
    LDA $0591                   ; B73E
    STA $0573                   ; B741
    JSR ReadGridCell            ; B744
    LDA $0577                   ; B747
    CMP #$01                    ; B74A
    BNE B141_B75D               ; B74C
    INC $058A                   ; B74E
    LDA $058B                   ; B751
    CLC                         ; B754
    ADC #$10                    ; B755
    STA $058B                   ; B757
    JMP B141_B735               ; B75A
B141_B75D:
    RTS                         ; B75D
CountOpenCellsBelowType2:
; the same for $0595/$0596 into $059B/$059C (no player-moving test)
    LDA $0595                   ; B75E
    CMP $057B                   ; B761
    BNE B141_B771               ; B764
    LDA $0596                   ; B766
    CLC                         ; B769
    ADC #$01                    ; B76A
    CMP $057A                   ; B76C
    BEQ B141_B7AD               ; B76F
B141_B771:
    LDA #$00                    ; B771
    STA $059B                   ; B773
    STA $059C                   ; B776
    LDA $0595                   ; B779
    STA $0590                   ; B77C
    LDA $0596                   ; B77F
    STA $0591                   ; B782
B141_B785:
    INC $0591                   ; B785
    LDA $0590                   ; B788
    STA $0574                   ; B78B
    LDA $0591                   ; B78E
    STA $0573                   ; B791
    JSR ReadGridCell            ; B794
    LDA $0577                   ; B797
    CMP #$01                    ; B79A
    BNE B141_B7AD               ; B79C
    INC $059B                   ; B79E
    LDA $059C                   ; B7A1
    CLC                         ; B7A4
    ADC #$10                    ; B7A5
    STA $059C                   ; B7A7
    JMP B141_B785               ; B7AA
B141_B7AD:
    RTS                         ; B7AD
CountOpenCellsBelowType3:
; the same for $0597/$0598 into $059D/$059E
    LDA $0597                   ; B7AE
    CMP $057B                   ; B7B1
    BNE B141_B7C1               ; B7B4
    LDA $0598                   ; B7B6
    CLC                         ; B7B9
    ADC #$01                    ; B7BA
    CMP $057A                   ; B7BC
    BEQ B141_B7FD               ; B7BF
B141_B7C1:
    LDA #$00                    ; B7C1
    STA $059D                   ; B7C3
    STA $059E                   ; B7C6
    LDA $0597                   ; B7C9
    STA $0590                   ; B7CC
    LDA $0598                   ; B7CF
    STA $0591                   ; B7D2
B141_B7D5:
    INC $0591                   ; B7D5
    LDA $0590                   ; B7D8
    STA $0574                   ; B7DB
    LDA $0591                   ; B7DE
    STA $0573                   ; B7E1
    JSR ReadGridCell            ; B7E4
    LDA $0577                   ; B7E7
    CMP #$01                    ; B7EA
    BNE B141_B7FD               ; B7EC
    INC $059D                   ; B7EE
    LDA $059E                   ; B7F1
    CLC                         ; B7F4
    ADC #$10                    ; B7F5
    STA $059E                   ; B7F7
    JMP B141_B7D5               ; B7FA
B141_B7FD:
    RTS                         ; B7FD
CountOpenCellsBelowType4:
; the same for $0599/$059A into $059F/$05A0
    LDA $0599                   ; B7FE
    CMP $057B                   ; B801
    BNE B141_B811               ; B804
    LDA $059A                   ; B806
    CLC                         ; B809
    ADC #$01                    ; B80A
    CMP $057A                   ; B80C
    BEQ B141_B84D               ; B80F
B141_B811:
    LDA #$00                    ; B811
    STA $059F                   ; B813
    STA $05A0                   ; B816
    LDA $0599                   ; B819
    STA $0590                   ; B81C
    LDA $059A                   ; B81F
    STA $0591                   ; B822
B141_B825:
    INC $0591                   ; B825
    LDA $0590                   ; B828
    STA $0574                   ; B82B
    LDA $0591                   ; B82E
    STA $0573                   ; B831
    JSR ReadGridCell            ; B834
    LDA $0577                   ; B837
    CMP #$01                    ; B83A
    BNE B141_B84D               ; B83C
    INC $059F                   ; B83E
    LDA $05A0                   ; B841
    CLC                         ; B844
    ADC #$10                    ; B845
    STA $05A0                   ; B847
    JMP B141_B825               ; B84A
B141_B84D:
    RTS                         ; B84D
WriteGridCell:
; grid cell $0600 + row $0573 * 16 + column $0574 = $0594
    LDA $0573                   ; B84E
    BEQ B141_B86A               ; B851
    LDA $0575                   ; B853
    CLC                         ; B856
    ADC #$10                    ; B857
    STA $0575                   ; B859
    LDA $0576                   ; B85C
    ADC #$00                    ; B85F
    STA $0576                   ; B861
    DEC $0573                   ; B864
    JMP WriteGridCell           ; B867
B141_B86A:
    LDA $0575                   ; B86A
    CLC                         ; B86D
    ADC $0574                   ; B86E
    STA $0575                   ; B871
    LDA $0576                   ; B874
    ADC #$00                    ; B877
    STA $0576                   ; B879
    LDA $0575                   ; B87C
    CLC                         ; B87F
    ADC #$00                    ; B880
    STA $00                     ; B882
    LDA $0576                   ; B884
    ADC #$06                    ; B887
    STA $01                     ; B889
    LDY #$00                    ; B88B
    LDA $0594                   ; B88D
    STA ($00),Y                 ; B890
    LDA #$00                    ; B892
    STA $0576                   ; B894
    STA $0575                   ; B897
    RTS                         ; B89A
CountOpenCellsBelowType5:
; while the player moves: cells of value 1 or $11 under $058C/$058D counted into $058E/$058F
    LDA $0579                   ; B89B
    BEQ B141_B8F3               ; B89E
    LDA $058C                   ; B8A0
    CMP $057B                   ; B8A3
    BNE B141_B8B3               ; B8A6
    LDA $058D                   ; B8A8
    CLC                         ; B8AB
    ADC #$01                    ; B8AC
    CMP $057A                   ; B8AE
    BEQ B141_B8F4               ; B8B1
B141_B8B3:
    LDA #$00                    ; B8B3
    STA $058E                   ; B8B5
    STA $058F                   ; B8B8
    LDA $058C                   ; B8BB
    STA $0590                   ; B8BE
    LDA $058D                   ; B8C1
    STA $0591                   ; B8C4
B141_B8C7:
    INC $0591                   ; B8C7
    LDA $0590                   ; B8CA
    STA $0574                   ; B8CD
    LDA $0591                   ; B8D0
    STA $0573                   ; B8D3
    JSR ReadGridCell            ; B8D6
    LDA $0577                   ; B8D9
    CMP #$01                    ; B8DC
    BEQ B141_B8E4               ; B8DE
    CMP #$11                    ; B8E0
    BNE B141_B8F3               ; B8E2
B141_B8E4:
    INC $058E                   ; B8E4
    LDA $058F                   ; B8E7
    CLC                         ; B8EA
    ADC #$10                    ; B8EB
    STA $058F                   ; B8ED
    JMP B141_B8C7               ; B8F0
B141_B8F3:
    RTS                         ; B8F3
B141_B8F4:
    LDA #$00                    ; B8F4
    STA $058E                   ; B8F6
    RTS                         ; B8F9
CountOpenCellsBelowType6:
; cells of value 1 or $11 under $05A8/$05A9 into $05AA/$05AB
    LDA $05A8                   ; B8FA
    CMP $057B                   ; B8FD
    BNE B141_B90D               ; B900
    LDA $05A9                   ; B902
    CLC                         ; B905
    ADC #$01                    ; B906
    CMP $057A                   ; B908
    BEQ B141_B94E               ; B90B
B141_B90D:
    LDA #$00                    ; B90D
    STA $05AA                   ; B90F
    STA $05AB                   ; B912
    LDA $05A8                   ; B915
    STA $0590                   ; B918
    LDA $05A9                   ; B91B
    STA $0591                   ; B91E
B141_B921:
    INC $0591                   ; B921
    LDA $0590                   ; B924
    STA $0574                   ; B927
    LDA $0591                   ; B92A
    STA $0573                   ; B92D
    JSR ReadGridCell            ; B930
    LDA $0577                   ; B933
    CMP #$01                    ; B936
    BEQ B141_B93E               ; B938
    CMP #$11                    ; B93A
    BNE B141_B94D               ; B93C
B141_B93E:
    INC $05AA                   ; B93E
    LDA $05AB                   ; B941
    CLC                         ; B944
    ADC #$10                    ; B945
    STA $05AB                   ; B947
    JMP B141_B921               ; B94A
B141_B94D:
    RTS                         ; B94D
B141_B94E:
    LDA #$00                    ; B94E
    STA $05AA                   ; B950
    RTS                         ; B953
CountOpenCellsBelowType7:
; cells of value 1 or $11 under $05AC/$05AD into $05AE/$05AF
    LDA $05AC                   ; B954
    CMP $057B                   ; B957
    BNE B141_B967               ; B95A
    LDA $05AD                   ; B95C
    CLC                         ; B95F
    ADC #$01                    ; B960
    CMP $057A                   ; B962
    BEQ B141_B9A8               ; B965
B141_B967:
    LDA #$00                    ; B967
    STA $05AE                   ; B969
    STA $05AF                   ; B96C
    LDA $05AC                   ; B96F
    STA $0590                   ; B972
    LDA $05AD                   ; B975
    STA $0591                   ; B978
B141_B97B:
    INC $0591                   ; B97B
    LDA $0590                   ; B97E
    STA $0574                   ; B981
    LDA $0591                   ; B984
    STA $0573                   ; B987
    JSR ReadGridCell            ; B98A
    LDA $0577                   ; B98D
    CMP #$01                    ; B990
    BEQ B141_B998               ; B992
    CMP #$11                    ; B994
    BNE B141_B9A7               ; B996
B141_B998:
    INC $05AE                   ; B998
    LDA $05AF                   ; B99B
    CLC                         ; B99E
    ADC #$10                    ; B99F
    STA $05AF                   ; B9A1
    JMP B141_B97B               ; B9A4
B141_B9A7:
    RTS                         ; B9A7
B141_B9A8:
    LDA #$00                    ; B9A8
    STA $05AE                   ; B9AA
    RTS                         ; B9AD
CountOpenCellsBelowType8:
; cells of value 1 or $11 under $05B0/$05B1 into $05B2/$05B3
    LDA $05B0                   ; B9AE
    CMP $057B                   ; B9B1
    BNE B141_B9C1               ; B9B4
    LDA $05B1                   ; B9B6
    CLC                         ; B9B9
    ADC #$01                    ; B9BA
    CMP $057A                   ; B9BC
    BEQ B141_BA02               ; B9BF
B141_B9C1:
    LDA #$00                    ; B9C1
    STA $05B2                   ; B9C3
    STA $05B3                   ; B9C6
    LDA $05B0                   ; B9C9
    STA $0590                   ; B9CC
    LDA $05B1                   ; B9CF
    STA $0591                   ; B9D2
B141_B9D5:
    INC $0591                   ; B9D5
    LDA $0590                   ; B9D8
    STA $0574                   ; B9DB
    LDA $0591                   ; B9DE
    STA $0573                   ; B9E1
    JSR ReadGridCell            ; B9E4
    LDA $0577                   ; B9E7
    CMP #$01                    ; B9EA
    BEQ B141_B9F2               ; B9EC
    CMP #$11                    ; B9EE
    BNE B141_BA01               ; B9F0
B141_B9F2:
    INC $05B2                   ; B9F2
    LDA $05B3                   ; B9F5
    CLC                         ; B9F8
    ADC #$10                    ; B9F9
    STA $05B3                   ; B9FB
    JMP B141_B9D5               ; B9FE
B141_BA01:
    RTS                         ; BA01
B141_BA02:
    LDA #$00                    ; BA02
    STA $05B2                   ; BA04
    RTS                         ; BA07
B141_BA08:
    RTS                         ; BA08
CheckHitClearSideCells:
; when $05D0/$05D1 say so or object X is hit by class 2, 3 or 9: its grid cell from Y/X; the cells left and right that are not 0, 1 or $11 cleared (ClearSideCell); AddScore100, DrawScoreCopy, action 2
    LDA $05D1                   ; BA09
    BNE B141_BA16               ; BA0C
    LDA $05D0                   ; BA0E
    BNE B141_BA3B               ; BA11
    JMP B141_BA1D               ; BA13
B141_BA16:
    LDA $05D0                   ; BA16
    CMP #$02                    ; BA19
    BEQ B141_BA3B               ; BA1B
B141_BA1D:
    LDA $0B0C,X                 ; BA1D
    AND #$40                    ; BA20
    BEQ B141_BA08               ; BA22
    LDA $0B0C,X                 ; BA24
    AND #$3F                    ; BA27
    TAY                         ; BA29
    LDA $0AF2,Y                 ; BA2A
    AND #$0F                    ; BA2D
    CMP #$02                    ; BA2F
    BEQ B141_BA3B               ; BA31
    CMP #$09                    ; BA33
    BEQ B141_BA3B               ; BA35
    CMP #$03                    ; BA37
    BNE B141_BA08               ; BA39
B141_BA3B:
    LDA $0868,X                 ; BA3B
    AND #$F0                    ; BA3E
    LSR A                       ; BA40
    LSR A                       ; BA41
    LSR A                       ; BA42
    LSR A                       ; BA43
    STA $05B6                   ; BA44
    STA $0573                   ; BA47
    LDA $08B6,X                 ; BA4A
    AND #$F0                    ; BA4D
    LSR A                       ; BA4F
    LSR A                       ; BA50
    LSR A                       ; BA51
    LSR A                       ; BA52
    STA $05B5                   ; BA53
    INC $05B5                   ; BA56
    LDA $05B5                   ; BA59
    STA $0574                   ; BA5C
    LDA $05B6                   ; BA5F
    STA $0573                   ; BA62
    JSR ReadGridCell            ; BA65
    LDA $0577                   ; BA68
    CMP #$11                    ; BA6B
    BEQ B141_BAAB               ; BA6D
    LDA $0577                   ; BA6F
    CMP #$00                    ; BA72
    BEQ B141_BA7F               ; BA74
    AND #$0F                    ; BA76
    CMP #$01                    ; BA78
    BEQ B141_BA7F               ; BA7A
    JSR ClearSideCell           ; BA7C
B141_BA7F:
    DEC $05B5                   ; BA7F
    DEC $05B5                   ; BA82
    LDA $05B5                   ; BA85
    STA $0574                   ; BA88
    LDA $05B6                   ; BA8B
    STA $0573                   ; BA8E
    JSR ReadGridCell            ; BA91
    LDA $0577                   ; BA94
    CMP #$11                    ; BA97
    BEQ B141_BAAB               ; BA99
    LDA $0577                   ; BA9B
    CMP #$00                    ; BA9E
    BEQ B141_BAAB               ; BAA0
    AND #$0F                    ; BAA2
    CMP #$01                    ; BAA4
    BEQ B141_BAAB               ; BAA6
    JSR ClearSideCell           ; BAA8
B141_BAAB:
    JSR AddScore100             ; BAAB
    JSR DrawScoreCopy           ; BAAE
    LDA #$02                    ; BAB1
    JSR SetObjectAction         ; BAB3
    RTS                         ; BAB6
ClearSideCell:
; grid cell at column $05B5, row $05B6 = 1 (WriteGridCell), then DrawCellType1 there
    LDA $05B5                   ; BAB7
    STA $0574                   ; BABA
    LDA $05B6                   ; BABD
    STA $0573                   ; BAC0
    LDA #$01                    ; BAC3
    STA $0594                   ; BAC5
    JSR WriteGridCell           ; BAC8
    LDA $05B5                   ; BACB
    STA $0574                   ; BACE
    LDA $05B6                   ; BAD1
    STA $0573                   ; BAD4
    JSR DrawCellType1           ; BAD7
    RTS                         ; BADA
RecordCellTypeAndClear:
; cell $0577 with low nibble 6/3/4 kept in $05CC/$05D2/$05D4; then DrawCellType1 at column $05C3, row $05C4
    LDA $0577                   ; BADB
    AND #$0F                    ; BADE
    CMP #$06                    ; BAE0
    BNE B141_BAEA               ; BAE2
    LDA $0577                   ; BAE4
    STA $05CC                   ; BAE7
B141_BAEA:
    LDA $0577                   ; BAEA
    AND #$0F                    ; BAED
    CMP #$03                    ; BAEF
    BNE B141_BAF9               ; BAF1
    LDA $0577                   ; BAF3
    STA $05D2                   ; BAF6
B141_BAF9:
    LDA $0577                   ; BAF9
    AND #$0F                    ; BAFC
    CMP #$04                    ; BAFE
    .byte $D0
; data region $283B01-$283B17 (code): code reached by the fall-through of the instruction at $BAFE (bank 141) (decoded code) at $BB00; not decoded by disasm.py; single stray data read at $BB00 (no reader known; a dummy read)
    .byte $06,$AD,$77,$05,$8D,$D4,$05,$AD,$C3,$05,$8D,$74,$05,$AD,$C4,$05
    .byte $8D,$73,$05,$20,$1D,$B4,$60
CheckPlayerAtTargetCell:
; $05B4 = 1 (life lost) if the cell $05C3/$05C4 is the player's cell $057B/$057A
    LDA $05C3                   ; BB18
    CMP $057B                   ; BB1B
    BNE B141_BB2D               ; BB1E
    LDA $05C4                   ; BB20
    CMP $057A                   ; BB23
    BNE B141_BB2D               ; BB26
    LDA #$01                    ; BB28
    STA $05B4                   ; BB2A
B141_BB2D:
    RTS                         ; BB2D
CheckFallingObjectHit:
; hit by class 4 or 6: B3FF, $05D0 = 1 or 2, action 2; hit by class 1 (the player) while it steps up or down ($0579 8/4): $05B4 = 1, action 2
    LDA $0B0C,X                 ; BB2E
    AND #$40                    ; BB31
    BEQ B141_BB87               ; BB33
    LDA $0B0C,X                 ; BB35
    AND #$3F                    ; BB38
    TAY                         ; BB3A
    LDA $0AF2,Y                 ; BB3B
    AND #$0F                    ; BB3E
    CMP #$04                    ; BB40
    BEQ B141_BB56               ; BB42
    CMP #$06                    ; BB44
    BNE B141_BB64               ; BB46
    JSR ClearCellOrMarkLevelSpot; BB48
    LDA #$02                    ; BB4B
    STA $05D0                   ; BB4D
    LDA #$02                    ; BB50
    JSR SetObjectAction         ; BB52
    RTS                         ; BB55
B141_BB56:
    JSR ClearCellOrMarkLevelSpot; BB56
    LDA #$01                    ; BB59
    STA $05D0                   ; BB5B
    LDA #$02                    ; BB5E
    JSR SetObjectAction         ; BB60
    RTS                         ; BB63
B141_BB64:
    CMP #$01                    ; BB64
    BNE B141_BB87               ; BB66
    LDA $0579                   ; BB68
    CMP #$08                    ; BB6B
    BEQ B141_BB73               ; BB6D
    CMP #$04                    ; BB6F
    BNE B141_BB87               ; BB71
B141_BB73:
    LDA #$01                    ; BB73
    STA $05B4                   ; BB75
    LDA #$02                    ; BB78
    STA $081A,X                 ; BB7A
    LDA $0A56,X                 ; BB7D
    AND #$8F                    ; BB80
    ORA #$B0                    ; BB82
    STA $0A56,X                 ; BB84
B141_BB87:
    RTS                         ; BB87
CheckPlayerTouchOpensCell:
; when hit by class 1 (the player): the level's cell from table $BC01 drawn and written as 1, the object's own cell written as 1, sound $15, action 1
    LDA $0B0C,X                 ; BB88
    AND #$40                    ; BB8B
    BEQ B141_BC00               ; BB8D
    LDA $0B0C,X                 ; BB8F
    AND #$3F                    ; BB92
    TAY                         ; BB94
    LDA $0AF2,Y                 ; BB95
    AND #$0F                    ; BB98
    CMP #$01                    ; BB9A
    BNE B141_BC00               ; BB9C
    LDA $057C                   ; BB9E
    ASL A                       ; BBA1
    TAY                         ; BBA2
    LDA B141_BC01,Y             ; BBA3
    STA $0574                   ; BBA6
    LDA B141_BC02,Y             ; BBA9
    STA $0573                   ; BBAC
    JSR DrawCellType1           ; BBAF
    LDA $057C                   ; BBB2
    ASL A                       ; BBB5
    TAY                         ; BBB6
    LDA B141_BC01,Y             ; BBB7
    STA $0574                   ; BBBA
    LDA B141_BC02,Y             ; BBBD
    STA $0573                   ; BBC0
    LDA #$01                    ; BBC3
    STA $0594                   ; BBC5
    JSR WriteGridCell           ; BBC8
    LDA $0868,X                 ; BBCB
    AND #$F0                    ; BBCE
    LSR A                       ; BBD0
    LSR A                       ; BBD1
    LSR A                       ; BBD2
    LSR A                       ; BBD3
    STA $0573                   ; BBD4
    LDA $08B6,X                 ; BBD7
    AND #$F0                    ; BBDA
    LSR A                       ; BBDC
    LSR A                       ; BBDD
    LSR A                       ; BBDE
    LSR A                       ; BBDF
    STA $0574                   ; BBE0
    LDA #$01                    ; BBE3
    STA $0594                   ; BBE5
    JSR WriteGridCell           ; BBE8
    LDA #$15                    ; BBEB
    STA $0F5F                   ; BBED
    LDA #$01                    ; BBF0
    STA $081A,X                 ; BBF2
    LDA $0A56,X                 ; BBF5
    AND #$8F                    ; BBF8
    ORA #$B0                    ; BBFA
    STA $0A56,X                 ; BBFC
    RTS                         ; BBFF
B141_BC00:
    RTS                         ; BC00
B141_BC01:
    .byte $00
B141_BC02:
    .byte $00,$00,$00,$00,$00,$00,$00,$03,$0C,$08,$0B,$06,$03,$00,$00,$0E
    .byte $04,$06,$08,$00,$00
CountOpenCellsBelowTypeD:
; cells of value 1 under $05B7/$05B8 into $05B9/$05BA
    LDA $05B7                   ; BC17
    CMP $057B                   ; BC1A
    BNE B141_BC2A               ; BC1D
    LDA $05B8                   ; BC1F
    CLC                         ; BC22
    ADC #$01                    ; BC23
    CMP $057A                   ; BC25
    BEQ B141_BC66               ; BC28
B141_BC2A:
    LDA #$00                    ; BC2A
    STA $05B9                   ; BC2C
    STA $05BA                   ; BC2F
    LDA $05B7                   ; BC32
    STA $0590                   ; BC35
    LDA $05B8                   ; BC38
    STA $0591                   ; BC3B
B141_BC3E:
    INC $0591                   ; BC3E
    LDA $0590                   ; BC41
    STA $0574                   ; BC44
    LDA $0591                   ; BC47
    STA $0573                   ; BC4A
    JSR ReadGridCell            ; BC4D
    LDA $0577                   ; BC50
    CMP #$01                    ; BC53
    BNE B141_BC66               ; BC55
    INC $05B9                   ; BC57
    LDA $05BA                   ; BC5A
    CLC                         ; BC5D
    ADC #$10                    ; BC5E
    STA $05BA                   ; BC60
    JMP B141_BC3E               ; BC63
B141_BC66:
    RTS                         ; BC66
CountOpenCellsBelowTypeE:
; cells of value 1 under $05BB/$05BC into $05BD/$05BE
    LDA $05BB                   ; BC67
    CMP $057B                   ; BC6A
    BNE B141_BC7A               ; BC6D
    LDA $05BC                   ; BC6F
    CLC                         ; BC72
    ADC #$01                    ; BC73
    CMP $057A                   ; BC75
    BEQ B141_BCB6               ; BC78
B141_BC7A:
    LDA #$00                    ; BC7A
    STA $05BD                   ; BC7C
    STA $05BE                   ; BC7F
    LDA $05BB                   ; BC82
    STA $0590                   ; BC85
    LDA $05BC                   ; BC88
    STA $0591                   ; BC8B
B141_BC8E:
    INC $0591                   ; BC8E
    LDA $0590                   ; BC91
    STA $0574                   ; BC94
    LDA $0591                   ; BC97
    STA $0573                   ; BC9A
    JSR ReadGridCell            ; BC9D
    LDA $0577                   ; BCA0
    CMP #$01                    ; BCA3
    BNE B141_BCB6               ; BCA5
    INC $05BD                   ; BCA7
    LDA $05BE                   ; BCAA
    CLC                         ; BCAD
    ADC #$10                    ; BCAE
    STA $05BE                   ; BCB0
    JMP B141_BC8E               ; BCB3
B141_BCB6:
    RTS                         ; BCB6
CountOpenCellsBelowTypeF:
; cells of value 1 under $05BF/$05C0 into $05C1/$05C2
    LDA $05BF                   ; BCB7
    CMP $057B                   ; BCBA
    BNE B141_BCCA               ; BCBD
    LDA $05C0                   ; BCBF
    CLC                         ; BCC2
    ADC #$01                    ; BCC3
    CMP $057A                   ; BCC5
    BEQ B141_BD06               ; BCC8
B141_BCCA:
    LDA #$00                    ; BCCA
    STA $05C1                   ; BCCC
    STA $05C2                   ; BCCF
    LDA $05BF                   ; BCD2
    STA $0590                   ; BCD5
    LDA $05C0                   ; BCD8
    STA $0591                   ; BCDB
B141_BCDE:
    INC $0591                   ; BCDE
    LDA $0590                   ; BCE1
    STA $0574                   ; BCE4
    LDA $0591                   ; BCE7
    STA $0573                   ; BCEA
    JSR ReadGridCell            ; BCED
    LDA $0577                   ; BCF0
    CMP #$01                    ; BCF3
    BNE B141_BD06               ; BCF5
    INC $05C1                   ; BCF7
    LDA $05C2                   ; BCFA
    CLC                         ; BCFD
    ADC #$10                    ; BCFE
    STA $05C2                   ; BD00
    JMP B141_BCDE               ; BD03
B141_BD06:
    RTS                         ; BD06
ClearCellsAroundTarget:
; for the cells right, left, below and above $05C3/$05C4: CheckPlayerAtTargetCell, and RecordCellTypeAndClear unless the cell is 0, 1 or $11
    INC $05C3                   ; BD07
    LDA $05C3                   ; BD0A
    STA $0574                   ; BD0D
    LDA $05C4                   ; BD10
    STA $0573                   ; BD13
    JSR CheckPlayerAtTargetCell ; BD16
    JSR ReadGridCell            ; BD19
    LDA $0577                   ; BD1C
    CMP #$11                    ; BD1F
    BEQ B141_BD33               ; BD21
    LDA $0577                   ; BD23
    CMP #$00                    ; BD26
    BEQ B141_BD33               ; BD28
    AND #$0F                    ; BD2A
    CMP #$01                    ; BD2C
    BEQ B141_BD33               ; BD2E
    JSR RecordCellTypeAndClear  ; BD30
B141_BD33:
    DEC $05C3                   ; BD33
    DEC $05C3                   ; BD36
    LDA $05C3                   ; BD39
    STA $0574                   ; BD3C
    LDA $05C4                   ; BD3F
    STA $0573                   ; BD42
    JSR CheckPlayerAtTargetCell ; BD45
    JSR ReadGridCell            ; BD48
    LDA $0577                   ; BD4B
    CMP #$11                    ; BD4E
    BEQ B141_BD62               ; BD50
    LDA $0577                   ; BD52
    CMP #$00                    ; BD55
    BEQ B141_BD62               ; BD57
    AND #$0F                    ; BD59
    CMP #$01                    ; BD5B
    BEQ B141_BD62               ; BD5D
    JSR RecordCellTypeAndClear  ; BD5F
B141_BD62:
    INC $05C3                   ; BD62
    INC $05C4                   ; BD65
    LDA $05C4                   ; BD68
    STA $0573                   ; BD6B
    LDA $05C3                   ; BD6E
    STA $0574                   ; BD71
    JSR CheckPlayerAtTargetCell ; BD74
    JSR ReadGridCell            ; BD77
    LDA $0577                   ; BD7A
    CMP #$11                    ; BD7D
    BEQ B141_BD91               ; BD7F
    LDA $0577                   ; BD81
    CMP #$00                    ; BD84
    BEQ B141_BD91               ; BD86
    AND #$0F                    ; BD88
    CMP #$01                    ; BD8A
    BEQ B141_BD91               ; BD8C
    JSR RecordCellTypeAndClear  ; BD8E
B141_BD91:
    DEC $05C4                   ; BD91
    DEC $05C4                   ; BD94
    LDA $05C4                   ; BD97
    STA $0573                   ; BD9A
    LDA $05C3                   ; BD9D
    STA $0574                   ; BDA0
    JSR CheckPlayerAtTargetCell ; BDA3
    JSR ReadGridCell            ; BDA6
    LDA $0577                   ; BDA9
    CMP #$11                    ; BDAC
    BEQ B141_BDC0               ; BDAE
    LDA $0577                   ; BDB0
    CMP #$00                    ; BDB3
    BEQ B141_BDC0               ; BDB5
    AND #$0F                    ; BDB7
    CMP #$01                    ; BDB9
    BEQ B141_BDC0               ; BDBB
    JSR RecordCellTypeAndClear  ; BDBD
B141_BDC0:
    RTS                         ; BDC0
AddScore100:
; score digit $05A4 + 1 with carry into $05A3; at 9999 all four digits $05A3-$05A6 = 9
    LDA $05A4                   ; BDC1
    CMP #$09                    ; BDC4
    BCS B141_BDCC               ; BDC6
    INC $05A4                   ; BDC8
    RTS                         ; BDCB
B141_BDCC:
    LDA $05A3                   ; BDCC
    CMP #$09                    ; BDCF
    BCS B141_BDDC               ; BDD1
    LDA #$00                    ; BDD3
    STA $05A4                   ; BDD5
    INC $05A3                   ; BDD8
    RTS                         ; BDDB
B141_BDDC:
    LDA #$09                    ; BDDC
    STA $05A3                   ; BDDE
    STA $05A4                   ; BDE1
    STA $05A5                   ; BDE4
    STA $05A6                   ; BDE7
    RTS                         ; BDEA
DrawScoreCopy:
; score digits $05A3-$05A6 at nametable offsets $A6/$A8/$AA/$AC with QueueDigit1x2Copy (a second copy of DrawScore in this bank)
    LDA $05A3                   ; BDEB
    ASL A                       ; BDEE
    TAY                         ; BDEF
    LDA #$A6                    ; BDF0
    STA $02                     ; BDF2
    LDA #$00                    ; BDF4
    STA $03                     ; BDF6
    JSR QueueDigit1x2Copy       ; BDF8
    LDA $05A4                   ; BDFB
    ASL A                       ; BDFE
    TAY                         ; BDFF
    LDA #$A8                    ; BE00
    STA $02                     ; BE02
    LDA #$00                    ; BE04
    STA $03                     ; BE06
    JSR QueueDigit1x2Copy       ; BE08
    LDA $05A5                   ; BE0B
    ASL A                       ; BE0E
    TAY                         ; BE0F
    LDA #$AA                    ; BE10
    STA $02                     ; BE12
    LDA #$00                    ; BE14
    STA $03                     ; BE16
    JSR QueueDigit1x2Copy       ; BE18
    LDA $05A6                   ; BE1B
    ASL A                       ; BE1E
    TAY                         ; BE1F
    LDA #$AC                    ; BE20
    STA $02                     ; BE22
    LDA #$00                    ; BE24
    STA $03                     ; BE26
    JSR QueueDigit1x2Copy       ; BE28
    RTS                         ; BE2B
QueueDigit1x2Copy:
; 1 x 2 block from the table $BE42 by Y, QueueScreenBlockX2 at ($02) (copy of QueueDigit1x2)
    LDA B141_BE42,Y             ; BE2C
    STA $04                     ; BE2F
    LDA B141_BE43,Y             ; BE31
    STA $05                     ; BE34
    LDA #$01                    ; BE36
    STA $06                     ; BE38
    LDA #$02                    ; BE3A
    STA $07                     ; BE3C
    JSR QueueScreenBlockX2      ; BE3E
    RTS                         ; BE41
B141_BE42:
; data region $283E42-$283E55 (table): bank 141: digit tile words at $BE42 for digits 0-9 (10 words), read by QueueDigit1x2Copy $BE2C/$BE31 with the score digit * 2 from DrawScoreCopy ($BAAE)
    .byte $00
B141_BE43:
    .byte $0A,$02,$0A,$04,$0A,$06,$0A,$08,$0A,$0A,$0A,$0C,$0A,$0E,$0A,$10
    .byte $0A,$12,$0A
; data region $283E56-$283E63 (code): bank 141: object handler code from $A350, the handler word of the action record at $A346, which EVTRunFun jumps to (JMP ($0004)) after EVTCVTFun copied it to $0B74/$0B8E
    .byte $A9,$00,$9D,$68,$08,$9D,$B6,$08,$A9,$00,$9D,$F2,$0A,$60
B141_BE64:
    LDA #$00                    ; BE64
    STA $05C5                   ; BE66
    RTS                         ; BE69
CheckCellBelowIsTypeDtoF:
; row $0573 + 1; if the cell $0577 has low nibble 6: $05C5 = 1, and cell $06/$16/$26 picks the position of object type D/E/F into $05C3/$05C4 for BD07
    INC $0573                   ; BE6A
    LDA $0577                   ; BE6D
    AND #$0F                    ; BE70
    CMP #$06                    ; BE72
    BNE B141_BE64               ; BE74
    LDA #$01                    ; BE76
    STA $05C5                   ; BE78
    LDA $0577                   ; BE7B
    STA $05CC                   ; BE7E
    JSR ReadGridCell            ; BE81
    LDA $0577                   ; BE84
    CMP #$06                    ; BE87
    BNE B141_BE9B               ; BE89
    LDA $05B8                   ; BE8B
    STA $05C4                   ; BE8E
    LDA $05B7                   ; BE91
    STA $05C3                   ; BE94
    JSR ClearCellsAroundTarget  ; BE97
    RTS                         ; BE9A
B141_BE9B:
    CMP #$16                    ; BE9B
    BNE B141_BEAF               ; BE9D
    LDA $05BC                   ; BE9F
    STA $05C4                   ; BEA2
    LDA $05BB                   ; BEA5
    STA $05C3                   ; BEA8
    JSR ClearCellsAroundTarget  ; BEAB
    RTS                         ; BEAE
B141_BEAF:
    CMP #$26                    ; BEAF
    BNE B141_BE64               ; BEB1
    LDA $05C0                   ; BEB3
    STA $05C4                   ; BEB6
    LDA $05BF                   ; BEB9
    STA $05C3                   ; BEBC
    JSR ClearCellsAroundTarget  ; BEBF
    RTS                         ; BEC2
ChooseTypeCChaseDirection:
; direction $05CB toward the player: 2 (left) or 1 (right) by column $05C6 against $057B; same column: ChooseTypeCVerticalDirection
    LDA $05C6                   ; BEC3
    CMP $057B                   ; BEC6
    BEQ ChooseTypeCVerticalDirection; BEC9
    BCC B141_BED3               ; BECB
    LDA #$02                    ; BECD
    STA $05CB                   ; BECF
    RTS                         ; BED2
B141_BED3:
    LDA #$01                    ; BED3
    STA $05CB                   ; BED5
    RTS                         ; BED8
ChooseTypeCVerticalDirection:
; direction $05CB = 8 (up) if row $05C7 >= player row $057A, else 4 (down)
    LDA $05C7                   ; BED9
    CMP $057A                   ; BEDC
    BCC B141_BEE7               ; BEDF
    LDA #$08                    ; BEE1
    STA $05CB                   ; BEE3
    RTS                         ; BEE6
B141_BEE7:
    LDA #$04                    ; BEE7
    STA $05CB                   ; BEE9
    RTS                         ; BEEC
ContinueTypeCStep:
; type C handler ($AD69) while its step counter $05CA < $1F: by direction $05CB step + 1 and SetTypeCMovingUp/Down/Left/Right
    LDA $05CB                   ; BEED
    AND #$08                    ; BEF0
    BEQ B141_BEFA               ; BEF2
    INC $05CA                   ; BEF4
    JMP SetTypeCMovingUp        ; BEF7
B141_BEFA:
    LDA $05CB                   ; BEFA
    AND #$04                    ; BEFD
    BEQ B141_BF07               ; BEFF
    INC $05CA                   ; BF01
    JMP SetTypeCMovingDown      ; BF04
B141_BF07:
    LDA $05CB                   ; BF07
    AND #$02                    ; BF0A
    BEQ B141_BF14               ; BF0C
    INC $05CA                   ; BF0E
    JMP SetTypeCMovingLeft      ; BF11
B141_BF14:
    LDA $05CB                   ; BF14
    AND #$01                    ; BF17
    BEQ B141_BF21               ; BF19
    INC $05CA                   ; BF1B
    JMP SetTypeCMovingRight     ; BF1E
B141_BF21:
    RTS                         ; BF21
B141_BF22:
    .byte $00
B141_BF23:
    .byte $00
; data region $283F24-$283F37 (table): bank 141: target cell (column, row) per level at $BF22, word per level, read at $B30B/$B311 and $B404/$B40C with the level $057C * 2; levels run 1-10 (INC $057C at $B4B2, CMP #$0B), so $BF24-$BF37
    .byte $0C,$09,$0B,$0D,$0E,$08,$01,$0D,$01,$0D,$0C,$0D,$0B,$0D,$0D,$0D
    .byte $0C,$0A,$06,$0D
SetObjectAction:
; A into the action $081A,X, conversion requested (EVTConvert bit 7)
    STA $081A,X                 ; BF38
    LDA $0A56,X                 ; BF3B
    AND #$8F                    ; BF3E
    ORA #$80                    ; BF40
    STA $0A56,X                 ; BF42
    RTS                         ; BF45
PlaceObjectAtCell:
; object X: X = column $0592 * 16 + 8, Y = row $0593 * 16 + 8
    LDA $0592                   ; BF46
    ASL A                       ; BF49
    ASL A                       ; BF4A
    ASL A                       ; BF4B
    ASL A                       ; BF4C
    CLC                         ; BF4D
    ADC #$08                    ; BF4E
    STA $08B6,X                 ; BF50
    LDA $0593                   ; BF53
    ASL A                       ; BF56
    ASL A                       ; BF57
    ASL A                       ; BF58
    ASL A                       ; BF59
    CLC                         ; BF5A
    ADC #$08                    ; BF5B
    STA $0868,X                 ; BF5D
    RTS                         ; BF60
    .byte $A9
; data region $283F62-$283F7C (code): code that decoded code at $B6E0 (bank 141) branches, falls or calls into; not decoded by disasm.py
    .byte $00,$85,$04,$A9,$0B,$85,$05,$A9,$DA,$85,$02,$A9,$03,$85,$03,$A9
    .byte $06,$85,$06,$A9,$02,$85,$07,$20,$10,$D5,$60
StopObjectSaveTypeCCell:
; StopObject, then the type C grid row/column $05C7/$05C6 saved in $05C9/$05C8
    JSR StopObject              ; BF7D
    LDA $05C7                   ; BF80
    STA $05C9                   ; BF83
    LDA $05C6                   ; BF86
    STA $05C8                   ; BF89
    RTS                         ; BF8C
LoadSavedTypeCCell:
; cell cursor row $0573 / column $0574 = the saved $05C9/$05C8
    LDA $05C9                   ; BF8D
    STA $0573                   ; BF90
    LDA $05C8                   ; BF93
    STA $0574                   ; BF96
    RTS                         ; BF99
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
