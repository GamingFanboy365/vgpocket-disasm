; Shared engine (10 games) -- bank $01B, file $036000-$037FFF, CPU $A000-$BFFF
; code 3216 bytes, CPU data 3333, graphics 0, untouched 1722
.segment "BANK_01B"

Bank01B = *                  ; bank start, for the .assert lines below
; data region $036000-$036000 (unused): bank number byte $0B at the start of bank 01B (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $0B
    .assert * - Bank01B = SubGameObjectTypes - $A000, error, "SubGameObjectTypes must stay at $A001: code reads it there in every bank mapped at $A000 (data/banks)"
    .addr B01B_A017             ; A001
    .addr B01B_A216             ; A003
    .addr B01B_A296             ; A005
    .addr B01B_A367             ; A007
    .addr B01B_A3E5             ; A009
    .addr B01B_A41B             ; A00B
    .addr B01B_A4A9             ; A00D
    .addr B01B_A4CB             ; A00F
    .addr B01B_A4ED             ; A011
    .addr B01B_A54C             ; A013
    .addr B01B_A5E9             ; A015
B01B_A017:
    .addr B01B_A019             ; A017
B01B_A019:
    .addr B01B_A01B             ; A019
B01B_A01B:
    .addr B01B_A029             ; A01B
    .addr B01B_A043             ; A01D
    .addr B01B_A09B             ; A01F
    .addr B01B_A0F1             ; A021
    .addr B01B_A147             ; A023
    .addr B01B_A1A0             ; A025
; data region $036027-$036028 (table): bank 01B $A027-$A028: entry 6 ($A027) of the action table $A01B (type 0, ObjAnimSet high nibble 0, low nibble 0, bank 01B): pointer $A1F9 to action record 6, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B01B_A1F9             ; A027
B01B_A029:
    .addr B01B_A033             ; A029
    .byte $10,$02,$00,$00,$00,$00
; data region $036031-$036032 (table): bank 01B $A031-$A032: bytes of the action record $A029-$A032 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 01B): +0/+1 handler $A033 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 2 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 2 frame numbers $02,$FF (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .byte $02,$FF
B01B_A033:
    LDA #$01                    ; A033
    STA ObjAction,X             ; A035
    LDA ObjConvert,X            ; A038
    AND #$8F                    ; A03B
    ORA #$80                    ; A03D
    STA ObjConvert,X            ; A03F
    RTS                         ; A042
B01B_A043:
; data region $036043-$036043 (table): bank 01B $A043: low byte of the handler word $A05D at +0 of the action record $A043 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A01D of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A044, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A042
    .addr B01B_A05D             ; A043
    .byte $08,$06,$00,$00,$00,$00
B01B_A04B:
    .byte $02,$02,$02,$02,$02,$02
B01B_A051:
; data region $036051-$03605C (table): bank 01B $A051-$A05C: Spin Ball animation frame lists $A051 and $A057 (6 frames each, the count 6 is byte +3 of the action record $A043): the action handler $A05D stores them in ObjAnimListLo/Hi for ball mode $060D = 1 (LDA #$51/#$A0 at $A078/$A07D) and $060D >= 2 ($A085/$A08A), next to the mode-0 list $A04B; EVTActFun reads them at $E7EE/$E817 indexed by ObjAnimFrame; mode $060D is set nonzero by the item code at $AA13/$ADA3 (no recording reaches it)
    .byte $16,$16,$17,$17,$18,$18
B01B_A057:
    .byte $16,$FF,$17,$FF,$18,$FF
B01B_A05D:
    LDA #$00                    ; A05D
    STA ObjHitClass,X           ; A05F
    LDA $060D                   ; A062
    BNE B01B_A074               ; A065
    LDA #<B01B_A04B             ; A067
    STA ObjAnimListLo,X         ; A069
    LDA #>B01B_A04B             ; A06C
    STA ObjAnimListHi,X         ; A06E
    JMP B01B_A08F               ; A071
B01B_A074:
    CMP #$01                    ; A074
    BNE B01B_A085               ; A076
    LDA #<B01B_A051             ; A078
    STA ObjAnimListLo,X         ; A07A
    LDA #>B01B_A051             ; A07D
    STA ObjAnimListHi,X         ; A07F
    JMP B01B_A08F               ; A082
B01B_A085:
    LDA #<B01B_A057             ; A085
    STA ObjAnimListLo,X         ; A087
    LDA #>B01B_A057             ; A08A
    STA ObjAnimListHi,X         ; A08C
B01B_A08F:
    LDA #$00                    ; A08F
    STA $0609                   ; A091
    STA $0608                   ; A094
    JSR SpinBallSteer           ; A097
    RTS                         ; A09A
B01B_A09B:
; data region $03609B-$03609B (table): bank 01B $A09B: low byte of the handler word $A0B5 at +0 of the action record $A09B (type 0, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A01F of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A09C, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A09A
    .addr B01B_A0B5             ; A09B
    .byte $08,$06,$00,$00,$00,$00
B01B_A0A3:
    .byte $00,$00,$00,$00,$00,$00
B01B_A0A9:
; data region $0360A9-$0360B4 (table): bank 01B $A0A9-$A0B4: Spin Ball animation frame lists $A0A9 and $A0AF (6 frames each, the count 6 is byte +3 of the action record $A09B): the action handler $A0B5 stores them in ObjAnimListLo/Hi for ball mode $060D = 1 (LDA #$A9/#$A0 at $A0D0/$A0D5) and $060D >= 2 ($A0DD/$A0E2), next to the mode-0 list $A0A3; EVTActFun reads them at $E7EE/$E817 indexed by ObjAnimFrame; mode $060D is set nonzero by the item code at $AA13/$ADA3 (no recording reaches it)
    .byte $16,$16,$17,$17,$18,$18
B01B_A0AF:
    .byte $16,$FF,$17,$FF,$18,$FF
B01B_A0B5:
    LDA #$01                    ; A0B5
    STA ObjHitClass,X           ; A0B7
    LDA $060D                   ; A0BA
    BNE B01B_A0CC               ; A0BD
    LDA #<B01B_A0A3             ; A0BF
    STA ObjAnimListLo,X         ; A0C1
    LDA #>B01B_A0A3             ; A0C4
    STA ObjAnimListHi,X         ; A0C6
    JMP B01B_A0E7               ; A0C9
B01B_A0CC:
    CMP #$01                    ; A0CC
    BNE B01B_A0DD               ; A0CE
    LDA #<B01B_A0A9             ; A0D0
    STA ObjAnimListLo,X         ; A0D2
    LDA #>B01B_A0A9             ; A0D5
    STA ObjAnimListHi,X         ; A0D7
    JMP B01B_A0E7               ; A0DA
B01B_A0DD:
    LDA #<B01B_A0AF             ; A0DD
    STA ObjAnimListLo,X         ; A0DF
    LDA #>B01B_A0AF             ; A0E2
    STA ObjAnimListHi,X         ; A0E4
B01B_A0E7:
    JSR SpinBallAccelUp         ; A0E7
    JSR SpinBallClampSpeedUp    ; A0EA
    JSR SpinBallSteer           ; A0ED
    RTS                         ; A0F0
B01B_A0F1:
; data region $0360F1-$0360F1 (table): bank 01B $A0F1: low byte of the handler word $A10B at +0 of the action record $A0F1 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 3: word at $A021 of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A0F2, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A0F0
    .addr B01B_A10B             ; A0F1
    .byte $08,$06,$00,$00,$00,$00
B01B_A0F9:
    .byte $01,$01,$01,$01,$01,$01
B01B_A0FF:
; data region $0360FF-$03610A (table): bank 01B $A0FF-$A10A: Spin Ball animation frame lists $A0FF and $A105 (6 frames each, the count 6 is byte +3 of the action record $A0F1): the action handler $A10B stores them in ObjAnimListLo/Hi for ball mode $060D = 1 (LDA #$FF/#$A0 at $A126/$A12B) and $060D >= 2 ($A133/$A138), next to the mode-0 list $A0F9; EVTActFun reads them at $E7EE/$E817 indexed by ObjAnimFrame; mode $060D is set nonzero by the item code at $AA13/$ADA3 (no recording reaches it)
    .byte $16,$16,$17,$17,$18,$18
B01B_A105:
    .byte $16,$FF,$17,$FF,$18,$FF
B01B_A10B:
    LDA #$01                    ; A10B
    STA ObjHitClass,X           ; A10D
    LDA $060D                   ; A110
    BNE B01B_A122               ; A113
    LDA #<B01B_A0F9             ; A115
    STA ObjAnimListLo,X         ; A117
    LDA #>B01B_A0F9             ; A11A
    STA ObjAnimListHi,X         ; A11C
    JMP B01B_A13D               ; A11F
B01B_A122:
    CMP #$01                    ; A122
    BNE B01B_A133               ; A124
    LDA #<B01B_A0FF             ; A126
    STA ObjAnimListLo,X         ; A128
    LDA #>B01B_A0FF             ; A12B
    STA ObjAnimListHi,X         ; A12D
    JMP B01B_A13D               ; A130
B01B_A133:
    LDA #<B01B_A105             ; A133
    STA ObjAnimListLo,X         ; A135
    LDA #>B01B_A105             ; A138
    STA ObjAnimListHi,X         ; A13A
B01B_A13D:
    JSR SpinBallAccelDown       ; A13D
    JSR SpinBallClampSpeedDown  ; A140
    JSR SpinBallSteer           ; A143
    RTS                         ; A146
B01B_A147:
; data region $036147-$036147 (table): bank 01B $A147: low byte of the handler word $A161 at +0 of the action record $A147 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 4: word at $A023 of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A148, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A146
    .addr B01B_A161             ; A147
    .byte $08,$06,$00,$00,$00,$00
B01B_A14F:
    .byte $02,$02,$02,$02,$02,$02
B01B_A155:
; data region $036155-$036160 (table): bank 01B $A155-$A160: Spin Ball animation frame lists $A155 and $A15B (6 frames each, the count 6 is byte +3 of the action record $A147): the action handler $A161 stores them in ObjAnimListLo/Hi for ball mode $060D = 1 (LDA #$55/#$A0 at $A17C/$A181) and $060D >= 2 ($A189/$A18E), next to the mode-0 list $A14F; EVTActFun reads them at $E7EE/$E817 indexed by ObjAnimFrame; mode $060D is set nonzero by the item code at $AA13/$ADA3 (no recording reaches it)
    .byte $16,$16,$17,$17,$18,$18
B01B_A15B:
    .byte $16,$FF,$17,$FF,$18,$FF
B01B_A161:
    LDA #$01                    ; A161
    STA ObjHitClass,X           ; A163
    LDA $060D                   ; A166
    BNE B01B_A178               ; A169
    LDA #<B01B_A14F             ; A16B
    STA ObjAnimListLo,X         ; A16D
    LDA #>B01B_A14F             ; A170
    STA ObjAnimListHi,X         ; A172
    JMP B01B_A193               ; A175
B01B_A178:
    CMP #$01                    ; A178
    BNE B01B_A189               ; A17A
    LDA #<B01B_A155             ; A17C
    STA ObjAnimListLo,X         ; A17E
    LDA #>B01B_A155             ; A181
    STA ObjAnimListHi,X         ; A183
    JMP B01B_A193               ; A186
B01B_A189:
    LDA #<B01B_A15B             ; A189
    STA ObjAnimListLo,X         ; A18B
    LDA #>B01B_A15B             ; A18E
    STA ObjAnimListHi,X         ; A190
B01B_A193:
    JSR SpinBallCheckScrollX    ; A193
    JSR SpinBallAccelLeft       ; A196
    JSR SpinBallClampSpeedLeft  ; A199
    JSR SpinBallSteer           ; A19C
    RTS                         ; A19F
B01B_A1A0:
; data region $0361A0-$0361A0 (table): bank 01B $A1A0: low byte of the handler word $A1BA at +0 of the action record $A1A0 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 5: word at $A025 of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A1A1, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A19F
    .addr B01B_A1BA             ; A1A0
    .byte $08,$06,$00,$00,$00,$00
B01B_A1A8:
    .byte $03,$03,$03,$03,$03,$03
B01B_A1AE:
; data region $0361AE-$0361B9 (table): bank 01B $A1AE-$A1B9: Spin Ball animation frame lists $A1AE and $A1B4 (6 frames each, the count 6 is byte +3 of the action record $A1A0): the action handler $A1BA stores them in ObjAnimListLo/Hi for ball mode $060D = 1 (LDA #$AE/#$A0 at $A1D5/$A1DA) and $060D >= 2 ($A1E2/$A1E7), next to the mode-0 list $A1A8; EVTActFun reads them at $E7EE/$E817 indexed by ObjAnimFrame; mode $060D is set nonzero by the item code at $AA13/$ADA3 (no recording reaches it)
    .byte $16,$16,$17,$17,$18,$18
B01B_A1B4:
    .byte $16,$FF,$17,$FF,$18,$FF
B01B_A1BA:
    LDA #$01                    ; A1BA
    STA ObjHitClass,X           ; A1BC
    LDA $060D                   ; A1BF
    BNE B01B_A1D1               ; A1C2
    LDA #<B01B_A1A8             ; A1C4
    STA ObjAnimListLo,X         ; A1C6
    LDA #>B01B_A1A8             ; A1C9
    STA ObjAnimListHi,X         ; A1CB
    JMP B01B_A1EC               ; A1CE
B01B_A1D1:
    CMP #$01                    ; A1D1
    BNE B01B_A1E2               ; A1D3
    LDA #<B01B_A1AE             ; A1D5
    STA ObjAnimListLo,X         ; A1D7
    LDA #>B01B_A1AE             ; A1DA
    STA ObjAnimListHi,X         ; A1DC
    JMP B01B_A1EC               ; A1DF
B01B_A1E2:
    LDA #<B01B_A1B4             ; A1E2
    STA ObjAnimListLo,X         ; A1E4
    LDA #>B01B_A1B4             ; A1E7
    STA ObjAnimListHi,X         ; A1E9
B01B_A1EC:
    JSR SpinBallCheckScrollX    ; A1EC
    JSR SpinBallAccelRight      ; A1EF
    JSR SpinBallClampSpeedRight ; A1F2
    JSR SpinBallSteer           ; A1F5
    RTS                         ; A1F8
B01B_A1F9:
; data region $0361F9-$0361F9 (table): bank 01B $A1F9: low byte of the handler word $A205 at +0 of the action record $A1F9 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 6: word at $A027 of the action table, through type table word $A001, anim-set list word $A017 and action-table list word $A019); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $0361FA covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A1F8
    .addr B01B_A205             ; A1F9
    .byte $10,$04,$00,$00,$00,$00,$22,$23,$24,$25
B01B_A205:
; data region $036205-$036215 (code): bank 01B $A205-$A215: handler $A205 of action record $A1F9 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 6); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckAnimLastTick       ; A205
    BNE B01B_A215               ; A208
    LDA #$41                    ; A20A
    JSR SetStateMajor           ; A20C
    JSR SpinBallTakeTry         ; A20F
    JSR ClearObject             ; A212
B01B_A215:
    RTS                         ; A215
B01B_A216:
; data region $036216-$036216 (table): first byte of a data block right after an RTS: the word at file $036003 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B01B_A218             ; A216
B01B_A218:
    .addr B01B_A21A             ; A218
B01B_A21A:
    .addr B01B_A21E             ; A21A
    .addr B01B_A279             ; A21C
B01B_A21E:
    .addr B01B_A228             ; A21E
    .byte $10,$02,$00,$00,$00,$00,$04,$05
B01B_A228:
    LDA $060B                   ; A228
    BNE B01B_A243               ; A22B
    LDA $060A                   ; A22D
    CMP #$F0                    ; A230
    BCS B01B_A243               ; A232
    LDA #$01                    ; A234
    STA ObjAction,X             ; A236
    LDA ObjConvert,X            ; A239
    AND #$8F                    ; A23C
    ORA #$80                    ; A23E
    STA ObjConvert,X            ; A240
B01B_A243:
    LDA ObjHitBy,X              ; A243
    AND #$40                    ; A246
    BEQ B01B_A278               ; A248
    LDA ObjHitBy,X              ; A24A
    AND #$3F                    ; A24D
    TAY                         ; A24F
    LDA ObjHitClass,Y           ; A250
    AND #$0F                    ; A253
    CMP #$01                    ; A255
    BNE B01B_A278               ; A257
    LDA #$14                    ; A259
    STA SndRequest              ; A25B
    LDA #$00                    ; A25E
    STA $060B                   ; A260
    STA $060A                   ; A263
    STA $060C                   ; A266
    JSR SpinBallAdd50Points     ; A269
    JSR SpinBallAdd50Points     ; A26C
    JSR SpinBallAdd50Points     ; A26F
    JSR SpinBallAdd50Points     ; A272
    JSR ClearObject             ; A275
B01B_A278:
    RTS                         ; A278
B01B_A279:
; data region $036279-$036279 (table): bank 01B $A279: low byte of the handler word $A285 at +0 of the action record $A279 (type 1, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A21C of the action table, through type table word $A003, anim-set list word $A216 and action-table list word $A218); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A27A, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A278
    .addr B01B_A285             ; A279
    .byte $04,$04,$00,$00,$00,$00,$04,$05,$FF,$FF
B01B_A285:
    LDA $060B                   ; A285
    ORA $060A                   ; A288
    BNE B01B_A243               ; A28B
    JSR ClearObject             ; A28D
    LDA #$00                    ; A290
    STA $060C                   ; A292
    RTS                         ; A295
B01B_A296:
; data region $036296-$036296 (table): bank 01B $A296: low byte of word 0 ($A298) of the anim-set list $A296 of type 2 (type table word at $A005, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A297, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A295
    .addr B01B_A298             ; A296
B01B_A298:
    .addr B01B_A29A             ; A298
B01B_A29A:
    .addr B01B_A2A0             ; A29A
    .addr B01B_A31D             ; A29C
    .addr B01B_A347             ; A29E
B01B_A2A0:
    .addr B01B_A2AC             ; A2A0
    .byte $10,$04,$00,$00,$00,$00,$06,$07,$08,$07
B01B_A2AC:
    LDA $060B                   ; A2AC
    BNE B01B_A2C7               ; A2AF
    LDA $060A                   ; A2B1
    CMP #$F0                    ; A2B4
    BCS B01B_A2C7               ; A2B6
    LDA #$01                    ; A2B8
    STA ObjAction,X             ; A2BA
    LDA ObjConvert,X            ; A2BD
    AND #$8F                    ; A2C0
    ORA #$80                    ; A2C2
    STA ObjConvert,X            ; A2C4
B01B_A2C7:
    LDA ObjHitBy,X              ; A2C7
    AND #$40                    ; A2CA
    BEQ B01B_A31C               ; A2CC
    LDA ObjHitBy,X              ; A2CE
    AND #$3F                    ; A2D1
    TAY                         ; A2D3
    LDA ObjHitClass,Y           ; A2D4
    AND #$0F                    ; A2D7
    CMP #$01                    ; A2D9
    BNE B01B_A31C               ; A2DB
    LDA $060D                   ; A2DD
    BEQ B01B_A2FA               ; A2E0
    LDA #$11                    ; A2E2
    STA SndRequest              ; A2E4
    LDA #$02                    ; A2E7
    STA ObjAction,X             ; A2E9
    LDA ObjConvert,X            ; A2EC
    AND #$8F                    ; A2EF
    ORA #$80                    ; A2F1
    STA ObjConvert,X            ; A2F3
    JSR SpinBallAdd50Points     ; A2F6
    RTS                         ; A2F9
B01B_A2FA:
    LDA #$11                    ; A2FA
    STA SndRequest              ; A2FC
    LDA #$06                    ; A2FF
    STA ObjAction,Y             ; A301
    LDA ObjConvert,Y            ; A304
    AND #$8F                    ; A307
    ORA #$80                    ; A309
    STA ObjConvert,Y            ; A30B
    JSR ClearObject             ; A30E
    LDA #$00                    ; A311
    STA $060A                   ; A313
    STA $060B                   ; A316
; data region $036319-$036319 (code): bank 01B $A319-$A319: handler $A2AC of action record $A2A0 (type 2, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    STA $060C                   ; A319
B01B_A31C:
    RTS                         ; A31C
B01B_A31D:
; data region $03631D-$03631D (table): bank 01B $A31D: low byte of the handler word $A32A at +0 of the action record $A31D (type 2, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A29C of the action table, through type table word $A005, anim-set list word $A296 and action-table list word $A298); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A31E, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A31C
    .addr B01B_A32A             ; A31D
    .byte $04,$05,$00,$00,$00,$00,$06,$07,$08,$FF,$FF
B01B_A32A:
    LDA $060B                   ; A32A
    ORA $060A                   ; A32D
    BNE B01B_A2C7               ; A330
    LDA #$02                    ; A332
    STA ObjAction,X             ; A334
    LDA ObjConvert,X            ; A337
    AND #$8F                    ; A33A
    ORA #$80                    ; A33C
    STA ObjConvert,X            ; A33E
    LDA #$11                    ; A341
    STA SndRequest              ; A343
    RTS                         ; A346
B01B_A347:
; data region $036347-$036347 (table): bank 01B $A347: low byte of the handler word $A353 at +0 of the action record $A347 (type 2, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A29E of the action table, through type table word $A005, anim-set list word $A296 and action-table list word $A298); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A348, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A346
    .addr B01B_A353             ; A347
    .byte $10,$04,$00,$00,$00,$00,$22,$23,$24,$25
B01B_A353:
    JSR CheckAnimLastTick       ; A353
    BNE B01B_A366               ; A356
    LDA #$00                    ; A358
    STA $060A                   ; A35A
    STA $060B                   ; A35D
    STA $060C                   ; A360
    JSR ClearObject             ; A363
B01B_A366:
    RTS                         ; A366
B01B_A367:
; data region $036367-$036367 (table): bank 01B $A367: low byte of word 0 ($A369) of the anim-set list $A367 of type 3 (type table word at $A007, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A368, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A366
    .addr B01B_A369             ; A367
B01B_A369:
    .addr B01B_A36B             ; A369
B01B_A36B:
    .addr B01B_A36F             ; A36B
    .addr B01B_A3C6             ; A36D
B01B_A36F:
    .addr B01B_A37B             ; A36F
    .byte $10,$04,$00,$00,$00,$00,$12,$13,$14,$15
B01B_A37B:
    LDA $060B                   ; A37B
    BNE B01B_A396               ; A37E
    LDA $060A                   ; A380
    CMP #$F0                    ; A383
    BCS B01B_A396               ; A385
    LDA #$01                    ; A387
    STA ObjAction,X             ; A389
    LDA ObjConvert,X            ; A38C
    AND #$8F                    ; A38F
    ORA #$80                    ; A391
    STA ObjConvert,X            ; A393
B01B_A396:
    LDA ObjHitBy,X              ; A396
    AND #$40                    ; A399
    BEQ B01B_A3C5               ; A39B
    LDA ObjHitBy,X              ; A39D
    AND #$3F                    ; A3A0
    TAY                         ; A3A2
    LDA ObjHitClass,Y           ; A3A3
    AND #$0F                    ; A3A6
    CMP #$01                    ; A3A8
    BNE B01B_A3C5               ; A3AA
    LDA #$14                    ; A3AC
    STA SndRequest              ; A3AE
    LDA #$00                    ; A3B1
    STA $060B                   ; A3B3
    STA $060A                   ; A3B6
    STA $060C                   ; A3B9
    JSR SpinBallAdd50Points     ; A3BC
    JSR SpinBallAddTenSeconds   ; A3BF
    JSR ClearObject             ; A3C2
B01B_A3C5:
    RTS                         ; A3C5
B01B_A3C6:
; data region $0363C6-$0363C7 (table): bank 01B $A3C6-$A3C7: handler word ($A3D4) of the action record $A3C6 (Spin Ball type 3, action 1: the action table word at $A36D gives $A3C6; then 4 ticks, 6 frames), read by EVTCVTFun LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1) into ObjHandlerLo/Hi; a traced run of Spin Ball reads both bytes there; the CDL flags on them could also be discarded reads (after the RTS at $A3C5; the taken branch at $A330)
    .addr B01B_A3D4             ; A3C6
    .byte $04,$06,$00,$00,$00,$00,$12,$13,$14,$15,$FF,$FF
B01B_A3D4:
    LDA $060B                   ; A3D4
    ORA $060A                   ; A3D7
    BNE B01B_A396               ; A3DA
    JSR ClearObject             ; A3DC
    LDA #$00                    ; A3DF
    STA $060C                   ; A3E1
    RTS                         ; A3E4
B01B_A3E5:
; data region $0363E5-$0363E5 (table): bank 01B $A3E5: low byte of word 0 ($A3E7) of the anim-set list $A3E5 of type 4 (type table word at $A009, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A3E6, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A3E4
    .addr B01B_A3E7             ; A3E5
B01B_A3E7:
    .addr B01B_A3E9             ; A3E7
B01B_A3E9:
    .addr B01B_A3EB             ; A3E9
B01B_A3EB:
    .addr B01B_A3F7             ; A3EB
    .byte $10,$04,$00,$00,$00,$00,$09,$0A,$0B,$0A
B01B_A3F7:
    LDA ObjHitBy,X              ; A3F7
    AND #$40                    ; A3FA
    BEQ B01B_A41A               ; A3FC
; data region $0363FE-$036404 (code): bank 01B $A3FE-$A404: LDA $04F0,X / AND #$3F / TAY and the first two bytes of LDA $04E8,Y in handler $A3F7 of action record $A3EB (the rest is the line for $036405): the fall-through of the executed BEQ $A41A at $A3FC (ObjHitBy bit 6 clear), which every recording took, so the bytes never ran. Their read flags are dummy reads: on $A3FE the opcode read after the taken branch, and on $A400-$A404 the wrong-page reads of LDA ($04),Y when EVTCVTFun reads bytes 3-7 ($A500-$A504) of the action record at $A4FD (handler word $A50B), which crosses the page; $A3FF has no flag
    LDA ObjHitBy,X              ; A3FE
    AND #$3F                    ; A401
    TAY                         ; A403
    LDA ObjHitClass,Y           ; A404
    AND #$0F                    ; A407
    CMP #$01                    ; A409
    BNE B01B_A41A               ; A40B
    LDA #$14                    ; A40D
    STA SndRequest              ; A40F
    LDA #$01                    ; A412
    STA $0611                   ; A414
    JSR ClearObject             ; A417
B01B_A41A:
    RTS                         ; A41A
B01B_A41B:
; data region $03641B-$03641B (table): bank 01B $A41B: low byte of word 0 ($A41D) of the anim-set list $A41B of type 5 (type table word at $A00B, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A41C, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A41A
    .addr B01B_A41D             ; A41B
B01B_A41D:
    .addr B01B_A41F             ; A41D
B01B_A41F:
    .addr B01B_A423             ; A41F
    .addr B01B_A488             ; A421
B01B_A423:
    .addr B01B_A431             ; A423
    .byte $10,$06,$00,$00,$00,$00,$0C,$0D,$0E,$0F,$10,$11
B01B_A431:
    LDA $060B                   ; A431
    BNE B01B_A44C               ; A434
    LDA $060A                   ; A436
    CMP #$F0                    ; A439
    BCS B01B_A44C               ; A43B
    LDA #$01                    ; A43D
    STA ObjAction,X             ; A43F
    LDA ObjConvert,X            ; A442
    AND #$8F                    ; A445
    ORA #$80                    ; A447
    STA ObjConvert,X            ; A449
B01B_A44C:
    LDA ObjHitBy,X              ; A44C
    AND #$40                    ; A44F
    BEQ B01B_A487               ; A451
    LDA ObjHitBy,X              ; A453
    AND #$3F                    ; A456
    TAY                         ; A458
    LDA ObjHitClass,Y           ; A459
    AND #$0F                    ; A45C
    CMP #$01                    ; A45E
    BNE B01B_A487               ; A460
    LDA #$14                    ; A462
    STA SndRequest              ; A464
    LDA #$00                    ; A467
    STA $060B                   ; A469
    STA $060A                   ; A46C
    STA $060C                   ; A46F
    LDA #$01                    ; A472
    STA $060D                   ; A474
    LDA #$00                    ; A477
    STA $060E                   ; A479
    LDA #$04                    ; A47C
    STA $060F                   ; A47E
    JSR SpinBallAdd50Points     ; A481
    JSR ClearObject             ; A484
B01B_A487:
    RTS                         ; A487
B01B_A488:
; data region $036488-$036488 (table): bank 01B $A488: low byte of the handler word $A498 at +0 of the action record $A488 (type 5, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A421 of the action table, through type table word $A00B, anim-set list word $A41B and action-table list word $A41D); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A489, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A487
    .addr B01B_A498             ; A488
    .byte $04,$08,$00,$00,$00,$00,$0C,$0D,$0E,$0F,$10,$11,$FF,$FF
B01B_A498:
    LDA $060B                   ; A498
    ORA $060A                   ; A49B
    BNE B01B_A44C               ; A49E
    JSR ClearObject             ; A4A0
    LDA #$00                    ; A4A3
    STA $060C                   ; A4A5
    RTS                         ; A4A8
B01B_A4A9:
; data region $0364A9-$0364A9 (table): bank 01B $A4A9: low byte of word 0 ($A4AB) of the anim-set list $A4A9 of type 6 (type table word at $A00D, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A4AA, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A4A8
    .addr B01B_A4AB             ; A4A9
B01B_A4AB:
    .addr B01B_A4AD             ; A4AB
B01B_A4AD:
    .addr B01B_A4AF             ; A4AD
B01B_A4AF:
    .addr B01B_A4B8             ; A4AF
    .byte $10,$01,$00,$00,$00,$00,$1A
B01B_A4B8:
    LDA ObjMoveMask,X           ; A4B8
    ORA #$80                    ; A4BB
    STA ObjMoveMask,X           ; A4BD
    LDA #$10                    ; A4C0
    STA ObjDispY,X              ; A4C2
    LDA #$80                    ; A4C5
    STA ObjDispX,X              ; A4C7
    RTS                         ; A4CA
B01B_A4CB:
; data region $0364CB-$0364CB (table): bank 01B $A4CB: low byte of word 0 ($A4CD) of the anim-set list $A4CB of type 7 (type table word at $A00F, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A4CC, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A4CA
    .addr B01B_A4CD             ; A4CB
B01B_A4CD:
    .addr B01B_A4CF             ; A4CD
B01B_A4CF:
    .addr B01B_A4D1             ; A4CF
B01B_A4D1:
    .addr B01B_A4DA             ; A4D1
    .byte $10,$01,$00,$00,$00,$00,$1B
B01B_A4DA:
    LDA ObjMoveMask,X           ; A4DA
    ORA #$80                    ; A4DD
    STA ObjMoveMask,X           ; A4DF
    LDA #$20                    ; A4E2
    STA ObjDispY,X              ; A4E4
    LDA #$80                    ; A4E7
    STA ObjDispX,X              ; A4E9
    RTS                         ; A4EC
B01B_A4ED:
; data region $0364ED-$0364ED (table): bank 01B $A4ED: low byte of word 0 ($A4EF) of the anim-set list $A4ED of type 8 (type table word at $A011, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A4EE, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A4EC
    .addr B01B_A4EF             ; A4ED
B01B_A4EF:
    .addr B01B_A4F1             ; A4EF
B01B_A4F1:
    .addr B01B_A4FD             ; A4F1
    .addr B01B_A51E             ; A4F3
    .addr B01B_A531             ; A4F5
    .addr B01B_A528             ; A4F7
; data region $0364F9-$0364FA (table): bank 01B $A4F9-$A4FA: entry 4 ($A4F9) of the action table $A4F1 (type 8, ObjAnimSet high nibble 0, low nibble 0, bank 01B): pointer $A53A to action record 4, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B01B_A53A             ; A4F9
; data region $0364FB-$0364FC (table): bank 01B $A4FB-$A4FC: entry 5 ($A4FB) of the action table $A4F1 (type 8, ObjAnimSet high nibble 0, low nibble 0, bank 01B): pointer $A543 to action record 5, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B01B_A543             ; A4FB
B01B_A4FD:
    .addr B01B_A50B             ; A4FD
    .byte $20,$06,$00,$00,$00,$00,$1C,$FF,$1C,$FF,$1C,$FF
B01B_A50B:
    LDA ObjMoveMask,X           ; A50B
    ORA #$80                    ; A50E
    STA ObjMoveMask,X           ; A510
    LDA #$78                    ; A513
    STA ObjDispY,X              ; A515
    LDA #$80                    ; A518
    STA ObjDispX,X              ; A51A
    RTS                         ; A51D
B01B_A51E:
; data region $03651E-$03651E (table): bank 01B $A51E: low byte of the handler word $A50B at +0 of the action record $A51E (type 8, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A4F3 of the action table, through type table word $A011, anim-set list word $A4ED and action-table list word $A4EF); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $03651F covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A51D
    .addr B01B_A50B             ; A51E
    .byte $10,$02,$00,$00,$00,$00,$1D,$FF
B01B_A528:
    .addr B01B_A50B             ; A528
    .byte $10,$01,$00,$00,$00,$00,$1E
B01B_A531:
    .addr B01B_A50B             ; A531
    .byte $10,$01,$00,$00,$00,$00,$1F
B01B_A53A:
; data region $03653A-$036542 (table): bank 01B $A53A-$A542: bytes of the action record $A53A-$A542 (type 8, ObjAnimSet high nibble 0, low nibble 0, action 4, bank 01B): +0/+1 handler $A50B (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $20 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B01B_A50B             ; A53A
    .byte $10,$01,$00,$00,$00,$00,$20
B01B_A543:
; data region $036543-$03654B (table): bank 01B $A543-$A54B: bytes of the action record $A543-$A54B (type 8, ObjAnimSet high nibble 0, low nibble 0, action 5, bank 01B): +0/+1 handler $A50B (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $21 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B01B_A50B             ; A543
    .byte $10,$01,$00,$00,$00,$00,$21
B01B_A54C:
    .addr B01B_A54E             ; A54C
B01B_A54E:
    .addr B01B_A550             ; A54E
B01B_A550:
    .addr B01B_A552             ; A550
B01B_A552:
    .addr B01B_A55C             ; A552
    .byte $10,$01,$00,$00,$00,$00,$19
B01B_A55B:
    RTS                         ; A55B
B01B_A55C:
    LDA ObjHitBy,X              ; A55C
    AND #$40                    ; A55F
    BEQ B01B_A55B               ; A561
    LDA ObjHitBy,X              ; A563
    AND #$3F                    ; A566
    TAY                         ; A568
    LDA ObjHitClass,Y           ; A569
    AND #$0F                    ; A56C
    CMP #$01                    ; A56E
    BNE B01B_A55B               ; A570
    LDA $0611                   ; A572
    BNE B01B_A5D4               ; A575
    LDA #$1B                    ; A577
    STA SndRequest              ; A579
    LDA #$00                    ; A57C
    STA ObjAccelXFrac,Y         ; A57E
    STA ObjAccelXLo,Y           ; A581
    STA ObjAccelXHi,Y           ; A584
    STA ObjAccelYFrac,Y         ; A587
    STA ObjAccelYLo,Y           ; A58A
    STA ObjAccelYHi,Y           ; A58D
    STA ObjSpeedXFrac,Y         ; A590
    STA ObjSpeedXLo,Y           ; A593
    STA ObjSpeedXHi,Y           ; A596
    STA ObjSpeedYFrac,Y         ; A599
    STA ObjSpeedYLo,Y           ; A59C
    STA ObjSpeedYHi,Y           ; A59F
    TXA                         ; A5A2
    PHA                         ; A5A3
    LDA $0601                   ; A5A4
    ASL A                       ; A5A7
    ASL A                       ; A5A8
    TAX                         ; A5A9
    LDA B01B_A8F3,X             ; A5AA
    STA ObjXLo,Y                ; A5AD
    LDA B01B_A8F4,X             ; A5B0
    STA ObjXHi,Y                ; A5B3
    LDA B01B_A8F5,X             ; A5B6
    STA ObjYLo,Y                ; A5B9
    LDA B01B_A8F6,X             ; A5BC
    STA ObjYHi,Y                ; A5BF
    LDA #$01                    ; A5C2
    STA ObjAction,Y             ; A5C4
    LDA ObjConvert,Y            ; A5C7
    AND #$8F                    ; A5CA
    ORA #$80                    ; A5CC
    STA ObjConvert,Y            ; A5CE
    PLA                         ; A5D1
    TAX                         ; A5D2
    RTS                         ; A5D3
B01B_A5D4:
    LDA #$14                    ; A5D4
    STA SndRequest              ; A5D6
    JSR SpinBallAdd50Points     ; A5D9
    JSR SpinBallAdd50Points     ; A5DC
    JSR SpinBallAdd50Points     ; A5DF
    JSR SpinBallAdd50Points     ; A5E2
    JSR ClearObject             ; A5E5
    RTS                         ; A5E8
B01B_A5E9:
; data region $0365E9-$0365E9 (table): first byte of a data block right after an RTS: the word at file $036015 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B01B_A5EB             ; A5E9
B01B_A5EB:
    .addr B01B_A5ED             ; A5EB
B01B_A5ED:
    .addr B01B_A5EF             ; A5ED
B01B_A5EF:
    .addr B01B_A5F8             ; A5EF
    .byte $80,$01,$00,$00,$00,$00,$26
B01B_A5F8:
    LDA PauseState              ; A5F8
    BNE B01B_A600               ; A5FA
    JSR ClearObject             ; A5FC
    RTS                         ; A5FF
B01B_A600:
    LDA #$80                    ; A600
    STA ObjMoveMask,X           ; A602
    LDA #$60                    ; A605
    STA ObjDispY,X              ; A607
    LDA #$80                    ; A60A
    STA ObjDispX,X              ; A60C
    LDA ObjFrame,X              ; A60F
    CMP #$FF                    ; A612
    BEQ B01B_A61A               ; A614
    LDA #$80                    ; A616
    STA PauseState              ; A618
B01B_A61A:
    RTS                         ; A61A
SpinBallAccelUp:
; accel Y $05A0.. = -4
    LDA #$FC                    ; A61B
    STA ObjAccelYFrac,X         ; A61D
    LDA #$FF                    ; A620
    STA ObjAccelYLo,X           ; A622
    STA ObjAccelYHi,X           ; A625
    RTS                         ; A628
SpinBallAccelDown:
; accel Y = +4
    LDA #$04                    ; A629
    STA ObjAccelYFrac,X         ; A62B
    LDA #$00                    ; A62E
    STA ObjAccelYLo,X           ; A630
    STA ObjAccelYHi,X           ; A633
    RTS                         ; A636
SpinBallAccelLeft:
; accel X $05B8.. = -4
    LDA #$FC                    ; A637
    STA ObjAccelXFrac,X         ; A639
    LDA #$FF                    ; A63C
    STA ObjAccelXLo,X           ; A63E
    STA ObjAccelXHi,X           ; A641
    RTS                         ; A644
SpinBallAccelRight:
; accel X = +4
    LDA #$04                    ; A645
    STA ObjAccelXFrac,X         ; A647
    LDA #$00                    ; A64A
    STA ObjAccelXLo,X           ; A64C
    STA ObjAccelXHi,X           ; A64F
    RTS                         ; A652
SpinBallClampSpeedRight:
; X speed high byte >= 2: X speed = $0200, ClearObjectAccelX
    LDA ObjSpeedXLo,X           ; A653
    CMP #$02                    ; A656
    BCC B01B_A66A               ; A658
    LDA #$02                    ; A65A
    STA ObjSpeedXLo,X           ; A65C
    LDA #$00                    ; A65F
    STA ObjSpeedXFrac,X         ; A661
    STA ObjSpeedXHi,X           ; A664
    JSR ClearObjectAccelX       ; A667
B01B_A66A:
    RTS                         ; A66A
SpinBallClampSpeedLeft:
; X speed below -2: X speed = -$0200, ClearObjectAccelX
    LDA ObjSpeedXLo,X           ; A66B
    BPL B01B_A686               ; A66E
    CMP #$FE                    ; A670
    BCS B01B_A686               ; A672
    LDA #$FE                    ; A674
    STA ObjSpeedXLo,X           ; A676
    LDA #$00                    ; A679
    STA ObjSpeedXFrac,X         ; A67B
    LDA #$FF                    ; A67E
    STA ObjSpeedXHi,X           ; A680
    JSR ClearObjectAccelX       ; A683
B01B_A686:
    RTS                         ; A686
SpinBallClampSpeedDown:
; same for Y speed (+2)
    LDA ObjSpeedYLo,X           ; A687
    BMI B01B_A690               ; A68A
    CMP #$02                    ; A68C
    BCC B01B_A6A0               ; A68E
B01B_A690:
    LDA #$02                    ; A690
    STA ObjSpeedYLo,X           ; A692
    LDA #$00                    ; A695
    STA ObjSpeedYFrac,X         ; A697
    STA ObjSpeedYHi,X           ; A69A
    JSR ClearObjectAccelY       ; A69D
B01B_A6A0:
    RTS                         ; A6A0
SpinBallClampSpeedUp:
; same for Y speed (-2)
    LDA ObjSpeedYLo,X           ; A6A1
    BPL B01B_A6BC               ; A6A4
    CMP #$FE                    ; A6A6
    BCS B01B_A6BC               ; A6A8
    LDA #$FE                    ; A6AA
    STA ObjSpeedYLo,X           ; A6AC
    LDA #$00                    ; A6AF
    STA ObjSpeedYFrac,X         ; A6B1
    LDA #$FF                    ; A6B4
    STA ObjSpeedYHi,X           ; A6B6
    JSR ClearObjectAccelY       ; A6B9
B01B_A6BC:
    RTS                         ; A6BC
SpinBallSteer:
; keeps the pressed direction in $0608; near a tile centre reads the track flags ($A903 by metatile): goal tile ($2x) ends the run (sound $1D, $0612=1, SetStateMajor $44), else turns via $A7C3 or stops when the track ends
    LDA PadHeld1                ; A6BD
    AND #$0F                    ; A6BF
    BEQ B01B_A6D9               ; A6C1
    CMP #$08                    ; A6C3
    BEQ B01B_A6D6               ; A6C5
    CMP #$04                    ; A6C7
    BEQ B01B_A6D6               ; A6C9
    CMP #$02                    ; A6CB
    BEQ B01B_A6D6               ; A6CD
    CMP #$01                    ; A6CF
    BEQ B01B_A6D6               ; A6D1
    JMP B01B_A6D9               ; A6D3
B01B_A6D6:
    STA $0608                   ; A6D6
B01B_A6D9:
    LDA ObjYLo,X                ; A6D9
    AND #$0F                    ; A6DC
    CMP #$06                    ; A6DE
    BCC B01B_A751               ; A6E0
    CMP #$0A                    ; A6E2
    BCS B01B_A751               ; A6E4
    LDA ObjXLo,X                ; A6E6
    AND #$0F                    ; A6E9
    CMP #$06                    ; A6EB
    BCC B01B_A751               ; A6ED
    CMP #$0A                    ; A6EF
    BCS B01B_A751               ; A6F1
    JSR GetObjectPosition       ; A6F3
    JSR GetMetatileAtPoint      ; A6F6
    DEC $0E                     ; A6F9
    LDY $0E                     ; A6FB
    CPY #$0F                    ; A6FD
    BCS B01B_A736               ; A6FF
    LDA B01B_A903,Y             ; A701
    AND #$F0                    ; A704
    CMP #$20                    ; A706
    BEQ B01B_A752               ; A708
    LDA $0609                   ; A70A
    BEQ B01B_A719               ; A70D
    LDA B01B_A903,Y             ; A70F
    AND #$0F                    ; A712
    AND $0609                   ; A714
    BEQ B01B_A736               ; A717
B01B_A719:
    LDA $0608                   ; A719
    CMP $0609                   ; A71C
    BEQ B01B_A751               ; A71F
    LDA B01B_A903,Y             ; A721
    AND #$0F                    ; A724
    AND $0608                   ; A726
    BEQ B01B_A72F               ; A729
    JSR SpinBallTurn            ; A72B
    RTS                         ; A72E
B01B_A72F:
    LDA $0609                   ; A72F
    STA $0608                   ; A732
    RTS                         ; A735
B01B_A736:
    LDA #$01                    ; A736
    STA ObjAction,X             ; A738
    LDA ObjConvert,X            ; A73B
    AND #$8F                    ; A73E
    ORA #$80                    ; A740
    STA ObjConvert,X            ; A742
    JSR ClearObjectAccelX       ; A745
    JSR StopObjectX             ; A748
    JSR ClearObjectAccelY       ; A74B
    JSR StopObjectY             ; A74E
B01B_A751:
    RTS                         ; A751
B01B_A752:
    LDA #$1D                    ; A752
    STA SndRequest              ; A754
    LDA #$01                    ; A757
    STA $0612                   ; A759
    LDA #$44                    ; A75C
    JSR SetStateMajor           ; A75E
    LDA #$C0                    ; A761
    STA $0602                   ; A763
    JSR ClearObject             ; A766
    LDA #$08                    ; A769
    STA ObjRecord               ; A76B
    LDA #$01                    ; A76D
    STA ObjRecord+1             ; A76F
    LDA #$00                    ; A771
    STA ObjRecord+2             ; A773
    LDA #$00                    ; A775
    STA ObjRecord+3             ; A777
    LDA #$00                    ; A779
    STA ObjRecord+8             ; A77B
    LDA #$00                    ; A77D
    STA ObjRecord+9             ; A77F
    LDA #$FF                    ; A781
    STA ObjRecord+10            ; A783
    LDA #$00                    ; A785
    STA ObjRecord+11            ; A787
    LDA #$0B                    ; A789
    STA ObjRecord+12            ; A78B
    LDA #$0A                    ; A78D
    STA ObjRecord+13            ; A78F
    LDA #$04                    ; A791
    STA ObjRecord+14            ; A793
    LDA #$00                    ; A795
    STA ObjRecord+15            ; A797
    LDA #$A0                    ; A799
    STA $04                     ; A79B
    LDA #$00                    ; A79D
    STA $05                     ; A79F
    JSR SpawnObjectSlots1to5    ; A7A1
    JSR SpinBallAdd50Points     ; A7A4
    JSR SpinBallAdd50Points     ; A7A7
    JSR SpinBallAdd50Points     ; A7AA
    JSR SpinBallAdd50Points     ; A7AD
    JSR SpinBallAdd50Points     ; A7B0
    JSR SpinBallAdd50Points     ; A7B3
    JSR SpinBallAdd50Points     ; A7B6
    JSR SpinBallAdd50Points     ; A7B9
    JSR SpinBallAdd50Points     ; A7BC
    JSR SpinBallAdd50Points     ; A7BF
    RTS                         ; A7C2
SpinBallTurn:
; by direction $0608 centres the ball on the tile and sets action 2-5
    LDA PadHeld1                ; A7C3
    AND #$0F                    ; A7C5
    CMP #$08                    ; A7C7
    BNE B01B_A7E0               ; A7C9
    STA $0608                   ; A7CB
    STA $0609                   ; A7CE
    LDA ObjXLo,X                ; A7D1
    AND #$F0                    ; A7D4
    ORA #$08                    ; A7D6
    STA ObjXLo,X                ; A7D8
    LDA #$02                    ; A7DB
    JMP B01B_A828               ; A7DD
B01B_A7E0:
    CMP #$04                    ; A7E0
    BNE B01B_A7F9               ; A7E2
    STA $0608                   ; A7E4
    STA $0609                   ; A7E7
    LDA ObjXLo,X                ; A7EA
    AND #$F0                    ; A7ED
    ORA #$08                    ; A7EF
    STA ObjXLo,X                ; A7F1
    LDA #$03                    ; A7F4
    JMP B01B_A828               ; A7F6
B01B_A7F9:
    CMP #$02                    ; A7F9
    BNE B01B_A812               ; A7FB
    STA $0608                   ; A7FD
    STA $0609                   ; A800
    LDA ObjYLo,X                ; A803
    AND #$F0                    ; A806
    ORA #$08                    ; A808
    STA ObjYLo,X                ; A80A
    LDA #$04                    ; A80D
    JMP B01B_A828               ; A80F
B01B_A812:
    CMP #$01                    ; A812
    BNE B01B_A835               ; A814
    STA $0608                   ; A816
    STA $0609                   ; A819
    LDA ObjYLo,X                ; A81C
    AND #$F0                    ; A81F
    ORA #$08                    ; A821
    STA ObjYLo,X                ; A823
    LDA #$05                    ; A826
B01B_A828:
    STA ObjAction,X             ; A828
    LDA ObjConvert,X            ; A82B
    AND #$8F                    ; A82E
    ORA #$80                    ; A830
    STA ObjConvert,X            ; A832
B01B_A835:
    RTS                         ; A835
SpinBallAdd50Points:
; adds 5 to the tens digit $0635 of player $0603 with decimal carry up to $0638; caps at 99999 (called 10 times in a row for 500)
    LDY $0603                   ; A836
    LDA $0635,Y                 ; A839
    CLC                         ; A83C
    ADC #$05                    ; A83D
    STA $0635,Y                 ; A83F
    CMP #$0A                    ; A842
    BCS B01B_A847               ; A844
    RTS                         ; A846
B01B_A847:
    LDA #$00                    ; A847
    STA $0635,Y                 ; A849
    LDA $0636,Y                 ; A84C
    CLC                         ; A84F
    ADC #$01                    ; A850
    STA $0636,Y                 ; A852
    CMP #$0A                    ; A855
    BCS B01B_A85A               ; A857
    RTS                         ; A859
B01B_A85A:
    LDA #$00                    ; A85A
    STA $0636,Y                 ; A85C
    LDA $0637,Y                 ; A85F
    CLC                         ; A862
    ADC #$01                    ; A863
    STA $0637,Y                 ; A865
    CMP #$0A                    ; A868
    BCS B01B_A86D               ; A86A
    RTS                         ; A86C
B01B_A86D:
    LDA #$00                    ; A86D
    STA $0637,Y                 ; A86F
    LDA $0638,Y                 ; A872
    CLC                         ; A875
    ADC #$01                    ; A876
    STA $0638,Y                 ; A878
    CMP #$0A                    ; A87B
    BCS B01B_A880               ; A87D
    RTS                         ; A87F
B01B_A880:
    LDA #$09                    ; A880
    STA $0634,Y                 ; A882
    STA $0635,Y                 ; A885
    STA $0636,Y                 ; A888
    STA $0637,Y                 ; A88B
    STA $0638,Y                 ; A88E
    RTS                         ; A891
SpinBallTakeTry:
; two-digit tries of player $0603 ($0632 ones, $0633 tens) - 1; below 00: SetStateMajor $45, $0602 = $C0; called when the ball lost to a bomb (action 6) has finished its animation
    LDY $0603                   ; A892
    LDA $0632,Y                 ; A895
    SEC                         ; A898
    SBC #$01                    ; A899
    STA $0632,Y                 ; A89B
    BCS B01B_A8BA               ; A89E
    LDA #$09                    ; A8A0
    STA $0632,Y                 ; A8A2
    LDA $0633,Y                 ; A8A5
    SEC                         ; A8A8
    SBC #$01                    ; A8A9
    STA $0633,Y                 ; A8AB
    BCS B01B_A8BA               ; A8AE
    LDA #$45                    ; A8B0
    JSR SetStateMajor           ; A8B2
    LDA #$C0                    ; A8B5
    STA $0602                   ; A8B7
B01B_A8BA:
    RTS                         ; A8BA
SpinBallAddTenSeconds:
; time digit $0606 + 1; at 6 it wraps to 0 and minutes $0607 + 1
    LDA $0606                   ; A8BB
    CLC                         ; A8BE
    ADC #$01                    ; A8BF
    STA $0606                   ; A8C1
    CMP #$06                    ; A8C4
    BCC B01B_A8D0               ; A8C6
    LDA #$00                    ; A8C8
    STA $0606                   ; A8CA
    INC $0607                   ; A8CD
B01B_A8D0:
    RTS                         ; A8D0
SpinBallCheckScrollX:
; $0613 = 1 (no horizontal scroll in SpinBallState3) while X ($0438/$0440) is below $0080 or at $0180 or more, else 0
    LDA ObjXHi,X                ; A8D1
    BNE B01B_A8E0               ; A8D4
    LDA ObjXLo,X                ; A8D6
    CMP #$80                    ; A8D9
    BCC B01B_A8ED               ; A8DB
    JMP B01B_A8E7               ; A8DD
B01B_A8E0:
    LDA ObjXLo,X                ; A8E0
    CMP #$80                    ; A8E3
    BCS B01B_A8ED               ; A8E5
B01B_A8E7:
    LDA #$00                    ; A8E7
    STA $0613                   ; A8E9
    RTS                         ; A8EC
B01B_A8ED:
    LDA #$01                    ; A8ED
    STA $0613                   ; A8EF
    RTS                         ; A8F2
B01B_A8F3:
; data region $0368F3-$0368F3 (table): bank 01B $A8F3: X low byte of level 0 in the Spin Ball start position table $A8F3 (4 bytes per level), read by LDA $A8F3,X at $A5AA; the other bytes are the table line at $0368F4, read by the LDA $A8F4/$A8F5/$A8F6,X that follow with the same X = level $0601 * 4; no recording runs that code
    .byte $89
B01B_A8F4:
; data region $0368F4-$036902 (table): bank 01B $A8F4-$A902: Spin Ball start positions, 4 bytes per level (X lo, X hi, Y lo, Y hi), levels 0-3 ($0601 counts 0-3: STA at $A92B, INC under CMP #$03 at $AA55-$AA5C): read by LDA $A8F3/$A8F4/$A8F5/$A8F6,X at $A5AA-$A5BC with X = 4 * $0601 (byte $A8F3 is read elsewhere; these are level 0 bytes 1-3 and levels 1-3)
    .byte $01
B01B_A8F5:
    .byte $68
B01B_A8F6:
    .byte $00,$D7,$01,$98,$00,$C9,$01,$C8,$00,$C9,$01,$38,$00
B01B_A903:
    .byte $03,$0C,$07,$0B,$0D,$0E,$0F,$05,$06,$09,$0A,$02,$08,$01
; data region $036911-$036911 (table): bank 01B $A911-$A911: track flags entry 14 ($2F: goal $2x, exits $0F) of the table $A903 indexed by metatile - 1 at $A701/$A70F/$A721 (CPY #$0F at $A6FD allows 0-14): metatile 15 is the goal tile (one in the second screen of each Spin Ball map: $B4A3 row 10, $B6A3 row 12, $B8A3 row 6, $BAA3 row 10); the goal branch $A752 is not executed in any recording
    .byte $2F
SpinBallMain:
    LDA MajorState              ; A912
    AND #$0F                    ; A914
    JSR JumpTableA              ; A916
    .word SpinBallState0        ; A919
    .word SpinBallState1        ; A91B
    .word SpinBallState2        ; A91D
    .word SpinBallState3        ; A91F
    .word SpinBallState4        ; A921
    .word SpinBallState5        ; A923
SpinBallState0:
    LDA #$01                    ; A925
    STA MirroringValue          ; A927
    LDA #$00                    ; A929
    STA $0601                   ; A92B
    LDA #<B01B_B323             ; A92E
    STA $04                     ; A930
    LDA #>B01B_B323             ; A932
    STA $05                     ; A934
    LDA #$31                    ; A936
    STA $02                     ; A938
    LDA #$06                    ; A93A
    STA $03                     ; A93C
    LDA #$10                    ; A93E
    STA $06                     ; A940
    LDA #$00                    ; A942
    STA $07                     ; A944
    JSR CopyMemory              ; A946
    LDA #$41                    ; A949
    JSR SetStateMajor           ; A94B
    RTS                         ; A94E
SpinBallState1:
    JSR ClearAllObjects         ; A94F
    LDA #$88                    ; A952
    STA PpuCtrlCopy             ; A954
    LDY $0601                   ; A956
    LDA #$00                    ; A959
    STA MapRecordByte1          ; A95B
    LDA #$00                    ; A95D
    STA CameraY                 ; A95F
    LDA #$00                    ; A961
    STA CameraY+1               ; A963
    LDA B01B_B2A7,Y             ; A965
    ASL A                       ; A968
    ASL A                       ; A969
    ASL A                       ; A96A
    ASL A                       ; A96B
    STA CameraX                 ; A96C
    LDA #$00                    ; A96E
    STA CameraX+1               ; A970
    LDA #$00                    ; A972
    STA CamScreenRow            ; A974
    LDA #$00                    ; A976
    STA CamScreenCol            ; A978
    LDA #$00                    ; A97A
    STA CamMetaRow              ; A97C
    LDA B01B_B2A7,Y             ; A97E
    STA CamMetaCol              ; A981
    LDA $0601                   ; A983
    CLC                         ; A986
    ADC #$0E                    ; A987
    STA MapNumber               ; A989
    JSR LoadMap                 ; A98B
    JSR PlaySubGameMusic        ; A98E
    LDA #$08                    ; A991
    STA ObjRecord               ; A993
    LDA #$00                    ; A995
    STA ObjRecord+1             ; A997
    LDA #$00                    ; A999
    STA ObjRecord+2             ; A99B
    LDA #$00                    ; A99D
    STA ObjRecord+3             ; A99F
    LDA #$00                    ; A9A1
    STA ObjRecord+8             ; A9A3
    LDA #$00                    ; A9A5
    STA ObjRecord+9             ; A9A7
    LDA #$FF                    ; A9A9
    STA ObjRecord+10            ; A9AB
    LDA #$00                    ; A9AD
    STA ObjRecord+11            ; A9AF
    LDA #$0B                    ; A9B1
    STA ObjRecord+12            ; A9B3
    LDA #$0A                    ; A9B5
    STA ObjRecord+13            ; A9B7
    LDA #$04                    ; A9B9
    STA ObjRecord+14            ; A9BB
    LDA #$00                    ; A9BD
    STA ObjRecord+15            ; A9BF
    LDA #$A0                    ; A9C1
    STA $04                     ; A9C3
    LDA #$00                    ; A9C5
    STA $05                     ; A9C7
    JSR DoNothing               ; A9C9
    JSR SpawnObjectSlots1to5    ; A9CC
    LDA #$C0                    ; A9CF
    STA $0602                   ; A9D1
    LDA #$42                    ; A9D4
    JSR SetStateMajor           ; A9D6
    RTS                         ; A9D9
SpinBallState2:
    DEC $0602                   ; A9DA
    BNE B01B_AA1F               ; A9DD
    JSR ClearAllObjects         ; A9DF
    LDA #$43                    ; A9E2
    JSR SetStateMajor           ; A9E4
    JSR SpinBallSpawnScoreSprites; A9E7
    JSR SpinBallSpawnStatusDigits; A9EA
    JSR SpinBallSpawnBall       ; A9ED
    JSR SpinBallSpawnType9      ; A9F0
    JSR SpinBallSpawnType4      ; A9F3
    LDA #$3C                    ; A9F6
    STA $0604                   ; A9F8
    LDA #$00                    ; A9FB
    STA $0605                   ; A9FD
    STA $0606                   ; AA00
    LDA #$01                    ; AA03
    STA $0607                   ; AA05
    LDA #$00                    ; AA08
    STA $060A                   ; AA0A
    STA $060B                   ; AA0D
    STA $060C                   ; AA10
    STA $060D                   ; AA13
    STA $0611                   ; AA16
    STA $0612                   ; AA19
    JSR SpinBallUpdateItemTimer ; AA1C
B01B_AA1F:
    RTS                         ; AA1F
SpinBallState3:
    JSR SpinBallUpdateItemTimer ; AA20
    JSR SpinBallCountDownTime   ; AA23
    JSR SpinBallSetStatusDigits ; AA26
    JSR SpinBallUpdateBallModeTimer; AA29
    LDA #$00                    ; AA2C
    STA MapSpeedY               ; AA2E
    LDA #$00                    ; AA30
    STA MapSpeedX               ; AA32
    LDA #$80                    ; AA34
    STA MapScrollRequest        ; AA36
    LDA $0613                   ; AA38
    BNE B01B_AA44               ; AA3B
    LDX #$00                    ; AA3D
    LDA ObjStepXLo,X            ; AA3F
    STA MapSpeedX               ; AA42
B01B_AA44:
    JSR HandlePause             ; AA44
    RTS                         ; AA47
SpinBallState4:
    DEC $0602                   ; AA48
    BNE B01B_AA7A               ; AA4B
    JSR StopMusic               ; AA4D
    LDA $0612                   ; AA50
    BEQ B01B_AA71               ; AA53
    LDA $0601                   ; AA55
    CMP #$03                    ; AA58
    BCS B01B_AA68               ; AA5A
    INC $0601                   ; AA5C
    LDA #$41                    ; AA5F
    JSR SetStateMajor           ; AA61
    JSR ClearAllObjects         ; AA64
    RTS                         ; AA67
B01B_AA68:
    LDA #$30                    ; AA68
    JSR SetStateMajor           ; AA6A
    JSR ClearAllObjects         ; AA6D
    RTS                         ; AA70
B01B_AA71:
    LDA #$41                    ; AA71
    JSR SetStateMajor           ; AA73
    JSR SpinBallLoseTry         ; AA76
    RTS                         ; AA79
B01B_AA7A:
    RTS                         ; AA7A
SpinBallState5:
    LDA $0602                   ; AA7B
    CMP #$C0                    ; AA7E
    BNE B01B_AAC6               ; AA80
    JSR StopMusic               ; AA82
    JSR ClearAllObjects         ; AA85
    LDA #$08                    ; AA88
    STA ObjRecord               ; AA8A
    LDA #$02                    ; AA8C
    STA ObjRecord+1             ; AA8E
    LDA #$00                    ; AA90
    STA ObjRecord+2             ; AA92
    LDA #$00                    ; AA94
    STA ObjRecord+3             ; AA96
    LDA #$00                    ; AA98
    STA ObjRecord+8             ; AA9A
    LDA #$00                    ; AA9C
    STA ObjRecord+9             ; AA9E
    LDA #$FF                    ; AAA0
    STA ObjRecord+10            ; AAA2
    LDA #$00                    ; AAA4
    STA ObjRecord+11            ; AAA6
    LDA #$0B                    ; AAA8
    STA ObjRecord+12            ; AAAA
    LDA #$0A                    ; AAAC
    STA ObjRecord+13            ; AAAE
    LDA #$04                    ; AAB0
    STA ObjRecord+14            ; AAB2
    LDA #$00                    ; AAB4
    STA ObjRecord+15            ; AAB6
    LDA #$A0                    ; AAB8
    STA $04                     ; AABA
    LDA #$00                    ; AABC
    STA $05                     ; AABE
    JSR DoNothing               ; AAC0
    JSR SpawnObjectSlots1to5    ; AAC3
B01B_AAC6:
    DEC $0602                   ; AAC6
    BNE B01B_AAD3               ; AAC9
    JSR ClearAllObjects         ; AACB
    LDA #$30                    ; AACE
    JSR SetStateMajor           ; AAD0
B01B_AAD3:
    RTS                         ; AAD3
SpinBallSpawnBall:
; spawns object type 0 at the start position of level $0601 ($B2AB/$B2AC)
    LDA $0601                   ; AAD4
    ASL A                       ; AAD7
    TAY                         ; AAD8
    LDA #$00                    ; AAD9
    STA ObjRecord               ; AADB
    LDA #$00                    ; AADD
    STA ObjRecord+1             ; AADF
    LDA #$00                    ; AAE1
    STA ObjRecord+2             ; AAE3
    LDA #$00                    ; AAE5
    STA ObjRecord+3             ; AAE7
    LDA B01B_B2AC,Y             ; AAE9
    STA ObjRecord+4             ; AAEC
    LDA #$00                    ; AAEE
    STA ObjRecord+5             ; AAF0
    LDA B01B_B2AB,Y             ; AAF2
    STA ObjRecord+6             ; AAF5
    LDA #$00                    ; AAF7
    STA ObjRecord+7             ; AAF9
    LDA #$01                    ; AAFB
    STA ObjRecord+8             ; AAFD
    LDA #$00                    ; AAFF
    STA ObjRecord+9             ; AB01
    LDA #$FF                    ; AB03
    STA ObjRecord+10            ; AB05
    LDA #$00                    ; AB07
    STA ObjRecord+11            ; AB09
    LDA #$0B                    ; AB0B
    STA ObjRecord+12            ; AB0D
    LDA #$0A                    ; AB0F
    STA ObjRecord+13            ; AB11
    LDA #$09                    ; AB13
    STA ObjRecord+14            ; AB15
    LDA #$00                    ; AB17
    STA ObjRecord+15            ; AB19
    LDA #$A0                    ; AB1B
    STA $04                     ; AB1D
    LDA #$00                    ; AB1F
    STA $05                     ; AB21
    JSR SpawnObjectSlot0        ; AB23
    LDA #$C0                    ; AB26
    STA $0602                   ; AB28
    RTS                         ; AB2B
SpinBallSetStatusDigits:
; status digits (time $0605-$0607, tries $0632/$0633, ...) + $73 into the sprite frame copy at $06C0
    LDA $0607                   ; AB2C
    CLC                         ; AB2F
    ADC #$73                    ; AB30
    STA $06DE                   ; AB32
    LDA $0606                   ; AB35
    CLC                         ; AB38
    ADC #$73                    ; AB39
    STA $06E6                   ; AB3B
    LDA $0605                   ; AB3E
    CLC                         ; AB41
    ADC #$73                    ; AB42
    STA $06EA                   ; AB44
    LDY $0603                   ; AB47
    LDA $0633,Y                 ; AB4A
    CLC                         ; AB4D
    ADC #$73                    ; AB4E
    STA $06EE                   ; AB50
    LDA $0632,Y                 ; AB53
    CLC                         ; AB56
    ADC #$73                    ; AB57
    STA $06F2                   ; AB59
    LDA $0638,Y                 ; AB5C
    CLC                         ; AB5F
    ADC #$73                    ; AB60
    STA $06AA                   ; AB62
    LDA $0637,Y                 ; AB65
    CLC                         ; AB68
    ADC #$73                    ; AB69
    STA $06AE                   ; AB6B
    LDA $0636,Y                 ; AB6E
    CLC                         ; AB71
    ADC #$73                    ; AB72
    STA $06B2                   ; AB74
    LDA $0635,Y                 ; AB77
    CLC                         ; AB7A
    ADC #$73                    ; AB7B
    STA $06B6                   ; AB7D
    LDA $0634,Y                 ; AB80
    CLC                         ; AB83
    ADC #$73                    ; AB84
    STA $06BA                   ; AB86
    RTS                         ; AB89
SpinBallCountDownTime:
; every 60 frames ($0604) counts down seconds $0605 (9), $0606 (5) and minutes $0607
    DEC $0604                   ; AB8A
    BNE B01B_AC02               ; AB8D
    LDA #$3C                    ; AB8F
    STA $0604                   ; AB91
    LDA $0605                   ; AB94
    BEQ B01B_AB9D               ; AB97
    DEC $0605                   ; AB99
    RTS                         ; AB9C
B01B_AB9D:
    LDA #$09                    ; AB9D
    STA $0605                   ; AB9F
    LDA $0606                   ; ABA2
    BEQ B01B_ABAB               ; ABA5
    DEC $0606                   ; ABA7
    RTS                         ; ABAA
B01B_ABAB:
    LDA #$05                    ; ABAB
    STA $0606                   ; ABAD
    LDA $0607                   ; ABB0
    BEQ B01B_ABB9               ; ABB3
    DEC $0607                   ; ABB5
    RTS                         ; ABB8
B01B_ABB9:
    JSR ClearAllObjects         ; ABB9
    LDA #$08                    ; ABBC
    STA ObjRecord               ; ABBE
    LDA #$03                    ; ABC0
    STA ObjRecord+1             ; ABC2
    LDA #$00                    ; ABC4
    STA ObjRecord+2             ; ABC6
    LDA #$00                    ; ABC8
    STA ObjRecord+3             ; ABCA
    LDA #$00                    ; ABCC
    STA ObjRecord+8             ; ABCE
    LDA #$00                    ; ABD0
    STA ObjRecord+9             ; ABD2
    LDA #$FF                    ; ABD4
    STA ObjRecord+10            ; ABD6
    LDA #$00                    ; ABD8
    STA ObjRecord+11            ; ABDA
    LDA #$0B                    ; ABDC
    STA ObjRecord+12            ; ABDE
    LDA #$0A                    ; ABE0
    STA ObjRecord+13            ; ABE2
    LDA #$04                    ; ABE4
    STA ObjRecord+14            ; ABE6
    LDA #$00                    ; ABE8
    STA ObjRecord+15            ; ABEA
    LDA #$A0                    ; ABEC
    STA $04                     ; ABEE
    LDA #$00                    ; ABF0
    STA $05                     ; ABF2
    JSR SpawnObjectSlots1to5    ; ABF4
    LDA #$C0                    ; ABF7
    STA $0602                   ; ABF9
    LDA #$44                    ; ABFC
    JSR SetStateMajor           ; ABFE
    RTS                         ; AC01
B01B_AC02:
    RTS                         ; AC02
SpinBallSpawnScoreSprites:
; CopyMemory $2C bytes $B2C3 -> $0690 (five digit sprites, score written at $06AA-$06BA), object type 6 in slots 6-7
    LDA #<B01B_B2C3             ; AC03
    STA $04                     ; AC05
    LDA #>B01B_B2C3             ; AC07
    STA $05                     ; AC09
    LDA #$90                    ; AC0B
    STA $02                     ; AC0D
    LDA #$06                    ; AC0F
    STA $03                     ; AC11
    LDA #$2C                    ; AC13
    STA $06                     ; AC15
    LDA #$00                    ; AC17
    STA $07                     ; AC19
    JSR CopyMemory              ; AC1B
    LDA #$06                    ; AC1E
    STA ObjRecord               ; AC20
    LDA #$00                    ; AC22
    STA ObjRecord+1             ; AC24
    LDA #$00                    ; AC26
    STA ObjRecord+2             ; AC28
    LDA #$00                    ; AC2A
    STA ObjRecord+3             ; AC2C
    LDA #$00                    ; AC2E
    STA ObjRecord+8             ; AC30
    LDA #$00                    ; AC32
    STA ObjRecord+9             ; AC34
    LDA #$FF                    ; AC36
    STA ObjRecord+10            ; AC38
    LDA #$00                    ; AC3A
    STA ObjRecord+11            ; AC3C
    LDA #$0B                    ; AC3E
    STA ObjRecord+12            ; AC40
    LDA #$0A                    ; AC42
    STA ObjRecord+13            ; AC44
    LDA #$04                    ; AC46
    STA ObjRecord+14            ; AC48
    LDA #$00                    ; AC4A
    STA ObjRecord+15            ; AC4C
    LDA #$A0                    ; AC4E
    STA $04                     ; AC50
    LDA #$00                    ; AC52
    STA $05                     ; AC54
    JSR SpawnObjectSlots6to7    ; AC56
    RTS                         ; AC59
SpinBallSpawnStatusDigits:
; CopyMemory $34 bytes $B2EF -> $06C0 and spawns object type 7
    LDA #<B01B_B2EF             ; AC5A
    STA $04                     ; AC5C
    LDA #>B01B_B2EF             ; AC5E
    STA $05                     ; AC60
    LDA #$C0                    ; AC62
    STA $02                     ; AC64
    LDA #$06                    ; AC66
    STA $03                     ; AC68
    LDA #$34                    ; AC6A
    STA $06                     ; AC6C
    LDA #$00                    ; AC6E
    STA $07                     ; AC70
    JSR CopyMemory              ; AC72
    LDA #$07                    ; AC75
    STA ObjRecord               ; AC77
    LDA #$00                    ; AC79
    STA ObjRecord+1             ; AC7B
    LDA #$00                    ; AC7D
    STA ObjRecord+2             ; AC7F
    LDA #$00                    ; AC81
    STA ObjRecord+3             ; AC83
    LDA #$00                    ; AC85
    STA ObjRecord+8             ; AC87
    LDA #$00                    ; AC89
    STA ObjRecord+9             ; AC8B
    LDA #$FF                    ; AC8D
    STA ObjRecord+10            ; AC8F
    LDA #$00                    ; AC91
    STA ObjRecord+11            ; AC93
    LDA #$0B                    ; AC95
    STA ObjRecord+12            ; AC97
    LDA #$0A                    ; AC99
    STA ObjRecord+13            ; AC9B
    LDA #$04                    ; AC9D
    STA ObjRecord+14            ; AC9F
    LDA #$00                    ; ACA1
    STA ObjRecord+15            ; ACA3
    LDA #$A0                    ; ACA5
    STA $04                     ; ACA7
    LDA #$00                    ; ACA9
    STA $05                     ; ACAB
    JSR SpawnObjectSlots6to7    ; ACAD
    RTS                         ; ACB0
SpinBallUpdateItemTimer:
; 16-bit timer $060A/$060B; on expiry (once, $060C) random reload and a random item via the jump table at $ACE9
    LDA $060A                   ; ACB1
    SEC                         ; ACB4
    SBC #$01                    ; ACB5
    STA $060A                   ; ACB7
    LDA $060B                   ; ACBA
    SBC #$00                    ; ACBD
    STA $060B                   ; ACBF
    BCS B01B_ACF1               ; ACC2
    LDA $060C                   ; ACC4
    BNE B01B_ACF1               ; ACC7
    LDA #$01                    ; ACC9
    STA $060C                   ; ACCB
    JSR RandomNext              ; ACCE
    LDA RandomValue             ; ACD1
    AND #$0C                    ; ACD3
    LSR A                       ; ACD5
    LSR A                       ; ACD6
    CLC                         ; ACD7
    ADC #$04                    ; ACD8
    STA $060B                   ; ACDA
    JSR RandomNext              ; ACDD
    LDA RandomValue             ; ACE0
    AND #$0C                    ; ACE2
    LSR A                       ; ACE4
    LSR A                       ; ACE5
    JSR JumpTableA              ; ACE6
    .word SpinBallSpawnItem1    ; ACE9
    .word SpinBallSpawnItem2    ; ACEB
    .word SpinBallSpawnItem5    ; ACED
    .word SpinBallSpawnItem3    ; ACEF
B01B_ACF1:
    RTS                         ; ACF1
SpinBallPickItemPlace:
; random entry of the level's place list ($AEB3), not the one in $0610, into spawn X/Y $A6/$A7, $A4/$A5
    LDA $0601                   ; ACF2
    ASL A                       ; ACF5
    TAY                         ; ACF6
    LDA B01B_AEB3,Y             ; ACF7
    STA $00                     ; ACFA
    LDA B01B_AEB3+1,Y           ; ACFC
    STA $01                     ; ACFF
    LDY #$00                    ; AD01
B01B_AD03:
    JSR RandomNext              ; AD03
    LDA RandomValue             ; AD06
    AND #$3F                    ; AD08
    CMP ($00),Y                 ; AD0A
    BCS B01B_AD03               ; AD0C
    CMP $0610                   ; AD0E
    BEQ B01B_AD03               ; AD11
    ASL A                       ; AD13
    ASL A                       ; AD14
    SEC                         ; AD15
    ADC $00                     ; AD16
    STA $00                     ; AD18
    LDA $01                     ; AD1A
    ADC #$00                    ; AD1C
    STA $01                     ; AD1E
    LDA ($00),Y                 ; AD20
    STA ObjRecord+6             ; AD22
    INY                         ; AD24
    LDA ($00),Y                 ; AD25
    STA ObjRecord+7             ; AD27
    INY                         ; AD29
    LDA ($00),Y                 ; AD2A
    STA ObjRecord+4             ; AD2C
    INY                         ; AD2E
    LDA ($00),Y                 ; AD2F
    STA ObjRecord+5             ; AD31
    RTS                         ; AD33
SpinBallSpawnItem1:
; jump-table entry: item type 1
    LDA #$01                    ; AD34
    JMP SpinBallSpawnItem       ; AD36
SpinBallSpawnItem2:
; jump-table entry: item type 2
    LDA #$02                    ; AD39
    JMP SpinBallSpawnItem       ; AD3B
SpinBallSpawnItem5:
; jump-table entry: item type 5
    LDA #$05                    ; AD3E
    JMP SpinBallSpawnItem       ; AD40
SpinBallSpawnItem3:
; jump-table entry: item type 3
    LDA #$03                    ; AD43
SpinBallSpawnItem:
; type in A, place from SpinBallPickItemPlace, SpawnObjectSlots1to5
    STA ObjRecord               ; AD45
    JSR SpinBallPickItemPlace   ; AD47
    LDA #$00                    ; AD4A
    STA ObjRecord+1             ; AD4C
    LDA #$00                    ; AD4E
    STA ObjRecord+2             ; AD50
    LDA #$00                    ; AD52
    STA ObjRecord+3             ; AD54
    LDA #$02                    ; AD56
    STA ObjRecord+8             ; AD58
    LDA #$00                    ; AD5A
    STA ObjRecord+9             ; AD5C
    LDA #$FF                    ; AD5E
    STA ObjRecord+10            ; AD60
    LDA #$00                    ; AD62
    STA ObjRecord+11            ; AD64
    LDA #$0B                    ; AD66
    STA ObjRecord+12            ; AD68
    LDA #$0A                    ; AD6A
    STA ObjRecord+13            ; AD6C
    LDA #$04                    ; AD6E
    STA ObjRecord+14            ; AD70
    LDA #$00                    ; AD72
    STA ObjRecord+15            ; AD74
    LDA #$A0                    ; AD76
    STA $04                     ; AD78
    LDA #$00                    ; AD7A
    STA $05                     ; AD7C
    JSR SpawnObjectSlots1to5    ; AD7E
    RTS                         ; AD81
SpinBallUpdateBallModeTimer:
; ball mode $060D nonzero (selects the ball's frame records): 16-bit count $060E/$060F down; mode 2 for the last 256 frames, 0 at the end
    LDA $060D                   ; AD82
    BEQ B01B_ADAF               ; AD85
    LDA $060E                   ; AD87
    ORA $060F                   ; AD8A
    BEQ B01B_ADAA               ; AD8D
    DEC $060E                   ; AD8F
    BNE B01B_ADAF               ; AD92
    LDA $060F                   ; AD94
    SEC                         ; AD97
    SBC #$01                    ; AD98
    STA $060F                   ; AD9A
    BCC B01B_ADAA               ; AD9D
    BNE B01B_ADAF               ; AD9F
    LDA #$02                    ; ADA1
    STA $060D                   ; ADA3
    DEC $060E                   ; ADA6
    RTS                         ; ADA9
B01B_ADAA:
    LDA #$00                    ; ADAA
    STA $060D                   ; ADAC
B01B_ADAF:
    RTS                         ; ADAF
SpinBallSpawnType9:
; object type 9 at the position of level $0601 (4 bytes each from $B2B3: X $A6/$A7, Y $A4/$A5), SpawnObjectSlots1to5
    LDA $0601                   ; ADB0
    ASL A                       ; ADB3
    ASL A                       ; ADB4
    TAY                         ; ADB5
    LDA B01B_B2B3,Y             ; ADB6
    STA ObjRecord+6             ; ADB9
    LDA B01B_B2B4,Y             ; ADBB
    STA ObjRecord+7             ; ADBE
    LDA B01B_B2B5,Y             ; ADC0
    STA ObjRecord+4             ; ADC3
    LDA B01B_B2B6,Y             ; ADC5
    STA ObjRecord+5             ; ADC8
    LDA #$09                    ; ADCA
    STA ObjRecord               ; ADCC
    LDA #$00                    ; ADCE
    STA ObjRecord+1             ; ADD0
    LDA #$00                    ; ADD2
    STA ObjRecord+2             ; ADD4
    LDA #$00                    ; ADD6
    STA ObjRecord+3             ; ADD8
    LDA #$02                    ; ADDA
    STA ObjRecord+8             ; ADDC
    LDA #$00                    ; ADDE
    STA ObjRecord+9             ; ADE0
    LDA #$FF                    ; ADE2
    STA ObjRecord+10            ; ADE4
    LDA #$00                    ; ADE6
    STA ObjRecord+11            ; ADE8
    LDA #$0B                    ; ADEA
    STA ObjRecord+12            ; ADEC
    LDA #$0A                    ; ADEE
    STA ObjRecord+13            ; ADF0
    LDA #$04                    ; ADF2
    STA ObjRecord+14            ; ADF4
    LDA #$00                    ; ADF6
    STA ObjRecord+15            ; ADF8
    LDA #$A0                    ; ADFA
    STA $04                     ; ADFC
    LDA #$00                    ; ADFE
    STA $05                     ; AE00
    JSR DoNothing               ; AE02
    JSR SpawnObjectSlots1to5    ; AE05
    RTS                         ; AE08
SpinBallSpawnType4:
; random place of the level list (kept in $0610), spawns object type 4
    LDA $0601                   ; AE09
    ASL A                       ; AE0C
    TAY                         ; AE0D
    LDA B01B_AEB3,Y             ; AE0E
    STA $00                     ; AE11
    LDA B01B_AEB3+1,Y           ; AE13
    STA $01                     ; AE16
    LDY #$00                    ; AE18
B01B_AE1A:
    JSR RandomNext              ; AE1A
    LDA RandomValue             ; AE1D
    AND #$3F                    ; AE1F
    CMP ($00),Y                 ; AE21
    BCS B01B_AE1A               ; AE23
    STA $0610                   ; AE25
    ASL A                       ; AE28
    ASL A                       ; AE29
    SEC                         ; AE2A
    ADC $00                     ; AE2B
    STA $00                     ; AE2D
    LDA $01                     ; AE2F
    ADC #$00                    ; AE31
    STA $01                     ; AE33
    LDA ($00),Y                 ; AE35
    STA ObjRecord+6             ; AE37
    INY                         ; AE39
    LDA ($00),Y                 ; AE3A
    STA ObjRecord+7             ; AE3C
    INY                         ; AE3E
    LDA ($00),Y                 ; AE3F
    STA ObjRecord+4             ; AE41
    INY                         ; AE43
    LDA ($00),Y                 ; AE44
    STA ObjRecord+5             ; AE46
    LDA #$04                    ; AE48
    STA ObjRecord               ; AE4A
    LDA #$00                    ; AE4C
    STA ObjRecord+1             ; AE4E
    LDA #$00                    ; AE50
    STA ObjRecord+2             ; AE52
    LDA #$00                    ; AE54
    STA ObjRecord+3             ; AE56
    LDA #$02                    ; AE58
    STA ObjRecord+8             ; AE5A
    LDA #$00                    ; AE5C
    STA ObjRecord+9             ; AE5E
    LDA #$FF                    ; AE60
    STA ObjRecord+10            ; AE62
    LDA #$00                    ; AE64
    STA ObjRecord+11            ; AE66
    LDA #$0B                    ; AE68
    STA ObjRecord+12            ; AE6A
    LDA #$0A                    ; AE6C
    STA ObjRecord+13            ; AE6E
    LDA #$04                    ; AE70
    STA ObjRecord+14            ; AE72
    LDA #$00                    ; AE74
    STA ObjRecord+15            ; AE76
    LDA #$A0                    ; AE78
    STA $04                     ; AE7A
    LDA #$00                    ; AE7C
    STA $05                     ; AE7E
    JSR DoNothing               ; AE80
    JSR SpawnObjectSlots1to5    ; AE83
    RTS                         ; AE86
SpinBallLoseTry:
; StopMusic, tries $0632 of player $0603 minus 1
    JSR StopMusic               ; AE87
    LDY $0603                   ; AE8A
    LDA $0632,Y                 ; AE8D
    SEC                         ; AE90
    SBC #$01                    ; AE91
    STA $0632,Y                 ; AE93
    BCS B01B_AEB2               ; AE96
    LDA #$09                    ; AE98
    STA $0632,Y                 ; AE9A
    LDA $0633,Y                 ; AE9D
    SEC                         ; AEA0
    SBC #$01                    ; AEA1
    STA $0633,Y                 ; AEA3
    BCS B01B_AEB2               ; AEA6
    LDA #$45                    ; AEA8
    JSR SetStateMajor           ; AEAA
    LDA #$C0                    ; AEAD
    STA $0602                   ; AEAF
B01B_AEB2:
    RTS                         ; AEB2
B01B_AEB3:
; data region $036EB3-$036EB3 (table): bank 01B $AEB3: low byte of word 0 ($AEC3) of the per-level place list table $AEB3, read by LDA $AEB3,Y at $ACF7 in SpinBallPickItemPlace and at $AE0E in SpinBallSpawnType4 with Y = level $0601 * 2 (high byte by the LDA after each); a traced run of Spin Ball reads it at both with Y = 0
    .addr B01B_AEC3             ; AEB3
    .addr B01B_AFA8             ; AEB5
    .addr B01B_B091             ; AEB7
    .addr B01B_B1A6             ; AEB9
; data region $036EBB-$036EC2 (unused): bank 01B $AEBB-$AEC2: entries 4-7 of the place-list pointer table $AEB3 (repeats of entries 0-3: $AEC3, $AFA8, $B091, $B1A6): read at $ACF7/$ACFC and $AE0E/$AE13 with Y = 2 * $0601, and $0601 only takes 0-3 (STA #$00 at $A92B, INC only while below 3 at $AA55-$AA5C)
    .addr B01B_AEC3             ; AEBB
    .addr B01B_AFA8             ; AEBD
    .addr B01B_B091             ; AEBF
    .addr B01B_B1A6             ; AEC1
B01B_AEC3:
    .byte $38,$18,$00,$58,$00,$28,$00,$68,$00,$48,$00,$68,$00,$68,$00,$68
    .byte $00,$38,$01,$68,$00,$58,$01,$68,$00,$78,$01,$68,$00,$98,$01,$68
    .byte $00,$68,$01,$58,$00,$08,$01,$38,$00,$28,$01,$38,$00,$48,$01,$38
    .byte $00,$68,$01,$38,$00,$68,$00,$78,$00,$C8,$00,$78,$00,$E8,$00,$78
    .byte $00,$08,$01,$78,$00,$28,$01,$78,$00,$68,$01,$78,$00,$48,$00,$88
    .byte $00,$68,$00,$88,$00,$88,$00,$88,$00,$F8,$00,$88,$00,$48,$01,$88
    .byte $00,$68,$01,$88,$00,$48,$00,$98,$00,$98,$00,$98,$00,$A8,$00,$98
    .byte $00,$F8,$00,$98,$00,$18,$00,$A8,$00,$48,$00,$A8,$00,$88,$00,$A8
    .byte $00,$C8,$00,$A8,$00,$E8,$00,$A8,$00,$08,$01,$A8,$00,$28,$01,$A8
    .byte $00,$68,$01,$A8,$00,$58,$00,$B8,$00,$F8,$00,$B8,$00,$48,$01,$B8
    .byte $00,$68,$01,$B8,$00,$88,$01,$B8,$00,$28,$00,$C8,$00,$48,$00,$C8
    .byte $00,$88,$00,$C8,$00,$A8,$00,$C8,$00,$08,$01,$C8,$00,$28,$01,$C8
    .byte $00,$98,$01,$C8,$00,$B8,$01,$C8,$00,$68,$00,$D8,$00,$88,$00,$D8
    .byte $00,$A8,$00,$D8,$00,$48,$01,$D8,$00,$68,$01,$D8,$00,$88,$01,$D8
    .byte $00
; data region $036FA4-$036FA7 (unused): bank 01B $AFA4-$AFA7: a 57th 4-byte place ($01A8, $00D8) after the 56 places of the level 0 place list $AEC3 (count byte $38): SpinBallPickItemPlace $ACF2 and SpinBallSpawnType4 $AE09 draw a random index below the count (AND #$3F, CMP ($00),Y, BCS retry) and read list + 1 + 4 * index, so this entry is never read
    .byte $A8,$01,$D8,$00
B01B_AFA8:
    .byte $39,$48,$00,$38,$00,$68,$00,$38,$00,$88,$00,$38,$00,$A8,$00,$38
    .byte $00,$C8,$00,$38,$00,$E8,$00,$38,$00,$A8,$01,$38,$00,$C8,$01,$38
    .byte $00,$E8,$01,$38,$00,$28,$00,$48,$00,$48,$00,$48,$00,$98,$01,$48
    .byte $00,$18,$00,$58,$00,$78,$00,$58,$00,$E8,$00,$58,$00,$88,$01,$58
    .byte $00,$A8,$01,$58,$00,$E8,$01,$58,$00,$68,$00,$68,$00,$B8,$00,$68
    .byte $00,$D8,$00,$68,$00,$F8,$00,$68,$00,$18,$01,$68,$00,$38,$01,$68
    .byte $00,$78,$01,$68,$00,$B8,$01,$68,$00,$18,$00,$78,$00,$88,$00,$78
    .byte $00,$E8,$00,$78,$00,$28,$01,$78,$00,$78,$01,$78,$00,$A8,$01,$78
    .byte $00,$E8,$01,$78,$00,$28,$00,$88,$00,$48,$00,$88,$00,$68,$00,$88
    .byte $00,$88,$00,$88,$00,$C8,$00,$88,$00,$E8,$00,$88,$00,$48,$01,$88
    .byte $00,$E8,$01,$88,$00,$68,$00,$98,$00,$F8,$00,$98,$00,$48,$01,$98
    .byte $00,$68,$01,$98,$00,$D8,$01,$98,$00,$48,$00,$A8,$00,$F8,$00,$A8
    .byte $00,$68,$00,$B8,$00,$88,$00,$B8,$00,$A8,$00,$B8,$00,$C8,$00,$B8
    .byte $00,$E8,$00,$B8,$00,$08,$01,$B8,$00,$28,$01,$B8,$00,$F8,$00,$C8
    .byte $00,$C8,$00,$D8,$00
; data region $03708D-$037090 (unused): bank 01B $B08D-$B090: a 58th 4-byte place ($00E8, $00D8) after the 57 places of the level 1 place list $AFA8 (count byte $39): the random index is kept below the count (CMP ($00),Y / BCS at $AD0A and $AE21), so this entry is never read
    .byte $E8,$00,$D8,$00
B01B_B091:
    .byte $3C,$18,$00,$38,$00,$38,$00,$38,$00,$58,$00,$38,$00,$78,$00,$38
    .byte $00,$A8,$00,$38,$00,$C8,$00,$38,$00,$E8,$00,$38,$00,$08,$01,$38
    .byte $00,$68,$01,$38,$00,$88,$01,$38,$00,$A8,$01,$38,$00,$18,$00,$48
    .byte $00,$98,$00,$48,$00,$58,$01,$48,$00,$18,$00,$58,$00,$58,$00,$58
    .byte $00,$78,$00,$58,$00,$98,$00,$58,$00,$F8,$00,$58,$00,$18,$01,$58
    .byte $00,$38,$01,$58,$00,$B8,$01,$58,$00,$48,$00,$68,$00,$08,$01,$68
    .byte $00,$58,$01,$68,$00,$78,$01,$68,$00,$98,$01,$68,$00,$B8,$01,$68
    .byte $00,$48,$00,$78,$00,$08,$01,$78,$00,$78,$01,$78,$00,$18,$00,$88
    .byte $00,$58,$00,$88,$00,$78,$00,$88,$00,$D8,$00,$88,$00,$F8,$00,$88
    .byte $00,$18,$01,$88,$00,$38,$01,$88,$00,$B8,$01,$88,$00,$68,$00,$98
    .byte $00,$A8,$00,$98,$00,$C8,$00,$98,$00,$58,$01,$98,$00,$78,$01,$98
    .byte $00,$98,$01,$98,$00,$B8,$01,$98,$00,$28,$00,$A8,$00,$48,$00,$A8
    .byte $00,$68,$00,$A8,$00,$88,$00,$A8,$00,$D8,$00,$A8,$00,$F8,$00,$A8
    .byte $00,$18,$01,$A8,$00,$48,$01,$A8,$00,$A8,$01,$A8,$00
; data region $03716E-$037181 (table): bank 01B $B16E-$B181: places 55-59 (4 bytes each: X lo, X hi, Y lo, Y hi) of the level 2 place list $B091 (count byte $3C = 60): read by SpinBallPickItemPlace $AD20-$AD2A and SpinBallSpawnType4 at list + 1 + 4 * random index (below the count)
    .byte $D8,$00,$B8,$00,$48,$01,$B8,$00,$A8,$01,$B8,$00,$D8,$00,$C8,$00
    .byte $08,$01,$C8,$00
; data region $037182-$0371A5 (unused): bank 01B $B182-$B1A5: nine more 4-byte places after the 60 places of the level 2 place list $B091 (count byte $3C): the random index is kept below the count (CMP ($00),Y / BCS at $AD0A and $AE21), so these are never read
    .byte $48,$01,$C8,$00,$88,$01,$C8,$00,$A8,$01,$C8,$00,$C8,$01,$C8,$00
    .byte $A8,$00,$D8,$00,$C8,$00,$D8,$00,$F8,$00,$D8,$00,$18,$01,$D8,$00
    .byte $38,$01,$D8,$00
B01B_B1A6:
    .byte $3E,$38,$00,$38,$00,$58,$00,$38,$00,$78,$00,$38,$00,$98,$00,$38
    .byte $00,$C8,$00,$38,$00,$E8,$00,$38,$00,$08,$01,$38,$00,$28,$01,$38
    .byte $00,$98,$01,$38,$00,$B8,$01,$38,$00,$28,$00,$48,$00,$78,$01,$48
    .byte $00,$B8,$01,$48,$00,$28,$00,$58,$00,$58,$00,$58,$00,$78,$00,$58
    .byte $00,$98,$00,$58,$00,$B8,$00,$58,$00,$E8,$00,$58,$00,$08,$01,$58
    .byte $00,$48,$01,$58,$00,$68,$01,$58,$00,$B8,$01,$58,$00,$48,$00,$68
    .byte $00,$D8,$00,$68,$00,$28,$01,$68,$00,$78,$01,$68,$00,$18,$00,$78
    .byte $00,$B8,$00,$78,$00,$F8,$00,$78,$00,$18,$01,$78,$00,$38,$01,$78
    .byte $00,$78,$01,$78,$00,$98,$01,$78,$00,$B8,$01,$78,$00,$48,$00,$88
    .byte $00,$D8,$00,$88,$00,$88,$01,$88,$00,$48,$00,$98,$00,$D8,$00,$98
    .byte $00,$F8,$00,$98,$00,$78,$01,$98,$00,$98,$01,$98,$00,$18,$00,$A8
    .byte $00,$38,$00,$A8,$00,$B8,$00,$A8,$00,$68,$01,$A8,$00,$A8,$01,$A8
    .byte $00,$B8,$00,$B8,$00,$08,$01,$B8,$00,$28,$01,$B8,$00,$68,$01,$B8
    .byte $00,$A8,$01,$B8,$00,$78,$00,$C8,$00,$98,$00,$C8,$00,$B8,$00,$C8
    .byte $00,$68,$01,$C8,$00,$98,$01,$C8,$00,$18,$00,$D8,$00,$38,$00,$D8
    .byte $00,$58,$00,$D8,$00
; data region $03729B-$03729E (table): bank 01B $B29B-$B29E: place 61 (the last; X $0148, Y $00D8) of the level 3 place list $B1A6 (count byte $3E = 62): read by SpinBallPickItemPlace and SpinBallSpawnType4 at list + 1 + 4 * random index
    .byte $78,$00,$D8,$00
; data region $03729F-$0372A6 (unused): bank 01B $B29F-$B2A6: two more 4-byte places after the 62 places of the level 3 place list $B1A6 (count byte $3E): the random index is kept below the count (CMP ($00),Y / BCS at $AD0A and $AE21), so these are never read
    .byte $48,$01,$D8,$00,$68,$01,$D8,$00
B01B_B2A7:
    .byte $00,$00,$06,$00
B01B_B2AB:
    .byte $78
B01B_B2AC:
    .byte $48,$48,$B8,$D8,$58,$78,$88
B01B_B2B3:
    .byte $98
B01B_B2B4:
    .byte $01
B01B_B2B5:
    .byte $64
B01B_B2B6:
    .byte $00,$C8,$01,$94,$00,$D8,$01,$C4,$00,$D8,$01,$34,$00
B01B_B2C3:
    .byte $00,$07,$00,$00,$00,$00
    .addr B01A_86CF             ; B2C9
    .byte $00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$91,$06,$F8,$EC,$7E,$02
    .byte $00,$EC,$73,$02,$00,$F4,$73,$02,$00,$FC,$73,$02,$00,$04,$73,$02
    .byte $00,$0C,$73,$02
B01B_B2EF:
    .byte $00,$07
    .addr B01A_86C7             ; B2F1
    .byte $00,$00
    .addr B01A_86CF             ; B2F5
    .byte $00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C,$91,$08,$F8,$E4,$7D,$00
    .byte $F8,$0C,$7F,$00,$00,$E4,$73,$02,$00,$EC,$80,$02,$00,$F4,$73,$02
    .byte $00,$FC,$73,$02,$00,$0C,$73,$02,$00,$14,$73,$02
B01B_B323:
    .byte $00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B01B_B333:
    .byte $01,$02,$0F,$00,$20,$00,$00,$05,$83,$00
    .addr B01B_B351             ; B33D
    .byte $A3,$BB
    .addr B01B_BC93             ; B341
    .addr B01B_B349             ; B343
    .addr B01B_B351             ; B345
    .byte $51,$B3
B01B_B349:
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
B01B_B351:
    .addr B01B_B3A3             ; B351
    .addr B01B_B4A3             ; B353
    .byte $01,$02,$0F,$00,$20,$00,$00,$05,$83,$00,$6B,$B3,$A3,$BB,$A3,$BC
    .byte $49,$B3,$51,$B3,$51,$B3,$A3,$B5,$A3,$B6,$01,$02,$0F,$00,$20,$00
    .byte $00,$05,$83,$00,$85,$B3,$A3,$BB,$B3,$BC,$49,$B3,$51,$B3,$51,$B3
    .byte $A3,$B7,$A3,$B8,$01,$02,$0F,$00,$20,$00,$00,$05,$83,$00,$9F,$B3
    .byte $A3,$BB,$C3,$BC,$49,$B3,$51,$B3,$51,$B3,$A3,$B9,$A3,$BA
B01B_B3A3:
    .byte $00,$00,$10,$10,$00,$00,$00,$00,$00,$10,$10,$00,$00,$00,$1A,$00
    .byte $10,$10,$10,$00,$00,$00,$11,$10,$10,$10,$00,$12,$10,$10,$00,$00
    .byte $10,$00,$10,$10,$10,$10,$10,$00,$00,$00,$00,$00,$00,$00,$10,$10
    .byte $10,$12,$00,$10,$13,$10,$10,$14,$15,$16,$00,$13,$00,$00,$10,$08
    .byte $13,$08,$01,$01,$01,$01,$01,$0C,$17,$18,$19,$10,$11,$00,$00,$02
    .byte $11,$02,$11,$12,$10,$10,$1A,$1B,$1C,$1D,$00,$00,$12,$13,$11,$02
    .byte $1A,$05,$01,$01,$01,$01,$09,$00,$00,$11,$1E,$00,$00,$1F,$10,$02
    .byte $10,$02,$00,$00,$11,$00,$02,$00,$13,$00,$10,$08,$01,$01,$01,$07
    .byte $11,$02,$1A,$10,$08,$01,$04,$01,$09,$13,$13,$02,$10,$12,$10,$02
    .byte $13,$02,$20,$00,$02,$00,$21,$10,$05,$01,$01,$06,$12,$12,$00,$02
    .byte $10,$0A,$09,$00,$0A,$09,$10,$13,$02,$10,$1F,$0A,$01,$01,$01,$07
    .byte $00,$12,$02,$00,$10,$02,$13,$1E,$02,$10,$13,$10,$00,$00,$00,$02
    .byte $1F,$00,$0A,$01,$01,$06,$10,$10,$0A,$01,$09,$13,$20,$10,$10,$0A
    .byte $10,$00,$10,$1F,$10,$0A,$01,$01,$01,$01,$0B,$11,$11,$10,$00,$21
    .byte $11,$10,$10,$11,$10,$10,$10,$10,$12,$10,$00,$00,$10,$1F,$00,$10
; data region $037493-$0374A2 (unused): bank 01B $B493-$B4A2: metatile row 15 of map screen $B3A3 (screen 0 of map 14, screen table $B351): Spin Ball never scrolls vertically: SpinBallState1 sets CameraY, CamScreenRow and CamMetaRow to 0 ($A95D-$A97C) and SpinBallState3 only stores 0 in MapSpeedY ($AA2E), so the 15 rows 0-14 are drawn; the only other reader of the screens is GetMetatileAtPoint at the ball position ($A6F6), and rows 14 and 15 of this screen hold no track metatile (1-15) for the ball to roll on (it stops at $A736 on any other); no recording reads it
    .byte $00,$00,$10,$10,$00,$00,$00,$00,$00,$10,$10,$00,$00,$00,$1A,$00
B01B_B4A3:
    .byte $10,$00,$10,$10,$1F,$10,$19,$10,$10,$10,$10,$13,$10,$00,$00,$1F
    .byte $00,$10,$00,$12,$10,$10,$00,$00,$10,$10,$12,$00,$10,$10,$1F,$00
    .byte $10,$00,$10,$21,$00,$10,$00,$10,$00,$12,$10,$20,$00,$00,$19,$12
    .byte $01,$01,$01,$01,$01,$01,$09,$1F,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $10,$21,$00,$10,$10,$12,$02,$10,$00,$10,$00,$12,$10,$1E,$10,$00
    .byte $00,$10,$10,$13,$00,$10,$02,$12,$10,$00,$19,$10,$21,$11,$21,$1F
    .byte $1A,$10,$00,$08,$01,$01,$07,$01,$01,$01,$09,$13,$00,$00,$10,$00
    .byte $01,$01,$01,$06,$00,$1A,$02,$10,$00,$00,$02,$00,$00,$13,$10,$00
    .byte $10,$1F,$00,$0A,$01,$01,$06,$22,$23,$21,$02,$13,$00,$14,$16,$00
    .byte $00,$10,$13,$10,$10,$1F,$02,$24,$25,$00,$02,$10,$13,$26,$27,$13
    .byte $01,$01,$01,$09,$00,$10,$02,$1F,$1F,$00,$0A,$01,$01,$0F,$28,$21
    .byte $00,$1E,$00,$05,$01,$01,$04,$01,$01,$09,$11,$00,$00,$29,$2A,$00
    .byte $01,$01,$01,$06,$1F,$00,$13,$00,$00,$0A,$01,$09,$21,$1B,$1D,$13
    .byte $00,$13,$13,$0A,$01,$01,$01,$01,$01,$01,$01,$0B,$00,$13,$10,$1E
    .byte $00,$11,$21,$10,$10,$10,$13,$10,$1F,$10,$13,$1A,$10,$00,$13,$10
    .byte $10,$00,$10,$10,$1F,$10,$19,$10,$10,$10,$10,$13,$10,$00,$00,$1F
    .byte $00,$00,$10,$10,$00,$00,$00,$00,$00,$10,$10,$00,$00,$00,$1A,$00
    .byte $10,$10,$10,$00,$00,$00,$11,$10,$10,$10,$00,$12,$10,$10,$00,$00
    .byte $10,$00,$10,$12,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$1F,$00
    .byte $00,$11,$10,$11,$08,$01,$01,$01,$01,$01,$01,$01,$01,$01,$09,$00
    .byte $00,$08,$01,$01,$0B,$00,$00,$00,$00,$10,$19,$10,$11,$00,$02,$10
    .byte $13,$02,$00,$00,$00,$13,$08,$01,$09,$11,$00,$00,$00,$13,$02,$1F
    .byte $00,$02,$1F,$20,$00,$00,$02,$13,$02,$00,$1E,$08,$01,$01,$07,$01
    .byte $1E,$02,$10,$10,$00,$1A,$02,$11,$02,$21,$10,$02,$10,$00,$02,$12
    .byte $11,$0A,$01,$01,$03,$01,$07,$01,$0B,$00,$13,$0A,$01,$01,$06,$00
    .byte $00,$13,$11,$00,$02,$00,$02,$10,$00,$20,$10,$00,$12,$12,$0A,$09
    .byte $13,$00,$00,$19,$02,$10,$02,$00,$10,$10,$1F,$00,$10,$10,$10,$02
    .byte $00,$1E,$00,$14,$0D,$16,$0A,$01,$01,$01,$01,$03,$01,$01,$01,$07
    .byte $1F,$11,$10,$1C,$2B,$2C,$10,$10,$10,$1E,$13,$02,$00,$1F,$10,$02
    .byte $10,$00,$12,$1B,$2D,$1D,$00,$13,$10,$00,$10,$0A,$01,$01,$01,$0B
    .byte $10,$13,$10,$10,$00,$10,$12,$13,$00,$00,$13,$00,$1F,$10,$12,$10
    .byte $10,$10,$10,$00,$00,$00,$11,$10,$10,$10,$00,$12,$10,$10,$00,$00
    .byte $10,$00,$10,$10,$1F,$10,$19,$10,$10,$10,$10,$13,$10,$00,$00,$1F
    .byte $00,$10,$00,$12,$10,$10,$00,$00,$10,$10,$12,$00,$10,$10,$1F,$00
    .byte $10,$10,$10,$10,$1E,$10,$12,$10,$00,$12,$10,$1A,$00,$00,$19,$12
    .byte $00,$12,$22,$23,$10,$10,$10,$10,$10,$08,$01,$01,$01,$01,$09,$00
    .byte $10,$21,$24,$25,$12,$10,$00,$10,$00,$02,$00,$12,$10,$1E,$02,$00
    .byte $00,$10,$10,$13,$00,$10,$00,$08,$01,$07,$01,$09,$21,$11,$02,$1F
    .byte $01,$03,$01,$01,$09,$10,$00,$02,$00,$02,$10,$02,$00,$00,$02,$00
    .byte $13,$0A,$09,$13,$02,$1A,$10,$02,$00,$0A,$01,$0B,$20,$00,$02,$00
    .byte $19,$00,$02,$10,$02,$13,$00,$02,$00,$1F,$10,$10,$10,$12,$02,$19
    .byte $00,$10,$02,$10,$0A,$01,$01,$0B,$11,$00,$08,$01,$01,$01,$0B,$00
    .byte $10,$10,$02,$13,$00,$10,$10,$10,$00,$00,$02,$00,$00,$00,$10,$13
    .byte $01,$01,$0B,$10,$19,$00,$10,$13,$10,$10,$02,$14,$26,$27,$16,$00
    .byte $10,$10,$12,$00,$00,$00,$20,$10,$13,$10,$0A,$01,$0F,$28,$02,$21
    .byte $10,$00,$10,$21,$10,$10,$10,$00,$00,$1F,$00,$1B,$29,$2A,$1D,$13
    .byte $00,$11,$21,$10,$10,$00,$00,$12,$00,$00,$13,$00,$10,$10,$13,$10
; data region $037793-$0377A2 (unused): bank 01B $B793-$B7A2: metatile row 15 of map screen $B6A3 (screen 1 of map 15, screen table $B36B): Spin Ball never scrolls vertically: SpinBallState1 sets CameraY, CamScreenRow and CamMetaRow to 0 ($A95D-$A97C) and SpinBallState3 only stores 0 in MapSpeedY ($AA2E), so the 15 rows 0-14 are drawn; the only other reader of the screens is GetMetatileAtPoint at the ball position ($A6F6), and rows 14 and 15 of this screen hold no track metatile (1-15) for the ball to roll on (it stops at $A736 on any other); no recording reads it
    .incbin "baserom.bin", $037793, $0500   ; 92% read by CPU
B01B_BC93:
    .byte $0E,$1D,$2D,$20,$0E,$01,$12,$3C,$0E,$09,$19,$39,$0E,$04,$15,$34
    .byte $0E,$1D,$2D,$20,$0E,$01,$12,$3C,$0E,$0C,$1C,$3C,$0E,$04,$15,$34
    .byte $0E,$1D,$2D,$20,$0E,$01,$12,$3C,$0E,$04,$14,$34,$0E,$09,$19,$39
    .byte $0E,$1D,$2D,$20,$0E,$01,$12,$3C,$0E,$06,$17,$38,$0E,$09,$19,$39
    .byte $FF
; data region $037CD4-$037CD4 (unused): bank 01B $BCD4-$BCD4: second $FF after the $FF end mark of the object list $BCD3 shared by maps 14-17 (map records $C167-$C17F: +6/+7 = $BCD4, a word nothing reads): SpawnMapObjects $D121-$D127 returns at the first $FF, so this byte is never read
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
