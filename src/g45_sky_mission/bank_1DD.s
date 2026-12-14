; Sky Mission -- bank $1DD, file $3BA000-$3BBFFF, CPU $A000-$BFFF
; code 4573 bytes, CPU data 1941, graphics 0, untouched 2034
.segment "BANK_1DD"

    .byte $05
CheckEnergyOut:
; when the E counter $0680/$0681 is 0: $0682 counts down from $A0 (pending drain $067A cleared, $0678 = $FF); at 0 jumps to ShowGameOver
    LDA $0680                   ; A001
    CMP #$00                    ; A004
    BNE B1DD_A02E               ; A006
    LDA $0681                   ; A008
    CMP #$00                    ; A00B
    BNE B1DD_A02E               ; A00D
    LDA $0682                   ; A00F
    CMP #$A0                    ; A012
    BNE B1DD_A020               ; A014
    LDA #$00                    ; A016
    STA $067A                   ; A018
    LDA #$FF                    ; A01B
    STA $0678                   ; A01D
B1DD_A020:
    LDA $0682                   ; A020
    CMP #$00                    ; A023
    BNE B1DD_A02A               ; A025
    JMP ShowGameOver            ; A027
B1DD_A02A:
    CLC                         ; A02A
    DEC $0682                   ; A02B
B1DD_A02E:
    RTS                         ; A02E
InitPlayVariables:
; clears $0698, player speeds, effect counts $0D80/$0D9F and other play bytes, FillMemory $6500-$69FF, $061C = 2, $067E = $64, $0682 = $A0
    LDA #$00                    ; A02F
    STA $0698                   ; A031
    STA $062A                   ; A034
    STA $062B                   ; A037
    STA $0630                   ; A03A
    STA $0628                   ; A03D
    STA $0629                   ; A040
    STA $0D80                   ; A043
    STA $0D9F                   ; A046
    STA $0629                   ; A049
    STA $062C                   ; A04C
    STA $062D                   ; A04F
    STA $0678                   ; A052
    STA $061E                   ; A055
    STA $062E                   ; A058
    STA $062F                   ; A05B
    STA $0636                   ; A05E
    STA $063A                   ; A061
    STA $0646                   ; A064
    STA $0638                   ; A067
    LDA #$00                    ; A06A
    STA $00                     ; A06C
    LDA #$00                    ; A06E
    STA $02                     ; A070
    LDA #$65                    ; A072
    STA $03                     ; A074
    LDA #$00                    ; A076
    STA $06                     ; A078
    LDA #$05                    ; A07A
    STA $07                     ; A07C
    JSR FillMemory              ; A07E
    LDA #$02                    ; A081
    STA $061C                   ; A083
    LDA #$64                    ; A086
    STA $067E                   ; A088
    LDA #$A0                    ; A08B
    STA $0682                   ; A08D
    RTS                         ; A090
CheckStageClear:
; when no type $15 and no type $0E entries are left (CountEntriesOfType): counts $067E down, then jumps to the next-stage code at $C411
    LDA #$15                    ; A091
    JSR CountEntriesOfType      ; A093
    CMP #$00                    ; A096
    BNE B1DD_A0B8               ; A098
    LDA #$0E                    ; A09A
    JSR CountEntriesOfType      ; A09C
    CMP #$00                    ; A09F
    BNE B1DD_A0B8               ; A0A1
    LDA $067E                   ; A0A3
    CMP #$00                    ; A0A6
    BNE B1DD_A0B4               ; A0A8
    LDA $0682                   ; A0AA
    CMP #$A0                    ; A0AD
    BNE B1DD_A0B8               ; A0AF
    JMP AdvanceToNextStage      ; A0B1
B1DD_A0B4:
    CLC                         ; A0B4
    DEC $067E                   ; A0B5
B1DD_A0B8:
    RTS                         ; A0B8
DrainEnergy:
; while the pending drain $067A is not 0: $067A - 1 and E counter $0680/$0681 - 1, then DrawEnergyCounter (E at 0 with $0681 = 0 jumps to ShowGameOver)
    LDA $067A                   ; A0B9
    CMP #$00                    ; A0BC
    BNE B1DD_A0C1               ; A0BE
    RTS                         ; A0C0
B1DD_A0C1:
    LDA $0680                   ; A0C1
    CMP #$00                    ; A0C4
    BNE B1DD_A0D2               ; A0C6
    LDA $0681                   ; A0C8
    CMP #$00                    ; A0CB
    BNE B1DD_A0D2               ; A0CD
    JMP ShowGameOver            ; A0CF
B1DD_A0D2:
    LDA $067A                   ; A0D2
    SEC                         ; A0D5
    SBC #$01                    ; A0D6
    STA $067A                   ; A0D8
    LDA $0680                   ; A0DB
    SEC                         ; A0DE
    SBC #$01                    ; A0DF
    STA $0680                   ; A0E1
    LDA $0681                   ; A0E4
    ADC #$00                    ; A0E7
    CMP $0681                   ; A0E9
    BNE B1DD_A0F2               ; A0EC
    CLC                         ; A0EE
    DEC $0681                   ; A0EF
B1DD_A0F2:
    JSR DrawEnergyCounter       ; A0F2
    RTS                         ; A0F5
AddEnergy:
; A added to the E counter $0680/$0681 while $0682 = $A0, capped at 9999 ($270F), then DrawEnergyCounter
    STA $060C                   ; A0F6
    LDA $0682                   ; A0F9
    CMP #$A0                    ; A0FC
    BNE B1DD_A140               ; A0FE
    LDA $060C                   ; A100
    CLC                         ; A103
    ADC $0680                   ; A104
    STA $060C                   ; A107
    LDA $0681                   ; A10A
    ADC #$00                    ; A10D
    STA $060D                   ; A10F
    LDA $060D                   ; A112
    CMP #$28                    ; A115
    BCS B1DD_A127               ; A117
    CMP #$27                    ; A119
    BNE B1DD_A131               ; A11B
    LDA $060C                   ; A11D
    CMP #$10                    ; A120
    BCS B1DD_A127               ; A122
    JMP B1DD_A131               ; A124
B1DD_A127:
    LDA #$27                    ; A127
    STA $060D                   ; A129
    LDA #$0F                    ; A12C
    STA $060C                   ; A12E
B1DD_A131:
    LDA $060D                   ; A131
    STA $0681                   ; A134
    LDA $060C                   ; A137
    STA $0680                   ; A13A
    JSR DrawEnergyCounter       ; A13D
B1DD_A140:
    RTS                         ; A140
RemoveType16Entry:
; A = index: shifts the type-$16 tables $0D52/$0D58 down over it ($0D7C = index), then RemoveNthEntryOfType $16; called by CheckPlayerContacts and CheckShotHits
    STA $062E                   ; A141
    STA $0D7C                   ; A144
B1DD_A147:
    CLC                         ; A147
    INC $062E                   ; A148
    LDX $062E                   ; A14B
    LDA $0D52,X                 ; A14E
    DEX                         ; A151
    STA $0D52,X                 ; A152
    INX                         ; A155
    LDA $0D58,X                 ; A156
    DEX                         ; A159
    STA $0D58,X                 ; A15A
    LDA $062E                   ; A15D
    CMP #$06                    ; A160
    BCC B1DD_A147               ; A162
    LDA #$16                    ; A164
    JSR RemoveNthEntryOfType    ; A166
    RTS                         ; A169
RemoveType15Entry:
; A = index: shifts the type-$15 tables $0D46/$0D4C down over it ($0D7B = index), then RemoveNthEntryOfType $15; code in a data region, called by CheckPlayerContacts and CheckShotHits
    .byte $8D
; data region $3BA16B-$3BA192 (code): code reached by the JSR at $C629 (bank 1DE) (decoded code) at $A16A; not decoded by disasm.py; bank 1DD is the only bank of the module at $A000-$BFFF
    .byte $2E,$06,$8D,$7B,$0D,$18,$EE,$2E,$06,$AE,$2E,$06,$BD,$46,$0D,$CA
    .byte $9D,$46,$0D,$E8,$BD,$4C,$0D,$CA,$9D,$4C,$0D,$AD,$2E,$06,$C9,$06
    .byte $90,$E3,$A9,$15,$20,$F0,$A9,$60
RemoveType0FEntry:
; A = index: shifts the type-$0F tables $0D0C/$0D12 down over it, then RemoveNthEntryOfType $0F
    STA $062E                   ; A193
    STA $0D75                   ; A196
B1DD_A199:
    CLC                         ; A199
    INC $062E                   ; A19A
    LDX $062E                   ; A19D
    LDA $0D0C,X                 ; A1A0
    DEX                         ; A1A3
    STA $0D0C,X                 ; A1A4
    INX                         ; A1A7
    LDA $0D12,X                 ; A1A8
    DEX                         ; A1AB
    STA $0D12,X                 ; A1AC
    LDA $062E                   ; A1AF
    CMP #$06                    ; A1B2
    BCC B1DD_A199               ; A1B4
    LDA #$0F                    ; A1B6
    JSR RemoveNthEntryOfType    ; A1B8
    RTS                         ; A1BB
FindEntryOfTypeAt:
; A = type, X/Y = position: A = how many entries of that type come before the one at X/Y in the $0800 list
    STA $064C                   ; A1BC
    STX $0670                   ; A1BF
    STY $0672                   ; A1C2
    LDA #$00                    ; A1C5
    STA $066E                   ; A1C7
    LDA #$FF                    ; A1CA
    STA $0656                   ; A1CC
B1DD_A1CF:
    CLC                         ; A1CF
    INC $0656                   ; A1D0
    LDA $0656                   ; A1D3
    CLC                         ; A1D6
    ADC $0656                   ; A1D7
    ADC $0656                   ; A1DA
    TAX                         ; A1DD
    LDA EVTType,X               ; A1DE
    STA $0664                   ; A1E1
    CMP #$FF                    ; A1E4
    BEQ B1DD_A209               ; A1E6
    CMP $064C                   ; A1E8
    BNE B1DD_A1CF               ; A1EB
    INX                         ; A1ED
    LDA EVTType,X               ; A1EE
    CMP $0670                   ; A1F1
    BNE B1DD_A202               ; A1F4
    INX                         ; A1F6
    LDA EVTType,X               ; A1F7
    CMP $0672                   ; A1FA
    BNE B1DD_A202               ; A1FD
    JMP B1DD_A209               ; A1FF
B1DD_A202:
    CLC                         ; A202
    INC $066E                   ; A203
    JMP B1DD_A1CF               ; A206
B1DD_A209:
    LDA $066E                   ; A209
    RTS                         ; A20C
RemoveShotEntry:
; A = index: shifts the type-$17 tables $0D5E (direction)/$0D61 (distance) down over it, then RemoveNthEntryOfType $17
    STA $062E                   ; A20D
    STA $0D7D                   ; A210
B1DD_A213:
    CLC                         ; A213
    INC $062E                   ; A214
    LDX $062E                   ; A217
    LDA $0D5E,X                 ; A21A
    DEX                         ; A21D
    STA $0D5E,X                 ; A21E
    INX                         ; A221
    LDA $0D61,X                 ; A222
    DEX                         ; A225
    STA $0D61,X                 ; A226
    LDA $062E                   ; A229
    CMP #$03                    ; A22C
    BCC B1DD_A213               ; A22E
    LDA #$17                    ; A230
    JSR RemoveNthEntryOfType    ; A232
    RTS                         ; A235
RemoveType0EEntry:
; A = index: shifts the type-$0E tables $0D00 (base Y)/$0D06 (bob phase) down over it, then RemoveNthEntryOfType $0E
    STA $062E                   ; A236
    STA $0D74                   ; A239
B1DD_A23C:
    CLC                         ; A23C
    INC $062E                   ; A23D
    LDX $062E                   ; A240
    LDA $0D00,X                 ; A243
    DEX                         ; A246
    STA $0D00,X                 ; A247
    INX                         ; A24A
    LDA $0D06,X                 ; A24B
    DEX                         ; A24E
    STA $0D06,X                 ; A24F
    LDA $062E                   ; A252
    CMP #$06                    ; A255
    BCC B1DD_A23C               ; A257
    LDA #$0E                    ; A259
    JSR RemoveNthEntryOfType    ; A25B
    RTS                         ; A25E
SetPlayerEntryPosition:
; SetNthEntryPosition for type 0 at the player position $0608/$060A
    LDA #$00                    ; A25F
    LDX $0608                   ; A261
    LDY $060A                   ; A264
    JSR SetNthEntryPosition     ; A267
    RTS                         ; A26A
LoadStageLayout:
; stage $0606 4-6/7-9/10+: CopyBackdropBand 4/5/6; then reads the 16 x 11 cell grid for the stage (pointer table $B305) into the $0800 list (cell $18 = player start into $0608/$060A, blocks drawn into the nametable)
    LDA $0606                   ; A26B
    CMP #$04                    ; A26E
    BCS B1DD_A277               ; A270
    LDA #$00                    ; A272
    JMP B1DD_A2A0               ; A274
B1DD_A277:
    LDA $0606                   ; A277
    CMP #$07                    ; A27A
    BCS B1DD_A288               ; A27C
    LDA #$04                    ; A27E
    JSR CopyBackdropBand        ; A280
    LDA #$01                    ; A283
    JMP B1DD_A2A0               ; A285
B1DD_A288:
    LDA $0606                   ; A288
    CMP #$0A                    ; A28B
    BCS B1DD_A299               ; A28D
    LDA #$05                    ; A28F
    JSR CopyBackdropBand        ; A291
    LDA #$02                    ; A294
    JMP B1DD_A2A0               ; A296
B1DD_A299:
    LDA #$06                    ; A299
    JSR CopyBackdropBand        ; A29B
    LDA #$02                    ; A29E
B1DD_A2A0:
    LDA $0606                   ; A2A0
    SEC                         ; A2A3
    SBC #$01                    ; A2A4
    ASL A                       ; A2A6
    TAY                         ; A2A7
    LDA B1DD_B305,Y             ; A2A8
    STA $B9                     ; A2AB
    LDA B1DD_B305+1,Y           ; A2AD
    STA $BA                     ; A2B0
    LDA #$00                    ; A2B2
    STA $0602                   ; A2B4
    STA $0604                   ; A2B7
    STA $0603                   ; A2BA
    STA $0605                   ; A2BD
    LDA #$FE                    ; A2C0
    STA $062E                   ; A2C2
B1DD_A2C5:
    CLC                         ; A2C5
    INC $0602                   ; A2C6
    LDY $062C                   ; A2C9
    LDA ($B9),Y                 ; A2CC
    STA $060C                   ; A2CE
    INC $062C                   ; A2D1
    LDA $060C                   ; A2D4
    CMP #$00                    ; A2D7
    BEQ B1DD_A2DE               ; A2D9
    JMP B1DD_A2E1               ; A2DB
B1DD_A2DE:
    JMP B1DD_A450               ; A2DE
B1DD_A2E1:
    LDA $060C                   ; A2E1
    CMP #$18                    ; A2E4
    BNE B1DD_A2ED               ; A2E6
    LDA #$00                    ; A2E8
    STA $060C                   ; A2EA
B1DD_A2ED:
    LDA $061E                   ; A2ED
    CLC                         ; A2F0
    ADC $061E                   ; A2F1
    ADC $061E                   ; A2F4
    TAY                         ; A2F7
    LDA $060C                   ; A2F8
    STA EVTType,Y               ; A2FB
    LDX $0602                   ; A2FE
    LDY $0604                   ; A301
    JSR CellToPixel             ; A304
    STA $0625                   ; A307
    LDA $060C                   ; A30A
    CMP #$15                    ; A30D
    BNE B1DD_A31A               ; A30F
    LDA $0625                   ; A311
    CLC                         ; A314
    ADC #$09                    ; A315
    STA $0625                   ; A317
B1DD_A31A:
    LDA $061E                   ; A31A
    CLC                         ; A31D
    ADC $061E                   ; A31E
    ADC $061E                   ; A321
    TAY                         ; A324
    TXA                         ; A325
    INY                         ; A326
    STA EVTType,Y               ; A327
    LDA $060C                   ; A32A
    CMP #$00                    ; A32D
    BNE B1DD_A337               ; A32F
    LDA EVTType,Y               ; A331
    STA $0608                   ; A334
B1DD_A337:
    INY                         ; A337
    LDA $0625                   ; A338
    STA EVTType,Y               ; A33B
    LDA $060C                   ; A33E
    CMP #$00                    ; A341
    BNE B1DD_A34B               ; A343
    LDA $0625                   ; A345
    STA $060A                   ; A348
B1DD_A34B:
    LDA $060C                   ; A34B
    CMP #$0E                    ; A34E
    BNE B1DD_A36B               ; A350
    LDX $0D74                   ; A352
    LDA $0625                   ; A355
    STA $0D00,X                 ; A358
    LDA $0D74                   ; A35B
    ASL A                       ; A35E
    ASL A                       ; A35F
    ASL A                       ; A360
    ASL A                       ; A361
    ASL A                       ; A362
    ASL A                       ; A363
    STA $0D06,X                 ; A364
    CLC                         ; A367
    INC $0D74                   ; A368
B1DD_A36B:
    LDA $060C                   ; A36B
    CMP #$0F                    ; A36E
    BNE B1DD_A38B               ; A370
    LDX $0D75                   ; A372
    LDA $0625                   ; A375
    STA $0D0C,X                 ; A378
    LDA $0D74                   ; A37B
    ASL A                       ; A37E
    ASL A                       ; A37F
    ASL A                       ; A380
    ASL A                       ; A381
    ASL A                       ; A382
    ASL A                       ; A383
    STA $0D12,X                 ; A384
    CLC                         ; A387
    INC $0D75                   ; A388
B1DD_A38B:
    LDA $060C                   ; A38B
    CMP #$11                    ; A38E
    BNE B1DD_A3A5               ; A390
    LDA $0D77                   ; A392
    CLC                         ; A395
    ADC $0600                   ; A396
    AND #$01                    ; A399
    LDX $0D77                   ; A39B
    STA $0D20,X                 ; A39E
    CLC                         ; A3A1
    INC $0D77                   ; A3A2
B1DD_A3A5:
    LDA $060C                   ; A3A5
    CMP #$13                    ; A3A8
    BNE B1DD_A3C0               ; A3AA
    LDA $0D79                   ; A3AC
    CLC                         ; A3AF
    ADC $0600                   ; A3B0
    AND #$02                    ; A3B3
    LSR A                       ; A3B5
    LDX $0D79                   ; A3B6
    STA $0D28,X                 ; A3B9
    CLC                         ; A3BC
    INC $0D79                   ; A3BD
B1DD_A3C0:
    LDA $060C                   ; A3C0
    CMP #$14                    ; A3C3
    BNE B1DD_A3DC               ; A3C5
    LDA $0D7A                   ; A3C7
    CLC                         ; A3CA
    ADC $0600                   ; A3CB
    AND #$04                    ; A3CE
    LSR A                       ; A3D0
    LSR A                       ; A3D1
    LDX $0D7A                   ; A3D2
    STA $0D37,X                 ; A3D5
    CLC                         ; A3D8
    INC $0D7A                   ; A3D9
B1DD_A3DC:
    LDA $060C                   ; A3DC
    CMP #$04                    ; A3DF
    BNE B1DD_A3EF               ; A3E1
    LDX $0D7E                   ; A3E3
    LDA #$1E                    ; A3E6
    STA $0D64,X                 ; A3E8
    CLC                         ; A3EB
    INC $0D7E                   ; A3EC
B1DD_A3EF:
    LDA $060C                   ; A3EF
    CMP #$07                    ; A3F2
    BNE B1DD_A402               ; A3F4
    LDX $0D7F                   ; A3F6
    LDA #$1E                    ; A3F9
    STA $0D6C,X                 ; A3FB
    CLC                         ; A3FE
    INC $0D7F                   ; A3FF
B1DD_A402:
    LDA $060C                   ; A402
    CMP #$0E                    ; A405
    BCS B1DD_A428               ; A407
    CMP #$00                    ; A409
    BEQ B1DD_A428               ; A40B
    LDA #$82                    ; A40D
    CLC                         ; A40F
    ADC $062E                   ; A410
    STA $060E                   ; A413
    LDA #$00                    ; A416
    ADC $062F                   ; A418
    SEC                         ; A41B
    SBC #$01                    ; A41C
    TAY                         ; A41E
    LDX $060E                   ; A41F
    LDA $060C                   ; A422
    JSR QueueCellBlock          ; A425
B1DD_A428:
    CLC                         ; A428
    INC $061E                   ; A429
    LDA $061E                   ; A42C
    AND #$08                    ; A42F
    LSR A                       ; A431
    LSR A                       ; A432
    LSR A                       ; A433
    CMP $0630                   ; A434
    BEQ B1DD_A450               ; A437
    LDA $0630                   ; A439
    CMP #$00                    ; A43C
    BEQ B1DD_A448               ; A43E
    LDA #$00                    ; A440
    STA $0630                   ; A442
    JMP B1DD_A44D               ; A445
B1DD_A448:
    LDA #$01                    ; A448
    STA $0630                   ; A44A
B1DD_A44D:
    JSR EndFrame                ; A44D
B1DD_A450:
    LDA #$02                    ; A450
    CLC                         ; A452
    ADC $062E                   ; A453
    STA $062E                   ; A456
    LDA #$00                    ; A459
    ADC $062F                   ; A45B
    STA $062F                   ; A45E
    LDA $0602                   ; A461
    CMP #$10                    ; A464
    BCC B1DD_A46B               ; A466
    JMP B1DD_A46E               ; A468
B1DD_A46B:
    JMP B1DD_A2C5               ; A46B
B1DD_A46E:
    CLC                         ; A46E
    INC $0604                   ; A46F
    LDA #$00                    ; A472
    STA $0602                   ; A474
    LDA #$20                    ; A477
    CLC                         ; A479
    ADC $062E                   ; A47A
    STA $062E                   ; A47D
    LDA #$00                    ; A480
    ADC $062F                   ; A482
    STA $062F                   ; A485
    LDA $0604                   ; A488
    CMP #$0B                    ; A48B
    BCS B1DD_A492               ; A48D
    JMP B1DD_A2C5               ; A48F
B1DD_A492:
    LDA $061E                   ; A492
    CLC                         ; A495
    ADC $061E                   ; A496
    ADC $061E                   ; A499
    TAY                         ; A49C
    LDA #$FF                    ; A49D
    STA EVTType,Y               ; A49F
    JSR ClearTable0D74          ; A4A2
    RTS                         ; A4A5
QueueCellBlock:
; A = cell type 1-13: QueueScreenBlockBoth of the 2 x 2 tiles at stage-screen page 7, offset (A - 1) * 2, to PPU address Y:X
    SEC                         ; A4A6
    SBC #$01                    ; A4A7
    ASL A                       ; A4A9
    STA $04                     ; A4AA
    STX $02                     ; A4AC
    STY $03                     ; A4AE
    LDA #$07                    ; A4B0
    STA $05                     ; A4B2
    LDA #$02                    ; A4B4
    STA $06                     ; A4B6
    STA $07                     ; A4B8
    JSR QueueScreenBlockBoth    ; A4BA
    RTS                         ; A4BD
CopyBackdropBand:
; A = page: 16 frames, each QueueScreenBlockBoth of a 2 x 8 tile piece from stage-screen offset A*256 + 2i
    STA $060C                   ; A4BE
    LDA #$00                    ; A4C1
    STA $0602                   ; A4C3
B1DD_A4C6:
    CLC                         ; A4C6
    INC $0602                   ; A4C7
    LDA $0602                   ; A4CA
    SEC                         ; A4CD
    SBC #$01                    ; A4CE
    ASL A                       ; A4D0
    STA $04                     ; A4D1
    LDA $060C                   ; A4D3
    STA $05                     ; A4D6
    LDA #$02                    ; A4D8
    STA $03                     ; A4DA
    LDA $0602                   ; A4DC
    ASL A                       ; A4DF
    ADC #$BE                    ; A4E0
    STA $02                     ; A4E2
    LDA #$02                    ; A4E4
    STA $06                     ; A4E6
    LDA #$08                    ; A4E8
    STA $07                     ; A4EA
    JSR QueueScreenBlockBoth    ; A4EC
    JSR EndFrame                ; A4EF
    LDA $0602                   ; A4F2
    CMP #$10                    ; A4F5
    BCS B1DD_A4FC               ; A4F7
    JMP B1DD_A4C6               ; A4F9
B1DD_A4FC:
    RTS                         ; A4FC
DrawStageNumber:
; stage $0606 / 10 as two QueueDigit1x2 digits at offsets $27/$28
    LDA $0606                   ; A4FD
    STA $060E                   ; A500
    LDA #$0A                    ; A503
    STA $0604                   ; A505
    LDA #$00                    ; A508
    STA $0605                   ; A50A
    LDA #$00                    ; A50D
    STA $061A                   ; A50F
    LDY #$10                    ; A512
    CLC                         ; A514
    ROL $060E                   ; A515
    ROL $060F                   ; A518
B1DD_A51B:
    ROL $061A                   ; A51B
    BCS B1DD_A528               ; A51E
    LDA $061A                   ; A520
    CMP $0604                   ; A523
    BCC B1DD_A532               ; A526
B1DD_A528:
    LDA $061A                   ; A528
    SBC $0604                   ; A52B
    STA $061A                   ; A52E
    SEC                         ; A531
B1DD_A532:
    ROL $060E                   ; A532
    ROL $060F                   ; A535
    DEY                         ; A538
    BNE B1DD_A51B               ; A539
    LDX $060E                   ; A53B
    LDA #$27                    ; A53E
    LDY #$00                    ; A540
    JSR QueueDigit1x2           ; A542
    LDX $061A                   ; A545
    LDA #$28                    ; A548
    LDY #$00                    ; A54A
    JSR QueueDigit1x2           ; A54C
    RTS                         ; A54F
QueueDigit1x2:
; digit X (tile block from the table $B29B) as a 1 x 2 block at nametable address Y:A (QueueScreenBlock)
    STA $060C                   ; A550
    LDA #$00                    ; A553
    STA $060D                   ; A555
    LDA B1DD_B29B,X             ; A558
    STA $04                     ; A55B
    LDA #$00                    ; A55D
    STA $05                     ; A55F
    LDA $060C                   ; A561
    STA $02                     ; A564
    TYA                         ; A566
    STA $03                     ; A567
    LDA #$01                    ; A569
    STA $06                     ; A56B
    LDA #$02                    ; A56D
    STA $07                     ; A56F
    JSR QueueScreenBlock        ; A571
    RTS                         ; A574
DrawEnergyCounter:
; E counter $0680/$0681 as four QueueDigit1x2 digits at offsets $2C-$2F
    LDA $0680                   ; A575
    STA $0684                   ; A578
    LDA $0681                   ; A57B
    STA $0685                   ; A57E
    LDA #$64                    ; A581
    STA $0686                   ; A583
    LDA #$00                    ; A586
    STA $0664                   ; A588
    LDY #$10                    ; A58B
    CLC                         ; A58D
    ROL $0684                   ; A58E
    ROL $0685                   ; A591
B1DD_A594:
    ROL $0664                   ; A594
    BCS B1DD_A5A1               ; A597
    LDA $0664                   ; A599
    CMP $0686                   ; A59C
    BCC B1DD_A5AB               ; A59F
B1DD_A5A1:
    LDA $0664                   ; A5A1
    SBC $0686                   ; A5A4
    STA $0664                   ; A5A7
    SEC                         ; A5AA
B1DD_A5AB:
    ROL $0684                   ; A5AB
    ROL $0685                   ; A5AE
    DEY                         ; A5B1
    BNE B1DD_A594               ; A5B2
    LDA #$0A                    ; A5B4
    STA $0686                   ; A5B6
    LDA #$00                    ; A5B9
    STA $0688                   ; A5BB
    LDY #$10                    ; A5BE
    CLC                         ; A5C0
    ROL $0684                   ; A5C1
    ROL $0685                   ; A5C4
B1DD_A5C7:
    ROL $0688                   ; A5C7
    BCS B1DD_A5D4               ; A5CA
    LDA $0688                   ; A5CC
    CMP $0686                   ; A5CF
    BCC B1DD_A5DE               ; A5D2
B1DD_A5D4:
    LDA $0688                   ; A5D4
    SBC $0686                   ; A5D7
    STA $0688                   ; A5DA
    SEC                         ; A5DD
B1DD_A5DE:
    ROL $0684                   ; A5DE
    ROL $0685                   ; A5E1
    DEY                         ; A5E4
    BNE B1DD_A5C7               ; A5E5
    LDX $0684                   ; A5E7
    LDA #$2C                    ; A5EA
    LDY #$00                    ; A5EC
    JSR QueueDigit1x2           ; A5EE
    LDX $0688                   ; A5F1
    LDA #$2D                    ; A5F4
    LDY #$00                    ; A5F6
    JSR QueueDigit1x2           ; A5F8
    LDA #$0A                    ; A5FB
    STA $0686                   ; A5FD
    LDA #$00                    ; A600
    STA $068A                   ; A602
    LDY #$10                    ; A605
    CLC                         ; A607
    ROL $0664                   ; A608
    ROL $0665                   ; A60B
B1DD_A60E:
    ROL $068A                   ; A60E
    BCS B1DD_A61B               ; A611
    LDA $068A                   ; A613
    CMP $0686                   ; A616
    BCC B1DD_A625               ; A619
B1DD_A61B:
    LDA $068A                   ; A61B
    SBC $0686                   ; A61E
    STA $068A                   ; A621
    SEC                         ; A624
B1DD_A625:
    ROL $0664                   ; A625
    ROL $0665                   ; A628
    DEY                         ; A62B
    BNE B1DD_A60E               ; A62C
    LDA #$2E                    ; A62E
    LDX $0664                   ; A630
    LDY #$00                    ; A633
    JSR QueueDigit1x2           ; A635
    LDX $068A                   ; A638
    LDA #$2F                    ; A63B
    LDY #$00                    ; A63D
    JSR QueueDigit1x2           ; A63F
    RTS                         ; A642
DrawScore:
; 24-bit score $0620-$0622 as five QueueDigit1x2 digits at offsets $37-$3B
    LDA $0620                   ; A643
    STA $0623                   ; A646
    LDA $0621                   ; A649
    STA $0624                   ; A64C
    LDA $0622                   ; A64F
    STA $0625                   ; A652
    LDA #$E8                    ; A655
    STA $0604                   ; A657
    LDA #$03                    ; A65A
    STA $0605                   ; A65C
    LDA #$00                    ; A65F
    STA $0616                   ; A661
    STA $0617                   ; A664
    LDY #$20                    ; A667
    CLC                         ; A669
    ROL $0623                   ; A66A
    ROL $0624                   ; A66D
    ROL $0625                   ; A670
    ROL $0626                   ; A673
B1DD_A676:
    ROL $0616                   ; A676
    ROL $0617                   ; A679
    BCS B1DD_A692               ; A67C
    LDA $0617                   ; A67E
    CMP $0605                   ; A681
    BEQ B1DD_A68A               ; A684
    BCC B1DD_A6A5               ; A686
    BCS B1DD_A692               ; A688
B1DD_A68A:
    LDA $0616                   ; A68A
    CMP $0604                   ; A68D
    BCC B1DD_A6A5               ; A690
B1DD_A692:
    LDA $0616                   ; A692
    SBC $0604                   ; A695
    STA $0616                   ; A698
    LDA $0617                   ; A69B
    SBC $0605                   ; A69E
    STA $0617                   ; A6A1
    SEC                         ; A6A4
B1DD_A6A5:
    ROL $0623                   ; A6A5
    ROL $0624                   ; A6A8
    ROL $0625                   ; A6AB
    ROL $0626                   ; A6AE
    DEY                         ; A6B1
    BNE B1DD_A676               ; A6B2
    LDA #$00                    ; A6B4
    STA $0605                   ; A6B6
    LDA #$0A                    ; A6B9
    STA $0604                   ; A6BB
    LDA #$00                    ; A6BE
    STA $061A                   ; A6C0
    LDY #$10                    ; A6C3
    CLC                         ; A6C5
    ROL $0623                   ; A6C6
    ROL $0624                   ; A6C9
B1DD_A6CC:
    ROL $061A                   ; A6CC
    BCS B1DD_A6D9               ; A6CF
    LDA $061A                   ; A6D1
    CMP $0604                   ; A6D4
    BCC B1DD_A6E3               ; A6D7
B1DD_A6D9:
    LDA $061A                   ; A6D9
    SBC $0604                   ; A6DC
    STA $061A                   ; A6DF
    SEC                         ; A6E2
B1DD_A6E3:
    ROL $0623                   ; A6E3
    ROL $0624                   ; A6E6
    DEY                         ; A6E9
    BNE B1DD_A6CC               ; A6EA
    LDX $0623                   ; A6EC
    LDA #$37                    ; A6EF
    LDY #$00                    ; A6F1
    JSR QueueDigit1x2           ; A6F3
    JSR EndFrame                ; A6F6
    LDX $061A                   ; A6F9
    LDA #$38                    ; A6FC
    LDY #$00                    ; A6FE
    JSR QueueDigit1x2           ; A700
    LDA #$00                    ; A703
    STA $0605                   ; A705
    LDA #$64                    ; A708
    STA $0604                   ; A70A
    LDA #$00                    ; A70D
    STA $061A                   ; A70F
    LDY #$10                    ; A712
    CLC                         ; A714
    ROL $0616                   ; A715
    ROL $0617                   ; A718
B1DD_A71B:
    ROL $061A                   ; A71B
    BCS B1DD_A728               ; A71E
    LDA $061A                   ; A720
    CMP $0604                   ; A723
    BCC B1DD_A732               ; A726
B1DD_A728:
    LDA $061A                   ; A728
    SBC $0604                   ; A72B
    STA $061A                   ; A72E
    SEC                         ; A731
B1DD_A732:
    ROL $0616                   ; A732
    ROL $0617                   ; A735
    DEY                         ; A738
    BNE B1DD_A71B               ; A739
    LDX $0616                   ; A73B
    LDA #$39                    ; A73E
    LDY #$00                    ; A740
    JSR QueueDigit1x2           ; A742
    JSR EndFrame                ; A745
    LDA #$00                    ; A748
    STA $0605                   ; A74A
    LDA #$0A                    ; A74D
    STA $0604                   ; A74F
    LDA #$00                    ; A752
    STA $0616                   ; A754
    LDY #$10                    ; A757
    CLC                         ; A759
    ROL $061A                   ; A75A
    ROL $061B                   ; A75D
B1DD_A760:
    ROL $0616                   ; A760
    BCS B1DD_A76D               ; A763
    LDA $0616                   ; A765
    CMP $0604                   ; A768
    BCC B1DD_A777               ; A76B
B1DD_A76D:
    LDA $0616                   ; A76D
    SBC $0604                   ; A770
    STA $0616                   ; A773
    SEC                         ; A776
B1DD_A777:
    ROL $061A                   ; A777
    ROL $061B                   ; A77A
    DEY                         ; A77D
    BNE B1DD_A760               ; A77E
    LDX $061A                   ; A780
    LDA #$3A                    ; A783
    LDY #$00                    ; A785
    JSR QueueDigit1x2           ; A787
    LDX $0616                   ; A78A
    LDA #$3B                    ; A78D
    LDY #$00                    ; A78F
    JSR QueueDigit1x2           ; A791
    RTS                         ; A794
DrawSpriteEntries:
; DrawSpriteAt for every entry of the $0800 list of type 0 or $0E and up (player frame from $061C, $0636, $0682 and $0678)
    LDA #$FF                    ; A795
    STA $0602                   ; A797
DrawSpriteEntriesLoop:
; DrawSpriteEntries: next 3-byte entry of the $0800 list; $FF ends the list (DrawSpriteEntriesDone)
    CLC                         ; A79A
    INC $0602                   ; A79B
    LDA $0602                   ; A79E
    CLC                         ; A7A1
    ADC $0602                   ; A7A2
    ADC $0602                   ; A7A5
    TAX                         ; A7A8
    LDA EVTType,X               ; A7A9
    CMP #$FF                    ; A7AC
    BNE B1DD_A7B3               ; A7AE
    JMP DrawSpriteEntriesDone   ; A7B0
B1DD_A7B3:
    CMP #$00                    ; A7B3
    BEQ B1DD_A7BE               ; A7B5
    CMP #$0E                    ; A7B7
    BCS B1DD_A7BE               ; A7B9
    JMP DrawSpriteEntriesNext   ; A7BB
B1DD_A7BE:
    STA $0604                   ; A7BE
    INX                         ; A7C1
    LDA EVTType,X               ; A7C2
    STA $0623                   ; A7C5
    INX                         ; A7C8
    LDA EVTType,X               ; A7C9
    STA $0625                   ; A7CC
    LDA $0604                   ; A7CF
    CMP #$0E                    ; A7D2
    BNE B1DD_A7E7               ; A7D4
    LDX #$00                    ; A7D6
    LDY $0625                   ; A7D8
    LDA B1DD_B28B,X             ; A7DB
    LDX $0623                   ; A7DE
    JSR DrawSpriteAt            ; A7E1
    JMP DrawSpriteEntriesNext   ; A7E4
B1DD_A7E7:
    LDA $0604                   ; A7E7
    CMP #$0F                    ; A7EA
    BNE B1DD_A809               ; A7EC
    LDA $0600                   ; A7EE
    AND #$08                    ; A7F1
    LSR A                       ; A7F3
    LSR A                       ; A7F4
    LSR A                       ; A7F5
    CLC                         ; A7F6
    ADC #$01                    ; A7F7
    TAX                         ; A7F9
    LDA B1DD_B28B,X             ; A7FA
    LDX $0623                   ; A7FD
    LDY $0625                   ; A800
    JSR DrawSpriteAt            ; A803
    JMP DrawSpriteEntriesNext   ; A806
B1DD_A809:
    LDA $0604                   ; A809
    CMP #$10                    ; A80C
    BNE B1DD_A842               ; A80E
    LDA $0625                   ; A810
    CLC                         ; A813
    ADC #$07                    ; A814
    STA $0625                   ; A816
    LDA $0623                   ; A819
    AND #$06                    ; A81C
    LSR A                       ; A81E
    STA $060C                   ; A81F
    LDX $0D76                   ; A822
    LDA $0D18,X                 ; A825
    ASL A                       ; A828
    ASL A                       ; A829
    CLC                         ; A82A
    ADC $060C                   ; A82B
    TAX                         ; A82E
    LDA B1DD_B293,X             ; A82F
    LDX $0623                   ; A832
    LDY $0625                   ; A835
    JSR DrawSpriteAt            ; A838
    CLC                         ; A83B
    INC $0D76                   ; A83C
    JMP DrawSpriteEntriesNext   ; A83F
B1DD_A842:
    LDA $0604                   ; A842
    CMP #$11                    ; A845
    BNE B1DD_A872               ; A847
    LDA $0600                   ; A849
    AND #$08                    ; A84C
    LSR A                       ; A84E
    LSR A                       ; A84F
    LSR A                       ; A850
    STA $060C                   ; A851
    LDX $0D77                   ; A854
    LDA $0D20,X                 ; A857
    ASL A                       ; A85A
    CLC                         ; A85B
    ADC $060C                   ; A85C
    TAX                         ; A85F
    LDA B1DD_B27F,X             ; A860
    LDX $0623                   ; A863
    LDY $0625                   ; A866
    JSR DrawSpriteAt            ; A869
    INC $0D77                   ; A86C
    JMP DrawSpriteEntriesNext   ; A86F
B1DD_A872:
    LDA $0604                   ; A872
    CMP #$12                    ; A875
    BNE B1DD_A899               ; A877
    LDA $0625                   ; A879
    CLC                         ; A87C
    ADC #$09                    ; A87D
    STA $0625                   ; A87F
    LDA $0623                   ; A882
    AND #$0C                    ; A885
    LSR A                       ; A887
    LSR A                       ; A888
    TAX                         ; A889
    LDA B1DD_B273,X             ; A88A
    LDX $0623                   ; A88D
    LDY $0625                   ; A890
    JSR DrawSpriteAt            ; A893
    JMP DrawSpriteEntriesNext   ; A896
B1DD_A899:
    LDA $0604                   ; A899
    CMP #$13                    ; A89C
    BNE B1DD_A8D3               ; A89E
    LDX $0D79                   ; A8A0
    LDA $0D2D,X                 ; A8A3
    CMP #$01                    ; A8A6
    BEQ B1DD_A8CC               ; A8A8
    LDA $0623                   ; A8AA
    AND #$02                    ; A8AD
    LSR A                       ; A8AF
    STA $060C                   ; A8B0
    LDX $0D79                   ; A8B3
    LDA $0D28,X                 ; A8B6
    ASL A                       ; A8B9
    ASL A                       ; A8BA
    CLC                         ; A8BB
    ADC $060C                   ; A8BC
    TAX                         ; A8BF
    LDA B1DD_B277,X             ; A8C0
    LDX $0623                   ; A8C3
    LDY $0625                   ; A8C6
    JSR DrawSpriteAt            ; A8C9
B1DD_A8CC:
    CLC                         ; A8CC
    INC $0D79                   ; A8CD
    JMP DrawSpriteEntriesNext   ; A8D0
B1DD_A8D3:
    LDA $0604                   ; A8D3
    CMP #$14                    ; A8D6
    BNE B1DD_A915               ; A8D8
    LDA $0623                   ; A8DA
    AND #$02                    ; A8DD
    LSR A                       ; A8DF
    STA $060C                   ; A8E0
    LDX $0D7A                   ; A8E3
    LDA $0D37,X                 ; A8E6
    ASL A                       ; A8E9
    ASL A                       ; A8EA
    CLC                         ; A8EB
    ADC $060C                   ; A8EC
    STA $060C                   ; A8EF
    LDA $0D41,X                 ; A8F2
    CMP #$02                    ; A8F5
    BNE B1DD_A8FC               ; A8F7
    JMP B1DD_A90E               ; A8F9
B1DD_A8FC:
    ASL A                       ; A8FC
    CLC                         ; A8FD
    ADC $060C                   ; A8FE
    TAX                         ; A901
    LDA B1DD_B277,X             ; A902
    LDX $0623                   ; A905
    LDY $0625                   ; A908
    JSR DrawSpriteAt            ; A90B
B1DD_A90E:
    CLC                         ; A90E
    INC $0D7A                   ; A90F
    JMP DrawSpriteEntriesNext   ; A912
B1DD_A915:
    LDA $0604                   ; A915
    CMP #$15                    ; A918
    BNE B1DD_A92D               ; A91A
    LDX #$00                    ; A91C
    LDA B1DD_B283,X             ; A91E
    LDX $0623                   ; A921
    LDY $0625                   ; A924
    JSR DrawSpriteAt            ; A927
    JMP DrawSpriteEntriesNext   ; A92A
B1DD_A92D:
    LDA $0604                   ; A92D
    CMP #$16                    ; A930
    BNE B1DD_A945               ; A932
    LDX #$01                    ; A934
    LDA B1DD_B267,X             ; A936
    LDX $0623                   ; A939
    LDY $0625                   ; A93C
    JSR DrawSpriteAt            ; A93F
    JMP DrawSpriteEntriesNext   ; A942
B1DD_A945:
    LDA $0604                   ; A945
    CMP #$17                    ; A948
    BNE B1DD_A95A               ; A94A
    LDX #$00                    ; A94C
    LDA B1DD_B267,X             ; A94E
    LDX $0623                   ; A951
    LDY $0625                   ; A954
    JSR DrawSpriteAt            ; A957
B1DD_A95A:
    LDA $0604                   ; A95A
    CMP #$00                    ; A95D
    BNE B1DD_A964               ; A95F
    JMP B1DD_A967               ; A961
B1DD_A964:
    JMP DrawSpriteEntriesNext   ; A964
B1DD_A967:
    LDA $0682                   ; A967
    CMP #$A0                    ; A96A
    BEQ B1DD_A983               ; A96C
    LDA $0600                   ; A96E
    AND #$06                    ; A971
    TAX                         ; A973
    LDA B1DD_B257,X             ; A974
    LDX $0623                   ; A977
    LDY $0625                   ; A97A
    JSR DrawSpriteAt            ; A97D
    JMP DrawSpriteEntriesNext   ; A980
B1DD_A983:
    LDA $061C                   ; A983
    ASL A                       ; A986
    TAX                         ; A987
    LDA $0636                   ; A988
    CMP #$02                    ; A98B
    BEQ B1DD_A999               ; A98D
    LDA $0625                   ; A98F
    CMP #$B0                    ; A992
    BCS B1DD_A999               ; A994
    JMP B1DD_A9B1               ; A996
B1DD_A999:
    LDA $0678                   ; A999
    CMP #$00                    ; A99C
    BNE B1DD_A9C4               ; A99E
    STX $060C                   ; A9A0
    LDA $0623                   ; A9A3
    AND #$02                    ; A9A6
    LSR A                       ; A9A8
    CLC                         ; A9A9
    ADC $060C                   ; A9AA
    TAX                         ; A9AD
    JMP B1DD_A9C4               ; A9AE
B1DD_A9B1:
    LDA $063A                   ; A9B1
    CMP #$00                    ; A9B4
    BEQ B1DD_A9C4               ; A9B6
    LDA $0678                   ; A9B8
    CMP #$00                    ; A9BB
    BNE B1DD_A9C4               ; A9BD
    CLC                         ; A9BF
    DEC $063A                   ; A9C0
    INX                         ; A9C3
B1DD_A9C4:
    LDA $0678                   ; A9C4
    CMP #$00                    ; A9C7
    BEQ B1DD_A9DD               ; A9C9
    CLC                         ; A9CB
    DEC $0678                   ; A9CC
    TXA                         ; A9CF
    ADC #$08                    ; A9D0
    TAX                         ; A9D2
    LDA $0600                   ; A9D3
    AND #$03                    ; A9D6
    CMP #$00                    ; A9D8
    BNE B1DD_A9DD               ; A9DA
    INX                         ; A9DC
B1DD_A9DD:
    LDA B1DD_B257,X             ; A9DD
    LDX $0623                   ; A9E0
    LDY $0625                   ; A9E3
    JSR DrawSpriteAt            ; A9E6
DrawSpriteEntriesNext:
; DrawSpriteEntries: JMP back to DrawSpriteEntriesLoop after each entry
    JMP DrawSpriteEntriesLoop   ; A9E9
DrawSpriteEntriesDone:
; DrawSpriteEntries end: ClearTable0D74, RTS
    JSR ClearTable0D74          ; A9EC
    RTS                         ; A9EF
RemoveNthEntryOfType:
; A = type: removes the n-th entry of that type (n from $0D74 + type - $0E) from the $0800 list, moving the rest up
    STA $0642                   ; A9F0
    CMP #$04                    ; A9F3
    BNE B1DD_A9FD               ; A9F5
    STX $0644                   ; A9F7
    JMP B1DD_AA11               ; A9FA
B1DD_A9FD:
    CMP #$07                    ; A9FD
    BNE B1DD_AA07               ; A9FF
    STX $0644                   ; AA01
    JMP B1DD_AA11               ; AA04
B1DD_AA07:
    SEC                         ; AA07
    SBC #$0E                    ; AA08
    TAX                         ; AA0A
    LDA $0D74,X                 ; AA0B
    STA $0644                   ; AA0E
B1DD_AA11:
    LDA #$FF                    ; AA11
    STA $0614                   ; AA13
B1DD_AA16:
    CLC                         ; AA16
    INC $0614                   ; AA17
    LDA $0614                   ; AA1A
    CLC                         ; AA1D
    ADC $0614                   ; AA1E
    ADC $0614                   ; AA21
    TAX                         ; AA24
    LDA EVTType,X               ; AA25
    STA $060C                   ; AA28
    CMP #$FF                    ; AA2B
    BNE B1DD_AA32               ; AA2D
    JMP B1DD_AA85               ; AA2F
B1DD_AA32:
    LDA $060C                   ; AA32
    CMP $0642                   ; AA35
    BNE B1DD_AA45               ; AA38
    LDA $0644                   ; AA3A
    CMP #$00                    ; AA3D
    BEQ B1DD_AA48               ; AA3F
    CLC                         ; AA41
    DEC $0644                   ; AA42
B1DD_AA45:
    JMP B1DD_AA16               ; AA45
B1DD_AA48:
    CLC                         ; AA48
    INC $0614                   ; AA49
    LDA $0614                   ; AA4C
    CLC                         ; AA4F
    ADC $0614                   ; AA50
    ADC $0614                   ; AA53
    TAX                         ; AA56
    LDA EVTType,X               ; AA57
    CMP #$FF                    ; AA5A
    BEQ B1DD_AA85               ; AA5C
    STX $0612                   ; AA5E
    DEX                         ; AA61
    DEX                         ; AA62
    DEX                         ; AA63
    STA EVTType,X               ; AA64
    LDX $0612                   ; AA67
    INX                         ; AA6A
    LDA EVTType,X               ; AA6B
    DEX                         ; AA6E
    DEX                         ; AA6F
    DEX                         ; AA70
    STA EVTType,X               ; AA71
    LDX $0612                   ; AA74
    INX                         ; AA77
    INX                         ; AA78
    LDA EVTType,X               ; AA79
    DEX                         ; AA7C
    DEX                         ; AA7D
    DEX                         ; AA7E
    STA EVTType,X               ; AA7F
    JMP B1DD_AA48               ; AA82
B1DD_AA85:
    DEX                         ; AA85
    DEX                         ; AA86
    DEX                         ; AA87
    LDA #$FF                    ; AA88
    STA EVTType,X               ; AA8A
    RTS                         ; AA8D
AppendEntry:
; A = type, X/Y = position: writes a new 3-byte entry at the $FF end of the $0800 list
    STX $0632                   ; AA8E
    STY $0634                   ; AA91
    STA $0642                   ; AA94
    LDA #$FF                    ; AA97
    STA $0644                   ; AA99
B1DD_AA9C:
    CLC                         ; AA9C
    INC $0644                   ; AA9D
    LDA $0644                   ; AAA0
    CLC                         ; AAA3
    ADC $0644                   ; AAA4
    ADC $0644                   ; AAA7
    TAX                         ; AAAA
    LDA EVTType,X               ; AAAB
    CMP #$FF                    ; AAAE
    BNE B1DD_AA9C               ; AAB0
    LDA $0642                   ; AAB2
    STA EVTType,X               ; AAB5
    INX                         ; AAB8
    LDA $0632                   ; AAB9
    STA EVTType,X               ; AABC
    INX                         ; AABF
    LDA $0634                   ; AAC0
    STA EVTType,X               ; AAC3
    INX                         ; AAC6
    LDA #$FF                    ; AAC7
    STA EVTType,X               ; AAC9
    RTS                         ; AACC
SetNthEntryPosition:
; A = type, X/Y = position (0 keeps the old value): updates the n-th entry of that type (n from $0D74 + type - $0E, 0 for type 0)
    STX $0632                   ; AACD
    STY $0634                   ; AAD0
    STA $0642                   ; AAD3
    SEC                         ; AAD6
    SBC #$0E                    ; AAD7
    TAX                         ; AAD9
    LDA $0D74,X                 ; AADA
    STA $0644                   ; AADD
    LDA $0642                   ; AAE0
    CMP #$00                    ; AAE3
    BNE B1DD_AAEC               ; AAE5
    LDA #$00                    ; AAE7
    STA $0644                   ; AAE9
B1DD_AAEC:
    LDA #$FF                    ; AAEC
    STA $0614                   ; AAEE
B1DD_AAF1:
    CLC                         ; AAF1
    INC $0614                   ; AAF2
    LDA $0614                   ; AAF5
    CLC                         ; AAF8
    ADC $0614                   ; AAF9
    ADC $0614                   ; AAFC
    TAX                         ; AAFF
    LDA EVTType,X               ; AB00
    STA $060C                   ; AB03
    CMP #$FF                    ; AB06
    BNE B1DD_AB0D               ; AB08
    JMP B1DD_AB46               ; AB0A
B1DD_AB0D:
    LDA $060C                   ; AB0D
    CMP $0642                   ; AB10
    BNE B1DD_AB20               ; AB13
    LDA $0644                   ; AB15
    CMP #$00                    ; AB18
    BEQ B1DD_AB23               ; AB1A
    CLC                         ; AB1C
    DEC $0644                   ; AB1D
B1DD_AB20:
    JMP B1DD_AAF1               ; AB20
B1DD_AB23:
    LDA $0646                   ; AB23
    CMP #$00                    ; AB26
    BEQ B1DD_AB30               ; AB28
    LDA $0646                   ; AB2A
    STA EVTType,X               ; AB2D
B1DD_AB30:
    INX                         ; AB30
    LDA $0632                   ; AB31
    CMP #$00                    ; AB34
    BEQ B1DD_AB3B               ; AB36
    STA EVTType,X               ; AB38
B1DD_AB3B:
    INX                         ; AB3B
    LDA $0634                   ; AB3C
    CMP #$00                    ; AB3F
    BEQ B1DD_AB46               ; AB41
    STA EVTType,X               ; AB43
B1DD_AB46:
    LDA #$00                    ; AB46
    STA $0646                   ; AB48
    RTS                         ; AB4B
ClearTable0D74:
; clears $0D74-$0D7F
    LDA #$00                    ; AB4C
    STA $0D74                   ; AB4E
    STA $0D75                   ; AB51
    STA $0D76                   ; AB54
    STA $0D77                   ; AB57
    STA $0D78                   ; AB5A
    STA $0D79                   ; AB5D
    STA $0D7A                   ; AB60
    STA $0D7B                   ; AB63
    STA $0D7C                   ; AB66
    STA $0D7D                   ; AB69
    STA $0D7E                   ; AB6C
    STA $0D7F                   ; AB6F
    RTS                         ; AB72
CheckPlayerBlockCollision:
; player $0608/$060A against the box (tables $B2A5/$B2D5) of each type 1-$0C entry; sets the contact flags $0636/$0638
    LDA #$FF                    ; AB73
    STA $0602                   ; AB75
B1DD_AB78:
    CLC                         ; AB78
    INC $0602                   ; AB79
    LDA $0602                   ; AB7C
    ADC $0602                   ; AB7F
    ADC $0602                   ; AB82
    TAY                         ; AB85
    LDA EVTType,Y               ; AB86
    STA $0610                   ; AB89
    CMP #$FF                    ; AB8C
    BNE B1DD_AB93               ; AB8E
    JMP B1DD_ACBE               ; AB90
B1DD_AB93:
    LDA $0610                   ; AB93
    CMP #$0D                    ; AB96
    BCC B1DD_AB9D               ; AB98
    JMP B1DD_AB78               ; AB9A
B1DD_AB9D:
    LDA $0610                   ; AB9D
    BNE B1DD_ABA5               ; ABA0
    JMP B1DD_AB78               ; ABA2
B1DD_ABA5:
    INY                         ; ABA5
    LDA EVTType,Y               ; ABA6
    STA $0623                   ; ABA9
    INY                         ; ABAC
    LDA EVTType,Y               ; ABAD
    STA $0625                   ; ABB0
    ASL $0610                   ; ABB3
    LDX $0610                   ; ABB6
    LDA B1DD_B2A5,X             ; ABB9
    CLC                         ; ABBC
    ADC $0623                   ; ABBD
    CMP #$07                    ; ABC0
    BCC B1DD_ABC7               ; ABC2
    SEC                         ; ABC4
    SBC #$07                    ; ABC5
B1DD_ABC7:
    STA $0660                   ; ABC7
    CMP $0608                   ; ABCA
    BCC B1DD_ABD2               ; ABCD
    JMP B1DD_AC11               ; ABCF
B1DD_ABD2:
    LDX $0610                   ; ABD2
    LDA B1DD_B2D5,X             ; ABD5
    CLC                         ; ABD8
    ADC $0625                   ; ABD9
    STA $065C                   ; ABDC
    CMP $060A                   ; ABDF
    BCC B1DD_ABE7               ; ABE2
    JMP B1DD_AC11               ; ABE4
B1DD_ABE7:
    LDX $0610                   ; ABE7
    INX                         ; ABEA
    LDA B1DD_B2A5,X             ; ABEB
    CLC                         ; ABEE
    ADC $0623                   ; ABEF
    CMP #$F8                    ; ABF2
    BCS B1DD_ABF8               ; ABF4
    ADC #$07                    ; ABF6
B1DD_ABF8:
    STA $0662                   ; ABF8
    CMP $0608                   ; ABFB
    BCC B1DD_AC11               ; ABFE
    LDA B1DD_B2D5,X             ; AC00
    CLC                         ; AC03
    ADC $0625                   ; AC04
    ADC #$0C                    ; AC07
    STA $065E                   ; AC09
    CMP $060A                   ; AC0C
    BCS B1DD_AC14               ; AC0F
B1DD_AC11:
    JMP B1DD_AB78               ; AC11
B1DD_AC14:
    LDA $0660                   ; AC14
    CMP $0690                   ; AC17
    BCC B1DD_AC4D               ; AC1A
    LDA #$02                    ; AC1C
    STA $0638                   ; AC1E
    LDA $0694                   ; AC21
    STA $0636                   ; AC24
    LDA $065C                   ; AC27
    CMP $0692                   ; AC2A
    BCC B1DD_AC37               ; AC2D
    LDA #$02                    ; AC2F
    STA $0636                   ; AC31
    JMP B1DD_ACC6               ; AC34
B1DD_AC37:
    LDA $065E                   ; AC37
    CMP $0692                   ; AC3A
    BCS B1DD_AC42               ; AC3D
    JMP B1DD_AC45               ; AC3F
B1DD_AC42:
    JMP B1DD_ACC6               ; AC42
B1DD_AC45:
    LDA #$01                    ; AC45
    STA $0636                   ; AC47
    JMP B1DD_ACC6               ; AC4A
B1DD_AC4D:
    LDA $0694                   ; AC4D
    CMP #$02                    ; AC50
    BNE B1DD_AC58               ; AC52
    CLC                         ; AC54
    DEC $0690                   ; AC55
B1DD_AC58:
    LDA $0662                   ; AC58
    CMP $0690                   ; AC5B
    BCS B1DD_AC8B               ; AC5E
    LDA #$01                    ; AC60
    STA $0638                   ; AC62
    LDA $0694                   ; AC65
    STA $0636                   ; AC68
    LDA $065C                   ; AC6B
    CMP $0692                   ; AC6E
    BCC B1DD_AC7B               ; AC71
    LDA #$02                    ; AC73
    STA $0636                   ; AC75
    JMP B1DD_ACC6               ; AC78
B1DD_AC7B:
    LDA $065E                   ; AC7B
    CMP $0692                   ; AC7E
    BCS B1DD_ACC6               ; AC81
    LDA #$01                    ; AC83
    STA $0636                   ; AC85
    JMP B1DD_ACC6               ; AC88
B1DD_AC8B:
    LDA $065C                   ; AC8B
    CMP $0692                   ; AC8E
    BCC B1DD_AC9B               ; AC91
    LDA #$02                    ; AC93
    STA $0636                   ; AC95
    JMP B1DD_ACC6               ; AC98
B1DD_AC9B:
    LDA $065E                   ; AC9B
    CMP $0692                   ; AC9E
    BCS B1DD_ACAB               ; ACA1
    LDA #$01                    ; ACA3
    STA $0636                   ; ACA5
    JMP B1DD_ACC6               ; ACA8
B1DD_ACAB:
    LDA $0694                   ; ACAB
    STA $0636                   ; ACAE
    LDA $0608                   ; ACB1
    STA $0690                   ; ACB4
    LDA $060A                   ; ACB7
    STA $0692                   ; ACBA
    RTS                         ; ACBD
B1DD_ACBE:
    LDA #$00                    ; ACBE
    STA $0636                   ; ACC0
    STA $0638                   ; ACC3
B1DD_ACC6:
    LDA $0608                   ; ACC6
    STA $0690                   ; ACC9
    LDA $060A                   ; ACCC
    STA $0692                   ; ACCF
    LDA $0636                   ; ACD2
    STA $0694                   ; ACD5
    LDA $0638                   ; ACD8
    STA $0696                   ; ACDB
    RTS                         ; ACDE
UpdatePlayerMotion:
; moves the player by SpeedToPixelStep of the X/Y speeds, stops or bounces at the ground and blocks, PushPlayerDown 1 every 2 frames, slows the X speed
    LDA $0629                   ; ACDF
    CMP #$00                    ; ACE2
    BEQ B1DD_AD1A               ; ACE4
    LDA $0638                   ; ACE6
    CMP #$01                    ; ACE9
    BNE B1DD_AD04               ; ACEB
    LDA $0662                   ; ACED
    CLC                         ; ACF0
    ADC #$01                    ; ACF1
    STA $0608                   ; ACF3
    LDA #$00                    ; ACF6
    STA $0629                   ; ACF8
    LSR $0628                   ; ACFB
    LSR $062A                   ; ACFE
    JMP B1DD_AD45               ; AD01
B1DD_AD04:
    LDA $0628                   ; AD04
    JSR SpeedToPixelStep        ; AD07
    STA $060C                   ; AD0A
    LDA $0608                   ; AD0D
    SEC                         ; AD10
    SBC $060C                   ; AD11
    STA $0608                   ; AD14
    JMP B1DD_AD45               ; AD17
B1DD_AD1A:
    LDA $0638                   ; AD1A
    CMP #$02                    ; AD1D
    BNE B1DD_AD38               ; AD1F
    LDA $0660                   ; AD21
    SEC                         ; AD24
    SBC #$01                    ; AD25
    STA $0608                   ; AD27
    LDA #$01                    ; AD2A
    STA $0629                   ; AD2C
    LSR $0628                   ; AD2F
    LSR $062A                   ; AD32
    JMP B1DD_AD45               ; AD35
B1DD_AD38:
    LDA $0628                   ; AD38
    JSR SpeedToPixelStep        ; AD3B
    CLC                         ; AD3E
    ADC $0608                   ; AD3F
    STA $0608                   ; AD42
B1DD_AD45:
    LDA $062B                   ; AD45
    CMP #$00                    ; AD48
    BEQ B1DD_AD9B               ; AD4A
    LDA $062A                   ; AD4C
    JSR SpeedToPixelStep        ; AD4F
    STA $060C                   ; AD52
    LDA $060A                   ; AD55
    SEC                         ; AD58
    SBC $060C                   ; AD59
    STA $060C                   ; AD5C
    CMP #$0F                    ; AD5F
    BCC B1DD_AD66               ; AD61
    JMP B1DD_AD69               ; AD63
B1DD_AD66:
    JMP B1DD_AD79               ; AD66
B1DD_AD69:
    LDA $0636                   ; AD69
    CMP #$01                    ; AD6C
    BEQ B1DD_AD79               ; AD6E
    LDA $060C                   ; AD70
    STA $060A                   ; AD73
    JMP B1DD_ADE1               ; AD76
B1DD_AD79:
    LSR $062A                   ; AD79
    LSR $0628                   ; AD7C
    LDA #$00                    ; AD7F
    STA $062B                   ; AD81
    LDA $0629                   ; AD84
    CMP #$00                    ; AD87
    BEQ B1DD_AD93               ; AD89
    LDA #$00                    ; AD8B
    STA $0629                   ; AD8D
    JMP B1DD_ADE1               ; AD90
B1DD_AD93:
    LDA #$01                    ; AD93
    STA $0629                   ; AD95
    JMP B1DD_ADE1               ; AD98
B1DD_AD9B:
    LDA $060A                   ; AD9B
    CMP #$B0                    ; AD9E
    BCS B1DD_ADA9               ; ADA0
    LDA $0636                   ; ADA2
    CMP #$02                    ; ADA5
    BNE B1DD_ADD4               ; ADA7
B1DD_ADA9:
    LDA $062A                   ; ADA9
    CMP #$0A                    ; ADAC
    BCC B1DD_ADC9               ; ADAE
    LSR $062A                   ; ADB0
    LSR $062A                   ; ADB3
    LSR $0628                   ; ADB6
    LDA $0629                   ; ADB9
    EOR #$01                    ; ADBC
    STA $0629                   ; ADBE
    LDA #$01                    ; ADC1
    STA $062B                   ; ADC3
    JMP B1DD_ADE1               ; ADC6
B1DD_ADC9:
    LDA #$00                    ; ADC9
    STA $062A                   ; ADCB
    STA $0628                   ; ADCE
    JMP B1DD_ADE1               ; ADD1
B1DD_ADD4:
    LDA $062A                   ; ADD4
    JSR SpeedToPixelStep        ; ADD7
    CLC                         ; ADDA
    ADC $060A                   ; ADDB
    STA $060A                   ; ADDE
B1DD_ADE1:
    LDA $0636                   ; ADE1
    CMP #$02                    ; ADE4
    BEQ B1DD_AE10               ; ADE6
    LDA $0600                   ; ADE8
    AND #$01                    ; ADEB
    CMP #$00                    ; ADED
    BNE B1DD_ADF6               ; ADEF
    LDA #$01                    ; ADF1
    JSR PushPlayerDown          ; ADF3
B1DD_ADF6:
    LDA $0628                   ; ADF6
    CMP #$01                    ; ADF9
    BCC B1DD_AE10               ; ADFB
    LDA $0600                   ; ADFD
    AND #$04                    ; AE00
    LSR A                       ; AE02
    CMP #$00                    ; AE03
    BEQ B1DD_AE10               ; AE05
    LDA $0628                   ; AE07
    SEC                         ; AE0A
    SBC #$01                    ; AE0B
    STA $0628                   ; AE0D
B1DD_AE10:
    RTS                         ; AE10
CellToPixel:
; X = (X - 1) * 16, Y = Y * 16
    TXA                         ; AE11
    SEC                         ; AE12
    SBC #$01                    ; AE13
    ASL A                       ; AE15
    ASL A                       ; AE16
    ASL A                       ; AE17
    ASL A                       ; AE18
    TAX                         ; AE19
    TYA                         ; AE1A
    ASL A                       ; AE1B
    ASL A                       ; AE1C
    ASL A                       ; AE1D
    ASL A                       ; AE1E
    TAY                         ; AE1F
    RTS                         ; AE20
PixelToScreenOffset:
; X/Y = pixel position: X:A = (Y + $20) * 4 + X / 8 (shift-add multiply in $0686-$068B), passed to QueueScreenBlockBoth in $02/$03 by CheckShotHits; code in a data region
    .byte $8C
; data region $3BAE22-$3BAE60 (code): code reached by the JSR at $C7F5 (bank 1DE) (decoded code) at $AE21; not decoded by disasm.py; bank 1DD is the only bank of the module at $A000-$BFFF
    .byte $86,$06,$AD,$86,$06,$18,$69,$20,$8D,$86,$06,$A9,$04,$8D,$88,$06
    .byte $A9,$00,$8D,$8A,$06,$A0,$08,$4E,$86,$06,$90,$04,$18,$6D,$88,$06
    .byte $6A,$6E,$8A,$06,$88,$D0,$F0,$8D,$8B,$06,$8A,$4A,$4A,$4A,$18,$6D
    .byte $8A,$06,$8D,$8A,$06,$AD,$8B,$06,$69,$00,$AA,$AD,$8A,$06,$60
CountEntriesOfType:
; A = number of entries of the $0800 list whose type equals A
    STA $0640                   ; AE61
    LDA #$00                    ; AE64
    STA $061A                   ; AE66
    LDA #$FF                    ; AE69
    STA $0652                   ; AE6B
B1DD_AE6E:
    CLC                         ; AE6E
    INC $0652                   ; AE6F
    LDA $0652                   ; AE72
    CLC                         ; AE75
    ADC $0652                   ; AE76
    ADC $0652                   ; AE79
    TAX                         ; AE7C
    LDA EVTType,X               ; AE7D
    CMP #$FF                    ; AE80
    BEQ B1DD_AE90               ; AE82
    CMP $0640                   ; AE84
    BNE B1DD_AE6E               ; AE87
    CLC                         ; AE89
    INC $061A                   ; AE8A
    JMP B1DD_AE6E               ; AE8D
B1DD_AE90:
    LDA $061A                   ; AE90
    RTS                         ; AE93
ApplyShotRecoil:
; by the fire direction $061C (0 up, 1 down, 2 left, 3 right) pushes the player the other way: PushPlayerDown/Up $19, PushPlayerRight/Left $14
    LDA $061C                   ; AE94
    CMP #$01                    ; AE97
    BNE B1DD_AEA3               ; AE99
    LDA #$19                    ; AE9B
    JSR PushPlayerUp            ; AE9D
    JMP B1DD_AED0               ; AEA0
B1DD_AEA3:
    LDA $0636                   ; AEA3
    CMP #$01                    ; AEA6
    BNE B1DD_AEAD               ; AEA8
    JMP B1DD_AED0               ; AEAA
B1DD_AEAD:
    LDA $061C                   ; AEAD
    CMP #$00                    ; AEB0
    BNE B1DD_AEBC               ; AEB2
    LDA #$19                    ; AEB4
    JSR PushPlayerDown          ; AEB6
    JMP B1DD_AED0               ; AEB9
B1DD_AEBC:
    LDA $061C                   ; AEBC
    CMP #$02                    ; AEBF
    BNE B1DD_AECB               ; AEC1
    LDA #$14                    ; AEC3
    JSR PushPlayerRight         ; AEC5
    JMP B1DD_AED0               ; AEC8
B1DD_AECB:
    LDA #$14                    ; AECB
    JSR PushPlayerLeft          ; AECD
B1DD_AED0:
    RTS                         ; AED0
CountFrames:
; $0600/$0601 + 1; called at the start of the title and play frames
    LDA $0600                   ; AED1
    CLC                         ; AED4
    ADC #$01                    ; AED5
    STA $0600                   ; AED7
    LDA #$00                    ; AEDA
    ADC $0601                   ; AEDC
    STA $0601                   ; AEDF
    RTS                         ; AEE2
    .byte $38,$E9,$01,$0A,$A8,$B9,$05,$B3,$85,$B9,$B9,$06,$B3,$85,$BA,$60
PushPlayerRight:
; adds A to the X speed $0628 toward +X (direction $0629), turning it round if it was moving -X; max $78
    STA $060C                   ; AEF3
    LDA $0629                   ; AEF6
    CMP #$01                    ; AEF9
    BEQ B1DD_AF10               ; AEFB
    LDA $060C                   ; AEFD
    CLC                         ; AF00
    ADC $0628                   ; AF01
    CMP #$78                    ; AF04
    BCC B1DD_AF0A               ; AF06
    LDA #$78                    ; AF08
B1DD_AF0A:
    STA $0628                   ; AF0A
    JMP B1DD_AF34               ; AF0D
B1DD_AF10:
    LDA $060C                   ; AF10
    CMP $0628                   ; AF13
    BCC B1DD_AF2A               ; AF16
    LDA #$00                    ; AF18
    STA $0629                   ; AF1A
    LDA $060C                   ; AF1D
    SEC                         ; AF20
    SBC $0628                   ; AF21
    STA $0628                   ; AF24
    JMP B1DD_AF34               ; AF27
B1DD_AF2A:
    LDA $0628                   ; AF2A
    SEC                         ; AF2D
    SBC $060C                   ; AF2E
    STA $0628                   ; AF31
B1DD_AF34:
    RTS                         ; AF34
PushPlayerLeft:
; adds A to the X speed $0628 toward -X (direction $0629 = 1), turning it round if needed; max $78
    STA $060C                   ; AF35
    LDA $0629                   ; AF38
    CMP #$01                    ; AF3B
    BEQ B1DD_AF66               ; AF3D
    LDA $060C                   ; AF3F
    CMP $0628                   ; AF42
    BCC B1DD_AF59               ; AF45
    LDA #$01                    ; AF47
    STA $0629                   ; AF49
    LDA $060C                   ; AF4C
    SEC                         ; AF4F
    SBC $0628                   ; AF50
    STA $0628                   ; AF53
    JMP B1DD_AF76               ; AF56
B1DD_AF59:
    LDA $0628                   ; AF59
    SEC                         ; AF5C
    SBC $060C                   ; AF5D
    STA $0628                   ; AF60
    JMP B1DD_AF76               ; AF63
B1DD_AF66:
    LDA $060C                   ; AF66
    CLC                         ; AF69
    ADC $0628                   ; AF6A
    CMP #$78                    ; AF6D
    BCC B1DD_AF73               ; AF6F
    LDA #$78                    ; AF71
B1DD_AF73:
    STA $0628                   ; AF73
B1DD_AF76:
    RTS                         ; AF76
PushPlayerDown:
; adds A to the Y speed $062A downward ($062B = 0), turning it round if it was moving up; max $78
    STA $060C                   ; AF77
    LDA $062B                   ; AF7A
    CMP #$01                    ; AF7D
    BEQ B1DD_AF94               ; AF7F
    LDA $060C                   ; AF81
    CLC                         ; AF84
    ADC $062A                   ; AF85
    CMP #$78                    ; AF88
    BCC B1DD_AF8E               ; AF8A
    LDA #$78                    ; AF8C
B1DD_AF8E:
    STA $062A                   ; AF8E
    JMP B1DD_AFB8               ; AF91
B1DD_AF94:
    LDA $060C                   ; AF94
    CMP $062A                   ; AF97
    BCC B1DD_AFAE               ; AF9A
    LDA #$00                    ; AF9C
    STA $062B                   ; AF9E
    LDA $060C                   ; AFA1
    SEC                         ; AFA4
    SBC $062A                   ; AFA5
    STA $062A                   ; AFA8
    JMP B1DD_AFB8               ; AFAB
B1DD_AFAE:
    LDA $062A                   ; AFAE
    SEC                         ; AFB1
    SBC $060C                   ; AFB2
    STA $062A                   ; AFB5
B1DD_AFB8:
    RTS                         ; AFB8
PushPlayerUp:
; adds A to the Y speed $062A upward ($062B = 1), turning it round if needed
    STA $060C                   ; AFB9
    LDA $062B                   ; AFBC
    CMP #$01                    ; AFBF
    BEQ B1DD_AFEA               ; AFC1
    LDA $060C                   ; AFC3
    CMP $062A                   ; AFC6
    BCC B1DD_AFDD               ; AFC9
    LDA #$01                    ; AFCB
    STA $062B                   ; AFCD
    LDA $060C                   ; AFD0
    SEC                         ; AFD3
    SBC $062A                   ; AFD4
    STA $062A                   ; AFD7
    JMP B1DD_AFF8               ; AFDA
B1DD_AFDD:
    LDA $062A                   ; AFDD
    SEC                         ; AFE0
    SBC $060C                   ; AFE1
    STA $062A                   ; AFE4
    JMP B1DD_AFF8               ; AFE7
B1DD_AFEA:
    LDA $060C                   ; AFEA
    CLC                         ; AFED
    ADC $062A                   ; AFEE
    CMP #$78                    ; AFF1
    BCC B1DD_AFF5               ; AFF3
B1DD_AFF5:
    STA $062A                   ; AFF5
B1DD_AFF8:
    RTS                         ; AFF8
SpeedToPixelStep:
; A = speed (0-$78): A = pixels to move this frame, speed / 30 with the remainder spread over frames by $0600
    STA $0610                   ; AFF9
    CMP #$00                    ; AFFC
    BNE B1DD_B003               ; AFFE
    JMP B1DD_B14E               ; B000
B1DD_B003:
    LDA #$78                    ; B003
    LSR A                       ; B005
    LSR A                       ; B006
    STA $0612                   ; B007
    LDA #$00                    ; B00A
    STA $061A                   ; B00C
    LDY #$10                    ; B00F
    CLC                         ; B011
    ROL $0610                   ; B012
    ROL $0611                   ; B015
B1DD_B018:
    ROL $061A                   ; B018
    BCS B1DD_B025               ; B01B
    LDA $061A                   ; B01D
    CMP $0612                   ; B020
    BCC B1DD_B02F               ; B023
B1DD_B025:
    LDA $061A                   ; B025
    SBC $0612                   ; B028
    STA $061A                   ; B02B
    SEC                         ; B02E
B1DD_B02F:
    ROL $0610                   ; B02F
    ROL $0611                   ; B032
    DEY                         ; B035
    BNE B1DD_B018               ; B036
    LDA $061A                   ; B038
    CMP #$0F                    ; B03B
    BCC B1DD_B042               ; B03D
    JMP B1DD_B045               ; B03F
B1DD_B042:
    JMP B1DD_B0CE               ; B042
B1DD_B045:
    LDA #$1E                    ; B045
    CLC                         ; B047
    SBC $061A                   ; B048
    STA $0612                   ; B04B
    LDA $061A                   ; B04E
    STA $060C                   ; B051
    LDA #$00                    ; B054
    STA $0616                   ; B056
    LDY #$10                    ; B059
    CLC                         ; B05B
    ROL $060C                   ; B05C
    ROL $060D                   ; B05F
B1DD_B062:
    ROL $0616                   ; B062
    BCS B1DD_B06F               ; B065
    LDA $0616                   ; B067
    CMP $0612                   ; B06A
    BCC B1DD_B079               ; B06D
B1DD_B06F:
    LDA $0616                   ; B06F
    SBC $0612                   ; B072
    STA $0616                   ; B075
    SEC                         ; B078
B1DD_B079:
    ROL $060C                   ; B079
    ROL $060D                   ; B07C
    DEY                         ; B07F
    BNE B1DD_B062               ; B080
    CLC                         ; B082
    INC $060C                   ; B083
    LDA $0600                   ; B086
    STA $0616                   ; B089
    LDA #$00                    ; B08C
    STA $061A                   ; B08E
    LDY #$10                    ; B091
    CLC                         ; B093
    ROL $0616                   ; B094
    ROL $0617                   ; B097
B1DD_B09A:
    ROL $061A                   ; B09A
    BCS B1DD_B0A7               ; B09D
    LDA $061A                   ; B09F
    CMP $060C                   ; B0A2
    BCC B1DD_B0B1               ; B0A5
B1DD_B0A7:
    LDA $061A                   ; B0A7
    SBC $060C                   ; B0AA
    STA $061A                   ; B0AD
    SEC                         ; B0B0
B1DD_B0B1:
    ROL $0616                   ; B0B1
    ROL $0617                   ; B0B4
    DEY                         ; B0B7
    BNE B1DD_B09A               ; B0B8
    LDA $061A                   ; B0BA
    CMP #$00                    ; B0BD
    BEQ B1DD_B0C4               ; B0BF
    JMP B1DD_B0C7               ; B0C1
B1DD_B0C4:
    JMP B1DD_B14E               ; B0C4
B1DD_B0C7:
    CLC                         ; B0C7
    INC $0610                   ; B0C8
    JMP B1DD_B14E               ; B0CB
B1DD_B0CE:
    LDA #$1E                    ; B0CE
    CLC                         ; B0D0
    SBC $061A                   ; B0D1
    STA $0612                   ; B0D4
    LDA $061A                   ; B0D7
    STA $060C                   ; B0DA
    LDA #$00                    ; B0DD
    STA $0616                   ; B0DF
    LDY #$10                    ; B0E2
    CLC                         ; B0E4
    ROL $0612                   ; B0E5
    ROL $0613                   ; B0E8
B1DD_B0EB:
    ROL $0616                   ; B0EB
    BCS B1DD_B0F8               ; B0EE
    LDA $0616                   ; B0F0
    CMP $060C                   ; B0F3
    BCC B1DD_B102               ; B0F6
B1DD_B0F8:
    LDA $0616                   ; B0F8
    SBC $060C                   ; B0FB
    STA $0616                   ; B0FE
    SEC                         ; B101
B1DD_B102:
    ROL $0612                   ; B102
    ROL $0613                   ; B105
    DEY                         ; B108
    BNE B1DD_B0EB               ; B109
    CLC                         ; B10B
    INC $060C                   ; B10C
    LDA $0600                   ; B10F
    STA $0616                   ; B112
    LDA #$00                    ; B115
    STA $061A                   ; B117
    LDY #$10                    ; B11A
    CLC                         ; B11C
    ROL $0616                   ; B11D
    ROL $0617                   ; B120
B1DD_B123:
    ROL $061A                   ; B123
    BCS B1DD_B130               ; B126
    LDA $061A                   ; B128
    CMP $060C                   ; B12B
    BCC B1DD_B13A               ; B12E
B1DD_B130:
    LDA $061A                   ; B130
    SBC $060C                   ; B133
    STA $061A                   ; B136
    SEC                         ; B139
B1DD_B13A:
    ROL $0616                   ; B13A
    ROL $0617                   ; B13D
    DEY                         ; B140
    BNE B1DD_B123               ; B141
    LDA $061A                   ; B143
    CMP #$00                    ; B146
    BNE B1DD_B14E               ; B148
    CLC                         ; B14A
    INC $0610                   ; B14B
B1DD_B14E:
    LDA $0610                   ; B14E
    RTS                         ; B151
AddScore:
; adds A to the 24-bit score $0620-$0622, then DrawScore
    STA $060C                   ; B152
    CLC                         ; B155
    LDA $0620                   ; B156
    ADC $060C                   ; B159
    STA $0620                   ; B15C
    LDA #$00                    ; B15F
    ADC $0621                   ; B161
    STA $0621                   ; B164
    LDA #$00                    ; B167
    ADC $0622                   ; B169
    STA $0622                   ; B16C
    JSR DrawScore               ; B16F
    RTS                         ; B172
UpdateRemovalEffects:
; list $0D9F (timer $0DA3, X $0DA7, Y $0DAB, added where an entry is removed): sprite from $B28B by timer; every 16 frames counts the timer down and drops finished ones
    LDA $0D9F                   ; B173
    CMP #$00                    ; B176
    BNE B1DD_B17D               ; B178
    JMP B1DD_B256               ; B17A
B1DD_B17D:
    LDA #$FF                    ; B17D
    STA $0648                   ; B17F
    LDA $0600                   ; B182
    AND #$0F                    ; B185
    CMP #$00                    ; B187
    BEQ B1DD_B1CE               ; B189
B1DD_B18B:
    CLC                         ; B18B
    INC $0648                   ; B18C
    LDX $0648                   ; B18F
    LDA $0DA3,X                 ; B192
    STA $060C                   ; B195
    LDA #$04                    ; B198
    SEC                         ; B19A
    SBC $060C                   ; B19B
    TAX                         ; B19E
    LDA B1DD_B28B,X             ; B19F
    STA $060C                   ; B1A2
    LDX $0648                   ; B1A5
    LDA $0DA7,X                 ; B1A8
    STA $060E                   ; B1AB
    LDA $0DAB,X                 ; B1AE
    STA $0632                   ; B1B1
    LDA $060C                   ; B1B4
    LDX $060E                   ; B1B7
    LDY $0632                   ; B1BA
    JSR DrawSpriteAt            ; B1BD
    LDA $0648                   ; B1C0
    CLC                         ; B1C3
    ADC #$01                    ; B1C4
    CMP $0D9F                   ; B1C6
    BCC B1DD_B18B               ; B1C9
    JMP B1DD_B256               ; B1CB
B1DD_B1CE:
    CLC                         ; B1CE
    INC $0648                   ; B1CF
    LDX $0648                   ; B1D2
    LDA $0DA3,X                 ; B1D5
    CMP #$00                    ; B1D8
    BEQ B1DD_B21E               ; B1DA
    SEC                         ; B1DC
    SBC #$01                    ; B1DD
    LDX $0648                   ; B1DF
    STA $0DA3,X                 ; B1E2
    STA $0616                   ; B1E5
    LDA #$04                    ; B1E8
    SEC                         ; B1EA
    SBC $0616                   ; B1EB
    TAX                         ; B1EE
    LDA B1DD_B28B,X             ; B1EF
    STA $0616                   ; B1F2
    LDX $0648                   ; B1F5
    LDA $0DA7,X                 ; B1F8
    STA $060E                   ; B1FB
    LDA $0DAB,X                 ; B1FE
    STA $0632                   ; B201
    LDA $0616                   ; B204
    LDX $060E                   ; B207
    LDY $0632                   ; B20A
    JSR DrawSpriteAt            ; B20D
B1DD_B210:
    LDA $0648                   ; B210
    CLC                         ; B213
    ADC #$01                    ; B214
    CMP $0D9F                   ; B216
    BCC B1DD_B1CE               ; B219
    JMP B1DD_B256               ; B21B
B1DD_B21E:
    CLC                         ; B21E
    DEC $0D9F                   ; B21F
    LDA $0648                   ; B222
    STA $0602                   ; B225
B1DD_B228:
    LDA $0602                   ; B228
    STA $060C                   ; B22B
    CLC                         ; B22E
    INC $0602                   ; B22F
    LDX $0602                   ; B232
    LDA $0DA3,X                 ; B235
    DEX                         ; B238
    STA $0DA3,X                 ; B239
    INX                         ; B23C
    LDA $0DA7,X                 ; B23D
    DEX                         ; B240
    STA $0DA7,X                 ; B241
    INX                         ; B244
    LDA $0DAB,X                 ; B245
    DEX                         ; B248
    STA $0DAB,X                 ; B249
    LDA $0602                   ; B24C
    CMP #$04                    ; B24F
    BEQ B1DD_B210               ; B251
    JMP B1DD_B228               ; B253
B1DD_B256:
    RTS                         ; B256
B1DD_B257:
    .byte $02,$03,$06,$07,$00,$01,$04,$05,$32,$33,$36,$37,$30,$31,$34,$35
B1DD_B267:
    .byte $08,$13,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
B1DD_B273:
    .byte $14,$15,$16,$17
B1DD_B277:
    .byte $18,$19,$1A,$1B,$3C,$3D,$3E,$3F
B1DD_B27F:
    .byte $1C,$39,$3A,$3B
B1DD_B283:
    .byte $38
B1DD_B284:
    .byte $1D,$1E,$1F,$20,$21,$22,$23
B1DD_B28B:
    .byte $24,$25,$26,$27,$28
B1DD_B290:
    .byte $29,$2A,$2B
B1DD_B293:
    .byte $2C,$2D,$2E,$2F,$40,$41,$42,$43
B1DD_B29B:
    .byte $27,$28,$2D,$2E,$2F,$37,$38,$39,$3A,$3B
B1DD_B2A5:
    .byte $04,$0D,$00,$0F,$00,$0F,$00,$0F,$00,$08,$01,$08,$03,$08,$00,$0F
    .byte $00,$0F,$00,$0F,$07,$0F,$00,$0F,$00,$0F,$00,$00,$06,$07,$06,$07
    .byte $0A,$0D,$07,$07,$08,$08,$08,$08,$08,$08,$07,$08,$03,$04,$02,$02
B1DD_B2D5:
    .byte $00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$00,$0F,$07,$0F
    .byte $07,$0E,$07,$0C,$00,$0F,$08,$0F,$08,$0F,$00,$00,$06,$1D,$06,$0B
    .byte $0A,$0A,$07,$08,$08,$08,$07,$05,$07,$05,$03,$06,$02,$03,$02,$02
B1DD_B305:
    .addr B1DD_B319             ; B305
    .addr B1DD_B3C9             ; B307
    .addr B1DD_B479             ; B309
    .addr B1DD_B529             ; B30B
    .addr B1DD_B5D9             ; B30D
    .addr B1DD_B689             ; B30F
    .addr B1DD_B739             ; B311
    .addr B1DD_B7E9             ; B313
    .addr B1DD_B899             ; B315
    .addr B1DD_B949             ; B317
B1DD_B319:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1DD_B3C9:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $13,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$13,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$12,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1DD_B479:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$13,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$12,$00,$00,$00,$00
B1DD_B529:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$18,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
B1DD_B5D9:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $11,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$18,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$10,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
B1DD_B689:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$0E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $14,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$13
    .byte $00,$00,$00,$00,$01,$00,$00,$18,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$12,$01,$00,$00,$00,$00,$00,$12,$01,$00,$00,$00,$00
B1DD_B739:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1DD_B7E9:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$13,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $13,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$12,$00,$00,$00,$00,$00,$00,$12,$00,$00,$00,$00,$00
B1DD_B899:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$11,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$15,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$18,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B1DD_B949:
    .incbin "baserom.bin", $3BB949, $06B7   ; 10% read by CPU
