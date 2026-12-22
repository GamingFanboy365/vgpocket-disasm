; Grow and Mow -- bank $1B3, file $366000-$367FFF, CPU $A000-$BFFF
; code 2848 bytes, CPU data 1216, graphics 0, untouched 4240
.segment "BANK_1B3"

; data region $366000-$366000 (unused): bank 1B3 $A000: bank ID byte, the bank's offset in the module in 4 KB units ($06; bank 1B5 holds $0A at $8000, 1B7 $0E at $E000); nothing reads it; the object type table follows at $A001
    .byte $06
B1B3_A001:
    .addr B1B3_A00B             ; A001
    .addr B1B3_A178             ; A003
    .addr B1B3_A218             ; A005
    .addr B1B3_A2BA             ; A007
    .addr B1B3_A348             ; A009
B1B3_A00B:
    .addr B1B3_A00D             ; A00B
B1B3_A00D:
    .addr B1B3_A00F             ; A00D
B1B3_A00F:
    .addr B1B3_A013             ; A00F
    .addr B1B3_A145             ; A011
B1B3_A013:
    .addr B1B3_A023             ; A013
    .byte $10,$02,$00,$00,$00,$00
B1B3_A01B:
    .byte $00,$01
B1B3_A01D:
    .byte $02,$03
B1B3_A01F:
    .byte $06,$07
B1B3_A021:
    .byte $04,$05
B1B3_A023:
    LDA MowerRow                ; A023
    STA TargetRow               ; A026
    LDA MowerColumn             ; A029
    STA TargetColumn            ; A02C
    LDA StepProgress            ; A02F
    CMP #$0F                    ; A032
    BCS B1B3_A039               ; A034
    JMP ContinueStep            ; A036
B1B3_A039:
    LDA PauseState              ; A039
    BEQ B1B3_A05F               ; A03B
    LDA $5000                   ; A03D
    LDA ObjAnimListHi,X         ; A040
    STA SavedAnimListHi         ; A043
    LDA ObjAnimListLo,X         ; A046
    STA SavedAnimListLo         ; A049
    LDA ObjAnimFrame,X          ; A04C
    LDA #$01                    ; A04F
    STA EVTAction,X             ; A051
    LDA EVTConvert,X            ; A054
    AND #$8F                    ; A057
    ORA #$90                    ; A059
    STA EVTConvert,X            ; A05B
    RTS                         ; A05E
B1B3_A05F:
    LDA SavedAnimFlag           ; A05F
    BEQ B1B3_A075               ; A062
    LDA SavedAnimListHi         ; A064
    STA ObjAnimListHi,X         ; A067
    LDA SavedAnimListLo         ; A06A
    STA ObjAnimListLo,X         ; A06D
    LDA #$00                    ; A070
    STA SavedAnimFlag           ; A072
B1B3_A075:
    JSR CheckLawnCleared        ; A075
    LDA $5010                   ; A078
    LDA PadHeld                 ; A07B
    AND #$08                    ; A07D
    BEQ B1B3_A0B0               ; A07F
    DEC TargetRow               ; A081
    JSR MowTargetCell           ; A084
    LDA CellValue               ; A087
    BEQ B1B3_A0AC               ; A08A
    JSR StartStepUp             ; A08C
SetStepUpMotion:
; frame pointer $0A00/$0A10 = $A01B, StopObjectX, $0910 = 0, $0920/$0930 = $FF/$FF; after StartStepUp in the pad handler and by JMP from ContinueStep for direction 8
    LDA #<B1B3_A01B             ; A08F
    STA ObjAnimListLo,X         ; A091
    LDA #>B1B3_A01B             ; A094
    STA ObjAnimListHi,X         ; A096
    JSR StopObjectX             ; A099
    LDA #$00                    ; A09C
    STA ObjSpeedYFrac,X         ; A09E
    LDA #$FF                    ; A0A1
    STA ObjSpeedYLo,X           ; A0A3
    LDA #$FF                    ; A0A6
    STA ObjSpeedYHi,X           ; A0A8
    RTS                         ; A0AB
B1B3_A0AC:
    JSR StopObjectXY            ; A0AC
    RTS                         ; A0AF
B1B3_A0B0:
    LDA PadHeld                 ; A0B0
    AND #$04                    ; A0B2
    BEQ B1B3_A0E5               ; A0B4
    INC TargetRow               ; A0B6
    JSR MowTargetCell           ; A0B9
    LDA CellValue               ; A0BC
    BEQ B1B3_A0E1               ; A0BF
    JSR StartStepDown           ; A0C1
SetStepDownMotion:
; frame pointer = $A01D, StopObjectX, $0910 = 0, $0920/$0930 = 1/0; after StartStepDown and by JMP from ContinueStep for direction 4
    LDA #<B1B3_A01D             ; A0C4
    STA ObjAnimListLo,X         ; A0C6
    LDA #>B1B3_A01D             ; A0C9
    STA ObjAnimListHi,X         ; A0CB
    JSR StopObjectX             ; A0CE
    LDA #$00                    ; A0D1
    STA ObjSpeedYFrac,X         ; A0D3
    LDA #$01                    ; A0D6
    STA ObjSpeedYLo,X           ; A0D8
    LDA #$00                    ; A0DB
    STA ObjSpeedYHi,X           ; A0DD
    RTS                         ; A0E0
B1B3_A0E1:
    JSR StopObjectXY            ; A0E1
    RTS                         ; A0E4
B1B3_A0E5:
    LDA PadHeld                 ; A0E5
    AND #$02                    ; A0E7
    BEQ B1B3_A115               ; A0E9
    DEC TargetColumn            ; A0EB
    JSR MowTargetCell           ; A0EE
    LDA CellValue               ; A0F1
    BEQ B1B3_A111               ; A0F4
    JSR StartStepLeft           ; A0F6
SetStepLeftMotion:
; frame pointer = $A01F, StopObjectY, $0950/$0960 = $FF/$FF; after StartStepLeft and by JMP from ContinueStep for direction 2
    LDA #<B1B3_A01F             ; A0F9
    STA ObjAnimListLo,X         ; A0FB
    LDA #>B1B3_A01F             ; A0FE
B1B3_A100:
    STA ObjAnimListHi,X         ; A100
    JSR StopObjectY             ; A103
    LDA #$FF                    ; A106
    STA ObjSpeedXLo,X           ; A108
    LDA #$FF                    ; A10B
    STA ObjSpeedXHi,X           ; A10D
    RTS                         ; A110
B1B3_A111:
    JSR StopObjectXY            ; A111
    RTS                         ; A114
B1B3_A115:
    LDA PadHeld                 ; A115
    AND #$01                    ; A117
    BEQ B1B3_A141               ; A119
    INC TargetColumn            ; A11B
    JSR MowTargetCell           ; A11E
    LDA CellValue               ; A121
    BEQ B1B3_A141               ; A124
    JSR StartStepRight          ; A126
SetStepRightMotion:
; frame pointer = $A021, StopObjectY, $0950/$0960 = 1/0; after StartStepRight and by JMP from ContinueStep for direction 1
    LDA #<B1B3_A021             ; A129
    STA ObjAnimListLo,X         ; A12B
    LDA #>B1B3_A021             ; A12E
    STA ObjAnimListHi,X         ; A130
    JSR StopObjectY             ; A133
    LDA #$01                    ; A136
    STA ObjSpeedXLo,X           ; A138
    LDA #$00                    ; A13B
    STA ObjSpeedXHi,X           ; A13D
    RTS                         ; A140
B1B3_A141:
    JSR StopObjectXY            ; A141
    RTS                         ; A144
B1B3_A145:
; data region $366145-$366145 (table): bank 1B3 $A145: first byte of the action record of action 1 of object type 0 (low byte of its handler word $A14F); it is reached through the word $A145 at $A011 and read by LDA ($04),Y at $E9A7 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A144 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A14F             ; A145
    .byte $10,$02,$00,$00,$00,$00,$FF
; data region $36614E-$36614E (table): bank 1B3 $A14E: frame 1 ($FF) of the 2-frame list of type 0's action record $A145 (the paused mower), read by EVTActFun (LDA ($04),Y at $EA61/$EA8A, Y = ObjAnimFrame): type 0's action-0 handler $A023, standing with PauseState set, enters action 1 at $A04F-$A05B with EVTConvert bit 4 set (ORA #$90), so EVTCVTFun keeps the frame index (0 or 1) of the standing 2-frame animation of action 0 ($E9E0 skips the reset), then stores EVTConvert $40 ($E9FF) and the list animates on while the pause lasts; not reached in recorded play
    .byte $FF
B1B3_A14F:
    LDA ObjFlags,X              ; A14F
    ORA #$10                    ; A152
    STA ObjFlags,X              ; A154
    LDA PauseState              ; A157
    BNE B1B3_A177               ; A159
    LDA $5100                   ; A15B
    LDA #$01                    ; A15E
    STA SavedAnimFlag           ; A160
    LDA #$FF                    ; A163
    STA ObjFrame,X              ; A165
    LDA #$00                    ; A168
    STA EVTAction,X             ; A16A
    LDA EVTConvert,X            ; A16D
    AND #$8F                    ; A170
    ORA #$90                    ; A172
    STA EVTConvert,X            ; A174
B1B3_A177:
    RTS                         ; A177
B1B3_A178:
; data region $366178-$366178 (table): bank 1B3 $A178: first byte of the table of object type 1 (low byte of its first word, the list for animation set 0); it is reached through the word $A178 at $A003 and read by LDA ($02),Y at $E975 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A177 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A17A             ; A178
B1B3_A17A:
    .addr B1B3_A17C             ; A17A
B1B3_A17C:
    .addr B1B3_A180             ; A17C
    .addr B1B3_A1FA             ; A17E
B1B3_A180:
    .addr B1B3_A190             ; A180
    .byte $10,$02,$00,$00,$00,$00
B1B3_A188:
    .byte $0C
; data region $366189-$366189 (unused): bank 1B3 $A189: frame 1 ($0D) of the 2-frame list $A188 of type 1's action record $A180 (mower overlay, ticks $10): action 0 is entered with EVTConvert bit 4 clear (ORA #$80 at $A1A1/$A212 and the spawn's $80), so frame and tick restart at 0, and it lasts only while StepProgress is below 5 ($A193); StepProgress starts at 0 (StartStep*) and goes up by one every frame (ContinueStep from type 0's handler $A023, run in the same main-loop pass as the animation, AllEVTActFunBanked $F9A3), so the 16 ticks for frame 1 are never reached
    .byte $0D
B1B3_A18A:
    .byte $0E
; data region $36618B-$36618B (unused): bank 1B3 $A18B: frame 1 ($0F) of type 1's 2-frame list $A18A (ObjAnimList set at $A1CD for Down), never reached for the same reason (see $366189)
    .byte $0F
B1B3_A18C:
    .byte $12
; data region $36618D-$36618D (unused): bank 1B3 $A18D: frame 1 ($13) of type 1's 2-frame list $A18C (set at $A1DE for Left), never reached (see $366189)
    .byte $13
B1B3_A18E:
    .byte $10
; data region $36618F-$36618F (unused): bank 1B3 $A18F: frame 1 ($11) of type 1's 2-frame list $A18E (set at $A1EF for Right), never reached (see $366189)
    .byte $11
B1B3_A190:
    LDA StepProgress            ; A190
    CMP #$05                    ; A193
    BCC B1B3_A1A7               ; A195
    LDA #$01                    ; A197
    STA EVTAction,X             ; A199
    LDA EVTConvert,X            ; A19C
    AND #$8F                    ; A19F
    ORA #$80                    ; A1A1
    STA EVTConvert,X            ; A1A3
    RTS                         ; A1A6
B1B3_A1A7:
    LDY #$00                    ; A1A7
    LDA EVTYPosiL,Y             ; A1A9
    STA EVTYPosiL,X             ; A1AC
    LDA EVTXPosiL,Y             ; A1AF
    STA EVTXPosiL,X             ; A1B2
    LDA StepDirection           ; A1B5
    AND #$08                    ; A1B8
    BEQ B1B3_A1C7               ; A1BA
    LDA #<B1B3_A188             ; A1BC
    STA ObjAnimListLo,X         ; A1BE
    LDA #>B1B3_A188             ; A1C1
    STA ObjAnimListHi,X         ; A1C3
    RTS                         ; A1C6
B1B3_A1C7:
    LDA PadHeld                 ; A1C7
    AND #$04                    ; A1C9
    BEQ B1B3_A1D8               ; A1CB
    LDA #<B1B3_A18A             ; A1CD
    STA ObjAnimListLo,X         ; A1CF
    LDA #>B1B3_A18A             ; A1D2
    STA ObjAnimListHi,X         ; A1D4
    RTS                         ; A1D7
B1B3_A1D8:
    LDA PadHeld                 ; A1D8
    AND #$02                    ; A1DA
    BEQ B1B3_A1E9               ; A1DC
    LDA #<B1B3_A18C             ; A1DE
    STA ObjAnimListLo,X         ; A1E0
    LDA #>B1B3_A18C             ; A1E3
    STA ObjAnimListHi,X         ; A1E5
    RTS                         ; A1E8
B1B3_A1E9:
    LDA PadHeld                 ; A1E9
    AND #$01                    ; A1EB
    BEQ B1B3_A1F9               ; A1ED
    LDA #<B1B3_A18E             ; A1EF
    STA ObjAnimListLo,X         ; A1F1
    LDA #>B1B3_A18E             ; A1F4
    STA ObjAnimListHi,X         ; A1F6
B1B3_A1F9:
    RTS                         ; A1F9
B1B3_A1FA:
; data region $3661FA-$3661FA (table): bank 1B3 $A1FA: first byte of the action record of action 1 of object type 1 (low byte of its handler word $A203); it is reached through the word $A1FA at $A17E and read by LDA ($04),Y at $E9A7 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A1F9 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A203             ; A1FA
    .byte $10,$01,$00,$00,$00,$00,$FF
B1B3_A203:
    LDA StepProgress            ; A203
    BNE B1B3_A217               ; A206
    LDA #$00                    ; A208
    STA EVTAction,X             ; A20A
    LDA EVTConvert,X            ; A20D
    AND #$8F                    ; A210
    ORA #$80                    ; A212
    STA EVTConvert,X            ; A214
B1B3_A217:
    RTS                         ; A217
B1B3_A218:
; data region $366218-$366218 (table): bank 1B3 $A218: first byte of the table of object type 2 (low byte of its first word, the list for animation set 0); it is reached through the word $A218 at $A005 and read by LDA ($02),Y at $E975 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A217 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A21A             ; A218
B1B3_A21A:
    .addr B1B3_A21C             ; A21A
B1B3_A21C:
    .addr B1B3_A220             ; A21C
    .addr B1B3_A27E             ; A21E
B1B3_A220:
    .addr B1B3_A229             ; A220
    .byte $10,$01,$00,$00,$00,$00,$FF
B1B3_A229:
    INC RegrowTimerLo           ; A229
    LDA RegrowTimerLo           ; A22C
    CMP #$F0                    ; A22F
    BCC B1B3_A27D               ; A231
    INC RegrowTimerHi           ; A233
    LDA RegrowTimerHi           ; A236
    CMP RegrowDelay             ; A239
    BCC B1B3_A27D               ; A23C
    LDA #$00                    ; A23E
    STA RegrowTimerLo           ; A240
    STA RegrowTimerHi           ; A243
    JSR RandomRow1to13          ; A246
    LDA RandomSeed              ; A249
    AND #$0F                    ; A24B
    STA RegrowRow               ; A24D
    STA RegrowStartRow          ; A250
    JSR RandomRow1to13          ; A253
    LDA RandomSeed              ; A256
    AND #$0F                    ; A258
    STA RegrowColumn            ; A25A
    ASL A                       ; A25D
    ASL A                       ; A25E
    ASL A                       ; A25F
    ASL A                       ; A260
    STA EVTXPosiL,X             ; A261
    LDA #$00                    ; A264
    STA RegrowSearchUp          ; A266
    LDA #$F0                    ; A269
    STA EVTYPosiL,X             ; A26B
    LDA #$01                    ; A26E
    STA EVTAction,X             ; A270
    LDA EVTConvert,X            ; A273
    AND #$8F                    ; A276
    ORA #$80                    ; A278
    STA EVTConvert,X            ; A27A
B1B3_A27D:
    RTS                         ; A27D
B1B3_A27E:
; data region $36627E-$36627E (table): bank 1B3 $A27E: first byte of the action record of action 1 of object type 2 (low byte of its handler word $A288); it is reached through the word $A27E at $A21E and read by LDA ($04),Y at $E9A7 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A27D sets it too; the bytes after it are read in the recordings
    .addr B1B3_A288             ; A27E
    .byte $10,$02,$00,$00,$00,$00,$09,$0A
B1B3_A288:
    LDA EVTYPosiL,X             ; A288
    CMP #$20                    ; A28B
    BCC B1B3_A29F               ; A28D
    LDA #$00                    ; A28F
    STA ObjSpeedYFrac,X         ; A291
    LDA #$FD                    ; A294
    STA ObjSpeedYLo,X           ; A296
    LDA #$FF                    ; A299
    STA ObjSpeedYHi,X           ; A29B
    RTS                         ; A29E
B1B3_A29F:
    JSR RegrowCellInColumn      ; A29F
    JSR StopObjectY             ; A2A2
    LDA #$01                    ; A2A5
    STA RegrowArrived           ; A2A7
    LDA #$00                    ; A2AA
    STA EVTAction,X             ; A2AC
    LDA EVTConvert,X            ; A2AF
    AND #$8F                    ; A2B2
    ORA #$80                    ; A2B4
    STA EVTConvert,X            ; A2B6
    RTS                         ; A2B9
B1B3_A2BA:
; data region $3662BA-$3662BA (table): bank 1B3 $A2BA: first byte of the table of object type 3 (low byte of its first word, the list for animation set 0); it is reached through the word $A2BA at $A007 and read by LDA ($02),Y at $E975 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A2B9 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A2BC             ; A2BA
B1B3_A2BC:
    .addr B1B3_A2BE             ; A2BC
B1B3_A2BE:
    .addr B1B3_A2C2             ; A2BE
    .addr B1B3_A2FE             ; A2C0
B1B3_A2C2:
    .addr B1B3_A2CB             ; A2C2
    .byte $10,$01,$00,$00,$00,$00,$FF
B1B3_A2CB:
    LDA LawnCleared             ; A2CB
    BNE B1B3_A2FD               ; A2CE
    LDA RegrowArrived           ; A2D0
    BEQ B1B3_A2FD               ; A2D3
    LDA RegrowFound             ; A2D5
    BEQ B1B3_A2FD               ; A2D8
    LDA RegrowColumn            ; A2DA
    ASL A                       ; A2DD
    ASL A                       ; A2DE
    ASL A                       ; A2DF
    ASL A                       ; A2E0
    STA EVTXPosiL,X             ; A2E1
    LDA RegrowRow               ; A2E4
    ASL A                       ; A2E7
    ASL A                       ; A2E8
    ASL A                       ; A2E9
    ASL A                       ; A2EA
    STA EVTYPosiL,X             ; A2EB
    LDA #$01                    ; A2EE
    STA EVTAction,X             ; A2F0
    LDA EVTConvert,X            ; A2F3
    AND #$8F                    ; A2F6
    ORA #$80                    ; A2F8
    STA EVTConvert,X            ; A2FA
B1B3_A2FD:
    RTS                         ; A2FD
B1B3_A2FE:
; data region $3662FE-$3662FE (table): bank 1B3 $A2FE: first byte of the action record of action 1 of object type 3 (low byte of its handler word $A308); it is reached through the word $A2FE at $A2C0 and read by LDA ($04),Y at $E9A7 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A2FD sets it too; the bytes after it are read in the recordings
    .addr B1B3_A308             ; A2FE
    .byte $10,$02,$00,$00,$00,$00,$FF,$08
B1B3_A308:
    LDA LawnCleared             ; A308
    BNE B1B3_A338               ; A30B
    INC WaitCounter             ; A30D
    LDA WaitCounter             ; A310
    CMP #$20                    ; A313
    BCC B1B3_A347               ; A315
    LDA #$00                    ; A317
    STA RegrowArrived           ; A319
    STA WaitCounter             ; A31C
    LDA RegrowRow               ; A31F
    STA CellRow                 ; A322
    LDA RegrowColumn            ; A325
    STA CellColumn              ; A328
    LDA #$24                    ; A32B
    STA CellTile                ; A32D
    JSR DrawLawnCell            ; A330
    LDA #$12                    ; A333
    STA SndRequest              ; A335
B1B3_A338:
    LDA #$00                    ; A338
    STA EVTAction,X             ; A33A
    LDA EVTConvert,X            ; A33D
    AND #$8F                    ; A340
    ORA #$80                    ; A342
    STA EVTConvert,X            ; A344
B1B3_A347:
    RTS                         ; A347
B1B3_A348:
; data region $366348-$366348 (table): bank 1B3 $A348: first byte of the table of object type 4 (low byte of its first word, the list for animation set 0); it is reached through the word $A348 at $A009 and read by LDA ($02),Y at $E975 (Y = 0) in EVTCVTFun (bank 1B7) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A347 sets it too; the bytes after it are read in the recordings
    .addr B1B3_A34A             ; A348
B1B3_A34A:
    .addr B1B3_A34C             ; A34A
B1B3_A34C:
    .addr B1B3_A34E             ; A34C
B1B3_A34E:
    .addr B1B3_A357             ; A34E
    .byte $10,$01,$00,$00,$00,$00,$0B
B1B3_A357:
    LDA PauseState              ; A357
    BNE B1B3_A35F               ; A359
    JSR ClearObject             ; A35B
    RTS                         ; A35E
B1B3_A35F:
    LDA #$80                    ; A35F
    STA EVTSpeed,X              ; A361
    LDA #$88                    ; A364
    STA EVTDispY,X              ; A366
    LDA #$80                    ; A369
    STA EVTDispX,X              ; A36B
    LDA ObjFrame,X              ; A36E
    CMP #$FF                    ; A371
    BEQ B1B3_A379               ; A373
    LDA #$80                    ; A375
    STA PauseState              ; A377
B1B3_A379:
    RTS                         ; A379
MowTargetCell:
; MowOrRegrowCell for the cell the mover is heading to (row $0570, column $0572)
    LDA TargetRow               ; A37A
    STA CellRow                 ; A37D
    LDA TargetColumn            ; A380
    STA CellColumn              ; A383
    JSR MowOrRegrowCell         ; A386
    RTS                         ; A389
MowOrRegrowCell:
; cell ($0573 row * 16 + $0574) of the grid at $0600 -> $0577; with $058F set a nonzero cell becomes 2, and a 1 adds a point (AddScore1, DrawScore); with $058F clear a 2 becomes 1
    LDA CellRow                 ; A38A
    BEQ B1B3_A3A6               ; A38D
    LDA CellOffset              ; A38F
    CLC                         ; A392
    ADC #$10                    ; A393
    STA CellOffset              ; A395
    LDA CellOffset+1            ; A398
    ADC #$00                    ; A39B
    STA CellOffset+1            ; A39D
    DEC CellRow                 ; A3A0
    JMP MowOrRegrowCell         ; A3A3
B1B3_A3A6:
    LDA CellOffset              ; A3A6
    CLC                         ; A3A9
    ADC CellColumn              ; A3AA
    STA CellOffset              ; A3AD
    LDA CellOffset+1            ; A3B0
    ADC #$00                    ; A3B3
    STA CellOffset+1            ; A3B5
    LDA CellOffset              ; A3B8
    CLC                         ; A3BB
    ADC #$00                    ; A3BC
    STA $00                     ; A3BE
    LDA CellOffset+1            ; A3C0
    ADC #$06                    ; A3C3
    STA $01                     ; A3C5
    LDY #$00                    ; A3C7
    LDA ($00),Y                 ; A3C9
    STA CellValue               ; A3CB
    LDA MowMode                 ; A3CE
    BEQ B1B3_A3EC               ; A3D1
    LDA CellValue               ; A3D3
    BEQ B1B3_A3F7               ; A3D6
    LDA #$02                    ; A3D8
    STA ($00),Y                 ; A3DA
    LDA CellValue               ; A3DC
    CMP #$01                    ; A3DF
    BNE B1B3_A3E9               ; A3E1
    JSR AddScore1               ; A3E3
    JSR DrawScore               ; A3E6
B1B3_A3E9:
    JMP B1B3_A3F7               ; A3E9
B1B3_A3EC:
    LDA CellValue               ; A3EC
    CMP #$02                    ; A3EF
    BNE B1B3_A3F7               ; A3F1
    LDA #$01                    ; A3F3
    STA ($00),Y                 ; A3F5
B1B3_A3F7:
    LDA #$00                    ; A3F7
    STA CellOffset+1            ; A3F9
    STA CellOffset              ; A3FC
    RTS                         ; A3FF
StopObjectXY:
; StopObjectY and StopObjectX
    JSR StopObjectY             ; A400
    JSR StopObjectX             ; A403
    RTS                         ; A406
ContinueStep:
; mid-step: at step 13 redraw the cell just left (DrawLawnCell with block 0), then keep the speed of direction $0579 and count $0578 up
    LDA StepProgress            ; A407
    CMP #$0D                    ; A40A
    BNE B1B3_A422               ; A40C
    LDA MowerRow                ; A40E
    STA CellRow                 ; A411
    LDA MowerColumn             ; A414
    STA CellColumn              ; A417
    LDA #$00                    ; A41A
    STA CellTile                ; A41C
    JSR DrawLawnCell            ; A41F
B1B3_A422:
    LDA StepDirection           ; A422
    AND #$08                    ; A425
    BEQ B1B3_A42F               ; A427
    INC StepProgress            ; A429
    JMP SetStepUpMotion         ; A42C
B1B3_A42F:
    LDA StepDirection           ; A42F
    AND #$04                    ; A432
    BEQ B1B3_A43C               ; A434
    INC StepProgress            ; A436
    JMP SetStepDownMotion       ; A439
B1B3_A43C:
    LDA StepDirection           ; A43C
    AND #$02                    ; A43F
    BEQ B1B3_A449               ; A441
    INC StepProgress            ; A443
    JMP SetStepLeftMotion       ; A446
B1B3_A449:
    LDA StepDirection           ; A449
    AND #$01                    ; A44C
    BEQ B1B3_A456               ; A44E
    INC StepProgress            ; A450
    JMP SetStepRightMotion      ; A453
B1B3_A456:
    RTS                         ; A456
StartStepUp:
; $0578 = 0, direction $0579 = 8 (Up), row $056F - 1
    LDA #$00                    ; A457
    STA StepProgress            ; A459
    LDA #$08                    ; A45C
    STA StepDirection           ; A45E
    DEC MowerRow                ; A461
    RTS                         ; A464
StartStepDown:
; $0578 = 0, direction $0579 = 4 (Down), row $056F + 1
    LDA #$00                    ; A465
    STA StepProgress            ; A467
    LDA #$04                    ; A46A
    STA StepDirection           ; A46C
    INC MowerRow                ; A46F
    RTS                         ; A472
StartStepLeft:
; $0578 = 0, direction $0579 = 2 (Left), column $0571 - 1
    LDA #$00                    ; A473
    STA StepProgress            ; A475
    LDA #$02                    ; A478
    STA StepDirection           ; A47A
    DEC MowerColumn             ; A47D
    RTS                         ; A480
StartStepRight:
; $0578 = 0, direction $0579 = 1 (Right), column $0571 + 1
    LDA #$00                    ; A481
    STA StepProgress            ; A483
    LDA #$01                    ; A486
    STA StepDirection           ; A488
    INC MowerColumn             ; A48B
    RTS                         ; A48E
DrawLawnCell:
; QueueScreenBlockX2 2x2 from stage-screen offset $0800 + $0590 to the cell's address (row table + column * 4)
    LDA CellRow                 ; A48F
    ASL A                       ; A492
    TAY                         ; A493
    LDA B1B3_A4C3,Y             ; A494
    STA $03                     ; A497
    LDA B1B3_A4C4,Y             ; A499
    STA $02                     ; A49C
    LDA CellColumn              ; A49E
    ASL A                       ; A4A1
    ASL A                       ; A4A2
    CLC                         ; A4A3
    ADC $02                     ; A4A4
    STA $02                     ; A4A6
    LDA $03                     ; A4A8
    ADC #$00                    ; A4AA
    STA $03                     ; A4AC
    LDA CellTile                ; A4AE
    STA $04                     ; A4B1
    LDA #$08                    ; A4B3
    STA $05                     ; A4B5
    LDA #$02                    ; A4B7
    STA $06                     ; A4B9
    LDA #$02                    ; A4BB
    STA $07                     ; A4BD
    JSR QueueScreenBlockX2      ; A4BF
    RTS                         ; A4C2
B1B3_A4C3:
; data region $3664C3-$3664C8 (unused): bank 1B3 $A4C3-$A4C8: entries 0-2 (rows 0-2) of DrawLawnCell's row address table (high, low byte pairs; LDA $A4C3,Y / $A4C4,Y at $A494/$A499, Y = CellRow * 2); its callers draw only lawn rows 3-13: ContinueStep $A40E (MowerRow) and the regrow object $A31F (RegrowRow of a cell found with value 2); MowerRow starts at 10 and moves only into nonzero cells, and rows 0-2 and 14 of all level grids ($ABAA, $AC9A, $AD8A, $E8 bytes copied to $0600) are 0, as is $06E8-$06FF (cleared by ProMain at $F8D0, never written); the read of $A4C3 in the recordings is the dummy read after the RTS at $A4C2
    .byte $00
B1B3_A4C4:
    .byte $00,$00,$80,$01,$00,$01,$80,$02,$00,$02,$80,$03,$00,$03,$80,$04
    .byte $00,$04,$80,$05,$00,$05,$80,$06,$00,$06,$80
; data region $3664DF-$3664E2 (unused): bank 1B3 $A4DF-$A4E2: entries 14-15 (rows 14-15) of DrawLawnCell's row address table $A4C3; only rows 3-13 are ever drawn (see $3664C3)
    .byte $07,$00,$07,$80
CheckLawnCleared:
; unless already set: scan the grid $0600-$06E1 for a cell of 1; none left -> $057D = 1, AddScore100, next level number ($057A, digits $057B/$057C)
    LDA LawnCleared             ; A4E3
    BNE B1B3_A522               ; A4E6
    LDA #$00                    ; A4E8
    STA LawnScanOffset          ; A4EA
    STA LawnScanOffset+1        ; A4ED
B1B3_A4F0:
    LDA LawnScanOffset          ; A4F0
    CLC                         ; A4F3
    ADC #$00                    ; A4F4
    STA $00                     ; A4F6
    LDA LawnScanOffset+1        ; A4F8
    ADC #$06                    ; A4FB
    STA $01                     ; A4FD
    LDY #$00                    ; A4FF
    LDA ($00),Y                 ; A501
    CMP #$01                    ; A503
    BEQ B1B3_A522               ; A505
    LDA LawnScanOffset          ; A507
    CLC                         ; A50A
    ADC #$01                    ; A50B
    STA LawnScanOffset          ; A50D
    LDA LawnScanOffset+1        ; A510
    ADC #$00                    ; A513
    STA LawnScanOffset+1        ; A515
    LDA LawnScanOffset          ; A518
    CMP #$E2                    ; A51B
    BCS B1B3_A523               ; A51D
    JMP B1B3_A4F0               ; A51F
B1B3_A522:
    RTS                         ; A522
B1B3_A523:
    LDA #$01                    ; A523
    STA LawnCleared             ; A525
    JSR AddScore100             ; A528
    INC Level                   ; A52B
    LDA LevelOnes               ; A52E
    CMP #$09                    ; A531
    BEQ B1B3_A539               ; A533
    INC LevelOnes               ; A535
    RTS                         ; A538
B1B3_A539:
    INC LevelTens               ; A539
    LDA #$00                    ; A53C
    STA LevelOnes               ; A53E
    RTS                         ; A541
RegrowCellInColumn:
; in column $058A from row $0589: look down to row 13, then up from row $058E to row 4, for a cell of 2 and turn it back to 1 (MowOrRegrowCell with $058F clear); $058B = 1 if one was found
    LDA RegrowRow               ; A542
    STA CellRow                 ; A545
    LDA RegrowColumn            ; A548
    STA CellColumn              ; A54B
    LDA #$00                    ; A54E
    STA MowMode                 ; A550
    JSR MowOrRegrowCell         ; A553
    LDA #$01                    ; A556
    STA MowMode                 ; A558
    LDA CellValue               ; A55B
    CMP #$02                    ; A55E
    BEQ B1B3_A58C               ; A560
    LDA RegrowSearchUp          ; A562
    BNE B1B3_A57F               ; A565
    LDA RegrowRow               ; A567
    CMP #$0D                    ; A56A
    BCS B1B3_A574               ; A56C
    INC RegrowRow               ; A56E
    JMP RegrowCellInColumn      ; A571
B1B3_A574:
    LDA RegrowStartRow          ; A574
    STA RegrowRow               ; A577
    LDA #$01                    ; A57A
    STA RegrowSearchUp          ; A57C
B1B3_A57F:
    LDA RegrowRow               ; A57F
    CMP #$04                    ; A582
    BCC B1B3_A592               ; A584
    DEC RegrowRow               ; A586
    JMP RegrowCellInColumn      ; A589
B1B3_A58C:
    LDA #$01                    ; A58C
    STA RegrowFound             ; A58E
    RTS                         ; A591
B1B3_A592:
    LDA #$00                    ; A592
    STA RegrowFound             ; A594
    RTS                         ; A597
RandomRow1to13:
; RandomNext until the low nibble of RandomSeed is 1-13
    JSR RandomNext              ; A598
    LDA RandomSeed              ; A59B
    AND #$0F                    ; A59D
    CMP #$01                    ; A59F
    BCC RandomRow1to13          ; A5A1
    CMP #$0E                    ; A5A3
    BCS RandomRow1to13          ; A5A5
    RTS                         ; A5A7
RunGameStates:
; JumpTableA on the low nibble of StateMajor ($40-$44): State40-State44; reached through the kernel state table
    LDA StateMajor              ; A5A8
    AND #$0F                    ; A5AA
    JSR JumpTableA              ; A5AC
    .word State40               ; A5AF
    .word State41               ; A5B1
    .word State42               ; A5B3
    .word State43               ; A5B5
; data region $3665B7-$3665B8 (unused): bank 1B3 $A5B7-$A5B8: entry 4 (State44, a lone RTS at $A682) of the JumpTableA table of the game's states $40-$44; the game only sets states $40-$43 (SetStateMajor with $40/$41/$42/$43 at $A6A0, $A5DB, $A64F, $A9B0, $A60E, $A9C0) and never $44, so it is never read
    .word State44               ; A5B7
State41:
    LDA PadPressed              ; A5B9
    AND #$80                    ; A5BB
    BEQ B1B3_A5E0               ; A5BD
    LDA #$12                    ; A5BF
    STA SndRequest              ; A5C1
    LDA #$00                    ; A5C4
    STA LevelTens               ; A5C6
    LDA #$03                    ; A5C9
    STA Lives                   ; A5CB
    LDA #$01                    ; A5CE
    STA Level                   ; A5D0
    STA LevelOnes               ; A5D3
    LDA #$00                    ; A5D6
    JSR SetScoreDigits          ; A5D8
    LDA #$42                    ; A5DB
    JSR SetStateMajor           ; A5DD
B1B3_A5E0:
    RTS                         ; A5E0
State42:
    LDA #$01                    ; A5E1
    STA StageNumber             ; A5E3
    JSR LoadStage               ; A5E5
    JSR ResetLevelVars          ; A5E8
    JSR LoadLevelSettings       ; A5EB
    JSR DrawLevelBlocks         ; A5EE
    JSR LoadLevelLawn           ; A5F1
    JSR DrawLives               ; A5F4
    JSR DrawScore               ; A5F7
    LDA #$00                    ; A5FA
    STA StageStartNametable     ; A5FC
    STA StageStartScrollY       ; A5FE
    STA StageStartScrollX       ; A600
    JSR SpawnMower              ; A602
    JSR SpawnType1Object        ; A605
    JSR SpawnType2Object        ; A608
    JSR SpawnType3Object        ; A60B
    LDA #$43                    ; A60E
    JSR SetStateMajor           ; A610
    RTS                         ; A613
State43:
    LDA LawnCleared             ; A614
    BNE B1B3_A62C               ; A617
    LDA ClockEnded              ; A619
    BNE B1B3_A65C               ; A61C
    LDA StepProgress            ; A61E
    CMP #$0F                    ; A621
    BCC B1B3_A628               ; A623
    JSR HandlePause             ; A625
B1B3_A628:
    JSR RunClock                ; A628
    RTS                         ; A62B
B1B3_A62C:
    JSR ClearAllObjects         ; A62C
    LDA Level                   ; A62F
    CMP #$0A                    ; A632
    BEQ B1B3_A655               ; A634
    LDA ClockEnded              ; A636
    BNE B1B3_A64F               ; A639
    LDA #$00                    ; A63B
    STA CellRow                 ; A63D
    LDA #$0D                    ; A640
    STA CellColumn              ; A642
    JSR DrawMessageBlock        ; A645
    JSR DrawScore               ; A648
    JSR RunClock                ; A64B
    RTS                         ; A64E
B1B3_A64F:
    LDA #$42                    ; A64F
    JSR SetStateMajor           ; A651
    RTS                         ; A654
B1B3_A655:
    JSR DrawEndingBlock         ; A655
    JSR WaitThenGoToTitle       ; A658
    RTS                         ; A65B
B1B3_A65C:
    JSR ClearAllObjects         ; A65C
    LDA Lives                   ; A65F
    BEQ B1B3_A678               ; A662
    JSR DrawLives               ; A664
    LDA #$80                    ; A667
    STA CellRow                 ; A669
    LDA #$0C                    ; A66C
    STA CellColumn              ; A66E
    JSR DrawMessageBlock        ; A671
    JSR WaitThenRestartLevel    ; A674
    RTS                         ; A677
B1B3_A678:
    JSR DrawLives               ; A678
    JSR DrawGameOverBlock       ; A67B
    JSR WaitThenReturnToMenu    ; A67E
    RTS                         ; A681
State44:
    RTS                         ; A682
State40:
    LDA #$A8                    ; A683
    STA PPUCTRL_Shadow          ; A685
    LDA PPUMASK_Shadow          ; A687
    ORA #$1E                    ; A689
    STA PPUMASK_Shadow          ; A68B
    LDA #$40                    ; A68D
    STA Reg2010_Shadow          ; A68F
    JSR ClearAllObjects         ; A691
    LDA #$00                    ; A694
    STA StageNumber             ; A696
    JSR LoadStage               ; A698
    LDA #$00                    ; A69B
    STA SndRequest              ; A69D
    LDA #$41                    ; A6A0
    JSR SetStateMajor           ; A6A2
    RTS                         ; A6A5
SpawnMower:
; record type 0 at Y $A8 X $88, cell row 10 column 8, into slot 0 (the pad-driven object that mows cells)
    LDA #$00                    ; A6A6
    STA SpawnType               ; A6A8
    LDA #$A8                    ; A6AB
    STA SpawnY                  ; A6AD
    LDA #$0A                    ; A6B0
    STA MowerRow                ; A6B2
    STA TargetRow               ; A6B5
    LDA #$00                    ; A6B8
    STA SpawnYHi                ; A6BA
    LDA #$88                    ; A6BD
    STA SpawnX                  ; A6BF
    LDA #$08                    ; A6C2
    STA MowerColumn             ; A6C4
    STA TargetColumn            ; A6C7
    LDA #$00                    ; A6CA
    STA SpawnXHi                ; A6CC
    LDA #$0A                    ; A6CF
    STA SpawnSpriteAttr         ; A6D1
    LDA #$01                    ; A6D4
    STA SpawnHitClass           ; A6D6
    JSR FillSpawnRecordDefaults ; A6D9
    JSR SpawnObjectSlot0        ; A6DC
    RTS                         ; A6DF
SpawnType1Object:
; record type 1 at the start position into slots 1-13
    LDA #$01                    ; A6E0
    STA SpawnType               ; A6E2
    LDA #$A8                    ; A6E5
    STA SpawnY                  ; A6E7
    LDA #$0A                    ; A6EA
    STA MowerRow                ; A6EC
    STA TargetRow               ; A6EF
    LDA #$00                    ; A6F2
    STA SpawnYHi                ; A6F4
    LDA #$88                    ; A6F7
    STA SpawnX                  ; A6F9
    LDA #$08                    ; A6FC
    STA MowerColumn             ; A6FE
    STA TargetColumn            ; A701
    LDA #$00                    ; A704
    STA SpawnXHi                ; A706
    LDA #$2A                    ; A709
    STA SpawnSpriteAttr         ; A70B
    JSR FillSpawnRecordDefaults ; A70E
    JSR SpawnObjectSlots1to13   ; A711
    RTS                         ; A714
SpawnType2Object:
; record type 2, Y $FF, into slots 1-13
    LDA #$02                    ; A715
    STA SpawnType               ; A717
    LDA #$FF                    ; A71A
    STA SpawnY                  ; A71C
    LDA #$00                    ; A71F
    STA SpawnYHi                ; A721
    STA SpawnX                  ; A724
    STA SpawnXHi                ; A727
    LDA #$0A                    ; A72A
    STA SpawnSpriteAttr         ; A72C
    JSR FillSpawnRecordDefaults ; A72F
    JSR SpawnObjectSlots1to13   ; A732
    RTS                         ; A735
SpawnType3Object:
; record type 3 at 0,0 into slots 1-13
    LDA #$03                    ; A736
    STA SpawnType               ; A738
    LDA #$00                    ; A73B
    STA SpawnY                  ; A73D
    STA SpawnYHi                ; A740
    STA SpawnX                  ; A743
    STA SpawnXHi                ; A746
    LDA #$0A                    ; A749
    STA SpawnSpriteAttr         ; A74B
    JSR FillSpawnRecordDefaults ; A74E
    JSR SpawnObjectSlots1to13   ; A751
    RTS                         ; A754
FillSpawnRecordDefaults:
; rest of the spawn record at $0C02 ($0C03-$0C11) and $04/$05 = $0C02
    LDA #$00                    ; A755
    STA SpawnAction             ; A757
    LDA #$00                    ; A75A
    STA SpawnAnimSet            ; A75C
    LDA #$00                    ; A75F
    STA SpawnAngle              ; A761
    LDA #$00                    ; A764
    STA SpawnFlags              ; A766
    LDA #$FF                    ; A769
    STA SpawnHealth             ; A76B
    LDA #$00                    ; A76E
    STA SpawnDamage             ; A770
    LDA #$06                    ; A773
    STA SpawnProBank            ; A775
    LDA #$0A                    ; A778
    STA SpawnFrameBank          ; A77A
    LDA #$00                    ; A77D
    STA SpawnByte15             ; A77F
    LDA #$02                    ; A782
    STA $04                     ; A784
    LDA #$0C                    ; A786
    STA $05                     ; A788
    RTS                         ; A78A
ResetLevelVars:
; clear the grid position, step and timer variables $056F-$0596; $0578 and $058F = $0F
    LDA #$00                    ; A78B
    STA MowerRow                ; A78D
    STA TargetRow               ; A790
    STA MowerColumn             ; A793
    STA TargetColumn            ; A796
    STA CellRow                 ; A799
    STA CellColumn              ; A79C
    STA CellOffset              ; A79F
    STA CellOffset+1            ; A7A2
    STA CellValue               ; A7A5
    STA StepDirection           ; A7A8
    STA LawnCleared             ; A7AB
    STA WaitCounter             ; A7AE
    STA ClockFrames             ; A7B1
    STA LevelBlockCount         ; A7B4
    STA RegrowTimerHi           ; A7B7
    STA RegrowArrived           ; A7BA
    STA ClockEnded              ; A7BD
    LDA #$0F                    ; A7C0
    STA StepProgress            ; A7C2
    STA MowMode                 ; A7C5
    RTS                         ; A7C8
DrawMessageBlock:
; QueueScreenBlockX2 7x2 from stage-screen offset ($0573/$0574) to $03DA, then WaitNMI
    LDA CellRow                 ; A7C9
    STA $04                     ; A7CC
    LDA CellColumn              ; A7CE
    STA $05                     ; A7D1
    LDA #$DA                    ; A7D3
    STA $02                     ; A7D5
    LDA #$03                    ; A7D7
    STA $03                     ; A7D9
    LDA #$07                    ; A7DB
    STA $06                     ; A7DD
    LDA #$02                    ; A7DF
    STA $07                     ; A7E1
    JSR QueueScreenBlockX2      ; A7E3
    LDA NMIFlag                 ; A7E6
    AND #$7F                    ; A7E8
    STA NMIFlag                 ; A7EA
    JSR WaitNMI                 ; A7EC
    RTS                         ; A7EF
LoadLevelLawn:
; copy $E8 bytes of level $057A's grid (pointer table $AB96) to $0600
    LDA #<B1B3_AB96             ; A7F0
    STA ProbeX                  ; A7F2
    LDA #>B1B3_AB96             ; A7F4
    STA ProbeX+1                ; A7F6
    LDA Level                   ; A7F8
    JSR LoadPointerFromTable    ; A7FB
    LDA ProbeX                  ; A7FE
    STA $04                     ; A800
    LDA ProbeX+1                ; A802
    STA $05                     ; A804
    LDA #$00                    ; A806
    STA $02                     ; A808
    LDA #$06                    ; A80A
    STA $03                     ; A80C
    LDA #$E8                    ; A80E
    STA $06                     ; A810
    LDA #$00                    ; A812
    STA $07                     ; A814
    JSR CopyMemory              ; A816
    RTS                         ; A819
DrawClock:
; three digits $0585/$0584/$0583
    LDA ClockHundreds           ; A81A
    ASL A                       ; A81D
    TAY                         ; A81E
    LDA #$E6                    ; A81F
    STA $02                     ; A821
    LDA #$00                    ; A823
    STA $03                     ; A825
    JSR DrawDigitAndWait        ; A827
    LDA ClockTens               ; A82A
    ASL A                       ; A82D
    TAY                         ; A82E
    LDA #$E8                    ; A82F
    STA $02                     ; A831
    LDA #$00                    ; A833
    STA $03                     ; A835
    JSR DrawDigitAndWait        ; A837
    LDA ClockOnes               ; A83A
    ASL A                       ; A83D
    TAY                         ; A83E
    LDA #$EA                    ; A83F
    STA $02                     ; A841
    LDA #$00                    ; A843
    STA $03                     ; A845
    JSR DrawDigit               ; A847
    RTS                         ; A84A
LoadLevelSettings:
; for level $057A: $0597 and the clock digits $0583-$0585 and $0587 from tables; DrawClock; draw the level number digits $057C/$057B
    LDA Level                   ; A84B
    TAY                         ; A84E
    LDA B1B3_AEA2,Y             ; A84F
    STA RegrowDelay             ; A852
    LDA Level                   ; A855
    ASL A                       ; A858
    ASL A                       ; A859
    TAY                         ; A85A
    LDA B1B3_AE7A,Y             ; A85B
    STA ClockHundreds           ; A85E
    LDA B1B3_AE7B,Y             ; A861
    STA ClockTens               ; A864
    LDA B1B3_AE7C,Y             ; A867
    STA ClockOnes               ; A86A
    LDA B1B3_AE7D,Y             ; A86D
    STA LevelBlockCount         ; A870
    JSR DrawClock               ; A873
    LDA LevelTens               ; A876
    ASL A                       ; A879
    TAY                         ; A87A
    LDA #$C8                    ; A87B
    STA $02                     ; A87D
    LDA #$00                    ; A87F
    STA $03                     ; A881
    JSR DrawDigit               ; A883
    LDA LevelOnes               ; A886
    ASL A                       ; A889
    TAY                         ; A88A
    LDA #$CA                    ; A88B
    STA $02                     ; A88D
    LDA #$00                    ; A88F
    STA $03                     ; A891
    JSR DrawDigit               ; A893
    RTS                         ; A896
DrawDigit:
; Y = digit * 2: QueueScreenBlockX2 1x2 from the stage-screen offset in a table to ($02)
    LDA B1B3_AEAC,Y             ; A897
    STA $04                     ; A89A
    LDA B1B3_AEAD,Y             ; A89C
    STA $05                     ; A89F
    LDA #$01                    ; A8A1
    STA $06                     ; A8A3
    LDA #$02                    ; A8A5
    STA $07                     ; A8A7
    JSR QueueScreenBlockX2      ; A8A9
    RTS                         ; A8AC
DrawDigitAndWait:
; DrawDigit, then WaitNMI
    LDA B1B3_AEAC,Y             ; A8AD
    STA $04                     ; A8B0
    LDA B1B3_AEAD,Y             ; A8B2
    STA $05                     ; A8B5
    LDA #$01                    ; A8B7
    STA $06                     ; A8B9
    LDA #$02                    ; A8BB
    STA $07                     ; A8BD
    JSR QueueScreenBlockX2      ; A8BF
    LDA NMIFlag                 ; A8C2
    AND #$7F                    ; A8C4
    STA NMIFlag                 ; A8C6
    JSR WaitNMI                 ; A8C8
    RTS                         ; A8CB
EndClock:
; clock at 000: $0596 = 3; unless the lawn is cleared, one life less ($0582)
    LDA #$03                    ; A8CC
    STA ClockEnded              ; A8CE
    LDA LawnCleared             ; A8D1
    BNE B1B3_A8D9               ; A8D4
    DEC Lives                   ; A8D6
B1B3_A8D9:
    RTS                         ; A8D9
RunClock:
; count $0586 to $60 frames (4 after the lawn is cleared) and take one off the clock digits; EndClock at 000
    LDA ClockHundreds           ; A8DA
    BNE B1B3_A8E9               ; A8DD
    LDA ClockTens               ; A8DF
    BNE B1B3_A8E9               ; A8E2
    LDA ClockOnes               ; A8E4
    BEQ EndClock                ; A8E7
B1B3_A8E9:
    INC ClockFrames             ; A8E9
    LDA LawnCleared             ; A8EC
    CMP #$01                    ; A8EF
    BEQ B1B3_A8FD               ; A8F1
    LDA ClockFrames             ; A8F3
    CMP #$60                    ; A8F6
    BCC B1B3_A91F               ; A8F8
    JMP B1B3_A904               ; A8FA
B1B3_A8FD:
    LDA ClockFrames             ; A8FD
    CMP #$04                    ; A900
    BCC B1B3_A91F               ; A902
B1B3_A904:
    LDA #$00                    ; A904
    STA ClockFrames             ; A906
    LDA ClockOnes               ; A909
    BEQ B1B3_A920               ; A90C
    DEC ClockOnes               ; A90E
    JSR DrawClock               ; A911
    LDA LawnCleared             ; A914
    CMP #$01                    ; A917
    BNE B1B3_A91F               ; A919
    JSR AddScore1WithSound      ; A91B
    RTS                         ; A91E
B1B3_A91F:
    RTS                         ; A91F
B1B3_A920:
    LDA ClockTens               ; A920
    BEQ B1B3_A93B               ; A923
    DEC ClockTens               ; A925
    LDA #$09                    ; A928
    STA ClockOnes               ; A92A
    JSR DrawClock               ; A92D
    LDA LawnCleared             ; A930
    CMP #$01                    ; A933
    BNE B1B3_A91F               ; A935
    JSR AddScore1WithSound      ; A937
    RTS                         ; A93A
B1B3_A93B:
    LDA ClockHundreds           ; A93B
    BEQ B1B3_A91F               ; A93E
    DEC ClockHundreds           ; A940
    LDA #$09                    ; A943
    STA ClockTens               ; A945
    STA ClockOnes               ; A948
    JSR DrawClock               ; A94B
    LDA LawnCleared             ; A94E
    CMP #$01                    ; A951
    BNE B1B3_A91F               ; A953
    JSR AddScore1WithSound      ; A955
    RTS                         ; A958
DrawLevelBlocks:
; for level $057A, draw $0587 screen blocks from a list of 8-byte records (pointer table $AA52), one per frame
    LDA #<B1B3_AA52             ; A959
    STA ProbeX                  ; A95B
    LDA #>B1B3_AA52             ; A95D
    STA ProbeX+1                ; A95F
    LDA Level                   ; A961
    JSR LoadPointerFromTable    ; A964
B1B3_A967:
    LDA WaitCounter             ; A967
    CMP LevelBlockCount         ; A96A
    BCS B1B3_A9A5               ; A96D
    LDA WaitCounter             ; A96F
    ASL A                       ; A972
    ASL A                       ; A973
    ASL A                       ; A974
    TAY                         ; A975
    LDA (ProbeX),Y              ; A976
    STA $04                     ; A978
    INY                         ; A97A
    LDA (ProbeX),Y              ; A97B
    STA $05                     ; A97D
    INY                         ; A97F
    LDA (ProbeX),Y              ; A980
    STA $02                     ; A982
    INY                         ; A984
    LDA (ProbeX),Y              ; A985
    STA $03                     ; A987
    INY                         ; A989
    LDA (ProbeX),Y              ; A98A
    STA $06                     ; A98C
    INY                         ; A98E
    LDA (ProbeX),Y              ; A98F
    STA $07                     ; A991
    JSR QueueScreenBlockX2      ; A993
    INC WaitCounter             ; A996
    LDA NMIFlag                 ; A999
    AND #$7F                    ; A99B
    STA NMIFlag                 ; A99D
    JSR WaitNMI                 ; A99F
    JMP B1B3_A967               ; A9A2
B1B3_A9A5:
    RTS                         ; A9A5
WaitThenRestartLevel:
; count $0581 to $40, then state $42
    INC WaitCounter             ; A9A6
    LDA WaitCounter             ; A9A9
    CMP #$40                    ; A9AC
    BCC B1B3_A9B5               ; A9AE
    LDA #$42                    ; A9B0
    JSR SetStateMajor           ; A9B2
B1B3_A9B5:
    RTS                         ; A9B5
WaitThenGoToTitle:
; count $0581 to $40, then state $40
    INC WaitCounter             ; A9B6
    LDA WaitCounter             ; A9B9
    CMP #$40                    ; A9BC
    BCC B1B3_A9C5               ; A9BE
    LDA #$40                    ; A9C0
    JSR SetStateMajor           ; A9C2
B1B3_A9C5:
    RTS                         ; A9C5
WaitThenReturnToMenu:
; count $0581 to $40, then ReturnToMenu
    INC WaitCounter             ; A9C6
    LDA WaitCounter             ; A9C9
    CMP #$40                    ; A9CC
    BCC B1B3_A9D3               ; A9CE
    JMP ReturnToMenu            ; A9D0
B1B3_A9D3:
    RTS                         ; A9D3
DrawLives:
; QueueScreenBlockX2 6x2 for life count $0582, then WaitNMI
    LDA Lives                   ; A9D4
    ASL A                       ; A9D7
    TAY                         ; A9D8
    LDA B1B3_AA00,Y             ; A9D9
    STA $05                     ; A9DC
    LDA B1B3_AA01,Y             ; A9DE
    STA $04                     ; A9E1
    LDA #$D4                    ; A9E3
    STA $02                     ; A9E5
    LDA #$00                    ; A9E7
    STA $03                     ; A9E9
    LDA #$06                    ; A9EB
    STA $06                     ; A9ED
    LDA #$02                    ; A9EF
    STA $07                     ; A9F1
    JSR QueueScreenBlockX2      ; A9F3
    LDA NMIFlag                 ; A9F6
    AND #$7F                    ; A9F8
    STA NMIFlag                 ; A9FA
    JSR WaitNMI                 ; A9FC
    RTS                         ; A9FF
B1B3_AA00:
; data region $366A00-$366A00 (table): bank 1B3 $AA00: the first byte ($08) of entry 0 of the life display table at $AA00 (byte pairs indexed by Lives * 2), read by LDA $AA00,Y at $A9D9 in DrawLives ($A9D4) with Y = Lives * 2 (LDA $0582 / ASL A / TAY): Lives starts at 3 ($A5CB), EndClock takes one off ($A8D6) and DrawLives is called with Lives = 0 at $A678 (BEQ $A678 at $A662, before the game-over block), so Y = 0 reads this byte (the second byte $AA01, read on the same pass, has a real read flag); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $A9FF sets it too; the bytes after it are read in the recordings
    .byte $08
B1B3_AA01:
    .byte $A4,$08,$A0,$08,$9C,$08,$98
DrawGameOverBlock:
; QueueScreenBlockX2 14x2 from stage-screen offset $0C00, then WaitNMI; shown when the clock runs out with no lives left
    LDA #$00                    ; AA08
    STA $04                     ; AA0A
    LDA #$0C                    ; AA0C
    STA $05                     ; AA0E
    LDA #$D2                    ; AA10
    STA $02                     ; AA12
    LDA #$03                    ; AA14
    STA $03                     ; AA16
    LDA #$0E                    ; AA18
    STA $06                     ; AA1A
    LDA #$02                    ; AA1C
    STA $07                     ; AA1E
    JSR QueueScreenBlockX2      ; AA20
    LDA NMIFlag                 ; AA23
    AND #$7F                    ; AA25
    STA NMIFlag                 ; AA27
    JSR WaitNMI                 ; AA29
; data region $366A2C-$366A2D (code): bank 1B3 $AA2C-$AA2D: the RTS that ends DrawGameOverBlock ($AA08, JSR at $A67B when the clock runs out with no lives) and the first byte (LDA #$80) of DrawEndingBlock ($AA2D, JSR at $A655 after the last level); neither ran in the recordings; the bytes around them are marked read 6 of every 8 bytes, as data
    RTS                         ; AA2C
DrawEndingBlock:
; QueueScreenBlockX2 11x2 from stage-screen offset $0D80, then WaitNMI; shown after level 10
    LDA #$80                    ; AA2D
    STA $04                     ; AA2F
    LDA #$0D                    ; AA31
    STA $05                     ; AA33
    LDA #$D4                    ; AA35
    STA $02                     ; AA37
    LDA #$03                    ; AA39
    STA $03                     ; AA3B
    LDA #$0B                    ; AA3D
    STA $06                     ; AA3F
    LDA #$02                    ; AA41
    STA $07                     ; AA43
    JSR QueueScreenBlockX2      ; AA45
    LDA NMIFlag                 ; AA48
    AND #$7F                    ; AA4A
    STA NMIFlag                 ; AA4C
    JSR WaitNMI                 ; AA4E
    .byte $60
B1B3_AA52:
    .addr B1B3_AA66             ; AA52
    .addr B1B3_AA66             ; AA54
    .addr B1B3_AA9E             ; AA56
    .addr B1B3_AAFE             ; AA58
    .addr B1B3_AA66             ; AA5A
    .addr B1B3_AA9E             ; AA5C
    .addr B1B3_AAFE             ; AA5E
    .addr B1B3_AA66             ; AA60
    .addr B1B3_AA9E             ; AA62
    .addr B1B3_AAFE             ; AA64
B1B3_AA66:
    .byte $04,$08,$A8,$01,$06,$02,$00,$00,$C8,$08,$88,$01,$04,$04,$00,$00
    .byte $D0,$08,$98,$03,$04,$04,$00,$00,$C0,$08,$30,$03,$04,$04,$00,$00
    .byte $14,$08,$2C,$05,$06,$02,$00,$00,$C0,$09,$84,$05,$06,$06,$00,$00
    .byte $04,$08,$90,$06,$08,$02
; data region $366A9C-$366A9D (unused): bank 1B3 $AA9C-$AA9D: bytes +6/+7 ($00 $00) of the last 8-byte block record of the list $AA66 (pointer table $AA52 by Level); DrawLevelBlocks ($A959) reads only +0 to +5 of each record (screen offset, PPU position, width, height for QueueScreenBlockX2)
    .byte $00,$00
B1B3_AA9E:
    .byte $04,$08,$84,$01,$04,$02,$00,$00,$04,$08,$08,$02,$06,$02,$00,$00
    .byte $04,$08,$B4,$01,$04,$02,$00,$00,$C8,$08,$30,$02,$04,$04,$00,$00
    .byte $04,$08,$38,$02,$02,$02,$00,$00,$14,$08,$A0,$03,$02,$02,$00,$00
    .byte $14,$08,$1C,$03,$02,$02,$00,$00,$C0,$08,$98,$03,$04,$04,$00,$00
    .byte $CC,$09,$04,$05,$06,$08,$00,$00,$04,$08,$90,$06,$08,$02,$00,$00
    .byte $04,$08,$2C,$05,$06,$02,$00,$00,$14,$08,$AC,$05,$02,$02
; data region $366AFC-$366AFD (unused): bank 1B3 $AAFC-$AAFD: bytes +6/+7 of the last 8-byte record of the block list $AA9E, never read by DrawLevelBlocks (see $AA9C)
    .byte $00,$00
B1B3_AAFE:
    .byte $04,$08,$84,$01,$04,$02,$00,$00,$04,$08,$08,$02,$02,$02,$00,$00
    .byte $04,$08,$AC,$02,$02,$02,$00,$00,$04,$08,$30,$02,$02,$02,$00,$00
    .byte $04,$08,$30,$03,$04,$02,$00,$00,$04,$08,$08,$05,$02,$02,$00,$00
    .byte $04,$08,$8C,$05,$02,$02,$00,$00,$04,$08,$90,$06,$02,$02,$00,$00
    .byte $04,$08,$24,$06,$06,$02,$00,$00,$04,$08,$A0,$06,$04,$02,$00,$00
    .byte $14,$08,$14,$02,$02,$02,$00,$00,$14,$08,$98,$02,$02,$02,$00,$00
    .byte $14,$08,$1C,$03,$02,$02,$00,$00,$14,$08,$98,$04,$02,$02,$00,$00
    .byte $14,$08,$1C,$05,$02,$02,$00,$00,$C0,$08,$B4,$01,$04,$04,$00,$00
    .byte $C0,$09,$84,$05,$06,$06,$00,$00,$D0,$08,$98,$03,$04,$04,$00,$00
    .byte $C8,$08,$34,$05,$04,$04
; data region $366B94-$366B95 (unused): bank 1B3 $AB94-$AB95: bytes +6/+7 of the last 8-byte record of the block list $AAFE, never read by DrawLevelBlocks (see $AA9C)
    .byte $00,$00
B1B3_AB96:
; data region $366B96-$366B97 (unused): bank 1B3 $AB96-$AB97: the level-0 entry of the lawn grid pointer table $AB96 (LoadLevelLawn $A7F0 with Level); Level starts at 1 (STA at $A5D0) and only counts up (INC at $A52B), so entry 0 is never read
    .addr B1B3_ABAA             ; AB96
    .addr B1B3_ABAA             ; AB98
    .addr B1B3_AC9A             ; AB9A
    .addr B1B3_AD8A             ; AB9C
    .addr B1B3_ABAA             ; AB9E
    .addr B1B3_AC9A             ; ABA0
    .addr B1B3_AD8A             ; ABA2
    .addr B1B3_ABAA             ; ABA4
    .addr B1B3_AC9A             ; ABA6
    .addr B1B3_AD8A             ; ABA8
B1B3_ABAA:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$01,$01,$00
    .byte $00,$01,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$00,$00,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$01,$00
    .byte $00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $366C92-$366C99 (unused): bank 1B3 $AC92-$AC99: the last 8 bytes of the $F0-byte lawn grid block at $ABAA; LoadLevelLawn copies only $E8 bytes of a grid to $0600 (LDA #$E8 at $A80E), so they are never read
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B1B3_AC9A:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$01,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $366D82-$366D89 (unused): bank 1B3 $AD82-$AD89: the last 8 bytes of the $F0-byte lawn grid block at $AC9A, beyond the $E8 bytes LoadLevelLawn copies (see $AC92)
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B1B3_AD8A:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$00,$01,$01,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$01,$01,$01,$01,$00,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$00,$01,$01,$01,$01,$00,$00,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$01,$01,$01,$01,$00,$01,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $00,$01,$00,$01,$01,$01,$01,$00,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$00,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$01,$01,$01,$00,$00,$01,$01,$01,$01,$01,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $366E72-$366E79 (unused): bank 1B3 $AE72-$AE79: the last 8 bytes of the $F0-byte lawn grid block at $AD8A, beyond the $E8 bytes LoadLevelLawn copies (see $AC92)
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B1B3_AE7A:
; data region $366E7A-$366E7D (unused): bank 1B3 $AE7A-$AE7D: the level-0 entry of the 4-byte-per-level settings table $AE7A (LoadLevelSettings $A85B-$A86D with Level * 4); Level is never 0 (see $AB96)
    .byte $03
B1B3_AE7B:
    .byte $00
B1B3_AE7C:
    .byte $00
B1B3_AE7D:
    .byte $00,$01,$00,$00,$07,$01,$00,$00,$0C,$01,$00,$00,$13,$00,$07,$00
    .byte $07,$00,$07,$00,$0C,$00,$07,$00,$13,$00,$05,$00,$07,$00,$05,$00
    .byte $0C,$00,$05,$00,$13
B1B3_AEA2:
; data region $366EA2-$366EA2 (unused): bank 1B3 $AEA2: the level-0 entry of the 1-byte-per-level table $AEA2 (LoadLevelSettings $A84F with Level); Level is never 0 (see $AB96)
    .byte $00,$14,$12,$10,$08,$06,$04,$02,$01,$01
B1B3_AEAC:
    .byte $28
B1B3_AEAD:
    .byte $08,$2A,$08,$2C,$08,$2E,$08,$30,$08,$32,$08,$34,$08,$36,$08,$38
    .byte $08,$3A,$08
AddScore1WithSound:
; sound request $0CDF = $12, then +1 to the ones digit $0595 carrying through $0591-$0595 (SetScoreDigits 9 at the top, as AddScore1); called for each clock step counted down once the lawn is cleared ($057D = 1)
    LDA #$12                    ; AEC0
    STA SndRequest              ; AEC2
    LDA ScoreDigits+4           ; AEC5
    CMP #$09                    ; AEC8
    BEQ B1B3_AED0               ; AECA
    INC ScoreDigits+4           ; AECC
    RTS                         ; AECF
B1B3_AED0:
    LDA ScoreDigits+3           ; AED0
    CMP #$09                    ; AED3
    BEQ B1B3_AEE0               ; AED5
    INC ScoreDigits+3           ; AED7
    LDA #$00                    ; AEDA
    STA ScoreDigits+4           ; AEDC
    RTS                         ; AEDF
B1B3_AEE0:
    LDA ScoreDigits+2           ; AEE0
    CMP #$09                    ; AEE3
    BEQ B1B3_AEF0               ; AEE5
    INC ScoreDigits+2           ; AEE7
    LDA #$00                    ; AEEA
    STA ScoreDigits+3           ; AEEC
    RTS                         ; AEEF
B1B3_AEF0:
    LDA ScoreDigits+1           ; AEF0
    CMP #$09                    ; AEF3
    BEQ B1B3_AF00               ; AEF5
    INC ScoreDigits+1           ; AEF7
    LDA #$00                    ; AEFA
    STA ScoreDigits+2           ; AEFC
    RTS                         ; AEFF
B1B3_AF00:
    LDA ScoreDigits             ; AF00
    CMP #$09                    ; AF03
    BEQ B1B3_AF10               ; AF05
    INC ScoreDigits             ; AF07
    LDA #$00                    ; AF0A
    STA ScoreDigits+1           ; AF0C
    RTS                         ; AF0F
B1B3_AF10:
    LDA #$09                    ; AF10
    JSR SetScoreDigits          ; AF12
    RTS                         ; AF15
SetScoreDigits:
; A into the five score digits $0591-$0595
    STA ScoreDigits             ; AF16
    STA ScoreDigits+1           ; AF19
    STA ScoreDigits+2           ; AF1C
    STA ScoreDigits+3           ; AF1F
    STA ScoreDigits+4           ; AF22
    RTS                         ; AF25
DrawScore:
; five digits $0591-$0595
    LDA ScoreDigits             ; AF26
    ASL A                       ; AF29
    TAY                         ; AF2A
    LDA #$F0                    ; AF2B
    STA $02                     ; AF2D
    LDA #$00                    ; AF2F
    STA $03                     ; AF31
    JSR DrawDigit               ; AF33
    LDA ScoreDigits+1           ; AF36
    ASL A                       ; AF39
    TAY                         ; AF3A
    LDA #$F2                    ; AF3B
    STA $02                     ; AF3D
    LDA #$00                    ; AF3F
    STA $03                     ; AF41
    JSR DrawDigit               ; AF43
    LDA ScoreDigits+2           ; AF46
    ASL A                       ; AF49
    TAY                         ; AF4A
    LDA #$F4                    ; AF4B
    STA $02                     ; AF4D
    LDA #$00                    ; AF4F
    STA $03                     ; AF51
    JSR DrawDigit               ; AF53
    LDA ScoreDigits+3           ; AF56
    ASL A                       ; AF59
    TAY                         ; AF5A
    LDA #$F6                    ; AF5B
    STA $02                     ; AF5D
    LDA #$00                    ; AF5F
    STA $03                     ; AF61
    JSR DrawDigit               ; AF63
    LDA ScoreDigits+4           ; AF66
    ASL A                       ; AF69
    TAY                         ; AF6A
    LDA #$F8                    ; AF6B
    STA $02                     ; AF6D
    LDA #$00                    ; AF6F
    STA $03                     ; AF71
    JSR DrawDigit               ; AF73
    RTS                         ; AF76
AddScore100:
; add 1 to the hundreds digit $0593, carrying; stops at 9 in the top digit
    LDA ScoreDigits+2           ; AF77
    CMP #$09                    ; AF7A
    BCS B1B3_AF85               ; AF7C
    CLC                         ; AF7E
    ADC #$01                    ; AF7F
    STA ScoreDigits+2           ; AF81
    RTS                         ; AF84
B1B3_AF85:
    LDA ScoreDigits+1           ; AF85
    CMP #$09                    ; AF88
    BCS B1B3_AF95               ; AF8A
    LDA #$00                    ; AF8C
    STA ScoreDigits+2           ; AF8E
    INC ScoreDigits+1           ; AF91
    RTS                         ; AF94
B1B3_AF95:
    LDA ScoreDigits             ; AF95
    CMP #$09                    ; AF98
    BCS B1B3_AFA4               ; AF9A
    LDA #$00                    ; AF9C
    STA ScoreDigits+1           ; AF9E
    INC ScoreDigits             ; AFA1
B1B3_AFA4:
    RTS                         ; AFA4
AddScore1:
; add 1 to the ones digit $0595, carrying; stops at 9 in the top digit
    LDA ScoreDigits+4           ; AFA5
    CMP #$09                    ; AFA8
    BCS B1B3_AFB3               ; AFAA
    CLC                         ; AFAC
    ADC #$01                    ; AFAD
    STA ScoreDigits+4           ; AFAF
    RTS                         ; AFB2
B1B3_AFB3:
    LDA ScoreDigits+3           ; AFB3
    CMP #$09                    ; AFB6
    BCS B1B3_AFC3               ; AFB8
    LDA #$00                    ; AFBA
    STA ScoreDigits+4           ; AFBC
    INC ScoreDigits+3           ; AFBF
    RTS                         ; AFC2
B1B3_AFC3:
    LDA ScoreDigits+2           ; AFC3
    CMP #$09                    ; AFC6
    BCS B1B3_AFD3               ; AFC8
    LDA #$00                    ; AFCA
    STA ScoreDigits+3           ; AFCC
    INC ScoreDigits+2           ; AFCF
    RTS                         ; AFD2
B1B3_AFD3:
    LDA ScoreDigits+1           ; AFD3
    CMP #$09                    ; AFD6
    BCS B1B3_AFE3               ; AFD8
    LDA #$00                    ; AFDA
    STA ScoreDigits+2           ; AFDC
    INC ScoreDigits+1           ; AFDF
    RTS                         ; AFE2
B1B3_AFE3:
    LDA ScoreDigits             ; AFE3
    CMP #$09                    ; AFE6
    BCS B1B3_AFF2               ; AFE8
    LDA #$00                    ; AFEA
    STA ScoreDigits+1           ; AFEC
    INC ScoreDigits             ; AFEF
B1B3_AFF2:
    RTS                         ; AFF2
SpawnPauseSign:
; called from HandlePause: record type 4 at Y $88 X $80 into slots 1-13
    LDY #$00                    ; AFF3
    LDA #$04                    ; AFF5
    STA SpawnType               ; AFF7
    LDA #$00                    ; AFFA
    STA SpawnAction             ; AFFC
    LDA #$00                    ; AFFF
    STA SpawnAnimSet            ; B001
    LDA #$00                    ; B004
    STA SpawnAngle              ; B006
    LDA #$88                    ; B009
    STA SpawnY                  ; B00B
    LDA #$00                    ; B00E
    STA SpawnYHi                ; B010
    LDA #$80                    ; B013
    STA SpawnX                  ; B015
    LDA #$00                    ; B018
    STA SpawnXHi                ; B01A
    LDA #$00                    ; B01D
    STA SpawnHitClass           ; B01F
    LDA #$00                    ; B022
    STA SpawnFlags              ; B024
    LDA #$FF                    ; B027
    STA SpawnHealth             ; B029
    LDA #$00                    ; B02C
    STA SpawnDamage             ; B02E
    LDA #$06                    ; B031
    STA SpawnProBank            ; B033
    LDA #$0A                    ; B036
    STA SpawnFrameBank          ; B038
    LDA #$2A                    ; B03B
    STA SpawnSpriteAttr         ; B03D
    LDA #$00                    ; B040
    STA SpawnByte15             ; B042
    LDA #$02                    ; B045
    STA $04                     ; B047
    LDA #$0C                    ; B049
    STA $05                     ; B04B
    JSR EmptyRoutine            ; B04D
    JSR SpawnObjectSlots1to13   ; B050
    RTS                         ; B053
    .incbin "baserom.bin", $367054, $0FAC   ; 0% read by CPU
