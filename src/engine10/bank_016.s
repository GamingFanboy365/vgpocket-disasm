; Shared engine (10 games) -- bank $016, file $02C000-$02DFFF, CPU $A000-$BFFF
; code 4660 bytes, CPU data 1610, graphics 0, untouched 2938
.segment "BANK_016"

Bank016 = *                  ; bank start, for the .assert lines below
; data region $02C000-$02C000 (unused): bank number byte $06 at the start of bank 016 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $06
    .assert * - Bank016 = SubGameObjectTypes - $A000, error, "SubGameObjectTypes must stay at $A001: code reads it there in every bank mapped at $A000 (data/banks)"
    .addr B016_A017             ; A001
    .addr B016_A0A1             ; A003
    .addr B016_A0B2             ; A005
    .addr B016_A0C2             ; A007
    .addr B016_A0FE             ; A009
    .addr B016_A11E             ; A00B
    .addr B016_A10E             ; A00D
    .addr B016_A143             ; A00F
    .addr B016_A133             ; A011
    .addr B016_A153             ; A013
    .addr B016_A21E             ; A015
B016_A017:
    .addr B016_A019             ; A017
B016_A019:
    .addr B016_A01B             ; A019
B016_A01B:
    .addr B016_A01D             ; A01B
B016_A01D:
    .addr B016_A026             ; A01D
    .byte $10,$01,$00,$00,$00,$00,$44
B016_A026:
    JSR GoBallClampMarble       ; A026
    JSR GoBallCheckHoles        ; A029
    LDA PadHeld1                ; A02C
    AND #$08                    ; A02E
    BEQ B016_A049               ; A030
    LDA #$FE                    ; A032
    STA ObjAccelYFrac,X         ; A034
    LDA #$FF                    ; A037
    STA ObjAccelYLo,X           ; A039
    LDA #$FF                    ; A03C
    STA ObjAccelYHi,X           ; A03E
    LDA ObjSpeedYHi,X           ; A041
    BMI B016_A049               ; A044
    JSR StopObjectY             ; A046
B016_A049:
    LDA PadHeld1                ; A049
    AND #$04                    ; A04B
    BEQ B016_A066               ; A04D
    LDA #$02                    ; A04F
    STA ObjAccelYFrac,X         ; A051
    LDA #$00                    ; A054
    STA ObjAccelYLo,X           ; A056
    LDA #$00                    ; A059
    STA ObjAccelYHi,X           ; A05B
    LDA ObjSpeedYHi,X           ; A05E
    BPL B016_A066               ; A061
    JSR StopObjectY             ; A063
B016_A066:
    LDA PadHeld1                ; A066
    AND #$02                    ; A068
    BEQ B016_A083               ; A06A
    LDA #$FE                    ; A06C
    STA ObjAccelXFrac,X         ; A06E
    LDA #$FF                    ; A071
    STA ObjAccelXLo,X           ; A073
    LDA #$FF                    ; A076
    STA ObjAccelXHi,X           ; A078
    LDA ObjSpeedXHi,X           ; A07B
    BMI B016_A083               ; A07E
    JSR StopObjectX             ; A080
B016_A083:
    LDA PadHeld1                ; A083
    AND #$01                    ; A085
    BEQ B016_A0A0               ; A087
    LDA #$02                    ; A089
    STA ObjAccelXFrac,X         ; A08B
    LDA #$00                    ; A08E
    STA ObjAccelXLo,X           ; A090
    LDA #$00                    ; A093
    STA ObjAccelXHi,X           ; A095
    LDA ObjSpeedXHi,X           ; A098
    BPL B016_A0A0               ; A09B
    JSR StopObjectX             ; A09D
B016_A0A0:
    RTS                         ; A0A0
B016_A0A1:
; data region $02C0A1-$02C0A1 (table): bank 016 $A0A1: low byte of word 0 ($A0A3) of the anim-set list $A0A1 of type 1 (type table word at $A003, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A0A2, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A0A0
    .addr B016_A0A3             ; A0A1
B016_A0A3:
    .addr B016_A0A5             ; A0A3
B016_A0A5:
    .addr B016_A0A7             ; A0A5
B016_A0A7:
    .addr B016_A0B1             ; A0A7
    .byte $30,$02,$00,$00,$00,$00,$45,$FF
B016_A0B1:
    RTS                         ; A0B1
B016_A0B2:
; data region $02C0B2-$02C0B2 (table): bank 016 $A0B2: low byte of word 0 ($A0B4) of the anim-set list $A0B2 of type 2 (type table word at $A005, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1); no recording sets up this type, and the line at $02C0B3 covers the high byte by the same pointer; its own CPU-read flag is the discarded read after the RTS at $A0B1
    .byte $B4
; data region $02C0B3-$02C0B3 (table): bank 016 $A0B3-$A0B3: word 0 ($A0B2) of the anim-set list $A0B2 of type 2 (bank 016): pointer $A0B4, read by EVTCVTFun $E702 at the list + (ObjAnimSet & $F0) / 8
    .byte $A0
; data region $02C0B4-$02C0B5 (table): bank 016 $A0B4-$A0B5: word 0 ($A0B4) of the action-table list $A0B4 (type 2, ObjAnimSet high nibble 0, bank 016): pointer $A0B6 to an action table, read by EVTCVTFun $E712 at the list + 2 * (ObjAnimSet & $0F)
    .byte $B6,$A0
; data region $02C0B6-$02C0B7 (table): bank 016 $A0B6-$A0B7: entry 0 ($A0B6) of the action table $A0B6 (type 2, ObjAnimSet high nibble 0, low nibble 0, bank 016): pointer $A0B8 to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .byte $B8,$A0
; data region $02C0B8-$02C0C0 (table): bank 016 $A0B8-$A0C0: bytes of the action record $A0B8-$A0C0 (type 2, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 016): +0/+1 handler $A0C1 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $46 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .byte $C1,$A0,$10,$01,$00,$00,$00,$00,$46
; data region $02C0C1-$02C0C1 (code): bank 016 $A0C1-$A0C1: handler $A0C1 of action record $A0B8 (type 2, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    RTS                         ; A0C1
B016_A0C2:
    .addr B016_A0C4             ; A0C2
B016_A0C4:
    .addr B016_A0C6             ; A0C4
B016_A0C6:
    .addr B016_A0C8             ; A0C6
B016_A0C8:
    .addr B016_A0D3             ; A0C8
    .byte $10,$01,$00,$00,$00,$00,$47,$48,$49
B016_A0D3:
    LDA $0620                   ; A0D3
    CMP #$03                    ; A0D6
    BCS B016_A0E9               ; A0D8
    LDA ObjConvert,X            ; A0DA
    ORA #$20                    ; A0DD
    STA ObjConvert,X            ; A0DF
    LDA $0620                   ; A0E2
    STA ObjAnimFrame,X          ; A0E5
    RTS                         ; A0E8
B016_A0E9:
    JSR ClearObject             ; A0E9
    LDA #$09                    ; A0EC
    STA ObjRecord               ; A0EE
    JSR GoBallSpawnMessage      ; A0F0
    LDA #$00                    ; A0F3
    STA $0620                   ; A0F5
    LDA #$45                    ; A0F8
    JSR SetStateMajor           ; A0FA
    RTS                         ; A0FD
B016_A0FE:
; data region $02C0FE-$02C0FE (table): bank 016 $A0FE: low byte of word 0 ($A100) of the anim-set list $A0FE of type 4 (type table word at $A009, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A0FF, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A0FD
    .addr B016_A100             ; A0FE
B016_A100:
    .addr B016_A102             ; A100
B016_A102:
    .addr B016_A104             ; A102
B016_A104:
    .addr B016_A10D             ; A104
    .byte $10,$01,$00,$00,$00,$00,$4B
B016_A10D:
    RTS                         ; A10D
B016_A10E:
; data region $02C10E-$02C10E (table): bank 016 $A10E: low byte of word 0 ($A110) of the anim-set list $A10E of type 6 (type table word at $A00D, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A10F, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A10D
    .addr B016_A110             ; A10E
B016_A110:
    .addr B016_A112             ; A110
B016_A112:
    .addr B016_A114             ; A112
B016_A114:
    .addr B016_A11D             ; A114
    .byte $10,$01,$00,$00,$00,$00,$4D
B016_A11D:
    RTS                         ; A11D
B016_A11E:
; data region $02C11E-$02C11E (table): bank 016 $A11E: low byte of word 0 ($A120) of the anim-set list $A11E of type 5 (type table word at $A00B, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A11F, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A11D
    .addr B016_A120             ; A11E
B016_A120:
    .addr B016_A122             ; A120
B016_A122:
    .addr B016_A124             ; A122
B016_A124:
    .addr B016_A132             ; A124
    .byte $20,$06,$00,$00,$00,$00,$4C,$FF,$4C,$FF,$4C,$FF
B016_A132:
    RTS                         ; A132
B016_A133:
; data region $02C133-$02C133 (table): bank 016 $A133: low byte of word 0 ($A135) of the anim-set list $A133 of type 8 (type table word at $A011, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A134, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A132
    .addr B016_A135             ; A133
B016_A135:
    .addr B016_A137             ; A135
B016_A137:
    .addr B016_A139             ; A137
B016_A139:
    .addr B016_A142             ; A139
    .byte $10,$01,$00,$00,$00,$00,$4F
B016_A142:
    RTS                         ; A142
B016_A143:
; data region $02C143-$02C143 (table): bank 016 $A143: low byte of word 0 ($A145) of the anim-set list $A143 of type 7 (type table word at $A00F, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A144, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A142
    .addr B016_A145             ; A143
B016_A145:
    .addr B016_A147             ; A145
B016_A147:
    .addr B016_A149             ; A147
B016_A149:
    .addr B016_A152             ; A149
    .byte $10,$01,$00,$00,$00,$00,$4E
B016_A152:
    RTS                         ; A152
B016_A153:
; data region $02C153-$02C153 (table): bank 016 $A153: low byte of word 0 ($A155) of the anim-set list $A153 of type 9 (type table word at $A013, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A154, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A152
    .addr B016_A155             ; A153
B016_A155:
    .addr B016_A157             ; A155
B016_A157:
    .addr B016_A159             ; A157
B016_A159:
    .addr B016_A162             ; A159
    .byte $10,$01,$00,$00,$00,$00,$50
B016_A162:
    RTS                         ; A162
GoBallCheckHoles:
; GoBallForEachHole over the hole list at $0632 with the per-hole test at $A176
    LDA #$32                    ; A163
    STA $00                     ; A165
    LDA #$06                    ; A167
    STA $01                     ; A169
    LDA #<B016_A176             ; A16B
    STA $02                     ; A16D
    LDA #>B016_A176             ; A16F
    STA $03                     ; A171
    JMP GoBallForEachHole       ; A173
B016_A176:
    LDA ObjXLo,X                ; A176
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
    JSR GoBallCheckHoleY        ; A18E
    JMP B016_A1AF               ; A191
GoBallCheckHoleY:
; |marble Y - hole Y $0634,Y| < 4: the marble falls in (sound $1B, ClearObject); star hole (type 4): message 7, time $0617 + 3, next hole $0614; other: $0620 + 1 (marbles), message 8; SetStateMajor $44
    LDA ObjYLo,X                ; A194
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
    STA SndRequest              ; A1B2
    JSR ClearObject             ; A1B5
    LDA $0632,Y                 ; A1B8
    CMP #$04                    ; A1BB
    BNE B016_A1EB               ; A1BD
    LDA #$07                    ; A1BF
    STA ObjRecord               ; A1C1
    JSR GoBallSpawnMessage      ; A1C3
    LDA $0617                   ; A1C6
    CLC                         ; A1C9
    ADC #$03                    ; A1CA
    CMP #$36                    ; A1CC
    BCS B016_A1D6               ; A1CE
    CLC                         ; A1D0
    ADC #$03                    ; A1D1
    STA $0617                   ; A1D3
B016_A1D6:
    LDA $0614                   ; A1D6
    CMP #$06                    ; A1D9
    BNE B016_A1E2               ; A1DB
    LDA #$FF                    ; A1DD
    STA $0614                   ; A1DF
B016_A1E2:
    INC $0614                   ; A1E2
    LDA #$44                    ; A1E5
    JSR SetStateMajor           ; A1E7
    RTS                         ; A1EA
B016_A1EB:
    INC $0620                   ; A1EB
    LDA $0620                   ; A1EE
    CMP #$03                    ; A1F1
    BCS B016_A201               ; A1F3
    LDA #$08                    ; A1F5
    STA ObjRecord               ; A1F7
    JSR GoBallSpawnMessage      ; A1F9
    LDA #$44                    ; A1FC
    JSR SetStateMajor           ; A1FE
B016_A201:
    RTS                         ; A201
GoBallForEachHole:
; calls ($02) for each record at ($00) (step $0603) until one with bit 0 set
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
B016_A21E:
; data region $02C21E-$02C21E (table): bank 016 $A21E: low byte of word 0 ($A220) of the anim-set list $A21E of type 10 (type table word at $A015, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A21F, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A21D
    .addr B016_A220             ; A21E
B016_A220:
    .addr B016_A222             ; A220
B016_A222:
    .addr B016_A224             ; A222
B016_A224:
    .addr B016_A22D             ; A224
    .byte $80,$01,$00,$00,$00,$00,$51
B016_A22D:
    LDA PauseState              ; A22D
    BNE B016_A235               ; A22F
    JSR ClearObject             ; A231
    RTS                         ; A234
B016_A235:
    LDA #$80                    ; A235
    STA ObjMoveMask,X           ; A237
    LDA #$60                    ; A23A
    STA ObjDispY,X              ; A23C
    LDA #$80                    ; A23F
    STA ObjDispX,X              ; A241
    LDA ObjFrame,X              ; A244
    CMP #$FF                    ; A247
    BEQ B016_A24F               ; A249
    LDA #$80                    ; A24B
    STA PauseState              ; A24D
B016_A24F:
    RTS                         ; A24F
GoBallSpawnMessage:
; record at $A0 (type from the caller's $A0) at Y $68, X $78, handler bank 6, frame bank 7, palette 4; $0602 = 1; SpawnObjectSlots1to5
    LDA #$00                    ; A250
    STA ObjRecord+1             ; A252
    LDA #$00                    ; A254
    STA ObjRecord+2             ; A256
    LDA #$00                    ; A258
    STA ObjRecord+3             ; A25A
    LDA #$68                    ; A25C
    STA ObjRecord+4             ; A25E
    LDA #$00                    ; A260
    STA ObjRecord+5             ; A262
    LDA #$78                    ; A264
    STA ObjRecord+6             ; A266
    LDA #$00                    ; A268
    STA ObjRecord+7             ; A26A
    LDA #$01                    ; A26C
    STA $0602                   ; A26E
    LDA #$00                    ; A271
    STA ObjRecord+8             ; A273
    LDA #$00                    ; A275
    STA ObjRecord+9             ; A277
    LDA #$FF                    ; A279
    STA ObjRecord+10            ; A27B
    LDA #$00                    ; A27D
    STA ObjRecord+11            ; A27F
    LDA #$06                    ; A281
    STA ObjRecord+12            ; A283
    LDA #$07                    ; A285
    STA ObjRecord+13            ; A287
    LDA #$04                    ; A289
    STA ObjRecord+14            ; A28B
    LDA #$00                    ; A28D
    STA ObjRecord+15            ; A28F
    LDA #$A0                    ; A291
    STA $04                     ; A293
    LDA #$00                    ; A295
    STA $05                     ; A297
    JSR SpawnObjectSlots1to5    ; A299
    RTS                         ; A29C
GoBallClampMarble:
; stops the marble (speed, acceleration, last step undone) at the board edges: Y $2C-$D4, X $1C-$E4
    LDA ObjYLo,X                ; A29D
    CMP #$80                    ; A2A0
    BCS B016_A2B9               ; A2A2
    LDA ObjSpeedYHi,X           ; A2A4
    BPL B016_A2CE               ; A2A7
    LDA ObjYLo,X                ; A2A9
    CMP #$2C                    ; A2AC
    BCS B016_A2CE               ; A2AE
    JSR StopObjectY             ; A2B0
    JSR ClearObjectAccelY       ; A2B3
    JSR UndoMoveObjectY         ; A2B6
B016_A2B9:
    LDA ObjSpeedYHi,X           ; A2B9
    BMI B016_A2CE               ; A2BC
    LDA ObjYLo,X                ; A2BE
    CMP #$D4                    ; A2C1
    BCC B016_A2CE               ; A2C3
    JSR StopObjectY             ; A2C5
    JSR ClearObjectAccelY       ; A2C8
    JSR UndoMoveObjectY         ; A2CB
B016_A2CE:
    LDA ObjXLo,X                ; A2CE
    CMP #$80                    ; A2D1
    BCS B016_A2EA               ; A2D3
    LDA ObjSpeedXHi,X           ; A2D5
    BPL B016_A2FF               ; A2D8
    LDA ObjXLo,X                ; A2DA
    CMP #$1C                    ; A2DD
    BCS B016_A2FF               ; A2DF
    JSR StopObjectX             ; A2E1
    JSR ClearObjectAccelX       ; A2E4
    JSR UndoMoveObjectX         ; A2E7
B016_A2EA:
    LDA ObjSpeedXHi,X           ; A2EA
    BMI B016_A2FF               ; A2ED
    LDA ObjXLo,X                ; A2EF
    CMP #$E4                    ; A2F2
    BCC B016_A2FF               ; A2F4
    JSR StopObjectX             ; A2F6
    JSR ClearObjectAccelX       ; A2F9
    JSR UndoMoveObjectX         ; A2FC
B016_A2FF:
    RTS                         ; A2FF
AeroEngineMain:
    LDA #$78                    ; A300
    STA $0672                   ; A302
    LDA SubGameNumber           ; A305
    ORA #$40                    ; A307
    STA SubGameNumber           ; A309
    LDA #$00                    ; A30B
    STA WaveWaitDone            ; A30D
    STA $0665                   ; A30F
    LDA #$1E                    ; A312
    STA PpuMaskCopy             ; A314
    LDA PpuCtrlCopy             ; A316
    ORA #$08                    ; A318
    STA PpuCtrlCopy             ; A31A
    LDA #$00                    ; A31C
    STA FrameBusy               ; A31E
    LDA #<B016_B7C4             ; A320
    STA WaveScriptPtr           ; A322
    LDA #>B016_B7C4             ; A324
    STA WaveScriptPtr+1         ; A326
    JSR InitShooter             ; A328
    JSR AeroEngineInitScreen    ; A32B
    JSR AeroEngineInitPalettes  ; A32E
    LDA #$01                    ; A331
    STA MirroringValue          ; A333
AeroEngineLoop:
; frame loop of AeroEngineMain: wait for the NMI, top score, input, pause, map scroll, objects, collisions, sprites, wave script; leaves to major state 3 when $0665 is set
    JSR AeroEngineWaitFrame     ; A335
    JSR BeginShooterFrame       ; A338
    JSR AeroEngineUpdateTopScore; A33B
    JSR BiosKeyFun              ; A33E
    JSR AeroEngineCheckPause    ; A341
    LDA #$80                    ; A344
    STA MapScrollRequest        ; A346
    JSR UpdateMapScroll         ; A348
    JSR AeroEngineUpdateHitFlash; A34B
    JSR AeroEngineCheckCollisions; A34E
    LDA #$00                    ; A351
    STA SpriteCount             ; A353
    JSR StartSpriteCycle        ; A355
    JSR AeroEngineDrawPause     ; A358
    JSR AeroEngineUpdateObjects ; A35B
    JSR HideRemainingSprites    ; A35E
    JSR AeroEngineRunWaveScript ; A361
    LDA #$01                    ; A364
    STA FrameBusy               ; A366
    LDA $0665                   ; A368
    BNE B016_A370               ; A36B
    JMP AeroEngineLoop          ; A36D
B016_A370:
    LDA #$FE                    ; A370
    STA SndRequest              ; A372
    LDA #$30                    ; A375
    JSR SetStateMajor           ; A377
    RTS                         ; A37A
AeroEngineWaitFrame:
; waits until the NMI routine clears $3C
    LDA FrameBusy               ; A37B
    BNE AeroEngineWaitFrame     ; A37D
    RTS                         ; A37F
AeroEngineInitScreen:
; rendering off, AeroEngineDrawStatusBar, camera and map position, LoadMap 9, scroll 0, $83 = $80, IRQ split on
    LDA #$00                    ; A380
    STA PPUMASK                 ; A382
    JSR AeroEngineDrawStatusBar ; A385
    LDA #$00                    ; A388
    STA MapRecordByte1          ; A38A
    LDA #$00                    ; A38C
    STA CameraY                 ; A38E
    LDA #$00                    ; A390
    STA CameraY+1               ; A392
    STA CamScreenRow            ; A394
    LDA #$00                    ; A396
    STA CameraX                 ; A398
    LDA #$00                    ; A39A
    STA CameraX+1               ; A39C
    STA CamScreenCol            ; A39E
    LDA #$00                    ; A3A0
    STA CamMetaRow              ; A3A2
    LDA #$00                    ; A3A4
    STA CamMetaCol              ; A3A6
    LDA #$09                    ; A3A8
    STA MapNumber               ; A3AA
    JSR LoadMap                 ; A3AC
    LDA #$00                    ; A3AF
    STA MapSpeedY               ; A3B1
    LDA #$00                    ; A3B3
    STA MapSpeedX               ; A3B5
    LDA #$80                    ; A3B7
    STA MapScrollRequest        ; A3B9
    LDA #$01                    ; A3BB
    STA IrqEnableIndex          ; A3BD
    RTS                         ; A3BF
AeroEngineInitPalettes:
; sprite palettes from the table at $A3DB, first 8 bytes also to the backup $0647
    LDX #$00                    ; A3C0
B016_A3C2:
    LDA B016_A3DB,X             ; A3C2
    STA PaletteCopy+16,X        ; A3C5
    INX                         ; A3C8
    CPX #$10                    ; A3C9
    BNE B016_A3C2               ; A3CB
    LDX #$00                    ; A3CD
B016_A3CF:
    LDA B016_A3DB,X             ; A3CF
    STA $0647,X                 ; A3D2
    INX                         ; A3D5
    CPX #$08                    ; A3D6
    BNE B016_A3CF               ; A3D8
    RTS                         ; A3DA
B016_A3DB:
; data region $02C3DB-$02C3DB (palette): bank 016 $A3DB: first byte ($0F) of the 16 Aero Engine sprite palette bytes $A3DB-$A3EA, read by LDA $A3DB,X at $A3C2 (X = 0-15, to PaletteCopy+16) and at $A3CF (X = 0-7, to the backup $0647) in AeroEngineInitPalettes; a traced run of Aero Engine reads it at both with X = 0
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$01,$21,$30,$0F,$06,$17,$38
AeroEngineUpdateHitFlash:
; every 4 frames while $0661 is set: jump table on $0661
    LDA ShooterFrameCount       ; A3EB
    AND #$03                    ; A3ED
    BEQ B016_A3F2               ; A3EF
    RTS                         ; A3F1
B016_A3F2:
    LDA $0661                   ; A3F2
    BNE B016_A3F8               ; A3F5
    RTS                         ; A3F7
B016_A3F8:
    JSR JumpTableY              ; A3F8
; data region $02C3FB-$02C3FC (unused): bank 016 $A3FB-$A3FC: entry 0 (AeroEngineHitFlashNone $A405) of the JumpTableY table after JSR JumpTableY at $A3F8, indexed by $0661: LDA $0661 / BNE $A3F8 / RTS at $A3F2-$A3F7 skips the jump when $0661 is 0
    .word AeroEngineHitFlashNone; A3FB
; data region $02C3FD-$02C402 (table): bank 016 $A3FD-$A402: entries 1-3 (AeroEngineHitFlashRestore, AeroEngineHitFlashCycle twice) of the JumpTableY table after JSR JumpTableY at $A3F8, indexed by $0661 (set to 3 at $B70A, counted down by DEC $0661 at $A414)
    .word AeroEngineHitFlashRestore; A3FD
    .word AeroEngineHitFlashCycle; A3FF
    .word AeroEngineHitFlashCycle; A401
; data region $02C403-$02C404 (unused): bank 016 $A403-$A404: entry 4 (AeroEngineHitFlashCycle) of the JumpTableY table after JSR JumpTableY at $A3F8: $0661 is only ever set to 3 ($B70A) and counted down, so it never holds 4
    .word AeroEngineHitFlashCycle; A403
AeroEngineHitFlashNone:
; $0661 = 0: RTS
    RTS                         ; A405
AeroEngineHitFlashRestore:
; $0661 = 1: sprite palettes 0-1 back from $0647
    LDX #$00                    ; A406
B016_A408:
    LDA $0647,X                 ; A408
    STA PaletteCopy+16,X        ; A40B
    INX                         ; A40E
    CPX #$08                    ; A40F
    BNE B016_A408               ; A411
    RTS                         ; A413
AeroEngineHitFlashCycle:
; $0661 = 2-4: DEC $0661, rotates colours 1-3 of sprite palettes 0 and 1
    DEC $0661                   ; A414
    LDA PaletteCopy+17          ; A417
    STA WorkVecX                ; A41A
    LDA PaletteCopy+19          ; A41C
    STA PaletteCopy+17          ; A41F
    LDA PaletteCopy+18          ; A422
    STA PaletteCopy+19          ; A425
    LDA WorkVecX                ; A428
    STA PaletteCopy+18          ; A42A
    LDA PaletteCopy+21          ; A42D
    STA WorkVecX                ; A430
    LDA PaletteCopy+23          ; A432
    STA PaletteCopy+21          ; A435
    LDA PaletteCopy+22          ; A438
    STA PaletteCopy+23          ; A43B
    LDA WorkVecX                ; A43E
    STA PaletteCopy+22          ; A440
    RTS                         ; A443
B016_A444:
    RTS                         ; A444
AeroEngineCheckPause:
; player alive and Start pressed: toggles pause $DD; on resume restores scroll speed $7B from $C7
    LDA ShooterPlayerFlags      ; A445
    BMI B016_A44A               ; A447
    RTS                         ; A449
B016_A44A:
    LDA PadPressed1             ; A44A
    AND #$10                    ; A44C
    BEQ B016_A444               ; A44E
    LDA ShooterPaused           ; A450
    EOR #$01                    ; A452
    STA ShooterPaused           ; A454
    LDA ShooterPaused           ; A456
    BEQ B016_A45B               ; A458
    RTS                         ; A45A
B016_A45B:
    LDA SavedScrollSpeed        ; A45B
    STA ScrollSpeedCopy         ; A45D
    STA MapSpeedX               ; A45F
    RTS                         ; A461
B016_A462:
    RTS                         ; A462
AeroEngineDrawPause:
; while paused: scroll speed 0, AeroEngineDrawPauseText
    LDA ShooterPaused           ; A463
    BEQ B016_A462               ; A465
    LDA #$00                    ; A467
    STA MapSpeedX               ; A469
    JSR AeroEngineDrawPauseText ; A46B
    RTS                         ; A46E
AeroEngineDrawPauseText:
; five sprites (tiles $85-$8D) in a row at Y $60, X $6C-$8C
    LDX #$03                    ; A46F
    LDA #$60                    ; A471
    STA WorkVecX                ; A473
    LDA #$6C                    ; A475
    STA WorkVecX+1              ; A477
    LDA #$85                    ; A479
    JSR AeroEnginePutSprite     ; A47B
    LDA #$60                    ; A47E
    STA WorkVecX                ; A480
    LDA #$74                    ; A482
    STA WorkVecX+1              ; A484
    LDA #$87                    ; A486
    JSR AeroEnginePutSprite     ; A488
    LDA #$60                    ; A48B
    STA WorkVecX                ; A48D
    LDA #$7C                    ; A48F
    STA WorkVecX+1              ; A491
    LDA #$89                    ; A493
    JSR AeroEnginePutSprite     ; A495
    LDA #$60                    ; A498
    STA WorkVecX                ; A49A
    LDA #$84                    ; A49C
    STA WorkVecX+1              ; A49E
    LDA #$8B                    ; A4A0
    JSR AeroEnginePutSprite     ; A4A2
    LDA #$60                    ; A4A5
    STA WorkVecX                ; A4A7
    LDA #$8C                    ; A4A9
    STA WorkVecX+1              ; A4AB
    LDA #$8D                    ; A4AD
    JSR AeroEnginePutSprite     ; A4AF
    RTS                         ; A4B2
AeroEnginePutSprite:
; one OAM entry at offset $CC: Y $E0, tile A, attribute X, X $E1 (then $E1 += 8)
    LDY SpriteCount             ; A4B3
    CPY #$40                    ; A4B5
    BCC B016_A4BA               ; A4B7
    RTS                         ; A4B9
B016_A4BA:
    PHA                         ; A4BA
    TXA                         ; A4BB
    PHA                         ; A4BC
    LDX OamOffset               ; A4BD
    PLA                         ; A4BF
    STA OAMSprites+2,X          ; A4C0
    PLA                         ; A4C3
    STA OAMSprites+1,X          ; A4C4
    LDA WorkVecX                ; A4C7
    STA OAMSprites,X            ; A4C9
    LDA WorkVecX+1              ; A4CC
    STA OAMSprites+3,X          ; A4CE
    CLC                         ; A4D1
    ADC #$08                    ; A4D2
    STA WorkVecX+1              ; A4D4
    LDA OAMSprites+2,X          ; A4D6
    TAX                         ; A4D9
    LDA OamOffset               ; A4DA
    CLC                         ; A4DC
    ADC #$C4                    ; A4DD
    STA OamOffset               ; A4DF
    LDA SpriteCount             ; A4E1
    CLC                         ; A4E3
    ADC #$01                    ; A4E4
    STA SpriteCount             ; A4E6
    RTS                         ; A4E8
AeroEngineUpdateObjects:
; AeroEngineUpdateObjectsOrdered
    JSR AeroEngineUpdateObjectsOrdered; A4E9
    RTS                         ; A4EC
AeroEngineUpdateObjectsOrdered:
; one of four call orders by $9F & 3 for player, bullets, shots and enemies (table at $A500)
    LDA ShooterFrameCount       ; A4ED
    AND #$03                    ; A4EF
    ASL A                       ; A4F1
    TAY                         ; A4F2
    LDA B016_A500,Y             ; A4F3
    STA WorkVecX                ; A4F6
    LDA B016_A500+1,Y           ; A4F8
    STA WorkVecX+1              ; A4FB
    JMP (WorkVecX)              ; A4FD
B016_A500:
    .addr B016_A508             ; A500
    .addr B016_A514             ; A502
    .addr B016_A520             ; A504
    .addr B016_A52C             ; A506
B016_A508:
    JSR AeroEngineUpdatePlayer  ; A508
    JSR AeroEngineUpdateBullets ; A50B
    JSR AeroEngineUpdateShots   ; A50E
    JMP AeroEngineUpdateEnemies ; A511
B016_A514:
    JSR AeroEngineUpdateBullets ; A514
    JSR AeroEngineUpdatePlayer  ; A517
    JSR AeroEngineUpdateShots   ; A51A
    JMP AeroEngineUpdateEnemies ; A51D
B016_A520:
    JSR AeroEngineUpdatePlayer  ; A520
    JSR AeroEngineUpdateEnemies ; A523
    JSR AeroEngineUpdateBullets ; A526
    JMP AeroEngineUpdateShots   ; A529
B016_A52C:
    JSR AeroEngineUpdatePlayer  ; A52C
    JSR AeroEngineUpdateEnemies ; A52F
    JSR AeroEngineUpdateBullets ; A532
    JMP AeroEngineUpdateShots   ; A535
AeroEngineUpdatePlayer:
; unless paused AeroEngineRunPlayer, then AeroEngineDrawPlayer
    LDX #$00                    ; A538
    LDA ShooterPaused           ; A53A
    BNE B016_A549               ; A53C
    LDA ShooterPlayerFlags,X    ; A53E
    BPL B016_A554               ; A540
    TXA                         ; A542
    PHA                         ; A543
    JSR AeroEngineRunPlayer     ; A544
    PLA                         ; A547
    TAX                         ; A548
B016_A549:
    LDA ShooterPlayerFlags,X    ; A549
    BPL B016_A554               ; A54B
    TXA                         ; A54D
    PHA                         ; A54E
    JSR AeroEngineDrawPlayer    ; A54F
    PLA                         ; A552
    TAX                         ; A553
B016_A554:
    RTS                         ; A554
AeroEngineRunPlayer:
; jump through the table at $AB6C by player type $99
    LDA ShooterPlayerType,X     ; A555
    ASL A                       ; A557
    TAY                         ; A558
    LDA B016_AB6C,Y             ; A559
    STA WorkVecX                ; A55C
    LDA B016_AB6C+1,Y           ; A55E
    STA WorkVecX+1              ; A561
    JMP (WorkVecX)              ; A563
B016_A566:
    RTS                         ; A566
AeroEngineDrawPlayer:
; frame $9A of the table at $A839 at X $9B, Y $9C
    CPX #$00                    ; A567
    BEQ B016_A572               ; A569
    TXA                         ; A56B
    EOR ShooterFrameCount       ; A56C
    AND #$01                    ; A56E
    BEQ B016_A566               ; A570
B016_A572:
    LDA ShooterPlayerY,X        ; A572
    STA DrawY                   ; A574
    LDA ShooterPlayerX,X        ; A576
    STA DrawX                   ; A578
    LDA ShooterPlayerType,X     ; A57A
    ASL A                       ; A57C
    TAY                         ; A57D
    LDA B016_A839,Y             ; A57E
    STA WorkVecX                ; A581
    LDA B016_A839+1,Y           ; A583
    STA WorkVecX+1              ; A586
    LDA ShooterPlayerFrame,X    ; A588
    ASL A                       ; A58A
    TAY                         ; A58B
    LDA ShooterPlayerFlags,X    ; A58C
    JMP AeroEngineDrawObjectFrame; A58E
AeroEngineUpdateShots:
; slots $A0-$AF from $D4 + 2: run and move unless paused, draw
    LDA ShotDrawStart           ; A591
    CLC                         ; A593
    ADC #$02                    ; A594
    CMP #$10                    ; A596
    BCC B016_A59C               ; A598
    SBC #$10                    ; A59A
B016_A59C:
    STA ShotDrawStart           ; A59C
    TAX                         ; A59E
B016_A59F:
    LDA ShooterPaused           ; A59F
    BNE B016_A5B4               ; A5A1
    LDA ObjRecord,X             ; A5A3
    BPL B016_A5BF               ; A5A5
    TXA                         ; A5A7
    PHA                         ; A5A8
    JSR AeroEngineRunShot       ; A5A9
    PLA                         ; A5AC
    TAX                         ; A5AD
    PHA                         ; A5AE
    JSR AeroEngineMoveShot      ; A5AF
    PLA                         ; A5B2
    TAX                         ; A5B3
B016_A5B4:
    LDA ObjRecord,X             ; A5B4
    BPL B016_A5BF               ; A5B6
    TXA                         ; A5B8
    PHA                         ; A5B9
    JSR AeroEngineDrawShot      ; A5BA
    PLA                         ; A5BD
    TAX                         ; A5BE
B016_A5BF:
    INX                         ; A5BF
    CPX #$10                    ; A5C0
    BNE B016_A5C6               ; A5C2
    LDX #$00                    ; A5C4
B016_A5C6:
    CPX ShotDrawStart           ; A5C6
    BNE B016_A59F               ; A5C8
    RTS                         ; A5CA
AeroEngineRunShot:
; jump through the table at $AD41 by type $03C0
    LDA ShotType,X              ; A5CB
    ASL A                       ; A5CE
    TAY                         ; A5CF
    LDA B016_AD41,Y             ; A5D0
    STA WorkVecX                ; A5D3
    LDA B016_AD42,Y             ; A5D5
    STA WorkVecX+1              ; A5D8
    JMP (WorkVecX)              ; A5DA
B016_A5DD:
    RTS                         ; A5DD
AeroEngineDrawShot:
; alternate frames: frame $03D0 at X $03F0, Y $0430 (table at $A85B)
    TXA                         ; A5DE
    EOR ShooterFrameCount       ; A5DF
    LSR A                       ; A5E1
    BCC B016_A5DD               ; A5E2
    LDA ObjXFrac,X              ; A5E4
    STA DrawY                   ; A5E7
    LDA ShotX,X                 ; A5E9
    STA DrawX                   ; A5EC
    LDA ShotType,X              ; A5EE
    ASL A                       ; A5F1
    TAY                         ; A5F2
    LDA B016_A85B,Y             ; A5F3
    STA WorkVecX                ; A5F6
    LDA B016_A85B+1,Y           ; A5F8
    STA WorkVecX+1              ; A5FB
    LDA ShotFrame,X             ; A5FD
    ASL A                       ; A600
    TAY                         ; A601
    LDA ObjRecord,X             ; A602
    JMP AeroEngineDrawObjectFrame; A604
AeroEngineMoveShot:
; adds the speeds to the position, frees the slot off screen
    LDA ObjRecord,X             ; A607
    ASL A                       ; A609
    ASL A                       ; A60A
    BMI B016_A650               ; A60B
    ASL A                       ; A60D
    BMI B016_A636               ; A60E
    LDA ShotXFrac,X             ; A610
    ADC ObjType,X               ; A613
    STA ShotXFrac,X             ; A616
    LDA ShotX,X                 ; A619
    ADC ObjAnimSet,X            ; A61C
    STA ShotX,X                 ; A61F
    CLC                         ; A622
; data region $02C623-$02C623 (code): bank 016 $A623: opcode of ADC #$07, between CLC at $A622 and the code region at $02C624 (its operand, then CMP #$0E / BCC $A657 / ...): straight-line code in AeroEngineMoveShot that no recording runs; its CPU-read flag alone is the discarded read of the taken branch at $A6F3 (page crossing)
    ADC #$07                    ; A623
    CMP #$0E                    ; A625
    BCC B016_A657               ; A627
    LDA ObjYLo,X                ; A629
    CLC                         ; A62C
    ADC ObjXHi,X                ; A62D
    STA ObjYLo,X                ; A630
    JMP B016_A647               ; A633
B016_A636:
    LDA ShotX,X                 ; A636
    ADC ObjAnimSet,X            ; A639
    STA ShotX,X                 ; A63C
    CLC                         ; A63F
    ADC #$07                    ; A640
    CMP #$0E                    ; A642
    BCC B016_A657               ; A644
    CLC                         ; A646
B016_A647:
    LDA ObjXFrac,X              ; A647
    ADC ObjDispX,X              ; A64A
    STA ObjXFrac,X              ; A64D
B016_A650:
    LDA ObjXFrac,X              ; A650
    CMP #$E0                    ; A653
    BCC B016_A659               ; A655
B016_A657:
    LSR ObjRecord,X             ; A657
B016_A659:
    RTS                         ; A659
AeroEngineUpdateEnemies:
; runs and moves enemies $B0-$BF unless paused, draws them from $D6 + 2
    LDX #$00                    ; A65A
    LDA ShooterPaused           ; A65C
    BNE B016_A676               ; A65E
B016_A660:
    LDA EngineSpeedOld,X        ; A660
    BPL B016_A671               ; A662
    TXA                         ; A664
    PHA                         ; A665
    JSR AeroEngineRunEnemy      ; A666
    PLA                         ; A669
    TAX                         ; A66A
    PHA                         ; A66B
    JSR AeroEngineMoveEnemy     ; A66C
    PLA                         ; A66F
    TAX                         ; A670
B016_A671:
    INX                         ; A671
    CPX #$10                    ; A672
    BNE B016_A660               ; A674
B016_A676:
    LDA EnemyDrawStart          ; A676
    CLC                         ; A678
    ADC #$02                    ; A679
    CMP #$10                    ; A67B
    BCC B016_A681               ; A67D
    SBC #$10                    ; A67F
B016_A681:
    STA EnemyDrawStart          ; A681
    TAX                         ; A683
B016_A684:
    LDA EngineSpeedOld,X        ; A684
    BPL B016_A68F               ; A686
    TXA                         ; A688
    PHA                         ; A689
    JSR AeroEngineDrawEnemy     ; A68A
    PLA                         ; A68D
    TAX                         ; A68E
B016_A68F:
    INX                         ; A68F
    CPX #$10                    ; A690
    BNE B016_A696               ; A692
    LDX #$00                    ; A694
B016_A696:
    CPX EnemyDrawStart          ; A696
    BNE B016_A684               ; A698
    RTS                         ; A69A
AeroEngineRunEnemy:
; jump through the enemy type table by $0480
    LDA ObjAnimFrames,X         ; A69B
    ASL A                       ; A69E
    TAY                         ; A69F
    LDA B016_AD48,Y             ; A6A0
    STA WorkVecX                ; A6A3
    LDA B016_AD49,Y             ; A6A5
    STA WorkVecX+1              ; A6A8
    JMP (WorkVecX)              ; A6AA
AeroEngineDrawEnemy:
; frame $0490 at X $04B0, Y $04F0 (table at $A865)
    LDA ObjHitBy,X              ; A6AD
    STA DrawY                   ; A6B0
    LDA ObjSpeedXHi,X           ; A6B2
    STA DrawX                   ; A6B5
    LDA ObjAnimFrames,X         ; A6B7
    ASL A                       ; A6BA
    TAY                         ; A6BB
    LDA B016_A865,Y             ; A6BC
    STA WorkVecX                ; A6BF
    LDA B016_A865+1,Y           ; A6C1
    STA WorkVecX+1              ; A6C4
    LDA ObjSpeedYLo,X           ; A6C6
    ASL A                       ; A6C9
    TAY                         ; A6CA
    LDA EngineSpeedOld,X        ; A6CB
    JMP AeroEngineDrawObjectFrame; A6CD
AeroEngineMoveEnemy:
; adds speeds $04C0/$04D0 and $0500/$0510 to X and Y; frees the slot off screen
    LDA EngineSpeedOld,X        ; A6D0
    ASL A                       ; A6D2
    ASL A                       ; A6D3
    BPL B016_A6D9               ; A6D4
    JMP B016_A71C               ; A6D6
B016_A6D9:
    ASL A                       ; A6D9
    BMI B016_A702               ; A6DA
    LDA ObjSpeedXFrac,X         ; A6DC
    ADC ObjParent,X             ; A6DF
    STA ObjSpeedXFrac,X         ; A6E2
    LDA ObjSpeedXHi,X           ; A6E5
    ADC ObjAngle,X              ; A6E8
    STA ObjSpeedXHi,X           ; A6EB
    CLC                         ; A6EE
    ADC #$07                    ; A6EF
    CMP #$0E                    ; A6F1
    BCC B016_A723               ; A6F3
    LDA ObjDamage,X             ; A6F5
    CLC                         ; A6F8
    ADC ObjAnimListLo,X         ; A6F9
    STA ObjDamage,X             ; A6FC
    JMP B016_A713               ; A6FF
B016_A702:
    LDA ObjSpeedXHi,X           ; A702
    ADC ObjAngle,X              ; A705
    STA ObjSpeedXHi,X           ; A708
    CLC                         ; A70B
    ADC #$07                    ; A70C
    CMP #$0E                    ; A70E
    BCC B016_A723               ; A710
    CLC                         ; A712
B016_A713:
    LDA ObjHitBy,X              ; A713
    ADC ObjHandlerLo,X          ; A716
    STA ObjHitBy,X              ; A719
B016_A71C:
    LDA ObjHitBy,X              ; A71C
    CMP #$E8                    ; A71F
    BCC B016_A725               ; A721
B016_A723:
    LSR EngineSpeedOld,X        ; A723
B016_A725:
    RTS                         ; A725
AeroEngineUpdateBullets:
; slots $0580-$058F from $D7 + 4: run and move unless paused, draw
    LDA BulletDrawStart         ; A726
    CLC                         ; A728
    ADC #$04                    ; A729
    CMP #$10                    ; A72B
    BCC B016_A731               ; A72D
    SBC #$10                    ; A72F
B016_A731:
    STA BulletDrawStart         ; A731
    TAX                         ; A733
B016_A734:
    LDA ShooterPaused           ; A734
    BNE B016_A74A               ; A736
    LDA ObjStepYHi,X            ; A738
    BPL B016_A756               ; A73B
    TXA                         ; A73D
    PHA                         ; A73E
    JSR AeroEngineRunBullet     ; A73F
    PLA                         ; A742
    TAX                         ; A743
    PHA                         ; A744
    JSR AeroEngineMoveBullet    ; A745
    PLA                         ; A748
    TAX                         ; A749
B016_A74A:
    LDA ObjStepYHi,X            ; A74A
    BPL B016_A756               ; A74D
    TXA                         ; A74F
    PHA                         ; A750
    JSR AeroEngineDrawBullet    ; A751
    PLA                         ; A754
    TAX                         ; A755
B016_A756:
    INX                         ; A756
    CPX #$10                    ; A757
    BNE B016_A75D               ; A759
    LDX #$00                    ; A75B
B016_A75D:
    CPX BulletDrawStart         ; A75D
    BNE B016_A734               ; A75F
    RTS                         ; A761
AeroEngineRunBullet:
; jump through the table at $B0A6 by type $0590
    LDA ObjStepXLo,X            ; A762
    ASL A                       ; A765
    TAY                         ; A766
    LDA B016_B0A6,Y             ; A767
    STA WorkVecX                ; A76A
    LDA B016_B0A7,Y             ; A76C
    STA WorkVecX+1              ; A76F
    JMP (WorkVecX)              ; A771
AeroEngineDrawBullet:
; frame $05A0 at X $0600, Y $05C0 (table at $A902)
    LDA ObjAccelXLo,X           ; A774
    STA DrawY                   ; A777
    LDA $0600,X                 ; A779
    STA DrawX                   ; A77C
    LDA ObjStepXLo,X            ; A77E
    ASL A                       ; A781
    TAY                         ; A782
    LDA B016_A902,Y             ; A783
    STA WorkVecX                ; A786
    LDA B016_A902+1,Y           ; A788
    STA WorkVecX+1              ; A78B
    LDA ObjAccelYFrac,X         ; A78D
    ASL A                       ; A790
    TAY                         ; A791
    LDA ObjStepYHi,X            ; A792
    JMP AeroEngineDrawObjectFrame; A795
AeroEngineMoveBullet:
; adds speeds $0610/$0620 and $05D0/$05E0 to X and Y; frees the slot off screen
    LDA ObjStepYHi,X            ; A798
    ASL A                       ; A79B
    ASL A                       ; A79C
    BPL B016_A7A2               ; A79D
    JMP B016_A7E5               ; A79F
B016_A7A2:
    ASL A                       ; A7A2
    BMI B016_A7CB               ; A7A3
    LDA ObjClearMark,X          ; A7A5
    ADC $0610,X                 ; A7A8
    STA ObjClearMark,X          ; A7AB
    LDA $0600,X                 ; A7AE
    ADC $0620,X                 ; A7B1
    STA $0600,X                 ; A7B4
    CLC                         ; A7B7
    ADC #$07                    ; A7B8
    CMP #$0E                    ; A7BA
    BCC B016_A7EC               ; A7BC
    LDA ObjAccelYHi,X           ; A7BE
    CLC                         ; A7C1
    ADC ObjHitTop2,X            ; A7C2
    STA ObjAccelYHi,X           ; A7C5
    JMP B016_A7DC               ; A7C8
B016_A7CB:
    LDA $0600,X                 ; A7CB
    ADC $0620,X                 ; A7CE
    STA $0600,X                 ; A7D1
    CLC                         ; A7D4
    ADC #$08                    ; A7D5
    CMP #$10                    ; A7D7
    BCC B016_A7EC               ; A7D9
    CLC                         ; A7DB
B016_A7DC:
    LDA ObjAccelXLo,X           ; A7DC
    ADC ObjHitBottom2,X         ; A7DF
    STA ObjAccelXLo,X           ; A7E2
B016_A7E5:
    LDA ObjAccelXLo,X           ; A7E5
    CMP #$D8                    ; A7E8
    BCC B016_A7EF               ; A7EA
B016_A7EC:
    LSR ObjStepYHi,X            ; A7EC
B016_A7EF:
    RTS                         ; A7EF
AeroEngineDrawObjectFrame:
; attribute bits from the flags in A, sprite list from ($E0)+Y, then DrawMetasprite
    AND #$0F                    ; A7F0
    TAX                         ; A7F2
    LDA B016_A819,X             ; A7F3
    STA SpriteAttrBits          ; A7F6
    LDA B016_A829,X             ; A7F8
    STA SpriteAttrBits+1        ; A7FB
    LDA (WorkVecX),Y            ; A7FD
    STA HitCenterY              ; A7FF
    INY                         ; A801
    LDA (WorkVecX),Y            ; A802
    STA HitCenterY+1            ; A804
    JMP DrawMetasprite          ; A806
; data region $02C809-$02C818 (unused): bank 016 $A809-$A818: 16-byte table nothing reads: -4 to -32 in steps of 4, then -8 to -64 in steps of 8 (signed bytes), just before the attribute tables $A819/$A829 of AeroEngineDrawObjectFrame; the same 16 bytes stand before the same tables in Air War (bank 015 $A4F3); no operand, data word or lo/hi immediate pair in banks 010-01F gives an address in $A809-$A818, and no recording reads it
    .byte $FC,$F8,$F4,$F0,$EC,$E8,$E4,$E0,$F8,$F0,$E8,$E0,$D8,$D0,$C8,$C0
B016_A819:
; data region $02C819-$02C819 (table): bank 016 $A819-$A819: entry 0 of the attribute-bits table $A819, read by LDA $A819,X at $A7F3 in AeroEngineDrawObjectFrame with X = flags AND $0F
    .byte $00,$00,$00,$00,$40,$40,$40,$40,$80,$80,$80,$80,$C0,$C0,$C0,$C0
B016_A829:
; data region $02C829-$02C829 (table): bank 016 $A829-$A829: entry 0 of the attribute-bits table $A829, read by LDA $A829,X at $A7F8 in AeroEngineDrawObjectFrame with X = flags AND $0F
    .byte $00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03,$00,$01,$02,$03
B016_A839:
    .addr B016_A845             ; A839
    .addr B016_A83D             ; A83B
B016_A83D:
    .addr B016_A961             ; A83D
    .addr B016_A96E             ; A83F
    .addr B016_A97B             ; A841
    .addr B016_A984             ; A843
B016_A845:
    .addr B016_A9A7             ; A845
    .addr B016_A9A7             ; A847
    .addr B016_A9A7             ; A849
    .addr B016_A9A7             ; A84B
    .addr B016_A9A7             ; A84D
    .addr B016_A99A             ; A84F
    .addr B016_A98D             ; A851
; data region $02C853-$02C85A (table): bank 016 $A853-$A85A: Aero Engine: words of the frame list $A845 (type 0 of the player type table $A839), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $8D,$A9,$8D,$A9,$8D,$A9,$8D,$A9
B016_A85B:
; data region $02C85B-$02C85C (table): bank 016 $A85B-$A85C: Aero Engine: words of the shot type table $A85B (AeroEngineDrawShot $A5F3), each the frame list of one type (entry 0), read with the type number * 2
    .addr B016_A85F             ; A85B
    .addr B016_A85F             ; A85D
B016_A85F:
    .addr B016_A9B4             ; A85F
; data region $02C861-$02C864 (table): bank 016 $A861-$A864: Aero Engine: words of the frame list $A85F (type 0 of the shot type table $A85B), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $B9,$A9,$BE,$A9
B016_A865:
; data region $02C865-$02C866 (table): bank 016 $A865-$A866: Aero Engine: words of the enemy type table $A865 (AeroEngineDrawEnemy $A6BC), each the frame list of one type (entry 0), read with the type number * 2
    .addr B016_A8B8             ; A865
    .addr B016_A8B8             ; A867
    .addr B016_A8B8             ; A869
    .addr B016_A8C0             ; A86B
    .addr B016_A8C0             ; A86D
    .addr B016_A8C8             ; A86F
    .addr B016_A8C8             ; A871
    .addr B016_A8D2             ; A873
    .addr B016_A8D2             ; A875
    .addr B016_A8D2             ; A877
    .addr B016_A8F2             ; A879
    .addr B016_A8B5             ; A87B
    .addr B016_A8B5             ; A87D
    .addr B016_A8B5             ; A87F
    .addr B016_A8B5             ; A881
    .addr B016_A8B5             ; A883
    .addr B016_A8B5             ; A885
    .addr B016_A8B5             ; A887
    .addr B016_A8B5             ; A889
    .addr B016_A8B5             ; A88B
    .addr B016_A8B5             ; A88D
    .addr B016_A8B5             ; A88F
    .addr B016_A8B5             ; A891
    .addr B016_A8B5             ; A893
    .addr B016_A8B5             ; A895
    .addr B016_A8B5             ; A897
    .addr B016_A8B5             ; A899
    .addr B016_A8B5             ; A89B
    .addr B016_A8B5             ; A89D
    .addr B016_A8B5             ; A89F
    .addr B016_A8B5             ; A8A1
    .addr B016_A8B5             ; A8A3
    .addr B016_A8F4             ; A8A5
; data region $02C8A7-$02C8B4 (table): bank 016 $A8A7-$A8B4: Aero Engine: words of the enemy type table $A865 (AeroEngineDrawEnemy $A6BC), each the frame list of one type (entry 33-39), read with the type number * 2
    .addr B016_A8B5             ; A8A7
    .addr B016_A8B5             ; A8A9
    .addr B016_A8B5             ; A8AB
    .addr B016_A8B5             ; A8AD
    .addr B016_A8B5             ; A8AF
    .addr B016_A8B5             ; A8B1
    .addr B016_A8FE             ; A8B3
B016_A8B5:
; data region $02C8B5-$02C8B6 (table): bank 016 $A8B5-$A8B6: Aero Engine: words of the frame list $A8B5 (type 11 of the enemy type table $A865), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $B7,$A8
; data region $02C8B7-$02C8B7 (sprite): bank 016 $A8B7-$A8B7: Aero Engine: sprite list $A8B7-$A8B7 (frame 0 of list $A8B5): only the $80 end byte (an empty list), read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $80
B016_A8B8:
    .addr B016_AA3F             ; A8B8
    .addr B016_AA48             ; A8BA
    .addr B016_AA51             ; A8BC
    .addr B016_AA5A             ; A8BE
B016_A8C0:
    .byte $63,$AA,$6C,$AA,$75,$AA,$7E,$AA
B016_A8C8:
    .byte $87,$AA,$94,$AA,$A1,$AA,$AE,$AA,$40,$A9
B016_A8D2:
    .addr B016_AABB             ; A8D2
    .addr B016_AAC4             ; A8D4
    .addr B016_AACD             ; A8D6
    .addr B016_AAD6             ; A8D8
    .addr B016_AADF             ; A8DA
    .addr B016_AAE8             ; A8DC
    .addr B016_AAF1             ; A8DE
    .addr B016_AAFA             ; A8E0
    .addr B016_AB03             ; A8E2
    .addr B016_AB0C             ; A8E4
    .addr B016_AB15             ; A8E6
    .addr B016_AB1E             ; A8E8
    .addr B016_AB27             ; A8EA
    .addr B016_AB30             ; A8EC
    .addr B016_AB39             ; A8EE
    .addr B016_AB42             ; A8F0
B016_A8F2:
; data region $02C8F2-$02C8F3 (table): bank 016 $A8F2-$A8F3: Aero Engine: words of the frame list $A8F2 (type 10 of the enemy type table $A865), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $4B,$AB
B016_A8F4:
    .byte $D2,$A9,$DB,$A9,$F4,$A9,$0D,$AA,$26,$AA
B016_A8FE:
; data region $02C8FE-$02C8FF (table): bank 016 $A8FE-$A8FF: Aero Engine: words of the frame list $A8FE (type 39 of the enemy type table $A865), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $22,$A9,$2B,$A9
B016_A902:
    .addr B016_A8B5             ; A902
    .addr B016_A914             ; A904
    .addr B016_A916             ; A906
    .addr B016_A918             ; A908
    .addr B016_A91A             ; A90A
    .byte $1C,$A9,$B5,$A8,$B5,$A8,$D0,$A8
B016_A914:
    .byte $C3,$A9
B016_A916:
    .byte $C3,$A9
B016_A918:
; data region $02C918-$02C919 (table): bank 016 $A918-$A919: Aero Engine: words of the frame list $A918 (type 3 of the bullet type table $A902), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $C8,$A9
B016_A91A:
; data region $02C91A-$02C91B (table): bank 016 $A91A-$A91B: Aero Engine: words of the frame list $A91A (type 4 of the bullet type table $A902), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $CD,$A9
; data region $02C91C-$02C921 (table): bank 016 $A91C-$A921: Aero Engine: words of the frame list $A91C (type 5 of the bullet type table $A902), each a sprite list pointer, read by AeroEngineDrawObjectFrame $A7F0 (LDA (WorkVecX),Y with Y = frame * 2, into $12/$13 for DrawMetasprite)
    .byte $B4,$A9,$B9,$A9,$BE,$A9
; data region $02C922-$02C92A (sprite): bank 016 $A922-$A92A: Aero Engine: sprite list $A922-$A92A (frame 0 of list $A8FE): 2 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$01,$00,$F8,$F8,$03,$00,$00,$80
; data region $02C92B-$02C93F (sprite): bank 016 $A92B-$A93F: Aero Engine: sprite list $A92B-$A93F (frame 1 of list $A8FE): 5 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F8,$05,$00,$EC,$F8,$07,$00,$F4,$F8,$09,$00,$FC,$F8,$0B,$00,$04
    .byte $F8,$0D,$00,$0C,$80,$F8,$0F,$00,$E0,$F8,$11,$00,$E8,$F8,$13,$00
    .byte $F0,$F8,$15,$00,$F8,$F8,$17,$00,$00,$F8,$19,$00,$08,$F8,$15,$00
    .byte $10,$F8,$1B,$00,$18,$80
B016_A961:
    .byte $F8,$1D,$00,$F4,$F8,$1F,$00,$FC,$F8,$1D,$40,$04,$80
B016_A96E:
    .byte $F8,$21,$00,$F4,$F8,$23,$00,$FC,$F8,$21,$40,$04,$80
B016_A97B:
    .byte $F8,$25,$00,$F8,$F8,$27,$00,$00,$80
B016_A984:
    .byte $F8,$29,$00,$F8,$F8,$29,$40,$00,$80
B016_A98D:
    .byte $F8,$2B,$00,$F4,$F8,$2D,$00,$FC,$F8,$2F,$00,$04,$80
B016_A99A:
    .byte $F8,$31,$00,$F4,$F8,$33,$00,$FC,$F8,$35,$00,$04,$80
B016_A9A7:
    .byte $F8,$37,$00,$F4,$F8,$39,$00,$FC,$F8,$3B,$00,$04,$80
B016_A9B4:
    .byte $F8,$01,$00,$FC,$80,$F8,$03,$00,$FC,$80,$F8,$05,$00,$FC,$80,$F8
    .byte $07,$00,$FC,$80,$F8,$09,$00,$FC,$80,$F8,$0B,$00,$FC,$80,$F8,$0D
    .byte $00,$F8,$F8,$0F,$00,$00,$80,$F0,$11,$00,$F4,$F0,$13,$00,$FC,$F0
    .byte $15,$00,$04,$00,$17,$00,$F4,$00,$19,$00,$FC,$00,$1B,$00,$04,$80
    .byte $F0,$1D,$00,$F4,$F0,$1F,$00,$FC,$F0,$21,$00,$04,$00,$23,$00,$F4
    .byte $00,$25,$00,$FC,$00,$27,$00,$04,$80,$F0,$29,$00,$F4,$F0,$2B,$00
    .byte $FC,$F0,$2D,$00,$04,$00,$2F,$00,$F4,$00,$31,$00,$FC,$00,$33,$00
    .byte $04,$80,$F0,$35,$00,$F4,$F0,$37,$00,$FC,$F0,$39,$00,$04,$00,$3B
    .byte $00,$F4,$00,$3D,$00,$FC,$00,$3F,$00,$04,$80
B016_AA3F:
    .byte $F8,$01,$00,$F8,$F8,$03,$00,$00,$80
B016_AA48:
    .byte $F8,$05,$00,$F8,$F8,$07,$00,$00,$80
B016_AA51:
    .byte $F8,$09,$00,$F8,$F8,$0B,$00,$00,$80
B016_AA5A:
    .byte $F8,$07,$40,$F8,$F8,$05,$40,$00,$80,$F8,$0D,$00,$F8,$F8,$0F,$00
    .byte $00,$80,$F8,$11,$00,$F8,$F8,$13,$00,$00,$80,$F8,$15,$00,$F8,$F8
    .byte $17,$00,$00,$80,$F8,$11,$80,$F8,$F8,$13,$80,$00,$80,$F8,$19,$00
    .byte $F4,$F8,$1B,$00,$FC,$F8,$1D,$00,$04,$80,$F8,$1F,$00,$F4,$F8,$21
    .byte $00,$FC,$F8,$23,$00,$04,$80,$F8,$25,$00,$F4,$F8,$27,$00,$FC,$F8
    .byte $29,$00,$04,$80,$F8,$2B,$00,$F4,$F8,$2D,$00,$FC,$F8,$2F,$00,$04
    .byte $80
B016_AABB:
    .byte $F8,$01,$00,$F8,$F8,$03,$00,$00,$80
B016_AAC4:
    .byte $F8,$05,$00,$F8,$F8,$07,$00,$00,$80
B016_AACD:
    .byte $F8,$09,$00,$F8,$F8,$0B,$00,$00,$80
B016_AAD6:
    .byte $F8,$0D,$00,$F8,$F8,$0F,$00,$00,$80
B016_AADF:
    .byte $F8,$11,$00,$F8,$F8,$13,$00,$00,$80
B016_AAE8:
    .byte $F8,$0D,$80,$F8,$F8,$0F,$80,$00,$80
B016_AAF1:
    .byte $F8,$09,$80,$F8,$F8,$0B,$80,$00,$80
B016_AAFA:
    .byte $F8,$05,$80,$F8,$F8,$07,$80,$00,$80
B016_AB03:
    .byte $F8,$03,$C0,$F8,$F8,$01,$C0,$00,$80
B016_AB0C:
    .byte $F8,$07,$C0,$F8,$F8,$05,$C0,$00,$80
B016_AB15:
    .byte $F8,$0B,$C0,$F8,$F8,$09,$C0,$00,$80
B016_AB1E:
    .byte $F8,$0F,$C0,$F8,$F8,$0D,$C0,$00,$80
B016_AB27:
    .byte $F8,$13,$40,$F8,$F8,$11,$40,$00,$80
B016_AB30:
    .byte $F8,$0F,$40,$F8,$F8,$0D,$40,$00,$80
B016_AB39:
    .byte $F8,$0B,$40,$F8,$F8,$09,$40,$00,$80
B016_AB42:
    .byte $F8,$07,$40,$F8,$F8,$05,$40,$00,$80
; data region $02CB4B-$02CB6B (sprite): bank 016 $AB4B-$AB6B: Aero Engine: sprite list $AB4B-$AB6B (frame 0 of list $A8F2): 8 sprites of 4 bytes (Y offset, tile, attribute, X offset) and the $80 end byte, read by DrawMetasprite $FA8E (LDA ($12),Y, CMP #$80)
    .byte $F0,$25,$00,$F0,$F0,$27,$00,$F8,$F0,$29,$00,$00,$F0,$2B,$00,$08
    .byte $00,$2D,$00,$F0,$00,$2F,$00,$F8,$00,$31,$00,$00,$00,$2B,$80,$08
    .byte $80
B016_AB6C:
    .addr B016_AB70             ; AB6C
    .addr B016_ACE2             ; AB6E
B016_AB70:
    LDA ShooterPlayerFlags,X    ; AB70
    AND #$20                    ; AB72
    BEQ B016_AB77               ; AB74
    RTS                         ; AB76
B016_AB77:
    LDY PlayerMoveSpeed         ; AB77
    LDA PadHeld1                ; AB79
    AND #$03                    ; AB7B
    ASL A                       ; AB7D
    TAX                         ; AB7E
    LDA B016_ABB3,X             ; AB7F
    STA WorkVecX                ; AB82
    LDA B016_ABB3+1,X           ; AB84
    STA WorkVecX+1              ; AB87
    JSR JmpE0                   ; AB89
    LDA PadHeld1                ; AB8C
    LSR A                       ; AB8E
    LSR A                       ; AB8F
    AND #$03                    ; AB90
    ASL A                       ; AB92
    TAX                         ; AB93
    LDA B016_ABBB,X             ; AB94
    STA WorkVecX                ; AB97
    LDA B016_ABBB+1,X           ; AB99
    STA WorkVecX+1              ; AB9C
    JSR JmpE0                   ; AB9E
    LDA PadPressed1             ; ABA1
    AND #$80                    ; ABA3
    BEQ B016_ABAF               ; ABA5
    LDA #$13                    ; ABA7
    STA SndRequest              ; ABA9
    JSR AeroEngineFireShots     ; ABAC
B016_ABAF:
    JSR AeroEngineUpdateInvincibility; ABAF
    RTS                         ; ABB2
B016_ABB3:
; data region $02CBB3-$02CBB3 (table): bank 016 $ABB3: low byte of word 0 ($ABC3) of the four-word jump table $ABB3, read by LDA $ABB3,X at $AB7F (high byte by the LDA at $AB84, then JSR JmpE0) with X = (PadHeld1 AND 3) * 2, the left/right bits; a traced run of Aero Engine reads it there with X = 0
    .addr B016_ABC3             ; ABB3
    .addr B016_ABD9             ; ABB5
    .addr B016_ABE8             ; ABB7
; data region $02CBB9-$02CBBA (table): bank 016 $ABB9-$ABBA: entry 3 ($ABC3, Left and Right both held) of the word table $ABB3, indexed by PadHeld1 AND 3 like the Air War table $AA4E (LDA $ABB3,X / $ABB4,X at $AB7F/$AB84, then JSR JmpE0)
    .addr B016_ABC3             ; ABB9
B016_ABBB:
    .addr B016_B0A5             ; ABBB
    .addr B016_ABF7             ; ABBD
    .addr B016_AC0E             ; ABBF
; data region $02CBC1-$02CBC2 (table): bank 016 $ABC1-$ABC2: entry 3 ($B0A5, Up and Down both held) of the word table $ABBB, indexed by PadHeld1 / 4 AND 3 like the Air War table $AA56 (LDA $ABBB,X / $ABBC,X at $AB94/$AB99, then JSR JmpE0)
    .addr B016_B0A5             ; ABC1
B016_ABC3:
    LDA ShooterPlayerFrame      ; ABC3
    CMP #$05                    ; ABC5
    BEQ B016_ABD0               ; ABC7
    BCS B016_ABCE               ; ABC9
    INC ShooterPlayerFrame      ; ABCB
    RTS                         ; ABCD
B016_ABCE:
    DEC ShooterPlayerFrame      ; ABCE
B016_ABD0:
    RTS                         ; ABD0
B016_ABD1:
; data region $02CBD1-$02CBD2 (unused): bank 016 $ABD1-$ABD2: entries 0 and 1 ($01, $02) of the 8-byte step table $ABD1 ($01-$05, $04, $03, $02), read by ADC/SBC $ABD1,Y at $ABDC/$ABEB/$ABFA/$AC11 with Y = PlayerMoveSpeed $D2; the only store to $D2 in banks 010-01F is STA $D2 at $F9FA after LDA #$02, so Y is always 2 and only entry 2 ($ABD3) is read; the same table as Air War's $AA83
    .byte $01,$02,$03
; data region $02CBD4-$02CBD8 (unused): bank 016 $ABD4-$ABD8: entries 3-7 ($04, $05, $04, $03, $02) of the 8-byte step table $ABD1, read by ADC/SBC $ABD1,Y at $ABDC/$ABEB/$ABFA/$AC11 with Y = PlayerMoveSpeed $D2; never read: the only store to $D2 in banks 010-01F is STA $D2 at $F9FA after LDA #$02 (see the line for $02CBD1), so Y is always 2 and only entry 2 ($ABD3) is read; no recording read them
    .byte $04,$05,$04,$03,$02
B016_ABD9:
    LDA ShooterPlayerX          ; ABD9
    SEC                         ; ABDB
    ADC B016_ABD1,Y             ; ABDC
    CMP #$E8                    ; ABDF
    BCC B016_ABE5               ; ABE1
    LDA #$E8                    ; ABE3
B016_ABE5:
    STA ShooterPlayerX          ; ABE5
    RTS                         ; ABE7
B016_ABE8:
    LDA ShooterPlayerX          ; ABE8
    CLC                         ; ABEA
    SBC B016_ABD1,Y             ; ABEB
    CMP #$10                    ; ABEE
    BCS B016_ABF4               ; ABF0
    LDA #$10                    ; ABF2
B016_ABF4:
    STA ShooterPlayerX          ; ABF4
    RTS                         ; ABF6
B016_ABF7:
    LDA ShooterPlayerY          ; ABF7
    SEC                         ; ABF9
    ADC B016_ABD1,Y             ; ABFA
    CMP #$BC                    ; ABFD
    BCC B016_AC03               ; ABFF
    LDA #$BC                    ; AC01
B016_AC03:
    STA ShooterPlayerY          ; AC03
    LDA ShooterPlayerFrame      ; AC05
    CMP #$0A                    ; AC07
    BEQ B016_AC0D               ; AC09
    INC ShooterPlayerFrame      ; AC0B
B016_AC0D:
    RTS                         ; AC0D
B016_AC0E:
    LDA ShooterPlayerY          ; AC0E
    SEC                         ; AC10
    SBC B016_ABD1,Y             ; AC11
    CMP #$10                    ; AC14
    BCS B016_AC1A               ; AC16
    LDA #$10                    ; AC18
B016_AC1A:
    STA ShooterPlayerY          ; AC1A
    LDA ShooterPlayerFrame      ; AC1C
    CMP #$00                    ; AC1E
    BEQ B016_AC24               ; AC20
    DEC ShooterPlayerFrame      ; AC22
B016_AC24:
    RTS                         ; AC24
B016_AC25:
; data region $02CC25-$02CC25 (table): bank 016 $AC25: entry 0 (1 shot, power 0) of the three-byte shot-count table $AC25, read by LDA $AC25,Y at $AC2A and LDX $AC25,Y at $AC35 in AeroEngineFireShots with Y = ShotPower $D9, which is 0 from InitShooterPlayer (STX $D9 at $FA11) until the first INC $D9 at $B5A8, so every shot before a power-up reads entry 0; the index range is 0-2 (INC only while it is not 2)
    .byte $01
; data region $02CC26-$02CC27 (table): bank 016 $AC26-$AC27: entries 1-2 of the shot-count table $AC25 ($01-$03), read by LDA $AC25,Y at $AC2A in AeroEngineFireShots (and LDX $AC25,Y at $AC35) with Y = ShotPower
    .byte $02,$03
AeroEngineFireShots:
; FindFreeShotSlots for 1-3 shots by power $D9 and starts each (type 1)
    LDY ShotPower               ; AC28
    LDA B016_AC25,Y             ; AC2A
    JSR FindFreeShotSlots       ; AC2D
    BPL B016_AC33               ; AC30
    RTS                         ; AC32
B016_AC33:
    LDY ShotPower               ; AC33
    LDX B016_AC25,Y             ; AC35
B016_AC38:
    LDY $0683,X                 ; AC38
    LDA #$9E                    ; AC3B
    STA a:ObjRecord,Y           ; AC3D
    LDA #$01                    ; AC40
    STA ShotType,Y              ; AC42
    JSR AeroEngineSetShotStart  ; AC45
    JSR AeroEngineGetShotSpeed  ; AC48
    LDA WorkVecX                ; AC4B
    STA ObjAnimSet,Y            ; AC4D
    LDA WorkVecX+1              ; AC50
    STA ObjDispX,Y              ; AC52
    DEX                         ; AC55
    BNE B016_AC38               ; AC56
    RTS                         ; AC58
AeroEngineGetShotSpeed:
; $E0/$E1: straight right (X speed 8) below power 2, else a spread from the tables at $AC73/$AC77
    LDA ShotPower               ; AC59
    CMP #$02                    ; AC5B
    BCS B016_AC68               ; AC5D
    LDA #$08                    ; AC5F
    STA WorkVecX                ; AC61
    LDA #$00                    ; AC63
    STA WorkVecX+1              ; AC65
    RTS                         ; AC67
B016_AC68:
    LDA B016_AC73,X             ; AC68
    STA WorkVecX                ; AC6B
    LDA B016_AC77,X             ; AC6D
    STA WorkVecX+1              ; AC70
    RTS                         ; AC72
B016_AC73:
; data region $02CC73-$02CC7A (table): bank 016 $AC73-$AC7A: the two 4-byte tables $AC73 and $AC77, read by LDA $AC73,X / LDA $AC77,X at $AC68/$AC6D (shot speeds into WorkVecX)
    .byte $08,$08,$08,$08
B016_AC77:
    .byte $00,$F8,$08,$00
AeroEngineSetShotStart:
; jump table on power $D9: frame and start position of a shot at the player
    LDA ShotPower               ; AC7B
    JSR JumpTableY              ; AC7D
    .word AeroEngineShotStartSingle; AC80
; data region $02CC82-$02CC85 (table): bank 016 $AC82-$AC85: entries 1-2 (AeroEngineShotStartDouble, AeroEngineShotStartSpread) of the JumpTableY table after JSR JumpTableY at $AC7D in AeroEngineSetShotStart, indexed by ShotPower (0-2; INC ShotPower at $B5A8 stops at 2)
    .word AeroEngineShotStartDouble; AC82
    .word AeroEngineShotStartSpread; AC84
AeroEngineShotStartSingle:
; X = player X + 8, Y = player Y
    LDA B016_ACD6,X             ; AC86
    STA ShotFrame,Y             ; AC89
    LDA ShooterPlayerX          ; AC8C
    CLC                         ; AC8E
    ADC #$08                    ; AC8F
    STA ShotX,Y                 ; AC91
    LDA ShooterPlayerY          ; AC94
    STA ObjXFrac,Y              ; AC96
    RTS                         ; AC99
AeroEngineShotStartDouble:
; X = player X + 8, Y alternates player Y + 8 / - 8 ($DA)
    INC ShotAlternate           ; AC9A
    LDA B016_ACDA,X             ; AC9C
    STA ShotFrame,Y             ; AC9F
    LDA ShooterPlayerX          ; ACA2
    CLC                         ; ACA4
    ADC #$08                    ; ACA5
    STA ShotX,Y                 ; ACA7
    LDA ShotAlternate           ; ACAA
    AND #$01                    ; ACAC
    BNE B016_ACB9               ; ACAE
    LDA ShooterPlayerY          ; ACB0
    CLC                         ; ACB2
    ADC #$08                    ; ACB3
    STA ObjXFrac,Y              ; ACB5
    RTS                         ; ACB8
B016_ACB9:
    LDA ShooterPlayerY          ; ACB9
    SEC                         ; ACBB
    SBC #$08                    ; ACBC
    STA ObjXFrac,Y              ; ACBE
    RTS                         ; ACC1
AeroEngineShotStartSpread:
; X = player X + 8, Y = player Y, frame from $ACDE
    LDA B016_ACDE,X             ; ACC2
    STA ShotFrame,Y             ; ACC5
    LDA ShooterPlayerX          ; ACC8
    CLC                         ; ACCA
    ADC #$08                    ; ACCB
    STA ShotX,Y                 ; ACCD
    LDA ShooterPlayerY          ; ACD0
    STA ObjXFrac,Y              ; ACD2
    RTS                         ; ACD5
B016_ACD6:
; data region $02CCD6-$02CCD6 (table): bank 016 $ACD6-$ACD6: entry 0 of the 4-byte frame table $ACD6, read by LDA $ACD6,X at $AC86 in AeroEngineShotStartSingle
    .byte $00,$00
; data region $02CCD8-$02CCE1 (table): bank 016 $ACD8-$ACE1: entries 2-3 of the frame table $ACD6 (LDA $ACD6,X at $AC86), the 4-byte table $ACDA (LDA $ACDA,X at $AC9C) and the 4-byte table $ACDE (LDA $ACDE,X at $ACC2)
    .byte $00,$00
B016_ACDA:
    .byte $00,$00,$00,$00
B016_ACDE:
    .byte $00,$01,$02,$00
B016_ACE2:
    LDA ShooterFrameCount       ; ACE2
    AND #$1F                    ; ACE4
    BEQ B016_ACE9               ; ACE6
    RTS                         ; ACE8
B016_ACE9:
    INC ShooterPlayerFrame      ; ACE9
    LDA ShooterPlayerFrame      ; ACEB
    CMP #$04                    ; ACED
    BNE B016_AD40               ; ACEF
    DEC $0663                   ; ACF1
    LDA $0663                   ; ACF4
    BNE B016_AD33               ; ACF7
    LDA #$00                    ; ACF9
    STA $066B                   ; ACFB
    JSR AeroEngineSpawnGameOver ; ACFE
    RTS                         ; AD01
AeroEngineSpawnGameOver:
; player off ($98 >>= 1), bullet slot 0 = type 8 at X $80, Y $80, at rest
    LSR ShooterPlayerFlags      ; AD02
    LDY #$00                    ; AD04
    LDA #$8A                    ; AD06
    STA ObjStepYHi,Y            ; AD08
    LDA #$08                    ; AD0B
    STA ObjStepXLo,Y            ; AD0D
    LDA #$80                    ; AD10
    STA ObjAccelXLo,Y           ; AD12
    STA $0600,Y                 ; AD15
    LDA #$00                    ; AD18
    STA ObjAccelYFrac,Y         ; AD1A
    STA ObjAccelYHi,Y           ; AD1D
    STA ObjHitTop2,Y            ; AD20
    STA ObjHitBottom2,Y         ; AD23
    STA ObjClearMark,Y          ; AD26
    STA $0610,Y                 ; AD29
    STA $0620,Y                 ; AD2C
    STA $0630,Y                 ; AD2F
    RTS                         ; AD32
B016_AD33:
    JSR InitShooterPlayer       ; AD33
    LDA ShooterPlayerFlags      ; AD36
    ORA #$40                    ; AD38
    STA ShooterPlayerFlags      ; AD3A
    LDA #$80                    ; AD3C
    STA InvincibleTimer         ; AD3E
B016_AD40:
    RTS                         ; AD40
B016_AD41:
; data region $02CD41-$02CD41 (table): bank 016 $AD41: low byte of entry 0 ($AD47, a lone RTS) of the three-word Aero Engine shot handler table $AD41, read by LDA $AD41,Y at $A5D0 in AeroEngineRunShot with Y = 2 * shot type; the high byte is the table line at $02CD42, read by the next LDA at $A5D5; not shown: that a shot of type 0 is ever run (entry 1 holds the same $AD47 and is the one recordings read)
    .byte $47
B016_AD42:
; data region $02CD42-$02CD42 (table): bank 016 $AD42-$AD42: high byte of entry 0 ($AD47) of the shot handler table $AD41, read by LDA $AD41,Y / $AD42,Y at $A5D0/$A5D5 in AeroEngineRunShot with Y = 2 * shot type, then JMP ($00E0)
    .byte $AD
    .addr B016_AD47             ; AD43
; data region $02CD45-$02CD46 (table): bank 016 $AD45-$AD46: entry 2 ($AD47) of the shot handler table $AD41, read by LDA $AD41,Y / $AD42,Y at $A5D0/$A5D5 in AeroEngineRunShot
    .byte $47,$AD
B016_AD47:
    RTS                         ; AD47
B016_AD48:
; data region $02CD48-$02CD48 (table): bank 016 $AD48: low byte of entry 0 ($AD98, a lone RTS) of the Aero Engine enemy handler table $AD48 (40 entries), read by LDA $AD48,Y at $A6A0 in AeroEngineRunEnemy with Y = 2 * enemy type; the high byte is the table line at $02CD49, read by the next LDA at $A6A5; not shown: that an enemy of type 0 is ever run (no recording executes $AD98)
    .byte $98
B016_AD49:
; data region $02CD49-$02CD49 (table): bank 016 $AD49-$AD49: high byte of entry 0 ($AD98) of the enemy handler table $AD48 (40 entries), read by LDA $AD48,Y / $AD49,Y at $A6A0/$A6A5 in AeroEngineRunEnemy with Y = 2 * enemy type, then JMP ($00E0)
    .byte $AD
    .addr AeroEngineAnimateEnemy; AD4A
    .byte $9F,$AD,$AF,$AD,$D2,$AD,$2A,$AE,$4B,$AE
    .addr B016_AEDB             ; AD56
    .byte $3A,$AF,$4E,$AF,$DE,$AF,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD
    .byte $98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD
    .byte $98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD,$98,$AD
    .byte $9B,$B0
; data region $02CD8A-$02CD97 (table): bank 016 $AD8A-$AD97: entries 33-39 ($B0A5) of the enemy handler table $AD48, read by LDA $AD48,Y / $AD49,Y at $A6A0/$A6A5 in AeroEngineRunEnemy
    .byte $A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0,$A5,$B0
; data region $02CD98-$02CD98 (code): bank 016 $AD98-$AD98: RTS: the handler of enemy types 0 and 11-31 (their entries $AD98 in the enemy handler table $AD48, JMP ($00E0) at $A6AA)
    RTS                         ; AD98
AeroEngineAnimateEnemy:
; StepEnemyAnimation with $38 (3 frames, delay 8)
    LDA #$38                    ; AD99
    JSR StepEnemyAnimation      ; AD9B
    RTS                         ; AD9E
    JSR AeroEngineAnimateEnemy  ; AD9F
    LDA #$20                    ; ADA2
    LDY ObjHitBy,X              ; ADA4
    BMI B016_ADAC               ; ADA7
    JMP AddEnemySpeedY          ; ADA9
B016_ADAC:
    JMP SubEnemySpeedY          ; ADAC
    JSR AeroEngineAnimateEnemy  ; ADAF
    LDA ObjShooterByte46,X      ; ADB2
    BEQ B016_ADB8               ; ADB5
    RTS                         ; ADB7
B016_ADB8:
    LDA ObjSpeedXHi,X           ; ADB8
    BPL B016_ADBE               ; ADBB
    RTS                         ; ADBD
B016_ADBE:
    INC ObjShooterByte46,X      ; ADBE
    LDA ObjHitBy,X              ; ADC1
    BMI B016_ADCC               ; ADC4
    LDA #$01                    ; ADC6
    STA ObjHandlerLo,X          ; ADC8
    RTS                         ; ADCB
B016_ADCC:
    LDA #$FF                    ; ADCC
    STA ObjHandlerLo,X          ; ADCE
    RTS                         ; ADD1
    JSR AeroEngineAnimateEnemy  ; ADD2
    LDA ObjShooterByte46,X      ; ADD5
    CMP #$02                    ; ADD8
    BNE B016_ADDD               ; ADDA
    RTS                         ; ADDC
B016_ADDD:
    LDA ObjShooterByte46,X      ; ADDD
    BEQ B016_ADE6               ; ADE0
    JSR AeroEngineEnemyFire     ; ADE2
    RTS                         ; ADE5
B016_ADE6:
    LDA ObjSpeedXHi,X           ; ADE6
    CMP #$B0                    ; ADE9
    BCS B016_ADF0               ; ADEB
    INC ObjShooterByte46,X      ; ADED
B016_ADF0:
    RTS                         ; ADF0
AeroEngineEnemyFire:
; every 32 frames: a bullet (type 1) moving left (X speed $FC) from 16 pixels left of the enemy; $0570 + 1
    LDA ShooterFrameCount       ; ADF1
    AND #$1F                    ; ADF3
    BEQ B016_ADF8               ; ADF5
    RTS                         ; ADF7
B016_ADF8:
    JSR FindFreeBulletSlot      ; ADF8
    BPL B016_ADFE               ; ADFB
    RTS                         ; ADFD
B016_ADFE:
    INC ObjShooterByte46,X      ; ADFE
    LDA #$8F                    ; AE01
    STA ObjStepYHi,Y            ; AE03
    LDA #$01                    ; AE06
    STA ObjStepXLo,Y            ; AE08
    LDA #$00                    ; AE0B
    STA ObjAccelYFrac,Y         ; AE0D
    LDA #$FC                    ; AE10
    STA $0620,Y                 ; AE12
    LDA #$00                    ; AE15
    STA ObjHitBottom2,Y         ; AE17
    LDA ObjHitBy,X              ; AE1A
    STA ObjAccelXLo,Y           ; AE1D
    LDA ObjSpeedXHi,X           ; AE20
    SEC                         ; AE23
    SBC #$10                    ; AE24
    STA $0600,Y                 ; AE26
    RTS                         ; AE29
    JSR AeroEngineAnimateEnemy  ; AE2A
    LDA ObjShooterByte46,X      ; AE2D
    CMP #$01                    ; AE30
    BNE B016_AE35               ; AE32
    RTS                         ; AE34
B016_AE35:
    LDA ObjSpeedXHi,X           ; AE35
    CMP #$40                    ; AE38
    BCC B016_AE3D               ; AE3A
    RTS                         ; AE3C
B016_AE3D:
    INC ObjShooterByte46,X      ; AE3D
    LDA #$00                    ; AE40
    STA ObjAngle,X              ; AE42
    LDA #$02                    ; AE45
    STA ObjHandlerLo,X          ; AE47
    RTS                         ; AE4A
    JSR AeroEngineAnimateEnemy  ; AE4B
    LDA ObjShooterByte46,X      ; AE4E
    JSR JumpTableY              ; AE51
    .word AeroEngineEnemy6Wait  ; AE54
    .word AeroEngineEnemy6Attack; AE56
    .word AeroEngineEnemy6Fly   ; AE58
AeroEngineEnemy6Wait:
; enemy type 6 phase 0: counts $0550 to $20, then next phase and X speed $04D0 = 0
    INC ObjProBank,X            ; AE5A
    LDA ObjProBank,X            ; AE5D
    CMP #$20                    ; AE60
    BNE B016_AE71               ; AE62
    INC ObjShooterByte46,X      ; AE64
    LDA #$00                    ; AE67
    STA ObjProBank,X            ; AE69
    LDA #$00                    ; AE6C
    STA ObjAngle,X              ; AE6E
B016_AE71:
    RTS                         ; AE71
AeroEngineEnemy6Attack:
; phase 1: AeroEngineFollowPlayerY and AeroEngineEnemyFireType2; after 256 frames ($0550) next phase and X speed $FE (leaves left)
    JSR AeroEngineFollowPlayerY ; AE72
    JSR AeroEngineEnemyFireType2; AE75
    INC ObjProBank,X            ; AE78
    LDA ObjProBank,X            ; AE7B
    BNE B016_AE88               ; AE7E
    INC ObjShooterByte46,X      ; AE80
    LDA #$FE                    ; AE83
    STA ObjAngle,X              ; AE85
B016_AE88:
    RTS                         ; AE88
AeroEngineFollowPlayerY:
; Y speed $0510 = +1 or -1 toward the player's Y $9C; unchanged when equal
    LDA ObjHitBy,X              ; AE89
    CMP ShooterPlayerY          ; AE8C
    BNE B016_AE91               ; AE8E
    RTS                         ; AE90
B016_AE91:
    LDA ObjHitBy,X              ; AE91
    CMP ShooterPlayerY          ; AE94
    BCS B016_AE9E               ; AE96
    LDA #$01                    ; AE98
    STA ObjHandlerLo,X          ; AE9A
    RTS                         ; AE9D
B016_AE9E:
    LDA #$FF                    ; AE9E
    STA ObjHandlerLo,X          ; AEA0
    RTS                         ; AEA3
AeroEngineEnemyFireType2:
; every 32 frames: a bullet (type 2) moving left (X speed $FC) from 16 pixels left of the enemy (AeroEngineEnemyFire without the phase step)
    LDA ShooterFrameCount       ; AEA4
    AND #$1F                    ; AEA6
    BEQ B016_AEAB               ; AEA8
    RTS                         ; AEAA
B016_AEAB:
    JSR FindFreeBulletSlot      ; AEAB
    BPL B016_AEB1               ; AEAE
    RTS                         ; AEB0
B016_AEB1:
    LDA #$8F                    ; AEB1
    STA ObjStepYHi,Y            ; AEB3
    LDA #$02                    ; AEB6
    STA ObjStepXLo,Y            ; AEB8
    LDA #$00                    ; AEBB
    STA ObjAccelYFrac,Y         ; AEBD
    LDA #$FC                    ; AEC0
    STA $0620,Y                 ; AEC2
    LDA #$00                    ; AEC5
    STA ObjHitBottom2,Y         ; AEC7
    LDA ObjHitBy,X              ; AECA
    STA ObjAccelXLo,Y           ; AECD
    LDA ObjSpeedXHi,X           ; AED0
    SEC                         ; AED3
    SBC #$10                    ; AED4
    STA $0600,Y                 ; AED6
    RTS                         ; AED9
AeroEngineEnemy6Fly:
; phase 2: RTS (keeps its velocity)
    RTS                         ; AEDA
B016_AEDB:
    JSR SetEnemyFrameDiv8       ; AEDB
    LDA ObjShooterByte46,X      ; AEDE
    JSR JumpTableY              ; AEE1
    .word AeroEngineEnemyTurnStart; AEE4
    .word AeroEngineEnemyTurnUp ; AEE6
    .word AeroEngineEnemyTurnDown; AEE8
    .word AeroEngineEnemyFly    ; AEEA
AeroEngineEnemyTurnStart:
; phase 0 (from $AEDB): waits until X < $80, then phase 1 (turn one way) or 2 (the other) by the sign of Y
    LDA ObjSpeedXHi,X           ; AEEC
    BPL B016_AEF2               ; AEEF
    RTS                         ; AEF1
B016_AEF2:
    LDA ObjHitBy,X              ; AEF2
    BMI B016_AEFB               ; AEF5
    INC ObjShooterByte46,X      ; AEF7
    RTS                         ; AEFA
B016_AEFB:
    LDA #$02                    ; AEFB
    STA ObjShooterByte46,X      ; AEFD
    RTS                         ; AF00
AeroEngineEnemyTurnUp:
; phase 1: direction + 1, speed 2 (SetEnemyVelocity), AeroEngineEnemyEndTurn
    INC ObjSpriteAttr,X         ; AF01
    LDY #$02                    ; AF04
    JSR SetEnemyVelocity        ; AF06
    JSR AeroEngineEnemyEndTurn  ; AF09
    RTS                         ; AF0C
AeroEngineEnemyTurnDown:
; phase 2: direction - 1, speed 2, AeroEngineEnemyEndTurn
    DEC ObjSpriteAttr,X         ; AF0D
    LDY #$02                    ; AF10
    JSR SetEnemyVelocity        ; AF12
    JSR AeroEngineEnemyEndTurn  ; AF15
    RTS                         ; AF18
AeroEngineEnemyEndTurn:
; when direction $0560 & $7F reaches $0550: phase 3, Y speed 0, X speed $FE (straight left)
    LDA ObjSpriteAttr,X         ; AF19
    AND #$7F                    ; AF1C
    CMP ObjProBank,X            ; AF1E
    BNE B016_AF38               ; AF21
    LDA #$03                    ; AF23
    STA ObjShooterByte46,X      ; AF25
    LDA #$00                    ; AF28
    STA ObjAnimListLo,X         ; AF2A
    STA ObjHandlerLo,X          ; AF2D
    STA ObjParent,X             ; AF30
    LDA #$FE                    ; AF33
    STA ObjAngle,X              ; AF35
B016_AF38:
    RTS                         ; AF38
AeroEngineEnemyFly:
; phase 3: RTS
    RTS                         ; AF39
; data region $02CF3A-$02CF3A (code): bank 016 $AF3A: opcode of JSR $DE9E, the first instruction of the enemy handler $AF3A (entry 8, word at $AD58, of the enemy handler table $AD48; AeroEngineRunEnemy jumps through it); the rest is the code region at $02CF3B; its CPU-read flag alone is the discarded read after the RTS at $AF39
    JSR SetEnemyFrameDiv8       ; AF3A
    LDA ObjSpeedXHi,X           ; AF3D
    BPL B016_AF43               ; AF40
    RTS                         ; AF42
B016_AF43:
    LDA #$02                    ; AF43
    JSR SteerTowardPlayer       ; AF45
    LDY #$02                    ; AF48
    JSR SetEnemyVelocity        ; AF4A
    RTS                         ; AF4D
    LDA ObjShooterByte46,X      ; AF4E
    CMP #$01                    ; AF51
    BNE B016_AF59               ; AF53
    JSR AeroEngineEnemy9Leave   ; AF55
    RTS                         ; AF58
B016_AF59:
    LDA ObjSpeedXHi,X           ; AF59
    CMP #$80                    ; AF5C
    BCC B016_AF61               ; AF5E
    RTS                         ; AF60
B016_AF61:
    LDA #$00                    ; AF61
    STA ObjParent,X             ; AF63
    STA ObjAngle,X              ; AF66
    LDA #$02                    ; AF69
    JSR SteerTowardPlayer       ; AF6B
    JSR SetEnemyFrameDiv8       ; AF6E
    LDY #$04                    ; AF71
    LDA ObjSpriteAttr,X         ; AF73
    JSR GetDirectionVelocity    ; AF76
    INC ObjProBank,X            ; AF79
    LDA ObjProBank,X            ; AF7C
    CMP #$00                    ; AF7F
    BNE B016_AF86               ; AF81
    INC ObjShooterByte46,X      ; AF83
B016_AF86:
    LDA ShooterFrameCount       ; AF86
    AND #$3F                    ; AF88
    BEQ B016_AF8D               ; AF8A
    RTS                         ; AF8C
B016_AF8D:
    JSR FindFreeBulletSlot      ; AF8D
    BPL B016_AF93               ; AF90
    RTS                         ; AF92
B016_AF93:
    LDA #$8F                    ; AF93
    STA ObjStepYHi,Y            ; AF95
    LDA #$04                    ; AF98
    STA ObjStepXLo,Y            ; AF9A
    LDA #$00                    ; AF9D
    STA ObjAccelYFrac,Y         ; AF9F
    LDA WorkVecX                ; AFA2
    STA $0610,Y                 ; AFA4
    LDA WorkVecX+1              ; AFA7
    STA $0620,Y                 ; AFA9
    LDA WorkVecY                ; AFAC
    STA ObjHitTop2,Y            ; AFAE
    LDA WorkVecY+1              ; AFB1
    STA ObjHitBottom2,Y         ; AFB3
    LDA ObjHitBy,X              ; AFB6
    STA ObjAccelXLo,Y           ; AFB9
    LDA ObjSpeedXHi,X           ; AFBC
    STA $0600,Y                 ; AFBF
    RTS                         ; AFC2
AeroEngineEnemy9Leave:
; enemy type 9 after its attack ($0570 = 1): Y speed $0510 = +2 in the lower half of the screen, -2 in the upper half (Y fraction speed 0)
    LDA ObjHitBy,X              ; AFC3
    BMI B016_AFD3               ; AFC6
    LDA #$00                    ; AFC8
    STA ObjAnimListLo,X         ; AFCA
    LDA #$FE                    ; AFCD
    STA ObjHandlerLo,X          ; AFCF
    RTS                         ; AFD2
B016_AFD3:
    LDA #$00                    ; AFD3
    STA ObjAnimListLo,X         ; AFD5
    LDA #$02                    ; AFD8
    STA ObjHandlerLo,X          ; AFDA
    RTS                         ; AFDD
    LDA ObjShooterByte46,X      ; AFDE
    JSR JumpTableY              ; AFE1
; data region $02CFE4-$02CFE9 (table): bank 016 $AFE4-$AFE9: entries 0-2 ($AFEA, $AFFD, $B066) of the JumpTableY table after JSR JumpTableY at $AFE1 in the enemy handler $AFDE, indexed by the phase $0570,X
    .word AeroEngineEnemy10Enter; AFE4
    .word AeroEngineEnemy10Attack; AFE6
    .word AeroEngineEnemy10Move ; AFE8
AeroEngineEnemy10Enter:
; enemy type 10 phase 0: flies in until X < $C0, then next phase and X speed 0
; data region $02CFEA-$02D062 (code): bank 016 $AFEA-$B062: phases $AFEA, $AFFD (with subroutine $B012: three bullets through $FB8D, Y offsets from the table $B063) of the enemy handler $AFDE, entries 0-1 of its JumpTableY table at $AFE4
    LDA ObjSpeedXHi,X           ; AFEA
    CMP #$C0                    ; AFED
    BCS B016_AFFC               ; AFEF
    INC ObjShooterByte46,X      ; AFF1
    LDA #$00                    ; AFF4
    STA ObjParent,X             ; AFF6
    STA ObjAngle,X              ; AFF9
B016_AFFC:
    RTS                         ; AFFC
AeroEngineEnemy10Attack:
; phase 1: AeroEngineEnemy10FireSpread for 256 frames ($0550), then next phase with Y speed +2
    INC ObjProBank,X            ; AFFD
    LDA ObjProBank,X            ; B000
    BNE B016_B00E               ; B003
    INC ObjShooterByte46,X      ; B005
    LDA #$02                    ; B008
    STA ObjHandlerLo,X          ; B00A
    RTS                         ; B00D
B016_B00E:
    JSR AeroEngineEnemy10FireSpread; B00E
    RTS                         ; B011
AeroEngineEnemy10FireSpread:
; every 64 frames: three bullets (type 4) moving left (X speed $F5) from 16 pixels left of the enemy, at Y +12, 0 and -12 (table $B063)
    LDA ShooterFrameCount       ; B012
    AND #$3F                    ; B014
    BEQ B016_B019               ; B016
    RTS                         ; B018
B016_B019:
    LDA #$03                    ; B019
    JSR FindFreeBulletSlots     ; B01B
    BPL B016_B021               ; B01E
    RTS                         ; B020
B016_B021:
    LDA ObjSpeedXHi,X           ; B021
    STA WorkVecX                ; B024
    LDA ObjHitBy,X              ; B026
    STA WorkVecX+1              ; B029
    STX ShooterLoopCount        ; B02B
    LDX #$03                    ; B02D
B016_B02F:
    LDY $0683,X                 ; B02F
    LDA WorkVecX                ; B032
    SEC                         ; B034
    SBC #$10                    ; B035
    STA $0600,Y                 ; B037
    LDA WorkVecX+1              ; B03A
    CLC                         ; B03C
    ADC B016_B062,X             ; B03D
    STA ObjAccelXLo,Y           ; B040
    LDA #$8F                    ; B043
    STA ObjStepYHi,Y            ; B045
    LDA #$04                    ; B048
    STA ObjStepXLo,Y            ; B04A
    LDA #$00                    ; B04D
    STA ObjHitBottom2,Y         ; B04F
    STA ObjAccelYFrac,Y         ; B052
    STA $0630,Y                 ; B055
    LDA #$F5                    ; B058
    STA $0620,Y                 ; B05A
    DEX                         ; B05D
    BNE B016_B02F               ; B05E
    LDX ShooterLoopCount        ; B060
B016_B062:
    RTS                         ; B062
; data region $02D063-$02D065 (table): bank 016 $B063-$B065: 3-byte table $B063 ($0C, $00, $F4), read by ADC $B062,X at $B03D with X = 3, 2, 1 (the bullet Y offsets of $B012)
    .byte $0C,$00,$F4
AeroEngineEnemy10Move:
; phase 2: up and down, the Y speed $0510 turned round at Y $A8 or more and below $20; after 256 frames back to phase 1 with Y speed 0
; data region $02D066-$02D099 (code): bank 016 $B066-$B099: phase $B066 of the enemy handler $AFDE (entry 2 of its JumpTableY table at $AFE4): INC $0550,X / ... / RTS at $B099
    INC ObjProBank,X            ; B066
    LDA ObjProBank,X            ; B069
    BNE B016_B07C               ; B06C
    LDA #$01                    ; B06E
    STA ObjShooterByte46,X      ; B070
    LDA #$00                    ; B073
    STA ObjAnimListLo,X         ; B075
    STA ObjHandlerLo,X          ; B078
    RTS                         ; B07B
B016_B07C:
    LDA ObjHitBy,X              ; B07C
    CMP #$A8                    ; B07F
    BCC B016_B08F               ; B081
B016_B083:
    LDA ObjHandlerLo,X          ; B083
    EOR #$FF                    ; B086
    CLC                         ; B088
    ADC #$01                    ; B089
    STA ObjHandlerLo,X          ; B08B
    RTS                         ; B08E
B016_B08F:
    LDA ObjHitBy,X              ; B08F
    CMP #$20                    ; B092
    BCS B016_B099               ; B094
    JMP B016_B083               ; B096
B016_B099:
    RTS                         ; B099
; data region $02D09A-$02D09A (unused): bank 016 $B09A-$B09A: RTS after the RTS at $B099 that ends phase $B066: no branch, operand, data word or lo/hi pair in bank 016 reaches $B09A
    .byte $60
    LDA #$58                    ; B09B
    JSR StepEnemyAnimation      ; B09D
    BNE B016_B0A4               ; B0A0
    LSR EngineSpeedOld,X        ; B0A2
B016_B0A4:
    RTS                         ; B0A4
B016_B0A5:
    RTS                         ; B0A5
B016_B0A6:
; data region $02D0A6-$02D0A6 (table): bank 016 $B0A6: low byte of entry 0 ($B0CA) of the Aero Engine bullet handler table $B0A6, read by LDA $B0A6,Y at $A767 in AeroEngineRunBullet with Y = 2 * bullet type; the high byte is the table line at $02D0A7, read by the next LDA at $A76C; not shown: that a bullet of type 0 is ever run (no recording executes $B0CA)
    .byte $CA
B016_B0A7:
; data region $02D0A7-$02D0A7 (table): bank 016 $B0A7-$B0A7: high byte of entry 0 of the bullet handler table $B0A6, read by LDA $B0A6,Y / $B0A7,Y at $A767/$A76C in AeroEngineRunBullet with Y = 2 * bullet type, then JMP ($00E0)
    .byte $B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$C9,$B0,$B8
    .byte $B0
    INC $0630,X                 ; B0B8
    LDA $0630,X                 ; B0BB
    BNE B016_B0C8               ; B0BE
    LSR ObjStepYHi,X            ; B0C0
    LDA #$01                    ; B0C3
    STA $0665                   ; B0C5
B016_B0C8:
    RTS                         ; B0C8
    RTS                         ; B0C9
    .byte $FE,$30,$06,$BD,$30,$06,$4A,$4A,$29,$03,$9D,$A0,$05,$60
AeroEngineUpdateInvincibility:
; after a respawn $9D counts down, player blinks (bit 0 of $98), bits $41 cleared at the end
    LDA InvincibleTimer         ; B0D8
    BEQ B016_B0EA               ; B0DA
    DEC InvincibleTimer         ; B0DC
    BEQ B016_B0EB               ; B0DE
    AND #$03                    ; B0E0
    BNE B016_B0EA               ; B0E2
    LDA ShooterPlayerFlags      ; B0E4
    EOR #$01                    ; B0E6
    STA ShooterPlayerFlags      ; B0E8
B016_B0EA:
    RTS                         ; B0EA
B016_B0EB:
    LDA ShooterPlayerFlags      ; B0EB
    AND #$BE                    ; B0ED
    STA ShooterPlayerFlags      ; B0EF
    RTS                         ; B0F1
B016_B0F2:
    DEC $0643                   ; B0F2
B016_B0F5:
    RTS                         ; B0F5
AeroEngineRunWaveScript:
; when the wave script runs and not paused: every ($066F mask) frames, waits $0643 frames or runs the next command
    LDA $066B                   ; B0F6
    BEQ B016_B0F5               ; B0F9
    LDA ShooterPaused           ; B0FB
    BNE B016_B0F5               ; B0FD
    INC $066C                   ; B0FF
    LDA $066C                   ; B102
    AND $066F                   ; B105
    BNE B016_B0F5               ; B108
    LDA $0643                   ; B10A
    BNE B016_B0F2               ; B10D
AeroEngineRunWaveCommand:
; command byte at ($CD) through the table at $B291
    LDY #$00                    ; B10F
    LDA (WaveScriptPtr),Y       ; B111
    INY                         ; B113
    ASL A                       ; B114
    TAX                         ; B115
    LDA B016_B291,X             ; B116
    STA WorkVecX                ; B119
    LDA B016_B291+1,X           ; B11B
    STA WorkVecX+1              ; B11E
    JMP (WorkVecX)              ; B120
B016_B123:
; data region $02D123-$02D13D (code): bank 016 $B123-$B13D: handler $B123, entry 37 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #$0F                    ; B123
    LDX #$0F                    ; B125
B016_B127:
    STA PaletteCopy+16,X        ; B127
    DEX                         ; B12A
    BPL B016_B127               ; B12B
    LDX #$20                    ; B12D
B016_B12F:
    STA Unused0190,X            ; B12F
    DEX                         ; B132
    BPL B016_B12F               ; B133
    LDA ShooterPlayerFlags      ; B135
    ORA #$20                    ; B137
    STA ShooterPlayerFlags      ; B139
    JMP StepWaveScript          ; B13B
B016_B13E:
; data region $02D13E-$02D13E (code): bank 016 $B13E-$B13E: handler $B13E, entry 38 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    RTS                         ; B13E
; data region $02D13F-$02D143 (unused): bank 016 $B13F-$B143: LDA #$02 / JMP AdvanceWaveScript after the RTS of wave command handler $B13E (entry $26): nothing jumps to $B13F (no operand, table entry or lo/hi pair in bank 016); the same two instructions form the next handler $B144
    .byte $A9,$02,$4C,$8B,$FE
B016_B144:
; data region $02D144-$02D148 (code): bank 016 $B144-$B148: handler $B144, entry 39 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #$02                    ; B144
    JMP AdvanceWaveScript       ; B146
B016_B149:
; data region $02D149-$02D149 (code): bank 016 $B149-$B149: handler $B149, entry 40 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    RTS                         ; B149
; data region $02D14A-$02D14C (unused): bank 016 $B14A-$B14C: JMP StepWaveScript $FE95 after the RTS of wave command handler $B149 (entry $28): no operand, data word or lo/hi immediate pair in bank 016 gives $B14A, and no recording executes it
    JMP StepWaveScript          ; B14A
B016_B14D:
; data region $02D14D-$02D152 (code): bank 016 $B14D-$B152: handler $B14D, entry 41 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    JSR AeroEngineDestroyAllEnemies; B14D
    JMP StepWaveScript          ; B150
B016_B153:
; data region $02D153-$02D15B (code): bank 016 $B153-$B15B: handler $B153, entry 42 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA WaveWaitDone            ; B153
    BEQ B016_B15E               ; B155
    LDA #$00                    ; B157
    STA WaveWaitDone            ; B159
    JMP StepWaveScript          ; B15B
B016_B15E:
    RTS                         ; B15E
B016_B15F:
    .byte $4C,$95,$FE,$4C,$95,$FE,$60
B016_B166:
    .byte $AD,$6B,$06,$49,$01,$8D,$6B,$06,$A9,$01,$4C,$8B,$FE
B016_B173:
    LDA (WaveScriptPtr),Y       ; B173
    STA $066F                   ; B175
    LDA #$02                    ; B178
    JMP AdvanceWaveScript       ; B17A
B016_B17D:
; data region $02D17D-$02D186 (code): bank 016 $B17D-$B186: handler $B17D, entry 34 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA (WaveScriptPtr),Y       ; B17D
    STA $0643                   ; B17F
    LDA #$02                    ; B182
    JMP AdvanceWaveScript       ; B184
B016_B187:
    LDA (WaveScriptPtr),Y       ; B187
    STA MapSpeedX               ; B189
    STA ScrollSpeedCopy         ; B18B
    STA SavedScrollSpeed        ; B18D
    LDA #$02                    ; B18F
    JMP AdvanceWaveScript       ; B191
B016_B194:
    LDA (WaveScriptPtr),Y       ; B194
    STA SndRequest              ; B196
    LDA #$02                    ; B199
    JMP AdvanceWaveScript       ; B19B
B016_B19E:
; data region $02D19E-$02D1A3 (code): bank 016 $B19E-$B1A3: handler $B19E, entry 47 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #$01                    ; B19E
    STA $0665                   ; B1A0
    RTS                         ; B1A3
B016_B1A4:
; data region $02D1A4-$02D1A4 (code): bank 016 $B1A4-$B1A4: handler $B1A4, entry 36 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    RTS                         ; B1A4
B016_B1A5:
    LDX $066D                   ; B1A5
    INC $066D                   ; B1A8
    LDA (WaveScriptPtr),Y       ; B1AB
    STA $064F,X                 ; B1AD
    LDA WaveScriptPtr           ; B1B0
    CLC                         ; B1B2
    ADC #$02                    ; B1B3
    STA WaveScriptPtr           ; B1B5
    STA $0653,X                 ; B1B7
    LDA WaveScriptPtr+1         ; B1BA
    ADC #$00                    ; B1BC
    STA WaveScriptPtr+1         ; B1BE
    STA $0657,X                 ; B1C0
    JMP AeroEngineRunWaveCommand; B1C3
B016_B1C6:
    DEC $066D                   ; B1C6
    LDA #$01                    ; B1C9
    JSR AdvanceWaveScript       ; B1CB
    JMP AeroEngineRunWaveCommand; B1CE
B016_B1D1:
    LDX $066D                   ; B1D1
    DEX                         ; B1D4
    LDA $064F,X                 ; B1D5
    CMP #$FF                    ; B1D8
    BNE B016_B1DF               ; B1DA
    JMP B016_B1E4               ; B1DC
B016_B1DF:
    DEC $064F,X                 ; B1DF
    BEQ B016_B1C6               ; B1E2
B016_B1E4:
    LDA $0653,X                 ; B1E4
    STA WaveScriptPtr           ; B1E7
    LDA $0657,X                 ; B1E9
    STA WaveScriptPtr+1         ; B1EC
    JMP AeroEngineRunWaveCommand; B1EE
; data region $02D1F1-$02D1F2 (unused): bank 016 $B1F1-$B1F2: two bytes $08 $08 between the JMP $B10F at $B1EE that ends the loop-end wave command and the uncalled routine $B1F3. Certain: nothing reads or runs them: no absolute operand, data word or lo/hi immediate pair in bank 016 or the fixed banks 01E/01F gives $B1F1/$B1F2 (no instruction of bank 016 loads the immediate $B1), no indexed operand of decoded code has its base in the 255 bytes below, the instruction before them is a JMP, and no recording touches them. Air War has the same two bytes at $B40C (bank 015) before its copy of the routine ($B40E). Inferred: constants that belonged to that uncalled routine, which asks for 8 free enemy slots (LDA #$08 / JSR $B267 at $B21B) and creates 8 enemies per mask bit (CPY #$08 at $B23D)
    .byte $08,$08
; data region $02D1F3-$02D1F4 (unused): bank 016 $B1F3-$B1F4: start of a routine $B1F3 that nothing in bank 016 calls or points to (LDA #$B2 / STA $E9 / LDA #$5A / STA $E8 / JSR AllocEnemyChrBank $FBC7 / ...): the same routine as the unused $B40E in Air War (bank 015); the JMP $B1F3 operands at $B1C6/$B1D5/$B1E4 are in bank 018 and jump within it, and no recording executes it
    .byte $A9,$B2
; data region $02D1F5-$02D1FF (unused): bank 016 $B1F5-$B1FF: STA $E9 / LDA #$5A / STA $E8 / JSR AllocEnemyChrBank $FBC7 / BCC $B203, the middle of the routine $B1F3 that nothing calls (its start is the unused region at $02D1F3, its end the one at $02D20B): no JSR/JMP operand, table word or lo/hi immediate pair in bank 016 or the fixed banks gives $B1F3-$B1FF (the byte pairs $FE,$B1 at $B172/$B186 are the operand end of JMP $FE8B followed by an LDA ($CD),Y opcode); the CPU-read flag on $B1F5 is the discarded read of the taken branch at $B108 (page crossing)
    .byte $85,$E9,$A9,$5A,$85,$E8,$20,$C7,$FB,$90,$03
; data region $02D200-$02D20A (unused): bank 016 $B200-$B20A: JMP $B245 / LDY #$01 / LDA ($CD),Y / STA $E0 / INY and the opcode of LDA ($CD),Y, the middle of the routine $B1F3 that nothing calls (its start is the line for $02D1F5, its end the line for $02D20B; BCC $B203 at $B1FE skips the JMP); no operand, table word or lo/hi immediate pair in bank 016 or the fixed banks gives $B1F3 or an address in this range (the JMP $B245 operand at $B201 is its own). The bytes carry read flags and no execution flag: they are the wrong-page dummy reads of the indexed reads of the data block at $B2FE, whose bytes $B300-$B30A lie across the page
    .byte $4C,$45,$B2,$A0,$01,$B1,$CD,$85,$E0,$C8,$B1
; data region $02D20B-$02D249 (unused): bank 016 $B20B-$B249: rest of the routine $B1F3 that nothing calls (see the line at $B1F3): mask loop over the 15 bits at ($CD)+1, JSR $B267, JSR $FD74, ORA $B24A,Y / LDA $B252,Y into $0490,X, ending LDA #$03 / JMP AdvanceWaveScript $FE8B at $B245-$B249
    .byte $CD,$85,$E1,$A9,$0F,$85,$D0,$46,$E1,$66,$E0,$B0,$03,$4C,$41,$B2
    .byte $A9,$08,$20,$67,$B2,$30,$03,$4C,$45,$B2,$A0,$00,$98,$48,$20,$74
    .byte $FD,$68,$A8,$B5,$B0,$19,$4A,$B2,$B5,$B0,$B9,$52,$B2,$9D,$90,$04
    .byte $E8,$C8,$C0,$08,$D0,$E6,$C6,$D0,$10,$CD,$A9,$03,$4C,$8B,$FE
; data region $02D24A-$02D266 (unused): bank 016 $B24A-$B266: data of the unused routine $B1F3: the 8-byte tables $B24A (ORA $B24A,Y at $B230) and $B252 (LDA $B252,Y at $B235) and the 13-byte formation record $B25A it puts in WorkX for AllocEnemyChrBank (LDA #$B2 / STA $E9 / LDA #$5A / STA $E8); the same bytes as $B465-$B481 in bank 015
    .byte $00,$20,$20,$20,$20,$20,$20,$20,$00,$10,$10,$10,$10,$10,$10,$10
    .byte $0B,$30,$00,$02,$00,$80,$15,$00,$00,$02,$00,$05,$32
; data region $02D267-$02D290 (unused): bank 016 $B267-$B290: subroutine $B267 called only by JSR $B267 at $B21D inside the unused routine $B1F3 (the same code as $B482 in bank 015): it counts free enemy slots and returns LDA #$FF / RTS at $B28E when there are none
    .byte $85,$E4,$A9,$00,$85,$E6,$A9,$21,$38,$E5,$E4,$85,$E7,$A6,$E6,$A4
    .byte $E4,$A9,$00,$15,$B0,$E8,$88,$D0,$FA,$0A,$B0,$03,$A6,$E6,$60,$E6
    .byte $E6,$A5,$E6,$C5,$E7,$D0,$E6,$A9,$FF,$60
B016_B291:
    .addr B016_B2F3             ; B291
    .addr B016_B30B             ; B293
    .addr B016_B323             ; B295
    .addr B016_B33B             ; B297
    .addr B016_B353             ; B299
    .addr B016_B36B             ; B29B
    .addr B016_B383             ; B29D
    .addr B016_B39B             ; B29F
    .addr B016_B3B3             ; B2A1
    .addr B016_B3CB             ; B2A3
    .addr B016_B3E8             ; B2A5
    .addr B016_B3E8             ; B2A7
    .addr B016_B3E8             ; B2A9
    .addr B016_B3E8             ; B2AB
    .addr B016_B3E8             ; B2AD
    .addr B016_B3E8             ; B2AF
    .addr B016_B3E8             ; B2B1
    .addr B016_B3E8             ; B2B3
    .addr B016_B30B             ; B2B5
    .addr B016_B323             ; B2B7
    .addr B016_B353             ; B2B9
    .addr B016_B36B             ; B2BB
    .addr B016_B2F3             ; B2BD
    .addr B016_B2F3             ; B2BF
    .addr B016_B2F3             ; B2C1
    .addr B016_B2F3             ; B2C3
    .addr B016_B2F3             ; B2C5
    .addr B016_B2F3             ; B2C7
    .addr B016_B2F3             ; B2C9
    .addr B016_B2F3             ; B2CB
    .addr B016_B2F3             ; B2CD
    .addr B016_B2F3             ; B2CF
    .addr B016_B166             ; B2D1
    .addr B016_B173             ; B2D3
    .addr B016_B17D             ; B2D5
    .addr B016_B187             ; B2D7
    .addr B016_B1A4             ; B2D9
    .addr B016_B123             ; B2DB
    .addr B016_B13E             ; B2DD
    .addr B016_B144             ; B2DF
    .addr B016_B149             ; B2E1
    .addr B016_B14D             ; B2E3
    .addr B016_B153             ; B2E5
    .addr B016_B15F             ; B2E7
    .addr B016_B1A5             ; B2E9
    .addr B016_B1D1             ; B2EB
    .addr StepWaveScript        ; B2ED
    .addr B016_B19E             ; B2EF
    .addr B016_B194             ; B2F1
B016_B2F3:
    LDA #>B016_B2FE             ; B2F3
    STA WorkY                   ; B2F5
    LDA #<B016_B2FE             ; B2F7
    STA WorkX                   ; B2F9
    JMP SpawnWaveFormation      ; B2FB
B016_B2FE:
    .byte $02,$06,$17,$38,$03,$80,$01,$FE,$00,$00,$00,$02,$11
B016_B30B:
    LDA #>B016_B316             ; B30B
    STA WorkY                   ; B30D
    LDA #<B016_B316             ; B30F
    STA WorkX                   ; B311
    JMP SpawnWaveFormation      ; B313
B016_B316:
    .byte $02,$06,$17,$38,$03,$80,$02,$FE,$00,$00,$00,$02,$11
B016_B323:
    LDA #>B016_B32E             ; B323
    STA WorkY                   ; B325
    LDA #<B016_B32E             ; B327
    STA WorkX                   ; B329
    JMP SpawnWaveFormation      ; B32B
B016_B32E:
    .byte $02,$2D,$10,$30,$03,$80,$03,$FE,$00,$00,$00,$02,$11
B016_B33B:
    LDA #>B016_B346             ; B33B
    STA WorkY                   ; B33D
    LDA #<B016_B346             ; B33F
    STA WorkX                   ; B341
    JMP SpawnWaveFormation      ; B343
B016_B346:
    .byte $02,$2D,$10,$30,$03,$80,$04,$FF,$00,$00,$00,$02,$11
B016_B353:
    LDA #>B016_B35E             ; B353
    STA WorkY                   ; B355
    LDA #<B016_B35E             ; B357
    STA WorkX                   ; B359
    JMP SpawnWaveFormation      ; B35B
B016_B35E:
    .byte $02,$09,$19,$39,$03,$80,$05,$FE,$00,$00,$00,$02,$11
B016_B36B:
    LDA #>B016_B376             ; B36B
    STA WorkY                   ; B36D
    LDA #<B016_B376             ; B36F
    STA WorkX                   ; B371
    JMP SpawnWaveFormation      ; B373
B016_B376:
    .byte $02,$09,$19,$39,$03,$80,$06,$FE,$00,$00,$00,$02,$11
B016_B383:
    LDA #>B016_B38E             ; B383
    STA WorkY                   ; B385
    LDA #<B016_B38E             ; B387
    STA WorkX                   ; B389
    JMP SpawnWaveFormation      ; B38B
B016_B38E:
    .byte $03,$01,$21,$30,$03,$80,$07,$FE,$00,$60,$60,$02,$11
B016_B39B:
; data region $02D39B-$02D3A5 (code): bank 016 $B39B-$B3A5: handler $B39B, entry 7 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #>B016_B3A6             ; B39B
    STA WorkY                   ; B39D
    LDA #<B016_B3A6             ; B39F
    STA WorkX                   ; B3A1
    JMP SpawnWaveFormation      ; B3A3
B016_B3A6:
; data region $02D3A6-$02D3B2 (table): bank 016 $B3A6-$B3B2: 13-byte enemy formation record $B3A6: handler $B39B (entry 7 of the Aero Engine wave-script command table $B291) sets WorkX/WorkY ($E8/$E9) to it (LDA #$B3 / STA $E9 / LDA #$A6 / STA $E8) and jumps to SpawnWaveFormation $FBB9, which reads it through (WorkX),Y (AllocEnemyChrBank $FC05, SetEnemyPalette0 $FCB1 / SetEnemyPalette1 $FC44, SpawnWaveEnemies)
    .byte $03,$01,$21,$30,$03,$80,$08,$FE,$00,$00,$60,$02,$11
B016_B3B3:
; data region $02D3B3-$02D3BD (code): bank 016 $B3B3-$B3BD: handler $B3B3, entry 8 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #>B016_B3BE             ; B3B3
    STA WorkY                   ; B3B5
    LDA #<B016_B3BE             ; B3B7
    STA WorkX                   ; B3B9
    JMP SpawnWaveFormation      ; B3BB
B016_B3BE:
; data region $02D3BE-$02D3CA (table): bank 016 $B3BE-$B3CA: 13-byte enemy formation record $B3BE: handler $B3B3 (entry 8 of the Aero Engine wave-script command table $B291) sets WorkX/WorkY ($E8/$E9) to it (LDA #$B3 / STA $E9 / LDA #$BE / STA $E8) and jumps to SpawnWaveFormation $FBB9, which reads it through (WorkX),Y (AllocEnemyChrBank $FC05, SetEnemyPalette0 $FCB1 / SetEnemyPalette1 $FC44, SpawnWaveEnemies)
    .byte $03,$01,$21,$30,$03,$80,$09,$FE,$00,$00,$60,$02,$11
B016_B3CB:
; data region $02D3CB-$02D3DA (code): bank 016 $B3CB-$B3DA: handler $B3CB, entry 9 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    LDA #$01                    ; B3CB
    STA $065F                   ; B3CD
    LDA #<B016_B3DB             ; B3D0
    STA WorkX                   ; B3D2
    LDA #>B016_B3DB             ; B3D4
    STA WorkY                   ; B3D6
    JMP SpawnWaveFormation      ; B3D8
B016_B3DB:
; data region $02D3DB-$02D3E7 (table): bank 016 $B3DB-$B3E7: 13-byte enemy formation record $B3DB: handler $B3CB (entry 9 of the Aero Engine wave-script command table $B291) sets WorkX/WorkY ($E8/$E9) to it (LDA #$DB / STA $E8 / LDA #$B3 / STA $E9) and jumps to SpawnWaveFormation $FBB9, which reads it through (WorkX),Y (AllocEnemyChrBank, InitEnemyFromRecord $FD32 with Y = 5-12, entry mode byte 4)
    .byte $03,$08,$18,$38,$03,$80,$0A,$FE,$00,$00,$00,$40,$13
B016_B3E8:
; data region $02D3E8-$02D3E8 (code): bank 016 $B3E8-$B3E8: handler $B3E8, entry 10 of the Aero Engine wave-script command table $B291 (instructions decoded from that entry)
    RTS                         ; B3E8
AeroEngineCheckCollisions:
; odd frames AeroEngineCheckShotHits, even frames AeroEngineCheckPlayerHitsEnemy and AeroEngineCheckBulletHitsPlayer
    LDA ShooterPaused           ; B3E9
    BNE B016_B401               ; B3EB
    LDA ShooterPlayerType       ; B3ED
    CMP #$04                    ; B3EF
    BEQ B016_B401               ; B3F1
    LDA ShooterFrameCount       ; B3F3
    LSR A                       ; B3F5
    BCC B016_B3FB               ; B3F6
    JMP AeroEngineCheckShotHits ; B3F8
B016_B3FB:
    JSR AeroEngineCheckPlayerHitsEnemy; B3FB
    JSR AeroEngineCheckBulletHitsPlayer; B3FE
B016_B401:
    RTS                         ; B401
AeroEngineCheckShotHits:
; every live, hittable enemy with HP against all shots
    LDX #$00                    ; B402
B016_B404:
    TXA                         ; B404
    PHA                         ; B405
    LDA EngineSpeedOld,X        ; B406
    BPL B016_B41E               ; B408
    AND #$40                    ; B40A
    BNE B016_B41E               ; B40C
    LDA ObjHitTop,X             ; B40E
    BEQ B016_B41E               ; B411
    JSR AeroEngineGetEnemyBox   ; B413
    LDY #$0F                    ; B416
B016_B418:
    JSR AeroEngineCheckShotHitsEnemy; B418
    DEY                         ; B41B
    BPL B016_B418               ; B41C
B016_B41E:
    PLA                         ; B41E
    TAX                         ; B41F
    INX                         ; B420
    CPX #$10                    ; B421
    BNE B016_B404               ; B423
    RTS                         ; B425
AeroEngineCheckShotHitsEnemy:
; shot Y against the enemy box; on a hit stop testing this enemy
    TYA                         ; B426
    PHA                         ; B427
    LDA a:ObjRecord,Y           ; B428
    BPL B016_B43D               ; B42B
    LDA ShotType,Y              ; B42D
    BEQ B016_B43D               ; B430
    JSR AeroEngineTestShotOverlap; B432
    BCS B016_B43D               ; B435
    PLA                         ; B437
    PLA                         ; B438
    PLA                         ; B439
    JMP B016_B41E               ; B43A
B016_B43D:
    PLA                         ; B43D
    TAY                         ; B43E
    RTS                         ; B43F
AeroEngineTestShotOverlap:
; shot position / 2 within $EA/$EB of the enemy centre $E8/$E9: AeroEngineDamageEnemy, carry clear
    LDA ShotX,Y                 ; B440
    LSR A                       ; B443
    SEC                         ; B444
    SBC WorkX                   ; B445
    BPL B016_B44E               ; B447
    EOR #$FF                    ; B449
    CLC                         ; B44B
    ADC #$01                    ; B44C
B016_B44E:
    CMP WorkHalfWidth           ; B44E
    BCS B016_B469               ; B450
    LDA ObjXFrac,Y              ; B452
    LSR A                       ; B455
    SEC                         ; B456
    SBC WorkY                   ; B457
    BPL B016_B460               ; B459
    EOR #$FF                    ; B45B
    CLC                         ; B45D
    ADC #$01                    ; B45E
B016_B460:
    CMP WorkHalfHeight          ; B460
    BCS B016_B469               ; B462
    JSR AeroEngineDamageEnemy   ; B464
    CLC                         ; B467
    RTS                         ; B468
B016_B469:
    SEC                         ; B469
    RTS                         ; B46A
AeroEngineGetEnemyBox:
; $E8/$E9 = enemy X/Y / 2, half sizes from the table at $BC91 + 4
    LDA ObjSpeedXHi,X           ; B46B
    LSR A                       ; B46E
    STA WorkX                   ; B46F
    LDA ObjHitBy,X              ; B471
    LSR A                       ; B474
    STA WorkY                   ; B475
    LDA ObjAnimFrames,X         ; B477
    ASL A                       ; B47A
    TAY                         ; B47B
    LDA B016_BC91,Y             ; B47C
    CLC                         ; B47F
    ADC #$04                    ; B480
    STA WorkHalfWidth           ; B482
    LDA B016_BC92,Y             ; B484
    CLC                         ; B487
    ADC #$04                    ; B488
    STA WorkHalfHeight          ; B48A
    RTS                         ; B48C
AeroEngineDestroyAllEnemies:
; wave command $29: AeroEngineDestroyEnemy for each of the 16 enemy slots in use ($B0,X bit 7); the wave script does not have this command
; data region $02D48D-$02D48D (code): bank 016 $B48D: opcode of LDX #$0F, the first instruction of the subroutine $B48D (loop over the 16 enemy slots, JSR $B4E5 for each live one), called by JSR $B48D at $B14D and JMP $B48D at $B49A; the rest is the code region at $02D48E; its CPU-read flag alone is the discarded read after the RTS at $B48C
    LDX #$0F                    ; B48D
B016_B48F:
    LDA EngineSpeedOld,X        ; B48F
    BPL B016_B496               ; B491
    JSR AeroEngineDestroyEnemy  ; B493
B016_B496:
    DEX                         ; B496
    BPL B016_B48F               ; B497
    RTS                         ; B499
; data region $02D49A-$02D4A9 (unused): bank 016 $B49A-$B4A9: JMP $B48D at $B49A and a routine $B49D (LDX #$0F / LDA $B0,X / BPL $B4A9 / JSR $B4E5 / DEX / BPL $B49F / RTS) that nothing calls: no operand, data word or lo/hi immediate pair in bank 016 gives $B49A or $B49D, and no recording executes it (the same pair as $B704-$B713 in bank 015)
    .byte $4C,$8D,$B4,$A2,$0F,$B5,$B0,$10,$06,$20,$E5,$B4,$CA,$10,$F6,$60
AeroEngineRemoveShot:
; clears bit 7 of shot Y's $A0 flags
    LDA a:ObjRecord,Y           ; B4AA
    AND #$7F                    ; B4AD
    STA a:ObjRecord,Y           ; B4AF
    RTS                         ; B4B2
B016_B4B3:
    RTS                         ; B4B3
AeroEngineDamageEnemy:
; AeroEngineStartHitFlash; removes the shot (kept if it has bit 6 on a last hit); HP $0530 - 1, at 0 score and the death handler from $B5AE
    JSR AeroEngineStartHitFlash ; B4B4
    LDA ObjHitTop,X             ; B4B7
    BMI AeroEngineRemoveShot    ; B4BA
    CMP #$01                    ; B4BC
    BNE B016_B4C7               ; B4BE
    LDA a:ObjRecord,Y           ; B4C0
    AND #$40                    ; B4C3
    BNE B016_B4CA               ; B4C5
B016_B4C7:
    JSR AeroEngineRemoveShot    ; B4C7
B016_B4CA:
    DEC ObjHitTop,X             ; B4CA
    BNE B016_B4B3               ; B4CD
    JSR AeroEngineAddEnemyScore ; B4CF
    LDA ObjAnimFrames,X         ; B4D2
    ASL A                       ; B4D5
    TAY                         ; B4D6
    LDA B016_B5AE,Y             ; B4D7
    STA WorkVecX                ; B4DA
    LDA B016_B5AE+1,Y           ; B4DC
    STA WorkVecX+1              ; B4DF
    JMP (WorkVecX)              ; B4E1
B016_B4E4:
; data region $02D4E4-$02D4FB (code): bank 016 $B4E4-$B4FB: subroutine $B4E5 called by JSR at $B493 (in code reached from handler $B14D, entry 41 of the Aero Engine wave-script command table $B291) (instructions decoded from that entry)
    RTS                         ; B4E4
AeroEngineDestroyEnemy:
; enemy X with HP $0530 not negative: jumps to its death handler from the table at $B5AE, as AeroEngineDamageEnemy at HP 0 but without the score
    LDA ObjHitTop,X             ; B4E5
    BMI B016_B4E4               ; B4E8
    LDA ObjAnimFrames,X         ; B4EA
    ASL A                       ; B4ED
    TAY                         ; B4EE
    LDA B016_B5AE,Y             ; B4EF
    STA WorkVecX                ; B4F2
    LDA B016_B5AE+1,Y           ; B4F4
    STA WorkVecX+1              ; B4F7
    JMP (WorkVecX)              ; B4F9
; data region $02D4FC-$02D4FD (unused): bank 016 $B4FC-$B4FD: two RTS bytes after the JMP ($00E0) at $B4F9 that ends $B4E5: no branch, operand, data word or lo/hi pair in bank 016 reaches $B4FC/$B4FD
    .byte $60,$60
AeroEngineCheckPlayerHitsEnemy:
; player box against every live enemy: types >= $25 are pick-ups, others kill the player unless invincible
    LDA ShooterPlayerType       ; B4FE
    BNE B016_B559               ; B500
    LDA ShooterPlayerX          ; B502
    LSR A                       ; B504
    STA WorkX                   ; B505
    LDA ShooterPlayerY          ; B507
    LSR A                       ; B509
    STA WorkY                   ; B50A
    LDA #$0F                    ; B50C
    STA ShooterLoopCount        ; B50E
B016_B510:
    LDX ShooterLoopCount        ; B510
    LDA EngineSpeedOld,X        ; B512
    BPL B016_B555               ; B514
    LDA EngineSpeedOld,X        ; B516
    AND #$20                    ; B518
    BNE B016_B555               ; B51A
    LDA ObjAnimFrames,X         ; B51C
    ASL A                       ; B51F
    TAY                         ; B520
    LDA B016_BC91,Y             ; B521
    CLC                         ; B524
    ADC #$02                    ; B525
    STA WorkHalfWidth           ; B527
    LDA ObjSpeedXHi,X           ; B529
    LSR A                       ; B52C
    SEC                         ; B52D
    SBC WorkX                   ; B52E
    BPL B016_B537               ; B530
    EOR #$FF                    ; B532
    CLC                         ; B534
    ADC #$01                    ; B535
B016_B537:
    CMP WorkHalfWidth           ; B537
    BCS B016_B555               ; B539
    LDA B016_BC92,Y             ; B53B
    CLC                         ; B53E
    ADC #$02                    ; B53F
    STA WorkHalfHeight          ; B541
    LDA ObjHitBy,X              ; B543
    LSR A                       ; B546
    SEC                         ; B547
    SBC WorkY                   ; B548
    BPL B016_B551               ; B54A
    EOR #$FF                    ; B54C
    CLC                         ; B54E
    ADC #$01                    ; B54F
B016_B551:
    CMP WorkHalfHeight          ; B551
    BCC B016_B55A               ; B553
B016_B555:
    DEC ShooterLoopCount        ; B555
    BPL B016_B510               ; B557
B016_B559:
    RTS                         ; B559
B016_B55A:
    LDA ObjAnimFrames,X         ; B55A
    SEC                         ; B55D
    SBC #$25                    ; B55E
    BCS B016_B58D               ; B560
    BIT ShooterPlayerFlags      ; B562
    BVS B016_B555               ; B564
    LDA ObjHitTop,X             ; B566
    BEQ B016_B555               ; B569
    JMP AeroEngineKillPlayer    ; B56B
AeroEngineKillPlayer:
; unless invincible: sound $12, player type 1 (exploding), frame 0, invincible bit
    BIT ShooterPlayerFlags      ; B56E
    BVS B016_B58C               ; B570
    LDA #$12                    ; B572
    STA SndRequest              ; B574
    LDY #$00                    ; B577
B016_B579:
    LDA #$01                    ; B579
    STA ShooterPlayerType       ; B57B
    LDA #$00                    ; B57D
    STA ShooterPlayerFrame      ; B57F
    STA InvincibleTimer         ; B581
    DEY                         ; B583
    BPL B016_B579               ; B584
    LDA ShooterPlayerFlags      ; B586
    ORA #$40                    ; B588
    STA ShooterPlayerFlags      ; B58A
B016_B58C:
    RTS                         ; B58C
B016_B58D:
    LDA #$10                    ; B58D
    STA SndRequest              ; B58F
    LSR EngineSpeedOld,X        ; B592
    LDA #$00                    ; B594
    STA AeroEngineUnused9E      ; B596
    LDA ObjSpeedYLo,X           ; B598
    CMP PowerUpKind             ; B59B
    BNE B016_B5AB               ; B59D
    LDA ShotPower               ; B59F
    CMP #$02                    ; B5A1
    BNE B016_B5A8               ; B5A3
    JMP AeroEngineAddEnemyScore ; B5A5
B016_B5A8:
    INC ShotPower               ; B5A8
    RTS                         ; B5AA
B016_B5AB:
    STA PowerUpKind             ; B5AB
    RTS                         ; B5AD
B016_B5AE:
; data region $02D5AE-$02D5BB (table): bank 016 $B5AE-$B5BB: entries 0-6 of the word table $B5AE (47 entries, $B5AE-$B60B), read by LDA $B5AE,Y / $B5AF,Y at $B4EF/$B4F4 with Y = 2 * enemy type, then JMP ($00E0) at $B4F9
    .addr B016_B641             ; B5AE
    .addr B016_B641             ; B5B0
    .addr B016_B641             ; B5B2
    .addr B016_B641             ; B5B4
    .addr B016_B641             ; B5B6
    .addr B016_B641             ; B5B8
    .addr B016_B641             ; B5BA
    .addr B016_B641             ; B5BC
; data region $02D5BE-$02D60B (table): bank 016 $B5BE-$B60B: entries 8-46 of the word table $B5AE, read by LDA $B5AE,Y / $B5AF,Y at $B4EF/$B4F4 with Y = 2 * enemy type
    .addr B016_B641             ; B5BE
    .addr B016_B641             ; B5C0
    .addr B016_B635             ; B5C2
    .addr B016_B641             ; B5C4
    .addr B016_B641             ; B5C6
    .addr B016_B641             ; B5C8
    .addr B016_B641             ; B5CA
    .addr B016_B641             ; B5CC
    .addr B016_B641             ; B5CE
    .addr B016_B641             ; B5D0
    .addr B016_B641             ; B5D2
    .addr B016_B641             ; B5D4
    .addr B016_B641             ; B5D6
    .addr B016_B641             ; B5D8
    .addr B016_B641             ; B5DA
    .addr B016_B641             ; B5DC
    .addr B016_B641             ; B5DE
    .addr B016_B641             ; B5E0
    .addr B016_B641             ; B5E2
    .addr B016_B641             ; B5E4
    .addr B016_B641             ; B5E6
    .addr B016_B641             ; B5E8
    .addr B016_B641             ; B5EA
    .addr B016_B641             ; B5EC
    .addr B016_B641             ; B5EE
    .addr B016_B641             ; B5F0
    .addr B016_B641             ; B5F2
    .addr B016_B641             ; B5F4
    .addr B016_B641             ; B5F6
    .addr B016_B641             ; B5F8
    .addr B016_B641             ; B5FA
    .addr B016_B641             ; B5FC
    .addr B016_B641             ; B5FE
    .addr B016_B641             ; B600
    .addr B016_B641             ; B602
    .addr B016_B641             ; B604
    .addr B016_B641             ; B606
    .addr B016_B641             ; B608
    .addr B016_B60C             ; B60A
B016_B60C:
    .byte $A9,$20,$9D,$80,$04,$A9,$00,$9D,$70,$05,$A9,$8F,$95,$B0,$A9,$00
    .byte $9D,$90,$04,$9D,$D0,$04,$9D,$10,$05,$9D,$50,$05,$9D,$60,$05,$9D
    .byte $30,$05,$9D,$20,$05
; data region $02D631-$02D640 (code): bank 016 $B631-$B640: end of the handler $B60C (STA $0560,X / RTS) and the handler $B635 (LDA #$00 / STA $065F / LDA #$01 / STA $CF / JMP $B641), entries 46 and 10 of the word table $B5AE (JMP ($00E0) at $B4F9)
    STA ObjSpriteAttr,X         ; B631
    RTS                         ; B634
B016_B635:
    LDA #$00                    ; B635
    STA $065F                   ; B637
    LDA #$01                    ; B63A
    STA WaveWaitDone            ; B63C
    JMP B016_B641               ; B63E
B016_B641:
    LDA #$11                    ; B641
    STA SndRequest              ; B643
    LDA #$20                    ; B646
    STA ObjAnimFrames,X         ; B648
    LDA #$00                    ; B64B
    STA ObjShooterByte46,X      ; B64D
    LDA #$8F                    ; B650
    STA EngineSpeedOld,X        ; B652
    LDA #$00                    ; B654
    STA ObjSpeedYLo,X           ; B656
    STA ObjAngle,X              ; B659
    STA ObjHandlerLo,X          ; B65C
    STA ObjProBank,X            ; B65F
    STA ObjSpriteAttr,X         ; B662
    STA ObjHitTop,X             ; B665
    STA ObjDataPtrLo,X          ; B668
    INC $0666                   ; B66B
    BNE B016_B676               ; B66E
    INC $0667                   ; B670
    LDA $0667                   ; B673
B016_B676:
    LDA $0666                   ; B676
    AND #$0F                    ; B679
    BNE B016_B695               ; B67B
    LDA $0666                   ; B67D
    LSR A                       ; B680
    LSR A                       ; B681
    LSR A                       ; B682
    LSR A                       ; B683
    AND #$07                    ; B684
    ASL A                       ; B686
    TAY                         ; B687
    LDA B016_B699,Y             ; B688
    STA WorkVecX                ; B68B
    LDA B016_B699+1,Y           ; B68D
    STA WorkVecX+1              ; B690
    JMP (WorkVecX)              ; B692
B016_B695:
    RTS                         ; B695
; data region $02D696-$02D696 (unused): bank 016 $B696: opcode $4C of the JMP $B702 whose operand is the unused region at $02D697: no JSR/JMP operand, table word or lo/hi immediate pair in bank 016 or the fixed banks gives $B696, and the RTS at $B695 ends the code before it
    .byte $4C
; data region $02D697-$02D698 (unused): bank 016 $B697-$B698: operand of JMP $B702 at $B696, after the RTS at $B695: no operand, data word or lo/hi immediate pair in bank 016 gives $B696, and no recording executes it
    .byte $02,$B7
B016_B699:
; data region $02D699-$02D6A8 (table): bank 016 $B699-$B6A8: the word table $B699 (8 entries: $B6A9 and $B0A5 alternating), read by LDA $B699,Y / $B69A,Y at $B688/$B68D with Y = ($0666 / 16 AND 7) * 2, then JMP ($00E0) at $B692
    .addr B016_B6A9             ; B699
    .addr B016_B0A5             ; B69B
    .addr B016_B6A9             ; B69D
    .addr B016_B0A5             ; B69F
    .addr B016_B6A9             ; B6A1
    .addr B016_B0A5             ; B6A3
    .addr B016_B6A9             ; B6A5
    .addr B016_B0A5             ; B6A7
B016_B6A9:
; data region $02D6A9-$02D6F6 (code): bank 016 $B6A9-$B6F6: handler $B6A9, entries 0/2/4/6 of the word table $B699 (JMP ($00E0) at $B692): JSR $FBA8 / BPL $B6B2 / DEC $0666 / RTS / LDA #$27 / STA $0480,Y ... (spawns the type-$27 pick-up next to the enemy) / RTS at $B6F6
    JSR FindFreeEnemySlotY      ; B6A9
    BPL B016_B6B2               ; B6AC
    DEC $0666                   ; B6AE
    RTS                         ; B6B1
B016_B6B2:
    LDA #$27                    ; B6B2
    STA ObjAnimFrames,Y         ; B6B4
    LDA #$00                    ; B6B7
    STA ObjSpeedYLo,Y           ; B6B9
    LDA #$14                    ; B6BC
    STA ObjHitBottom,Y          ; B6BE
    LDA #$02                    ; B6C1
    BPL B016_B6C6               ; B6C3
    RTS                         ; B6C5
B016_B6C6:
    STA ShooterLoopCount        ; B6C6
    LDA #$88                    ; B6C8
    ORA ShooterLoopCount        ; B6CA
    STA a:EngineSpeedOld,Y      ; B6CC
    LDA #$FF                    ; B6CF
    STA ObjAngle,Y              ; B6D1
    LDA #$00                    ; B6D4
    STA ObjAnimListLo,Y         ; B6D6
    STA ObjParent,Y             ; B6D9
    STA ObjHandlerLo,Y          ; B6DC
    STA ObjDataPtrLo,Y          ; B6DF
    STA ObjHitTop,Y             ; B6E2
    LDA ObjHitBy,X              ; B6E5
    STA ObjHitBy,Y              ; B6E8
    LDA ObjSpeedXHi,X           ; B6EB
    STA ObjSpeedXHi,Y           ; B6EE
    LDA #$00                    ; B6F1
    STA ObjProBank,Y            ; B6F3
    RTS                         ; B6F6
; data region $02D6F7-$02D6FE (unused): bank 016 $B6F7-$B6FE: the 8-byte table $01 $00 $01 $01 $00 $00 $00 $00 between the RTS at $B6F6 that ends the pick-up drop handler $B6A9 and the stray RTS / uncalled LDA #$25 at $B6FF-$B701: the same bytes as $B8E5-$B8EC of Air War (bank 015, see $02B8E5), where they follow the 8-entry drop table. Certain: nothing reads it: the only indexed operands of bank 016 with a base in the 255 bytes below are LDA $B699,Y / $B69A,Y at $B688/$B68D (Y = ($0666 / 16 AND 7) * 2 = 0-14, last byte $B6A8); the enemy type tables $B5AE/$B5AF end at most at $B6AD; no absolute operand, data word or lo/hi immediate pair in bank 016 or the fixed banks gives $B6F7-$B6FE (the JSR $B6F7 at $B366 and JMP $B6F7 at $B704 are in bank 015 and mean its own $B6F7), and no recording reads it. Inferred: one byte per entry of the 8-entry drop table $B699, left from an earlier drop routine
    .byte $01,$00,$01,$01,$00,$00,$00,$00
; data region $02D6FF-$02D701 (unused): bank 016 $B6FF-$B701: RTS / LDA #$25 (then the RTS at $B702): a stray RTS and an uncalled routine $B700 returning $25; no branch, jump, data word or real immediate lo/hi pair in bank 016 or the fixed banks targets $B6FF or $B700 (the LDA #$00 / LDA #$B7 at $A31C/$A324 build other words), and the only nearby reference, JMP $B702 at $B696, is dead code after the RTS at $B695
    .byte $60,$A9,$25,$60
AeroEngineStartHitFlash:
; when $065F is set, $0661 = 3 (a shot on the boss starts it; seen only with RAM changed)
    LDA $065F                   ; B703
    BEQ B016_B70D               ; B706
    LDA #$03                    ; B708
    STA $0661                   ; B70A
B016_B70D:
    RTS                         ; B70D
AeroEngineAddEnemyScore:
; $0540: low nibble = digit, high nibble = amount; AeroEngineAddScore
    LDA ObjHitBottom,X          ; B70E
    AND #$0F                    ; B711
    STA WorkVecX                ; B713
    LDA ObjHitBottom,X          ; B715
    LSR A                       ; B718
    LSR A                       ; B719
    LSR A                       ; B71A
    LSR A                       ; B71B
    STA WorkVecX+1              ; B71C
    TXA                         ; B71E
    PHA                         ; B71F
    JSR AeroEngineAddScore      ; B720
    PLA                         ; B723
    TAX                         ; B724
    RTS                         ; B725
AeroEngineAddScore:
; adds $E1 to score digit $E0 of $0674-$067A with decimal carry
    LDX WorkVecX                ; B726
    LDA WorkVecX+1              ; B728
B016_B72A:
    CLC                         ; B72A
    ADC $0674,X                 ; B72B
    STA $0674,X                 ; B72E
    CMP #$0A                    ; B731
    BCC B016_B749               ; B733
    SBC #$0A                    ; B735
    STA $0674,X                 ; B737
    LDA #$01                    ; B73A
    INX                         ; B73C
    CPX #$07                    ; B73D
    BNE B016_B72A               ; B73F
    LDA #$09                    ; B741
B016_B743:
    STA $0673,X                 ; B743
    DEX                         ; B746
    BNE B016_B743               ; B747
B016_B749:
    RTS                         ; B749
AeroEngineCheckBulletHitsPlayer:
; every live bullet within the player box: AeroEngineKillPlayer
    LDA ShooterPlayerFlags      ; B74A
    BMI B016_B74F               ; B74C
    RTS                         ; B74E
B016_B74F:
    LDA ShooterPlayerX          ; B74F
    STA WorkX                   ; B751
    LDA ShooterPlayerY          ; B753
    STA WorkY                   ; B755
    LDA #$08                    ; B757
    STA WorkHalfWidth           ; B759
    LDA #$08                    ; B75B
    STA WorkHalfHeight          ; B75D
    LDY #$0F                    ; B75F
B016_B761:
    LDA ObjStepYHi,Y            ; B761
    BPL B016_B7AB               ; B764
    TXA                         ; B766
    PHA                         ; B767
    LDX ObjStepXLo,Y            ; B768
    LDA B016_B7B2,X             ; B76B
    CLC                         ; B76E
    ADC WorkHalfWidth           ; B76F
    STA WorkVecX                ; B771
    LDA B016_B7BB,X             ; B773
    CLC                         ; B776
    ADC WorkHalfHeight          ; B777
    STA WorkVecX+1              ; B779
    PLA                         ; B77B
    TAX                         ; B77C
    LDA $0600,Y                 ; B77D
    SEC                         ; B780
    SBC WorkX                   ; B781
    BPL B016_B78A               ; B783
    EOR #$FF                    ; B785
    CLC                         ; B787
    ADC #$01                    ; B788
B016_B78A:
    CMP WorkVecX                ; B78A
    BCS B016_B7AB               ; B78C
    LDA ObjAccelXLo,Y           ; B78E
    SEC                         ; B791
    SBC WorkY                   ; B792
    BPL B016_B79B               ; B794
    EOR #$FF                    ; B796
    CLC                         ; B798
    ADC #$01                    ; B799
B016_B79B:
    CMP WorkVecX+1              ; B79B
    BCS B016_B7AB               ; B79D
    LDA ObjStepYHi,Y            ; B79F
    ASL A                       ; B7A2
    BMI B016_B7AB               ; B7A3
    STA ObjStepYHi,Y            ; B7A5
    JSR AeroEngineKillPlayer    ; B7A8
B016_B7AB:
    DEY                         ; B7AB
    BPL B016_B761               ; B7AC
    RTS                         ; B7AE
; data region $02D7AF-$02D7AF (unused): bank 016 $B7AF: opcode $4C of the JMP $B56E whose operand is the unused region at $02D7B0: no JSR/JMP operand, table word or lo/hi immediate pair in bank 016 or the fixed banks gives $B7AF, and the RTS at $B7AE ends the code before it; the same leftover as Air War's JMP $B7D8 at $B9F0
    .byte $4C
; data region $02D7B0-$02D7B1 (unused): bank 016 $B7B0-$B7B1: operand of JMP $B56E at $B7AF, after the RTS at $B7AE: no operand, data word or lo/hi immediate pair in bank 016 gives $B7AF, and no recording executes it
    .byte $6E,$B5
B016_B7B2:
; data region $02D7B2-$02D7B2 (table): bank 016 $B7B2-$B7B2: entry 0 of the bullet half-width table $B7B2 (9 entries), read by LDA $B7B2,X at $B76B with X = bullet type $0590,Y
    .byte $04,$04,$04
; data region $02D7B5-$02D7BB (table): bank 016 $B7B5-$B7BB: entries 3-8 of the bullet half-width table $B7B2 (LDA $B7B2,X at $B76B) and entry 0 of the half-height table $B7BB (LDA $B7BB,X at $B773), X = bullet type $0590,Y
    .byte $04,$04,$04,$04,$04,$04
B016_B7BB:
    .byte $04,$04,$04
; data region $02D7BE-$02D7C3 (table): bank 016 $B7BE-$B7C3: entries 3-8 of the bullet half-height table $B7BB, read by LDA $B7BB,X at $B773 with X = bullet type $0590,Y
    .byte $04,$04,$04,$04,$04,$04
B016_B7C4:
    .byte $30,$FE,$30,$04,$2C,$FF,$21,$0F,$23,$01,$23,$01,$23,$01,$2C,$08
    .byte $2E,$2D,$2C,$04,$00,$00,$10,$2D,$2C,$08,$2E,$2D,$2C,$04,$00,$20
    .byte $00,$2D,$2C,$08,$2E,$2D,$2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D
    .byte $2C,$0C,$01,$10,$08,$2D,$2C,$08,$2E,$2D,$2C,$08,$02,$10,$08,$2D
    .byte $2C,$08,$2E,$2D,$03,$20,$09,$2C,$10,$2E,$2D,$03,$20,$09,$2C,$08
    .byte $2E,$2D,$2C,$0C,$01,$10,$08,$2D,$2C,$08,$2E,$2D,$2C,$04,$04,$20
    .byte $08,$2D,$2C,$10,$2E,$2D,$05,$20,$00,$2C,$10,$2E,$2D,$05,$00,$08
    .byte $2C,$10,$2E,$2D
; data region $02D838-$02D8C7 (table): bank 016 $B838-$B8C7: commands of the Aero Engine wave script (start $B7C4, set at $A320-$A326), read through (WaveScriptPtr),Y by AeroEngineRunWaveCommand $B10F and the command handlers of the table $B291; walking the script from $B7C4 with each command's length (formation commands 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the closing $2F at $B9C7
    .byte $2C,$08,$06,$10,$40,$2D,$2C,$10,$2E,$2D,$07,$00,$08,$2C,$10,$2E
    .byte $2D,$2C,$01,$08,$10,$08,$2D,$2C,$10,$2E,$2D,$09,$80,$00,$2A,$2C
    .byte $10,$2E,$2D,$2C,$04,$00,$00,$10,$00,$10,$00,$2D,$2C,$08,$2E,$2D
    .byte $2C,$04,$00,$00,$80,$2D,$2C,$08,$2E,$2D,$07,$00,$08,$2C,$08,$2E
    .byte $2D,$07,$10,$20,$2C,$08,$2E,$2D,$2C,$0C,$01,$10,$08,$2D,$2C,$08
    .byte $2E,$2D,$2C,$08,$06,$10,$40,$2D,$2C,$08,$2E,$2D,$2C,$04,$04,$20
    .byte $08,$2D,$2C,$08,$2E,$2D,$05,$10,$10,$2C,$08,$06,$10,$40,$2D,$2C
    .byte $08,$2E,$2D,$2C,$08,$2E,$2D,$2C,$06,$02,$10,$20,$2D,$2C,$08,$2E
    .byte $2D,$2C,$01,$08,$10,$08,$2D,$2C,$08,$2E,$2D,$07,$30,$C0,$2C,$08
    .byte $2E,$2D,$09,$80,$00,$2A,$2C,$10,$2E,$2D,$2C,$10,$01,$10,$08,$2D
    .byte $2C,$04,$2E,$2D,$2C,$04,$00,$01,$00,$00,$00,$10,$00,$00,$10,$00
    .byte $2D,$2C,$04,$2E,$2D,$07,$00,$08,$2C,$04,$2E,$2D,$07
; data region $02D8F5-$02D8FF (table): bank 016 $B8F5-$B8FF: commands of the Aero Engine wave script (start $B7C4, set at $A320-$A326), read through (WaveScriptPtr),Y by AeroEngineRunWaveCommand $B10F and the command handlers of the table $B291; walking the script from $B7C4 with each command's length (formation commands 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the closing $2F at $B9C7
    .byte $10,$08,$2C,$04,$2E,$2D,$07,$30,$C0,$2C,$04,$2E,$2D,$2C,$10,$01
    .byte $10,$08,$2D,$2C,$04,$2E,$2D,$2C,$08,$06,$10,$20,$2D,$2C,$04,$2E
    .byte $2D,$2C,$04,$04,$20,$08,$2D,$2C,$04,$2E,$2D,$05,$10,$10,$2C,$04
    .byte $2E,$2D,$2C,$06,$02,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$01,$08,$10
    .byte $08,$2D,$2C,$04,$2E,$2D,$05,$30,$60,$2C,$04,$2E,$2D,$09,$80,$00
    .byte $2A,$2C,$10,$2E,$2D,$2C,$10,$01,$10,$08,$2D,$2C,$04,$2E,$2D,$2C
    .byte $04,$00,$01,$00,$00,$00,$10,$00,$00,$10,$00,$2D,$2C,$04,$2E,$2D
    .byte $07,$00,$08,$2C,$04,$2E,$2D,$07,$08,$08,$2C,$04,$2E,$2D,$07,$30
    .byte $60,$2C,$04,$2E,$2D,$2C,$10,$01,$10,$08,$2D,$2C,$04,$2E,$2D,$09
    .byte $80,$00,$2A,$2C,$04,$2E,$2D,$2C,$08,$06,$10,$20,$2D,$2C,$04,$2E
    .byte $2D,$2C,$04,$04,$20,$08,$2D,$2C,$04,$2E,$2D,$05,$10,$08,$2C,$04
    .byte $2E,$2D,$2C,$06,$02,$10,$08,$2D,$2C,$04,$2E,$2D,$2C,$01,$08,$10
    .byte $08,$2D
; data region $02D9B7-$02D9C7 (table): bank 016 $B9B7-$B9C7: commands of the Aero Engine wave script (start $B7C4, set at $A320-$A326), read through (WaveScriptPtr),Y by AeroEngineRunWaveCommand $B10F and the command handlers of the table $B291; walking the script from $B7C4 with each command's length (formation commands 3 bytes, $21-$23/$27/$30 2, loop start $2C 2, the rest 1) parses every byte to the closing $2F at $B9C7
    .byte $2C,$04,$2E,$2D,$05,$30,$60,$2C,$04,$2E,$2D,$09,$80,$00,$2A,$2D
    .byte $2F
AeroEngineDrawStatusBar:
; 192 tiles from $B9F7 to PPU $2C00 and 16 attribute bytes from $BAB7 to $2FC0
    LDA #$2C                    ; B9C8
    STA PPUADDR                 ; B9CA
    LDA #$00                    ; B9CD
    STA PPUADDR                 ; B9CF
    LDX #$00                    ; B9D2
B016_B9D4:
    LDA B016_B9F7,X             ; B9D4
    STA PPUDATA                 ; B9D7
    INX                         ; B9DA
    CPX #$C0                    ; B9DB
    BNE B016_B9D4               ; B9DD
    LDA #$2F                    ; B9DF
    STA PPUADDR                 ; B9E1
    LDA #$C0                    ; B9E4
    STA PPUADDR                 ; B9E6
    LDX #$00                    ; B9E9
B016_B9EB:
    LDA B016_BAB7,X             ; B9EB
    STA PPUDATA                 ; B9EE
    INX                         ; B9F1
    CPX #$10                    ; B9F2
    BNE B016_B9EB               ; B9F4
    RTS                         ; B9F6
B016_B9F7:
; data region $02D9F7-$02D9F7 (map): bank 016 $B9F7: first of the 192 status bar tile bytes $B9F7-$BAB6 that the loop at $B9D2-$B9DD writes to PPU $2C00 (LDA $B9F7,X at $B9D4, X = 0-$BF, STA PPUDATA); a traced run of Aero Engine reads it there with X = 0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$02,$03,$04,$04,$04,$05,$06,$07,$06,$08,$04,$04,$04,$09,$0A
    .byte $01,$02,$03,$04,$04,$04,$05,$06,$07,$06,$08,$04,$04,$04,$09,$0A
    .byte $0B,$00,$0C,$0C,$0C,$0C,$00,$00,$0D,$0E,$0F,$10,$11,$12,$00,$13
    .byte $0B,$00,$00,$14,$15,$16,$00,$00,$17,$17,$17,$17,$17,$17,$17,$13
    .byte $1D,$00,$1E,$1E,$1E,$1E,$00,$00,$1F,$20,$21,$22,$23,$24,$00,$25
    .byte $1D,$00,$26,$27,$15,$28,$29,$00,$17,$17,$17,$17,$17,$17,$17,$25
    .byte $2E,$2F,$30,$31,$31,$31,$32,$33,$34,$33,$35,$31,$31,$31,$36,$37
    .byte $2E,$2F,$30,$31,$31,$31,$32,$33,$34,$33,$35,$31,$31,$31,$36,$37
    .byte $00,$00,$00,$38,$00,$00,$00,$39,$00,$3A,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B016_BAB7:
    .byte $80,$20,$70,$10,$40,$50,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00
AeroEngineUpdateTopScore:
; when the score $0673-$067A is above the top score $067B-$0682: AeroEngineCopyTopScore
    LDY #$07                    ; BAC7
B016_BAC9:
    LDA $0673,Y                 ; BAC9
    CMP $067B,Y                 ; BACC
    BCC B016_BAD7               ; BACF
    BEQ B016_BAD7               ; BAD1
    JSR AeroEngineCopyTopScore  ; BAD3
    RTS                         ; BAD6
B016_BAD7:
    DEY                         ; BAD7
    BPL B016_BAC9               ; BAD8
    RTS                         ; BADA
AeroEngineCopyTopScore:
; copies the 8 score digits to the top score
    LDY #$07                    ; BADB
B016_BADD:
    LDA $0673,Y                 ; BADD
    STA $067B,Y                 ; BAE0
    DEY                         ; BAE3
    BPL B016_BADD               ; BAE4
    RTS                         ; BAE6
AeroEngineUpdateStatusBar:
; called by the NMI routine ($F96A): saves $E0/$E1 and runs AeroEngineUpdateStatusPart
    LDA WorkVecX                ; BAE7
    PHA                         ; BAE9
    LDA WorkVecX+1              ; BAEA
    PHA                         ; BAEC
    JSR AeroEngineUpdateStatusPart; BAED
    PLA                         ; BAF0
    STA WorkVecX+1              ; BAF1
    PLA                         ; BAF3
    STA WorkVecX                ; BAF4
    RTS                         ; BAF6
AeroEngineUpdateStatusPart:
; one of four status-bar updates by $9F & 3 (table at $BB0A)
    LDA ShooterFrameCount       ; BAF7
    AND #$03                    ; BAF9
    ASL A                       ; BAFB
    TAY                         ; BAFC
    LDA B016_BB0A,Y             ; BAFD
    STA WorkVecX                ; BB00
    LDA B016_BB0A+1,Y           ; BB02
    STA WorkVecX+1              ; BB05
    JMP (WorkVecX)              ; BB07
B016_BB0A:
    .addr B016_BBE5             ; BB0A
    .addr B016_BC36             ; BB0C
    .addr B016_BB12             ; BB0E
    .addr B016_BB76             ; BB10
B016_BB12:
    LDA #$2C                    ; BB12
    STA PPUADDR                 ; BB14
    STA WorkVecX+1              ; BB17
    LDA #$42                    ; BB19
    CLC                         ; BB1B
    ADC $0663                   ; BB1C
    STA PPUADDR                 ; BB1F
    STA WorkVecX                ; BB22
    LDA #$00                    ; BB24
    STA PPUDATA                 ; BB26
    LDA WorkVecX+1              ; BB29
    STA PPUADDR                 ; BB2B
    LDA WorkVecX                ; BB2E
    CLC                         ; BB30
    ADC #$20                    ; BB31
    ADC #$00                    ; BB33
    STA PPUADDR                 ; BB35
    LDA #$00                    ; BB38
    STA PPUDATA                 ; BB3A
    RTS                         ; BB3D
B016_BB3E:
    LDA #$2C                    ; BB3E
    STA PPUADDR                 ; BB40
    STA WorkVecX+1              ; BB43
    LDA #$4A                    ; BB45
    STA PPUADDR                 ; BB47
    STA WorkVecX                ; BB4A
    LDA #$00                    ; BB4C
    STA PPUDATA                 ; BB4E
    STA PPUDATA                 ; BB51
    STA PPUDATA                 ; BB54
    STA PPUDATA                 ; BB57
    LDA WorkVecX+1              ; BB5A
    STA PPUADDR                 ; BB5C
    LDA WorkVecX                ; BB5F
    CLC                         ; BB61
    ADC #$20                    ; BB62
    STA PPUADDR                 ; BB64
    LDA #$00                    ; BB67
    STA PPUDATA                 ; BB69
    STA PPUDATA                 ; BB6C
    STA PPUDATA                 ; BB6F
    STA PPUDATA                 ; BB72
    RTS                         ; BB75
B016_BB76:
    LDY ShotPower               ; BB76
    BEQ B016_BB3E               ; BB78
    DEY                         ; BB7A
    BEQ B016_BB81               ; BB7B
    JSR AeroEngineDrawPowerIcon2; BB7D
    RTS                         ; BB80
B016_BB81:
    JSR AeroEngineDrawPowerIcon1; BB81
    RTS                         ; BB84
AeroEngineDrawPowerIcon1:
; power $D9 = 1: tiles $0F/$10 over $21/$22 at PPU $2C4A
    LDA #$2C                    ; BB85
    STA PPUADDR                 ; BB87
    STA WorkVecX+1              ; BB8A
    LDA #$4A                    ; BB8C
    STA PPUADDR                 ; BB8E
    STA WorkVecX                ; BB91
    LDA #$0F                    ; BB93
    STA PPUDATA                 ; BB95
    LDA #$10                    ; BB98
    STA PPUDATA                 ; BB9A
    LDA WorkVecX+1              ; BB9D
    STA PPUADDR                 ; BB9F
    LDA WorkVecX                ; BBA2
    CLC                         ; BBA4
    ADC #$20                    ; BBA5
    STA PPUADDR                 ; BBA7
    LDA #$21                    ; BBAA
    STA PPUDATA                 ; BBAC
    LDA #$22                    ; BBAF
    STA PPUDATA                 ; BBB1
    RTS                         ; BBB4
AeroEngineDrawPowerIcon2:
; power $D9 = 2: tiles $11/$12 over $23/$24 at PPU $2C4C
    LDA #$2C                    ; BBB5
    STA PPUADDR                 ; BBB7
    STA WorkVecX+1              ; BBBA
    LDA #$4C                    ; BBBC
    STA PPUADDR                 ; BBBE
    STA WorkVecX                ; BBC1
    LDA #$11                    ; BBC3
    STA PPUDATA                 ; BBC5
    LDA #$12                    ; BBC8
    STA PPUDATA                 ; BBCA
    LDA WorkVecX+1              ; BBCD
    STA PPUADDR                 ; BBCF
    LDA WorkVecX                ; BBD2
    CLC                         ; BBD4
    ADC #$20                    ; BBD5
    STA PPUADDR                 ; BBD7
    LDA #$23                    ; BBDA
    STA PPUDATA                 ; BBDC
    LDA #$24                    ; BBDF
    STA PPUDATA                 ; BBE1
    RTS                         ; BBE4
B016_BBE5:
    LDA #$2C                    ; BBE5
    STA PPUADDR                 ; BBE7
    LDA #$58                    ; BBEA
    STA PPUADDR                 ; BBEC
    LDA $0681                   ; BBEF
    TAX                         ; BBF2
    LDA B016_BC87,X             ; BBF3
    STA PPUDATA                 ; BBF6
    LDA $0680                   ; BBF9
    TAX                         ; BBFC
    LDA B016_BC87,X             ; BBFD
    STA PPUDATA                 ; BC00
    LDA $067F                   ; BC03
    TAX                         ; BC06
    LDA B016_BC87,X             ; BC07
    STA PPUDATA                 ; BC0A
    LDA $067E                   ; BC0D
    TAX                         ; BC10
    LDA B016_BC87,X             ; BC11
    STA PPUDATA                 ; BC14
    LDA $067D                   ; BC17
    TAX                         ; BC1A
    LDA B016_BC87,X             ; BC1B
    STA PPUDATA                 ; BC1E
    LDA $067C                   ; BC21
    TAX                         ; BC24
    LDA B016_BC87,X             ; BC25
    STA PPUDATA                 ; BC28
    LDA $067B                   ; BC2B
    TAX                         ; BC2E
    LDA B016_BC87,X             ; BC2F
    STA PPUDATA                 ; BC32
    RTS                         ; BC35
B016_BC36:
    LDA #$2C                    ; BC36
    STA PPUADDR                 ; BC38
    LDA #$78                    ; BC3B
    STA PPUADDR                 ; BC3D
    LDA $0679                   ; BC40
    TAX                         ; BC43
    LDA B016_BC87,X             ; BC44
    STA PPUDATA                 ; BC47
    LDA $0678                   ; BC4A
    TAX                         ; BC4D
    LDA B016_BC87,X             ; BC4E
    STA PPUDATA                 ; BC51
    LDA $0677                   ; BC54
    TAX                         ; BC57
    LDA B016_BC87,X             ; BC58
    STA PPUDATA                 ; BC5B
    LDA $0676                   ; BC5E
    TAX                         ; BC61
    LDA B016_BC87,X             ; BC62
    STA PPUDATA                 ; BC65
    LDA $0675                   ; BC68
    TAX                         ; BC6B
    LDA B016_BC87,X             ; BC6C
    STA PPUDATA                 ; BC6F
    LDA $0674                   ; BC72
    TAX                         ; BC75
    LDA B016_BC87,X             ; BC76
    STA PPUDATA                 ; BC79
    LDA $0673                   ; BC7C
    TAX                         ; BC7F
    LDA B016_BC87,X             ; BC80
    STA PPUDATA                 ; BC83
    RTS                         ; BC86
B016_BC87:
; data region $02DC87-$02DC87 (table): bank 016 $BC87: entry 0 (tile $17, digit 0) of the Aero Engine digit tile table $BC87, read by the fourteen LDA $BC87,X at $BBF3-$BC80 with X = a decimal digit of the status bar counters; a traced run of Aero Engine reads it at all of them with X = 0
    .byte $17,$18
; data region $02DC89-$02DC90 (table): bank 016 $BC89-$BC90: entries 2-9 of the digit tile table $BC87, read by LDA $BC87,X at $BC76/$BC80 and $BBF3-$BC80 with X = a decimal digit
    .byte $19,$1A,$1B,$1C,$2A,$2B,$2C,$2D
B016_BC91:
; data region $02DC91-$02DC92 (table): bank 016 $BC91-$BC92: entry 0 (width, height) of the enemy size table $BC91, read by LDA $BC91,Y / $BC92,Y at $B47C/$B484 and $B521/$B53B with Y = 2 * enemy type
    .byte $08
B016_BC92:
    .byte $08,$08,$08,$08,$08,$08,$08,$0C,$08,$0C,$08,$08,$08,$08,$08,$08
    .byte $08,$10,$10,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
; data region $02DCD2-$02DCE0 (table): bank 016 $BCD2-$BCE0: height of enemy type 32 and the pairs of types 33-39 in the enemy size table $BC91, read by LDA $BC91,Y / $BC92,Y at $B47C/$B484 with Y = 2 * enemy type
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
