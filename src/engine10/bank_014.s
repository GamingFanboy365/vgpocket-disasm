; Shared engine (10 games) -- bank $014, file $028000-$029FFF, CPU $A000-$BFFF
; code 3079 bytes, CPU data 3396, graphics 416, untouched 1786
.segment "BANK_014"

Bank014 = *                  ; bank start, for the .assert lines below
; data region $028000-$028000 (unused): bank number byte $04 at the start of bank 014 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $04
    .assert * - Bank014 = SubGameObjectTypes - $A000, error, "SubGameObjectTypes must stay at $A001: code reads it there in every bank mapped at $A000 (data/banks)"
    .addr B014_A013             ; A001
    .addr B014_A09F             ; A003
    .addr B014_A0E3             ; A005
    .addr B014_A11D             ; A007
    .addr B014_A157             ; A009
    .addr B014_A182             ; A00B
    .addr B014_A11D             ; A00D
    .addr B014_A1AD             ; A00F
    .addr B014_A23D             ; A011
B014_A013:
    .addr B014_A015             ; A013
B014_A015:
    .addr B014_A017             ; A015
B014_A017:
; data region $028017-$028018 (table): bank 014 $A017-$A018: entry 0 ($A017) of the action table $A017 (type 0, ObjAnimSet high nibble 0, low nibble 0, bank 014): pointer $A01D to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B014_A01D             ; A017
    .addr B014_A04E             ; A019
    .addr B014_A07B             ; A01B
B014_A01D:
; data region $02801D-$028026 (table): bank 014 $A01D-$A026: bytes of the action record $A01D-$A026 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 014): +0/+1 handler $A027 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 2 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 2 frame numbers $3F,$FF (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B014_A027             ; A01D
    .byte $10,$02,$00,$00,$00,$00,$3F,$FF
B014_A027:
; data region $028027-$02803D (code): bank 014 $A027-$A03D: handler $A027 of action record $A01D (type 0, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    DEC $0601                   ; A027
    BEQ B014_A039               ; A02A
    LDA $0601                   ; A02C
    CMP #$70                    ; A02F
    BCS B014_A04D               ; A031
    LDA PadHeld1                ; A033
    AND #$80                    ; A035
    BEQ B014_A04D               ; A037
B014_A039:
    LDA #$01                    ; A039
    STA $0602                   ; A03B
    LDA #$01                    ; A03E
    STA ObjAction,X             ; A040
    LDA ObjConvert,X            ; A043
    AND #$8F                    ; A046
    ORA #$80                    ; A048
    STA ObjConvert,X            ; A04A
B014_A04D:
    RTS                         ; A04D
B014_A04E:
    .addr B014_A057             ; A04E
    .byte $10,$01,$00,$00,$00,$00,$3F
B014_A057:
    LDA #$01                    ; A057
    STA $0602                   ; A059
    JSR RiverRacingCheckLevelEnd; A05C
    JSR RiverRacingSavePlayerPos; A05F
    JSR RiverRacingAccelerate   ; A062
    JSR RiverRacingCoast        ; A065
    JSR RiverRacingBrake        ; A068
    JSR RiverRacingLimitSpeed   ; A06B
    JSR StopObjectY             ; A06E
    JSR RiverRacingUpdatePlayerPush; A071
    JSR RiverRacingSteer        ; A074
    JSR RiverRacingCheckBanks   ; A077
    RTS                         ; A07A
B014_A07B:
; data region $02807B-$02807B (table): bank 014 $A07B: low byte of the handler word $A086 at +0 of the action record $A07B (type 0, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A01B of the action table, through type table word $A001, anim-set list word $A013 and action-table list word $A015); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A07C, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A07A
    .addr B014_A086             ; A07B
    .byte $10,$03,$00,$00,$00,$00,$45,$46,$47
B014_A086:
    JSR CheckAnimLastTick       ; A086
    BNE B014_A09E               ; A089
    LDY $0611                   ; A08B
    LDA #$00                    ; A08E
    STA $0689,Y                 ; A090
    JSR ClearObject             ; A093
    LDA #$41                    ; A096
    JSR SetStateMajor           ; A098
    JSR RiverRacingLoseTry      ; A09B
B014_A09E:
    RTS                         ; A09E
B014_A09F:
; data region $02809F-$02809F (table): bank 014 $A09F: low byte of word 0 ($A0A1) of the anim-set list $A09F of type 1 (type table word at $A003, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A0A0, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A09E
    .addr B014_A0A1             ; A09F
B014_A0A1:
    .addr B014_A0A3             ; A0A1
B014_A0A3:
    .addr B014_A0A7             ; A0A3
; data region $0280A5-$0280A6 (table): bank 014 $A0A5-$A0A6: entry 1 ($A0A5) of the action table $A0A3 (type 1, ObjAnimSet high nibble 0, low nibble 0, bank 014): pointer $A0C6 to action record 1, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B014_A0C6             ; A0A5
B014_A0A7:
    .addr B014_A0B0             ; A0A7
    .byte $10,$01,$00,$00,$80,$03,$40
B014_A0B0:
    JSR RiverRacingSaveObjectPos; A0B0
    JSR RiverRacingDespawnFarObject; A0B3
    JSR RiverRacingBumpPlayer   ; A0B6
    JSR RiverRacingUpdateObjectPush; A0B9
    JSR RiverRacingSwerveTowardPlayer; A0BC
    JSR RiverRacingCheckObjectBanks; A0BF
    JSR RiverRacingCheckOvertaken; A0C2
    RTS                         ; A0C5
B014_A0C6:
; data region $0280C6-$0280C6 (table): bank 014 $A0C6: low byte of the handler word $A0D1 at +0 of the action record $A0C6 (type 1, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A0A5 of the action table, through type table word $A003, anim-set list word $A09F and action-table list word $A0A1); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $0280C7 covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A0C5
    .addr B014_A0D1             ; A0C6
    .byte $10,$03,$00,$00,$00,$00,$45,$46,$47
B014_A0D1:
; data region $0280D1-$0280E2 (code): bank 014 $A0D1-$A0E2: handler $A0D1 of action record $A0C6 (type 1, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckAnimLastTick       ; A0D1
    BNE B014_A0E2               ; A0D4
    LDA ObjInitByte15,X         ; A0D6
    TAY                         ; A0D9
    LDA #$00                    ; A0DA
    STA $0631,Y                 ; A0DC
    JSR ClearObject             ; A0DF
B014_A0E2:
    RTS                         ; A0E2
B014_A0E3:
; data region $0280E3-$0280E3 (table): first byte of a data block right after an RTS: the word at file $028005 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B014_A0E5             ; A0E3
B014_A0E5:
    .addr B014_A0E7             ; A0E5
B014_A0E7:
    .addr B014_A0E9             ; A0E7
B014_A0E9:
    .addr B014_A0F2             ; A0E9
    .byte $10,$01,$00,$00,$00,$00,$42
B014_A0F2:
    JSR RiverRacingDespawnTokenA; A0F2
    LDA ObjHitBy,X              ; A0F5
    AND #$40                    ; A0F8
    BEQ B014_A11C               ; A0FA
    LDA ObjHitBy,X              ; A0FC
    AND #$3F                    ; A0FF
    TAY                         ; A101
    LDA ObjHitClass,Y           ; A102
    AND #$0F                    ; A105
    CMP #$01                    ; A107
    BNE B014_A11C               ; A109
    JSR PlaySfx5                ; A10B
    LDA #$00                    ; A10E
    STA $067A                   ; A110
    JSR ClearObject             ; A113
    JSR RiverRacingAdd50Points  ; A116
    JSR RiverRacingAddTry       ; A119
B014_A11C:
    RTS                         ; A11C
B014_A11D:
; data region $02811D-$02811D (table): bank 014 $A11D: low byte of word 0 ($A11F) of the anim-set list $A11D of type 3 (type table word at $A007, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A11E, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A11C
    .addr B014_A11F             ; A11D
B014_A11F:
    .addr B014_A121             ; A11F
B014_A121:
    .addr B014_A123             ; A121
B014_A123:
    .addr B014_A12C             ; A123
    .byte $10,$01,$00,$00,$00,$00,$41
B014_A12C:
    JSR RiverRacingDespawnTokenB; A12C
    LDA ObjHitBy,X              ; A12F
    AND #$40                    ; A132
    BEQ B014_A156               ; A134
    LDA ObjHitBy,X              ; A136
    AND #$3F                    ; A139
    TAY                         ; A13B
    LDA ObjHitClass,Y           ; A13C
    AND #$0F                    ; A13F
    CMP #$01                    ; A141
    BNE B014_A156               ; A143
    JSR PlaySfx5                ; A145
    LDA #$00                    ; A148
    STA $0673                   ; A14A
    JSR ClearObject             ; A14D
    JSR RiverRacingAdd50Points  ; A150
    JSR RiverRacingAddTime      ; A153
B014_A156:
    RTS                         ; A156
B014_A157:
; data region $028157-$028157 (table): bank 014 $A157: low byte of word 0 ($A159) of the anim-set list $A157 of type 4 (type table word at $A009, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A158, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A156
    .addr B014_A159             ; A157
B014_A159:
    .addr B014_A15B             ; A159
B014_A15B:
    .addr B014_A15D             ; A15B
B014_A15D:
    .addr B014_A166             ; A15D
    .byte $10,$01,$00,$00,$00,$00,$43
B014_A166:
    LDA ObjMoveMask,X           ; A166
    ORA #$80                    ; A169
    STA ObjMoveMask,X           ; A16B
    LDA #$18                    ; A16E
    STA ObjDispY,X              ; A170
    LDA #$80                    ; A173
    STA ObjDispX,X              ; A175
    LDA MajorState              ; A178
    CMP #$41                    ; A17A
    BNE B014_A181               ; A17C
    JSR ClearObject             ; A17E
B014_A181:
    RTS                         ; A181
B014_A182:
; data region $028182-$028182 (table): bank 014 $A182: low byte of word 0 ($A184) of the anim-set list $A182 of type 5 (type table word at $A00B, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A183, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A181
    .addr B014_A184             ; A182
B014_A184:
    .addr B014_A186             ; A184
B014_A186:
    .addr B014_A188             ; A186
B014_A188:
    .addr B014_A191             ; A188
    .byte $10,$01,$00,$00,$00,$00,$44
B014_A191:
    LDA ObjMoveMask,X           ; A191
    ORA #$80                    ; A194
    STA ObjMoveMask,X           ; A196
    LDA #$28                    ; A199
    STA ObjDispY,X              ; A19B
    LDA #$80                    ; A19E
    STA ObjDispX,X              ; A1A0
    LDA MajorState              ; A1A3
    CMP #$41                    ; A1A5
    BNE B014_A1AC               ; A1A7
    JSR ClearObject             ; A1A9
B014_A1AC:
    RTS                         ; A1AC
B014_A1AD:
; data region $0281AD-$0281AD (table): bank 014 $A1AD: low byte of word 0 ($A1AF) of the anim-set list $A1AD of type 7 (type table word at $A00F, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A1AE, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A1AC
    .addr B014_A1AF             ; A1AD
B014_A1AF:
    .addr B014_A1B1             ; A1AF
B014_A1B1:
    .addr B014_A1BB             ; A1B1
    .addr B014_A222             ; A1B3
    .addr B014_A22B             ; A1B5
    .addr B014_A234             ; A1B7
    .addr B014_A206             ; A1B9
B014_A1BB:
    .addr B014_A1C9             ; A1BB
    .byte $1E,$06,$00,$00,$00,$00,$48,$FF,$48,$FF,$48,$FF
B014_A1C9:
    LDA ObjMoveMask,X           ; A1C9
    ORA #$80                    ; A1CC
    STA ObjMoveMask,X           ; A1CE
    LDA #$78                    ; A1D1
    STA ObjDispY,X              ; A1D3
    LDA #$80                    ; A1D6
    STA ObjDispX,X              ; A1D8
    JSR CheckAnimLastTick       ; A1DB
    BNE B014_A1F0               ; A1DE
    LDA #$04                    ; A1E0
    STA ObjAction,X             ; A1E2
    LDA ObjConvert,X            ; A1E5
    AND #$8F                    ; A1E8
    ORA #$80                    ; A1EA
    STA ObjConvert,X            ; A1EC
    RTS                         ; A1EF
B014_A1F0:
    LDA ObjAnimFrame,X          ; A1F0
    AND #$01                    ; A1F3
    BNE B014_A205               ; A1F5
    LDA ObjAnimTick,X           ; A1F7
    CLC                         ; A1FA
    ADC #$01                    ; A1FB
    CMP ObjAnimTicks,X          ; A1FD
    BNE B014_A205               ; A200
    JSR PlaySfx3                ; A202
B014_A205:
    RTS                         ; A205
B014_A206:
; data region $028206-$028206 (table): bank 014 $A206: low byte of the handler word $A20F at +0 of the action record $A206 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 4: word at $A1B9 of the action table, through type table word $A00F, anim-set list word $A1AD and action-table list word $A1AF); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A207, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A205
    .addr B014_A20F             ; A206
    .byte $10,$01,$00,$00,$00,$00,$4D
B014_A20F:
    LDA ObjMoveMask,X           ; A20F
    ORA #$80                    ; A212
    STA ObjMoveMask,X           ; A214
    LDA #$78                    ; A217
    STA ObjDispY,X              ; A219
    LDA #$80                    ; A21C
    STA ObjDispX,X              ; A21E
    RTS                         ; A221
B014_A222:
; data region $028222-$028222 (table): bank 014 $A222: low byte of the handler word $A20F at +0 of the action record $A222 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A1B3 of the action table, through type table word $A00F, anim-set list word $A1AD and action-table list word $A1AF); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $028223 covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A221
    .addr B014_A20F             ; A222
    .byte $10,$01,$00,$00,$00,$00,$4A
B014_A22B:
; data region $02822B-$028233 (table): bank 014 $A22B-$A233: bytes of the action record $A22B-$A233 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 2, bank 014): +0/+1 handler $A20F (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $49 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B014_A20F             ; A22B
    .byte $10,$01,$00,$00,$00,$00,$49
B014_A234:
    .addr B014_A20F             ; A234
    .byte $10,$01,$00,$00,$00,$00,$4B
B014_A23D:
    .addr B014_A23F             ; A23D
B014_A23F:
    .addr B014_A241             ; A23F
B014_A241:
    .addr B014_A243             ; A241
B014_A243:
    .addr B014_A24C             ; A243
    .byte $80,$01,$00,$00,$00,$00,$4C
B014_A24C:
    LDA PauseState              ; A24C
    BNE B014_A254               ; A24E
    JSR ClearObject             ; A250
    RTS                         ; A253
B014_A254:
    LDA #$80                    ; A254
    STA ObjMoveMask,X           ; A256
    LDA #$60                    ; A259
    STA ObjDispY,X              ; A25B
    LDA #$80                    ; A25E
    STA ObjDispX,X              ; A260
    LDA ObjFrame,X              ; A263
    CMP #$FF                    ; A266
    BEQ B014_A26E               ; A268
    LDA #$80                    ; A26A
    STA PauseState              ; A26C
B014_A26E:
    RTS                         ; A26E
RiverRacingAccelerate:
; pad bit 7 held: accel X $05B8 = $0609
    LDA PadHeld1                ; A26F
    AND #$80                    ; A271
    BEQ B014_A283               ; A273
    LDA $0609                   ; A275
    STA ObjAccelXFrac,X         ; A278
    LDA #$00                    ; A27B
    STA ObjAccelXLo,X           ; A27D
    STA ObjAccelXHi,X           ; A280
B014_A283:
    RTS                         ; A283
RiverRacingCoast:
; no button 7/6 held and moving: accel X = -$060A; stops the boat (action 1) when the speed drops to it
    LDA PadHeld1                ; A284
    AND #$C0                    ; A286
    BNE B014_A2C7               ; A288
    LDA ObjSpeedXFrac,X         ; A28A
    ORA ObjSpeedXLo,X           ; A28D
    BEQ B014_A2C7               ; A290
    LDA $060A                   ; A292
    STA ObjAccelXFrac,X         ; A295
    LDA #$FF                    ; A298
    STA ObjAccelXLo,X           ; A29A
    STA ObjAccelXHi,X           ; A29D
    LDA ObjSpeedXLo,X           ; A2A0
    BNE B014_A2C7               ; A2A3
    LDA $060A                   ; A2A5
    EOR #$FF                    ; A2A8
    CLC                         ; A2AA
    ADC #$01                    ; A2AB
    CMP ObjSpeedXFrac,X         ; A2AD
    BCC B014_A2C7               ; A2B0
    JSR ClearObjectAccelX       ; A2B2
    JSR StopObjectX             ; A2B5
    LDA #$01                    ; A2B8
    STA ObjAction,X             ; A2BA
    LDA ObjConvert,X            ; A2BD
    AND #$8F                    ; A2C0
    ORA #$80                    ; A2C2
    STA ObjConvert,X            ; A2C4
B014_A2C7:
    RTS                         ; A2C7
RiverRacingBrake:
; pad bit 6 held: accel X = -$060B; stops the boat when the speed drops to it
    LDA PadHeld1                ; A2C8
    AND #$40                    ; A2CA
    BEQ B014_A30B               ; A2CC
    LDA ObjSpeedXFrac,X         ; A2CE
    ORA ObjSpeedXLo,X           ; A2D1
    BEQ B014_A30B               ; A2D4
    LDA $060B                   ; A2D6
    STA ObjAccelXFrac,X         ; A2D9
    LDA #$FF                    ; A2DC
    STA ObjAccelXLo,X           ; A2DE
    STA ObjAccelXHi,X           ; A2E1
    LDA ObjSpeedXLo,X           ; A2E4
    BNE B014_A30B               ; A2E7
    LDA $060B                   ; A2E9
    EOR #$FF                    ; A2EC
    CLC                         ; A2EE
    ADC #$01                    ; A2EF
    CMP ObjSpeedXFrac,X         ; A2F1
    BCC B014_A30B               ; A2F4
    JSR ClearObjectAccelX       ; A2F6
    JSR StopObjectX             ; A2F9
    LDA #$01                    ; A2FC
    STA ObjAction,X             ; A2FE
    LDA ObjConvert,X            ; A301
    AND #$8F                    ; A304
    ORA #$80                    ; A306
    STA ObjConvert,X            ; A308
B014_A30B:
    RTS                         ; A30B
RiverRacingSteer:
; at X speed >= $00C0: Down/Up held sets Y speed +$80 / -$80
    LDA ObjSpeedXLo,X           ; A30C
    BNE B014_A319               ; A30F
    LDA ObjSpeedXFrac,X         ; A311
    CMP #$C0                    ; A314
    BCS B014_A319               ; A316
    RTS                         ; A318
B014_A319:
    LDY $0611                   ; A319
    LDA $0689,Y                 ; A31C
    BNE B014_A348               ; A31F
    LDA PadHeld1                ; A321
    AND #$04                    ; A323
    BEQ B014_A335               ; A325
    LDA #$80                    ; A327
    STA ObjSpeedYFrac,X         ; A329
    LDA #$00                    ; A32C
    STA ObjSpeedYLo,X           ; A32E
    STA ObjSpeedYHi,X           ; A331
    RTS                         ; A334
B014_A335:
    LDA PadHeld1                ; A335
    AND #$08                    ; A337
    BEQ B014_A348               ; A339
    LDA #$80                    ; A33B
    STA ObjSpeedYFrac,X         ; A33D
    LDA #$FF                    ; A340
    STA ObjSpeedYLo,X           ; A342
    STA ObjSpeedYHi,X           ; A345
B014_A348:
    RTS                         ; A348
RiverRacingLimitSpeed:
; pad bit 7 held and X speed high byte >= $060D
    LDA PadHeld1                ; A349
    AND #$80                    ; A34B
    BEQ B014_A365               ; A34D
    LDA ObjSpeedXLo,X           ; A34F
    CMP $060D                   ; A352
    BCC B014_A365               ; A355
    LDA $060D                   ; A357
    STA ObjSpeedXLo,X           ; A35A
    LDA #$00                    ; A35D
    STA ObjSpeedXFrac,X         ; A35F
    JSR ClearObjectAccelX       ; A362
B014_A365:
    RTS                         ; A365
RiverRacingCheckBanks:
; player Y outside $56-$99: PlaySfx4, action 2
    LDA ObjYLo,X                ; A366
    CMP #$9A                    ; A369
    BCS B014_A375               ; A36B
    LDA ObjYLo,X                ; A36D
    CMP #$56                    ; A370
    BCC B014_A375               ; A372
    RTS                         ; A374
B014_A375:
    JSR PlaySfx4                ; A375
    LDA #$02                    ; A378
    STA ObjAction,X             ; A37A
    LDA ObjConvert,X            ; A37D
    AND #$8F                    ; A380
    ORA #$80                    ; A382
    STA ObjConvert,X            ; A384
    RTS                         ; A387
RiverRacingDespawnFarObject:
; 2 screens between camera $8B and the object: map entry $0631,Y cleared, ClearObject
    LDA CameraX+1               ; A388
    SEC                         ; A38A
    SBC ObjXHi,X                ; A38B
    BCS B014_A395               ; A38E
    EOR #$FF                    ; A390
    CLC                         ; A392
    ADC #$01                    ; A393
B014_A395:
    CMP #$02                    ; A395
    BNE B014_A3A5               ; A397
    LDA ObjInitByte15,X         ; A399
    TAY                         ; A39C
    LDA #$00                    ; A39D
    STA $0631,Y                 ; A39F
    JSR ClearObject             ; A3A2
B014_A3A5:
    RTS                         ; A3A5
RiverRacingBumpPlayer:
; touching ($04F0 bit 6) the player (class 1): PlaySfx4; the object's push timer ($0633 of its map entry) and the player's ($0689) get 9 frames, bit 7 (upward) for the one with the smaller Y
    LDA ObjHitBy,X              ; A3A6
    AND #$40                    ; A3A9
    BEQ B014_A3E4               ; A3AB
    LDA ObjHitBy,X              ; A3AD
    AND #$3F                    ; A3B0
    TAY                         ; A3B2
    LDA ObjHitClass,Y           ; A3B3
    AND #$0F                    ; A3B6
    CMP #$01                    ; A3B8
    BNE B014_A3E4               ; A3BA
    JSR PlaySfx4                ; A3BC
    LDA #$09                    ; A3BF
    PHA                         ; A3C1
    LDA #$89                    ; A3C2
    PHA                         ; A3C4
    LDA ObjYLo,X                ; A3C5
    CMP ObjYLo,Y                ; A3C8
    BCC B014_A3D5               ; A3CB
    PLA                         ; A3CD
    PLA                         ; A3CE
    LDA #$89                    ; A3CF
    PHA                         ; A3D1
    LDA #$09                    ; A3D2
    PHA                         ; A3D4
B014_A3D5:
    LDA ObjInitByte15,X         ; A3D5
    TAY                         ; A3D8
    PLA                         ; A3D9
    STA $0633,Y                 ; A3DA
    LDY $0611                   ; A3DD
    PLA                         ; A3E0
    STA $0689,Y                 ; A3E1
B014_A3E4:
    RTS                         ; A3E4
RiverRacingUpdateObjectPush:
; push timer $0633 of the object's map entry ($0568): counts down, Y speed -1 (bit 7) or +1, StopObjectY when it runs out
    LDA ObjInitByte15,X         ; A3E5
    TAY                         ; A3E8
    LDA $0633,Y                 ; A3E9
    BEQ B014_A421               ; A3EC
    SEC                         ; A3EE
    SBC #$01                    ; A3EF
    STA $0633,Y                 ; A3F1
    AND #$7F                    ; A3F4
    BNE B014_A401               ; A3F6
    LDA #$00                    ; A3F8
    STA $0633,Y                 ; A3FA
    JSR StopObjectY             ; A3FD
    RTS                         ; A400
B014_A401:
    LDA $0633,Y                 ; A401
    BPL B014_A414               ; A404
    LDA #$00                    ; A406
    STA ObjSpeedYFrac,X         ; A408
    LDA #$FF                    ; A40B
    STA ObjSpeedYLo,X           ; A40D
    STA ObjSpeedYHi,X           ; A410
    RTS                         ; A413
B014_A414:
    LDA #$01                    ; A414
    STA ObjSpeedYLo,X           ; A416
    LDA #$00                    ; A419
    STA ObjSpeedYFrac,X         ; A41B
    STA ObjSpeedYHi,X           ; A41E
B014_A421:
    RTS                         ; A421
RiverRacingCheckObjectBanks:
; Y outside $56-$99: PlaySfx4, action 1, RiverRacingAdd50Points twice
    LDA ObjYLo,X                ; A422
    CMP #$56                    ; A425
    BCC B014_A42E               ; A427
    CMP #$9A                    ; A429
    BCS B014_A42E               ; A42B
    RTS                         ; A42D
B014_A42E:
    JSR PlaySfx4                ; A42E
    LDA #$01                    ; A431
    STA ObjAction,X             ; A433
    LDA ObjConvert,X            ; A436
    AND #$8F                    ; A439
    ORA #$80                    ; A43B
    STA ObjConvert,X            ; A43D
    JSR RiverRacingAdd50Points  ; A440
    JSR RiverRacingAdd50Points  ; A443
    RTS                         ; A446
RiverRacingSwerveTowardPlayer:
; once ($0632 of the map entry, set at random on spawn): with the player within $60 px in X, a 9-frame push toward the player's Y ($0633), none near the banks (Y >= $8C or < $64)
    LDA ObjInitByte15,X         ; A447
    TAY                         ; A44A
    LDA $0632,Y                 ; A44B
    BEQ B014_A4B3               ; A44E
    LDY $0611                   ; A450
    LDA $068A,Y                 ; A453
    SEC                         ; A456
    SBC ObjXLo,X                ; A457
    STA $00                     ; A45A
    LDA $068B,Y                 ; A45C
    SBC ObjXHi,X                ; A45F
    STA $01                     ; A462
    BCS B014_A473               ; A464
    LDA $00                     ; A466
    EOR #$FF                    ; A468
    CLC                         ; A46A
    ADC #$01                    ; A46B
    STA $00                     ; A46D
    LDA #$00                    ; A46F
    STA $01                     ; A471
B014_A473:
    LDA $01                     ; A473
    BNE B014_A4B3               ; A475
    LDA $00                     ; A477
    CMP #$60                    ; A479
    BCC B014_A47E               ; A47B
    RTS                         ; A47D
B014_A47E:
    LDA #$09                    ; A47E
    PHA                         ; A480
    LDA ObjYLo,X                ; A481
    CMP #$8C                    ; A484
    BCC B014_A48C               ; A486
    PLA                         ; A488
    LDA #$00                    ; A489
    PHA                         ; A48B
B014_A48C:
    LDY $0611                   ; A48C
    LDA $068C,Y                 ; A48F
    CMP ObjYLo,X                ; A492
    BCS B014_A4A6               ; A495
    PLA                         ; A497
    LDA #$89                    ; A498
    PHA                         ; A49A
    LDA ObjYLo,X                ; A49B
    CMP #$64                    ; A49E
    BCS B014_A4A6               ; A4A0
    PLA                         ; A4A2
    LDA #$00                    ; A4A3
    PHA                         ; A4A5
B014_A4A6:
    LDA ObjInitByte15,X         ; A4A6
    TAY                         ; A4A9
    LDA #$00                    ; A4AA
    STA $0632,Y                 ; A4AC
    PLA                         ; A4AF
    STA $0633,Y                 ; A4B0
B014_A4B3:
    RTS                         ; A4B3
RiverRacingUpdatePlayerPush:
; push timer $0689 of player $0611: counts down, Y speed -1 (bit 7) or +1, StopObjectY when it runs out
    LDA $0611                   ; A4B4
    TAY                         ; A4B7
    LDA $0689,Y                 ; A4B8
    BEQ B014_A4F0               ; A4BB
    SEC                         ; A4BD
    SBC #$01                    ; A4BE
    STA $0689,Y                 ; A4C0
    AND #$7F                    ; A4C3
    BNE B014_A4D0               ; A4C5
    LDA #$00                    ; A4C7
    STA $0689,Y                 ; A4C9
    JSR StopObjectY             ; A4CC
    RTS                         ; A4CF
B014_A4D0:
    LDA $0689,Y                 ; A4D0
    BPL B014_A4E3               ; A4D3
    LDA #$00                    ; A4D5
    STA ObjSpeedYFrac,X         ; A4D7
    LDA #$FF                    ; A4DA
    STA ObjSpeedYLo,X           ; A4DC
    STA ObjSpeedYHi,X           ; A4DF
    RTS                         ; A4E2
B014_A4E3:
    LDA #$01                    ; A4E3
    STA ObjSpeedYLo,X           ; A4E5
    LDA #$00                    ; A4E8
    STA ObjSpeedYFrac,X         ; A4EA
    STA ObjSpeedYHi,X           ; A4ED
B014_A4F0:
    RTS                         ; A4F0
RiverRacingSavePlayerPos:
; X/Y of the object into $068A-$068D of player $0611
    LDY $0611                   ; A4F1
    LDA ObjXLo,X                ; A4F4
    STA $068A,Y                 ; A4F7
    LDA ObjXHi,X                ; A4FA
    STA $068B,Y                 ; A4FD
    LDA ObjYLo,X                ; A500
    STA $068C,Y                 ; A503
    LDA ObjYHi,X                ; A506
    STA $068D,Y                 ; A509
    RTS                         ; A50C
RiverRacingDespawnTokenA:
; camera 2+ screens past the object: $067A = 0, ClearObject
    LDA CameraX+1               ; A50D
    SEC                         ; A50F
    SBC ObjXHi,X                ; A510
    BCS B014_A516               ; A513
    RTS                         ; A515
B014_A516:
    CMP #$02                    ; A516
    BCC B014_A522               ; A518
    LDA #$00                    ; A51A
    STA $067A                   ; A51C
    JSR ClearObject             ; A51F
B014_A522:
    RTS                         ; A522
RiverRacingDespawnTokenB:
; camera 2+ screens past the object: $0673 = 0, ClearObject
    LDA CameraX+1               ; A523
    SEC                         ; A525
    SBC ObjXHi,X                ; A526
    BCS B014_A52C               ; A529
    RTS                         ; A52B
B014_A52C:
    CMP #$02                    ; A52C
    BCC B014_A538               ; A52E
    LDA #$00                    ; A530
    STA $0673                   ; A532
    JSR ClearObject             ; A535
B014_A538:
    RTS                         ; A538
RiverRacingAdd50Points:
; adds 5 to the tens digit $0685 of player $0611 with decimal carry
    LDY $0611                   ; A539
    LDA $0685,Y                 ; A53C
    CLC                         ; A53F
    ADC #$05                    ; A540
    STA $0685,Y                 ; A542
    CMP #$0A                    ; A545
    BCS B014_A54A               ; A547
    RTS                         ; A549
B014_A54A:
    LDA #$00                    ; A54A
    STA $0685,Y                 ; A54C
    LDA $0686,Y                 ; A54F
    CLC                         ; A552
    ADC #$01                    ; A553
    STA $0686,Y                 ; A555
    CMP #$0A                    ; A558
    BCS B014_A55D               ; A55A
    RTS                         ; A55C
B014_A55D:
    LDA #$00                    ; A55D
    STA $0686,Y                 ; A55F
    LDA $0687,Y                 ; A562
    CLC                         ; A565
    ADC #$01                    ; A566
    STA $0687,Y                 ; A568
    CMP #$0A                    ; A56B
    BCS B014_A570               ; A56D
    RTS                         ; A56F
B014_A570:
    LDA #$00                    ; A570
    STA $0687,Y                 ; A572
    LDA $0688,Y                 ; A575
    CLC                         ; A578
    ADC #$01                    ; A579
    STA $0688,Y                 ; A57B
    CMP #$0A                    ; A57E
    BCS B014_A583               ; A580
    RTS                         ; A582
B014_A583:
    LDA #$09                    ; A583
    STA $0684,Y                 ; A585
    STA $0685,Y                 ; A588
    STA $0686,Y                 ; A58B
    STA $0687,Y                 ; A58E
    STA $0688,Y                 ; A591
    RTS                         ; A594
RiverRacingCheckOvertaken:
; once ($0634 of the map entry): player X ($068A/$068B) at or past the object's X in the same screen: RiverRacingAdd50Points
    LDY ObjInitByte15,X         ; A595
    LDA $0634,Y                 ; A598
    BEQ B014_A5BB               ; A59B
    LDY $0611                   ; A59D
    LDA $068B,Y                 ; A5A0
    CMP ObjXHi,X                ; A5A3
    BNE B014_A5BB               ; A5A6
    LDA $068A,Y                 ; A5A8
    CMP ObjXLo,X                ; A5AB
    BCC B014_A5BB               ; A5AE
    LDY ObjInitByte15,X         ; A5B0
    LDA #$00                    ; A5B3
    STA $0634,Y                 ; A5B5
    JSR RiverRacingAdd50Points  ; A5B8
B014_A5BB:
    RTS                         ; A5BB
RiverRacingCheckLevelEnd:
; player X screen $0440 = end screen of level $060E (table at $A659): $0601 = 0, SetStateMajor $44 (for level 3 and up SetStateMajor $45 first, overwritten at once)
    LDA ObjXHi,X                ; A5BC
    LDY $060E                   ; A5BF
    CMP B014_A659,Y             ; A5C2
    BNE B014_A5DD               ; A5C5
    LDA #$00                    ; A5C7
    STA $0601                   ; A5C9
    LDA $060E                   ; A5CC
    CMP #$03                    ; A5CF
    BCC B014_A5D8               ; A5D1
    LDA #$45                    ; A5D3
    JSR SetStateMajor           ; A5D5
B014_A5D8:
    LDA #$44                    ; A5D8
    JSR SetStateMajor           ; A5DA
B014_A5DD:
    RTS                         ; A5DD
RiverRacingLoseTry:
; tries $0682 of player $0611 minus 1 (called when the TIME OVER object ends)
    LDY $0611                   ; A5DE
    LDA $0682,Y                 ; A5E1
    SEC                         ; A5E4
    SBC #$01                    ; A5E5
    STA $0682,Y                 ; A5E7
    BCS B014_A606               ; A5EA
    LDA #$09                    ; A5EC
    STA $0682,Y                 ; A5EE
    LDA $0683,Y                 ; A5F1
    SEC                         ; A5F4
    SBC #$01                    ; A5F5
    STA $0683,Y                 ; A5F7
    BCS B014_A606               ; A5FA
    LDA #$45                    ; A5FC
    JSR SetStateMajor           ; A5FE
    LDA #$00                    ; A601
    STA $0601                   ; A603
B014_A606:
    RTS                         ; A606
RiverRacingAddTry:
; tries $0682 + 1 up to 9 (token A, flag $067A)
    LDY $0611                   ; A607
    LDA $0682,Y                 ; A60A
    CLC                         ; A60D
    ADC #$01                    ; A60E
    CMP #$0A                    ; A610
    BCC B014_A61F               ; A612
    LDA $0683,Y                 ; A614
    CLC                         ; A617
    ADC #$01                    ; A618
    STA $0683,Y                 ; A61A
    LDA #$00                    ; A61D
B014_A61F:
    STA $0682,Y                 ; A61F
    RTS                         ; A622
RiverRacingAddTime:
; timer ones $0617 + 5 with carry into tens $0618 (token B, flag $0673)
    LDA $0617                   ; A623
    CLC                         ; A626
    ADC #$05                    ; A627
    STA $0617                   ; A629
    CMP #$0A                    ; A62C
    BCC B014_A648               ; A62E
    SEC                         ; A630
    SBC #$0A                    ; A631
    STA $0617                   ; A633
    INC $0618                   ; A636
    LDA $0618                   ; A639
    CMP #$0A                    ; A63C
    BCC B014_A648               ; A63E
    LDA #$09                    ; A640
    STA $0617                   ; A642
    STA $0618                   ; A645
B014_A648:
    RTS                         ; A648
RiverRacingSaveObjectPos:
; X of the object into its map entry $0635/$0636 (index $0568)
    LDY ObjInitByte15,X         ; A649
    LDA ObjXLo,X                ; A64C
    STA $0635,Y                 ; A64F
    LDA ObjXHi,X                ; A652
    STA $0636,Y                 ; A655
    RTS                         ; A658
B014_A659:
; data region $028659-$028659 (table): bank 014 $A659: entry 0 ($50, level 0) of the four-byte River Racing level end table $A659 ($50, $58, $58, $58: the player's X screen at which the level ends), read by CMP $A659,Y at $A5C2 in RiverRacingCheckLevelEnd with Y = level $060E; a traced run of River Racing reads it there with Y = 0
    .byte $50,$58,$58,$58
RiverRacingMain:
    LDA MajorState              ; A65D
    AND #$0F                    ; A65F
    JSR JumpTableA              ; A661
    .word RiverRacingState0     ; A664
    .word RiverRacingState1     ; A666
    .word RiverRacingState2     ; A668
    .word RiverRacingState3     ; A66A
    .word RiverRacingState4     ; A66C
; data region $02866E-$02866F (table): bank 014 $A66E-$A66F: entry 5 (RiverRacingState5) of the state jump table after JSR JumpTableA at $A661 in RiverRacingMain, indexed by MajorState AND $0F; SetStateMajor $45 at $A5FE and $AC84 (tries used up) selects it
    .word RiverRacingState5     ; A66E
RiverRacingState0:
    LDA #$01                    ; A670
    STA MirroringValue          ; A672
    LDA #$00                    ; A674
    STA $060E                   ; A676
    LDA #<B014_AD4C             ; A679
    STA $04                     ; A67B
    LDA #>B014_AD4C             ; A67D
    STA $05                     ; A67F
    LDA #$81                    ; A681
    STA $02                     ; A683
    LDA #$06                    ; A685
    STA $03                     ; A687
    LDA #$10                    ; A689
    STA $06                     ; A68B
    LDA #$00                    ; A68D
    STA $07                     ; A68F
    JSR CopyMemory              ; A691
    LDA #$41                    ; A694
    JSR SetStateMajor           ; A696
    RTS                         ; A699
RiverRacingState1:
    JSR ClearAllObjects         ; A69A
    LDA #$88                    ; A69D
    STA PpuCtrlCopy             ; A69F
    LDA #$00                    ; A6A1
    STA MapRecordByte1          ; A6A3
    LDA #$00                    ; A6A5
    STA CameraY                 ; A6A7
    LDA #$00                    ; A6A9
    STA CameraY+1               ; A6AB
    LDA #$00                    ; A6AD
    STA CameraX                 ; A6AF
    LDA #$00                    ; A6B1
    STA CameraX+1               ; A6B3
    LDA #$00                    ; A6B5
    STA CamScreenRow            ; A6B7
    LDA #$00                    ; A6B9
    STA CamScreenCol            ; A6BB
    LDA #$00                    ; A6BD
    STA CamMetaRow              ; A6BF
    LDA #$00                    ; A6C1
    STA CamMetaCol              ; A6C3
    LDA $060E                   ; A6C5
    CLC                         ; A6C8
    ADC #$04                    ; A6C9
    STA MapNumber               ; A6CB
    JSR LoadMap                 ; A6CD
    JSR PlaySubGameMusic        ; A6D0
    LDA #$42                    ; A6D3
    JSR SetStateMajor           ; A6D5
    LDA #$07                    ; A6D8
    STA ObjRecord               ; A6DA
    LDA #$00                    ; A6DC
    STA ObjRecord+1             ; A6DE
    LDA #$00                    ; A6E0
    STA ObjRecord+2             ; A6E2
    LDA #$00                    ; A6E4
    STA ObjRecord+3             ; A6E6
    LDA #$00                    ; A6E8
    STA ObjRecord+8             ; A6EA
    LDA #$00                    ; A6EC
    STA ObjRecord+9             ; A6EE
    LDA #$FF                    ; A6F0
    STA ObjRecord+10            ; A6F2
    LDA #$00                    ; A6F4
    STA ObjRecord+11            ; A6F6
    LDA #$04                    ; A6F8
    STA ObjRecord+12            ; A6FA
    LDA #$00                    ; A6FC
    STA ObjRecord+13            ; A6FE
    LDA #$04                    ; A700
    STA ObjRecord+14            ; A702
    LDA #$00                    ; A704
    STA ObjRecord+15            ; A706
    LDA #$A0                    ; A708
    STA $04                     ; A70A
    LDA #$00                    ; A70C
    STA $05                     ; A70E
    JSR DoNothing               ; A710
    JSR SpawnObjectSlots1to5    ; A713
    LDA #$E0                    ; A716
    STA $0601                   ; A718
    LDA #$04                    ; A71B
    STA $060D                   ; A71D
    LDA #$02                    ; A720
    STA $0609                   ; A722
    LDA #$F0                    ; A725
    STA $060B                   ; A727
    LDA #$FC                    ; A72A
    STA $060A                   ; A72C
    LDA #$01                    ; A72F
    STA $060F                   ; A731
    LDA #$00                    ; A734
    STA $0610                   ; A736
    STA $0673                   ; A739
    STA $067A                   ; A73C
    STA $0602                   ; A73F
    STA $0603                   ; A742
    STA $0631                   ; A745
    STA $0641                   ; A748
    STA $0651                   ; A74B
    STA $0661                   ; A74E
    LDA #$FF                    ; A751
    STA $0671                   ; A753
    LDA #$3C                    ; A756
    STA $0616                   ; A758
    LDA #$09                    ; A75B
    STA $0617                   ; A75D
    STA $0618                   ; A760
    JSR RiverRacingResetTokenTimerA; A763
    JSR RiverRacingResetTokenTimerB; A766
    LDA #$80                    ; A769
    STA EngineToneFlags         ; A76B
    RTS                         ; A76D
RiverRacingState2:
    JSR UpdateEngineSound       ; A76E
    LDA $0601                   ; A771
    BEQ B014_A77C               ; A774
    DEC $0601                   ; A776
    BEQ B014_A77C               ; A779
    RTS                         ; A77B
B014_A77C:
    JSR ClearAllObjects         ; A77C
    LDA #$43                    ; A77F
    JSR SetStateMajor           ; A781
    JSR RiverRacingSpawnScoreSprites; A784
    JSR RiverRacingSpawnTimeSprites; A787
    JSR RiverRacingSpawnPlayer  ; A78A
    RTS                         ; A78D
RiverRacingState3:
    JSR RiverRacingUpdateObjectTimer; A78E
    JSR RiverRacingUpdateTokenTimers; A791
    JSR RiverRacingSetStatusDigits; A794
    JSR RiverRacingCountDownTime; A797
    LDA #$00                    ; A79A
    STA MapSpeedY               ; A79C
    LDA #$00                    ; A79E
    STA MapSpeedX               ; A7A0
    LDA #$80                    ; A7A2
    STA MapScrollRequest        ; A7A4
    LDX #$00                    ; A7A6
    LDA ObjStepXLo,X            ; A7A8
    STA MapSpeedX               ; A7AB
    JSR RiverRacingGetSpeed     ; A7AD
    JSR UpdateEngineSound       ; A7B0
    LDA #$00                    ; A7B3
    STA EngineToneFlags         ; A7B5
    JSR HandlePause             ; A7B7
    RTS                         ; A7BA
RiverRacingState4:
    JSR SilenceSquare1          ; A7BB
    LDA $0601                   ; A7BE
    BNE B014_A810               ; A7C1
    JSR StopMusic               ; A7C3
    JSR ClearAllObjects         ; A7C6
    LDA #$03                    ; A7C9
    STA ObjRecord+1             ; A7CB
    LDA $0603                   ; A7CD
    BNE B014_A7D6               ; A7D0
    LDA #$01                    ; A7D2
    STA ObjRecord+1             ; A7D4
B014_A7D6:
    LDA #$07                    ; A7D6
    STA ObjRecord               ; A7D8
    LDA #$00                    ; A7DA
    STA ObjRecord+2             ; A7DC
    LDA #$00                    ; A7DE
    STA ObjRecord+3             ; A7E0
    LDA #$00                    ; A7E2
    STA ObjRecord+8             ; A7E4
    LDA #$00                    ; A7E6
    STA ObjRecord+9             ; A7E8
    LDA #$FF                    ; A7EA
    STA ObjRecord+10            ; A7EC
    LDA #$00                    ; A7EE
    STA ObjRecord+11            ; A7F0
    LDA #$04                    ; A7F2
    STA ObjRecord+12            ; A7F4
    LDA #$00                    ; A7F6
    STA ObjRecord+13            ; A7F8
    LDA #$04                    ; A7FA
    STA ObjRecord+14            ; A7FC
    LDA #$00                    ; A7FE
    STA ObjRecord+15            ; A800
    LDA #$A0                    ; A802
    STA $04                     ; A804
    LDA #$00                    ; A806
    STA $05                     ; A808
    JSR DoNothing               ; A80A
    JSR SpawnObjectSlots1to5    ; A80D
B014_A810:
    LDA $0601                   ; A810
    CMP #$E0                    ; A813
    BCS B014_A81B               ; A815
    INC $0601                   ; A817
    RTS                         ; A81A
B014_A81B:
    JSR ClearAllObjects         ; A81B
    LDA $0603                   ; A81E
    BNE B014_A82D               ; A821
    LDA $060E                   ; A823
    CMP #$03                    ; A826
    BCS B014_A833               ; A828
    INC $060E                   ; A82A
B014_A82D:
    LDA #$41                    ; A82D
    JSR SetStateMajor           ; A82F
    RTS                         ; A832
B014_A833:
    JSR ClearAllObjects         ; A833
    LDA #$30                    ; A836
    JSR SetStateMajor           ; A838
    RTS                         ; A83B
RiverRacingState5:
    JSR SilenceSquare1          ; A83C
    LDA $0601                   ; A83F
    BNE B014_A88D               ; A842
    JSR StopMusic               ; A844
    JSR ClearAllObjects         ; A847
    LDA #$01                    ; A84A
    STA $0601                   ; A84C
    LDA #$07                    ; A84F
    STA ObjRecord               ; A851
    LDA #$02                    ; A853
    STA ObjRecord+1             ; A855
    LDA #$00                    ; A857
    STA ObjRecord+2             ; A859
    LDA #$00                    ; A85B
    STA ObjRecord+3             ; A85D
    LDA #$00                    ; A85F
    STA ObjRecord+8             ; A861
    LDA #$00                    ; A863
    STA ObjRecord+9             ; A865
    LDA #$FF                    ; A867
    STA ObjRecord+10            ; A869
    LDA #$00                    ; A86B
    STA ObjRecord+11            ; A86D
    LDA #$04                    ; A86F
    STA ObjRecord+12            ; A871
    LDA #$00                    ; A873
    STA ObjRecord+13            ; A875
    LDA #$04                    ; A877
    STA ObjRecord+14            ; A879
    LDA #$00                    ; A87B
    STA ObjRecord+15            ; A87D
    LDA #$A0                    ; A87F
    STA $04                     ; A881
    LDA #$00                    ; A883
    STA $05                     ; A885
    JSR DoNothing               ; A887
    JSR SpawnObjectSlots1to5    ; A88A
B014_A88D:
    LDA PadHeld1                ; A88D
    AND #$10                    ; A88F
    BNE B014_A894               ; A891
    RTS                         ; A893
B014_A894:
    JSR ClearAllObjects         ; A894
    LDA #$30                    ; A897
    JSR SetStateMajor           ; A899
    RTS                         ; A89C
RiverRacingSpawnPlayer:
; object type 0 at Y $78 (also stored in $068C)
    LDY $0611                   ; A89D
    LDA #$00                    ; A8A0
    STA ObjRecord               ; A8A2
    LDA #$01                    ; A8A4
    STA ObjRecord+1             ; A8A6
    LDA #$00                    ; A8A8
    STA ObjRecord+2             ; A8AA
    LDA #$00                    ; A8AC
    STA ObjRecord+3             ; A8AE
    LDA #$78                    ; A8B0
    STA ObjRecord+4             ; A8B2
    STA $068C,Y                 ; A8B4
    LDA #$00                    ; A8B7
    STA ObjRecord+5             ; A8B9
    STA $068D,Y                 ; A8BB
    LDA #$50                    ; A8BE
    STA ObjRecord+6             ; A8C0
    STA $068A,Y                 ; A8C2
    LDA #$00                    ; A8C5
    STA ObjRecord+7             ; A8C7
    STA $068B,Y                 ; A8C9
    LDA #$01                    ; A8CC
    STA ObjRecord+8             ; A8CE
    LDA #$00                    ; A8D0
    STA ObjRecord+9             ; A8D2
    LDA #$FF                    ; A8D4
    STA ObjRecord+10            ; A8D6
    LDA #$00                    ; A8D8
    STA ObjRecord+11            ; A8DA
    LDA #$04                    ; A8DC
    STA ObjRecord+12            ; A8DE
    LDA #$00                    ; A8E0
    STA ObjRecord+13            ; A8E2
    LDA #$09                    ; A8E4
    STA ObjRecord+14            ; A8E6
    LDA #$00                    ; A8E8
    STA ObjRecord+15            ; A8EA
    LDA #$A0                    ; A8EC
    STA $04                     ; A8EE
    LDA #$00                    ; A8F0
    STA $05                     ; A8F2
    JSR SpawnObjectSlot0        ; A8F4
    RTS                         ; A8F7
RiverRacingSpawnScoreSprites:
; CopyMemory $2C bytes $ACD8 -> $0691 (score digit tiles $06AB-$06BB), object type 4
    LDA #<B014_ACD8             ; A8F8
    STA $04                     ; A8FA
    LDA #>B014_ACD8             ; A8FC
    STA $05                     ; A8FE
    LDA #$91                    ; A900
    STA $02                     ; A902
    LDA #$06                    ; A904
    STA $03                     ; A906
    LDA #$2C                    ; A908
    STA $06                     ; A90A
    LDA #$00                    ; A90C
    STA $07                     ; A90E
    JSR CopyMemory              ; A910
    LDA #$04                    ; A913
    STA ObjRecord               ; A915
    LDA #$00                    ; A917
    STA ObjRecord+1             ; A919
    LDA #$00                    ; A91B
    STA ObjRecord+2             ; A91D
    LDA #$00                    ; A91F
    STA ObjRecord+3             ; A921
    LDA #$00                    ; A923
    STA ObjRecord+8             ; A925
    LDA #$00                    ; A927
    STA ObjRecord+9             ; A929
    LDA #$FF                    ; A92B
    STA ObjRecord+10            ; A92D
    LDA #$00                    ; A92F
    STA ObjRecord+11            ; A931
    LDA #$04                    ; A933
    STA ObjRecord+12            ; A935
    LDA #$00                    ; A937
    STA ObjRecord+13            ; A939
    LDA #$04                    ; A93B
    STA ObjRecord+14            ; A93D
    LDA #$00                    ; A93F
    STA ObjRecord+15            ; A941
    LDA #$A0                    ; A943
    STA $04                     ; A945
    LDA #$00                    ; A947
    STA $05                     ; A949
    JSR SpawnObjectSlots6to7    ; A94B
    RTS                         ; A94E
RiverRacingSpawnTimeSprites:
; CopyMemory $2C bytes $AD04 -> $06C1 (tries tiles $06E7/$06EB), object type 5
    LDA #<B014_AD04             ; A94F
    STA $04                     ; A951
    LDA #>B014_AD04             ; A953
    STA $05                     ; A955
    LDA #$C1                    ; A957
    STA $02                     ; A959
    LDA #$06                    ; A95B
    STA $03                     ; A95D
    LDA #$2C                    ; A95F
    STA $06                     ; A961
    LDA #$00                    ; A963
    STA $07                     ; A965
    JSR CopyMemory              ; A967
    LDA #$05                    ; A96A
    STA ObjRecord               ; A96C
    LDA #$00                    ; A96E
    STA ObjRecord+1             ; A970
    LDA #$00                    ; A972
    STA ObjRecord+2             ; A974
    LDA #$00                    ; A976
    STA ObjRecord+3             ; A978
    LDA #$00                    ; A97A
    STA ObjRecord+8             ; A97C
    LDA #$00                    ; A97E
    STA ObjRecord+9             ; A980
    LDA #$FF                    ; A982
    STA ObjRecord+10            ; A984
    LDA #$00                    ; A986
    STA ObjRecord+11            ; A988
    LDA #$04                    ; A98A
    STA ObjRecord+12            ; A98C
    LDA #$00                    ; A98E
    STA ObjRecord+13            ; A990
    LDA #$04                    ; A992
    STA ObjRecord+14            ; A994
    LDA #$00                    ; A996
    STA ObjRecord+15            ; A998
    LDA #$A0                    ; A99A
    STA $04                     ; A99C
    LDA #$00                    ; A99E
    STA $05                     ; A9A0
    JSR SpawnObjectSlots6to7    ; A9A2
    RTS                         ; A9A5
B014_A9A6:
    RTS                         ; A9A6
RiverRacingUpdateObjectTimer:
; while pad bit 7 is held counts $060F/$0610 down; on expiry reloads it from $AD34 and spawns via $A9FB
    LDA PadHeld1                ; A9A7
    AND #$80                    ; A9A9
    BEQ B014_A9A6               ; A9AB
    LDA $0602                   ; A9AD
    BEQ B014_A9A6               ; A9B0
    LDA $060F                   ; A9B2
    SEC                         ; A9B5
    SBC #$01                    ; A9B6
    STA $060F                   ; A9B8
    LDA $0610                   ; A9BB
    SBC #$00                    ; A9BE
    STA $0610                   ; A9C0
    BCS B014_A9A6               ; A9C3
    JSR RiverRacingFindFreeObjectEntry; A9C5
    CMP #$FF                    ; A9C8
    BEQ B014_A9F2               ; A9CA
    JSR RiverRacingCheckSpawnSpace; A9CC
    CMP #$FF                    ; A9CF
    BNE B014_A9F2               ; A9D1
    JSR RandomNext              ; A9D3
    LDA $060E                   ; A9D6
    ASL A                       ; A9D9
    TAX                         ; A9DA
    LDA RandomValue             ; A9DB
    AND #$3F                    ; A9DD
    CLC                         ; A9DF
    ADC B014_AD34,X             ; A9E0
    STA $060F                   ; A9E3
    LDA #$00                    ; A9E6
    ADC B014_AD35,X             ; A9E8
    STA $0610                   ; A9EB
    JSR RiverRacingSpawnRiverObject; A9EE
    RTS                         ; A9F1
B014_A9F2:
    LDA #$00                    ; A9F2
    STA $060F                   ; A9F4
    STA $0610                   ; A9F7
    RTS                         ; A9FA
RiverRacingSpawnRiverObject:
; random free entry of the 4-entry table at $0631 (16 bytes each), object type 1 one screen ahead
    JSR RandomNext              ; A9FB
    LDA RandomValue             ; A9FE
    AND #$03                    ; AA00
    ASL A                       ; AA02
    ASL A                       ; AA03
    ASL A                       ; AA04
    ASL A                       ; AA05
    TAX                         ; AA06
    LDA $0631,X                 ; AA07
    BNE RiverRacingSpawnRiverObject; AA0A
    LDA #$01                    ; AA0C
    STA $0631,X                 ; AA0E
    STA $0634,X                 ; AA11
    TXA                         ; AA14
    STA ObjRecord+15            ; AA15
    LDA #$00                    ; AA17
    STA $0632,X                 ; AA19
    JSR RandomNext              ; AA1C
    LDA RandomValue             ; AA1F
    LDY $060E                   ; AA21
    AND B014_AD30,Y             ; AA24
    BNE B014_AA2E               ; AA27
    LDA #$01                    ; AA29
    STA $0632,X                 ; AA2B
B014_AA2E:
    TXA                         ; AA2E
    CLC                         ; AA2F
    ADC #$60                    ; AA30
    STA ObjRecord+4             ; AA32
    LDA #$00                    ; AA34
    STA ObjRecord+5             ; AA36
    LDA CameraX                 ; AA38
    STA ObjRecord+6             ; AA3A
    STA $0635,X                 ; AA3C
    LDA CameraX+1               ; AA3F
    CLC                         ; AA41
    ADC #$01                    ; AA42
    STA ObjRecord+7             ; AA44
    STA $0636,X                 ; AA46
    LDA #$01                    ; AA49
    STA ObjRecord               ; AA4B
    LDA #$00                    ; AA4D
    STA ObjRecord+1             ; AA4F
    LDA #$00                    ; AA51
    STA ObjRecord+2             ; AA53
    LDA #$00                    ; AA55
    STA ObjRecord+3             ; AA57
    LDA #$02                    ; AA59
    STA ObjRecord+8             ; AA5B
    LDA #$00                    ; AA5D
    STA ObjRecord+9             ; AA5F
    LDA #$FF                    ; AA61
    STA ObjRecord+10            ; AA63
    LDA #$00                    ; AA65
    STA ObjRecord+11            ; AA67
    LDA #$04                    ; AA69
    STA ObjRecord+12            ; AA6B
    LDA #$00                    ; AA6D
    STA ObjRecord+13            ; AA6F
    LDA #$04                    ; AA71
    STA ObjRecord+14            ; AA73
    LDA #$A0                    ; AA75
    STA $04                     ; AA77
    LDA #$00                    ; AA79
    STA $05                     ; AA7B
    JSR DoNothing               ; AA7D
    JSR SpawnObjectSlots1to5    ; AA80
    RTS                         ; AA83
B014_AA84:
    RTS                         ; AA84
RiverRacingUpdateTokenTimers:
; while pad bit 7 is held counts $0612/$0613 down (reload $ABBA, token B via $AADC when $0673 = 0) and the token A timer
    LDA PadHeld1                ; AA85
    AND #$80                    ; AA87
    BEQ B014_AA84               ; AA89
    LDA $0612                   ; AA8B
    SEC                         ; AA8E
    SBC #$01                    ; AA8F
    STA $0612                   ; AA91
    LDA $0613                   ; AA94
    SBC #$00                    ; AA97
    STA $0613                   ; AA99
    BCS B014_AAA9               ; AA9C
    JSR RiverRacingResetTokenTimerB; AA9E
    LDA $0673                   ; AAA1
    BNE B014_AAA9               ; AAA4
    JSR RiverRacingSpawnTokenB  ; AAA6
B014_AAA9:
    LDA $0614                   ; AAA9
    SEC                         ; AAAC
    SBC #$01                    ; AAAD
    STA $0614                   ; AAAF
    LDA $0615                   ; AAB2
    SBC #$00                    ; AAB5
    STA $0615                   ; AAB7
    BCS B014_AAC7               ; AABA
    JSR RiverRacingResetTokenTimerA; AABC
    LDA $067A                   ; AABF
    BNE B014_AAC7               ; AAC2
    JSR RiverRacingSpawnTokenA  ; AAC4
B014_AAC7:
    RTS                         ; AAC7
RiverRacingFindFreeObjectEntry:
; X = first entry of the map object table at $0631 (16-byte stride) that is free (0) or the end marker ($FF); A = that byte
    LDX #$00                    ; AAC8
B014_AACA:
    LDA $0631,X                 ; AACA
    BEQ B014_AADB               ; AACD
    CMP #$FF                    ; AACF
    BEQ B014_AADB               ; AAD1
    TXA                         ; AAD3
    CLC                         ; AAD4
    ADC #$10                    ; AAD5
    TAX                         ; AAD7
    JMP B014_AACA               ; AAD8
B014_AADB:
    RTS                         ; AADB
RiverRacingSpawnTokenB:
; $0673 = 1, random lane Y $60 + n*$10, spawn
    LDA #$01                    ; AADC
    STA $0673                   ; AADE
    JSR RandomNext              ; AAE1
    LDA RandomValue             ; AAE4
    AND #$03                    ; AAE6
    ASL A                       ; AAE8
    ASL A                       ; AAE9
    ASL A                       ; AAEA
    ASL A                       ; AAEB
    CLC                         ; AAEC
    ADC #$60                    ; AAED
    STA ObjRecord+4             ; AAEF
    LDA #$00                    ; AAF1
    STA ObjRecord+5             ; AAF3
    LDA CameraX                 ; AAF5
    CLC                         ; AAF7
    ADC #$80                    ; AAF8
    STA ObjRecord+6             ; AAFA
    LDA CameraX+1               ; AAFC
    ADC #$01                    ; AAFE
    STA ObjRecord+7             ; AB00
    LDA #$03                    ; AB02
    STA ObjRecord               ; AB04
    LDA #$00                    ; AB06
    STA ObjRecord+1             ; AB08
    LDA #$00                    ; AB0A
    STA ObjRecord+2             ; AB0C
    LDA #$00                    ; AB0E
    STA ObjRecord+3             ; AB10
    LDA #$04                    ; AB12
    STA ObjRecord+8             ; AB14
    LDA #$00                    ; AB16
    STA ObjRecord+9             ; AB18
    LDA #$FF                    ; AB1A
    STA ObjRecord+10            ; AB1C
    LDA #$00                    ; AB1E
    STA ObjRecord+11            ; AB20
    LDA #$04                    ; AB22
    STA ObjRecord+12            ; AB24
    LDA #$00                    ; AB26
    STA ObjRecord+13            ; AB28
    LDA #$04                    ; AB2A
    STA ObjRecord+14            ; AB2C
    LDA #$A0                    ; AB2E
    STA $04                     ; AB30
    LDA #$00                    ; AB32
    STA $05                     ; AB34
    JSR DoNothing               ; AB36
    JSR SpawnObjectSlots1to5    ; AB39
    RTS                         ; AB3C
RiverRacingSpawnTokenA:
; $067A = 1, random lane Y $60 + n*$10, spawn
    LDA #$01                    ; AB3D
    STA $067A                   ; AB3F
    JSR RandomNext              ; AB42
    LDA RandomValue             ; AB45
    AND #$03                    ; AB47
    ASL A                       ; AB49
    ASL A                       ; AB4A
    ASL A                       ; AB4B
    ASL A                       ; AB4C
    CLC                         ; AB4D
    ADC #$60                    ; AB4E
    STA ObjRecord+4             ; AB50
    LDA #$00                    ; AB52
    STA ObjRecord+5             ; AB54
    LDA CameraX                 ; AB56
    CLC                         ; AB58
    ADC #$80                    ; AB59
    STA ObjRecord+6             ; AB5B
    LDA CameraX+1               ; AB5D
    ADC #$01                    ; AB5F
    STA ObjRecord+7             ; AB61
    LDA #$02                    ; AB63
    STA ObjRecord               ; AB65
    LDA #$00                    ; AB67
    STA ObjRecord+1             ; AB69
    LDA #$00                    ; AB6B
    STA ObjRecord+2             ; AB6D
    LDA #$00                    ; AB6F
    STA ObjRecord+3             ; AB71
    LDA #$03                    ; AB73
    STA ObjRecord+8             ; AB75
    LDA #$00                    ; AB77
    STA ObjRecord+9             ; AB79
    LDA #$FF                    ; AB7B
    STA ObjRecord+10            ; AB7D
    LDA #$00                    ; AB7F
    STA ObjRecord+11            ; AB81
    LDA #$04                    ; AB83
    STA ObjRecord+12            ; AB85
    LDA #$00                    ; AB87
    STA ObjRecord+13            ; AB89
    LDA #$04                    ; AB8B
    STA ObjRecord+14            ; AB8D
    LDA #$A0                    ; AB8F
    STA $04                     ; AB91
    LDA #$00                    ; AB93
    STA $05                     ; AB95
    JSR DoNothing               ; AB97
    JSR SpawnObjectSlots1to5    ; AB9A
    RTS                         ; AB9D
RiverRacingResetTokenTimerA:
; $0614/$0615 = random 0-127 + table $AD44 by level $060E
    JSR RandomNext              ; AB9E
    LDA $060E                   ; ABA1
    ASL A                       ; ABA4
    TAX                         ; ABA5
    LDA RandomValue             ; ABA6
    AND #$7F                    ; ABA8
    CLC                         ; ABAA
    ADC B014_AD44,X             ; ABAB
    STA $0614                   ; ABAE
    LDA #$00                    ; ABB1
    ADC B014_AD45,X             ; ABB3
    STA $0615                   ; ABB6
    RTS                         ; ABB9
RiverRacingResetTokenTimerB:
; $0612/$0613 = random 0-127 + table $AD3C by level $060E
    JSR RandomNext              ; ABBA
    LDA $060E                   ; ABBD
    ASL A                       ; ABC0
    TAX                         ; ABC1
    LDA RandomValue             ; ABC2
    AND #$7F                    ; ABC4
    CLC                         ; ABC6
    ADC B014_AD3C,X             ; ABC7
    STA $0612                   ; ABCA
    LDA #$00                    ; ABCD
    ADC B014_AD3D,X             ; ABCF
    STA $0613                   ; ABD2
    RTS                         ; ABD5
B014_ABD6:
    RTS                         ; ABD6
RiverRacingCountDownTime:
; every 60 frames ($0616) counts down timer digits $0617/$0618
    DEC $0616                   ; ABD7
    BNE B014_ABD6               ; ABDA
    LDA #$3C                    ; ABDC
    STA $0616                   ; ABDE
    LDA $0617                   ; ABE1
    SEC                         ; ABE4
    SBC #$01                    ; ABE5
    STA $0617                   ; ABE7
    BCS B014_ABD6               ; ABEA
    LDA #$09                    ; ABEC
    STA $0617                   ; ABEE
    LDA $0618                   ; ABF1
    SEC                         ; ABF4
    SBC #$01                    ; ABF5
    STA $0618                   ; ABF7
    BCS B014_ABD6               ; ABFA
    LDA #$00                    ; ABFC
    STA $0601                   ; ABFE
    LDA #$01                    ; AC01
    STA $0603                   ; AC03
    LDA #$44                    ; AC06
    JSR SetStateMajor           ; AC08
    JSR RiverRacingLoseTryOnTimeOver; AC0B
    RTS                         ; AC0E
RiverRacingSetStatusDigits:
; score $0684-$0688, tries $0682/$0683 and time + $0E into the status sprite copies
    LDY $0611                   ; AC0F
    LDA $0684,Y                 ; AC12
    CLC                         ; AC15
    ADC #$0E                    ; AC16
    STA $06BB                   ; AC18
    LDA $0685,Y                 ; AC1B
    CLC                         ; AC1E
    ADC #$0E                    ; AC1F
    STA $06B7                   ; AC21
    LDA $0686,Y                 ; AC24
    CLC                         ; AC27
    ADC #$0E                    ; AC28
    STA $06B3                   ; AC2A
    LDA $0687,Y                 ; AC2D
    CLC                         ; AC30
    ADC #$0E                    ; AC31
    STA $06AF                   ; AC33
    LDA $0688,Y                 ; AC36
    CLC                         ; AC39
    ADC #$0E                    ; AC3A
    STA $06AB                   ; AC3C
    LDA $0682,Y                 ; AC3F
    CLC                         ; AC42
    ADC #$0E                    ; AC43
    STA $06EB                   ; AC45
    LDA $0683,Y                 ; AC48
    CLC                         ; AC4B
    ADC #$0E                    ; AC4C
    STA $06E7                   ; AC4E
    LDA $0617                   ; AC51
    CLC                         ; AC54
    ADC #$0E                    ; AC55
    STA $06E3                   ; AC57
    LDA $0618                   ; AC5A
    CLC                         ; AC5D
    ADC #$0E                    ; AC5E
    STA $06DF                   ; AC60
    RTS                         ; AC63
RiverRacingLoseTryOnTimeOver:
; tries $0682 of player $0611 minus 1 (called from RiverRacingCountDownTime)
    LDY $0611                   ; AC64
    LDA $0682,Y                 ; AC67
    SEC                         ; AC6A
    SBC #$01                    ; AC6B
    STA $0682,Y                 ; AC6D
    BCS B014_AC8C               ; AC70
    LDA #$09                    ; AC72
    STA $0682,Y                 ; AC74
    LDA $0683,Y                 ; AC77
    SEC                         ; AC7A
    SBC #$01                    ; AC7B
    STA $0683,Y                 ; AC7D
    BCS B014_AC8C               ; AC80
    LDA #$45                    ; AC82
    JSR SetStateMajor           ; AC84
    LDA #$00                    ; AC87
    STA $0601                   ; AC89
B014_AC8C:
    RTS                         ; AC8C
RiverRacingCheckSpawnSpace:
; A = 0 if a used entry of the table at $0631 has its X ($0635/$0636) within $50 px of one screen ahead of the camera ($8A/$8B), else $FF at the end marker
    LDX #$00                    ; AC8D
B014_AC8F:
    LDA $0631,X                 ; AC8F
    BEQ B014_ACD0               ; AC92
    CMP #$FF                    ; AC94
    BNE B014_AC99               ; AC96
    RTS                         ; AC98
B014_AC99:
    LDA CameraX+1               ; AC99
    STA $01                     ; AC9B
    INC $01                     ; AC9D
    LDA $0635,X                 ; AC9F
    SEC                         ; ACA2
    SBC CameraX                 ; ACA3
    STA $00                     ; ACA5
    LDA $0636,X                 ; ACA7
    SBC $01                     ; ACAA
    STA $01                     ; ACAC
    BPL B014_ACC3               ; ACAE
    EOR #$FF                    ; ACB0
    STA $01                     ; ACB2
    LDA $00                     ; ACB4
    EOR #$FF                    ; ACB6
    CLC                         ; ACB8
    ADC #$01                    ; ACB9
    STA $00                     ; ACBB
    LDA $01                     ; ACBD
    ADC #$00                    ; ACBF
    STA $01                     ; ACC1
B014_ACC3:
    LDA $01                     ; ACC3
    BNE B014_ACD0               ; ACC5
    LDA $00                     ; ACC7
    CMP #$50                    ; ACC9
    BCS B014_ACD0               ; ACCB
    LDA #$00                    ; ACCD
    RTS                         ; ACCF
B014_ACD0:
    TXA                         ; ACD0
    CLC                         ; ACD1
    ADC #$10                    ; ACD2
    TAX                         ; ACD4
    JMP B014_AC8F               ; ACD5
B014_ACD8:
    .byte $40,$04
    .addr B010_90C1             ; ACDA
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$46,$06
    .byte $F8,$EC,$19,$00,$00,$EC,$0E,$00,$00,$F4,$0E,$00,$00,$FC,$0E,$00
    .byte $00,$04,$0E,$00,$00,$0C,$0E,$00
B014_AD04:
    .byte $40,$04
    .addr B010_90C1             ; AD06
    .byte $00,$00
    .addr B010_90C9             ; AD0A
    .addr B010_90CD             ; AD0C
    .byte $08,$14,$08,$14,$08,$14,$08,$14,$45,$06,$F8,$EC,$18,$02,$F8,$04
    .byte $1A,$00,$00,$EC,$0E,$00,$00,$F4,$0E,$00,$00,$04,$0E,$00,$00,$0C
    .byte $0E,$00
B014_AD30:
    .byte $FF,$06,$01,$00
B014_AD34:
    .byte $80
B014_AD35:
    .byte $01,$40,$01,$00,$01,$B0,$00
B014_AD3C:
    .byte $D0
B014_AD3D:
    .byte $00,$F0,$00,$10,$01,$30,$01
B014_AD44:
    .byte $00
B014_AD45:
    .byte $08,$00,$09,$00,$0A,$00,$0B
B014_AD4C:
    .byte $00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RiverRacingGetSpeed:
; player X speed / 8 into $B1, previous value in $B0
    LDA EngineSpeed             ; AD5C
    STA EngineSpeedOld          ; AD5E
    LDX #$00                    ; AD60
    LDA ObjSpeedXLo,X           ; AD62
    STA $01                     ; AD65
    LDA ObjSpeedXFrac,X         ; AD67
    STA $00                     ; AD6A
    LSR $01                     ; AD6C
    ROR $00                     ; AD6E
    LSR $01                     ; AD70
    ROR $00                     ; AD72
    LSR $01                     ; AD74
    ROR $00                     ; AD76
    LDA $00                     ; AD78
    STA EngineSpeed             ; AD7A
    RTS                         ; AD7C
B014_AD7D:
; data region $028D7D-$028D7D (map): bank 014 $AD7D: byte 0 (MapHeight, value 1) of the River Racing map header $AD7D, read by LDA ($00),Y with Y = 0 at $C677 in the map loader (into MapHeight; the pointer is bytes 2-3 of the map record, the word $AD7D at $C119); a traced run of River Racing reads it there
    .byte $01,$60,$0F,$00,$00,$06,$00,$01,$E4,$00
    .addr B014_ADF3             ; AD87
    .byte $35,$B9
    .addr B014_BBA1             ; AD8B
    .addr B014_AD93             ; AD8D
    .addr B014_ADF3             ; AD8F
    .byte $F3,$AD
B014_AD93:
; data region $028D93-$028DEB (map): bank 014 $AD93-$ADEB: screen info table ($76 of the map 4-7 headers), bytes for screens 0-$58, read by GetMapScreenInfo ($CE75) as the camera crosses each screen
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
; data region $028DEC-$028DF2 (unused): bank 014 $ADEC-$ADF2: entries $59-$5F of the 96-byte screen-info table $AD93 shared by maps 4-7 (header +16), indexed by GetMapScreenInfo $CE86 with the screen column: a River Racing level ends when the player's screen $0440 equals the end screen of level $060E from the table $A659 ($50, $58, $58, $58; RiverRacingCheckLevelEnd $A5BC-$A5DA), so the camera never reaches screens past it; no recording reads these bytes
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F
B014_ADF3:
; data region $028DF3-$028E94 (map): bank 014 $ADF3-$AE94: map 4 screen pointer table ($6E of header $AD7D), words for screens 0-$50 (level 0 end screen), read by GetMapMetatile ($CA36)
    .addr B014_B535             ; ADF3
    .addr B014_B135             ; ADF5
    .addr B014_B835             ; ADF7
    .addr B014_B335             ; ADF9
    .addr B014_B535             ; ADFB
    .addr B014_B235             ; ADFD
    .addr B014_B835             ; ADFF
    .addr B014_B235             ; AE01
    .addr B014_B335             ; AE03
    .addr B014_B535             ; AE05
    .addr B014_B435             ; AE07
    .addr B014_B335             ; AE09
    .addr B014_B835             ; AE0B
    .addr B014_B335             ; AE0D
    .addr B014_B735             ; AE0F
    .addr B014_B435             ; AE11
    .addr B014_B435             ; AE13
    .addr B014_B435             ; AE15
    .addr B014_B135             ; AE17
    .addr B014_B735             ; AE19
    .addr B014_B135             ; AE1B
    .addr B014_B435             ; AE1D
    .addr B014_B635             ; AE1F
    .addr B014_B635             ; AE21
    .addr B014_B535             ; AE23
    .addr B014_B735             ; AE25
    .addr B014_B435             ; AE27
    .addr B014_B635             ; AE29
    .addr B014_B235             ; AE2B
    .addr B014_B535             ; AE2D
    .addr B014_B535             ; AE2F
    .addr B014_B335             ; AE31
    .addr B014_B535             ; AE33
    .addr B014_B135             ; AE35
    .addr B014_B835             ; AE37
    .addr B014_B335             ; AE39
    .addr B014_B535             ; AE3B
    .addr B014_B235             ; AE3D
    .addr B014_B835             ; AE3F
    .addr B014_B235             ; AE41
    .addr B014_B335             ; AE43
    .addr B014_B535             ; AE45
    .addr B014_B435             ; AE47
    .addr B014_B335             ; AE49
    .addr B014_B835             ; AE4B
    .addr B014_B335             ; AE4D
    .addr B014_B735             ; AE4F
    .addr B014_B435             ; AE51
    .addr B014_B435             ; AE53
    .addr B014_B435             ; AE55
    .addr B014_B135             ; AE57
    .addr B014_B735             ; AE59
    .addr B014_B135             ; AE5B
    .addr B014_B435             ; AE5D
    .addr B014_B635             ; AE5F
    .addr B014_B635             ; AE61
    .addr B014_B535             ; AE63
    .addr B014_B735             ; AE65
    .addr B014_B435             ; AE67
    .addr B014_B635             ; AE69
    .addr B014_B235             ; AE6B
    .addr B014_B535             ; AE6D
    .addr B014_B535             ; AE6F
    .addr B014_B335             ; AE71
    .addr B014_B535             ; AE73
    .addr B014_B135             ; AE75
    .addr B014_B835             ; AE77
    .addr B014_B335             ; AE79
    .addr B014_B535             ; AE7B
    .addr B014_B235             ; AE7D
    .addr B014_B835             ; AE7F
    .addr B014_B235             ; AE81
    .addr B014_B335             ; AE83
    .addr B014_B535             ; AE85
    .addr B014_B435             ; AE87
    .addr B014_B335             ; AE89
    .addr B014_B835             ; AE8B
    .addr B014_B335             ; AE8D
    .addr B014_B735             ; AE8F
    .addr B014_B435             ; AE91
    .addr B014_B435             ; AE93
; data region $028E95-$028EB2 (unused): bank 014 $AE95-$AEB2: entries $51-$5F (words $B135-$B835) of the 96-entry screen table $ADF3 of map 4 (level 0, header $AD7D +10), indexed by GetMapMetatile $CA39 with 2 * screen column: a River Racing level ends when the player's screen $0440 equals the end screen of level $060E from the table $A659 ($50, $58, $58, $58; RiverRacingCheckLevelEnd $A5BC-$A5DA), so the camera never reaches screens past it; no recording reads these bytes
    .addr B014_B435             ; AE95
    .addr B014_B135             ; AE97
    .addr B014_B735             ; AE99
    .addr B014_B135             ; AE9B
    .addr B014_B435             ; AE9D
    .addr B014_B635             ; AE9F
    .addr B014_B635             ; AEA1
    .addr B014_B535             ; AEA3
    .addr B014_B735             ; AEA5
    .addr B014_B435             ; AEA7
    .addr B014_B635             ; AEA9
    .addr B014_B235             ; AEAB
    .addr B014_B535             ; AEAD
    .addr B014_B535             ; AEAF
    .addr B014_B335             ; AEB1
    .byte $01,$60,$0F,$00,$00,$06,$00,$01,$E4,$00,$C9,$AE,$35,$B9,$A1,$BB
    .byte $93,$AD,$F3,$AD,$F3,$AD
; data region $028EC9-$028F7A (map): bank 014 $AEC9-$AF7A: map 5 screen pointer table ($6E of header $AEB3), words for screens 0-$58 (level 1 end screen), GetMapMetatile ($CA36)
    .byte $35,$B1,$35,$B4,$35,$B8,$35,$B3,$35,$B5,$35,$B4,$35,$B2,$35,$B4
    .byte $35,$B2,$35,$B5,$35,$B1,$35,$B6,$35,$B8,$35,$B6,$35,$B1,$35,$B3
    .byte $35,$B3,$35,$B2,$35,$B7,$35,$B5,$35,$B4,$35,$B3,$35,$B7,$35,$B7
    .byte $35,$B6,$35,$B3,$35,$B2,$35,$B4,$35,$B6,$35,$B3,$35,$B8,$35,$B8
    .byte $35,$B1,$35,$B4,$35,$B8,$35,$B3,$35,$B5,$35,$B4,$35,$B2,$35,$B4
    .byte $35,$B2,$35,$B5,$35,$B1,$35,$B6,$35,$B8,$35,$B6,$35,$B1,$35,$B3
    .byte $35,$B3,$35,$B2,$35,$B7,$35,$B5,$35,$B4,$35,$B3,$35,$B7,$35,$B7
    .byte $35,$B6,$35,$B3,$35,$B2,$35,$B4,$35,$B6,$35,$B3,$35,$B8,$35,$B8
    .byte $35,$B1,$35,$B4,$35,$B8,$35,$B3,$35,$B5,$35,$B4,$35,$B2,$35,$B4
    .byte $35,$B2,$35,$B5,$35,$B1,$35,$B6,$35,$B8,$35,$B6,$35,$B1,$35,$B3
    .byte $35,$B3,$35,$B2,$35,$B7,$35,$B5,$35,$B4,$35,$B3,$35,$B7,$35,$B7
    .byte $35,$B6
; data region $028F7B-$028F88 (unused): bank 014 $AF7B-$AF88: entries $59-$5F of the 96-entry screen table $AEC9 of map 5 (level 1, header $AEB3 +10), indexed by GetMapMetatile $CA39 with 2 * screen column: a River Racing level ends when the player's screen $0440 equals the end screen of level $060E from the table $A659 ($50, $58, $58, $58; RiverRacingCheckLevelEnd $A5BC-$A5DA), so the camera never reaches screens past it; no recording reads these bytes
    .byte $35,$B3,$35,$B2,$35,$B4,$35,$B6,$35,$B3,$35,$B8,$35,$B8,$01,$60
    .byte $0F,$00,$00,$06,$00,$01,$E4,$00,$9F,$AF,$35,$B9,$A1,$BB,$93,$AD
    .byte $F3,$AD,$F3,$AD
; data region $028F9F-$029050 (map): bank 014 $AF9F-$B050: map 6 screen pointer table ($6E of header $AF89), words for screens 0-$58 (level 2 end screen), GetMapMetatile ($CA36)
    .byte $35,$B2,$35,$B6,$35,$B5,$35,$B1,$35,$B2,$35,$B4,$35,$B8,$35,$B4
    .byte $35,$B5,$35,$B3,$35,$B8,$35,$B3,$35,$B6,$35,$B7,$35,$B4,$35,$B3
    .byte $35,$B7,$35,$B2,$35,$B4,$35,$B7,$35,$B8,$35,$B8,$35,$B1,$35,$B5
    .byte $35,$B4,$35,$B6,$35,$B1,$35,$B5,$35,$B2,$35,$B3,$35,$B6,$35,$B7
    .byte $35,$B2,$35,$B6,$35,$B5,$35,$B1,$35,$B2,$35,$B4,$35,$B8,$35,$B4
    .byte $35,$B5,$35,$B3,$35,$B8,$35,$B3,$35,$B6,$35,$B7,$35,$B4,$35,$B3
    .byte $35,$B7,$35,$B2,$35,$B4,$35,$B7,$35,$B8,$35,$B8,$35,$B1,$35,$B5
    .byte $35,$B4,$35,$B6,$35,$B1,$35,$B5,$35,$B2,$35,$B3,$35,$B6,$35,$B7
    .byte $35,$B2,$35,$B6,$35,$B5,$35,$B1,$35,$B2,$35,$B4,$35,$B8,$35,$B4
    .byte $35,$B5,$35,$B3,$35,$B8,$35,$B3,$35,$B6,$35,$B7,$35,$B4,$35,$B3
    .byte $35,$B7,$35,$B2,$35,$B4,$35,$B7,$35,$B8,$35,$B8,$35,$B1,$35,$B5
    .byte $35,$B4
; data region $029051-$02905E (unused): bank 014 $B051-$B05E: entries $59-$5F of the 96-entry screen table $AF9F of map 6 (level 2, header $AF89 +10), indexed by GetMapMetatile $CA39 with 2 * screen column: a River Racing level ends when the player's screen $0440 equals the end screen of level $060E from the table $A659 ($50, $58, $58, $58; RiverRacingCheckLevelEnd $A5BC-$A5DA), so the camera never reaches screens past it; no recording reads these bytes
    .byte $35,$B6,$35,$B1,$35,$B5,$35,$B2,$35,$B3,$35,$B6,$35,$B7,$01,$60
    .byte $0F,$00,$00,$06,$00,$01,$E4,$00,$75,$B0,$35,$B9,$A1,$BB,$93,$AD
    .byte $F3,$AD,$F3,$AD
; data region $029075-$029126 (map): bank 014 $B075-$B126: map 7 screen pointer table ($6E of header $B05F), words for screens 0-$58 (level 3 end screen), GetMapMetatile ($CA36)
    .byte $35,$B8,$35,$B1,$35,$B6,$35,$B7,$35,$B3,$35,$B7,$35,$B8,$35,$B3
    .byte $35,$B4,$35,$B7,$35,$B2,$35,$B8,$35,$B2,$35,$B4,$35,$B3,$35,$B6
    .byte $35,$B7,$35,$B3,$35,$B5,$35,$B4,$35,$B6,$35,$B8,$35,$B2,$35,$B1
    .byte $35,$B1,$35,$B5,$35,$B3,$35,$B3,$35,$B4,$35,$B5,$35,$B6,$35,$B5
    .byte $35,$B8,$35,$B1,$35,$B6,$35,$B7,$35,$B3,$35,$B7,$35,$B8,$35,$B3
    .byte $35,$B4,$35,$B7,$35,$B2,$35,$B8,$35,$B2,$35,$B4,$35,$B3,$35,$B6
    .byte $35,$B7,$35,$B3,$35,$B5,$35,$B4,$35,$B6,$35,$B8,$35,$B2,$35,$B1
    .byte $35,$B1,$35,$B5,$35,$B3,$35,$B3,$35,$B4,$35,$B5,$35,$B6,$35,$B5
    .byte $35,$B8,$35,$B1,$35,$B6,$35,$B7,$35,$B3,$35,$B7,$35,$B8,$35,$B3
    .byte $35,$B4,$35,$B7,$35,$B2,$35,$B8,$35,$B2,$35,$B4,$35,$B3,$35,$B6
    .byte $35,$B7,$35,$B3,$35,$B5,$35,$B4,$35,$B6,$35,$B8,$35,$B2,$35,$B1
    .byte $35,$B1
; data region $029127-$029134 (unused): bank 014 $B127-$B134: entries $59-$5F of the 96-entry screen table $B075 of map 7 (level 3, header $B05F +10), indexed by GetMapMetatile $CA39 with 2 * screen column: a River Racing level ends when the player's screen $0440 equals the end screen of level $060E from the table $A659 ($50, $58, $58, $58; RiverRacingCheckLevelEnd $A5BC-$A5DA), so the camera never reaches screens past it; no recording reads these bytes
    .byte $35,$B5,$35,$B3,$35,$B3,$35,$B4,$35,$B5,$35,$B6,$35,$B5
B014_B135:
    .byte $01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$03,$04,$05,$00
    .byte $06,$07,$06,$07,$06,$07,$06,$07,$06,$07,$06,$07,$08,$09,$0A,$00
    .byte $03,$04,$03,$04,$03,$04,$03,$04,$0B,$0C,$0C,$0D,$03,$04,$05,$00
    .byte $08,$09,$0E,$09,$0E,$09,$0E,$09,$0F,$10,$10,$11,$08,$09,$0A,$00
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$17,$18,$18,$18,$18,$18,$18,$18,$18,$19
    .byte $1A,$1B,$00,$1A,$1B,$00,$1C,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E
    .byte $1F,$20,$21,$1F,$20,$21,$1C,$22,$22,$22,$22,$22,$22,$22,$22,$1E
    .byte $23,$24,$25,$23,$24,$25,$1C,$26,$26,$26,$26,$26,$26,$26,$26,$1E
    .byte $27,$28,$25,$27,$28,$25,$1C,$29,$29,$29,$29,$29,$29,$29,$29,$1E
; data region $029225-$029234 (unused): bank 014 $B225-$B234: metatile row 15 of map screen $B135 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B235:
    .byte $0B,$0C,$0C,$0D,$00,$00,$00,$00,$00,$2A,$2B,$21,$2C,$2D,$21,$2E
    .byte $0F,$10,$10,$11,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$25,$39
    .byte $00,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$2A,$2B,$21,$42,$43,$44,$39
    .byte $1A,$45,$45,$1B,$46,$47,$48,$49,$4A,$34,$35,$36,$1A,$45,$45,$11
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16
    .byte $0B,$4B,$4C,$4D,$4B,$4C,$4D,$4E,$4F,$50,$51,$4E,$4F,$50,$51,$0D
    .byte $52,$4D,$4D,$4D,$4D,$4D,$4D,$53,$54,$55,$56,$53,$54,$55,$56,$57
    .byte $52,$4B,$4C,$4D,$4B,$4C,$4D,$4E,$4F,$50,$51,$4E,$4F,$50,$51,$57
    .byte $52,$4D,$4D,$4D,$4D,$4D,$4D,$53,$54,$55,$56,$53,$54,$55,$56,$11
; data region $029325-$029334 (unused): bank 014 $B325-$B334: metatile row 15 of map screen $B235 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B335:
    .byte $00,$0B,$0D,$58,$59,$59,$59,$59,$59,$59,$5A,$21,$00,$00,$00,$00
    .byte $00,$52,$57,$5B,$5C,$5D,$5E,$5F,$5C,$5D,$60,$25,$61,$62,$63,$64
    .byte $00,$52,$57,$65,$66,$67,$66,$67,$68,$69,$6A,$25,$6B,$62,$6C,$00
    .byte $00,$0F,$11,$42,$43,$43,$43,$43,$43,$43,$43,$44,$6D,$6E,$6F,$64
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16
    .byte $0B,$0C,$70,$45,$1B,$00,$2F,$30,$31,$32,$33,$01,$02,$01,$02,$00
    .byte $52,$4D,$57,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$06,$07,$06,$07,$00
    .byte $03,$03,$04,$03,$05,$71,$46,$47,$48,$49,$4A,$01,$02,$01,$02,$00
    .byte $08,$0E,$09,$0E,$0A,$00,$00,$00,$00,$00,$00,$06,$07,$06,$07,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B435:
    .byte $00,$00,$00,$00,$00,$00,$00,$03,$04,$05,$00,$00,$00,$00,$00,$00
    .byte $61,$62,$63,$61,$62,$63,$64,$08,$09,$0A,$2F,$30,$31,$32,$33,$00
    .byte $6B,$62,$6C,$6B,$62,$6C,$00,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$00
    .byte $6D,$6E,$6F,$6D,$6E,$6F,$64,$00,$00,$71,$46,$47,$48,$49,$4A,$00
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16
    .byte $1A,$1B,$2A,$2B,$2A,$2B,$21,$0B,$2C,$2D,$2C,$2D,$21,$1A,$1B,$00
    .byte $00,$00,$72,$35,$72,$35,$36,$52,$37,$38,$37,$38,$25,$00,$00,$00
    .byte $1A,$1B,$2A,$2B,$2A,$2B,$25,$52,$2C,$2D,$2C,$2D,$25,$1A,$1B,$00
    .byte $00,$00,$72,$35,$72,$35,$36,$52,$37,$38,$37,$38,$25,$00,$00,$00
; data region $029525-$029534 (unused): bank 014 $B525-$B534: metatile row 15 of map screen $B435 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B535:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1C,$29,$29,$1E
    .byte $4B,$4C,$4D,$4B,$4C,$4D,$4B,$4C,$4D,$4B,$4C,$00,$1C,$1D,$1D,$1E
    .byte $4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$1C,$22,$22,$1E
    .byte $4B,$4C,$4D,$4B,$4C,$4D,$4B,$4C,$4D,$4B,$4C,$00,$1C,$26,$26,$1E
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$73,$74,$74,$75
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16
    .byte $1A,$1B,$03,$04,$03,$04,$03,$76,$03,$04,$03,$04,$03,$76,$0B,$0D
    .byte $00,$00,$03,$04,$03,$04,$03,$77,$03,$04,$03,$04,$03,$77,$52,$57
    .byte $1A,$1B,$03,$04,$03,$04,$03,$77,$03,$04,$03,$04,$03,$77,$52,$57
    .byte $00,$00,$78,$79,$7A,$79,$7A,$7B,$78,$79,$7A,$79,$7A,$7B,$0F,$11
; data region $029625-$029634 (unused): bank 014 $B625-$B634: metatile row 15 of map screen $B535 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B635:
    .byte $1C,$29,$29,$29,$29,$29,$1E,$1F,$20,$21,$1F,$20,$21,$1F,$20,$21
    .byte $1C,$1D,$1D,$1D,$1D,$1D,$1E,$23,$24,$25,$23,$24,$25,$23,$24,$25
    .byte $1C,$22,$22,$22,$22,$22,$1E,$27,$28,$25,$27,$28,$25,$27,$28,$25
    .byte $1C,$26,$26,$26,$26,$26,$1E,$42,$43,$44,$42,$43,$44,$42,$43,$44
    .byte $73,$74,$74,$74,$74,$74,$75,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$17,$18,$18,$18,$18,$18,$18,$19
    .byte $00,$01,$02,$01,$02,$0B,$0C,$0D,$1C,$1D,$1D,$1D,$1D,$1D,$1D,$1E
    .byte $00,$06,$07,$06,$07,$52,$4D,$57,$1C,$26,$26,$26,$26,$26,$26,$1E
    .byte $00,$01,$02,$01,$02,$52,$4D,$57,$1C,$1D,$1D,$1D,$1D,$1D,$1D,$1E
    .byte $00,$06,$07,$06,$07,$0F,$10,$11,$1C,$26,$26,$26,$26,$26,$26,$1E
; data region $029725-$029734 (unused): bank 014 $B725-$B734: metatile row 15 of map screen $B635 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B735:
    .byte $53,$54,$55,$56,$00,$53,$54,$55,$56,$4D,$03,$04,$03,$04,$03,$76
    .byte $4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$4D,$03,$04,$03,$04,$03,$77
    .byte $4E,$4F,$50,$51,$4D,$4E,$4F,$50,$51,$4D,$03,$04,$03,$04,$03,$77
    .byte $53,$54,$55,$56,$4D,$53,$54,$55,$56,$4D,$78,$79,$7A,$79,$7A,$7B
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $17,$18,$18,$18,$18,$18,$18,$18,$18,$18,$19,$16,$16,$16,$16,$16
    .byte $1C,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$0B,$4B,$4C,$4B,$4C
    .byte $1C,$26,$26,$26,$26,$26,$26,$26,$26,$26,$1E,$52,$4B,$4C,$4B,$4C
    .byte $1C,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$52,$4B,$4C,$4B,$4C
    .byte $1C,$26,$26,$26,$26,$26,$26,$26,$26,$26,$1E,$0F,$4B,$4C,$4B,$4C
; data region $029825-$029834 (unused): bank 014 $B825-$B834: metatile row 15 of map screen $B735 of maps 4-7: River Racing shows only screen row 0, metatile rows 0-14 of maps 4-7 (1 screen high, bottom limit 15 rows in the headers): its start state sets CameraY, CamScreenRow and CamMetaRow to 0 ($A6A5-$A6BF) and it stores only 0 in MapSpeedY ($A79C), and the column builder BuildMapColumn $C94D reads 15 rows from CamMetaRow; row 15 would be the 16th row, below the 240-line nametable, and no recording reads it
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B014_B835:
    .byte $0B,$0D,$4B,$4B,$0D,$1C,$1D,$26,$1D,$1E,$00,$1C,$1D,$26,$1D,$1E
    .byte $52,$57,$4B,$4B,$57,$1C,$1D,$26,$1D,$1E,$64,$1C,$1D,$26,$1D,$1E
    .byte $52,$57,$4B,$4B,$57,$1C,$1D,$26,$1D,$1E,$00,$1C,$1D,$26,$1D,$1E
    .byte $0F,$11,$4B,$4B,$11,$1C,$1D,$26,$1D,$1E,$64,$1C,$1D,$26,$1D,$1E
    .byte $12,$12,$12,$12,$12,$73,$74,$74,$74,$75,$12,$73,$74,$74,$74,$75
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15
    .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13
    .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16
    .byte $00,$00,$00,$00,$2F,$30,$31,$32,$33,$58,$59,$59,$59,$59,$5A,$21
    .byte $00,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$5B,$5E,$5F,$5C,$5E,$60,$25
    .byte $00,$03,$05,$71,$46,$47,$48,$49,$4A,$65,$66,$67,$66,$66,$6A,$25
    .byte $00,$08,$0A,$00,$00,$00,$00,$00,$00,$42,$43,$43,$43,$43,$43,$44
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$01,$02,$08,$09,$01,$03,$04,$0A,$0B,$01,$05
    .byte $05,$0C,$0C,$02,$05,$06,$0C,$0D,$02,$05,$07,$0C,$0E,$02,$08,$0F
    .byte $13,$14,$01,$10,$0B,$15,$16,$01,$11,$11,$17,$18,$02,$11,$12,$18
    .byte $18,$02,$11,$0E,$18,$19,$02,$1A,$1B,$1D,$1E,$02,$1B,$1B,$1E,$1E
    .byte $02,$1B,$1C,$1E,$1F,$02,$11,$11,$18,$18,$02,$1D,$1E,$20,$21,$02
    .byte $1E,$1E,$21,$21,$02,$1E,$1F,$21,$22,$02,$00,$00,$23,$23,$01,$24
    .byte $25,$26,$24,$00,$25,$26,$24,$25,$00,$26,$24,$25,$26,$00,$23,$23
    .byte $00,$00,$01,$23,$23,$00,$27,$01,$23,$23,$28,$28,$01,$23,$23,$29
    .byte $00,$01,$1A,$1B,$20,$21,$02,$1B,$1C,$21,$22,$02,$00,$2A,$00,$2A
    .byte $01,$2B,$2C,$2E,$2F,$03,$2D,$00,$2D,$00,$01,$30,$30,$34,$34,$00
    .byte $31,$31,$35,$35,$03,$07,$00,$0E,$00,$02,$32,$33,$36,$37,$02,$38
    .byte $38,$30,$30,$00,$39,$39,$31,$31,$03,$0E,$00,$0E,$00,$02,$3A,$3B
    .byte $3C,$3D,$03,$34,$34,$38,$38,$00,$35,$35,$39,$39,$03,$3E,$3F,$40
    .byte $41,$02,$42,$43,$4A,$4B,$03,$44,$45,$4C,$4D,$03,$46,$47,$4E,$00
    .byte $02,$48,$49,$00,$4F,$02,$1A,$1C,$1D,$1F,$02,$00,$00,$00,$58,$02
    .byte $00,$00,$59,$5A,$02,$00,$00,$5B,$5C,$02,$00,$00,$5D,$5E,$02,$00
    .byte $00,$5F,$60,$02,$50,$51,$61,$62,$03,$52,$53,$62,$63,$03,$0E,$00
    .byte $64,$00,$02,$54,$55,$65,$66,$02,$56,$57,$67,$68,$02,$1D,$1F,$1D
    .byte $1F,$02,$00,$69,$00,$79,$02,$6A,$6B,$7A,$7B,$02,$6C,$6D,$7C,$7D
    .byte $02,$6E,$6F,$7E,$7F,$02,$70,$71,$80,$81,$02,$72,$73,$82,$73,$02
    .byte $74,$75,$83,$84,$02,$76,$77,$85,$77,$02,$17,$18,$00,$00,$02,$18
    .byte $18,$00,$00,$02,$78,$00,$00,$00,$01,$1B,$1B,$21,$21,$02,$86,$87
    .byte $00,$17,$02,$88,$88,$18,$18,$02,$89,$8A,$18,$18,$02,$8B,$8C,$18
    .byte $18,$02,$8D,$8E,$18,$8F,$02,$90,$91,$9B,$9C,$03,$91,$92,$9D,$9E
    .byte $03,$1E,$1E,$1E,$1E,$02,$93,$94,$9F,$A0,$01,$95,$96,$A1,$A2,$01
    .byte $97,$98,$A3,$A4,$01,$99,$9A,$A5,$A6,$01,$1D,$1E,$1D,$1E,$02,$9F
    .byte $A7,$AC,$AD,$01,$A8,$A9,$AE,$AE,$01,$A9,$AA,$AE,$AF,$01,$AB,$A6
    .byte $B0,$B1,$01,$1E,$1F,$1E,$1F,$02,$B2,$B3,$B5,$B6,$02,$B3,$B3,$B7
    .byte $B7,$02,$B3,$B4,$B7,$B8,$02,$B9,$BA,$B5,$C8,$02,$BB,$BC,$C9,$CA
    .byte $01,$BD,$BE,$CB,$CC,$01,$B6,$B7,$BF,$CD,$01,$B6,$BF,$CC,$BF,$01
    .byte $C0,$C1,$CE,$B8,$02,$C2,$C3,$09,$09,$02,$C4,$C5,$C4,$C5,$02,$C6
    .byte $C7,$C5,$CF,$02,$1A,$1C,$20,$22,$02,$B5,$D0,$D5,$D6,$02,$D1,$D2
    .byte $D6,$D6,$02,$D1,$D1,$D6,$D6,$02,$D1,$D3,$D6,$D6,$02,$D0,$D1,$D6
    .byte $D6,$02,$D4,$B8,$D6,$D7,$02,$09,$09,$09,$09,$02,$C5,$CF,$C5,$CF
    .byte $02,$09,$09,$D8,$D9,$02,$C4,$C5,$DA,$DA,$02,$C5,$CF,$DB,$DC,$02
    .byte $1B,$1B,$1E,$DD,$02,$00,$DE,$00,$00,$01,$DF,$51,$E0,$62,$03,$00
    .byte $E1,$23,$23,$01,$E2,$E2,$23,$23,$01,$E3,$00,$23,$23,$01,$06,$07
    .byte $0D,$0E,$02,$06,$0E,$0D,$0E,$02,$05,$05,$17,$18,$02,$05,$06,$18
    .byte $18,$02,$05,$05,$18,$18,$02,$06,$0E,$18,$19,$02
B014_BBA1:
    .byte $00,$21,$12,$03,$00,$2C,$2D,$0E,$00,$28,$17,$0E,$00,$29,$19,$0E
    .byte $FF
; data region $029BB2-$029BB2 (unused): bank 014 $BBB2-$BBB2: second $FF after the empty object list $BBB1 shared by maps 4-7 (map records 4-7 at $C117-$C12F: +4/+5 = $BBB1, +6/+7 = $BBB2, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .incbin "baserom.bin", $029BB2, $044E   ; 2% drawn as graphics
