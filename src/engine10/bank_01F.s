; Shared engine (10 games) -- bank $01F, file $03E000-$03FFFF, CPU $E000-$FFFF
; code 6547 bytes, CPU data 178, graphics 0, untouched 2216
.segment "BANK_01F"

LE000:
    .byte $0F
LE001:
    .byte $A9,$FF,$85,$0D,$60,$A6,$0D,$CA,$9D,$00,$04,$86,$0D,$60,$A6,$0D
    .byte $BD,$00,$04,$E6,$0D,$60,$A4,$0D,$88,$99,$00,$04,$84,$0D,$60,$A4
    .byte $0D,$B9,$00,$04,$E6,$0D,$60
RandomNext:
    LDA $3E                     ; E028
    ASL A                       ; E02A
    ASL A                       ; E02B
    STA $0F                     ; E02C
    ASL A                       ; E02E
    ASL A                       ; E02F
    CLC                         ; E030
    ADC $0F                     ; E031
    SEC                         ; E033
    ADC $3E                     ; E034
    STA $3E                     ; E036
    RTS                         ; E038
CopyMemory:
    LDY #$00                    ; E039
LE03B:
    LDA ($04),Y                 ; E03B
    STA ($02),Y                 ; E03D
    LDA $04                     ; E03F
    CLC                         ; E041
    ADC #$01                    ; E042
    STA $04                     ; E044
    LDA $05                     ; E046
    ADC #$00                    ; E048
    STA $05                     ; E04A
    LDA $02                     ; E04C
    CLC                         ; E04E
    ADC #$01                    ; E04F
    STA $02                     ; E051
    LDA $03                     ; E053
    ADC #$00                    ; E055
    STA $03                     ; E057
    LDA $06                     ; E059
    SEC                         ; E05B
    SBC #$01                    ; E05C
    STA $06                     ; E05E
    LDA $07                     ; E060
    SBC #$00                    ; E062
    STA $07                     ; E064
    LDA $06                     ; E066
    ORA $07                     ; E068
    BNE LE03B                   ; E06A
    RTS                         ; E06C
FillMemory:
    LDY #$00                    ; E06D
LE06F:
    LDA $00                     ; E06F
    STA ($02),Y                 ; E071
    LDA $02                     ; E073
    CLC                         ; E075
    ADC #$01                    ; E076
    STA $02                     ; E078
    LDA $03                     ; E07A
    ADC #$00                    ; E07C
    STA $03                     ; E07E
    LDA $06                     ; E080
    SEC                         ; E082
    SBC #$01                    ; E083
    STA $06                     ; E085
    LDA $07                     ; E087
    SBC #$00                    ; E089
    STA $07                     ; E08B
    LDA $06                     ; E08D
    ORA $07                     ; E08F
    BNE LE06F                   ; E091
    RTS                         ; E093
WaitNMI:
; waits until frame counter $24 (incremented by the NMI routine) changes
    LDA $24                     ; E094
LE096:
    CMP $24                     ; E096
    BEQ LE096                   ; E098
    RTS                         ; E09A
WaitVBlankStart:
    LDA PPUSTATUS               ; E09B
    BMI WaitVBlankStart         ; E09E
LE0A0:
    LDA PPUSTATUS               ; E0A0
    BPL LE0A0                   ; E0A3
    RTS                         ; E0A5
WaitVBlankEnd:
    LDA PPUSTATUS               ; E0A6
    BPL WaitVBlankEnd           ; E0A9
LE0AB:
    LDA PPUSTATUS               ; E0AB
    BMI LE0AB                   ; E0AE
    RTS                         ; E0B0
UploadPalette:
    LDA $18                     ; E0B1
    AND #$7F                    ; E0B3
    AND #$FB                    ; E0B5
    STA PPUCTRL                 ; E0B7
    TSX                         ; E0BA
    STX $37                     ; E0BB
    LDX #$5F                    ; E0BD
    TXS                         ; E0BF
    LDA #$3F                    ; E0C0
    STA PPUADDR                 ; E0C2
    LDA #$00                    ; E0C5
    STA PPUADDR                 ; E0C7
    PLA                         ; E0CA
    STA PPUDATA                 ; E0CB
    PLA                         ; E0CE
    STA PPUDATA                 ; E0CF
    PLA                         ; E0D2
    STA PPUDATA                 ; E0D3
    PLA                         ; E0D6
    STA PPUDATA                 ; E0D7
    PLA                         ; E0DA
    STA PPUDATA                 ; E0DB
    PLA                         ; E0DE
    STA PPUDATA                 ; E0DF
    PLA                         ; E0E2
    STA PPUDATA                 ; E0E3
    PLA                         ; E0E6
    STA PPUDATA                 ; E0E7
    PLA                         ; E0EA
    STA PPUDATA                 ; E0EB
    PLA                         ; E0EE
    STA PPUDATA                 ; E0EF
    PLA                         ; E0F2
    STA PPUDATA                 ; E0F3
    PLA                         ; E0F6
    STA PPUDATA                 ; E0F7
    PLA                         ; E0FA
    STA PPUDATA                 ; E0FB
    PLA                         ; E0FE
    STA PPUDATA                 ; E0FF
    PLA                         ; E102
    STA PPUDATA                 ; E103
    PLA                         ; E106
    STA PPUDATA                 ; E107
    PLA                         ; E10A
    STA PPUDATA                 ; E10B
    PLA                         ; E10E
    STA PPUDATA                 ; E10F
    PLA                         ; E112
    STA PPUDATA                 ; E113
    PLA                         ; E116
    STA PPUDATA                 ; E117
    PLA                         ; E11A
    STA PPUDATA                 ; E11B
    PLA                         ; E11E
    STA PPUDATA                 ; E11F
    PLA                         ; E122
    STA PPUDATA                 ; E123
    PLA                         ; E126
    STA PPUDATA                 ; E127
    PLA                         ; E12A
    STA PPUDATA                 ; E12B
    PLA                         ; E12E
    STA PPUDATA                 ; E12F
    PLA                         ; E132
    STA PPUDATA                 ; E133
    PLA                         ; E136
    STA PPUDATA                 ; E137
    PLA                         ; E13A
    STA PPUDATA                 ; E13B
    PLA                         ; E13E
    STA PPUDATA                 ; E13F
    PLA                         ; E142
    STA PPUDATA                 ; E143
    PLA                         ; E146
    STA PPUDATA                 ; E147
    LDX $37                     ; E14A
    TXS                         ; E14C
    RTS                         ; E14D
FlushVramQueue:
    LDY $2A                     ; E14E
    CPY $2B                     ; E150
    BEQ LE19F                   ; E152
LE154:
    LDA $0300,Y                 ; E154
    STA PPUADDR                 ; E157
    INY                         ; E15A
    LDA $0300,Y                 ; E15B
    STA PPUADDR                 ; E15E
    INY                         ; E161
    LDA $0300,Y                 ; E162
    AND #$80                    ; E165
    BEQ LE172                   ; E167
    LDA $18                     ; E169
    AND #$7F                    ; E16B
    ORA #$04                    ; E16D
    STA PPUCTRL                 ; E16F
LE172:
    LDA $0300,Y                 ; E172
    AND #$40                    ; E175
    BEQ LE182                   ; E177
    LDA $18                     ; E179
    AND #$7F                    ; E17B
    AND #$FB                    ; E17D
    STA PPUCTRL                 ; E17F
LE182:
    LDA $0300,Y                 ; E182
    AND #$3F                    ; E185
    TAX                         ; E187
    INY                         ; E188
LE189:
    LDA $0300,Y                 ; E189
    STA PPUDATA                 ; E18C
    INY                         ; E18F
    DEX                         ; E190
    BPL LE189                   ; E191
    CPY $2B                     ; E193
    BNE LE154                   ; E195
    STY $2A                     ; E197
    LDA #$00                    ; E199
    STA $2A                     ; E19B
    STA $2B                     ; E19D
LE19F:
    RTS                         ; E19F
JumpTableA:
    ASL A                       ; E1A0
    TAY                         ; E1A1
    INY                         ; E1A2
    PLA                         ; E1A3
    STA $04                     ; E1A4
    PLA                         ; E1A6
    STA $05                     ; E1A7
    LDA ($04),Y                 ; E1A9
    STA $02                     ; E1AB
    INY                         ; E1AD
    LDA ($04),Y                 ; E1AE
    STA $03                     ; E1B0
    JMP ($0002)                 ; E1B2
SetStateMajor:
    STA $2D                     ; E1B5
    LDA #$00                    ; E1B7
    STA $2C                     ; E1B9
    RTS                         ; E1BB
NextStateMajor:
    .byte $A5,$2D,$29,$F0,$18,$69,$10,$85,$2D,$A9,$00,$85,$2C,$60
IncStateMajor:
    .byte $E6,$2D,$A9,$00,$85,$2C,$60
SetStateMinor:
    .byte $85,$2C,$60
NextStateMinor:
    .byte $A5,$2C,$29,$F0,$18,$69,$10,$85,$2C,$60
IncStateMinor:
    .byte $E6,$2C,$60
MapRom8000:
    LDA #$06                    ; E1E1
    STA $30                     ; E1E3
    STA $8000                   ; E1E5
    LDA $2E                     ; E1E8
    STA $8001                   ; E1EA
    RTS                         ; E1ED
MapRomA000:
    LDA #$07                    ; E1EE
    STA $30                     ; E1F0
    STA $8000                   ; E1F2
    LDA $2F                     ; E1F5
    STA $8001                   ; E1F7
    RTS                         ; E1FA
WriteChrBanks:
    LDA #$00                    ; E1FB
    STA $8000                   ; E1FD
    LDA $3F                     ; E200
    STA $8001                   ; E202
    LDA #$01                    ; E205
    STA $8000                   ; E207
    LDA $40                     ; E20A
    STA $8001                   ; E20C
    LDA #$02                    ; E20F
    STA $8000                   ; E211
    LDA $41                     ; E214
    STA $8001                   ; E216
    LDA #$03                    ; E219
    STA $8000                   ; E21B
    LDA $42                     ; E21E
    STA $8001                   ; E220
    LDA #$04                    ; E223
    STA $8000                   ; E225
    LDA $43                     ; E228
    STA $8001                   ; E22A
    LDA #$05                    ; E22D
    STA $8000                   ; E22F
    LDA $44                     ; E232
    STA $8001                   ; E234
    RTS                         ; E237
BiosKeyFun:
    JSR ReadPadsTwice           ; E238
    RTS                         ; E23B
ReadPadsTwice:
    LDX #$00                    ; E23C
    JSR ReadPadsRaw             ; E23E
    LDX #$02                    ; E241
    JSR ReadPadsRaw             ; E243
    LDA $00                     ; E246
    CMP $02                     ; E248
    BNE LE267                   ; E24A
    LDA $01                     ; E24C
    CMP $03                     ; E24E
    BNE LE267                   ; E250
    LDX #$00                    ; E252
    JSR UpdatePadEdges          ; E254
    INX                         ; E257
UpdatePadEdges:
    LDA $00,X                   ; E258
    STA $0F                     ; E25A
    EOR $34,X                   ; E25C
    AND $00,X                   ; E25E
    STA $32,X                   ; E260
    LDA $0F                     ; E262
    STA $34,X                   ; E264
    RTS                         ; E266
LE267:
    LDA #$00                    ; E267
    STA $34                     ; E269
    STA $35                     ; E26B
    STA $32                     ; E26D
    STA $33                     ; E26F
    RTS                         ; E271
ReadPadsRaw:
    LDA #$01                    ; E272
    STA JOY1                    ; E274
    LDA #$00                    ; E277
    STA JOY1                    ; E279
    LDY #$08                    ; E27C
LE27E:
    LDA JOY1                    ; E27E
    AND #$01                    ; E281
    STA $04                     ; E283
    LSR A                       ; E285
    ORA $04                     ; E286
    LSR A                       ; E288
    ROL $00,X                   ; E289
    LDA JOY2                    ; E28B
    AND #$01                    ; E28E
    STA $05                     ; E290
    LSR A                       ; E292
    ORA $05                     ; E293
    LSR A                       ; E295
    ROL $01,X                   ; E296
    DEY                         ; E298
    BNE LE27E                   ; E299
    RTS                         ; E29B
LE29C:
    RTS                         ; E29C
UploadMapRow:
; when $83 bit 4 is set: clears it and copies 32 bytes from $0100 (stack page) to PPU address $85/$84, +1 increment
    LDA $83                     ; E29D
    AND #$10                    ; E29F
    BEQ LE29C                   ; E2A1
    LDA $83                     ; E2A3
    AND #$EF                    ; E2A5
    STA $83                     ; E2A7
    LDA $18                     ; E2A9
    AND #$7F                    ; E2AB
    AND #$FB                    ; E2AD
    STA PPUCTRL                 ; E2AF
    TSX                         ; E2B2
    STX $37                     ; E2B3
    LDX #$FF                    ; E2B5
    TXS                         ; E2B7
    LDA $85                     ; E2B8
    STA PPUADDR                 ; E2BA
    LDA $84                     ; E2BD
    STA PPUADDR                 ; E2BF
    PLA                         ; E2C2
    STA PPUDATA                 ; E2C3
    PLA                         ; E2C6
    STA PPUDATA                 ; E2C7
    PLA                         ; E2CA
    STA PPUDATA                 ; E2CB
    PLA                         ; E2CE
    STA PPUDATA                 ; E2CF
    PLA                         ; E2D2
    STA PPUDATA                 ; E2D3
    PLA                         ; E2D6
    STA PPUDATA                 ; E2D7
    PLA                         ; E2DA
    STA PPUDATA                 ; E2DB
    PLA                         ; E2DE
    STA PPUDATA                 ; E2DF
    PLA                         ; E2E2
    STA PPUDATA                 ; E2E3
    PLA                         ; E2E6
    STA PPUDATA                 ; E2E7
    PLA                         ; E2EA
    STA PPUDATA                 ; E2EB
    PLA                         ; E2EE
    STA PPUDATA                 ; E2EF
    PLA                         ; E2F2
    STA PPUDATA                 ; E2F3
    PLA                         ; E2F6
    STA PPUDATA                 ; E2F7
    PLA                         ; E2FA
    STA PPUDATA                 ; E2FB
    PLA                         ; E2FE
    STA PPUDATA                 ; E2FF
    PLA                         ; E302
    STA PPUDATA                 ; E303
    PLA                         ; E306
    STA PPUDATA                 ; E307
    PLA                         ; E30A
    STA PPUDATA                 ; E30B
    PLA                         ; E30E
    STA PPUDATA                 ; E30F
    PLA                         ; E312
    STA PPUDATA                 ; E313
    PLA                         ; E316
    STA PPUDATA                 ; E317
    PLA                         ; E31A
    STA PPUDATA                 ; E31B
    PLA                         ; E31E
    STA PPUDATA                 ; E31F
    PLA                         ; E322
    STA PPUDATA                 ; E323
    PLA                         ; E326
    STA PPUDATA                 ; E327
    PLA                         ; E32A
    STA PPUDATA                 ; E32B
    PLA                         ; E32E
    STA PPUDATA                 ; E32F
    PLA                         ; E332
    STA PPUDATA                 ; E333
    PLA                         ; E336
    STA PPUDATA                 ; E337
    PLA                         ; E33A
    STA PPUDATA                 ; E33B
    PLA                         ; E33E
    STA PPUDATA                 ; E33F
    LDX $37                     ; E342
    TXS                         ; E344
    RTS                         ; E345
LE346:
    RTS                         ; E346
UploadMapColumn:
; when $83 bit 5 is set: clears it and copies 30 bytes from $0120 to PPU address $87/$86, +32 increment
    LDA $83                     ; E347
    AND #$20                    ; E349
    BEQ LE346                   ; E34B
    LDA $83                     ; E34D
    AND #$DF                    ; E34F
    STA $83                     ; E351
    LDA $18                     ; E353
    AND #$7F                    ; E355
    ORA #$04                    ; E357
    STA PPUCTRL                 ; E359
    TSX                         ; E35C
    STX $37                     ; E35D
    LDX #$1F                    ; E35F
    TXS                         ; E361
    LDA $87                     ; E362
    STA PPUADDR                 ; E364
    LDA $86                     ; E367
    CLC                         ; E369
    ADC #$00                    ; E36A
    STA PPUADDR                 ; E36C
    PLA                         ; E36F
    STA PPUDATA                 ; E370
    PLA                         ; E373
    STA PPUDATA                 ; E374
    PLA                         ; E377
    STA PPUDATA                 ; E378
    PLA                         ; E37B
    STA PPUDATA                 ; E37C
    PLA                         ; E37F
    STA PPUDATA                 ; E380
    PLA                         ; E383
    STA PPUDATA                 ; E384
    PLA                         ; E387
    STA PPUDATA                 ; E388
    PLA                         ; E38B
    STA PPUDATA                 ; E38C
    PLA                         ; E38F
    STA PPUDATA                 ; E390
    PLA                         ; E393
    STA PPUDATA                 ; E394
    PLA                         ; E397
    STA PPUDATA                 ; E398
    PLA                         ; E39B
    STA PPUDATA                 ; E39C
    PLA                         ; E39F
    STA PPUDATA                 ; E3A0
    PLA                         ; E3A3
    STA PPUDATA                 ; E3A4
    PLA                         ; E3A7
    STA PPUDATA                 ; E3A8
    PLA                         ; E3AB
    STA PPUDATA                 ; E3AC
    PLA                         ; E3AF
    STA PPUDATA                 ; E3B0
    PLA                         ; E3B3
    STA PPUDATA                 ; E3B4
    PLA                         ; E3B7
    STA PPUDATA                 ; E3B8
    PLA                         ; E3BB
    STA PPUDATA                 ; E3BC
    PLA                         ; E3BF
    STA PPUDATA                 ; E3C0
    PLA                         ; E3C3
    STA PPUDATA                 ; E3C4
    PLA                         ; E3C7
    STA PPUDATA                 ; E3C8
    PLA                         ; E3CB
    STA PPUDATA                 ; E3CC
    PLA                         ; E3CF
    STA PPUDATA                 ; E3D0
    PLA                         ; E3D3
    STA PPUDATA                 ; E3D4
    PLA                         ; E3D7
    STA PPUDATA                 ; E3D8
    PLA                         ; E3DB
    STA PPUDATA                 ; E3DC
    PLA                         ; E3DF
    STA PPUDATA                 ; E3E0
    PLA                         ; E3E3
    STA PPUDATA                 ; E3E4
    LDX $37                     ; E3E7
    TXS                         ; E3E9
    RTS                         ; E3EA
ClearPaletteBuffer:
    LDA #$0E                    ; E3EB
    STA $00                     ; E3ED
    LDA #$60                    ; E3EF
    STA $02                     ; E3F1
    LDA #$01                    ; E3F3
    STA $03                     ; E3F5
    LDA #$40                    ; E3F7
    STA $06                     ; E3F9
    LDA #$00                    ; E3FB
    STA $07                     ; E3FD
    JSR FillMemory              ; E3FF
    RTS                         ; E402
Multiply8x8:
    LDA #$00                    ; E403
    STA $02                     ; E405
    LDY #$08                    ; E407
LE409:
    LSR $00                     ; E409
    BCC LE410                   ; E40B
    CLC                         ; E40D
    ADC $01                     ; E40E
LE410:
    ROR A                       ; E410
    ROR $02                     ; E411
    DEY                         ; E413
    BNE LE409                   ; E414
    STA $03                     ; E416
    RTS                         ; E418
Divide32by16:
    LDA #$00                    ; E419
    STA $06                     ; E41B
    STA $07                     ; E41D
    LDY #$20                    ; E41F
    CLC                         ; E421
    ROL $00                     ; E422
    ROL $01                     ; E424
    ROL $02                     ; E426
    ROL $03                     ; E428
LE42A:
    ROL $06                     ; E42A
    ROL $07                     ; E42C
    BCS LE440                   ; E42E
    LDA $07                     ; E430
    CMP $05                     ; E432
    BEQ LE43A                   ; E434
    BCC LE44D                   ; E436
    BCS LE440                   ; E438
LE43A:
    LDA $06                     ; E43A
    CMP $04                     ; E43C
    BCC LE44D                   ; E43E
LE440:
    LDA $06                     ; E440
    SBC $04                     ; E442
    STA $06                     ; E444
    LDA $07                     ; E446
    SBC $05                     ; E448
    STA $07                     ; E44A
    SEC                         ; E44C
LE44D:
    ROL $00                     ; E44D
    ROL $01                     ; E44F
    ROL $02                     ; E451
    ROL $03                     ; E453
    DEY                         ; E455
    BNE LE42A                   ; E456
    RTS                         ; E458
    .byte $A0,$00,$A5,$06,$85,$00,$A5,$07,$85,$01,$A9,$00,$85,$02,$85,$03
    .byte $B9,$81,$E4,$85,$04,$B9,$86,$E4,$85,$05,$20,$19,$E4,$A5,$00,$99
    .byte $10,$00,$C8,$C0,$05,$D0,$DB,$60,$10,$E8,$64,$0A,$01,$27,$03,$00
    .byte $00,$00,$A5,$92,$0A,$A8,$B9,$98,$00,$18,$65,$0E,$99,$98,$00,$B9
    .byte $99,$00,$65,$0F,$99,$99,$00,$60
RestartIrqTimer:
    LDX $45                     ; E4A1
    BEQ LE4AD                   ; E4A3
    LDA $1F                     ; E4A5
    STA LC000                   ; E4A7
    STA LC001                   ; E4AA
LE4AD:
    LDA #$00                    ; E4AD
    STA LE000,X                 ; E4AF
    RTS                         ; E4B2
HandlePause:
; $3D=0: Start ($32 bit 4) spawns the pause object and sets $3D=$FF; $3D=$80 (set by the pause object): loops drawing objects only until Start, then $3D=0
    LDA $3D                     ; E4B3
    BEQ LE4BC                   ; E4B5
    CMP #$FF                    ; E4B7
    BNE LE4CA                   ; E4B9
    RTS                         ; E4BB
LE4BC:
    LDA $32                     ; E4BC
    AND #$10                    ; E4BE
    BEQ LE4F7                   ; E4C0
    JSR SpawnPauseObject        ; E4C2
    LDA #$FF                    ; E4C5
    STA $3D                     ; E4C7
    RTS                         ; E4C9
LE4CA:
    LDA $3C                     ; E4CA
    ORA #$80                    ; E4CC
    STA $3C                     ; E4CE
    JSR ClrACTFun               ; E4D0
    JSR BiosKeyFun              ; E4D3
    JSR DrawObjects             ; E4D6
    LDA $90                     ; E4D9
    AND #$0F                    ; E4DB
    CMP #$03                    ; E4DD
    BCS LE4E4                   ; E4DF
    JSR SilenceSquare1          ; E4E1
LE4E4:
    LDA $3C                     ; E4E4
    AND #$7F                    ; E4E6
    STA $3C                     ; E4E8
    JSR WaitNMI                 ; E4EA
    LDA $32                     ; E4ED
    AND #$10                    ; E4EF
    BEQ LE4CA                   ; E4F1
    LDA #$00                    ; E4F3
    STA $3D                     ; E4F5
LE4F7:
    RTS                         ; E4F7
BlackOutPalette:
; ClearPaletteBuffer, then UploadPalette inside vblank with NMI off
    LDA $18                     ; E4F8
    AND #$7F                    ; E4FA
    STA PPUCTRL                 ; E4FC
    JSR ClearPaletteBuffer      ; E4FF
    JSR WaitVBlankStart         ; E502
    JSR UploadPalette           ; E505
    JSR WaitVBlankEnd           ; E508
    LDA $18                     ; E50B
    STA PPUCTRL                 ; E50D
    RTS                         ; E510
SpawnPauseObject:
; jump table on sub-game ($90 & $0F): each entry spawns the PAUSE object or does nothing
    LDA $90                     ; E511
    AND #$0F                    ; E513
    JSR JumpTableA              ; E515
    .word SpawnPauseObjectBanditRacer; E518
    .word SpawnPauseObjectMotorRally; E51A
    .word SpawnPauseObjectRiverRacing; E51C
    .word SpawnPauseObjectAirWar; E51E
    .word SpawnPauseObjectAeroEngine; E520
    .word SpawnPauseObjectButterflyCatch; E522
    .word SpawnPauseObjectPipelines; E524
    .word SpawnPauseObjectBirdDroppings; E526
    .word SpawnPauseObjectGoBall; E528
    .word SpawnPauseObjectSpinBall; E52A
SpawnPauseObjectBanditRacer:
; sub-game 0: SpawnPauseRecord type $09, banks $01/$02, palette $04
    LDA #$09                    ; E52C
    STA $00                     ; E52E
    LDA #$01                    ; E530
    STA $04                     ; E532
    LDA #$02                    ; E534
    STA $05                     ; E536
    LDA #$04                    ; E538
    STA $01                     ; E53A
    JSR SpawnPauseRecord        ; E53C
    RTS                         ; E53F
SpawnPauseObjectMotorRally:
; sub-game 1: SpawnPauseRecord type $07, banks $03/$00, $0560=$41
    LDA #$07                    ; E540
    STA $00                     ; E542
    LDA #$03                    ; E544
    STA $04                     ; E546
    LDA #$00                    ; E548
    STA $05                     ; E54A
    LDA #$41                    ; E54C
    STA $01                     ; E54E
    JSR SpawnPauseRecord        ; E550
    RTS                         ; E553
SpawnPauseObjectRiverRacing:
; sub-game 2: SpawnPauseRecord type $08, banks $04/$00
    LDA #$08                    ; E554
    STA $00                     ; E556
    LDA #$04                    ; E558
    STA $04                     ; E55A
    LDA #$00                    ; E55C
    STA $05                     ; E55E
    LDA #$04                    ; E560
    STA $01                     ; E562
    JSR SpawnPauseRecord        ; E564
    RTS                         ; E567
SpawnPauseObjectAirWar:
; sub-game 3: RTS only (Air War draws its own PAUSE)
    RTS                         ; E568
SpawnPauseObjectAeroEngine:
; sub-game 4: RTS only
    RTS                         ; E569
SpawnPauseObjectButterflyCatch:
; sub-game 5: RTS only
    RTS                         ; E56A
SpawnPauseObjectPipelines:
; sub-game 6: SpawnPauseRecord type $09, banks $09/$02
    LDA #$09                    ; E56B
    STA $00                     ; E56D
    LDA #$09                    ; E56F
    STA $04                     ; E571
    LDA #$02                    ; E573
    STA $05                     ; E575
    LDA #$04                    ; E577
    STA $01                     ; E579
    JSR SpawnPauseRecord        ; E57B
    RTS                         ; E57E
    .byte $60
SpawnPauseObjectBirdDroppings:
; sub-game 7: RTS only
    RTS                         ; E580
SpawnPauseObjectGoBall:
; sub-game 8: SpawnPauseRecord type $0A, banks $06/$07
    LDA #$0A                    ; E581
    STA $00                     ; E583
    LDA #$06                    ; E585
    STA $04                     ; E587
    LDA #$07                    ; E589
    STA $05                     ; E58B
    LDA #$04                    ; E58D
    STA $01                     ; E58F
    JSR SpawnPauseRecord        ; E591
    RTS                         ; E594
SpawnPauseObjectSpinBall:
; sub-game 9: SpawnPauseRecord type $0A, banks $0B/$0A
    LDA #$0A                    ; E595
    STA $00                     ; E597
    LDA #$0B                    ; E599
    STA $04                     ; E59B
    LDA #$0A                    ; E59D
    STA $05                     ; E59F
    LDA #$04                    ; E5A1
    STA $01                     ; E5A3
    JSR SpawnPauseRecord        ; E5A5
    RTS                         ; E5A8
SpawnPauseRecord:
; builds a 16-byte object record at $A0 (type $00, banks $04/$05, $0560 from $01) at object 0's position, then SpawnObjectSlots1to5
    LDY #$00                    ; E5A9
    LDA $00                     ; E5AB
    STA $A0                     ; E5AD
    LDA #$00                    ; E5AF
    STA $A1                     ; E5B1
    LDA #$00                    ; E5B3
    STA $A2                     ; E5B5
    LDA #$00                    ; E5B7
    STA $A3                     ; E5B9
    LDA $0420,Y                 ; E5BB
    STA $A4                     ; E5BE
    LDA $0428,Y                 ; E5C0
    STA $A5                     ; E5C3
    LDA $0438,Y                 ; E5C5
    STA $A6                     ; E5C8
    LDA $0440,Y                 ; E5CA
    STA $A7                     ; E5CD
    LDA #$00                    ; E5CF
    STA $A8                     ; E5D1
    LDA #$00                    ; E5D3
    STA $A9                     ; E5D5
    LDA #$FF                    ; E5D7
    STA $AA                     ; E5D9
    LDA #$00                    ; E5DB
    STA $AB                     ; E5DD
    LDA $04                     ; E5DF
    STA $AC                     ; E5E1
    LDA $05                     ; E5E3
    STA $AD                     ; E5E5
    LDA $01                     ; E5E7
    STA $AE                     ; E5E9
    LDA #$00                    ; E5EB
    STA $AF                     ; E5ED
    LDA #$A0                    ; E5EF
    STA $04                     ; E5F1
    LDA #$00                    ; E5F3
    STA $05                     ; E5F5
    JSR DoNothing               ; E5F7
    JSR SpawnObjectSlots1to5    ; E5FA
    RTS                         ; E5FD
CheckPowerOff:
; CheckPowerSwitch then UpdateIdleTimer; called from the sound driver in bank $0C every NMI
    JSR CheckPowerSwitch        ; E5FE
    JSR UpdateIdleTimer         ; E601
    RTS                         ; E604
CheckPowerSwitch:
; when $412C bit 7 differs from $0FF0: writes $04 to $411C and clears the warm-boot signature $0FFC-$0FFF (as the menu does)
    LDA $0FF0                   ; E605
    EOR VT_412C                 ; E608
    AND #$80                    ; E60B
    BEQ LE643                   ; E60D
    LDA VT_412C                 ; E60F
    AND #$80                    ; E612
    STA $0FF0                   ; E614
    LDA $0FF0                   ; E617
    AND #$80                    ; E61A
    BNE LE63D                   ; E61C
    LDA $0FF1                   ; E61E
    CMP $0FF4                   ; E621
    BCS LE629                   ; E624
    JMP $BF8F                   ; E626
LE629:
    LDA #$04                    ; E629
    STA VT_411C                 ; E62B
    LDA #$00                    ; E62E
    STA $0FFC                   ; E630
    STA $0FFD                   ; E633
    STA $0FFE                   ; E636
    STA $0FFF                   ; E639
    RTS                         ; E63C
LE63D:
    LDA #$00                    ; E63D
    STA $0FF1                   ; E63F
    RTS                         ; E642
LE643:
    LDA $0FF0                   ; E643
    BEQ LE652                   ; E646
    LDA $0FF1                   ; E648
    CMP #$FF                    ; E64B
    BEQ LE652                   ; E64D
    INC $0FF1                   ; E64F
LE652:
    RTS                         ; E652
UpdateIdleTimer:
; any held button ($34) clears $0FF2/$0FF3; otherwise counts up and at the limit $0FF6/$0FF7 writes $04 to $411C
    LDA VT_412C                 ; E653
    AND #$80                    ; E656
    BNE LE69D                   ; E658
    LDA $34                     ; E65A
    BEQ LE667                   ; E65C
    LDA #$00                    ; E65E
    STA $0FF2                   ; E660
    STA $0FF3                   ; E663
    RTS                         ; E666
LE667:
    LDA $0FF2                   ; E667
    CLC                         ; E66A
    ADC #$01                    ; E66B
    STA $0FF2                   ; E66D
    LDA $0FF3                   ; E670
    ADC #$00                    ; E673
    STA $0FF3                   ; E675
    LDA $0FF3                   ; E678
    CMP $0FF7                   ; E67B
    BCC LE69D                   ; E67E
    BNE LE68A                   ; E680
    LDA $0FF2                   ; E682
    CMP $0FF6                   ; E685
    BCC LE69D                   ; E688
LE68A:
    LDA #$04                    ; E68A
    STA VT_411C                 ; E68C
    LDA #$00                    ; E68F
    STA $0FFC                   ; E691
    STA $0FFD                   ; E694
    STA $0FFE                   ; E697
    STA $0FFF                   ; E69A
LE69D:
    RTS                         ; E69D
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF
LE6CA:
    RTS                         ; E6CA
EVTCVTFun:
    LDA $04B8,X                 ; E6CB
    AND #$80                    ; E6CE
    BEQ LE6CA                   ; E6D0
    LDA $0400,X                 ; E6D2
    ASL A                       ; E6D5
    TAY                         ; E6D6
    LDA $A001,Y                 ; E6D7
    STA $02                     ; E6DA
    LDA $A002,Y                 ; E6DC
    STA $03                     ; E6DF
    BCC LE6ED                   ; E6E1
    LDA $A101,Y                 ; E6E3
    STA $02                     ; E6E6
    LDA $A102,Y                 ; E6E8
    STA $03                     ; E6EB
LE6ED:
    LDA $0410,X                 ; E6ED
    AND #$F0                    ; E6F0
    LSR A                       ; E6F2
    LSR A                       ; E6F3
    LSR A                       ; E6F4
    CLC                         ; E6F5
    ADC $02                     ; E6F6
    STA $02                     ; E6F8
    LDA $03                     ; E6FA
    ADC #$00                    ; E6FC
    STA $03                     ; E6FE
    LDY #$00                    ; E700
    LDA ($02),Y                 ; E702
    STA $04                     ; E704
    INY                         ; E706
    LDA ($02),Y                 ; E707
    STA $05                     ; E709
    LDA $0410,X                 ; E70B
    AND #$0F                    ; E70E
    ASL A                       ; E710
    TAY                         ; E711
    LDA ($04),Y                 ; E712
    STA $02                     ; E714
    INY                         ; E716
    LDA ($04),Y                 ; E717
    STA $03                     ; E719
    LDA $0408,X                 ; E71B
    ASL A                       ; E71E
    TAY                         ; E71F
    BCC LE729                   ; E720
    LDA $03                     ; E722
    CLC                         ; E724
    ADC #$01                    ; E725
    STA $03                     ; E727
LE729:
    LDA ($02),Y                 ; E729
    STA $04                     ; E72B
    INY                         ; E72D
    LDA ($02),Y                 ; E72E
    STA $05                     ; E730
    LDY #$00                    ; E732
    LDA ($04),Y                 ; E734
    STA $0510,X                 ; E736
    INY                         ; E739
    LDA ($04),Y                 ; E73A
    STA $0518,X                 ; E73C
    INY                         ; E73F
    LDA #$00                    ; E740
    STA $0468,X                 ; E742
    LDA ($04),Y                 ; E745
    STA $0470,X                 ; E747
    INY                         ; E74A
    LDA #$00                    ; E74B
    STA $0478,X                 ; E74D
    LDA ($04),Y                 ; E750
    STA $0480,X                 ; E752
    INY                         ; E755
    LDA #$00                    ; E756
    STA $05A0,X                 ; E758
    STA $05A8,X                 ; E75B
    STA $05B0,X                 ; E75E
    STA $05B8,X                 ; E761
    STA $05C0,X                 ; E764
    STA $05C8,X                 ; E767
    LDA $04B8,X                 ; E76A
    AND #$20                    ; E76D
    BNE LE774                   ; E76F
    JSR SetObjectSpeed          ; E771
LE774:
    LDA #$00                    ; E774
    STA $0468,X                 ; E776
    LDA $04B8,X                 ; E779
    AND #$10                    ; E77C
    BNE LE785                   ; E77E
    LDA #$00                    ; E780
    STA $0478,X                 ; E782
LE785:
    LDA $04                     ; E785
    CLC                         ; E787
    ADC #$08                    ; E788
    STA $0500,X                 ; E78A
    LDA $05                     ; E78D
    ADC #$00                    ; E78F
    STA $0508,X                 ; E791
    LDA #$40                    ; E794
    STA $04B8,X                 ; E796
    RTS                         ; E799
EVTRunFun:
    LDA $0510,X                 ; E79A
    STA $04                     ; E79D
    LDA $0518,X                 ; E79F
    STA $05                     ; E7A2
    JMP ($0004)                 ; E7A4
    .byte $60
ClearObject:
    LDA #$FF                    ; E7A8
    STA $0400,X                 ; E7AA
    LDA #$FF                    ; E7AD
    STA $0458,X                 ; E7AF
    LDA #$00                    ; E7B2
    STA $04E8,X                 ; E7B4
    LDA #$00                    ; E7B7
    STA $04F0,X                 ; E7B9
    LDA #$00                    ; E7BC
    STA $04C8,X                 ; E7BE
    LDA #$00                    ; E7C1
    STA $0410,X                 ; E7C3
    LDA #$00                    ; E7C6
    STA $0530,X                 ; E7C8
    LDA #$00                    ; E7CB
    STA $0538,X                 ; E7CD
    LDA #$00                    ; E7D0
    STA $0540,X                 ; E7D2
    LDA #$00                    ; E7D5
    STA $0548,X                 ; E7D7
    LDA #$00                    ; E7DA
    STA $04B8,X                 ; E7DC
    RTS                         ; E7DF
EVTActFun:
    LDA $0500,X                 ; E7E0
    STA $04                     ; E7E3
    LDA $0508,X                 ; E7E5
    STA $05                     ; E7E8
    LDA $0478,X                 ; E7EA
    TAY                         ; E7ED
    LDA ($04),Y                 ; E7EE
    CMP $0458,X                 ; E7F0
    BEQ LE81C                   ; E7F3
    LDA $0560,X                 ; E7F5
    AND #$08                    ; E7F8
    BEQ LE803                   ; E7FA
    LDA $0458,X                 ; E7FC
    CMP #$FF                    ; E7FF
    BNE LE817                   ; E801
LE803:
    LDA $3C                     ; E803
    AND #$08                    ; E805
    BNE LE81C                   ; E807
    LDA $3C                     ; E809
    ORA #$08                    ; E80B
    STA $3C                     ; E80D
    LDA $04E8,X                 ; E80F
    ORA #$80                    ; E812
    STA $04E8,X                 ; E814
LE817:
    LDA ($04),Y                 ; E817
    STA $0458,X                 ; E819
LE81C:
    LDA $04B8,X                 ; E81C
    AND #$10                    ; E81F
    BNE LE843                   ; E821
    LDA $0468,X                 ; E823
    CLC                         ; E826
    ADC #$01                    ; E827
    CMP $0470,X                 ; E829
    BCC LE840                   ; E82C
    LDA $0478,X                 ; E82E
    CLC                         ; E831
    ADC #$01                    ; E832
    CMP $0480,X                 ; E834
    BCC LE83B                   ; E837
    LDA #$00                    ; E839
LE83B:
    STA $0478,X                 ; E83B
    LDA #$00                    ; E83E
LE840:
    STA $0468,X                 ; E840
LE843:
    RTS                         ; E843
EVTPosiFun:
    LDA $04B8,X                 ; E844
    AND #$20                    ; E847
    BNE LE85A                   ; E849
    LDA $04C8,X                 ; E84B
    AND #$7F                    ; E84E
    AND $24                     ; E850
    BNE LE85A                   ; E852
    JSR MoveObjectY             ; E854
    JSR MoveObjectX             ; E857
LE85A:
    RTS                         ; E85A
MoveObjectY:
    LDA $0460,X                 ; E85B
    AND #$10                    ; E85E
    BNE LE8C8                   ; E860
    LDA $05A0,X                 ; E862
    CLC                         ; E865
    ADC $0488,X                 ; E866
    STA $0488,X                 ; E869
    LDA $0490,X                 ; E86C
    ADC $05A8,X                 ; E86F
    STA $0490,X                 ; E872
    LDA $0498,X                 ; E875
    ADC $05B0,X                 ; E878
    STA $0498,X                 ; E87B
    LDA $0418,X                 ; E87E
    CLC                         ; E881
    ADC $0488,X                 ; E882
    STA $0418,X                 ; E885
    LDA $0490,X                 ; E888
    ADC #$00                    ; E88B
    STA $0578,X                 ; E88D
    LDA $0498,X                 ; E890
    ADC #$00                    ; E893
    STA $0580,X                 ; E895
    LDA $0460,X                 ; E898
    AND #$04                    ; E89B
    BEQ LE8B4                   ; E89D
    LDA $0578,X                 ; E89F
    EOR #$FF                    ; E8A2
    CLC                         ; E8A4
    ADC #$01                    ; E8A5
    STA $0578,X                 ; E8A7
    LDA $0580,X                 ; E8AA
    EOR #$FF                    ; E8AD
    ADC #$00                    ; E8AF
    STA $0580,X                 ; E8B1
LE8B4:
    LDA $0420,X                 ; E8B4
    CLC                         ; E8B7
    ADC $0578,X                 ; E8B8
    STA $0420,X                 ; E8BB
    LDA $0428,X                 ; E8BE
    ADC $0580,X                 ; E8C1
    STA $0428,X                 ; E8C4
    RTS                         ; E8C7
LE8C8:
    LDA $0418,X                 ; E8C8
    CLC                         ; E8CB
    ADC $0488,X                 ; E8CC
    STA $0418,X                 ; E8CF
    LDA $0490,X                 ; E8D2
    ADC #$00                    ; E8D5
    STA $0578,X                 ; E8D7
    STA $0490,X                 ; E8DA
    LDA $0498,X                 ; E8DD
    ADC #$00                    ; E8E0
    STA $0580,X                 ; E8E2
    STA $0498,X                 ; E8E5
    LDA $0460,X                 ; E8E8
    AND #$04                    ; E8EB
    BEQ LE904                   ; E8ED
    LDA $0578,X                 ; E8EF
    EOR #$FF                    ; E8F2
    CLC                         ; E8F4
    ADC #$01                    ; E8F5
    STA $0578,X                 ; E8F7
    LDA $0580,X                 ; E8FA
    EOR #$FF                    ; E8FD
    ADC #$00                    ; E8FF
    STA $0580,X                 ; E901
LE904:
    LDA $0420,X                 ; E904
    CLC                         ; E907
    ADC $0578,X                 ; E908
    STA $0420,X                 ; E90B
    LDA $0428,X                 ; E90E
    ADC $0580,X                 ; E911
    STA $0428,X                 ; E914
    RTS                         ; E917
MoveObjectX:
    LDA $0460,X                 ; E918
    AND #$08                    ; E91B
    BNE LE985                   ; E91D
    LDA $05B8,X                 ; E91F
    CLC                         ; E922
    ADC $04A0,X                 ; E923
    STA $04A0,X                 ; E926
    LDA $04A8,X                 ; E929
    ADC $05C0,X                 ; E92C
    STA $04A8,X                 ; E92F
    LDA $04B0,X                 ; E932
    ADC $05C8,X                 ; E935
    STA $04B0,X                 ; E938
    LDA $0430,X                 ; E93B
    CLC                         ; E93E
    ADC $04A0,X                 ; E93F
    STA $0430,X                 ; E942
    LDA $04A8,X                 ; E945
    ADC #$00                    ; E948
    STA $0590,X                 ; E94A
    LDA $04B0,X                 ; E94D
    ADC #$00                    ; E950
    STA $0598,X                 ; E952
    LDA $0460,X                 ; E955
    AND #$02                    ; E958
    BEQ LE971                   ; E95A
    LDA $0590,X                 ; E95C
    EOR #$FF                    ; E95F
    CLC                         ; E961
    ADC #$01                    ; E962
    STA $0590,X                 ; E964
    LDA $0598,X                 ; E967
    EOR #$FF                    ; E96A
    ADC #$00                    ; E96C
    STA $0598,X                 ; E96E
LE971:
    LDA $0438,X                 ; E971
    CLC                         ; E974
    ADC $0590,X                 ; E975
    STA $0438,X                 ; E978
    LDA $0440,X                 ; E97B
    ADC $0598,X                 ; E97E
    STA $0440,X                 ; E981
    RTS                         ; E984
LE985:
    LDA $0430,X                 ; E985
    CLC                         ; E988
    ADC $04A0,X                 ; E989
    STA $0430,X                 ; E98C
    LDA $04A8,X                 ; E98F
    ADC #$00                    ; E992
    STA $0590,X                 ; E994
    STA $04A8,X                 ; E997
    LDA $04B0,X                 ; E99A
    ADC #$00                    ; E99D
    STA $0598,X                 ; E99F
    STA $04B0,X                 ; E9A2
    LDA $0460,X                 ; E9A5
    AND #$02                    ; E9A8
    BEQ LE9C1                   ; E9AA
    LDA $0590,X                 ; E9AC
    EOR #$FF                    ; E9AF
    CLC                         ; E9B1
    ADC #$01                    ; E9B2
    STA $0590,X                 ; E9B4
    LDA $0598,X                 ; E9B7
    EOR #$FF                    ; E9BA
    ADC #$00                    ; E9BC
    STA $0598,X                 ; E9BE
LE9C1:
    LDA $0438,X                 ; E9C1
    CLC                         ; E9C4
    ADC $0590,X                 ; E9C5
    STA $0438,X                 ; E9C8
    LDA $0440,X                 ; E9CB
    ADC $0598,X                 ; E9CE
    STA $0440,X                 ; E9D1
    RTS                         ; E9D4
ClearObjectAccelY:
    LDA #$00                    ; E9D5
    STA $05A0,X                 ; E9D7
    STA $05A8,X                 ; E9DA
    STA $05B0,X                 ; E9DD
    RTS                         ; E9E0
ClearObjectAccelX:
    LDA #$00                    ; E9E1
    STA $05B8,X                 ; E9E3
    STA $05C0,X                 ; E9E6
    STA $05C8,X                 ; E9E9
    RTS                         ; E9EC
    .byte $20,$D5,$E9,$20,$D5,$E9,$60
StopObjectY:
    LDA #$00                    ; E9F4
    STA $0488,X                 ; E9F6
    STA $0490,X                 ; E9F9
    STA $0498,X                 ; E9FC
    RTS                         ; E9FF
StopObjectX:
    LDA #$00                    ; EA00
    STA $04A0,X                 ; EA02
    STA $04A8,X                 ; EA05
    STA $04B0,X                 ; EA08
    RTS                         ; EA0B
    .byte $20,$F4,$E9,$20,$F4,$E9,$60
UndoMoveObjectY:
; Y position $0420 -= last Y step $0578
    LDA $0420,X                 ; EA13
    SEC                         ; EA16
    SBC $0578,X                 ; EA17
    STA $0420,X                 ; EA1A
    RTS                         ; EA1D
UndoMoveObjectX:
; X position $0438 -= last X step $0590
    LDA $0438,X                 ; EA1E
    SEC                         ; EA21
    SBC $0590,X                 ; EA22
    STA $0438,X                 ; EA25
    RTS                         ; EA28
    .byte $20,$13,$EA,$20,$1E,$EA,$60
SetObjectSpeed:
    LDA #$00                    ; EA30
    STA $0498,X                 ; EA32
    LDA ($04),Y                 ; EA35
    STA $0488,X                 ; EA37
    INY                         ; EA3A
    LDA ($04),Y                 ; EA3B
    STA $0490,X                 ; EA3D
    BPL LEA47                   ; EA40
    LDA #$FF                    ; EA42
    STA $0498,X                 ; EA44
LEA47:
    INY                         ; EA47
    LDA #$00                    ; EA48
    STA $04B0,X                 ; EA4A
    LDA ($04),Y                 ; EA4D
    STA $04A0,X                 ; EA4F
    INY                         ; EA52
    LDA ($04),Y                 ; EA53
    STA $04A8,X                 ; EA55
    BPL LEA5F                   ; EA58
    LDA #$FF                    ; EA5A
    STA $04B0,X                 ; EA5C
LEA5F:
    INY                         ; EA5F
    RTS                         ; EA60
ClearAllObjects:
    LDX #$00                    ; EA61
LEA63:
    JSR ClearObject             ; EA63
    INX                         ; EA66
    CPX #$08                    ; EA67
    BNE LEA63                   ; EA69
    RTS                         ; EA6B
    .byte $85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04
    .byte $18,$85,$04,$A5,$05,$85,$05,$A0,$00,$20,$30,$EA,$60
SpawnObjectSlot0:
    LDA #$00                    ; EA89
    STA $06                     ; EA8B
    LDA #$01                    ; EA8D
    STA $07                     ; EA8F
    JSR SpawnObject             ; EA91
    RTS                         ; EA94
SpawnObjectSlots1to5:
    LDA #$01                    ; EA95
    STA $06                     ; EA97
    LDA #$06                    ; EA99
    STA $07                     ; EA9B
    JSR SpawnObject             ; EA9D
    RTS                         ; EAA0
SpawnObjectSlots6to7:
    LDA #$06                    ; EAA1
    STA $06                     ; EAA3
    LDA #$08                    ; EAA5
    STA $07                     ; EAA7
    JSR SpawnObject             ; EAA9
    RTS                         ; EAAC
    LDA #$08                    ; EAAD
    STA $06                     ; EAAF
    LDA #$08                    ; EAB1
    STA $07                     ; EAB3
    JSR SpawnObject             ; EAB5
    RTS                         ; EAB8
    LDA #$08                    ; EAB9
    STA $06                     ; EABB
    LDA #$08                    ; EABD
    STA $07                     ; EABF
    JSR SpawnObject             ; EAC1
    RTS                         ; EAC4
SpawnObjectNoSlots:
; SpawnObject with $06=$07=8: no slot in range, so the loop runs X from 8 through 255 and 0-7 reading $0408-$04FF/$0400-$0407 as types (bug)
    LDA #$08                    ; EAC5
    STA $06                     ; EAC7
    LDA #$08                    ; EAC9
    STA $07                     ; EACB
    JSR SpawnObject             ; EACD
    RTS                         ; EAD0
SpawnObject:
    STX $16                     ; EAD1
    LDX $06                     ; EAD3
LEAD5:
    LDA $0400,X                 ; EAD5
    CMP #$FF                    ; EAD8
    BNE LEAE3                   ; EADA
    JSR InitObject              ; EADC
    LDX $16                     ; EADF
    SEC                         ; EAE1
    RTS                         ; EAE2
LEAE3:
    INX                         ; EAE3
    CPX $07                     ; EAE4
    BNE LEAD5                   ; EAE6
    LDX $16                     ; EAE8
    CLC                         ; EAEA
    RTS                         ; EAEB
InitObject:
    LDY #$00                    ; EAEC
    LDA ($04),Y                 ; EAEE
    STA $0400,X                 ; EAF0
    INY                         ; EAF3
    LDA ($04),Y                 ; EAF4
    STA $0408,X                 ; EAF6
    INY                         ; EAF9
    LDA ($04),Y                 ; EAFA
    STA $0410,X                 ; EAFC
    INY                         ; EAFF
    LDA ($04),Y                 ; EB00
    STA $04D0,X                 ; EB02
    INY                         ; EB05
    LDA ($04),Y                 ; EB06
    STA $0420,X                 ; EB08
    INY                         ; EB0B
    LDA ($04),Y                 ; EB0C
    STA $0428,X                 ; EB0E
    INY                         ; EB11
    LDA ($04),Y                 ; EB12
    STA $0438,X                 ; EB14
    INY                         ; EB17
    LDA ($04),Y                 ; EB18
    STA $0440,X                 ; EB1A
    INY                         ; EB1D
    LDA ($04),Y                 ; EB1E
    STA $04E8,X                 ; EB20
    INY                         ; EB23
    LDA ($04),Y                 ; EB24
    STA $0460,X                 ; EB26
    INY                         ; EB29
    LDA ($04),Y                 ; EB2A
    STA $04D8,X                 ; EB2C
    INY                         ; EB2F
    LDA ($04),Y                 ; EB30
    STA $04E0,X                 ; EB32
    INY                         ; EB35
    LDA ($04),Y                 ; EB36
    STA $0550,X                 ; EB38
    INY                         ; EB3B
    LDA ($04),Y                 ; EB3C
    STA $0558,X                 ; EB3E
    INY                         ; EB41
    LDA ($04),Y                 ; EB42
    STA $0560,X                 ; EB44
    INY                         ; EB47
    LDA ($04),Y                 ; EB48
    STA $0568,X                 ; EB4A
    LDA $16                     ; EB4D
    STA $04C0,X                 ; EB4F
    LDA #$80                    ; EB52
    STA $04B8,X                 ; EB54
    RTS                         ; EB57
CheckAnimLastTick:
; Z set when both the frame index $0478 and the tick $0468 are one short of their counts $0480/$0470 (animation about to wrap)
    LDA $0478,X                 ; EB58
    CLC                         ; EB5B
    ADC #$01                    ; EB5C
    CMP $0480,X                 ; EB5E
    BNE LEB6C                   ; EB61
    LDA $0468,X                 ; EB63
    CLC                         ; EB66
    ADC #$01                    ; EB67
    CMP $0470,X                 ; EB69
LEB6C:
    RTS                         ; EB6C
    .byte $BD,$88,$04,$1D,$90,$04,$1D,$98,$04,$1D,$A0,$04,$1D,$A8,$04,$1D
    .byte $B0,$04,$60
DoNothing:
; a lone RTS; every object spawn calls it just before SpawnObject*
    RTS                         ; EB80
GetObjectPosition:
    LDA $0420,X                 ; EB81
    STA $12                     ; EB84
    LDA $0428,X                 ; EB86
    STA $13                     ; EB89
    LDA $0438,X                 ; EB8B
    STA $14                     ; EB8E
    LDA $0440,X                 ; EB90
    STA $15                     ; EB93
    RTS                         ; EB95
GetObjectBottomPoint:
; $12/$13 = Y + A + bottom extent ($0540, $0530 if V-flipped), $14/$15 = X
    STA $0F                     ; EB96
    LDA $0460,X                 ; EB98
    AND #$80                    ; EB9B
    CMP #$80                    ; EB9D
    LDA $0540,X                 ; EB9F
    BCC LEBA7                   ; EBA2
    LDA $0530,X                 ; EBA4
LEBA7:
    CLC                         ; EBA7
    ADC $0420,X                 ; EBA8
    ADC $0F                     ; EBAB
    STA $12                     ; EBAD
    LDA $0428,X                 ; EBAF
    ADC #$00                    ; EBB2
    STA $13                     ; EBB4
    LDA $0438,X                 ; EBB6
    STA $14                     ; EBB9
    LDA $0440,X                 ; EBBB
    STA $15                     ; EBBE
    RTS                         ; EBC0
GetObjectTopPoint:
; $12/$13 = Y - top extent ($0530, $0540 if V-flipped), $14/$15 = X
    LDA $0460,X                 ; EBC1
    AND #$80                    ; EBC4
    CMP #$80                    ; EBC6
    LDA $0530,X                 ; EBC8
    BCC LEBD0                   ; EBCB
    LDA $0540,X                 ; EBCD
LEBD0:
    STA $0F                     ; EBD0
    LDA $0420,X                 ; EBD2
    SEC                         ; EBD5
    SBC $0F                     ; EBD6
    STA $12                     ; EBD8
    LDA $0428,X                 ; EBDA
    SBC #$00                    ; EBDD
    STA $13                     ; EBDF
    LDA $0438,X                 ; EBE1
    STA $14                     ; EBE4
    LDA $0440,X                 ; EBE6
    STA $15                     ; EBE9
    RTS                         ; EBEB
GetObjectRightPoint:
; $12/$13 = Y, $14/$15 = X + right extent ($0548, $0538 if H-flipped)
    LDA $0420,X                 ; EBEC
    STA $12                     ; EBEF
    LDA $0428,X                 ; EBF1
    STA $13                     ; EBF4
    LDA $0460,X                 ; EBF6
    AND #$40                    ; EBF9
    CMP #$40                    ; EBFB
    LDA $0548,X                 ; EBFD
    BCC LEC05                   ; EC00
    LDA $0538,X                 ; EC02
LEC05:
    CLC                         ; EC05
    ADC $0438,X                 ; EC06
    STA $14                     ; EC09
    LDA $0440,X                 ; EC0B
    ADC #$00                    ; EC0E
    STA $15                     ; EC10
    RTS                         ; EC12
GetObjectLeftPoint:
; $12/$13 = Y, $14/$15 = X - left extent ($0538, $0548 if H-flipped)
    LDA $0420,X                 ; EC13
    STA $12                     ; EC16
    LDA $0428,X                 ; EC18
    STA $13                     ; EC1B
    LDA $0460,X                 ; EC1D
    AND #$40                    ; EC20
    CMP #$40                    ; EC22
    LDA $0538,X                 ; EC24
    BCC LEC2C                   ; EC27
    LDA $0548,X                 ; EC29
LEC2C:
    STA $0F                     ; EC2C
    LDA $0438,X                 ; EC2E
    SEC                         ; EC31
    SBC $0F                     ; EC32
    STA $14                     ; EC34
    LDA $0440,X                 ; EC36
    SBC #$00                    ; EC39
    STA $15                     ; EC3B
    RTS                         ; EC3D
    .byte $BD,$60,$04,$29,$80,$C9,$80,$BD,$40,$05,$90,$03,$BD,$30,$05,$18
    .byte $7D,$20,$04,$85,$12,$BD,$28,$04,$69,$00,$85,$13,$BD,$60,$04,$29
    .byte $40,$C9,$40,$BD,$48,$05,$90,$03,$BD,$38,$05,$18,$7D,$38,$04,$85
    .byte $14,$BD,$40,$04,$69,$00,$85,$15,$60,$BD,$60,$04,$29,$80,$C9,$80
    .byte $BD,$40,$05,$90,$03,$BD,$30,$05,$18,$7D,$20,$04,$85,$12,$BD,$28
    .byte $04,$69,$00,$85,$13,$BD,$60,$04,$29,$40,$C9,$40,$BD,$38,$05,$90
    .byte $03,$BD,$48,$05,$85,$0F,$BD,$38,$04,$38,$E5,$0F,$85,$12,$BD,$40
    .byte $04,$E9,$00,$85,$13,$60
GetObjectTopRightPoint:
; $12/$13 = Y - top extent, $14/$15 = X + right extent
    LDA $0460,X                 ; ECB4
    AND #$80                    ; ECB7
    CMP #$80                    ; ECB9
    LDA $0530,X                 ; ECBB
    BCC LECC3                   ; ECBE
    LDA $0540,X                 ; ECC0
LECC3:
    STA $0F                     ; ECC3
    LDA $0420,X                 ; ECC5
    SEC                         ; ECC8
    SBC $0F                     ; ECC9
    STA $12                     ; ECCB
    LDA $0428,X                 ; ECCD
    SBC #$00                    ; ECD0
    STA $13                     ; ECD2
    LDA $0460,X                 ; ECD4
    AND #$40                    ; ECD7
    CMP #$40                    ; ECD9
    LDA $0548,X                 ; ECDB
    BCC LECE3                   ; ECDE
    LDA $0538,X                 ; ECE0
LECE3:
    CLC                         ; ECE3
    ADC $0438,X                 ; ECE4
    STA $14                     ; ECE7
    LDA $0440,X                 ; ECE9
    ADC #$00                    ; ECEC
    STA $15                     ; ECEE
    RTS                         ; ECF0
GetObjectTopLeftPoint:
; $12/$13 = Y - top extent, $14/$15 = X - left extent
    LDA $0460,X                 ; ECF1
    AND #$80                    ; ECF4
    CMP #$80                    ; ECF6
    LDA $0530,X                 ; ECF8
    BCC LED00                   ; ECFB
    LDA $0540,X                 ; ECFD
LED00:
    STA $0F                     ; ED00
    LDA $0420,X                 ; ED02
    SEC                         ; ED05
    SBC $0F                     ; ED06
    STA $12                     ; ED08
    LDA $0428,X                 ; ED0A
    SBC #$00                    ; ED0D
    STA $13                     ; ED0F
    LDA $0460,X                 ; ED11
    AND #$40                    ; ED14
    CMP #$40                    ; ED16
    LDA $0538,X                 ; ED18
    BCC LED20                   ; ED1B
    LDA $0548,X                 ; ED1D
LED20:
    STA $0F                     ; ED20
    LDA $0438,X                 ; ED22
    SEC                         ; ED25
    SBC $0F                     ; ED26
    STA $14                     ; ED28
    LDA $0440,X                 ; ED2A
    SBC #$00                    ; ED2D
    STA $15                     ; ED2F
    RTS                         ; ED31
GetCollisionAtPoint:
; $0E = collision byte at point $12-$15: from the touching object's own map (GetObjectMapCollision), else the background map (GetMapCollision)
    LDA #$00                    ; ED32
    STA $0E                     ; ED34
    JSR GetObjectMapCollision   ; ED36
    BCS LED3E                   ; ED39
    JSR GetMapCollision         ; ED3B
LED3E:
    RTS                         ; ED3E
GetObjectMapCollision:
; object $05F0,X with $04E8 bits 4-5: tests the point against its hitbox and reads its collision table ($0520/$0528 in bank $0550); carry set if found
    LDA $05F0,X                 ; ED3F
    CMP #$FF                    ; ED42
    BNE LED48                   ; ED44
    CLC                         ; ED46
    RTS                         ; ED47
LED48:
    TAY                         ; ED48
    LDA $04E8,Y                 ; ED49
    AND #$30                    ; ED4C
    BNE LED52                   ; ED4E
    CLC                         ; ED50
    RTS                         ; ED51
LED52:
    LDA $0460,Y                 ; ED52
    AND #$80                    ; ED55
    CMP #$80                    ; ED57
    LDA $05E0,Y                 ; ED59
    BCC LED61                   ; ED5C
    LDA $05D0,Y                 ; ED5E
LED61:
    CLC                         ; ED61
    ADC $0420,Y                 ; ED62
    CLC                         ; ED65
    SBC $13                     ; ED66
    BCS LED6C                   ; ED68
    CLC                         ; ED6A
    RTS                         ; ED6B
LED6C:
    LDA $0460,Y                 ; ED6C
    AND #$80                    ; ED6F
    CMP #$80                    ; ED71
    LDA $05D0,Y                 ; ED73
    BCC LED7B                   ; ED76
    LDA $05E0,Y                 ; ED78
LED7B:
    EOR #$FF                    ; ED7B
    CLC                         ; ED7D
    ADC #$01                    ; ED7E
    CLC                         ; ED80
    ADC $0420,Y                 ; ED81
    SEC                         ; ED84
    SBC $13                     ; ED85
    BCC LED8B                   ; ED87
    CLC                         ; ED89
    RTS                         ; ED8A
LED8B:
    EOR #$FF                    ; ED8B
    CLC                         ; ED8D
    ADC #$01                    ; ED8E
    LSR A                       ; ED90
    LSR A                       ; ED91
    LSR A                       ; ED92
    STA $07                     ; ED93
    LDA $0460,Y                 ; ED95
    AND #$40                    ; ED98
    CMP #$40                    ; ED9A
    LDA $05E8,Y                 ; ED9C
    BCC LEDA4                   ; ED9F
    LDA $05D8,Y                 ; EDA1
LEDA4:
    CLC                         ; EDA4
    ADC $0438,Y                 ; EDA5
    CLC                         ; EDA8
    SBC $12                     ; EDA9
    BCS LEDAF                   ; EDAB
    CLC                         ; EDAD
    RTS                         ; EDAE
LEDAF:
    LDA $0460,Y                 ; EDAF
    AND #$40                    ; EDB2
    CMP #$40                    ; EDB4
    LDA $05D8,Y                 ; EDB6
    BCC LEDBE                   ; EDB9
    LDA $05E0,Y                 ; EDBB
LEDBE:
    EOR #$FF                    ; EDBE
    CLC                         ; EDC0
    ADC #$01                    ; EDC1
    CLC                         ; EDC3
    ADC $0438,Y                 ; EDC4
    SEC                         ; EDC7
    SBC $12                     ; EDC8
    BCC LEDCE                   ; EDCA
    CLC                         ; EDCC
    RTS                         ; EDCD
LEDCE:
    EOR #$FF                    ; EDCE
    CLC                         ; EDD0
    ADC #$01                    ; EDD1
    LSR A                       ; EDD3
    LSR A                       ; EDD4
    LSR A                       ; EDD5
    STA $06                     ; EDD6
    LDA $05D0,Y                 ; EDD8
    CLC                         ; EDDB
    ADC $05E0,Y                 ; EDDC
    LSR A                       ; EDDF
    LSR A                       ; EDE0
    LSR A                       ; EDE1
    STA $0F                     ; EDE2
    LDA $0460,Y                 ; EDE4
    AND #$80                    ; EDE7
    BEQ LEDF2                   ; EDE9
    LDA $0F                     ; EDEB
    CLC                         ; EDED
    SBC $07                     ; EDEE
    STA $07                     ; EDF0
LEDF2:
    LDA $05D8,Y                 ; EDF2
    CLC                         ; EDF5
    ADC $05E8,Y                 ; EDF6
    LSR A                       ; EDF9
    LSR A                       ; EDFA
    LSR A                       ; EDFB
    STA $0E                     ; EDFC
    LDA $0460,Y                 ; EDFE
    AND #$40                    ; EE01
    BEQ LEE0C                   ; EE03
    LDA $0E                     ; EE05
    CLC                         ; EE07
    SBC $06                     ; EE08
    STA $06                     ; EE0A
LEE0C:
    LDA $07                     ; EE0C
    BEQ LEE1B                   ; EE0E
    LDA $06                     ; EE10
    CLC                         ; EE12
    ADC $0E                     ; EE13
    STA $06                     ; EE15
    DEC $07                     ; EE17
    BNE LEE0C                   ; EE19
LEE1B:
    LDA $0550,Y                 ; EE1B
    STA $2E                     ; EE1E
    JSR MapRom8000              ; EE20
    LDA $0520,Y                 ; EE23
    STA $04                     ; EE26
    LDA $0528,Y                 ; EE28
    STA $05                     ; EE2B
    LDY $06                     ; EE2D
    LDA ($04),Y                 ; EE2F
    STA $0E                     ; EE31
    LDA $0550,X                 ; EE33
    STA $2E                     ; EE36
    JSR MapRom8000              ; EE38
    SEC                         ; EE3B
    RTS                         ; EE3C
GetMapCollision:
; map bank $7D: screen ($13 * width $6B + $15) from table ($74), metatile at ($12,$14), quadrant from bit 3 of each, table ($78) -> $0E
    LDA $7D                     ; EE3D
    STA $2E                     ; EE3F
    JSR MapRom8000              ; EE41
    LDA $13                     ; EE44
    STA $00                     ; EE46
    LDA $6B                     ; EE48
    STA $01                     ; EE4A
    JSR Multiply8x8             ; EE4C
    LDA $02                     ; EE4F
    CLC                         ; EE51
    ADC $15                     ; EE52
    ASL A                       ; EE54
    TAY                         ; EE55
    LDA ($74),Y                 ; EE56
    STA $04                     ; EE58
    INY                         ; EE5A
    LDA ($74),Y                 ; EE5B
    STA $05                     ; EE5D
    LDA $12                     ; EE5F
    AND #$F0                    ; EE61
    STA $0F                     ; EE63
    LDA $14                     ; EE65
    LSR A                       ; EE67
    LSR A                       ; EE68
    LSR A                       ; EE69
    LSR A                       ; EE6A
    CLC                         ; EE6B
    ADC $0F                     ; EE6C
    TAY                         ; EE6E
    LDA ($04),Y                 ; EE6F
    STA $04                     ; EE71
    LDA #$00                    ; EE73
    STA $05                     ; EE75
    ASL $04                     ; EE77
    ROL $05                     ; EE79
    ASL $04                     ; EE7B
    ROL $05                     ; EE7D
    LDA $04                     ; EE7F
    CLC                         ; EE81
    ADC $78                     ; EE82
    STA $04                     ; EE84
    LDA $05                     ; EE86
    ADC $79                     ; EE88
    STA $05                     ; EE8A
    LDA $12                     ; EE8C
    AND #$08                    ; EE8E
    LSR A                       ; EE90
    LSR A                       ; EE91
    STA $0F                     ; EE92
    LDA $14                     ; EE94
    AND #$08                    ; EE96
    LSR A                       ; EE98
    LSR A                       ; EE99
    LSR A                       ; EE9A
    CLC                         ; EE9B
    ADC $0F                     ; EE9C
    TAY                         ; EE9E
    LDA ($04),Y                 ; EE9F
    STA $0E                     ; EEA1
    RTS                         ; EEA3
    .byte $A9,$00,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$20,$A0,$E1,$BD
    .byte $EE,$74,$EF,$91,$EF,$93,$EF,$B8,$EF,$A9,$F8,$20,$96,$EB,$20,$32
    .byte $ED,$A5,$0E,$29,$07,$C9,$03,$D0,$0D,$BD,$20,$04,$18,$69,$F8,$9D
    .byte $20,$04,$20,$93,$EF,$60,$A9,$F8,$20,$96,$EB,$20,$32,$ED,$A5,$0E
    .byte $29,$07,$C9,$04,$D0,$0D,$BD,$20,$04,$18,$69,$F8,$9D,$20,$04,$20
    .byte $B8,$EF,$60,$A9,$08,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9
    .byte $01,$D0,$0D,$BD,$20,$04,$18,$69,$08,$9D,$20,$04,$20,$74,$EF,$60
    .byte $A9,$08,$20,$96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$03,$D0,$0D
    .byte $BD,$20,$04,$18,$69,$08,$9D,$20,$04,$20,$93,$EF,$60,$A9,$08,$20
    .byte $96,$EB,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$04,$D0,$0D,$BD,$20,$04
    .byte $18,$69,$08,$9D,$20,$04,$20,$B8,$EF,$60,$20,$3E,$EC,$20,$32,$ED
    .byte $A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$74,$EF,$60,$20,$77,$EC,$20
    .byte $32,$ED,$A5,$0E,$29,$07,$C9,$01,$D0,$04,$20,$74,$EF,$60,$18,$60
    .byte $BD,$F0,$05,$C9,$FF,$D0,$14,$BD,$20,$04,$18,$65,$1B,$29,$07,$49
    .byte $FF,$18,$69,$01,$18,$7D,$20,$04,$9D,$20,$04,$38,$60,$18,$60,$BD
    .byte $38,$04,$18,$65,$1A,$29,$07,$85,$10,$BD,$20,$04,$18,$65,$1B,$29
    .byte $07,$85,$11,$BD,$20,$04,$18,$69,$07,$38,$E5,$11,$38,$E5,$10,$9D
    .byte $20,$04,$38,$60,$BD,$38,$04,$18,$65,$1A,$29,$07,$85,$10,$BD,$20
    .byte $04,$18,$65,$1B,$29,$07,$85,$11,$BD,$20,$04,$18,$69,$00,$38,$E5
    .byte $11,$18,$65,$10,$9D,$20,$04,$38,$60,$BD,$90,$05,$C9,$80,$B0,$16
    .byte $20,$3E,$EC,$20,$32,$ED,$A5,$0E,$29,$07,$C9,$02,$D0,$1E,$20,$1E
    .byte $EA,$20,$00,$EA,$38,$60,$20,$77,$EC,$20,$32,$ED,$A5,$0E,$29,$07
    .byte $C9,$02,$D0,$08,$20,$1E,$EA,$20,$00,$EA,$38,$60,$18,$60
ReadPadFacing:
; Right held: sets $04B8 bit 0; Left held: sets $04B8 bit 1; both branches rewrite $34 as Right-only (AND #$FD ORA #$01; the Left branch looks like a copy-paste slip)
    LDA $34                     ; F012
    AND #$01                    ; F014
    BEQ LF02B                   ; F016
    LDA $34                     ; F018
    AND #$FD                    ; F01A
    ORA #$01                    ; F01C
    STA $34                     ; F01E
    LDA $04B8,X                 ; F020
    AND #$FD                    ; F023
    ORA #$01                    ; F025
    STA $04B8,X                 ; F027
    RTS                         ; F02A
LF02B:
    LDA $34                     ; F02B
    AND #$02                    ; F02D
    BEQ LF043                   ; F02F
    LDA $34                     ; F031
    AND #$FD                    ; F033
    ORA #$01                    ; F035
    STA $34                     ; F037
    LDA $04B8,X                 ; F039
    AND #$FE                    ; F03C
    ORA #$02                    ; F03E
    STA $04B8,X                 ; F040
LF043:
    RTS                         ; F043
ApplyObjectFacing:
; $04B8 bit 0: clear H-flip bits $40/$02 of $0460; bit 1: set them; clears the request bit
    LDA $04B8,X                 ; F044
    AND #$01                    ; F047
    BEQ LF05E                   ; F049
    LDA $04B8,X                 ; F04B
    AND #$FE                    ; F04E
    STA $04B8,X                 ; F050
    LDA $0460,X                 ; F053
    AND #$BF                    ; F056
    AND #$FD                    ; F058
    STA $0460,X                 ; F05A
    RTS                         ; F05D
LF05E:
    LDA $04B8,X                 ; F05E
    AND #$02                    ; F061
    BEQ LF077                   ; F063
    LDA $04B8,X                 ; F065
    AND #$FD                    ; F068
    STA $04B8,X                 ; F06A
    LDA $0460,X                 ; F06D
    ORA #$40                    ; F070
    ORA #$02                    ; F072
    STA $0460,X                 ; F074
LF077:
    RTS                         ; F077
    .byte $A5,$83,$C9,$80,$D0,$1D,$20,$9C,$F0,$BD,$B8,$04,$29,$40,$F0,$13
    .byte $20,$CA,$F0,$20,$00,$F1,$BD,$78,$05,$85,$7A,$BD,$90,$05,$85,$7B
    .byte $20,$36,$F1,$60,$BD,$90,$05,$C9,$80,$B0,$10,$20,$3E,$EC,$A5,$12
    .byte $C9,$F8,$90,$06,$20,$1E,$EA,$20,$00,$EA,$60,$BD,$90,$05,$C9,$80
    .byte $90,$F9,$20,$77,$EC,$A5,$12,$C9,$08,$B0,$06,$20,$1E,$EA,$20,$00
    .byte $EA,$60,$BD,$78,$05,$C9,$80,$B0,$13,$A5,$7C,$29,$04,$F0,$07,$BD
    .byte $20,$04,$C9,$78,$B0,$06,$A9,$00,$9D,$78,$05,$60,$BD,$78,$05,$C9
    .byte $80,$90,$14,$A5,$7C,$29,$08,$F0,$09,$BD,$20,$04,$C9,$78,$F0,$07
    .byte $90,$05,$A9,$00,$9D,$78,$05,$60,$BD,$90,$05,$C9,$80,$B0,$13,$A5
    .byte $7C,$29,$01,$F0,$07,$BD,$38,$04,$C9,$80,$B0,$06,$A9,$00,$9D,$90
    .byte $05,$60,$BD,$90,$05,$C9,$80,$90,$14,$A5,$7C,$29,$02,$F0,$09,$BD
    .byte $38,$04,$C9,$80,$F0,$07,$90,$05,$A9,$00,$9D,$90,$05,$60,$A5,$7C
    .byte $29,$04,$F0,$13,$BD,$20,$04,$38,$E5,$7A,$C9,$78,$F0,$09,$90,$07
    .byte $A5,$7A,$18,$69,$01,$85,$7A,$A5,$7C,$29,$08,$F0,$11,$BD,$20,$04
    .byte $38,$E5,$7A,$C9,$78,$B0,$07,$A5,$7A,$38,$E9,$01,$85,$7A,$A5,$7C
    .byte $29,$04,$F0,$13,$BD,$38,$04,$38,$E5,$7B,$C9,$80,$F0,$09,$90,$07
    .byte $A5,$7B,$18,$69,$01,$85,$7B,$A5,$7C,$29,$02,$F0,$11,$BD,$38,$04
    .byte $38,$E5,$7B,$C9,$80,$B0,$07,$A5,$7B,$38,$E9,$01,$85,$7B,$60,$20
    .byte $00,$EA,$A5,$34,$29,$01,$F0,$12,$A9,$00,$9D,$A0,$04,$A9,$01,$9D
    .byte $A8,$04,$A9,$00,$9D,$B0,$04,$20,$44,$F0,$60,$BD,$90,$04,$29,$80
    .byte $F0,$29,$BD,$20,$04,$38,$E9,$18,$C9,$08,$B0,$09,$A9,$00,$9D,$90
    .byte $04,$9D,$98,$04,$60,$A5,$34,$29,$80,$D0,$08,$A9,$00,$9D,$90,$04
    .byte $9D,$98,$04,$60,$BD,$90,$04,$29,$80,$D0,$0C,$BD,$90,$04,$C9,$07
    .byte $90,$05,$A9,$00,$9D,$88,$04,$60
GetMetatileAtPoint:
; $0E = 0, then GetMetatileAtPointRaw
    LDA #$00                    ; F1F0
    STA $0E                     ; F1F2
    JSR GetMetatileAtPointRaw   ; F1F4
    RTS                         ; F1F7
GetMetatileAtPointRaw:
; map bank $7D: screen ($13 * $6B + $15) from table ($6E), metatile byte at ($12 & $F0) + ($14 >> 4) -> $0E
    LDA $7D                     ; F1F8
    STA $2E                     ; F1FA
    JSR MapRom8000              ; F1FC
    LDA $13                     ; F1FF
    STA $00                     ; F201
    LDA $6B                     ; F203
    STA $01                     ; F205
    JSR Multiply8x8             ; F207
    LDA $02                     ; F20A
    CLC                         ; F20C
    ADC $15                     ; F20D
    ASL A                       ; F20F
    TAY                         ; F210
    LDA ($6E),Y                 ; F211
    STA $04                     ; F213
    INY                         ; F215
    LDA ($6E),Y                 ; F216
    STA $05                     ; F218
    LDA $12                     ; F21A
    AND #$F0                    ; F21C
    STA $0F                     ; F21E
    LDA $14                     ; F220
    LSR A                       ; F222
    LSR A                       ; F223
    LSR A                       ; F224
    LSR A                       ; F225
    CLC                         ; F226
    ADC $0F                     ; F227
    TAY                         ; F229
    LDA ($04),Y                 ; F22A
    STA $0E                     ; F22C
    RTS                         ; F22E
DrawObjects:
    LDA $3C                     ; F22F
    ORA #$20                    ; F231
    STA $3C                     ; F233
    LDX #$00                    ; F235
    STX $16                     ; F237
LF239:
    LDX $16                     ; F239
    LDA $04B8,X                 ; F23B
    AND #$C0                    ; F23E
    BEQ LF28F                   ; F240
    LDA $0458,X                 ; F242
    CMP #$FF                    ; F245
    BEQ LF28F                   ; F247
    LDA $04C8,X                 ; F249
    AND #$80                    ; F24C
    BNE LF270                   ; F24E
    LDA $0420,X                 ; F250
    SEC                         ; F253
    SBC $88                     ; F254
    STA $0448,X                 ; F256
    LDA $0428,X                 ; F259
    SBC $89                     ; F25C
    BNE LF28F                   ; F25E
    LDA $0438,X                 ; F260
    SEC                         ; F263
    SBC $8A                     ; F264
    STA $0450,X                 ; F266
    LDA $0440,X                 ; F269
    SBC $8B                     ; F26C
    BNE LF28F                   ; F26E
LF270:
    LDA $0448,X                 ; F270
    STA $A4                     ; F273
    LDA $0450,X                 ; F275
    STA $A6                     ; F278
    LDA $0460,X                 ; F27A
    STA $A9                     ; F27D
    LDA $0560,X                 ; F27F
    STA $AE                     ; F282
    LDA $0558,X                 ; F284
    STA $2E                     ; F287
    JSR MapRom8000              ; F289
    JSR DrawObject              ; F28C
LF28F:
    LDX $16                     ; F28F
    INX                         ; F291
    STX $16                     ; F292
    CPX #$08                    ; F294
    BNE LF239                   ; F296
    LDA $3C                     ; F298
    AND #$DF                    ; F29A
    STA $3C                     ; F29C
    RTS                         ; F29E
DrawObject:
    LDA $0458,X                 ; F29F
    ASL A                       ; F2A2
    TAY                         ; F2A3
    LDA $8001,Y                 ; F2A4
    STA $04                     ; F2A7
    LDA $8002,Y                 ; F2A9
    STA $05                     ; F2AC
    BCC LF2BA                   ; F2AE
    LDA $8101,Y                 ; F2B0
    STA $04                     ; F2B3
    LDA $8102,Y                 ; F2B5
    STA $05                     ; F2B8
LF2BA:
    LDA $04E8,X                 ; F2BA
    AND #$80                    ; F2BD
    BEQ LF2D2                   ; F2BF
    JSR SetObjectChrBanks       ; F2C1
    JSR SetObjectPalettes       ; F2C4
    JSR SetObjectHitbox         ; F2C7
    LDA $04E8,X                 ; F2CA
    AND #$7F                    ; F2CD
    STA $04E8,X                 ; F2CF
LF2D2:
    JSR DrawSpriteRecord        ; F2D2
    RTS                         ; F2D5
SetObjectHitbox:
    LDY #$0A                    ; F2D6
    LDA ($04),Y                 ; F2D8
    STA $0530,X                 ; F2DA
    INY                         ; F2DD
    LDA ($04),Y                 ; F2DE
    STA $0538,X                 ; F2E0
    INY                         ; F2E3
    LDA ($04),Y                 ; F2E4
    STA $0540,X                 ; F2E6
    INY                         ; F2E9
    LDA ($04),Y                 ; F2EA
    STA $0548,X                 ; F2EC
    INY                         ; F2EF
    LDA ($04),Y                 ; F2F0
    STA $05D0,X                 ; F2F2
    INY                         ; F2F5
    LDA ($04),Y                 ; F2F6
    STA $05D8,X                 ; F2F8
    INY                         ; F2FB
    LDA ($04),Y                 ; F2FC
    STA $05E0,X                 ; F2FE
    INY                         ; F301
    LDA ($04),Y                 ; F302
    STA $05E8,X                 ; F304
    RTS                         ; F307
SetObjectChrBanks:
    LDY #$00                    ; F308
    LDA ($04),Y                 ; F30A
    STA $00                     ; F30C
    INY                         ; F30E
    LDA ($04),Y                 ; F30F
    STA $01                     ; F311
SetSpriteChrBanks:
    LSR $01                     ; F313
    ROR $00                     ; F315
    LSR $01                     ; F317
    ROR $00                     ; F319
    LSR $01                     ; F31B
    ROR $00                     ; F31D
    LSR $01                     ; F31F
    ROR $00                     ; F321
    LSR $01                     ; F323
    ROR $00                     ; F325
    LSR $01                     ; F327
    ROR $00                     ; F329
    LDA $00                     ; F32B
    CLC                         ; F32D
    ADC #$20                    ; F32E
    STA $00                     ; F330
    LDA $AE                     ; F332
    AND #$07                    ; F334
    STA $01                     ; F336
    LDA $AE                     ; F338
    AND #$F0                    ; F33A
    LSR A                       ; F33C
    LSR A                       ; F33D
    LSR A                       ; F33E
    LSR A                       ; F33F
    LSR A                       ; F340
    LSR A                       ; F341
    TAY                         ; F342
LF343:
    LDA $00                     ; F343
    STA a:$0041,Y               ; F345
    INY                         ; F348
    TYA                         ; F349
    AND #$03                    ; F34A
    TAY                         ; F34C
    INC $00                     ; F34D
    DEC $01                     ; F34F
    BNE LF343                   ; F351
    RTS                         ; F353
SetObjectPalettes:
    LDX #$00                    ; F354
    LDY #$02                    ; F356
    STY $03                     ; F358
SetObjectPalettesNext:
    LDY $03                     ; F35A
    LDA ($04),Y                 ; F35C
    STA $00                     ; F35E
    INY                         ; F360
    LDA ($04),Y                 ; F361
    STA $01                     ; F363
    INY                         ; F365
    STY $03                     ; F366
    LDA $00                     ; F368
    ORA $01                     ; F36A
    BEQ LF390                   ; F36C
    LDA $03                     ; F36E
    SEC                         ; F370
    SBC #$04                    ; F371
    ASL A                       ; F373
    CLC                         ; F374
    ADC #$10                    ; F375
    TAX                         ; F377
    LDY #$01                    ; F378
    INX                         ; F37A
    LDA ($00),Y                 ; F37B
    INY                         ; F37D
    STA $0160,X                 ; F37E
    INX                         ; F381
    LDA ($00),Y                 ; F382
    INY                         ; F384
    STA $0160,X                 ; F385
    INX                         ; F388
    LDA ($00),Y                 ; F389
    INY                         ; F38B
    STA $0160,X                 ; F38C
    INX                         ; F38F
LF390:
    LDY $03                     ; F390
    CPY #$0A                    ; F392
    BNE SetObjectPalettesNext   ; F394
    LDX $16                     ; F396
    RTS                         ; F398
DrawSpriteRecord:
    LDY #$13                    ; F399
    LDA ($04),Y                 ; F39B
    STA $06                     ; F39D
    INY                         ; F39F
LF3A0:
    LDX $36                     ; F3A0
    LDA ($04),Y                 ; F3A2
    CLC                         ; F3A4
    ADC $A4                     ; F3A5
    STA $0200,X                 ; F3A7
    INY                         ; F3AA
    LDA ($04),Y                 ; F3AB
    CLC                         ; F3AD
    ADC $A6                     ; F3AE
    STA $0203,X                 ; F3B0
    INY                         ; F3B3
    LDA $AE                     ; F3B4
    AND #$F0                    ; F3B6
    CLC                         ; F3B8
    ADC ($04),Y                 ; F3B9
    STA $0201,X                 ; F3BB
    INY                         ; F3BE
    LDA $A9                     ; F3BF
    AND #$01                    ; F3C1
    EOR ($04),Y                 ; F3C3
    STA $0202,X                 ; F3C5
    INY                         ; F3C8
    LDA $A6                     ; F3C9
    SEC                         ; F3CB
    SBC $0203,X                 ; F3CC
    BCS LF3D3                   ; F3CF
    EOR #$FF                    ; F3D1
LF3D3:
    CMP #$80                    ; F3D3
    BCC LF3DC                   ; F3D5
    LDA #$F4                    ; F3D7
    STA $0200,X                 ; F3D9
LF3DC:
    LDA $36                     ; F3DC
    CLC                         ; F3DE
    ADC #$C4                    ; F3DF
    STA $36                     ; F3E1
    DEC $06                     ; F3E3
    BNE LF3A0                   ; F3E5
    RTS                         ; F3E7
ClrACTFun:
    LDA #$F8                    ; F3E8
    STA $0200                   ; F3EA
    STA $0204                   ; F3ED
    STA $0208                   ; F3F0
    STA $020C                   ; F3F3
    STA $0210                   ; F3F6
    STA $0214                   ; F3F9
    STA $0218                   ; F3FC
    STA $021C                   ; F3FF
    STA $0220                   ; F402
    STA $0224                   ; F405
    STA $0228                   ; F408
    STA $022C                   ; F40B
    STA $0230                   ; F40E
    STA $0234                   ; F411
    STA $0238                   ; F414
    STA $023C                   ; F417
    STA $0240                   ; F41A
    STA $0244                   ; F41D
    STA $0248                   ; F420
    STA $024C                   ; F423
    STA $0250                   ; F426
    STA $0254                   ; F429
    STA $0258                   ; F42C
    STA $025C                   ; F42F
    STA $0260                   ; F432
    STA $0264                   ; F435
    STA $0268                   ; F438
    STA $026C                   ; F43B
    STA $0270                   ; F43E
    STA $0274                   ; F441
    STA $0278                   ; F444
    STA $027C                   ; F447
    STA $0280                   ; F44A
    STA $0284                   ; F44D
    STA $0288                   ; F450
    STA $028C                   ; F453
    STA $0290                   ; F456
    STA $0294                   ; F459
    STA $0298                   ; F45C
    STA $029C                   ; F45F
    STA $02A0                   ; F462
    STA $02A4                   ; F465
    STA $02A8                   ; F468
    STA $02AC                   ; F46B
    STA $02B0                   ; F46E
    STA $02B4                   ; F471
    STA $02B8                   ; F474
    STA $02BC                   ; F477
    STA $02C0                   ; F47A
    STA $02C4                   ; F47D
    STA $02C8                   ; F480
    STA $02CC                   ; F483
    STA $02D0                   ; F486
    STA $02D4                   ; F489
    STA $02D8                   ; F48C
    STA $02DC                   ; F48F
    STA $02E0                   ; F492
    STA $02E4                   ; F495
    STA $02E8                   ; F498
    STA $02EC                   ; F49B
    STA $02F0                   ; F49E
    STA $02F4                   ; F4A1
    STA $02F8                   ; F4A4
    STA $02FC                   ; F4A7
    LDA $36                     ; F4AA
    CLC                         ; F4AC
    ADC #$4C                    ; F4AD
    STA $36                     ; F4AF
    RTS                         ; F4B1
DrawSpriteByIndex:
    ASL A                       ; F4B2
    TAY                         ; F4B3
    LDA $8001,Y                 ; F4B4
    STA $04                     ; F4B7
    LDA $8002,Y                 ; F4B9
    STA $05                     ; F4BC
    BCC LF4CA                   ; F4BE
    LDA $8101,Y                 ; F4C0
    STA $04                     ; F4C3
    LDA $8102,Y                 ; F4C5
    STA $05                     ; F4C8
LF4CA:
    JSR DrawSpriteRecord        ; F4CA
    RTS                         ; F4CD
LoadSpritePalettes:
; 16 bytes from ($04) to $0170 (sprite palettes), then copies the backdrop $0160 into $0170/$0174/$0178/$017C
    LDA #$60                    ; F4CE
    CLC                         ; F4D0
    ADC #$10                    ; F4D1
    STA $02                     ; F4D3
    LDA #$01                    ; F4D5
    ADC #$00                    ; F4D7
    STA $03                     ; F4D9
    LDA #$10                    ; F4DB
    STA $06                     ; F4DD
    LDA #$00                    ; F4DF
    STA $07                     ; F4E1
    JSR CopyMemory              ; F4E3
    LDA $0160                   ; F4E6
    STA $0170                   ; F4E9
    LDA $0164                   ; F4EC
    STA $0174                   ; F4EF
    LDA $0168                   ; F4F2
    STA $0178                   ; F4F5
    LDA $016C                   ; F4F8
    STA $017C                   ; F4FB
    RTS                         ; F4FE
ProMain:
    CLD                         ; F4FF
    SEI                         ; F500
    LDX #$FF                    ; F501
    TXS                         ; F503
    LDA #$00                    ; F504
    STA PPUCTRL                 ; F506
    STA PPUMASK                 ; F509
    STA PPUSCROLL               ; F50C
    STA PPUSCROLL               ; F50F
    STA LE000                   ; F512
    LDX #$02                    ; F515
LF517:
    BIT PPUSTATUS               ; F517
    BPL LF517                   ; F51A
LF51C:
    BIT PPUSTATUS               ; F51C
    BMI LF51C                   ; F51F
    DEX                         ; F521
    BNE LF517                   ; F522
    LDA #$C0                    ; F524
    STA JOY2                    ; F526
    LDX #$1F                    ; F529
    LDA #$3F                    ; F52B
    STA PPUADDR                 ; F52D
    LDA #$00                    ; F530
    STA PPUADDR                 ; F532
LF535:
    LDA #$0E                    ; F535
    STA PPUDATA                 ; F537
    DEX                         ; F53A
    BNE LF535                   ; F53B
    LDA #$00                    ; F53D
    STA PPUADDR                 ; F53F
    LDA #$00                    ; F542
    STA PPUADDR                 ; F544
    LDX #$00                    ; F547
    LDY #$00                    ; F549
LF54B:
    LDA #$00                    ; F54B
    STA PPUDATA                 ; F54D
    INY                         ; F550
    BNE LF54B                   ; F551
    INX                         ; F553
    CPX #$30                    ; F554
    BNE LF54B                   ; F556
    LDA #$00                    ; F558
    LDX #$00                    ; F55A
LF55C:
    STA $00,X                   ; F55C
    STA $0200,X                 ; F55E
    STA $0300,X                 ; F561
    STA $0400,X                 ; F564
    STA $0500,X                 ; F567
    STA $0600,X                 ; F56A
    STA $0700,X                 ; F56D
    INX                         ; F570
    BNE LF55C                   ; F571
    LDA $01FF                   ; F573
    STA $90                     ; F576
    LDA #$00                    ; F578
    STA SND_CHN                 ; F57A
    LDA #<DefaultNMIHook        ; F57D
    STA $3A                     ; F57F
    LDA #>DefaultNMIHook        ; F581
    STA $3B                     ; F583
    LDA #$85                    ; F585
    STA $38                     ; F587
    LDA #$F8                    ; F589
    STA $39                     ; F58B
    LDA #$00                    ; F58D
    STA $45                     ; F58F
    LDA #$FF                    ; F591
    STA $1F                     ; F593
    LDA #$80                    ; F595
    STA PPUCTRL                 ; F597
    LDA #$1E                    ; F59A
    STA PPUMASK                 ; F59C
    CLI                         ; F59F
MainLoop:
; ProMain's frame loop: pads, objects, map objects, RunStateMachine, hit checks, PlayerRunFun, map scroll, objects 1-7, DrawObjects, WaitNMI
    LDA #$80                    ; F5A0
    STA $3C                     ; F5A2
    JSR ClrACTFun               ; F5A4
    JSR BiosKeyFun              ; F5A7
    JSR AllEVTCVTFun            ; F5AA
    JSR AllEVTPosiFun           ; F5AD
    JSR SpawnMapObjects         ; F5B0
    JSR RunStateMachine         ; F5B3
    JSR CheckPlayerHitsSlots1to5; F5B6
    JSR CheckPlayerHitsSlots6to7; F5B9
    JSR CheckSlots1to5HitSlots6to7; F5BC
    JSR PlayerRunFun            ; F5BF
    JSR UpdateMapScroll         ; F5C2
    JSR AllEVTRunFunFrom1       ; F5C5
    JSR AllEVTActFun            ; F5C8
    JSR ClearHitFlags           ; F5CB
    JSR DrawObjects             ; F5CE
    LDA $3C                     ; F5D1
    AND #$7F                    ; F5D3
    STA $3C                     ; F5D5
    JSR WaitNMI                 ; F5D7
    JMP MainLoop                ; F5DA
AllEVTCVTFun:
    LDX #$00                    ; F5DD
LF5DF:
    LDA $04B8,X                 ; F5DF
    AND #$80                    ; F5E2
    BEQ LF5F1                   ; F5E4
    LDA $0550,X                 ; F5E6
    STA $2F                     ; F5E9
    JSR MapRomA000              ; F5EB
    JSR EVTCVTFun               ; F5EE
LF5F1:
    INX                         ; F5F1
    CPX #$08                    ; F5F2
    BNE LF5DF                   ; F5F4
    RTS                         ; F5F6
AllEVTPosiFun:
    LDX #$00                    ; F5F7
LF5F9:
    LDA $04B8,X                 ; F5F9
    AND #$40                    ; F5FC
    BEQ LF603                   ; F5FE
LF600:
    JSR EVTPosiFun              ; F600
LF603:
    INX                         ; F603
    CPX #$08                    ; F604
    BNE LF5F9                   ; F606
    RTS                         ; F608
PlayerRunFun:
    LDX #$00                    ; F609
LF60B:
    LDA $04B8,X                 ; F60B
    AND #$40                    ; F60E
    BEQ LF61D                   ; F610
    LDA $0550,X                 ; F612
    STA $2F                     ; F615
    JSR MapRomA000              ; F617
    JSR EVTRunFun               ; F61A
LF61D:
    INX                         ; F61D
    CPX #$01                    ; F61E
    BNE LF60B                   ; F620
    RTS                         ; F622
AllEVTRunFunFrom1:
    LDX #$01                    ; F623
LF625:
    LDA $04B8,X                 ; F625
    AND #$40                    ; F628
    BEQ LF637                   ; F62A
    LDA $0550,X                 ; F62C
    STA $2F                     ; F62F
    JSR MapRomA000              ; F631
    JSR EVTRunFun               ; F634
LF637:
    INX                         ; F637
    CPX #$08                    ; F638
    BNE LF625                   ; F63A
    RTS                         ; F63C
AllEVTActFun:
    LDA $3C                     ; F63D
    AND #$F7                    ; F63F
    STA $3C                     ; F641
    LDX #$00                    ; F643
LF645:
    LDA $04B8,X                 ; F645
    AND #$40                    ; F648
    BEQ LF64F                   ; F64A
    JSR EVTActFun               ; F64C
LF64F:
    INX                         ; F64F
    CPX #$08                    ; F650
    BNE LF645                   ; F652
    RTS                         ; F654
    .byte $A2,$00,$BD,$B8,$04,$29,$40,$F0,$13,$BD,$C8,$04,$29,$80,$D0,$0C
    .byte $BD,$20,$04,$9D,$48,$04,$BD,$38,$04,$9D,$50,$04,$E8,$E0,$08,$D0
    .byte $E1,$60
NMI:
    PHP                         ; F677
    PHA                         ; F678
    TXA                         ; F679
    PHA                         ; F67A
    TYA                         ; F67B
    PHA                         ; F67C
    JSR JmpNMIHook              ; F67D
    LDA $2F                     ; F680
    PHA                         ; F682
    LDA #$07                    ; F683
    STA $8000                   ; F685
    LDA #$0C                    ; F688
    STA $8001                   ; F68A
    JSR $ACB6                   ; F68D
    LDA #$07                    ; F690
    STA $8000                   ; F692
    PLA                         ; F695
    STA $8001                   ; F696
    LDA $30                     ; F699
    STA $8000                   ; F69B
    PLA                         ; F69E
    TAY                         ; F69F
    PLA                         ; F6A0
    TAX                         ; F6A1
    PLA                         ; F6A2
    PLP                         ; F6A3
    RTI                         ; F6A4
JmpNMIHook:
; JMP ($3A); the NMI calls it (ProMain puts $F6C2 in $3A)
    JMP ($003A)                 ; F6A5
    .byte $60
IRQ:
    PHP                         ; F6A9
    PHA                         ; F6AA
    TXA                         ; F6AB
    PHA                         ; F6AC
    TYA                         ; F6AD
    PHA                         ; F6AE
    JSR JmpIRQHook              ; F6AF
    LDA $30                     ; F6B2
    STA $8000                   ; F6B4
    PLA                         ; F6B7
    TAY                         ; F6B8
    PLA                         ; F6B9
    TAX                         ; F6BA
    PLA                         ; F6BB
    PLP                         ; F6BC
    RTI                         ; F6BD
JmpIRQHook:
; JMP ($38); the IRQ calls it
    JMP ($0038)                 ; F6BE
    .byte $60
DefaultNMIHook:
    LDA PPUSTATUS               ; F6C2
    LDA #$00                    ; F6C5
    STA $27                     ; F6C7
    STA $28                     ; F6C9
    STA $29                     ; F6CB
    LDA $24                     ; F6CD
    CLC                         ; F6CF
    ADC #$01                    ; F6D0
    STA $24                     ; F6D2
    LDA $25                     ; F6D4
    ADC #$00                    ; F6D6
    STA $25                     ; F6D8
    LDA $26                     ; F6DA
    ADC #$00                    ; F6DC
    STA $26                     ; F6DE
    JSR WriteChrBanks           ; F6E0
    LDA $3C                     ; F6E3
    AND #$80                    ; F6E5
    BNE LF734                   ; F6E7
    LDA $3C                     ; F6E9
    ORA #$80                    ; F6EB
    STA $3C                     ; F6ED
    LDA $18                     ; F6EF
    AND #$7F                    ; F6F1
    STA PPUCTRL                 ; F6F3
    LDA $19                     ; F6F6
    AND #$E7                    ; F6F8
    STA PPUMASK                 ; F6FA
    JSR UploadMapRow            ; F6FD
    JSR UploadMapColumn         ; F700
    JSR FlushVramQueue          ; F703
    JSR UploadPalette           ; F706
    LDA #$00                    ; F709
    STA OAMADDR                 ; F70B
    LDA #$02                    ; F70E
    STA OAMDMA                  ; F710
    LDA $1A                     ; F713
    STA PPUSCROLL               ; F715
    LDA $1B                     ; F718
    STA PPUSCROLL               ; F71A
    LDA $1E                     ; F71D
    STA $A000                   ; F71F
    LDA $18                     ; F722
    ORA #$80                    ; F724
    STA PPUCTRL                 ; F726
    LDA $19                     ; F729
    STA PPUMASK                 ; F72B
    LDA $3C                     ; F72E
    AND #$7F                    ; F730
    STA $3C                     ; F732
LF734:
    JSR RestartIrqTimer         ; F734
    RTS                         ; F737
DefaultIRQHook:
    LDY #$16                    ; F738
LF73A:
    DEY                         ; F73A
    BNE LF73A                   ; F73B
    LDA #$00                    ; F73D
    STA LE000                   ; F73F
    LDA $1C                     ; F742
    STA PPUADDR                 ; F744
    LDA $1D                     ; F747
    STA PPUADDR                 ; F749
    LDA $22                     ; F74C
    STA PPUSCROLL               ; F74E
    LDA $23                     ; F751
    STA PPUSCROLL               ; F753
    LDA $20                     ; F756
    STA PPUCTRL                 ; F758
    LDA $21                     ; F75B
    STA PPUMASK                 ; F75D
    RTS                         ; F760
    .byte $60
IRQHookMotorRally:
    LDY #$05                    ; F762
LF764:
    DEY                         ; F764
    BNE LF764                   ; F765
    LDA #$00                    ; F767
    STA LE000                   ; F769
    LDA $1C                     ; F76C
    STA PPUADDR                 ; F76E
    LDA $1D                     ; F771
    STA PPUADDR                 ; F773
LF776:
    LDY $27                     ; F776
    LDA $0640,Y                 ; F778
    STA PPUSCROLL               ; F77B
    LDA #$00                    ; F77E
    STA PPUSCROLL               ; F780
    LDA $0600,Y                 ; F783
    STA PPUCTRL                 ; F786
    NOP                         ; F789
    NOP                         ; F78A
    NOP                         ; F78B
    NOP                         ; F78C
    NOP                         ; F78D
    NOP                         ; F78E
    NOP                         ; F78F
    NOP                         ; F790
    NOP                         ; F791
    NOP                         ; F792
    NOP                         ; F793
    NOP                         ; F794
    NOP                         ; F795
    NOP                         ; F796
    NOP                         ; F797
    NOP                         ; F798
    NOP                         ; F799
    NOP                         ; F79A
    NOP                         ; F79B
    NOP                         ; F79C
    NOP                         ; F79D
    NOP                         ; F79E
    NOP                         ; F79F
    NOP                         ; F7A0
    NOP                         ; F7A1
    NOP                         ; F7A2
    NOP                         ; F7A3
    NOP                         ; F7A4
    NOP                         ; F7A5
    NOP                         ; F7A6
    NOP                         ; F7A7
    NOP                         ; F7A8
    NOP                         ; F7A9
    NOP                         ; F7AA
    NOP                         ; F7AB
    NOP                         ; F7AC
    NOP                         ; F7AD
    NOP                         ; F7AE
    NOP                         ; F7AF
    NOP                         ; F7B0
    NOP                         ; F7B1
    NOP                         ; F7B2
    NOP                         ; F7B3
    NOP                         ; F7B4
    NOP                         ; F7B5
    NOP                         ; F7B6
    NOP                         ; F7B7
    NOP                         ; F7B8
    NOP                         ; F7B9
    NOP                         ; F7BA
    NOP                         ; F7BB
    NOP                         ; F7BC
    NOP                         ; F7BD
    NOP                         ; F7BE
    NOP                         ; F7BF
    NOP                         ; F7C0
    NOP                         ; F7C1
    NOP                         ; F7C2
    NOP                         ; F7C3
    NOP                         ; F7C4
    NOP                         ; F7C5
    NOP                         ; F7C6
    NOP                         ; F7C7
    NOP                         ; F7C8
    NOP                         ; F7C9
    NOP                         ; F7CA
    NOP                         ; F7CB
    NOP                         ; F7CC
    NOP                         ; F7CD
    NOP                         ; F7CE
    NOP                         ; F7CF
    NOP                         ; F7D0
    NOP                         ; F7D1
    NOP                         ; F7D2
    NOP                         ; F7D3
    NOP                         ; F7D4
    NOP                         ; F7D5
    NOP                         ; F7D6
    NOP                         ; F7D7
    NOP                         ; F7D8
    NOP                         ; F7D9
    NOP                         ; F7DA
    NOP                         ; F7DB
    NOP                         ; F7DC
    NOP                         ; F7DD
    NOP                         ; F7DE
    NOP                         ; F7DF
    NOP                         ; F7E0
    NOP                         ; F7E1
    NOP                         ; F7E2
    NOP                         ; F7E3
    NOP                         ; F7E4
    NOP                         ; F7E5
    NOP                         ; F7E6
    INC $27                     ; F7E7
    LDA $27                     ; F7E9
    CMP #$1F                    ; F7EB
    BNE LF776                   ; F7ED
    LDA #$00                    ; F7EF
    STA $8000                   ; F7F1
    LDA $3F                     ; F7F4
    CLC                         ; F7F6
    ADC #$04                    ; F7F7
    STA $8001                   ; F7F9
    LDA #$01                    ; F7FC
    STA $8000                   ; F7FE
    LDA $40                     ; F801
    CLC                         ; F803
    ADC #$04                    ; F804
    STA $8001                   ; F806
    LDA $18                     ; F809
    AND #$FC                    ; F80B
    ORA #$03                    ; F80D
    STA PPUCTRL                 ; F80F
    LDA #$00                    ; F812
    STA PPUSCROLL               ; F814
    STA PPUSCROLL               ; F817
    RTS                         ; F81A
    .byte $60
IRQHookAirWar:
    LDA #$00                    ; F81C
    STA LE000                   ; F81E
    STA LE001                   ; F821
    LDA $45                     ; F824
    BNE LF829                   ; F826
    RTS                         ; F828
LF829:
    LDY #$16                    ; F829
LF82B:
    DEY                         ; F82B
    BNE LF82B                   ; F82C
    LDA #$1F                    ; F82E
    STA LC000                   ; F830
    LDA #$AF                    ; F833
    STA PPUCTRL                 ; F835
    LDA #$0E                    ; F838
    STA PPUMASK                 ; F83A
    LDA #$2C                    ; F83D
    STA PPUADDR                 ; F83F
    LDA #$00                    ; F842
    STA PPUADDR                 ; F844
    STA PPUSCROLL               ; F847
    STA PPUSCROLL               ; F84A
    RTS                         ; F84D
IRQHookAeroEngine:
    LDA #$00                    ; F84E
    STA LE000                   ; F850
    STA LE001                   ; F853
    LDA $45                     ; F856
    BNE LF85B                   ; F858
    RTS                         ; F85A
LF85B:
    LDY #$16                    ; F85B
LF85D:
    DEY                         ; F85D
    BNE LF85D                   ; F85E
    LDA #$2F                    ; F860
    STA LC000                   ; F862
    LDA #$AF                    ; F865
    STA PPUCTRL                 ; F867
    LDA #$0E                    ; F86A
    STA PPUMASK                 ; F86C
    LDA #$2C                    ; F86F
    STA PPUADDR                 ; F871
    LDA #$00                    ; F874
    STA PPUADDR                 ; F876
    STA PPUSCROLL               ; F879
    STA PPUSCROLL               ; F87C
    RTS                         ; F87F
    .byte $60,$60,$60,$60,$60,$A0,$16,$88,$D0,$FD,$A9,$00,$8D,$00,$E0,$A9
    .byte $00,$8D,$00,$80,$A5,$3F,$18,$69,$04,$8D,$01,$80,$A9,$01,$8D,$00
    .byte $80,$A5,$40,$18,$69,$04,$8D,$01,$80,$60,$60,$60,$60
NMIHookAirWar:
    LDA PPUSTATUS               ; F8AD
    LDA #$00                    ; F8B0
    STA $27                     ; F8B2
    STA $28                     ; F8B4
    STA $29                     ; F8B6
    LDA $24                     ; F8B8
    CLC                         ; F8BA
    ADC #$01                    ; F8BB
    STA $24                     ; F8BD
    LDA $25                     ; F8BF
    ADC #$00                    ; F8C1
    STA $25                     ; F8C3
    LDA $26                     ; F8C5
    ADC #$00                    ; F8C7
    STA $26                     ; F8C9
    JSR WriteChrBanks           ; F8CB
    LDA $3C                     ; F8CE
    CMP #$01                    ; F8D0
    BNE LF8FF                   ; F8D2
    LDA #$00                    ; F8D4
    STA $3C                     ; F8D6
    LDA $18                     ; F8D8
    AND #$7F                    ; F8DA
    STA PPUCTRL                 ; F8DC
    LDA $19                     ; F8DF
    AND #$E7                    ; F8E1
    STA PPUMASK                 ; F8E3
    JSR UploadMapRow            ; F8E6
    JSR UploadMapColumn         ; F8E9
    JSR FlushVramQueue          ; F8EC
    JSR UploadPalette           ; F8EF
    JSR $BD67                   ; F8F2
    LDA #$00                    ; F8F5
    STA OAMADDR                 ; F8F7
    LDA #$02                    ; F8FA
    STA OAMDMA                  ; F8FC
LF8FF:
    JSR RestartIrqTimerAirWar   ; F8FF
    LDA $1A                     ; F902
    STA PPUSCROLL               ; F904
    LDA $1B                     ; F907
    STA PPUSCROLL               ; F909
    LDA $1E                     ; F90C
    STA $A000                   ; F90E
    LDA $18                     ; F911
    ORA #$80                    ; F913
    STA PPUCTRL                 ; F915
    LDA $19                     ; F918
    STA PPUMASK                 ; F91A
    RTS                         ; F91D
RestartIrqTimerAirWar:
; $45 != 0: latch $D0, reload $45; then $E000+$45 (disable or enable)
    LDX $45                     ; F91E
    BEQ LF92A                   ; F920
    LDA #$D0                    ; F922
    STA LC000                   ; F924
    STX LC001                   ; F927
LF92A:
    LDA #$00                    ; F92A
    STA LE000,X                 ; F92C
    RTS                         ; F92F
NMIHookAeroEngine:
    LDA PPUSTATUS               ; F930
    LDA $24                     ; F933
    CLC                         ; F935
    ADC #$01                    ; F936
    STA $24                     ; F938
    LDA $25                     ; F93A
    ADC #$00                    ; F93C
    STA $25                     ; F93E
    LDA $26                     ; F940
    ADC #$00                    ; F942
    STA $26                     ; F944
    LDA $3C                     ; F946
    CMP #$01                    ; F948
    BNE LF977                   ; F94A
    LDA #$00                    ; F94C
    STA $3C                     ; F94E
    LDA $18                     ; F950
    AND #$7F                    ; F952
    STA PPUCTRL                 ; F954
    LDA $19                     ; F957
    AND #$E7                    ; F959
    STA PPUMASK                 ; F95B
    JSR UploadMapRow            ; F95E
    JSR UploadMapColumn         ; F961
    JSR FlushVramQueue          ; F964
    JSR UploadPalette           ; F967
    JSR $BAE7                   ; F96A
    LDA #$00                    ; F96D
    STA OAMADDR                 ; F96F
    LDA #$02                    ; F972
    STA OAMDMA                  ; F974
LF977:
    JSR RestartIrqTimerAeroEngine; F977
    LDA $1A                     ; F97A
    STA PPUSCROLL               ; F97C
    LDA $1B                     ; F97F
    STA PPUSCROLL               ; F981
    JSR WriteChrBanks           ; F984
    LDA $1E                     ; F987
    STA $A000                   ; F989
    LDA $18                     ; F98C
    ORA #$80                    ; F98E
    STA PPUCTRL                 ; F990
    LDA $19                     ; F993
    STA PPUMASK                 ; F995
    RTS                         ; F998
RestartIrqTimerAeroEngine:
; $45 != 0: latch $C0, reload $45; then $E000+$45
    LDX $45                     ; F999
    BEQ LF9A5                   ; F99B
    LDA #$C0                    ; F99D
    STA LC000                   ; F99F
    STX LC001                   ; F9A2
LF9A5:
    LDA #$00                    ; F9A5
    STA LE000,X                 ; F9A7
    RTS                         ; F9AA
    .byte $60,$60,$60,$60,$60
JumpTableY:
    STY $D0                     ; F9B0
    ASL A                       ; F9B2
    TAY                         ; F9B3
    INY                         ; F9B4
    PLA                         ; F9B5
    STA $04                     ; F9B6
    PLA                         ; F9B8
    STA $05                     ; F9B9
    LDA ($04),Y                 ; F9BB
    STA $02                     ; F9BD
    INY                         ; F9BF
    LDA ($04),Y                 ; F9C0
    STA $03                     ; F9C2
    LDY $D0                     ; F9C4
    JMP ($0002)                 ; F9C6
JmpE0:
; JMP ($E0): calls the routine whose address the caller put in $E0/$E1
    JMP ($00E0)                 ; F9C9
InitShooter:
; clears counters $066B-$066D/$0643/$0668, sprite CHR banks $41-$44 from base $0672, InitShooterPlayer, $0663=4, clears $9D/$D8/$D9/$DD
    LDX #$00                    ; F9CC
    STX $066C                   ; F9CE
    STX $066D                   ; F9D1
    STX $0643                   ; F9D4
    STX $0668                   ; F9D7
    INX                         ; F9DA
    STX $066B                   ; F9DB
    LDA #$00                    ; F9DE
    CLC                         ; F9E0
    ADC $0672                   ; F9E1
    STA $43                     ; F9E4
    CLC                         ; F9E6
    ADC #$01                    ; F9E7
    STA $44                     ; F9E9
    CLC                         ; F9EB
    ADC #$01                    ; F9EC
    STA $41                     ; F9EE
    CLC                         ; F9F0
    ADC #$01                    ; F9F1
    STA $42                     ; F9F3
    JSR WriteChrBanks           ; F9F5
    LDA #$02                    ; F9F8
    STA $D2                     ; F9FA
    JSR InitShooterPlayer       ; F9FC
    LDA #$04                    ; F9FF
    STA $0663                   ; FA01
    LDA #$00                    ; FA04
    STA $9D                     ; FA06
    STA $D8                     ; FA08
    STA $D9                     ; FA0A
    STA $DD                     ; FA0C
    RTS                         ; FA0E
InitShooterPlayer:
; player record $98-$9C: flags $8A, type 0, frame 5, X=$80, Y=$80; $D8/$D9 (power) cleared
    LDX #$00                    ; FA0F
    STX $D9                     ; FA11
    STX $D8                     ; FA13
    LDA #$8A                    ; FA15
    STA $98                     ; FA17
    LDA #$00                    ; FA19
    STA $99                     ; FA1B
    LDA #$05                    ; FA1D
    STA $9A                     ; FA1F
    LDA #$80                    ; FA21
    STA $9B                     ; FA23
    LDA #$80                    ; FA25
    STA $9C                     ; FA27
    RTS                         ; FA29
BeginShooterFrame:
; stirs the random pair $0641/$0642, resets the free-slot search starts $0644/$0646 to $0F, INC $9F (frame count)
    LDA $0641                   ; FA2A
    CLC                         ; FA2D
    ADC #$13                    ; FA2E
    EOR $0642                   ; FA30
    STA $0641                   ; FA33
    CLC                         ; FA36
    ADC $0642                   ; FA37
    ADC #$61                    ; FA3A
    STA $0642                   ; FA3C
    LDA #$0F                    ; FA3F
    STA $0644                   ; FA41
    STA $0646                   ; FA44
    INC $9F                     ; FA47
    RTS                         ; FA49
    .byte $A2,$00,$A9,$F8,$9D,$00,$02,$E8,$E8,$E8,$E8,$E0,$00,$D0,$F3,$A9
    .byte $02,$8D,$14,$40,$60
LFA5F:
    RTS                         ; FA5F
HideRemainingSprites:
; from sprite count $CA up to 64: Y=$F8 at OAM offset $CC (stepping $C4)
    LDA $CA                     ; FA60
    CMP #$40                    ; FA62
    BCS LFA5F                   ; FA64
    LDX $CC                     ; FA66
    LDA #$F8                    ; FA68
    STA $0200,X                 ; FA6A
    LDA $CC                     ; FA6D
    CLC                         ; FA6F
    ADC #$C4                    ; FA70
    STA $CC                     ; FA72
    LDA $CA                     ; FA74
    CLC                         ; FA76
    ADC #$01                    ; FA77
    STA $CA                     ; FA79
    JMP HideRemainingSprites    ; FA7B
StartSpriteCycle:
; $CB += $4C (multiple of 4), $CC = $CB - $C4: first OAM offset of this frame's rotating order
    LDA $CB                     ; FA7E
    CLC                         ; FA80
    ADC #$4C                    ; FA81
    AND #$FC                    ; FA83
    STA $CB                     ; FA85
    SEC                         ; FA87
    SBC #$C4                    ; FA88
    STA $CC                     ; FA8A
    RTS                         ; FA8C
LFA8D:
    RTS                         ; FA8D
DrawMetasprite:
; sprite list at ($12) (Y, tile, attr, X; $80 ends) at $DB/$DC, attribute bits $EC/$ED, clipped to the screen, into OAM at $CC (count $CA)
    LDA $CA                     ; FA8E
    CMP #$40                    ; FA90
    BCS LFA8D                   ; FA92
    LDA #$00                    ; FA94
    STA $C1                     ; FA96
    STA $C3                     ; FA98
    LDA $DB                     ; FA9A
    STA $C0                     ; FA9C
    LDA $DC                     ; FA9E
    STA $C2                     ; FAA0
    LDY #$00                    ; FAA2
LFAA4:
    LDX $CC                     ; FAA4
    LDA ($12),Y                 ; FAA6
    CMP #$80                    ; FAA8
    BEQ LFA8D                   ; FAAA
    BCS LFAC7                   ; FAAC
    LDA $C2                     ; FAAE
    CLC                         ; FAB0
    ADC ($12),Y                 ; FAB1
    STA $C5                     ; FAB3
    LDA $C3                     ; FAB5
    ADC #$00                    ; FAB7
    BNE LFADA                   ; FAB9
    LDA $C5                     ; FABB
    CMP #$F0                    ; FABD
    BCC LFAC4                   ; FABF
    JMP LFADA                   ; FAC1
LFAC4:
    JMP LFB14                   ; FAC4
LFAC7:
    LDA $C2                     ; FAC7
    CLC                         ; FAC9
    ADC ($12),Y                 ; FACA
    STA $C5                     ; FACC
    LDA $C3                     ; FACE
    ADC #$FF                    ; FAD0
    BNE LFADA                   ; FAD2
    LDA $C5                     ; FAD4
    CMP #$F0                    ; FAD6
    BCC LFAC4                   ; FAD8
LFADA:
    INY                         ; FADA
    INY                         ; FADB
    INY                         ; FADC
    INY                         ; FADD
    JMP LFAA4                   ; FADE
LFAE1:
    STA $0200,X                 ; FAE1
    DEX                         ; FAE4
    DEY                         ; FAE5
    LDA ($12),Y                 ; FAE6
    CLC                         ; FAE8
    ADC $ED                     ; FAE9
    AND #$DF                    ; FAEB
    STA $0200,X                 ; FAED
    CMP #$FE                    ; FAF0
    BNE LFAF4                   ; FAF2
LFAF4:
    DEY                         ; FAF4
    DEX                         ; FAF5
    LDA ($12),Y                 ; FAF6
    CLC                         ; FAF8
    ADC $EC                     ; FAF9
    STA $0200,X                 ; FAFB
    INY                         ; FAFE
    INY                         ; FAFF
    INY                         ; FB00
    LDA $CC                     ; FB01
    CLC                         ; FB03
    ADC #$C4                    ; FB04
    STA $CC                     ; FB06
    LDA $CA                     ; FB08
    CLC                         ; FB0A
    ADC #$01                    ; FB0B
    STA $CA                     ; FB0D
    CMP #$40                    ; FB0F
    BNE LFAA4                   ; FB11
    RTS                         ; FB13
LFB14:
    LDA $C5                     ; FB14
    STA $0200,X                 ; FB16
    INX                         ; FB19
    INX                         ; FB1A
    INX                         ; FB1B
    INY                         ; FB1C
    INY                         ; FB1D
    INY                         ; FB1E
    LDA ($12),Y                 ; FB1F
    STA $C4                     ; FB21
    CMP #$80                    ; FB23
    BCS LFB3D                   ; FB25
    LDA $C0                     ; FB27
    CLC                         ; FB29
    ADC ($12),Y                 ; FB2A
    STA $C4                     ; FB2C
    LDA $C1                     ; FB2E
    ADC #$00                    ; FB30
    BNE LFB50                   ; FB32
    LDA $C4                     ; FB34
    CMP #$F9                    ; FB36
    BCC LFAE1                   ; FB38
    JMP LFB50                   ; FB3A
LFB3D:
    LDA $C0                     ; FB3D
    CLC                         ; FB3F
    ADC ($12),Y                 ; FB40
    STA $C4                     ; FB42
    LDA $C1                     ; FB44
    ADC #$FF                    ; FB46
    BNE LFB50                   ; FB48
    LDA $C4                     ; FB4A
    CMP #$F9                    ; FB4C
    BCC LFAE1                   ; FB4E
LFB50:
    INY                         ; FB50
    JMP LFAA4                   ; FB51
FindFreeShotSlots:
; finds A free slots (bit 7 clear) among $A0-$AB, indices into $0683+; N set if not enough
    STA $D0                     ; FB54
    LDY #$0B                    ; FB56
LFB58:
    LDA a:$00A0,Y               ; FB58
    BMI LFB68                   ; FB5B
    TYA                         ; FB5D
    LDY $D0                     ; FB5E
    STA $0683,Y                 ; FB60
    TAY                         ; FB63
    DEC $D0                     ; FB64
    BEQ LFB6B                   ; FB66
LFB68:
    DEY                         ; FB68
    BPL LFB58                   ; FB69
LFB6B:
    RTS                         ; FB6B
FindFreeEnemySlot:
; X = highest free slot (bit 7 clear) among $B0-$BF from $0644 down, saved in $0644; negative if none
    LDX $0644                   ; FB6C
    BMI LFB7B                   ; FB6F
LFB71:
    LDA $B0,X                   ; FB71
    BPL LFB78                   ; FB73
    DEX                         ; FB75
    BPL LFB71                   ; FB76
LFB78:
    STX $0644                   ; FB78
LFB7B:
    RTS                         ; FB7B
FindFreeBulletSlot:
; Y = highest free slot among $0580-$058F from $0646 down; negative if none
    LDY $0646                   ; FB7C
    BMI LFB8C                   ; FB7F
LFB81:
    LDA $0580,Y                 ; FB81
    BPL LFB89                   ; FB84
    DEY                         ; FB86
    BPL LFB81                   ; FB87
LFB89:
    STY $0646                   ; FB89
LFB8C:
    RTS                         ; FB8C
FindFreeBulletSlots:
; finds A free slots (bit 7 clear) among the bullets $0580-$058F from $0646 down, indices into $0683+; N set if not enough
    LDY $0646                   ; FB8D
    BMI LFBA7                   ; FB90
    STA $D0                     ; FB92
LFB94:
    LDA $0580,Y                 ; FB94
    BMI LFBA4                   ; FB97
    TYA                         ; FB99
    LDY $D0                     ; FB9A
    STA $0683,Y                 ; FB9C
    TAY                         ; FB9F
    DEC $D0                     ; FBA0
    BEQ LFBA7                   ; FBA2
LFBA4:
    DEY                         ; FBA4
    BPL LFB94                   ; FBA5
LFBA7:
    RTS                         ; FBA7
FindFreeEnemySlotY:
; as FindFreeEnemySlot but in Y
    LDY $0644                   ; FBA8
    BMI LFBB8                   ; FBAB
LFBAD:
    LDA a:$00B0,Y               ; FBAD
    BPL LFBB5                   ; FBB0
    DEY                         ; FBB2
    BPL LFBAD                   ; FBB3
LFBB5:
    STY $0644                   ; FBB5
LFBB8:
    RTS                         ; FBB8
SpawnWaveFormation:
; wave command: AllocEnemyGraphics, then SpawnWaveEnemies, then AdvanceWaveScript by 3
    JSR AllocEnemyGraphics      ; FBB9
    BCS LFBC1                   ; FBBC
    JSR SpawnWaveEnemies        ; FBBE
LFBC1:
    LDA #$03                    ; FBC1
    JMP AdvanceWaveScript       ; FBC3
LFBC6:
    RTS                         ; FBC6
AllocEnemyGraphics:
; AllocEnemyChrBank then AllocEnemyPalette; $EA = CHR-bank bits | palette number; carry set if none free
    JSR AllocEnemyChrBank       ; FBC7
    BCS LFBC6                   ; FBCA
    JSR AllocEnemyPalette       ; FBCC
    BCS LFBC6                   ; FBCF
    LDA $EA                     ; FBD1
    ORA $EB                     ; FBD3
    STA $EA                     ; FBD5
    CLC                         ; FBD7
    RTS                         ; FBD8
LFBD9:
    SEC                         ; FBD9
    RTS                         ; FBDA
LFBDB:
    LDX #$0F                    ; FBDB
LFBDD:
    LDA $B0,X                   ; FBDD
    BPL LFBE7                   ; FBDF
    .byte $29,$0C,$C9,$04,$F0,$F2
LFBE7:
    LDA $0580,X                 ; FBE7
    BPL LFBF2                   ; FBEA
    AND #$0C                    ; FBEC
    CMP #$04                    ; FBEE
    BEQ LFBD9                   ; FBF0
LFBF2:
    DEX                         ; FBF2
    BPL LFBDD                   ; FBF3
    LDY #$00                    ; FBF5
    LDA ($E8),Y                 ; FBF7
    CLC                         ; FBF9
    ADC $0672                   ; FBFA
    STA $42                     ; FBFD
LFBFF:
    LDA #$04                    ; FBFF
    STA $EA                     ; FC01
    CLC                         ; FC03
    RTS                         ; FC04
AllocEnemyChrBank:
; the record's ($E8) CHR bank + $0672 already in $41 or $42, else a slot no live enemy/bullet uses (types in $B0/$0580 bits 2-3); $EA = $00 or $04
    LDY #$00                    ; FC05
    LDA ($E8),Y                 ; FC07
    CLC                         ; FC09
    ADC $0672                   ; FC0A
    CMP $41                     ; FC0D
    BNE LFC14                   ; FC0F
    JMP LFC3E                   ; FC11
LFC14:
    CMP $42                     ; FC14
    BNE LFC1B                   ; FC16
    JMP LFBFF                   ; FC18
LFC1B:
    LDX #$0F                    ; FC1B
LFC1D:
    LDA $B0,X                   ; FC1D
    BPL LFC28                   ; FC1F
    AND #$0C                    ; FC21
    BNE LFC28                   ; FC23
    JMP LFBDB                   ; FC25
LFC28:
    LDA $0580,X                 ; FC28
    BPL LFC31                   ; FC2B
    AND #$0C                    ; FC2D
    BEQ LFBDB                   ; FC2F
LFC31:
    DEX                         ; FC31
    BPL LFC1D                   ; FC32
    LDY #$00                    ; FC34
    LDA ($E8),Y                 ; FC36
    CLC                         ; FC38
    ADC $0672                   ; FC39
    STA $41                     ; FC3C
LFC3E:
    LDA #$00                    ; FC3E
    STA $EA                     ; FC40
    CLC                         ; FC42
    RTS                         ; FC43
SetEnemyPalette1:
; record bytes 1-3 to sprite palette 1 ($0175-$0177) and its copy $064C; $EB = 1
    LDY #$01                    ; FC44
    LDA ($E8),Y                 ; FC46
    STA $0175                   ; FC48
    STA $064C                   ; FC4B
    INY                         ; FC4E
    LDA ($E8),Y                 ; FC4F
    STA $0176                   ; FC51
    STA $064D                   ; FC54
    INY                         ; FC57
    LDA ($E8),Y                 ; FC58
    STA $0177                   ; FC5A
    STA $064E                   ; FC5D
    LDA #$01                    ; FC60
    STA $EB                     ; FC62
    CLC                         ; FC64
    RTS                         ; FC65
AllocEnemyPalette:
; reuses sprite palette 3, 2, 1 or 0 if its colours equal the record's (ComparePaletteEntry), else a palette no live object uses (CountPaletteUsers)
    TXA                         ; FC66
    PHA                         ; FC67
    LDX #$0D                    ; FC68
    JSR ComparePaletteEntry     ; FC6A
    PLA                         ; FC6D
    TAX                         ; FC6E
    BCC LFC77                   ; FC6F
    LDA #$03                    ; FC71
    STA $EB                     ; FC73
    CLC                         ; FC75
    RTS                         ; FC76
LFC77:
    TXA                         ; FC77
    PHA                         ; FC78
    LDX #$09                    ; FC79
    JSR ComparePaletteEntry     ; FC7B
    PLA                         ; FC7E
    TAX                         ; FC7F
    BCC LFC88                   ; FC80
    LDA #$02                    ; FC82
    STA $EB                     ; FC84
    CLC                         ; FC86
    RTS                         ; FC87
LFC88:
    TXA                         ; FC88
    PHA                         ; FC89
    LDX #$05                    ; FC8A
    JSR ComparePaletteEntry     ; FC8C
    PLA                         ; FC8F
    TAX                         ; FC90
    BCC LFC96                   ; FC91
    JMP SetEnemyPalette1        ; FC93
LFC96:
    TXA                         ; FC96
    PHA                         ; FC97
    LDX #$01                    ; FC98
    JSR ComparePaletteEntry     ; FC9A
    PLA                         ; FC9D
    TAX                         ; FC9E
    BCC LFCA4                   ; FC9F
    JMP SetEnemyPalette0        ; FCA1
LFCA4:
    JSR CountPaletteUsers       ; FCA4
    LDA $E1                     ; FCA7
    BEQ SetEnemyPalette1        ; FCA9
    LDA $E0                     ; FCAB
    BEQ SetEnemyPalette0        ; FCAD
    SEC                         ; FCAF
    RTS                         ; FCB0
SetEnemyPalette0:
; record bytes 1-3 to sprite palette 0 ($0171-$0173) and its copy $0648; $EB = 0
    LDY #$01                    ; FCB1
    LDA ($E8),Y                 ; FCB3
    STA $0171                   ; FCB5
    STA $0648                   ; FCB8
    INY                         ; FCBB
    LDA ($E8),Y                 ; FCBC
    STA $0172                   ; FCBE
    STA $0649                   ; FCC1
    INY                         ; FCC4
    LDA ($E8),Y                 ; FCC5
    STA $0173                   ; FCC7
    STA $064A                   ; FCCA
    LDA #$00                    ; FCCD
    STA $EB                     ; FCCF
    CLC                         ; FCD1
    RTS                         ; FCD2
CountPaletteUsers:
; $E0/$E1 = number of live enemies ($B0) and bullets ($0580) using palette 0 / 1
    LDA #$00                    ; FCD3
    STA $E0                     ; FCD5
    STA $E1                     ; FCD7
    LDY #$0F                    ; FCD9
LFCDB:
    LDA a:$00B0,Y               ; FCDB
    BPL LFCE5                   ; FCDE
    AND #$03                    ; FCE0
    TAX                         ; FCE2
    INC $E0,X                   ; FCE3
LFCE5:
    LDA $0580,Y                 ; FCE5
    BPL LFCEF                   ; FCE8
    AND #$03                    ; FCEA
    TAX                         ; FCEC
    INC $E0,X                   ; FCED
LFCEF:
    DEY                         ; FCEF
    BPL LFCDB                   ; FCF0
    RTS                         ; FCF2
LFCF3:
    CLC                         ; FCF3
    RTS                         ; FCF4
ComparePaletteEntry:
; carry set if record ($E8) bytes 1-3 equal $0170+X..$0172+X
    LDY #$01                    ; FCF5
    LDA ($E8),Y                 ; FCF7
    CMP $0170,X                 ; FCF9
    BNE LFCF3                   ; FCFC
    INY                         ; FCFE
    LDA ($E8),Y                 ; FCFF
    CMP $0171,X                 ; FD01
    BNE LFCF3                   ; FD04
    INY                         ; FD06
    LDA ($E8),Y                 ; FD07
    CMP $0172,X                 ; FD09
    BNE LFCF3                   ; FD0C
    SEC                         ; FD0E
    RTS                         ; FD0F
SpawnWaveEnemies:
; for each set bit of the 15-bit mask at script ($CD)+1: FindFreeEnemySlot and SpawnWaveEnemy (bit number in $D0)
    LDY #$01                    ; FD10
    LDA ($CD),Y                 ; FD12
    STA $E0                     ; FD14
    INY                         ; FD16
    LDA ($CD),Y                 ; FD17
    STA $E1                     ; FD19
    LDA #$0F                    ; FD1B
    STA $D0                     ; FD1D
LFD1F:
    LSR $E1                     ; FD1F
    ROR $E0                     ; FD21
    BCC LFD2D                   ; FD23
    JSR FindFreeEnemySlot       ; FD25
    BMI LFD31                   ; FD28
    JSR SpawnWaveEnemy          ; FD2A
LFD2D:
    DEC $D0                     ; FD2D
    BPL LFD1F                   ; FD2F
LFD31:
    RTS                         ; FD31
InitEnemyFromRecord:
; slot X from record ($E8)+Y: flags|$EA into $B0,X, type $0480, $04D0, $0510, $0550, $0560, $0530, $0540; clears $0490/$0520/$04C0/$0500/$0570
    LDA ($E8),Y                 ; FD32
    ORA $EA                     ; FD34
    STA $B0,X                   ; FD36
    INY                         ; FD38
    LDA ($E8),Y                 ; FD39
    STA $0480,X                 ; FD3B
    INY                         ; FD3E
    LDA ($E8),Y                 ; FD3F
    STA $04D0,X                 ; FD41
    INY                         ; FD44
    LDA ($E8),Y                 ; FD45
    STA $0510,X                 ; FD47
    INY                         ; FD4A
    LDA ($E8),Y                 ; FD4B
    STA $0550,X                 ; FD4D
    INY                         ; FD50
    LDA ($E8),Y                 ; FD51
    STA $0560,X                 ; FD53
    INY                         ; FD56
    LDA ($E8),Y                 ; FD57
    STA $0530,X                 ; FD59
    INY                         ; FD5C
    LDA ($E8),Y                 ; FD5D
    STA $0540,X                 ; FD5F
    LDA #$00                    ; FD62
    STA $0490,X                 ; FD64
    STA $0520,X                 ; FD67
    STA $04C0,X                 ; FD6A
    STA $0500,X                 ; FD6D
    STA $0570,X                 ; FD70
    RTS                         ; FD73
SpawnWaveEnemy:
; InitEnemyFromRecord, then the record's entry mode (byte 4) through the table at $FD91 places it by the bit number $D0
    LDY #$05                    ; FD74
    JSR InitEnemyFromRecord     ; FD76
    LDY #$04                    ; FD79
    LDA ($E8),Y                 ; FD7B
    CMP #$FF                    ; FD7D
    BNE LFD82                   ; FD7F
    RTS                         ; FD81
LFD82:
    ASL A                       ; FD82
    TAY                         ; FD83
    LDA LFD91,Y                 ; FD84
    STA $E6                     ; FD87
    LDA LFD91+1,Y               ; FD89
    STA $E7                     ; FD8C
    JMP ($00E6)                 ; FD8E
LFD91:
    .addr LFD9E                 ; FD91
    .addr LFDBA                 ; FD93
    .addr LFDCA                 ; FD95
    .addr LFDDB                 ; FD97
    .addr LFDEC                 ; FD99
    .addr LFD9D                 ; FD9B
LFD9D:
    .byte $60
LFD9E:
    LDA $D0                     ; FD9E
    ASL A                       ; FDA0
    ASL A                       ; FDA1
    ASL A                       ; FDA2
    ASL A                       ; FDA3
    ADC #$08                    ; FDA4
    STA $04B0,X                 ; FDA6
    LDA $B0,X                   ; FDA9
    AND #$40                    ; FDAB
    BEQ LFDB6                   ; FDAD
    LDA $1B                     ; FDAF
    CLC                         ; FDB1
    ADC #$08                    ; FDB2
    AND #$0F                    ; FDB4
LFDB6:
    STA $04F0,X                 ; FDB6
    RTS                         ; FDB9
LFDBA:
    .byte $A5,$D0,$0A,$0A,$0A,$69,$08,$9D,$B0,$04,$A9,$D4,$9D,$F0,$04,$60
LFDCA:
    LDA #$08                    ; FDCA
    STA $04B0,X                 ; FDCC
    LDA $D0                     ; FDCF
    ASL A                       ; FDD1
    ASL A                       ; FDD2
    ASL A                       ; FDD3
    ASL A                       ; FDD4
    ADC #$08                    ; FDD5
    STA $04F0,X                 ; FDD7
    RTS                         ; FDDA
LFDDB:
    LDA #$F8                    ; FDDB
    STA $04B0,X                 ; FDDD
    LDA $D0                     ; FDE0
    ASL A                       ; FDE2
    ASL A                       ; FDE3
    ASL A                       ; FDE4
    ASL A                       ; FDE5
    ADC #$08                    ; FDE6
    STA $04F0,X                 ; FDE8
    RTS                         ; FDEB
LFDEC:
    .byte $A5,$D0,$0A,$0A,$0A,$0A,$69,$08,$9D,$B0,$04,$A5,$E2,$9D,$F0,$04
    .byte $60
SetBulletVelocity:
; $E0-$E3 into bullet Y's X speed $0610/$0620 and Y speed $05D0/$05E0
    LDA $E0                     ; FDFD
    STA $0610,Y                 ; FDFF
    LDA $E1                     ; FE02
    STA $0620,Y                 ; FE04
    LDA $E2                     ; FE07
    STA $05D0,Y                 ; FE09
    LDA $E3                     ; FE0C
    STA $05E0,Y                 ; FE0E
    RTS                         ; FE11
PlaceBulletAtEnemy:
; bullet Y at enemy X's position ($04B0 -> $0600, $04F0 -> $05C0), flags $0580 = $8E, type $0590 and frame $05A0 = 0, fractions cleared
    LDA $04B0,X                 ; FE12
    STA $0600,Y                 ; FE15
    LDA $04F0,X                 ; FE18
    STA $05C0,Y                 ; FE1B
    LDA #$8E                    ; FE1E
    STA $0580,Y                 ; FE20
    LDA #$00                    ; FE23
    STA $0590,Y                 ; FE25
    STA $05A0,Y                 ; FE28
    STA $05F0,Y                 ; FE2B
    STA $05B0,Y                 ; FE2E
    STA $0630,Y                 ; FE31
    RTS                         ; FE34
StepEnemyAnimation:
; A = frames (high nibble) and delay (low nibble): counts $0520 up to the delay, then $0490 up to the frame count; A=1 when it wraps
    PHA                         ; FE35
    LSR A                       ; FE36
    LSR A                       ; FE37
    LSR A                       ; FE38
    LSR A                       ; FE39
    STA $D0                     ; FE3A
    PLA                         ; FE3C
    AND #$0F                    ; FE3D
    SEC                         ; FE3F
    SBC $0520,X                 ; FE40
    BNE LFE5F                   ; FE43
    STA $0520,X                 ; FE45
    LDA $D0                     ; FE48
    SEC                         ; FE4A
    SBC $0490,X                 ; FE4B
    BNE LFE56                   ; FE4E
    STA $0490,X                 ; FE50
    LDA #$01                    ; FE53
    RTS                         ; FE55
LFE56:
    INC $0490,X                 ; FE56
    LDA $0490,X                 ; FE59
    CMP $D0                     ; FE5C
    RTS                         ; FE5E
LFE5F:
    INC $0520,X                 ; FE5F
    RTS                         ; FE62
    .byte $48,$4A,$4A,$4A,$4A,$85,$D0,$68,$29,$0F,$38,$FD,$20,$05,$D0,$14
    .byte $9D,$20,$05,$BD,$90,$04,$D0,$03,$A9,$01,$60,$DE,$90,$04,$BD,$90
    .byte $04,$C5,$D0,$60,$FE,$20,$05,$60
AdvanceWaveScript:
; wave script pointer $CD/$CE += A
    CLC                         ; FE8B
    ADC $CD                     ; FE8C
    STA $CD                     ; FE8E
    BCC LFE94                   ; FE90
    .byte $E6,$CE
LFE94:
    RTS                         ; FE94
StepWaveScript:
; wave script pointer $CD/$CE + 1
    INC $CD                     ; FE95
    BNE LFE9B                   ; FE97
    .byte $E6,$CE
LFE9B:
    RTS                         ; FE9B
AddEnemySpeedX:
; $04C0/$04D0,X += A
    CLC                         ; FE9C
    ADC $04C0,X                 ; FE9D
    STA $04C0,X                 ; FEA0
    BCC LFEA8                   ; FEA3
    INC $04D0,X                 ; FEA5
LFEA8:
    RTS                         ; FEA8
SubEnemySpeedX:
; $04C0/$04D0,X -= A
    STA $D0                     ; FEA9
    LDA $04C0,X                 ; FEAB
    SEC                         ; FEAE
    SBC $D0                     ; FEAF
    STA $04C0,X                 ; FEB1
    BCS LFEB9                   ; FEB4
    DEC $04D0,X                 ; FEB6
LFEB9:
    RTS                         ; FEB9
AddEnemySpeedY:
; $0500/$0510,X += A
    CLC                         ; FEBA
    ADC $0500,X                 ; FEBB
    STA $0500,X                 ; FEBE
    BCC LFEC6                   ; FEC1
    INC $0510,X                 ; FEC3
LFEC6:
    RTS                         ; FEC6
SubEnemySpeedY:
; $0500/$0510,X -= A
    STA $33                     ; FEC7
    LDA $0500,X                 ; FEC9
    SEC                         ; FECC
    SBC $33                     ; FECD
    STA $0500,X                 ; FECF
    BCS LFED7                   ; FED2
    DEC $0510,X                 ; FED4
LFED7:
    RTS                         ; FED7
    .byte $00,$00,$AE,$06,$4E,$06,$F3,$05,$9E,$05,$4D,$05,$01,$05,$B9,$04
    .byte $75,$04,$35,$04,$F9,$03,$BF,$03,$8A,$03,$57,$03,$27,$03,$F9,$02
    .byte $CF,$02,$A6,$02,$80,$02,$5C,$02,$3A,$02,$1A,$02,$FC,$01,$DF,$01
    .byte $C5,$01,$AB,$01,$93,$01,$7C,$01,$67,$01,$53,$01,$40,$01,$2E,$01
    .byte $1D,$01,$0D,$01,$FE,$00,$EF,$00,$E2,$00,$D5,$00,$C9,$00,$BE,$00
    .byte $B3,$00,$A9,$00,$A0,$00,$97,$00,$8E,$00,$86,$00,$7F,$00,$77,$00
    .byte $71,$00,$6A,$00,$64,$00,$5F,$00,$59,$00,$54,$00,$50,$00,$4B,$00
    .byte $47,$00,$43,$00,$3F,$00,$3B,$00,$38,$00,$35,$00,$32,$00,$2F,$00
    .byte $2C,$00,$2A,$00,$28,$00,$25,$00,$23,$00,$21,$00,$1F,$00,$1D,$00
    .byte $1C,$00,$1A,$00,$19,$00,$17,$00,$16,$00,$15,$00,$14,$00,$12,$00
    .byte $11,$00,$10,$00,$0F,$00,$0E,$00,$0E,$00,$FF,$FF,$00,$10,$04,$00
    .byte $05,$04,$04,$10,$0A,$15,$01,$16,$0A,$01,$15,$16,$03,$17,$17,$04
    .byte $1C,$1C,$04,$22,$22,$01,$2A,$2A,$01,$2B,$2B,$01,$2C,$2C,$04,$39
    .byte $39,$0A,$48,$48,$13,$4F,$2C,$0A,$39,$17,$07,$1C,$4F,$01,$50,$50
    .byte $01,$51,$51,$01,$52,$52,$01,$53,$53,$01,$54,$2C,$01,$39,$0A,$04
    .byte $15,$54,$05,$5C,$5C,$05,$66,$66,$05,$6F,$6F,$02,$7C,$2C,$06,$39
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr NMI                   ; FFFA
    .addr ProMain               ; FFFC
    .addr IRQ                   ; FFFE
