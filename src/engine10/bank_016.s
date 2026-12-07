; Shared engine (10 games) -- bank $016, file $02C000-$02DFFF, CPU $A000-$BFFF
; code 520 bytes, CPU data 151, graphics 0, untouched 7521
.segment "BANK_016"

    .byte $06,$17,$A0,$A1,$A0,$B2,$A0,$C2,$A0,$FE,$A0,$1E,$A1,$0E,$A1,$43
    .byte $A1,$33,$A1,$53,$A1,$1E,$A2,$19,$A0,$1B,$A0,$1D,$A0,$26,$A0,$10
    .byte $01,$00,$00,$00,$00,$44
    JSR B016_A29D               ; A026
    JSR B016_A163               ; A029
    LDA $34                     ; A02C
    AND #$08                    ; A02E
    BEQ B016_A049               ; A030
    LDA #$FE                    ; A032
    STA $05A0,X                 ; A034
    LDA #$FF                    ; A037
    STA $05A8,X                 ; A039
    LDA #$FF                    ; A03C
    STA $05B0,X                 ; A03E
    LDA $0498,X                 ; A041
    BMI B016_A049               ; A044
    JSR LE9F4                   ; A046
B016_A049:
    LDA $34                     ; A049
    AND #$04                    ; A04B
    BEQ B016_A066               ; A04D
    LDA #$02                    ; A04F
    STA $05A0,X                 ; A051
    LDA #$00                    ; A054
    STA $05A8,X                 ; A056
    LDA #$00                    ; A059
    STA $05B0,X                 ; A05B
    LDA $0498,X                 ; A05E
    BPL B016_A066               ; A061
    JSR LE9F4                   ; A063
B016_A066:
    LDA $34                     ; A066
    AND #$02                    ; A068
    BEQ B016_A083               ; A06A
    LDA #$FE                    ; A06C
    STA $05B8,X                 ; A06E
    LDA #$FF                    ; A071
    STA $05C0,X                 ; A073
    LDA #$FF                    ; A076
    STA $05C8,X                 ; A078
    LDA $04B0,X                 ; A07B
    BMI B016_A083               ; A07E
    JSR LEA00                   ; A080
B016_A083:
    LDA $34                     ; A083
    AND #$01                    ; A085
    BEQ B016_A0A0               ; A087
    LDA #$02                    ; A089
    STA $05B8,X                 ; A08B
    LDA #$00                    ; A08E
    STA $05C0,X                 ; A090
    LDA #$00                    ; A093
    STA $05C8,X                 ; A095
    LDA $04B0,X                 ; A098
    BPL B016_A0A0               ; A09B
    JSR LEA00                   ; A09D
B016_A0A0:
    RTS                         ; A0A0
    .byte $A3,$A0,$A5,$A0,$A7,$A0,$B1,$A0,$30,$02,$00,$00,$00,$00,$45,$FF
    RTS                         ; A0B1
    .byte $B4,$A0,$B6,$A0,$B8,$A0,$C1,$A0,$10,$01,$00,$00,$00,$00,$46,$60
    .byte $C4,$A0,$C6,$A0,$C8,$A0,$D3,$A0,$10,$01,$00,$00,$00,$00,$47,$48
    .byte $49
    LDA $0620                   ; A0D3
    CMP #$03                    ; A0D6
    BCS B016_A0E9               ; A0D8
    LDA $04B8,X                 ; A0DA
    ORA #$20                    ; A0DD
    STA $04B8,X                 ; A0DF
    LDA $0620                   ; A0E2
    STA $0478,X                 ; A0E5
    RTS                         ; A0E8
B016_A0E9:
    JSR LE7A8                   ; A0E9
    LDA #$09                    ; A0EC
    STA $A0                     ; A0EE
    JSR B016_A250               ; A0F0
    LDA #$00                    ; A0F3
    STA $0620                   ; A0F5
    LDA #$45                    ; A0F8
    JSR LE1B5                   ; A0FA
    RTS                         ; A0FD
    .byte $00,$A1,$02,$A1,$04,$A1,$0D,$A1,$10,$01,$00,$00,$00,$00,$4B
    RTS                         ; A10D
    .byte $10,$A1,$12,$A1,$14,$A1,$1D,$A1,$10,$01,$00,$00,$00,$00,$4D,$60
    .byte $20,$A1,$22,$A1,$24,$A1,$32,$A1,$20,$06,$00,$00,$00,$00,$4C,$FF
    .byte $4C,$FF,$4C,$FF
    RTS                         ; A132
    .byte $35,$A1,$37,$A1,$39,$A1,$42,$A1,$10,$01,$00,$00,$00,$00,$4F
    RTS                         ; A142
    .byte $45,$A1,$47,$A1,$49,$A1,$52,$A1,$10,$01,$00,$00,$00,$00,$4E,$60
    .byte $55,$A1,$57,$A1,$59,$A1,$62,$A1,$10,$01,$00,$00,$00,$00,$50
    RTS                         ; A162
B016_A163:
    LDA #$32                    ; A163
    STA $00                     ; A165
    LDA #$06                    ; A167
    STA $01                     ; A169
    LDA #$76                    ; A16B
    STA $02                     ; A16D
    LDA #$A1                    ; A16F
    STA $03                     ; A171
    JMP B016_A202               ; A173
    LDA $0438,X                 ; A176
    SEC                         ; A179
    SBC $0633,Y                 ; A17A
    BCS B016_A184               ; A17D
    EOR #$FF                    ; A17F
    CLC                         ; A181
    ADC #$01                    ; A182
B016_A184:
    STA $0607                   ; A184
    LDA $0607                   ; A187
    CMP #$04                    ; A18A
    BCS B016_A1AF               ; A18C
    JSR B016_A194               ; A18E
    JMP B016_A1AF               ; A191
B016_A194:
    LDA $0420,X                 ; A194
    SEC                         ; A197
    SBC $0634,Y                 ; A198
    BCS B016_A1A2               ; A19B
    EOR #$FF                    ; A19D
    CLC                         ; A19F
    ADC #$01                    ; A1A0
B016_A1A2:
    STA $0608                   ; A1A2
    LDA $0608                   ; A1A5
    CMP #$04                    ; A1A8
    BCC B016_A1B0               ; A1AA
    JMP B016_A1AF               ; A1AC
B016_A1AF:
    RTS                         ; A1AF
B016_A1B0:
    LDA #$1B                    ; A1B0
    STA $07CD                   ; A1B2
    JSR LE7A8                   ; A1B5
    LDA $0632,Y                 ; A1B8
    CMP #$04                    ; A1BB
    BNE B016_A1EB               ; A1BD
    .byte $A9,$07,$85,$A0,$20,$50,$A2,$AD,$17,$06,$18,$69,$03,$C9,$36,$B0
    .byte $06,$18,$69,$03,$8D,$17,$06,$AD,$14,$06,$C9,$06,$D0,$05,$A9,$FF
    .byte $8D,$14,$06,$EE,$14,$06,$A9,$44,$20,$B5,$E1,$60
B016_A1EB:
    INC $0620                   ; A1EB
    LDA $0620                   ; A1EE
    CMP #$03                    ; A1F1
    BCS B016_A201               ; A1F3
    LDA #$08                    ; A1F5
    STA $A0                     ; A1F7
    JSR B016_A250               ; A1F9
    LDA #$44                    ; A1FC
    JSR LE1B5                   ; A1FE
B016_A201:
    RTS                         ; A201
B016_A202:
    LDY #$00                    ; A202
B016_A204:
    LDA ($00),Y                 ; A204
    AND #$01                    ; A206
    BNE B016_A21D               ; A208
    LDA #$A2                    ; A20A
    PHA                         ; A20C
    LDA #$13                    ; A20D
    PHA                         ; A20F
    JMP ($0002)                 ; A210
    .byte $EA
    TYA                         ; A214
    CLC                         ; A215
    ADC $0603                   ; A216
    TAY                         ; A219
    JMP B016_A204               ; A21A
B016_A21D:
    RTS                         ; A21D
    .byte $20,$A2,$22,$A2,$24,$A2,$2D,$A2,$80,$01,$00,$00,$00,$00,$51
    LDA $3D                     ; A22D
    BNE B016_A235               ; A22F
    .byte $20,$A8,$E7,$60
B016_A235:
    LDA #$80                    ; A235
    STA $04C8,X                 ; A237
    LDA #$60                    ; A23A
    STA $0448,X                 ; A23C
    LDA #$80                    ; A23F
    STA $0450,X                 ; A241
    LDA $0458,X                 ; A244
    CMP #$FF                    ; A247
    BEQ B016_A24F               ; A249
    LDA #$80                    ; A24B
    STA $3D                     ; A24D
B016_A24F:
    RTS                         ; A24F
B016_A250:
    LDA #$00                    ; A250
    STA $A1                     ; A252
    LDA #$00                    ; A254
    STA $A2                     ; A256
    LDA #$00                    ; A258
    STA $A3                     ; A25A
    LDA #$68                    ; A25C
    STA $A4                     ; A25E
    LDA #$00                    ; A260
    STA $A5                     ; A262
    LDA #$78                    ; A264
    STA $A6                     ; A266
    LDA #$00                    ; A268
    STA $A7                     ; A26A
    LDA #$01                    ; A26C
    STA $0602                   ; A26E
    LDA #$00                    ; A271
    STA $A8                     ; A273
    LDA #$00                    ; A275
    STA $A9                     ; A277
    LDA #$FF                    ; A279
    STA $AA                     ; A27B
    LDA #$00                    ; A27D
    STA $AB                     ; A27F
    LDA #$06                    ; A281
    STA $AC                     ; A283
    LDA #$07                    ; A285
    STA $AD                     ; A287
    LDA #$04                    ; A289
    STA $AE                     ; A28B
    LDA #$00                    ; A28D
    STA $AF                     ; A28F
    LDA #$A0                    ; A291
    STA $04                     ; A293
    LDA #$00                    ; A295
    STA $05                     ; A297
    JSR LEA95                   ; A299
    RTS                         ; A29C
B016_A29D:
    LDA $0420,X                 ; A29D
    CMP #$80                    ; A2A0
    BCS B016_A2B9               ; A2A2
    LDA $0498,X                 ; A2A4
    BPL B016_A2CE               ; A2A7
    LDA $0420,X                 ; A2A9
    CMP #$2C                    ; A2AC
    BCS B016_A2CE               ; A2AE
    JSR LE9F4                   ; A2B0
    JSR LE9D5                   ; A2B3
    JSR LEA13                   ; A2B6
B016_A2B9:
    LDA $0498,X                 ; A2B9
    BMI B016_A2CE               ; A2BC
    LDA $0420,X                 ; A2BE
    CMP #$D4                    ; A2C1
    BCC B016_A2CE               ; A2C3
    JSR LE9F4                   ; A2C5
    JSR LE9D5                   ; A2C8
    JSR LEA13                   ; A2CB
B016_A2CE:
    LDA $0438,X                 ; A2CE
    CMP #$80                    ; A2D1
    BCS B016_A2EA               ; A2D3
    LDA $04B0,X                 ; A2D5
    BPL B016_A2FF               ; A2D8
    LDA $0438,X                 ; A2DA
    CMP #$1C                    ; A2DD
    BCS B016_A2FF               ; A2DF
    JSR LEA00                   ; A2E1
    JSR LE9E1                   ; A2E4
    JSR LEA1E                   ; A2E7
B016_A2EA:
    LDA $04B0,X                 ; A2EA
    BMI B016_A2FF               ; A2ED
    LDA $0438,X                 ; A2EF
    CMP #$E4                    ; A2F2
    BCC B016_A2FF               ; A2F4
    JSR LEA00                   ; A2F6
    JSR LE9E1                   ; A2F9
    JSR LEA1E                   ; A2FC
B016_A2FF:
    RTS                         ; A2FF
    .incbin "baserom.bin", $02C300, $1D00   ; 0% read by CPU
