; Sky Mission -- bank $1DD, file $3BA000-$3BBFFF, CPU $A000-$BFFF
; code 4678 bytes, CPU data 1921, graphics 0, untouched 1681
.segment "BANK_1DD"

; data region $3BA000-$3BA000 (unused): bank 1DD $A000: bank number byte $05 (the bank's index in the module, as in the module's other banks); never read in the recordings and no instruction has it as operand
    .byte $05
CheckEnergyOut:
; when the E counter $0680/$0681 is 0: $0682 counts down from $A0 (pending drain $067A cleared, $0678 = $FF); at 0 jumps to ShowGameOver
    LDA Energy                  ; A001
    CMP #$00                    ; A004
    BNE B1DD_A02E               ; A006
    LDA Energy+1                ; A008
    CMP #$00                    ; A00B
    BNE B1DD_A02E               ; A00D
    LDA GameOverDelay           ; A00F
    CMP #$A0                    ; A012
    BNE B1DD_A020               ; A014
    LDA #$00                    ; A016
    STA PendingDrain            ; A018
    LDA #$FF                    ; A01B
    STA HurtTimer               ; A01D
B1DD_A020:
    LDA GameOverDelay           ; A020
    CMP #$00                    ; A023
    BNE B1DD_A02A               ; A025
    JMP ShowGameOver            ; A027
B1DD_A02A:
    CLC                         ; A02A
    DEC GameOverDelay           ; A02B
B1DD_A02E:
    RTS                         ; A02E
InitPlayVariables:
; clears $0698, player speeds, effect counts $0D80/$0D9F and other play bytes, FillMemory $6500-$69FF, $061C = 2, $067E = $64, $0682 = $A0
    LDA #$00                    ; A02F
    STA GameState               ; A031
    STA PlayerSpeedY            ; A034
    STA PlayerDirY              ; A037
    STA LayoutFrameToggle       ; A03A
    STA PlayerSpeedX            ; A03D
    STA PlayerDirX              ; A040
    STA HitEffectCount          ; A043
    STA RemovalCount            ; A046
    STA PlayerDirX              ; A049
    STA LayoutReadIndex         ; A04C
    STA PlayUnused              ; A04F
    STA HurtTimer               ; A052
    STA LayoutEntryCount        ; A055
    STA CellOffset              ; A058
    STA CellOffset+1            ; A05B
    STA ContactY                ; A05E
    STA FireFrames              ; A061
    STA NewEntryType            ; A064
    STA ContactX                ; A067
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
    STA FireDirection           ; A083
    LDA #$64                    ; A086
    STA ClearDelay              ; A088
    LDA #$A0                    ; A08B
    STA GameOverDelay           ; A08D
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
    LDA ClearDelay              ; A0A3
    CMP #$00                    ; A0A6
    BNE B1DD_A0B4               ; A0A8
    LDA GameOverDelay           ; A0AA
    CMP #$A0                    ; A0AD
    BNE B1DD_A0B8               ; A0AF
    JMP AdvanceToNextStage      ; A0B1
B1DD_A0B4:
    CLC                         ; A0B4
    DEC ClearDelay              ; A0B5
B1DD_A0B8:
    RTS                         ; A0B8
DrainEnergy:
; while the pending drain $067A is not 0: $067A - 1 and E counter $0680/$0681 - 1, then DrawEnergyCounter (E at 0 with $0681 = 0 jumps to ShowGameOver)
    LDA PendingDrain            ; A0B9
    CMP #$00                    ; A0BC
    BNE B1DD_A0C1               ; A0BE
    RTS                         ; A0C0
B1DD_A0C1:
    LDA Energy                  ; A0C1
    CMP #$00                    ; A0C4
    BNE B1DD_A0D2               ; A0C6
    LDA Energy+1                ; A0C8
    CMP #$00                    ; A0CB
    BNE B1DD_A0D2               ; A0CD
    JMP ShowGameOver            ; A0CF
B1DD_A0D2:
    LDA PendingDrain            ; A0D2
    SEC                         ; A0D5
    SBC #$01                    ; A0D6
    STA PendingDrain            ; A0D8
    LDA Energy                  ; A0DB
    SEC                         ; A0DE
    SBC #$01                    ; A0DF
    STA Energy                  ; A0E1
    LDA Energy+1                ; A0E4
    ADC #$00                    ; A0E7
    CMP Energy+1                ; A0E9
    BNE B1DD_A0F2               ; A0EC
    CLC                         ; A0EE
    DEC Energy+1                ; A0EF
B1DD_A0F2:
    JSR DrawEnergyCounter       ; A0F2
    RTS                         ; A0F5
AddEnergy:
; A added to the E counter $0680/$0681 while $0682 = $A0, capped at 9999 ($270F), then DrawEnergyCounter
    STA WorkWord                ; A0F6
    LDA GameOverDelay           ; A0F9
    CMP #$A0                    ; A0FC
    BNE B1DD_A140               ; A0FE
    LDA WorkWord                ; A100
    CLC                         ; A103
    ADC Energy                  ; A104
    STA WorkWord                ; A107
    LDA Energy+1                ; A10A
    ADC #$00                    ; A10D
    STA WorkWord+1              ; A10F
    LDA WorkWord+1              ; A112
    CMP #$28                    ; A115
    BCS B1DD_A127               ; A117
    CMP #$27                    ; A119
    BNE B1DD_A131               ; A11B
    LDA WorkWord                ; A11D
    CMP #$10                    ; A120
    BCS B1DD_A127               ; A122
    JMP B1DD_A131               ; A124
B1DD_A127:
    LDA #$27                    ; A127
    STA WorkWord+1              ; A129
    LDA #$0F                    ; A12C
    STA WorkWord                ; A12E
B1DD_A131:
    LDA WorkWord+1              ; A131
    STA Energy+1                ; A134
    LDA WorkWord                ; A137
    STA Energy                  ; A13A
    JSR DrawEnergyCounter       ; A13D
B1DD_A140:
    RTS                         ; A140
RemoveType16Entry:
; A = index: shifts the type-$16 tables $0D52/$0D58 down over it ($0D7C = index), then RemoveNthEntryOfType $16; called by CheckPlayerContacts and CheckShotHits
    STA CellOffset              ; A141
    STA TypeIndex+8             ; A144
B1DD_A147:
    CLC                         ; A147
    INC CellOffset              ; A148
    LDX CellOffset              ; A14B
    LDA Type16Dir,X             ; A14E
    DEX                         ; A151
    STA Type16Dir,X             ; A152
    INX                         ; A155
    LDA Type16Speed,X           ; A156
    DEX                         ; A159
    STA Type16Speed,X           ; A15A
    LDA CellOffset              ; A15D
    CMP #$06                    ; A160
    BCC B1DD_A147               ; A162
    LDA #$16                    ; A164
    JSR RemoveNthEntryOfType    ; A166
    RTS                         ; A169
RemoveType15Entry:
; A = index: shifts the type-$15 tables $0D46/$0D4C down over it ($0D7B = index), then RemoveNthEntryOfType $15; code in a data region, called by CheckPlayerContacts and CheckShotHits
; data region $3BA16A-$3BA16A (code): bank 1DD $A16A: first byte (STA opcode) of the routine at $A16A, called by JSR $A16A at 1DE:$C629, 1DE:$CB64 (decoded code; none of these calls ran in the recordings); the read flag in the log is only the discarded read after the RTS at $A169; the bytes after it are noted at $A16B
    STA CellOffset              ; A16A
    STA TypeIndex+7             ; A16D
B1DD_A170:
    CLC                         ; A170
    INC CellOffset              ; A171
    LDX CellOffset              ; A174
    LDA Type15Falling,X         ; A177
    DEX                         ; A17A
    STA Type15Falling,X         ; A17B
    INX                         ; A17E
    LDA Type15Speed,X           ; A17F
    DEX                         ; A182
    STA Type15Speed,X           ; A183
    LDA CellOffset              ; A186
    CMP #$06                    ; A189
    BCC B1DD_A170               ; A18B
    LDA #$15                    ; A18D
    JSR RemoveNthEntryOfType    ; A18F
    RTS                         ; A192
RemoveType0FEntry:
; A = index: shifts the type-$0F tables $0D0C/$0D12 down over it, then RemoveNthEntryOfType $0F
    STA CellOffset              ; A193
    STA TypeIndex+1             ; A196
B1DD_A199:
    CLC                         ; A199
    INC CellOffset              ; A19A
    LDX CellOffset              ; A19D
    LDA Type0FBaseY,X           ; A1A0
    DEX                         ; A1A3
    STA Type0FBaseY,X           ; A1A4
    INX                         ; A1A7
    LDA Type0FPhase,X           ; A1A8
    DEX                         ; A1AB
    STA Type0FPhase,X           ; A1AC
    LDA CellOffset              ; A1AF
    CMP #$06                    ; A1B2
    BCC B1DD_A199               ; A1B4
    LDA #$0F                    ; A1B6
    JSR RemoveNthEntryOfType    ; A1B8
    RTS                         ; A1BB
FindEntryOfTypeAt:
; A = type, X/Y = position: A = how many entries of that type come before the one at X/Y in the $0800 list
    STA FindType                ; A1BC
    STX OtherX                  ; A1BF
    STY OtherY                  ; A1C2
    LDA #$00                    ; A1C5
    STA CountBefore             ; A1C7
    LDA #$FF                    ; A1CA
    STA FindIndex               ; A1CC
B1DD_A1CF:
    CLC                         ; A1CF
    INC FindIndex               ; A1D0
    LDA FindIndex               ; A1D3
    CLC                         ; A1D6
    ADC FindIndex               ; A1D7
    ADC FindIndex               ; A1DA
    TAX                         ; A1DD
    LDA EVTType,X               ; A1DE
    STA MiscTemp                ; A1E1
    CMP #$FF                    ; A1E4
    BEQ B1DD_A209               ; A1E6
    CMP FindType                ; A1E8
    BNE B1DD_A1CF               ; A1EB
    INX                         ; A1ED
    LDA EVTType,X               ; A1EE
    CMP OtherX                  ; A1F1
    BNE B1DD_A202               ; A1F4
    INX                         ; A1F6
    LDA EVTType,X               ; A1F7
    CMP OtherY                  ; A1FA
    BNE B1DD_A202               ; A1FD
    JMP B1DD_A209               ; A1FF
B1DD_A202:
    CLC                         ; A202
    INC CountBefore             ; A203
    JMP B1DD_A1CF               ; A206
B1DD_A209:
    LDA CountBefore             ; A209
    RTS                         ; A20C
RemoveShotEntry:
; A = index: shifts the type-$17 tables $0D5E (direction)/$0D61 (distance) down over it, then RemoveNthEntryOfType $17
    STA CellOffset              ; A20D
    STA TypeIndex+9             ; A210
B1DD_A213:
    CLC                         ; A213
    INC CellOffset              ; A214
    LDX CellOffset              ; A217
    LDA ShotDir,X               ; A21A
    DEX                         ; A21D
    STA ShotDir,X               ; A21E
    INX                         ; A221
    LDA ShotDistance,X          ; A222
    DEX                         ; A225
    STA ShotDistance,X          ; A226
    LDA CellOffset              ; A229
    CMP #$03                    ; A22C
    BCC B1DD_A213               ; A22E
    LDA #$17                    ; A230
    JSR RemoveNthEntryOfType    ; A232
    RTS                         ; A235
RemoveType0EEntry:
; A = index: shifts the type-$0E tables $0D00 (base Y)/$0D06 (bob phase) down over it, then RemoveNthEntryOfType $0E
    STA CellOffset              ; A236
    STA TypeIndex               ; A239
B1DD_A23C:
    CLC                         ; A23C
    INC CellOffset              ; A23D
    LDX CellOffset              ; A240
    LDA Type0EBaseY,X           ; A243
    DEX                         ; A246
    STA Type0EBaseY,X           ; A247
    INX                         ; A24A
    LDA Type0EPhase,X           ; A24B
    DEX                         ; A24E
    STA Type0EPhase,X           ; A24F
    LDA CellOffset              ; A252
    CMP #$06                    ; A255
    BCC B1DD_A23C               ; A257
    LDA #$0E                    ; A259
    JSR RemoveNthEntryOfType    ; A25B
    RTS                         ; A25E
SetPlayerEntryPosition:
; SetNthEntryPosition for type 0 at the player position $0608/$060A
    LDA #$00                    ; A25F
    LDX PlayerX                 ; A261
    LDY PlayerY                 ; A264
    JSR SetNthEntryPosition     ; A267
    RTS                         ; A26A
LoadStageLayout:
; stage $0606 4-6/7-9/10+: CopyBackdropBand 4/5/6; then reads the 16 x 11 cell grid for the stage (pointer table $B305) into the $0800 list (cell $18 = player start into $0608/$060A, blocks drawn into the nametable)
    LDA CurrentStage            ; A26B
    CMP #$04                    ; A26E
    BCS B1DD_A277               ; A270
    LDA #$00                    ; A272
    JMP B1DD_A2A0               ; A274
B1DD_A277:
    LDA CurrentStage            ; A277
    CMP #$07                    ; A27A
    BCS B1DD_A288               ; A27C
    LDA #$04                    ; A27E
    JSR CopyBackdropBand        ; A280
    LDA #$01                    ; A283
    JMP B1DD_A2A0               ; A285
B1DD_A288:
    LDA CurrentStage            ; A288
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
    LDA CurrentStage            ; A2A0
    SEC                         ; A2A3
    SBC #$01                    ; A2A4
    ASL A                       ; A2A6
    TAY                         ; A2A7
    LDA B1DD_B305,Y             ; A2A8
    STA LayoutPtr               ; A2AB
    LDA B1DD_B305+1,Y           ; A2AD
    STA LayoutPtr+1             ; A2B0
    LDA #$00                    ; A2B2
    STA LoopIndex               ; A2B4
    STA CurType                 ; A2B7
    STA LayoutUnused            ; A2BA
    STA DivisorHi               ; A2BD
    LDA #$FE                    ; A2C0
    STA CellOffset              ; A2C2
B1DD_A2C5:
    CLC                         ; A2C5
    INC LoopIndex               ; A2C6
    LDY LayoutReadIndex         ; A2C9
    LDA (LayoutPtr),Y           ; A2CC
    STA WorkWord                ; A2CE
    INC LayoutReadIndex         ; A2D1
    LDA WorkWord                ; A2D4
    CMP #$00                    ; A2D7
    BEQ B1DD_A2DE               ; A2D9
    JMP B1DD_A2E1               ; A2DB
B1DD_A2DE:
    JMP B1DD_A450               ; A2DE
B1DD_A2E1:
    LDA WorkWord                ; A2E1
    CMP #$18                    ; A2E4
    BNE B1DD_A2ED               ; A2E6
    LDA #$00                    ; A2E8
    STA WorkWord                ; A2EA
B1DD_A2ED:
    LDA LayoutEntryCount        ; A2ED
    CLC                         ; A2F0
    ADC LayoutEntryCount        ; A2F1
    ADC LayoutEntryCount        ; A2F4
    TAY                         ; A2F7
    LDA WorkWord                ; A2F8
    STA EVTType,Y               ; A2FB
    LDX LoopIndex               ; A2FE
    LDY CurType                 ; A301
    JSR CellToPixel             ; A304
    STA EntryY                  ; A307
    LDA WorkWord                ; A30A
    CMP #$15                    ; A30D
    BNE B1DD_A31A               ; A30F
    LDA EntryY                  ; A311
    CLC                         ; A314
    ADC #$09                    ; A315
    STA EntryY                  ; A317
B1DD_A31A:
    LDA LayoutEntryCount        ; A31A
    CLC                         ; A31D
    ADC LayoutEntryCount        ; A31E
    ADC LayoutEntryCount        ; A321
    TAY                         ; A324
    TXA                         ; A325
    INY                         ; A326
    STA EVTType,Y               ; A327
    LDA WorkWord                ; A32A
    CMP #$00                    ; A32D
    BNE B1DD_A337               ; A32F
    LDA EVTType,Y               ; A331
    STA PlayerX                 ; A334
B1DD_A337:
    INY                         ; A337
    LDA EntryY                  ; A338
    STA EVTType,Y               ; A33B
    LDA WorkWord                ; A33E
    CMP #$00                    ; A341
    BNE B1DD_A34B               ; A343
    LDA EntryY                  ; A345
    STA PlayerY                 ; A348
B1DD_A34B:
    LDA WorkWord                ; A34B
    CMP #$0E                    ; A34E
    BNE B1DD_A36B               ; A350
    LDX TypeIndex               ; A352
    LDA EntryY                  ; A355
    STA Type0EBaseY,X           ; A358
    LDA TypeIndex               ; A35B
    ASL A                       ; A35E
    ASL A                       ; A35F
    ASL A                       ; A360
    ASL A                       ; A361
    ASL A                       ; A362
    ASL A                       ; A363
    STA Type0EPhase,X           ; A364
    CLC                         ; A367
    INC TypeIndex               ; A368
B1DD_A36B:
    LDA WorkWord                ; A36B
    CMP #$0F                    ; A36E
    BNE B1DD_A38B               ; A370
    LDX TypeIndex+1             ; A372
    LDA EntryY                  ; A375
    STA Type0FBaseY,X           ; A378
    LDA TypeIndex               ; A37B
    ASL A                       ; A37E
    ASL A                       ; A37F
    ASL A                       ; A380
    ASL A                       ; A381
    ASL A                       ; A382
    ASL A                       ; A383
    STA Type0FPhase,X           ; A384
    CLC                         ; A387
    INC TypeIndex+1             ; A388
B1DD_A38B:
    LDA WorkWord                ; A38B
    CMP #$11                    ; A38E
    BNE B1DD_A3A5               ; A390
    LDA TypeIndex+3             ; A392
    CLC                         ; A395
    ADC FrameCount              ; A396
    AND #$01                    ; A399
    LDX TypeIndex+3             ; A39B
    STA Type11Dir,X             ; A39E
    CLC                         ; A3A1
    INC TypeIndex+3             ; A3A2
B1DD_A3A5:
    LDA WorkWord                ; A3A5
    CMP #$13                    ; A3A8
    BNE B1DD_A3C0               ; A3AA
    LDA TypeIndex+5             ; A3AC
    CLC                         ; A3AF
    ADC FrameCount              ; A3B0
    AND #$02                    ; A3B3
    LSR A                       ; A3B5
    LDX TypeIndex+5             ; A3B6
    STA Type13Dir,X             ; A3B9
    CLC                         ; A3BC
    INC TypeIndex+5             ; A3BD
B1DD_A3C0:
    LDA WorkWord                ; A3C0
    CMP #$14                    ; A3C3
    BNE B1DD_A3DC               ; A3C5
    LDA TypeIndex+6             ; A3C7
    CLC                         ; A3CA
    ADC FrameCount              ; A3CB
    AND #$04                    ; A3CE
    LSR A                       ; A3D0
    LSR A                       ; A3D1
    LDX TypeIndex+6             ; A3D2
    STA Type14Dir,X             ; A3D5
    CLC                         ; A3D8
    INC TypeIndex+6             ; A3D9
B1DD_A3DC:
    LDA WorkWord                ; A3DC
    CMP #$04                    ; A3DF
    BNE B1DD_A3EF               ; A3E1
    LDX TypeIndex+10            ; A3E3
    LDA #$1E                    ; A3E6
    STA Type04Hits,X            ; A3E8
    CLC                         ; A3EB
    INC TypeIndex+10            ; A3EC
B1DD_A3EF:
    LDA WorkWord                ; A3EF
    CMP #$07                    ; A3F2
    BNE B1DD_A402               ; A3F4
    LDX TypeIndex+11            ; A3F6
    LDA #$1E                    ; A3F9
    STA Type07Hits,X            ; A3FB
    CLC                         ; A3FE
    INC TypeIndex+11            ; A3FF
B1DD_A402:
    LDA WorkWord                ; A402
    CMP #$0E                    ; A405
    BCS B1DD_A428               ; A407
    CMP #$00                    ; A409
    BEQ B1DD_A428               ; A40B
    LDA #$82                    ; A40D
    CLC                         ; A40F
    ADC CellOffset              ; A410
    STA Work2                   ; A413
    LDA #$00                    ; A416
    ADC CellOffset+1            ; A418
    SEC                         ; A41B
    SBC #$01                    ; A41C
    TAY                         ; A41E
    LDX Work2                   ; A41F
    LDA WorkWord                ; A422
    JSR QueueCellBlock          ; A425
B1DD_A428:
    CLC                         ; A428
    INC LayoutEntryCount        ; A429
    LDA LayoutEntryCount        ; A42C
    AND #$08                    ; A42F
    LSR A                       ; A431
    LSR A                       ; A432
    LSR A                       ; A433
    CMP LayoutFrameToggle       ; A434
    BEQ B1DD_A450               ; A437
    LDA LayoutFrameToggle       ; A439
    CMP #$00                    ; A43C
    BEQ B1DD_A448               ; A43E
    LDA #$00                    ; A440
    STA LayoutFrameToggle       ; A442
    JMP B1DD_A44D               ; A445
B1DD_A448:
    LDA #$01                    ; A448
    STA LayoutFrameToggle       ; A44A
B1DD_A44D:
    JSR EndFrame                ; A44D
B1DD_A450:
    LDA #$02                    ; A450
    CLC                         ; A452
    ADC CellOffset              ; A453
    STA CellOffset              ; A456
    LDA #$00                    ; A459
    ADC CellOffset+1            ; A45B
    STA CellOffset+1            ; A45E
    LDA LoopIndex               ; A461
    CMP #$10                    ; A464
    BCC B1DD_A46B               ; A466
    JMP B1DD_A46E               ; A468
B1DD_A46B:
    JMP B1DD_A2C5               ; A46B
B1DD_A46E:
    CLC                         ; A46E
    INC CurType                 ; A46F
    LDA #$00                    ; A472
    STA LoopIndex               ; A474
    LDA #$20                    ; A477
    CLC                         ; A479
    ADC CellOffset              ; A47A
    STA CellOffset              ; A47D
    LDA #$00                    ; A480
    ADC CellOffset+1            ; A482
    STA CellOffset+1            ; A485
    LDA CurType                 ; A488
    CMP #$0B                    ; A48B
    BCS B1DD_A492               ; A48D
    JMP B1DD_A2C5               ; A48F
B1DD_A492:
    LDA LayoutEntryCount        ; A492
    CLC                         ; A495
    ADC LayoutEntryCount        ; A496
    ADC LayoutEntryCount        ; A499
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
    STA WorkWord                ; A4BE
    LDA #$00                    ; A4C1
    STA LoopIndex               ; A4C3
B1DD_A4C6:
    CLC                         ; A4C6
    INC LoopIndex               ; A4C7
    LDA LoopIndex               ; A4CA
    SEC                         ; A4CD
    SBC #$01                    ; A4CE
    ASL A                       ; A4D0
    STA $04                     ; A4D1
    LDA WorkWord                ; A4D3
    STA $05                     ; A4D6
    LDA #$02                    ; A4D8
    STA $03                     ; A4DA
    LDA LoopIndex               ; A4DC
    ASL A                       ; A4DF
    ADC #$BE                    ; A4E0
    STA $02                     ; A4E2
    LDA #$02                    ; A4E4
    STA $06                     ; A4E6
    LDA #$08                    ; A4E8
    STA $07                     ; A4EA
    JSR QueueScreenBlockBoth    ; A4EC
    JSR EndFrame                ; A4EF
    LDA LoopIndex               ; A4F2
    CMP #$10                    ; A4F5
    BCS B1DD_A4FC               ; A4F7
    JMP B1DD_A4C6               ; A4F9
B1DD_A4FC:
    RTS                         ; A4FC
DrawStageNumber:
; stage $0606 / 10 as two QueueDigit1x2 digits at offsets $27/$28
    LDA CurrentStage            ; A4FD
    STA Work2                   ; A500
    LDA #$0A                    ; A503
    STA CurType                 ; A505
    LDA #$00                    ; A508
    STA DivisorHi               ; A50A
    LDA #$00                    ; A50D
    STA Remainder               ; A50F
    LDY #$10                    ; A512
    CLC                         ; A514
    ROL Work2                   ; A515
    ROL Work2+1                 ; A518
B1DD_A51B:
    ROL Remainder               ; A51B
    BCS B1DD_A528               ; A51E
    LDA Remainder               ; A520
    CMP CurType                 ; A523
    BCC B1DD_A532               ; A526
B1DD_A528:
    LDA Remainder               ; A528
    SBC CurType                 ; A52B
    STA Remainder               ; A52E
    SEC                         ; A531
B1DD_A532:
    ROL Work2                   ; A532
    ROL Work2+1                 ; A535
    DEY                         ; A538
    BNE B1DD_A51B               ; A539
    LDX Work2                   ; A53B
    LDA #$27                    ; A53E
    LDY #$00                    ; A540
    JSR QueueDigit1x2           ; A542
    LDX Remainder               ; A545
    LDA #$28                    ; A548
    LDY #$00                    ; A54A
    JSR QueueDigit1x2           ; A54C
    RTS                         ; A54F
QueueDigit1x2:
; digit X (tile block from the table $B29B) as a 1 x 2 block at nametable address Y:A (QueueScreenBlock)
    STA WorkWord                ; A550
    LDA #$00                    ; A553
    STA WorkWord+1              ; A555
    LDA B1DD_B29B,X             ; A558
    STA $04                     ; A55B
    LDA #$00                    ; A55D
    STA $05                     ; A55F
    LDA WorkWord                ; A561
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
    LDA Energy                  ; A575
    STA EnergyDividend          ; A578
    LDA Energy+1                ; A57B
    STA EnergyDividend+1        ; A57E
    LDA #$64                    ; A581
    STA DigitDivisor            ; A583
    LDA #$00                    ; A586
    STA MiscTemp                ; A588
    LDY #$10                    ; A58B
    CLC                         ; A58D
    ROL EnergyDividend          ; A58E
    ROL EnergyDividend+1        ; A591
B1DD_A594:
    ROL MiscTemp                ; A594
    BCS B1DD_A5A1               ; A597
    LDA MiscTemp                ; A599
    CMP DigitDivisor            ; A59C
    BCC B1DD_A5AB               ; A59F
B1DD_A5A1:
    LDA MiscTemp                ; A5A1
    SBC DigitDivisor            ; A5A4
    STA MiscTemp                ; A5A7
    SEC                         ; A5AA
B1DD_A5AB:
    ROL EnergyDividend          ; A5AB
    ROL EnergyDividend+1        ; A5AE
    DEY                         ; A5B1
    BNE B1DD_A594               ; A5B2
    LDA #$0A                    ; A5B4
    STA DigitDivisor            ; A5B6
    LDA #$00                    ; A5B9
    STA EnergyDigit2            ; A5BB
    LDY #$10                    ; A5BE
    CLC                         ; A5C0
    ROL EnergyDividend          ; A5C1
    ROL EnergyDividend+1        ; A5C4
B1DD_A5C7:
    ROL EnergyDigit2            ; A5C7
    BCS B1DD_A5D4               ; A5CA
    LDA EnergyDigit2            ; A5CC
    CMP DigitDivisor            ; A5CF
    BCC B1DD_A5DE               ; A5D2
B1DD_A5D4:
    LDA EnergyDigit2            ; A5D4
    SBC DigitDivisor            ; A5D7
    STA EnergyDigit2            ; A5DA
    SEC                         ; A5DD
B1DD_A5DE:
    ROL EnergyDividend          ; A5DE
    ROL EnergyDividend+1        ; A5E1
    DEY                         ; A5E4
    BNE B1DD_A5C7               ; A5E5
    LDX EnergyDividend          ; A5E7
    LDA #$2C                    ; A5EA
    LDY #$00                    ; A5EC
    JSR QueueDigit1x2           ; A5EE
    LDX EnergyDigit2            ; A5F1
    LDA #$2D                    ; A5F4
    LDY #$00                    ; A5F6
    JSR QueueDigit1x2           ; A5F8
    LDA #$0A                    ; A5FB
    STA DigitDivisor            ; A5FD
    LDA #$00                    ; A600
    STA EnergyDigit4            ; A602
    LDY #$10                    ; A605
    CLC                         ; A607
    ROL MiscTemp                ; A608
    ROL MiscTemp+1              ; A60B
B1DD_A60E:
    ROL EnergyDigit4            ; A60E
    BCS B1DD_A61B               ; A611
    LDA EnergyDigit4            ; A613
    CMP DigitDivisor            ; A616
    BCC B1DD_A625               ; A619
B1DD_A61B:
    LDA EnergyDigit4            ; A61B
    SBC DigitDivisor            ; A61E
    STA EnergyDigit4            ; A621
    SEC                         ; A624
B1DD_A625:
    ROL MiscTemp                ; A625
    ROL MiscTemp+1              ; A628
    DEY                         ; A62B
    BNE B1DD_A60E               ; A62C
    LDA #$2E                    ; A62E
    LDX MiscTemp                ; A630
    LDY #$00                    ; A633
    JSR QueueDigit1x2           ; A635
    LDX EnergyDigit4            ; A638
    LDA #$2F                    ; A63B
    LDY #$00                    ; A63D
    JSR QueueDigit1x2           ; A63F
    RTS                         ; A642
DrawScore:
; 24-bit score $0620-$0622 as five QueueDigit1x2 digits at offsets $37-$3B
    LDA Score                   ; A643
    STA EntryX                  ; A646
    LDA Score+1                 ; A649
    STA ScoreWork               ; A64C
    LDA Score+2                 ; A64F
    STA EntryY                  ; A652
    LDA #$E8                    ; A655
    STA CurType                 ; A657
    LDA #$03                    ; A65A
    STA DivisorHi               ; A65C
    LDA #$00                    ; A65F
    STA DivRemainder            ; A661
    STA DivRemainder+1          ; A664
    LDY #$20                    ; A667
    CLC                         ; A669
    ROL EntryX                  ; A66A
    ROL ScoreWork               ; A66D
    ROL EntryY                  ; A670
    ROL ScoreWorkTop            ; A673
B1DD_A676:
    ROL DivRemainder            ; A676
    ROL DivRemainder+1          ; A679
    BCS B1DD_A692               ; A67C
    LDA DivRemainder+1          ; A67E
    CMP DivisorHi               ; A681
    BEQ B1DD_A68A               ; A684
    BCC B1DD_A6A5               ; A686
    BCS B1DD_A692               ; A688
B1DD_A68A:
    LDA DivRemainder            ; A68A
    CMP CurType                 ; A68D
    BCC B1DD_A6A5               ; A690
B1DD_A692:
    LDA DivRemainder            ; A692
    SBC CurType                 ; A695
    STA DivRemainder            ; A698
    LDA DivRemainder+1          ; A69B
    SBC DivisorHi               ; A69E
    STA DivRemainder+1          ; A6A1
    SEC                         ; A6A4
B1DD_A6A5:
    ROL EntryX                  ; A6A5
    ROL ScoreWork               ; A6A8
    ROL EntryY                  ; A6AB
    ROL ScoreWorkTop            ; A6AE
    DEY                         ; A6B1
    BNE B1DD_A676               ; A6B2
    LDA #$00                    ; A6B4
    STA DivisorHi               ; A6B6
    LDA #$0A                    ; A6B9
    STA CurType                 ; A6BB
    LDA #$00                    ; A6BE
    STA Remainder               ; A6C0
    LDY #$10                    ; A6C3
    CLC                         ; A6C5
    ROL EntryX                  ; A6C6
    ROL ScoreWork               ; A6C9
B1DD_A6CC:
    ROL Remainder               ; A6CC
    BCS B1DD_A6D9               ; A6CF
    LDA Remainder               ; A6D1
    CMP CurType                 ; A6D4
    BCC B1DD_A6E3               ; A6D7
B1DD_A6D9:
    LDA Remainder               ; A6D9
    SBC CurType                 ; A6DC
    STA Remainder               ; A6DF
    SEC                         ; A6E2
B1DD_A6E3:
    ROL EntryX                  ; A6E3
    ROL ScoreWork               ; A6E6
    DEY                         ; A6E9
    BNE B1DD_A6CC               ; A6EA
    LDX EntryX                  ; A6EC
    LDA #$37                    ; A6EF
    LDY #$00                    ; A6F1
    JSR QueueDigit1x2           ; A6F3
    JSR EndFrame                ; A6F6
    LDX Remainder               ; A6F9
    LDA #$38                    ; A6FC
    LDY #$00                    ; A6FE
    JSR QueueDigit1x2           ; A700
    LDA #$00                    ; A703
    STA DivisorHi               ; A705
    LDA #$64                    ; A708
    STA CurType                 ; A70A
    LDA #$00                    ; A70D
    STA Remainder               ; A70F
    LDY #$10                    ; A712
    CLC                         ; A714
    ROL DivRemainder            ; A715
    ROL DivRemainder+1          ; A718
B1DD_A71B:
    ROL Remainder               ; A71B
    BCS B1DD_A728               ; A71E
    LDA Remainder               ; A720
    CMP CurType                 ; A723
    BCC B1DD_A732               ; A726
B1DD_A728:
    LDA Remainder               ; A728
    SBC CurType                 ; A72B
    STA Remainder               ; A72E
    SEC                         ; A731
B1DD_A732:
    ROL DivRemainder            ; A732
    ROL DivRemainder+1          ; A735
    DEY                         ; A738
    BNE B1DD_A71B               ; A739
    LDX DivRemainder            ; A73B
    LDA #$39                    ; A73E
    LDY #$00                    ; A740
    JSR QueueDigit1x2           ; A742
    JSR EndFrame                ; A745
    LDA #$00                    ; A748
    STA DivisorHi               ; A74A
    LDA #$0A                    ; A74D
    STA CurType                 ; A74F
    LDA #$00                    ; A752
    STA DivRemainder            ; A754
    LDY #$10                    ; A757
    CLC                         ; A759
    ROL Remainder               ; A75A
    ROL Remainder+1             ; A75D
B1DD_A760:
    ROL DivRemainder            ; A760
    BCS B1DD_A76D               ; A763
    LDA DivRemainder            ; A765
    CMP CurType                 ; A768
    BCC B1DD_A777               ; A76B
B1DD_A76D:
    LDA DivRemainder            ; A76D
    SBC CurType                 ; A770
    STA DivRemainder            ; A773
    SEC                         ; A776
B1DD_A777:
    ROL Remainder               ; A777
    ROL Remainder+1             ; A77A
    DEY                         ; A77D
    BNE B1DD_A760               ; A77E
    LDX Remainder               ; A780
    LDA #$3A                    ; A783
    LDY #$00                    ; A785
    JSR QueueDigit1x2           ; A787
    LDX DivRemainder            ; A78A
    LDA #$3B                    ; A78D
    LDY #$00                    ; A78F
    JSR QueueDigit1x2           ; A791
    RTS                         ; A794
DrawSpriteEntries:
; DrawSpriteAt for every entry of the $0800 list of type 0 or $0E and up (player frame from $061C, $0636, $0682 and $0678)
    LDA #$FF                    ; A795
    STA LoopIndex               ; A797
DrawSpriteEntriesLoop:
; DrawSpriteEntries: next 3-byte entry of the $0800 list; $FF ends the list (DrawSpriteEntriesDone)
    CLC                         ; A79A
    INC LoopIndex               ; A79B
    LDA LoopIndex               ; A79E
    CLC                         ; A7A1
    ADC LoopIndex               ; A7A2
    ADC LoopIndex               ; A7A5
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
    STA CurType                 ; A7BE
    INX                         ; A7C1
    LDA EVTType,X               ; A7C2
    STA EntryX                  ; A7C5
    INX                         ; A7C8
    LDA EVTType,X               ; A7C9
    STA EntryY                  ; A7CC
    LDA CurType                 ; A7CF
    CMP #$0E                    ; A7D2
    BNE B1DD_A7E7               ; A7D4
    LDX #$00                    ; A7D6
    LDY EntryY                  ; A7D8
    LDA B1DD_B28B,X             ; A7DB
    LDX EntryX                  ; A7DE
    JSR DrawSpriteAt            ; A7E1
    JMP DrawSpriteEntriesNext   ; A7E4
B1DD_A7E7:
    LDA CurType                 ; A7E7
    CMP #$0F                    ; A7EA
    BNE B1DD_A809               ; A7EC
    LDA FrameCount              ; A7EE
    AND #$08                    ; A7F1
    LSR A                       ; A7F3
    LSR A                       ; A7F4
    LSR A                       ; A7F5
    CLC                         ; A7F6
    ADC #$01                    ; A7F7
    TAX                         ; A7F9
    LDA B1DD_B28B,X             ; A7FA
    LDX EntryX                  ; A7FD
    LDY EntryY                  ; A800
    JSR DrawSpriteAt            ; A803
    JMP DrawSpriteEntriesNext   ; A806
B1DD_A809:
    LDA CurType                 ; A809
    CMP #$10                    ; A80C
    BNE B1DD_A842               ; A80E
    LDA EntryY                  ; A810
    CLC                         ; A813
    ADC #$07                    ; A814
    STA EntryY                  ; A816
    LDA EntryX                  ; A819
    AND #$06                    ; A81C
    LSR A                       ; A81E
    STA WorkWord                ; A81F
    LDX TypeIndex+2             ; A822
    LDA Type10Facing,X          ; A825
    ASL A                       ; A828
    ASL A                       ; A829
    CLC                         ; A82A
    ADC WorkWord                ; A82B
    TAX                         ; A82E
    LDA B1DD_B293,X             ; A82F
    LDX EntryX                  ; A832
    LDY EntryY                  ; A835
    JSR DrawSpriteAt            ; A838
    CLC                         ; A83B
    INC TypeIndex+2             ; A83C
    JMP DrawSpriteEntriesNext   ; A83F
B1DD_A842:
    LDA CurType                 ; A842
    CMP #$11                    ; A845
    BNE B1DD_A872               ; A847
    LDA FrameCount              ; A849
    AND #$08                    ; A84C
    LSR A                       ; A84E
    LSR A                       ; A84F
    LSR A                       ; A850
    STA WorkWord                ; A851
    LDX TypeIndex+3             ; A854
    LDA Type11Dir,X             ; A857
    ASL A                       ; A85A
    CLC                         ; A85B
    ADC WorkWord                ; A85C
    TAX                         ; A85F
    LDA B1DD_B27F,X             ; A860
    LDX EntryX                  ; A863
    LDY EntryY                  ; A866
    JSR DrawSpriteAt            ; A869
    INC TypeIndex+3             ; A86C
    JMP DrawSpriteEntriesNext   ; A86F
B1DD_A872:
    LDA CurType                 ; A872
    CMP #$12                    ; A875
    BNE B1DD_A899               ; A877
    LDA EntryY                  ; A879
    CLC                         ; A87C
    ADC #$09                    ; A87D
    STA EntryY                  ; A87F
    LDA EntryX                  ; A882
    AND #$0C                    ; A885
    LSR A                       ; A887
    LSR A                       ; A888
    TAX                         ; A889
    LDA B1DD_B273,X             ; A88A
    LDX EntryX                  ; A88D
    LDY EntryY                  ; A890
    JSR DrawSpriteAt            ; A893
    JMP DrawSpriteEntriesNext   ; A896
B1DD_A899:
    LDA CurType                 ; A899
    CMP #$13                    ; A89C
    BNE B1DD_A8D3               ; A89E
    LDX TypeIndex+5             ; A8A0
    LDA Type13Mode,X            ; A8A3
    CMP #$01                    ; A8A6
    BEQ B1DD_A8CC               ; A8A8
    LDA EntryX                  ; A8AA
    AND #$02                    ; A8AD
    LSR A                       ; A8AF
    STA WorkWord                ; A8B0
    LDX TypeIndex+5             ; A8B3
    LDA Type13Dir,X             ; A8B6
    ASL A                       ; A8B9
    ASL A                       ; A8BA
    CLC                         ; A8BB
    ADC WorkWord                ; A8BC
    TAX                         ; A8BF
    LDA B1DD_B277,X             ; A8C0
    LDX EntryX                  ; A8C3
    LDY EntryY                  ; A8C6
    JSR DrawSpriteAt            ; A8C9
B1DD_A8CC:
    CLC                         ; A8CC
    INC TypeIndex+5             ; A8CD
    JMP DrawSpriteEntriesNext   ; A8D0
B1DD_A8D3:
    LDA CurType                 ; A8D3
    CMP #$14                    ; A8D6
    BNE B1DD_A915               ; A8D8
    LDA EntryX                  ; A8DA
    AND #$02                    ; A8DD
    LSR A                       ; A8DF
    STA WorkWord                ; A8E0
    LDX TypeIndex+6             ; A8E3
    LDA Type14Dir,X             ; A8E6
    ASL A                       ; A8E9
    ASL A                       ; A8EA
    CLC                         ; A8EB
    ADC WorkWord                ; A8EC
    STA WorkWord                ; A8EF
    LDA Type14Mode,X            ; A8F2
    CMP #$02                    ; A8F5
    BNE B1DD_A8FC               ; A8F7
    JMP B1DD_A90E               ; A8F9
B1DD_A8FC:
    ASL A                       ; A8FC
    CLC                         ; A8FD
    ADC WorkWord                ; A8FE
    TAX                         ; A901
    LDA B1DD_B277,X             ; A902
    LDX EntryX                  ; A905
    LDY EntryY                  ; A908
    JSR DrawSpriteAt            ; A90B
B1DD_A90E:
    CLC                         ; A90E
    INC TypeIndex+6             ; A90F
    JMP DrawSpriteEntriesNext   ; A912
B1DD_A915:
    LDA CurType                 ; A915
    CMP #$15                    ; A918
    BNE B1DD_A92D               ; A91A
    LDX #$00                    ; A91C
    LDA B1DD_B283,X             ; A91E
    LDX EntryX                  ; A921
    LDY EntryY                  ; A924
    JSR DrawSpriteAt            ; A927
    JMP DrawSpriteEntriesNext   ; A92A
B1DD_A92D:
    LDA CurType                 ; A92D
    CMP #$16                    ; A930
    BNE B1DD_A945               ; A932
    LDX #$01                    ; A934
    LDA B1DD_B267,X             ; A936
    LDX EntryX                  ; A939
    LDY EntryY                  ; A93C
    JSR DrawSpriteAt            ; A93F
    JMP DrawSpriteEntriesNext   ; A942
B1DD_A945:
    LDA CurType                 ; A945
    CMP #$17                    ; A948
    BNE B1DD_A95A               ; A94A
    LDX #$00                    ; A94C
    LDA B1DD_B267,X             ; A94E
    LDX EntryX                  ; A951
    LDY EntryY                  ; A954
    JSR DrawSpriteAt            ; A957
B1DD_A95A:
    LDA CurType                 ; A95A
    CMP #$00                    ; A95D
    BNE B1DD_A964               ; A95F
    JMP B1DD_A967               ; A961
B1DD_A964:
    JMP DrawSpriteEntriesNext   ; A964
B1DD_A967:
    LDA GameOverDelay           ; A967
    CMP #$A0                    ; A96A
    BEQ B1DD_A983               ; A96C
    LDA FrameCount              ; A96E
    AND #$06                    ; A971
    TAX                         ; A973
    LDA B1DD_B257,X             ; A974
    LDX EntryX                  ; A977
    LDY EntryY                  ; A97A
    JSR DrawSpriteAt            ; A97D
    JMP DrawSpriteEntriesNext   ; A980
B1DD_A983:
    LDA FireDirection           ; A983
    ASL A                       ; A986
    TAX                         ; A987
    LDA ContactY                ; A988
    CMP #$02                    ; A98B
    BEQ B1DD_A999               ; A98D
    LDA EntryY                  ; A98F
    CMP #$B0                    ; A992
    BCS B1DD_A999               ; A994
    JMP B1DD_A9B1               ; A996
B1DD_A999:
    LDA HurtTimer               ; A999
    CMP #$00                    ; A99C
    BNE B1DD_A9C4               ; A99E
    STX WorkWord                ; A9A0
    LDA EntryX                  ; A9A3
    AND #$02                    ; A9A6
    LSR A                       ; A9A8
    CLC                         ; A9A9
    ADC WorkWord                ; A9AA
    TAX                         ; A9AD
    JMP B1DD_A9C4               ; A9AE
B1DD_A9B1:
    LDA FireFrames              ; A9B1
    CMP #$00                    ; A9B4
    BEQ B1DD_A9C4               ; A9B6
    LDA HurtTimer               ; A9B8
    CMP #$00                    ; A9BB
    BNE B1DD_A9C4               ; A9BD
    CLC                         ; A9BF
    DEC FireFrames              ; A9C0
    INX                         ; A9C3
B1DD_A9C4:
    LDA HurtTimer               ; A9C4
    CMP #$00                    ; A9C7
    BEQ B1DD_A9DD               ; A9C9
    CLC                         ; A9CB
    DEC HurtTimer               ; A9CC
    TXA                         ; A9CF
    ADC #$08                    ; A9D0
    TAX                         ; A9D2
    LDA FrameCount              ; A9D3
    AND #$03                    ; A9D6
    CMP #$00                    ; A9D8
    BNE B1DD_A9DD               ; A9DA
    INX                         ; A9DC
B1DD_A9DD:
    LDA B1DD_B257,X             ; A9DD
    LDX EntryX                  ; A9E0
    LDY EntryY                  ; A9E3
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
    STA ArgType                 ; A9F0
    CMP #$04                    ; A9F3
    BNE B1DD_A9FD               ; A9F5
    STX ArgNth                  ; A9F7
    JMP B1DD_AA11               ; A9FA
B1DD_A9FD:
    CMP #$07                    ; A9FD
    BNE B1DD_AA07               ; A9FF
    STX ArgNth                  ; AA01
    JMP B1DD_AA11               ; AA04
B1DD_AA07:
    SEC                         ; AA07
    SBC #$0E                    ; AA08
    TAX                         ; AA0A
    LDA TypeIndex,X             ; AA0B
    STA ArgNth                  ; AA0E
B1DD_AA11:
    LDA #$FF                    ; AA11
    STA ScanIndex               ; AA13
B1DD_AA16:
    CLC                         ; AA16
    INC ScanIndex               ; AA17
    LDA ScanIndex               ; AA1A
    CLC                         ; AA1D
    ADC ScanIndex               ; AA1E
    ADC ScanIndex               ; AA21
    TAX                         ; AA24
    LDA EVTType,X               ; AA25
    STA WorkWord                ; AA28
    CMP #$FF                    ; AA2B
    BNE B1DD_AA32               ; AA2D
    JMP B1DD_AA85               ; AA2F
B1DD_AA32:
    LDA WorkWord                ; AA32
    CMP ArgType                 ; AA35
    BNE B1DD_AA45               ; AA38
    LDA ArgNth                  ; AA3A
    CMP #$00                    ; AA3D
    BEQ B1DD_AA48               ; AA3F
    CLC                         ; AA41
    DEC ArgNth                  ; AA42
B1DD_AA45:
    JMP B1DD_AA16               ; AA45
B1DD_AA48:
    CLC                         ; AA48
    INC ScanIndex               ; AA49
    LDA ScanIndex               ; AA4C
    CLC                         ; AA4F
    ADC ScanIndex               ; AA50
    ADC ScanIndex               ; AA53
    TAX                         ; AA56
    LDA EVTType,X               ; AA57
    CMP #$FF                    ; AA5A
    BEQ B1DD_AA85               ; AA5C
    STX DivWork                 ; AA5E
    DEX                         ; AA61
    DEX                         ; AA62
    DEX                         ; AA63
    STA EVTType,X               ; AA64
    LDX DivWork                 ; AA67
    INX                         ; AA6A
    LDA EVTType,X               ; AA6B
    DEX                         ; AA6E
    DEX                         ; AA6F
    DEX                         ; AA70
    STA EVTType,X               ; AA71
    LDX DivWork                 ; AA74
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
    STX ArgX                    ; AA8E
    STY ArgY                    ; AA91
    STA ArgType                 ; AA94
    LDA #$FF                    ; AA97
    STA ArgNth                  ; AA99
B1DD_AA9C:
    CLC                         ; AA9C
    INC ArgNth                  ; AA9D
    LDA ArgNth                  ; AAA0
    CLC                         ; AAA3
    ADC ArgNth                  ; AAA4
    ADC ArgNth                  ; AAA7
    TAX                         ; AAAA
    LDA EVTType,X               ; AAAB
    CMP #$FF                    ; AAAE
    BNE B1DD_AA9C               ; AAB0
    LDA ArgType                 ; AAB2
    STA EVTType,X               ; AAB5
    INX                         ; AAB8
    LDA ArgX                    ; AAB9
    STA EVTType,X               ; AABC
    INX                         ; AABF
    LDA ArgY                    ; AAC0
    STA EVTType,X               ; AAC3
    INX                         ; AAC6
    LDA #$FF                    ; AAC7
    STA EVTType,X               ; AAC9
    RTS                         ; AACC
SetNthEntryPosition:
; A = type, X/Y = position (0 keeps the old value): updates the n-th entry of that type (n from $0D74 + type - $0E, 0 for type 0)
    STX ArgX                    ; AACD
    STY ArgY                    ; AAD0
    STA ArgType                 ; AAD3
    SEC                         ; AAD6
    SBC #$0E                    ; AAD7
    TAX                         ; AAD9
    LDA TypeIndex,X             ; AADA
    STA ArgNth                  ; AADD
    LDA ArgType                 ; AAE0
    CMP #$00                    ; AAE3
    BNE B1DD_AAEC               ; AAE5
    LDA #$00                    ; AAE7
    STA ArgNth                  ; AAE9
B1DD_AAEC:
    LDA #$FF                    ; AAEC
    STA ScanIndex               ; AAEE
B1DD_AAF1:
    CLC                         ; AAF1
    INC ScanIndex               ; AAF2
    LDA ScanIndex               ; AAF5
    CLC                         ; AAF8
    ADC ScanIndex               ; AAF9
    ADC ScanIndex               ; AAFC
    TAX                         ; AAFF
    LDA EVTType,X               ; AB00
    STA WorkWord                ; AB03
    CMP #$FF                    ; AB06
    BNE B1DD_AB0D               ; AB08
    JMP B1DD_AB46               ; AB0A
B1DD_AB0D:
    LDA WorkWord                ; AB0D
    CMP ArgType                 ; AB10
    BNE B1DD_AB20               ; AB13
    LDA ArgNth                  ; AB15
    CMP #$00                    ; AB18
    BEQ B1DD_AB23               ; AB1A
    CLC                         ; AB1C
    DEC ArgNth                  ; AB1D
B1DD_AB20:
    JMP B1DD_AAF1               ; AB20
B1DD_AB23:
    LDA NewEntryType            ; AB23
    CMP #$00                    ; AB26
    BEQ B1DD_AB30               ; AB28
    LDA NewEntryType            ; AB2A
    STA EVTType,X               ; AB2D
B1DD_AB30:
    INX                         ; AB30
    LDA ArgX                    ; AB31
    CMP #$00                    ; AB34
    BEQ B1DD_AB3B               ; AB36
    STA EVTType,X               ; AB38
B1DD_AB3B:
    INX                         ; AB3B
    LDA ArgY                    ; AB3C
    CMP #$00                    ; AB3F
    BEQ B1DD_AB46               ; AB41
    STA EVTType,X               ; AB43
B1DD_AB46:
    LDA #$00                    ; AB46
    STA NewEntryType            ; AB48
    RTS                         ; AB4B
ClearTable0D74:
; clears $0D74-$0D7F
    LDA #$00                    ; AB4C
    STA TypeIndex               ; AB4E
    STA TypeIndex+1             ; AB51
    STA TypeIndex+2             ; AB54
    STA TypeIndex+3             ; AB57
    STA TypeIndex+4             ; AB5A
    STA TypeIndex+5             ; AB5D
    STA TypeIndex+6             ; AB60
    STA TypeIndex+7             ; AB63
    STA TypeIndex+8             ; AB66
    STA TypeIndex+9             ; AB69
    STA TypeIndex+10            ; AB6C
    STA TypeIndex+11            ; AB6F
    RTS                         ; AB72
CheckPlayerBlockCollision:
; player $0608/$060A against the box (tables $B2A5/$B2D5) of each type 1-$0C entry; sets the contact flags $0636/$0638
    LDA #$FF                    ; AB73
    STA LoopIndex               ; AB75
B1DD_AB78:
    CLC                         ; AB78
    INC LoopIndex               ; AB79
    LDA LoopIndex               ; AB7C
    ADC LoopIndex               ; AB7F
    ADC LoopIndex               ; AB82
    TAY                         ; AB85
    LDA EVTType,Y               ; AB86
    STA SpeedWork               ; AB89
    CMP #$FF                    ; AB8C
    BNE B1DD_AB93               ; AB8E
    JMP B1DD_ACBE               ; AB90
B1DD_AB93:
    LDA SpeedWork               ; AB93
    CMP #$0D                    ; AB96
    BCC B1DD_AB9D               ; AB98
    JMP B1DD_AB78               ; AB9A
B1DD_AB9D:
    LDA SpeedWork               ; AB9D
    BNE B1DD_ABA5               ; ABA0
    JMP B1DD_AB78               ; ABA2
B1DD_ABA5:
    INY                         ; ABA5
    LDA EVTType,Y               ; ABA6
    STA EntryX                  ; ABA9
    INY                         ; ABAC
    LDA EVTType,Y               ; ABAD
    STA EntryY                  ; ABB0
    ASL SpeedWork               ; ABB3
    LDX SpeedWork               ; ABB6
    LDA B1DD_B2A5,X             ; ABB9
    CLC                         ; ABBC
    ADC EntryX                  ; ABBD
    CMP #$07                    ; ABC0
    BCC B1DD_ABC7               ; ABC2
    SEC                         ; ABC4
    SBC #$07                    ; ABC5
B1DD_ABC7:
    STA BoxLeft                 ; ABC7
    CMP PlayerX                 ; ABCA
    BCC B1DD_ABD2               ; ABCD
    JMP B1DD_AC11               ; ABCF
B1DD_ABD2:
    LDX SpeedWork               ; ABD2
    LDA B1DD_B2D5,X             ; ABD5
    CLC                         ; ABD8
    ADC EntryY                  ; ABD9
    STA BoxTop                  ; ABDC
    CMP PlayerY                 ; ABDF
    BCC B1DD_ABE7               ; ABE2
    JMP B1DD_AC11               ; ABE4
B1DD_ABE7:
    LDX SpeedWork               ; ABE7
    INX                         ; ABEA
    LDA B1DD_B2A5,X             ; ABEB
    CLC                         ; ABEE
    ADC EntryX                  ; ABEF
    CMP #$F8                    ; ABF2
    BCS B1DD_ABF8               ; ABF4
    ADC #$07                    ; ABF6
B1DD_ABF8:
    STA BoxRight                ; ABF8
    CMP PlayerX                 ; ABFB
    BCC B1DD_AC11               ; ABFE
    LDA B1DD_B2D5,X             ; AC00
    CLC                         ; AC03
    ADC EntryY                  ; AC04
    ADC #$0C                    ; AC07
    STA BoxBottom               ; AC09
    CMP PlayerY                 ; AC0C
    BCS B1DD_AC14               ; AC0F
B1DD_AC11:
    JMP B1DD_AB78               ; AC11
B1DD_AC14:
    LDA BoxLeft                 ; AC14
    CMP PrevPlayerX             ; AC17
    BCC B1DD_AC4D               ; AC1A
    LDA #$02                    ; AC1C
    STA ContactX                ; AC1E
    LDA PrevContactY            ; AC21
    STA ContactY                ; AC24
    LDA BoxTop                  ; AC27
    CMP PrevPlayerY             ; AC2A
    BCC B1DD_AC37               ; AC2D
    LDA #$02                    ; AC2F
    STA ContactY                ; AC31
    JMP B1DD_ACC6               ; AC34
B1DD_AC37:
    LDA BoxBottom               ; AC37
    CMP PrevPlayerY             ; AC3A
    BCS B1DD_AC42               ; AC3D
    JMP B1DD_AC45               ; AC3F
B1DD_AC42:
    JMP B1DD_ACC6               ; AC42
B1DD_AC45:
    LDA #$01                    ; AC45
    STA ContactY                ; AC47
    JMP B1DD_ACC6               ; AC4A
B1DD_AC4D:
    LDA PrevContactY            ; AC4D
    CMP #$02                    ; AC50
    BNE B1DD_AC58               ; AC52
    CLC                         ; AC54
    DEC PrevPlayerX             ; AC55
B1DD_AC58:
    LDA BoxRight                ; AC58
    CMP PrevPlayerX             ; AC5B
    BCS B1DD_AC8B               ; AC5E
    LDA #$01                    ; AC60
    STA ContactX                ; AC62
    LDA PrevContactY            ; AC65
    STA ContactY                ; AC68
    LDA BoxTop                  ; AC6B
    CMP PrevPlayerY             ; AC6E
    BCC B1DD_AC7B               ; AC71
    LDA #$02                    ; AC73
    STA ContactY                ; AC75
    JMP B1DD_ACC6               ; AC78
B1DD_AC7B:
    LDA BoxBottom               ; AC7B
    CMP PrevPlayerY             ; AC7E
    BCS B1DD_ACC6               ; AC81
    LDA #$01                    ; AC83
    STA ContactY                ; AC85
    JMP B1DD_ACC6               ; AC88
B1DD_AC8B:
    LDA BoxTop                  ; AC8B
    CMP PrevPlayerY             ; AC8E
    BCC B1DD_AC9B               ; AC91
    LDA #$02                    ; AC93
    STA ContactY                ; AC95
    JMP B1DD_ACC6               ; AC98
B1DD_AC9B:
    LDA BoxBottom               ; AC9B
    CMP PrevPlayerY             ; AC9E
    BCS B1DD_ACAB               ; ACA1
    LDA #$01                    ; ACA3
    STA ContactY                ; ACA5
    JMP B1DD_ACC6               ; ACA8
B1DD_ACAB:
    LDA PrevContactY            ; ACAB
    STA ContactY                ; ACAE
    LDA PlayerX                 ; ACB1
    STA PrevPlayerX             ; ACB4
    LDA PlayerY                 ; ACB7
    STA PrevPlayerY             ; ACBA
    RTS                         ; ACBD
B1DD_ACBE:
    LDA #$00                    ; ACBE
    STA ContactY                ; ACC0
    STA ContactX                ; ACC3
B1DD_ACC6:
    LDA PlayerX                 ; ACC6
    STA PrevPlayerX             ; ACC9
    LDA PlayerY                 ; ACCC
    STA PrevPlayerY             ; ACCF
    LDA ContactY                ; ACD2
    STA PrevContactY            ; ACD5
    LDA ContactX                ; ACD8
    STA PrevContactX            ; ACDB
    RTS                         ; ACDE
UpdatePlayerMotion:
; moves the player by SpeedToPixelStep of the X/Y speeds, stops or bounces at the ground and blocks, PushPlayerDown 1 every 2 frames, slows the X speed
    LDA PlayerDirX              ; ACDF
    CMP #$00                    ; ACE2
    BEQ B1DD_AD1A               ; ACE4
    LDA ContactX                ; ACE6
    CMP #$01                    ; ACE9
    BNE B1DD_AD04               ; ACEB
    LDA BoxRight                ; ACED
    CLC                         ; ACF0
    ADC #$01                    ; ACF1
    STA PlayerX                 ; ACF3
    LDA #$00                    ; ACF6
    STA PlayerDirX              ; ACF8
    LSR PlayerSpeedX            ; ACFB
    LSR PlayerSpeedY            ; ACFE
    JMP B1DD_AD45               ; AD01
B1DD_AD04:
    LDA PlayerSpeedX            ; AD04
    JSR SpeedToPixelStep        ; AD07
    STA WorkWord                ; AD0A
    LDA PlayerX                 ; AD0D
    SEC                         ; AD10
    SBC WorkWord                ; AD11
    STA PlayerX                 ; AD14
    JMP B1DD_AD45               ; AD17
B1DD_AD1A:
    LDA ContactX                ; AD1A
    CMP #$02                    ; AD1D
    BNE B1DD_AD38               ; AD1F
    LDA BoxLeft                 ; AD21
    SEC                         ; AD24
    SBC #$01                    ; AD25
    STA PlayerX                 ; AD27
    LDA #$01                    ; AD2A
    STA PlayerDirX              ; AD2C
    LSR PlayerSpeedX            ; AD2F
    LSR PlayerSpeedY            ; AD32
    JMP B1DD_AD45               ; AD35
B1DD_AD38:
    LDA PlayerSpeedX            ; AD38
    JSR SpeedToPixelStep        ; AD3B
    CLC                         ; AD3E
    ADC PlayerX                 ; AD3F
    STA PlayerX                 ; AD42
B1DD_AD45:
    LDA PlayerDirY              ; AD45
    CMP #$00                    ; AD48
    BEQ B1DD_AD9B               ; AD4A
    LDA PlayerSpeedY            ; AD4C
    JSR SpeedToPixelStep        ; AD4F
    STA WorkWord                ; AD52
    LDA PlayerY                 ; AD55
    SEC                         ; AD58
    SBC WorkWord                ; AD59
    STA WorkWord                ; AD5C
    CMP #$0F                    ; AD5F
    BCC B1DD_AD66               ; AD61
    JMP B1DD_AD69               ; AD63
B1DD_AD66:
    JMP B1DD_AD79               ; AD66
B1DD_AD69:
    LDA ContactY                ; AD69
    CMP #$01                    ; AD6C
    BEQ B1DD_AD79               ; AD6E
    LDA WorkWord                ; AD70
    STA PlayerY                 ; AD73
    JMP B1DD_ADE1               ; AD76
B1DD_AD79:
    LSR PlayerSpeedY            ; AD79
    LSR PlayerSpeedX            ; AD7C
    LDA #$00                    ; AD7F
    STA PlayerDirY              ; AD81
    LDA PlayerDirX              ; AD84
    CMP #$00                    ; AD87
    BEQ B1DD_AD93               ; AD89
    LDA #$00                    ; AD8B
    STA PlayerDirX              ; AD8D
    JMP B1DD_ADE1               ; AD90
B1DD_AD93:
    LDA #$01                    ; AD93
    STA PlayerDirX              ; AD95
    JMP B1DD_ADE1               ; AD98
B1DD_AD9B:
    LDA PlayerY                 ; AD9B
    CMP #$B0                    ; AD9E
    BCS B1DD_ADA9               ; ADA0
    LDA ContactY                ; ADA2
    CMP #$02                    ; ADA5
    BNE B1DD_ADD4               ; ADA7
B1DD_ADA9:
    LDA PlayerSpeedY            ; ADA9
    CMP #$0A                    ; ADAC
    BCC B1DD_ADC9               ; ADAE
    LSR PlayerSpeedY            ; ADB0
    LSR PlayerSpeedY            ; ADB3
    LSR PlayerSpeedX            ; ADB6
    LDA PlayerDirX              ; ADB9
    EOR #$01                    ; ADBC
    STA PlayerDirX              ; ADBE
    LDA #$01                    ; ADC1
    STA PlayerDirY              ; ADC3
    JMP B1DD_ADE1               ; ADC6
B1DD_ADC9:
    LDA #$00                    ; ADC9
    STA PlayerSpeedY            ; ADCB
    STA PlayerSpeedX            ; ADCE
    JMP B1DD_ADE1               ; ADD1
B1DD_ADD4:
    LDA PlayerSpeedY            ; ADD4
    JSR SpeedToPixelStep        ; ADD7
    CLC                         ; ADDA
    ADC PlayerY                 ; ADDB
    STA PlayerY                 ; ADDE
B1DD_ADE1:
    LDA ContactY                ; ADE1
    CMP #$02                    ; ADE4
    BEQ B1DD_AE10               ; ADE6
    LDA FrameCount              ; ADE8
    AND #$01                    ; ADEB
    CMP #$00                    ; ADED
    BNE B1DD_ADF6               ; ADEF
    LDA #$01                    ; ADF1
    JSR PushPlayerDown          ; ADF3
B1DD_ADF6:
    LDA PlayerSpeedX            ; ADF6
    CMP #$01                    ; ADF9
    BCC B1DD_AE10               ; ADFB
    LDA FrameCount              ; ADFD
    AND #$04                    ; AE00
    LSR A                       ; AE02
    CMP #$00                    ; AE03
    BEQ B1DD_AE10               ; AE05
    LDA PlayerSpeedX            ; AE07
    SEC                         ; AE0A
    SBC #$01                    ; AE0B
    STA PlayerSpeedX            ; AE0D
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
; data region $3BAE21-$3BAE21 (code): bank 1DD $AE21: first byte (STY opcode) of the routine at $AE21, called by JSR $AE21 at 1DE:$C7F5, 1DE:$C82F, 1DE:$C850, 1DE:$C8B9 and 2 more (decoded code; none of these calls ran in the recordings); the read flag in the log is only the discarded read after the RTS at $AE20; the bytes after it are noted at $AE22
    STY DigitDivisor            ; AE21
    LDA DigitDivisor            ; AE24
    CLC                         ; AE27
    ADC #$20                    ; AE28
    STA DigitDivisor            ; AE2A
    LDA #$04                    ; AE2D
    STA EnergyDigit2            ; AE2F
    LDA #$00                    ; AE32
    STA EnergyDigit4            ; AE34
    LDY #$08                    ; AE37
B1DD_AE39:
    LSR DigitDivisor            ; AE39
    BCC B1DD_AE42               ; AE3C
    CLC                         ; AE3E
    ADC EnergyDigit2            ; AE3F
B1DD_AE42:
    ROR A                       ; AE42
    ROR EnergyDigit4            ; AE43
    DEY                         ; AE46
    BNE B1DD_AE39               ; AE47
    STA $068B                   ; AE49
    TXA                         ; AE4C
    LSR A                       ; AE4D
    LSR A                       ; AE4E
    LSR A                       ; AE4F
    CLC                         ; AE50
    ADC EnergyDigit4            ; AE51
    STA EnergyDigit4            ; AE54
    LDA $068B                   ; AE57
    ADC #$00                    ; AE5A
    TAX                         ; AE5C
    LDA EnergyDigit4            ; AE5D
    RTS                         ; AE60
CountEntriesOfType:
; A = number of entries of the $0800 list whose type equals A
    STA CountType               ; AE61
    LDA #$00                    ; AE64
    STA Remainder               ; AE66
    LDA #$FF                    ; AE69
    STA CountIndex              ; AE6B
B1DD_AE6E:
    CLC                         ; AE6E
    INC CountIndex              ; AE6F
    LDA CountIndex              ; AE72
    CLC                         ; AE75
    ADC CountIndex              ; AE76
    ADC CountIndex              ; AE79
    TAX                         ; AE7C
    LDA EVTType,X               ; AE7D
    CMP #$FF                    ; AE80
    BEQ B1DD_AE90               ; AE82
    CMP CountType               ; AE84
    BNE B1DD_AE6E               ; AE87
    CLC                         ; AE89
    INC Remainder               ; AE8A
    JMP B1DD_AE6E               ; AE8D
B1DD_AE90:
    LDA Remainder               ; AE90
    RTS                         ; AE93
ApplyShotRecoil:
; by the fire direction $061C (0 up, 1 down, 2 left, 3 right) pushes the player the other way: PushPlayerDown/Up $19, PushPlayerRight/Left $14
    LDA FireDirection           ; AE94
    CMP #$01                    ; AE97
    BNE B1DD_AEA3               ; AE99
    LDA #$19                    ; AE9B
    JSR PushPlayerUp            ; AE9D
    JMP B1DD_AED0               ; AEA0
B1DD_AEA3:
    LDA ContactY                ; AEA3
    CMP #$01                    ; AEA6
    BNE B1DD_AEAD               ; AEA8
    JMP B1DD_AED0               ; AEAA
B1DD_AEAD:
    LDA FireDirection           ; AEAD
    CMP #$00                    ; AEB0
    BNE B1DD_AEBC               ; AEB2
    LDA #$19                    ; AEB4
    JSR PushPlayerDown          ; AEB6
    JMP B1DD_AED0               ; AEB9
B1DD_AEBC:
    LDA FireDirection           ; AEBC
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
    LDA FrameCount              ; AED1
    CLC                         ; AED4
    ADC #$01                    ; AED5
    STA FrameCount              ; AED7
    LDA #$00                    ; AEDA
    ADC FrameCount+1            ; AEDC
    STA FrameCount+1            ; AEDF
    RTS                         ; AEE2
; data region $3BAEE3-$3BAEE3 (unused): bank 1DD $AEE3: first byte (SEC opcode) of the routine at $AEE3 (SEC / SBC #$01 / ASL / TAY / LDA $B305,Y / STA $B9 / LDA $B306,Y / STA $BA / RTS), which loads the word for stage A - 1 from the table $B305 into $B9/$BA; nothing reaches it: it follows the RTS at $AEE2, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 1D8-1DF gives $AEE3; the read flag in the log is only the discarded read after the RTS at $AEE2; the bytes after it are noted at $AEE4
    .byte $38
; data region $3BAEE4-$3BAEF2 (unused): code: routine $AEE3 (from its second byte): (CurrentStage - 1) * 2 indexes the word table $B305 into $B9/$BA, RTS; the same steps as the used code at $A2A0; nothing calls $AEE3 (no JSR/JMP operand, pointer or immediate pair for it in banks 1D8-1DF)
    .byte $E9,$01,$0A,$A8,$B9,$05,$B3,$85,$B9,$B9,$06,$B3,$85,$BA,$60
PushPlayerRight:
; adds A to the X speed $0628 toward +X (direction $0629), turning it round if it was moving -X; max $78
    STA WorkWord                ; AEF3
    LDA PlayerDirX              ; AEF6
    CMP #$01                    ; AEF9
    BEQ B1DD_AF10               ; AEFB
    LDA WorkWord                ; AEFD
    CLC                         ; AF00
    ADC PlayerSpeedX            ; AF01
    CMP #$78                    ; AF04
    BCC B1DD_AF0A               ; AF06
    LDA #$78                    ; AF08
B1DD_AF0A:
    STA PlayerSpeedX            ; AF0A
    JMP B1DD_AF34               ; AF0D
B1DD_AF10:
    LDA WorkWord                ; AF10
    CMP PlayerSpeedX            ; AF13
    BCC B1DD_AF2A               ; AF16
    LDA #$00                    ; AF18
    STA PlayerDirX              ; AF1A
    LDA WorkWord                ; AF1D
    SEC                         ; AF20
    SBC PlayerSpeedX            ; AF21
    STA PlayerSpeedX            ; AF24
    JMP B1DD_AF34               ; AF27
B1DD_AF2A:
    LDA PlayerSpeedX            ; AF2A
    SEC                         ; AF2D
    SBC WorkWord                ; AF2E
    STA PlayerSpeedX            ; AF31
B1DD_AF34:
    RTS                         ; AF34
PushPlayerLeft:
; adds A to the X speed $0628 toward -X (direction $0629 = 1), turning it round if needed; max $78
    STA WorkWord                ; AF35
    LDA PlayerDirX              ; AF38
    CMP #$01                    ; AF3B
    BEQ B1DD_AF66               ; AF3D
    LDA WorkWord                ; AF3F
    CMP PlayerSpeedX            ; AF42
    BCC B1DD_AF59               ; AF45
    LDA #$01                    ; AF47
    STA PlayerDirX              ; AF49
    LDA WorkWord                ; AF4C
    SEC                         ; AF4F
    SBC PlayerSpeedX            ; AF50
    STA PlayerSpeedX            ; AF53
    JMP B1DD_AF76               ; AF56
B1DD_AF59:
    LDA PlayerSpeedX            ; AF59
    SEC                         ; AF5C
    SBC WorkWord                ; AF5D
    STA PlayerSpeedX            ; AF60
    JMP B1DD_AF76               ; AF63
B1DD_AF66:
    LDA WorkWord                ; AF66
    CLC                         ; AF69
    ADC PlayerSpeedX            ; AF6A
    CMP #$78                    ; AF6D
    BCC B1DD_AF73               ; AF6F
    LDA #$78                    ; AF71
B1DD_AF73:
    STA PlayerSpeedX            ; AF73
B1DD_AF76:
    RTS                         ; AF76
PushPlayerDown:
; adds A to the Y speed $062A downward ($062B = 0), turning it round if it was moving up; max $78
    STA WorkWord                ; AF77
    LDA PlayerDirY              ; AF7A
    CMP #$01                    ; AF7D
    BEQ B1DD_AF94               ; AF7F
    LDA WorkWord                ; AF81
    CLC                         ; AF84
    ADC PlayerSpeedY            ; AF85
    CMP #$78                    ; AF88
    BCC B1DD_AF8E               ; AF8A
    LDA #$78                    ; AF8C
B1DD_AF8E:
    STA PlayerSpeedY            ; AF8E
    JMP B1DD_AFB8               ; AF91
B1DD_AF94:
    LDA WorkWord                ; AF94
    CMP PlayerSpeedY            ; AF97
    BCC B1DD_AFAE               ; AF9A
    LDA #$00                    ; AF9C
    STA PlayerDirY              ; AF9E
    LDA WorkWord                ; AFA1
    SEC                         ; AFA4
    SBC PlayerSpeedY            ; AFA5
    STA PlayerSpeedY            ; AFA8
    JMP B1DD_AFB8               ; AFAB
B1DD_AFAE:
    LDA PlayerSpeedY            ; AFAE
    SEC                         ; AFB1
    SBC WorkWord                ; AFB2
    STA PlayerSpeedY            ; AFB5
B1DD_AFB8:
    RTS                         ; AFB8
PushPlayerUp:
; adds A to the Y speed $062A upward ($062B = 1), turning it round if needed
    STA WorkWord                ; AFB9
    LDA PlayerDirY              ; AFBC
    CMP #$01                    ; AFBF
    BEQ B1DD_AFEA               ; AFC1
    LDA WorkWord                ; AFC3
    CMP PlayerSpeedY            ; AFC6
    BCC B1DD_AFDD               ; AFC9
    LDA #$01                    ; AFCB
    STA PlayerDirY              ; AFCD
    LDA WorkWord                ; AFD0
    SEC                         ; AFD3
    SBC PlayerSpeedY            ; AFD4
    STA PlayerSpeedY            ; AFD7
    JMP B1DD_AFF8               ; AFDA
B1DD_AFDD:
    LDA PlayerSpeedY            ; AFDD
    SEC                         ; AFE0
    SBC WorkWord                ; AFE1
    STA PlayerSpeedY            ; AFE4
    JMP B1DD_AFF8               ; AFE7
B1DD_AFEA:
    LDA WorkWord                ; AFEA
    CLC                         ; AFED
    ADC PlayerSpeedY            ; AFEE
    CMP #$78                    ; AFF1
    BCC B1DD_AFF5               ; AFF3
B1DD_AFF5:
    STA PlayerSpeedY            ; AFF5
B1DD_AFF8:
    RTS                         ; AFF8
SpeedToPixelStep:
; A = speed (0-$78): A = pixels to move this frame, speed / 30 with the remainder spread over frames by $0600
    STA SpeedWork               ; AFF9
    CMP #$00                    ; AFFC
    BNE B1DD_B003               ; AFFE
    JMP B1DD_B14E               ; B000
B1DD_B003:
    LDA #$78                    ; B003
    LSR A                       ; B005
    LSR A                       ; B006
    STA DivWork                 ; B007
    LDA #$00                    ; B00A
    STA Remainder               ; B00C
    LDY #$10                    ; B00F
    CLC                         ; B011
    ROL SpeedWork               ; B012
    ROL SpeedWork+1             ; B015
B1DD_B018:
    ROL Remainder               ; B018
    BCS B1DD_B025               ; B01B
    LDA Remainder               ; B01D
    CMP DivWork                 ; B020
    BCC B1DD_B02F               ; B023
B1DD_B025:
    LDA Remainder               ; B025
    SBC DivWork                 ; B028
    STA Remainder               ; B02B
    SEC                         ; B02E
B1DD_B02F:
    ROL SpeedWork               ; B02F
    ROL SpeedWork+1             ; B032
    DEY                         ; B035
    BNE B1DD_B018               ; B036
    LDA Remainder               ; B038
    CMP #$0F                    ; B03B
    BCC B1DD_B042               ; B03D
    JMP B1DD_B045               ; B03F
B1DD_B042:
    JMP B1DD_B0CE               ; B042
B1DD_B045:
    LDA #$1E                    ; B045
    CLC                         ; B047
    SBC Remainder               ; B048
    STA DivWork                 ; B04B
    LDA Remainder               ; B04E
    STA WorkWord                ; B051
    LDA #$00                    ; B054
    STA DivRemainder            ; B056
    LDY #$10                    ; B059
    CLC                         ; B05B
    ROL WorkWord                ; B05C
    ROL WorkWord+1              ; B05F
B1DD_B062:
    ROL DivRemainder            ; B062
    BCS B1DD_B06F               ; B065
    LDA DivRemainder            ; B067
    CMP DivWork                 ; B06A
    BCC B1DD_B079               ; B06D
B1DD_B06F:
    LDA DivRemainder            ; B06F
    SBC DivWork                 ; B072
    STA DivRemainder            ; B075
    SEC                         ; B078
B1DD_B079:
    ROL WorkWord                ; B079
    ROL WorkWord+1              ; B07C
    DEY                         ; B07F
    BNE B1DD_B062               ; B080
    CLC                         ; B082
    INC WorkWord                ; B083
    LDA FrameCount              ; B086
    STA DivRemainder            ; B089
    LDA #$00                    ; B08C
    STA Remainder               ; B08E
    LDY #$10                    ; B091
    CLC                         ; B093
    ROL DivRemainder            ; B094
    ROL DivRemainder+1          ; B097
B1DD_B09A:
    ROL Remainder               ; B09A
    BCS B1DD_B0A7               ; B09D
    LDA Remainder               ; B09F
    CMP WorkWord                ; B0A2
    BCC B1DD_B0B1               ; B0A5
B1DD_B0A7:
    LDA Remainder               ; B0A7
    SBC WorkWord                ; B0AA
    STA Remainder               ; B0AD
    SEC                         ; B0B0
B1DD_B0B1:
    ROL DivRemainder            ; B0B1
    ROL DivRemainder+1          ; B0B4
    DEY                         ; B0B7
    BNE B1DD_B09A               ; B0B8
    LDA Remainder               ; B0BA
    CMP #$00                    ; B0BD
    BEQ B1DD_B0C4               ; B0BF
    JMP B1DD_B0C7               ; B0C1
B1DD_B0C4:
    JMP B1DD_B14E               ; B0C4
B1DD_B0C7:
    CLC                         ; B0C7
    INC SpeedWork               ; B0C8
    JMP B1DD_B14E               ; B0CB
B1DD_B0CE:
    LDA #$1E                    ; B0CE
    CLC                         ; B0D0
    SBC Remainder               ; B0D1
    STA DivWork                 ; B0D4
    LDA Remainder               ; B0D7
    STA WorkWord                ; B0DA
    LDA #$00                    ; B0DD
    STA DivRemainder            ; B0DF
    LDY #$10                    ; B0E2
    CLC                         ; B0E4
    ROL DivWork                 ; B0E5
    ROL DivWork+1               ; B0E8
B1DD_B0EB:
    ROL DivRemainder            ; B0EB
    BCS B1DD_B0F8               ; B0EE
    LDA DivRemainder            ; B0F0
    CMP WorkWord                ; B0F3
    BCC B1DD_B102               ; B0F6
B1DD_B0F8:
    LDA DivRemainder            ; B0F8
    SBC WorkWord                ; B0FB
    STA DivRemainder            ; B0FE
    SEC                         ; B101
B1DD_B102:
    ROL DivWork                 ; B102
    ROL DivWork+1               ; B105
    DEY                         ; B108
    BNE B1DD_B0EB               ; B109
    CLC                         ; B10B
    INC WorkWord                ; B10C
    LDA FrameCount              ; B10F
    STA DivRemainder            ; B112
    LDA #$00                    ; B115
    STA Remainder               ; B117
    LDY #$10                    ; B11A
    CLC                         ; B11C
    ROL DivRemainder            ; B11D
    ROL DivRemainder+1          ; B120
B1DD_B123:
    ROL Remainder               ; B123
    BCS B1DD_B130               ; B126
    LDA Remainder               ; B128
    CMP WorkWord                ; B12B
    BCC B1DD_B13A               ; B12E
B1DD_B130:
    LDA Remainder               ; B130
    SBC WorkWord                ; B133
    STA Remainder               ; B136
    SEC                         ; B139
B1DD_B13A:
    ROL DivRemainder            ; B13A
    ROL DivRemainder+1          ; B13D
    DEY                         ; B140
    BNE B1DD_B123               ; B141
    LDA Remainder               ; B143
    CMP #$00                    ; B146
    BNE B1DD_B14E               ; B148
    CLC                         ; B14A
    INC SpeedWork               ; B14B
B1DD_B14E:
    LDA SpeedWork               ; B14E
    RTS                         ; B151
AddScore:
; adds A to the 24-bit score $0620-$0622, then DrawScore
    STA WorkWord                ; B152
    CLC                         ; B155
    LDA Score                   ; B156
    ADC WorkWord                ; B159
    STA Score                   ; B15C
    LDA #$00                    ; B15F
    ADC Score+1                 ; B161
    STA Score+1                 ; B164
    LDA #$00                    ; B167
    ADC Score+2                 ; B169
    STA Score+2                 ; B16C
    JSR DrawScore               ; B16F
    RTS                         ; B172
UpdateRemovalEffects:
; list $0D9F (timer $0DA3, X $0DA7, Y $0DAB, added where an entry is removed): sprite from $B28B by timer; every 16 frames counts the timer down and drops finished ones
    LDA RemovalCount            ; B173
    CMP #$00                    ; B176
    BNE B1DD_B17D               ; B178
    JMP B1DD_B256               ; B17A
B1DD_B17D:
    LDA #$FF                    ; B17D
    STA WalkIndex               ; B17F
    LDA FrameCount              ; B182
    AND #$0F                    ; B185
    CMP #$00                    ; B187
    BEQ B1DD_B1CE               ; B189
B1DD_B18B:
    CLC                         ; B18B
    INC WalkIndex               ; B18C
    LDX WalkIndex               ; B18F
    LDA RemovalTimer,X          ; B192
    STA WorkWord                ; B195
    LDA #$04                    ; B198
    SEC                         ; B19A
    SBC WorkWord                ; B19B
    TAX                         ; B19E
    LDA B1DD_B28B,X             ; B19F
    STA WorkWord                ; B1A2
    LDX WalkIndex               ; B1A5
    LDA RemovalX,X              ; B1A8
    STA Work2                   ; B1AB
    LDA RemovalY,X              ; B1AE
    STA ArgX                    ; B1B1
    LDA WorkWord                ; B1B4
    LDX Work2                   ; B1B7
    LDY ArgX                    ; B1BA
    JSR DrawSpriteAt            ; B1BD
    LDA WalkIndex               ; B1C0
    CLC                         ; B1C3
    ADC #$01                    ; B1C4
    CMP RemovalCount            ; B1C6
    BCC B1DD_B18B               ; B1C9
    JMP B1DD_B256               ; B1CB
B1DD_B1CE:
    CLC                         ; B1CE
    INC WalkIndex               ; B1CF
    LDX WalkIndex               ; B1D2
    LDA RemovalTimer,X          ; B1D5
    CMP #$00                    ; B1D8
    BEQ B1DD_B21E               ; B1DA
    SEC                         ; B1DC
    SBC #$01                    ; B1DD
    LDX WalkIndex               ; B1DF
    STA RemovalTimer,X          ; B1E2
    STA DivRemainder            ; B1E5
    LDA #$04                    ; B1E8
    SEC                         ; B1EA
    SBC DivRemainder            ; B1EB
    TAX                         ; B1EE
    LDA B1DD_B28B,X             ; B1EF
    STA DivRemainder            ; B1F2
    LDX WalkIndex               ; B1F5
    LDA RemovalX,X              ; B1F8
    STA Work2                   ; B1FB
    LDA RemovalY,X              ; B1FE
    STA ArgX                    ; B201
    LDA DivRemainder            ; B204
    LDX Work2                   ; B207
    LDY ArgX                    ; B20A
    JSR DrawSpriteAt            ; B20D
B1DD_B210:
    LDA WalkIndex               ; B210
    CLC                         ; B213
    ADC #$01                    ; B214
    CMP RemovalCount            ; B216
    BCC B1DD_B1CE               ; B219
    JMP B1DD_B256               ; B21B
B1DD_B21E:
    CLC                         ; B21E
    DEC RemovalCount            ; B21F
    LDA WalkIndex               ; B222
    STA LoopIndex               ; B225
B1DD_B228:
    LDA LoopIndex               ; B228
    STA WorkWord                ; B22B
    CLC                         ; B22E
    INC LoopIndex               ; B22F
    LDX LoopIndex               ; B232
    LDA RemovalTimer,X          ; B235
    DEX                         ; B238
    STA RemovalTimer,X          ; B239
    INX                         ; B23C
    LDA RemovalX,X              ; B23D
    DEX                         ; B240
    STA RemovalX,X              ; B241
    INX                         ; B244
    LDA RemovalY,X              ; B245
    DEX                         ; B248
    STA RemovalY,X              ; B249
    LDA LoopIndex               ; B24C
    CMP #$04                    ; B24F
    BEQ B1DD_B210               ; B251
    JMP B1DD_B228               ; B253
B1DD_B256:
    RTS                         ; B256
B1DD_B257:
; data region $3BB257-$3BB257 (table): bank 1DD $B257: entry 0 ($02) of the 16-byte sprite number table at $B257, read by LDA $B257,X at $A974 with X = FrameCount AND #$06 (AND at $A971: 0, 2, 4 or 6), and by LDA $B257,X at $A9DD and $C1D4 and LDA $B257,Y at $C1F4 with other indexes: X = 0 at $A974 reads this entry (entries 1-15 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $B256 sets it too; the bytes after it are read in the recordings
    .byte $02,$03,$06,$07,$00,$01,$04,$05,$32,$33,$36,$37,$30,$31,$34,$35
B1DD_B267:
    .byte $08,$13
; data region $3BB269-$3BB272 (unused): entries 2-11 of the sprite number table $B267 (12 bytes): its only readers, LDA $B267,X at $A936 and $A94E, use X = 1 and X = 0
    .byte $09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12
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
