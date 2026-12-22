; Shared engine (10 games) -- bank $011, file $022000-$023FFF, CPU $A000-$BFFF
; code 5979 bytes, CPU data 1107, graphics 0, untouched 1627
.segment "BANK_011"

Bank011 = *                  ; bank start, for the .assert lines below
; data region $022000-$022000 (unused): bank number byte $01 at the start of bank 011 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $01
    .assert * - Bank011 = SubGameObjectTypes - $A000, error, "SubGameObjectTypes must stay at $A001: code reads it there in every bank mapped at $A000 (data/banks)"
    .addr B011_A019             ; A001
    .addr B011_A5DD             ; A003
    .addr B011_A75F             ; A005
    .addr B011_A7D9             ; A007
    .addr B011_A848             ; A009
    .addr B011_A8F1             ; A00B
    .addr B011_AA34             ; A00D
    .addr B011_AA6C             ; A00F
    .addr B011_AB08             ; A011
; data region $022013-$022014 (table): bank 011 $A013-$A014: entry 9 ($A013) of bank 011's object type table SubGameObjectTypes $A001: pointer $AB40 to type 9's anim-set list, read by EVTCVTFun $E6D7 (LDA SubGameObjectTypes,Y with Y = 2 * ObjType)
    .addr B011_AB40             ; A013
; data region $022015-$022016 (table): bank 011 $A015-$A016: entry 10 ($A015) of bank 011's object type table SubGameObjectTypes $A001: pointer $AB72 to type 10's anim-set list, read by EVTCVTFun $E6D7 (LDA SubGameObjectTypes,Y with Y = 2 * ObjType)
    .addr TvTiltBoyCursorType   ; A015
; data region $022017-$022018 (table): bank 011 $A017-$A018: entry 11 ($A017) of bank 011's object type table SubGameObjectTypes $A001: pointer $AC4D to type 11's anim-set list, read by EVTCVTFun $E6D7 (LDA SubGameObjectTypes,Y with Y = 2 * ObjType)
    .addr TvTiltBoyControlMarkerType; A017
B011_A019:
    .addr B011_A01B             ; A019
B011_A01B:
    .addr B011_A01D             ; A01B
B011_A01D:
    .addr B011_A02F             ; A01D
    .addr B011_A04E             ; A01F
    .addr B011_A316             ; A021
    .addr B011_A35A             ; A023
    .addr B011_A41A             ; A025
    .addr B011_A445             ; A027
    .addr B011_A51E             ; A029
    .addr B011_A537             ; A02B
    .addr B011_A55C             ; A02D
B011_A02F:
    .addr B011_A038             ; A02F
    .byte $10,$01,$00,$00,$00,$00,$00
B011_A038:
    LDA PadHeld1                ; A038
    AND #$80                    ; A03A
    BEQ B011_A04D               ; A03C
    LDA #$01                    ; A03E
    STA ObjAction,X             ; A040
    LDA ObjConvert,X            ; A043
    AND #$8F                    ; A046
    ORA #$80                    ; A048
    STA ObjConvert,X            ; A04A
B011_A04D:
    RTS                         ; A04D
B011_A04E:
; data region $02204E-$02204E (table): bank 011 $A04E: low byte of the handler word $A057 at +0 of the action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1: word at $A01F of the action table, through type table word $A001, anim-set list word $A019 and action-table list word $A01B); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A04F, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A04D
    .addr B011_A057             ; A04E
    .byte $10,$01,$00,$00,$00,$00,$00
B011_A057:
    JSR BanditRacerAccelerate   ; A057
    JSR BanditRacerCoast        ; A05A
    JSR BanditRacerBrake        ; A05D
    JSR BanditRacerLimitSpeed   ; A060
    JSR StopObjectX             ; A063
    JSR BanditRacerSteer        ; A066
    JSR BanditRacerCheckRoadEdges; A069
    TXA                         ; A06C
    EOR FrameCount              ; A06D
    AND #$01                    ; A06F
    BNE B011_A0B1               ; A071
    JSR GetObjectTopLeftPoint   ; A073
    JSR GetCollisionAtPoint     ; A076
    LDA $0E                     ; A079
    AND #$80                    ; A07B
    BNE B011_A097               ; A07D
    JSR GetObjectTopPoint       ; A07F
    JSR GetCollisionAtPoint     ; A082
    LDA $0E                     ; A085
    AND #$80                    ; A087
    BNE B011_A097               ; A089
    JSR GetObjectTopRightPoint  ; A08B
    JSR GetCollisionAtPoint     ; A08E
    LDA $0E                     ; A091
    AND #$80                    ; A093
    BEQ B011_A0B1               ; A095
B011_A097:
    LDA $0E                     ; A097
    AND #$07                    ; A099
    CMP #$01                    ; A09B
    BNE B011_A0B1               ; A09D
    LDA #$04                    ; A09F
    STA ObjAction,X             ; A0A1
    LDA ObjConvert,X            ; A0A4
    AND #$8F                    ; A0A7
    ORA #$80                    ; A0A9
    STA ObjConvert,X            ; A0AB
    JSR PlaySfx4                ; A0AE
B011_A0B1:
    RTS                         ; A0B1
BanditRacerAccelerate:
; pad bit 7 held: accel Y $05A0 = $06D8 (negative, forward is up)
    LDA PadHeld1                ; A0B2
    AND #$80                    ; A0B4
    BEQ B011_A0C8               ; A0B6
    LDA $06D8                   ; A0B8
    STA ObjAccelYFrac,X         ; A0BB
    LDA #$FF                    ; A0BE
    STA ObjAccelYLo,X           ; A0C0
    LDA #$FF                    ; A0C3
    STA ObjAccelYHi,X           ; A0C5
B011_A0C8:
    RTS                         ; A0C8
BanditRacerCoast:
; no button 7/6 held and moving: accel Y = +$06DB; stops the car (action 0) when the speed reaches 0
    LDA PadHeld1                ; A0C9
    AND #$C0                    ; A0CB
    BNE B011_A10C               ; A0CD
    LDA ObjSpeedYFrac,X         ; A0CF
    ORA ObjSpeedYLo,X           ; A0D2
    BEQ B011_A10C               ; A0D5
    LDA $06DB                   ; A0D7
    STA ObjAccelYFrac,X         ; A0DA
    LDA #$00                    ; A0DD
    STA ObjAccelYLo,X           ; A0DF
    LDA #$00                    ; A0E2
    STA ObjAccelYHi,X           ; A0E4
    LDA ObjSpeedYLo,X           ; A0E7
    CMP #$FF                    ; A0EA
    BNE B011_A10C               ; A0EC
    LDA ObjSpeedYFrac,X         ; A0EE
    CLC                         ; A0F1
    ADC $06DB                   ; A0F2
    BCC B011_A10C               ; A0F5
    JSR ClearObjectAccelY       ; A0F7
    JSR StopObjectY             ; A0FA
    LDA #$00                    ; A0FD
    STA ObjAction,X             ; A0FF
    LDA ObjConvert,X            ; A102
    AND #$8F                    ; A105
    ORA #$80                    ; A107
    STA ObjConvert,X            ; A109
B011_A10C:
    RTS                         ; A10C
BanditRacerBrake:
; pad bit 6 held and moving: accel Y = +$06DA; stops the car when the speed reaches 0
    LDA PadHeld1                ; A10D
    AND #$40                    ; A10F
    BEQ B011_A150               ; A111
    LDA ObjSpeedYFrac,X         ; A113
    ORA ObjSpeedYLo,X           ; A116
    BEQ B011_A150               ; A119
    LDA $06DA                   ; A11B
    STA ObjAccelYFrac,X         ; A11E
    LDA #$00                    ; A121
    STA ObjAccelYLo,X           ; A123
    LDA #$00                    ; A126
    STA ObjAccelYHi,X           ; A128
    LDA ObjSpeedYLo,X           ; A12B
    CMP #$FF                    ; A12E
    BNE B011_A150               ; A130
    LDA ObjSpeedYFrac,X         ; A132
    CLC                         ; A135
    ADC $06DA                   ; A136
    BCC B011_A150               ; A139
    JSR ClearObjectAccelY       ; A13B
    JSR StopObjectY             ; A13E
    LDA #$00                    ; A141
    STA ObjAction,X             ; A143
    LDA ObjConvert,X            ; A146
    AND #$8F                    ; A149
    ORA #$80                    ; A14B
    STA ObjConvert,X            ; A14D
B011_A150:
    RTS                         ; A150
BanditRacerSteer:
; held Right ($34 bit 0): X speed $04A0-$04B0 = +2 * $06D9; Left (bit 1): -2 * $06D9
    LDA PadHeld1                ; A151
    AND #$01                    ; A153
    BEQ B011_A171               ; A155
    LDA $06D9                   ; A157
    STA ObjSpeedXFrac,X         ; A15A
    LDA #$00                    ; A15D
    STA ObjSpeedXLo,X           ; A15F
    LDA #$00                    ; A162
    STA ObjSpeedXHi,X           ; A164
    ASL ObjSpeedXFrac,X         ; A167
    ROL ObjSpeedXLo,X           ; A16A
    ROL ObjSpeedXHi,X           ; A16D
    RTS                         ; A170
B011_A171:
    LDA PadHeld1                ; A171
    AND #$02                    ; A173
    BEQ B011_A195               ; A175
    LDA $06D9                   ; A177
    EOR #$FF                    ; A17A
    CLC                         ; A17C
    ADC #$01                    ; A17D
    STA ObjSpeedXFrac,X         ; A17F
    LDA #$FF                    ; A182
    STA ObjSpeedXLo,X           ; A184
    LDA #$FF                    ; A187
    STA ObjSpeedXHi,X           ; A189
    ASL ObjSpeedXFrac,X         ; A18C
    ROL ObjSpeedXLo,X           ; A18F
    ROL ObjSpeedXHi,X           ; A192
B011_A195:
    RTS                         ; A195
BanditRacerLimitSpeed:
; Y speed high byte at or past $06D7 (negative)
    LDA ObjSpeedYLo,X           ; A196
    BPL B011_A1AA               ; A199
    CMP $06D7                   ; A19B
    BEQ B011_A1A2               ; A19E
    BCS B011_A1AA               ; A1A0
B011_A1A2:
    LDA ObjAccelYHi,X           ; A1A2
    BPL B011_A1AA               ; A1A5
    JSR ClearObjectAccelY       ; A1A7
B011_A1AA:
    RTS                         ; A1AA
BanditRacerCheckRoadEdges:
; left/right point on an edge tile (collision bit 7 + type 1-4): $A1FF/$A263, BanditRacerSlowDown, PlaySfx1Every16Frames
    JSR GetObjectLeftPoint      ; A1AB
    JSR GetCollisionAtPoint     ; A1AE
    LDA $0E                     ; A1B1
    AND #$80                    ; A1B3
    BEQ B011_A1C7               ; A1B5
    LDA $0E                     ; A1B7
    AND #$07                    ; A1B9
    BEQ B011_A1C7               ; A1BB
    JSR BanditRacerHitLeftEdge  ; A1BD
    JSR BanditRacerSlowDown     ; A1C0
    JSR PlaySfx1Every16Frames   ; A1C3
    RTS                         ; A1C6
B011_A1C7:
    JSR GetObjectRightPoint     ; A1C7
    JSR GetCollisionAtPoint     ; A1CA
    LDA $0E                     ; A1CD
    AND #$80                    ; A1CF
    BEQ B011_A1E3               ; A1D1
    LDA $0E                     ; A1D3
    AND #$07                    ; A1D5
    BEQ B011_A1E3               ; A1D7
    JSR BanditRacerHitRightEdge ; A1D9
    JSR BanditRacerSlowDown     ; A1DC
    JSR PlaySfx1Every16Frames   ; A1DF
    RTS                         ; A1E2
B011_A1E3:
    JSR GetObjectPosition       ; A1E3
    JSR GetCollisionAtPoint     ; A1E6
    LDA $0E                     ; A1E9
    AND #$80                    ; A1EB
    BEQ B011_A1FE               ; A1ED
    LDA $0E                     ; A1EF
    AND #$07                    ; A1F1
    BEQ B011_A1FE               ; A1F3
    JSR BanditRacerHitCentreEdge; A1F5
    JSR BanditRacerSlowDown     ; A1F8
    JSR PlaySfx1Every16Frames   ; A1FB
B011_A1FE:
    RTS                         ; A1FE
BanditRacerHitLeftEdge:
; JumpTableA on the edge type (collision & 7) to $A210-$A240
    LDA $0E                     ; A1FF
    AND #$07                    ; A201
    JSR JumpTableA              ; A203
; data region $022206-$022207 (table): bank 011 $A206-$A207: entry 0 ($A210) of the jump table after JSR JumpTableA $E1A0 at $A203 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerLeftEdge0  ; A206
; data region $022208-$022209 (table): bank 011 $A208-$A209: entry 1 ($A211) of the jump table after JSR JumpTableA $E1A0 at $A203 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerLeftEdge1  ; A208
    .word BanditRacerLeftEdge2  ; A20A
; data region $02220C-$02220D (table): bank 011 $A20C-$A20D: entry 3 ($A223) of the jump table after JSR JumpTableA $E1A0 at $A203 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerLeftEdge3  ; A20C
; data region $02220E-$02220F (table): bank 011 $A20E-$A20F: entry 4 ($A240) of the jump table after JSR JumpTableA $E1A0 at $A203 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerLeftEdge4  ; A20E
BanditRacerLeftEdge0:
; jump-table entry: nothing
    RTS                         ; A210
BanditRacerLeftEdge1:
; jump-table entry: StopObjectX when moving left
    LDA ObjSpeedXHi,X           ; A211
    BPL B011_A219               ; A214
    JSR StopObjectX             ; A216
B011_A219:
    RTS                         ; A219
BanditRacerLeftEdge2:
; jump-table entry: StopObjectX when moving left
    LDA ObjSpeedXHi,X           ; A21A
    BPL B011_A222               ; A21D
    JSR StopObjectX             ; A21F
B011_A222:
    RTS                         ; A222
BanditRacerLeftEdge3:
; jump-table entry: StopObjectX when moving left, X low bits set from the Y within the tile (diagonal edge)
    LDA ObjSpeedXHi,X           ; A223
    BPL B011_A22B               ; A226
    JSR StopObjectX             ; A228
B011_A22B:
    LDA ObjYLo,X                ; A22B
    AND #$0F                    ; A22E
    EOR #$0F                    ; A230
    LSR A                       ; A232
    STA $0F                     ; A233
    LDA ObjXLo,X                ; A235
    AND #$F8                    ; A238
    ORA $0F                     ; A23A
    STA ObjXLo,X                ; A23C
    RTS                         ; A23F
BanditRacerLeftEdge4:
; jump-table entry: diagonal edge the other way
    LDA ObjSpeedXHi,X           ; A240
    ORA ObjSpeedXLo,X           ; A243
    BEQ B011_A262               ; A246
    LDA ObjSpeedXHi,X           ; A248
    BPL B011_A262               ; A24B
    JSR StopObjectX             ; A24D
    LDA ObjYLo,X                ; A250
    AND #$0F                    ; A253
    LSR A                       ; A255
    STA $0F                     ; A256
    LDA ObjXLo,X                ; A258
    AND #$F8                    ; A25B
    ORA $0F                     ; A25D
    STA ObjXLo,X                ; A25F
B011_A262:
    RTS                         ; A262
BanditRacerHitRightEdge:
; JumpTableA on the edge type (collision & 7) to $A274-$A2AC
    LDA $0E                     ; A263
    AND #$07                    ; A265
    JSR JumpTableA              ; A267
; data region $02226A-$02226B (table): bank 011 $A26A-$A26B: entry 0 ($A274) of the jump table after JSR JumpTableA $E1A0 at $A267 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerRightEdge0 ; A26A
; data region $02226C-$02226D (table): bank 011 $A26C-$A26D: entry 1 ($A275) of the jump table after JSR JumpTableA $E1A0 at $A267 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerRightEdge1 ; A26C
    .word BanditRacerRightEdge2 ; A26E
; data region $022270-$022271 (table): bank 011 $A270-$A271: entry 3 ($A287) of the jump table after JSR JumpTableA $E1A0 at $A267 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerRightEdge3 ; A270
; data region $022272-$022273 (table): bank 011 $A272-$A273: entry 4 ($A2AC) of the jump table after JSR JumpTableA $E1A0 at $A267 (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerRightEdge4 ; A272
BanditRacerRightEdge0:
; jump-table entry: nothing
    RTS                         ; A274
BanditRacerRightEdge1:
; jump-table entry: StopObjectX when moving right
    LDA ObjSpeedXHi,X           ; A275
    BMI B011_A27D               ; A278
    JSR StopObjectX             ; A27A
B011_A27D:
    RTS                         ; A27D
BanditRacerRightEdge2:
; jump-table entry: StopObjectX when moving right
    LDA ObjSpeedXHi,X           ; A27E
    BMI B011_A286               ; A281
    JSR StopObjectX             ; A283
B011_A286:
    RTS                         ; A286
BanditRacerRightEdge3:
; jump-table entry: StopObjectX when moving right, X low bits from the Y within the tile (diagonal edge)
    LDA ObjSpeedXHi,X           ; A287
    ORA ObjSpeedXLo,X           ; A28A
    BEQ B011_A2AB               ; A28D
    LDA ObjSpeedXHi,X           ; A28F
    BMI B011_A2AB               ; A292
    JSR StopObjectX             ; A294
    LDA ObjYLo,X                ; A297
    AND #$0F                    ; A29A
    EOR #$0F                    ; A29C
    LSR A                       ; A29E
    STA $0F                     ; A29F
    LDA ObjXLo,X                ; A2A1
    AND #$F8                    ; A2A4
    ORA $0F                     ; A2A6
    STA ObjXLo,X                ; A2A8
B011_A2AB:
    RTS                         ; A2AB
BanditRacerRightEdge4:
; jump-table entry: diagonal edge the other way
    LDA ObjSpeedXHi,X           ; A2AC
    BMI B011_A2B4               ; A2AF
    JSR StopObjectX             ; A2B1
B011_A2B4:
    LDA ObjYLo,X                ; A2B4
    AND #$0F                    ; A2B7
    LSR A                       ; A2B9
    STA $0F                     ; A2BA
    LDA ObjXLo,X                ; A2BC
    AND #$F8                    ; A2BF
    ORA $0F                     ; A2C1
    STA ObjXLo,X                ; A2C3
    RTS                         ; A2C6
BanditRacerHitCentreEdge:
; edge tile under the object's own point (GetObjectPosition): JumpTableA on the edge type (collision & 7) to $A2D8-$A2F0
    LDA $0E                     ; A2C7
    AND #$07                    ; A2C9
    JSR JumpTableA              ; A2CB
; data region $0222CE-$0222CF (table): bank 011 $A2CE-$A2CF: entry 0 ($A2D8) of the jump table after JSR JumpTableA $E1A0 at $A2CB (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCentreEdge0; A2CE
; data region $0222D0-$0222D1 (table): bank 011 $A2D0-$A2D1: entry 1 ($A2D9) of the jump table after JSR JumpTableA $E1A0 at $A2CB (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCentreEdge1; A2D0
; data region $0222D2-$0222D3 (table): bank 011 $A2D2-$A2D3: entry 2 ($A2DA) of the jump table after JSR JumpTableA $E1A0 at $A2CB (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCentreEdge2; A2D2
; data region $0222D4-$0222D5 (table): bank 011 $A2D4-$A2D5: entry 3 ($A2E3) of the jump table after JSR JumpTableA $E1A0 at $A2CB (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCentreEdge3; A2D4
; data region $0222D6-$0222D7 (table): bank 011 $A2D6-$A2D7: entry 4 ($A2F0) of the jump table after JSR JumpTableA $E1A0 at $A2CB (in code reached from handler $A057 of action record $A04E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 1); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCentreEdge4; A2D6
BanditRacerCentreEdge0:
; jump-table entry: nothing
    RTS                         ; A2D8
BanditRacerCentreEdge1:
; jump-table entry: nothing
    RTS                         ; A2D9
BanditRacerCentreEdge2:
; jump-table entry: StopObjectX when moving right
    LDA ObjSpeedXHi,X           ; A2DA
    BMI B011_A2E2               ; A2DD
    JSR StopObjectX             ; A2DF
B011_A2E2:
    RTS                         ; A2E2
BanditRacerCentreEdge3:
; jump-table entry: X + 8, then BanditRacerHitLeftEdge
    LDA ObjXLo,X                ; A2E3
    CLC                         ; A2E6
    ADC #$08                    ; A2E7
    STA ObjXLo,X                ; A2E9
    JSR BanditRacerHitLeftEdge  ; A2EC
    RTS                         ; A2EF
BanditRacerCentreEdge4:
; jump-table entry: X - 8, then BanditRacerHitRightEdge
    LDA ObjXLo,X                ; A2F0
    SEC                         ; A2F3
    SBC #$08                    ; A2F4
    STA ObjXLo,X                ; A2F6
    JSR BanditRacerHitRightEdge ; A2F9
    RTS                         ; A2FC
BanditRacerSlowDown:
; Y speed faster than -2: accel Y = +8
    LDA ObjSpeedYLo,X           ; A2FD
    BPL B011_A315               ; A300
    CMP #$FE                    ; A302
    BCS B011_A315               ; A304
    LDA #$08                    ; A306
    STA ObjAccelYFrac,X         ; A308
    LDA #$00                    ; A30B
    STA ObjAccelYLo,X           ; A30D
    LDA #$00                    ; A310
    STA ObjAccelYHi,X           ; A312
B011_A315:
    RTS                         ; A315
B011_A316:
; data region $022316-$022316 (table): bank 011 $A316: low byte of the handler word $A326 at +0 of the action record $A316 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A021 of the action table, through type table word $A001, anim-set list word $A019 and action-table list word $A01B); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A317, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A315
    .addr B011_A326             ; A316
    .byte $10,$08,$00,$00,$00,$00,$00,$FF,$00,$FF,$00,$FF,$00,$FF
B011_A326:
    JSR CheckAnimLastTick       ; A326
    BNE B011_A359               ; A329
    LDA ObjHitBy,X              ; A32B
    AND #$3F                    ; A32E
    TAY                         ; A330
    LDA ObjHitClass,Y           ; A331
    AND #$0F                    ; A334
    CMP #$03                    ; A336
    BNE B011_A342               ; A338
    LDA #$03                    ; A33A
    STA ObjAction,X             ; A33C
    JMP B011_A34F               ; A33F
B011_A342:
    CMP #$06                    ; A342
    BNE B011_A34E               ; A344
    LDA #$06                    ; A346
    STA ObjAction,X             ; A348
    JMP B011_A34F               ; A34B
B011_A34E:
    RTS                         ; A34E
B011_A34F:
    LDA ObjConvert,X            ; A34F
    AND #$8F                    ; A352
    ORA #$80                    ; A354
    STA ObjConvert,X            ; A356
B011_A359:
    RTS                         ; A359
B011_A35A:
; data region $02235A-$02235A (table): bank 011 $A35A: low byte of the handler word $A363 at +0 of the action record $A35A (type 0, ObjAnimSet high nibble 0, low nibble 0, action 3: word at $A023 of the action table, through type table word $A001, anim-set list word $A019 and action-table list word $A01B); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A35B, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A359
    .addr B011_A363             ; A35A
    .byte $10,$01,$00,$00,$00,$00,$FF
B011_A363:
    LDA #$08                    ; A363
    STA ObjHitLeft,X            ; A365
    STA ObjHitRight,X           ; A368
    LDA #$10                    ; A36B
    STA ObjHitTop,X             ; A36D
    STA ObjHitBottom,X          ; A370
    LDA ObjHitBy,X              ; A373
    AND #$3F                    ; A376
    EOR FrameCount              ; A378
    AND #$01                    ; A37A
    BNE B011_A384               ; A37C
    JSR BanditRacerResumeWhenClear; A37E
    JSR BanditRacerMoveAwayFromPartner; A381
B011_A384:
    RTS                         ; A384
BanditRacerResumeWhenClear:
; not touching ($04F0 bit 6 clear) and the left, centre and right points all on collision types 1-7 without bit 7: action 0; else BanditRacerSeparateFromPartner
    LDA ObjHitBy,X              ; A385
    AND #$40                    ; A388
    BNE B011_A3D5               ; A38A
    JSR GetObjectLeftPoint      ; A38C
    JSR GetCollisionAtPoint     ; A38F
    LDA $0E                     ; A392
    AND #$80                    ; A394
    BNE B011_A3D2               ; A396
    LDA $0E                     ; A398
    AND #$07                    ; A39A
    BEQ B011_A3D2               ; A39C
    JSR GetObjectPosition       ; A39E
    JSR GetCollisionAtPoint     ; A3A1
    LDA $0E                     ; A3A4
    AND #$80                    ; A3A6
    BNE B011_A3D2               ; A3A8
    LDA $0E                     ; A3AA
    AND #$07                    ; A3AC
    BEQ B011_A3D2               ; A3AE
    JSR GetObjectRightPoint     ; A3B0
    JSR GetCollisionAtPoint     ; A3B3
    LDA $0E                     ; A3B6
    AND #$80                    ; A3B8
    BNE B011_A3D2               ; A3BA
    LDA $0E                     ; A3BC
    AND #$07                    ; A3BE
    BEQ B011_A3D2               ; A3C0
    LDA #$00                    ; A3C2
    STA ObjAction,X             ; A3C4
    LDA ObjConvert,X            ; A3C7
    AND #$8F                    ; A3CA
    ORA #$80                    ; A3CC
    STA ObjConvert,X            ; A3CE
    RTS                         ; A3D1
B011_A3D2:
    JSR BanditRacerSeparateFromPartner; A3D2
B011_A3D5:
    RTS                         ; A3D5
BanditRacerSeparateFromPartner:
; X set next to the touching object ($04F0 partner), e.g. partner X + 1
    LDA ObjHitBy,X              ; A3D6
    AND #$3F                    ; A3D9
    TAY                         ; A3DB
    LDA ObjXLo,Y                ; A3DC
    CMP ObjXLo,X                ; A3DF
    BCS B011_A3EE               ; A3E2
    LDA ObjXLo,Y                ; A3E4
    SEC                         ; A3E7
    SBC #$01                    ; A3E8
    STA ObjXLo,X                ; A3EA
    RTS                         ; A3ED
B011_A3EE:
    LDA ObjXLo,Y                ; A3EE
    CLC                         ; A3F1
    ADC #$01                    ; A3F2
    STA ObjXLo,X                ; A3F4
    RTS                         ; A3F7
BanditRacerMoveAwayFromPartner:
; X moved 1 pixel away from the touching object's X
    LDA ObjHitBy,X              ; A3F8
    AND #$3F                    ; A3FB
    TAY                         ; A3FD
    LDA ObjXLo,Y                ; A3FE
    CMP ObjXLo,X                ; A401
    BCS B011_A410               ; A404
    LDA ObjXLo,X                ; A406
    CLC                         ; A409
    ADC #$01                    ; A40A
    STA ObjXLo,X                ; A40C
    RTS                         ; A40F
B011_A410:
    LDA ObjXLo,X                ; A410
    SEC                         ; A413
    SBC #$01                    ; A414
    STA ObjXLo,X                ; A416
    RTS                         ; A419
B011_A41A:
; data region $02241A-$02241A (table): bank 011 $A41A: low byte of the handler word $A42A at +0 of the action record $A41A (type 0, ObjAnimSet high nibble 0, low nibble 0, action 4: word at $A025 of the action table, through type table word $A001, anim-set list word $A019 and action-table list word $A01B); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $02241B covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A419
    .addr B011_A42A             ; A41A
    .byte $10,$08,$00,$00,$00,$00,$00,$FF,$00,$FF,$00,$FF,$00,$FF
B011_A42A:
; data region $02242A-$022444 (code): bank 011 $A42A-$A444: handler $A42A of action record $A41A (type 0, ObjAnimSet high nibble 0, low nibble 0, action 4); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckAnimLastTick       ; A42A
    BNE B011_A444               ; A42D
    LDA ObjXLo,X                ; A42F
    STA $0601                   ; A432
    LDA #$05                    ; A435
    STA ObjAction,X             ; A437
    LDA ObjConvert,X            ; A43A
    AND #$8F                    ; A43D
    ORA #$80                    ; A43F
    STA ObjConvert,X            ; A441
B011_A444:
    RTS                         ; A444
B011_A445:
; data region $022445-$02244D (table): bank 011 $A445-$A44D: bytes of the action record $A445-$A44D (type 0, ObjAnimSet high nibble 0, low nibble 0, action 5, bank 011): +0/+1 handler $A44E (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $FF (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A44E             ; A445
    .byte $10,$01,$00,$00,$00,$00,$FF
B011_A44E:
; data region $02244E-$02246B (code): bank 011 $A44E-$A46B: handler $A44E of action record $A445 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 5); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    LDA #$08                    ; A44E
    STA ObjHitLeft,X            ; A450
    STA ObjHitRight,X           ; A453
    LDA #$10                    ; A456
    STA ObjHitTop,X             ; A458
    STA ObjHitBottom,X          ; A45B
    TXA                         ; A45E
    EOR FrameCount              ; A45F
    AND #$01                    ; A461
    BNE B011_A46B               ; A463
    JSR BanditRacerCrashSwingX  ; A465
    JSR BanditRacerCrashResumeWhenClear; A468
B011_A46B:
    RTS                         ; A46B
BanditRacerCrashSwingX:
; crash action 5 (handler $A44E, every second frame): X = start X $0601 + swing $0603 (+2 each time), or - $0603 with $0602 + 2 when $0602 = $0603 or X is $FD or more; the X = $0602 stored first is overwritten at once; dead code
; data region $02246C-$0224A9 (code): bank 011 $A46C-$A4A9: subroutine $A46C called by JSR at $A465 (in code reached from handler $A44E of action record $A445 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 5); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004))) (instructions decoded from that entry)
    LDA ObjXLo,X                ; A46C
    CMP #$02                    ; A46F
    BCC B011_A47F               ; A471
    CMP #$FD                    ; A473
    BCS B011_A493               ; A475
    LDA $0602                   ; A477
    CMP $0603                   ; A47A
    BEQ B011_A493               ; A47D
B011_A47F:
    LDA $0603                   ; A47F
    CLC                         ; A482
    ADC #$02                    ; A483
    STA $0603                   ; A485
    LDA $0601                   ; A488
    CLC                         ; A48B
    ADC $0603                   ; A48C
    STA ObjXLo,X                ; A48F
    RTS                         ; A492
B011_A493:
    LDA $0602                   ; A493
    CLC                         ; A496
    ADC #$02                    ; A497
    STA $0602                   ; A499
    STA ObjXLo,X                ; A49C
    LDA $0601                   ; A49F
    SEC                         ; A4A2
    SBC $0603                   ; A4A3
    STA ObjXLo,X                ; A4A6
    RTS                         ; A4A9
BanditRacerCrashResumeWhenClear:
; crash action 5: no collision bit 7 at the top left, top and top right points, and the left, centre and right points on types 1-7 without bit 7: action 0; dead code (BanditRacerResumeWhenClear tests the lower three only)
    JSR GetObjectTopLeftPoint   ; A4AA
    JSR GetCollisionAtPoint     ; A4AD
    LDA $0E                     ; A4B0
    AND #$80                    ; A4B2
    BNE B011_A4CE               ; A4B4
    JSR GetObjectTopPoint       ; A4B6
    JSR GetCollisionAtPoint     ; A4B9
    LDA $0E                     ; A4BC
    AND #$80                    ; A4BE
    BNE B011_A4CE               ; A4C0
    JSR GetObjectTopRightPoint  ; A4C2
    JSR GetCollisionAtPoint     ; A4C5
    LDA $0E                     ; A4C8
    AND #$80                    ; A4CA
    BEQ B011_A4D7               ; A4CC
B011_A4CE:
    LDA $0E                     ; A4CE
    AND #$07                    ; A4D0
    CMP #$01                    ; A4D2
    BNE B011_A51D               ; A4D4
    RTS                         ; A4D6
B011_A4D7:
    JSR GetObjectLeftPoint      ; A4D7
    JSR GetCollisionAtPoint     ; A4DA
    LDA $0E                     ; A4DD
    AND #$80                    ; A4DF
    BNE B011_A51D               ; A4E1
    LDA $0E                     ; A4E3
    AND #$07                    ; A4E5
    BEQ B011_A51D               ; A4E7
    JSR GetObjectPosition       ; A4E9
    JSR GetCollisionAtPoint     ; A4EC
    LDA $0E                     ; A4EF
    AND #$80                    ; A4F1
    BNE B011_A51D               ; A4F3
    LDA $0E                     ; A4F5
    AND #$07                    ; A4F7
    BEQ B011_A51D               ; A4F9
    JSR GetObjectRightPoint     ; A4FB
    JSR GetCollisionAtPoint     ; A4FE
    LDA $0E                     ; A501
    AND #$80                    ; A503
    BNE B011_A51D               ; A505
    LDA $0E                     ; A507
    AND #$07                    ; A509
    BEQ B011_A51D               ; A50B
    LDA #$00                    ; A50D
    STA ObjAction,X             ; A50F
    LDA ObjConvert,X            ; A512
    AND #$8F                    ; A515
    ORA #$80                    ; A517
    STA ObjConvert,X            ; A519
    RTS                         ; A51C
B011_A51D:
; data region $02251D-$02251D (code): bank 011 $A51D-$A51D: subroutine $A4AA called by JSR at $A468 (in code reached from handler $A44E of action record $A445 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 5); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004))) (instructions decoded from that entry)
    RTS                         ; A51D
B011_A51E:
; data region $02251E-$022526 (table): bank 011 $A51E-$A526: bytes of the action record $A51E-$A526 (type 0, ObjAnimSet high nibble 0, low nibble 0, action 6, bank 011): +0/+1 handler $A527 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $00 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A527             ; A51E
    .byte $10,$01,$00,$00,$00,$00,$00
B011_A527:
; data region $022527-$022536 (code): bank 011 $A527-$A536: handler $A527 of action record $A51E (type 0, ObjAnimSet high nibble 0, low nibble 0, action 6); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    LDA #$00                    ; A527
    STA ObjAction,X             ; A529
    LDA ObjConvert,X            ; A52C
    AND #$8F                    ; A52F
    ORA #$80                    ; A531
    STA ObjConvert,X            ; A533
    RTS                         ; A536
B011_A537:
    .addr B011_A547             ; A537
    .byte $10,$08,$00,$00,$00,$00,$00,$FF,$00,$FF,$00,$FF,$00,$FF
B011_A547:
    JSR CheckAnimLastTick       ; A547
    BNE B011_A55B               ; A54A
    LDA #$00                    ; A54C
    STA ObjAction,X             ; A54E
    LDA ObjConvert,X            ; A551
    AND #$8F                    ; A554
    ORA #$80                    ; A556
    STA ObjConvert,X            ; A558
B011_A55B:
    RTS                         ; A55B
B011_A55C:
; data region $02255C-$02255C (table): bank 011 $A55C: low byte of the handler word $A565 at +0 of the action record $A55C (type 0, ObjAnimSet high nibble 0, low nibble 0, action 8: word at $A02D of the action table, through type table word $A001, anim-set list word $A019 and action-table list word $A01B); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1), and recordings read the high byte $A55D, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A55B
    .addr B011_A565             ; A55C
    .byte $10,$01,$00,$00,$00,$00,$00
B011_A565:
    JSR BanditRacerCheckRoadEdges; A565
    TXA                         ; A568
    EOR FrameCount              ; A569
    AND #$01                    ; A56B
    BNE B011_A5AB               ; A56D
    JSR GetObjectTopLeftPoint   ; A56F
    JSR GetCollisionAtPoint     ; A572
    LDA $0E                     ; A575
    AND #$80                    ; A577
    BNE B011_A593               ; A579
    JSR GetObjectTopPoint       ; A57B
    JSR GetCollisionAtPoint     ; A57E
    LDA $0E                     ; A581
    AND #$80                    ; A583
    BNE B011_A593               ; A585
    JSR GetObjectTopRightPoint  ; A587
    JSR GetCollisionAtPoint     ; A58A
    LDA $0E                     ; A58D
    AND #$80                    ; A58F
    BEQ B011_A5AB               ; A591
B011_A593:
    LDA $0E                     ; A593
    AND #$07                    ; A595
    CMP #$01                    ; A597
    BNE B011_A5AB               ; A599
    LDA #$04                    ; A59B
    STA ObjAction,X             ; A59D
    LDA ObjConvert,X            ; A5A0
    AND #$8F                    ; A5A3
    ORA #$80                    ; A5A5
    STA ObjConvert,X            ; A5A7
    RTS                         ; A5AA
B011_A5AB:
    JSR StopObjectX             ; A5AB
    LDA ObjSpeedYFrac,X         ; A5AE
    ORA ObjSpeedYLo,X           ; A5B1
    BEQ B011_A5D6               ; A5B4
    LDA $06DA                   ; A5B6
    STA ObjAccelYFrac,X         ; A5B9
    LDA #$00                    ; A5BC
    STA ObjAccelYLo,X           ; A5BE
    LDA #$00                    ; A5C1
    STA ObjAccelYHi,X           ; A5C3
    LDA ObjSpeedYLo,X           ; A5C6
    CMP #$FF                    ; A5C9
    BNE B011_A5DC               ; A5CB
    LDA ObjSpeedYFrac,X         ; A5CD
    CLC                         ; A5D0
    ADC $06DA                   ; A5D1
    BCC B011_A5DC               ; A5D4
B011_A5D6:
    JSR ClearObjectAccelY       ; A5D6
    JSR StopObjectY             ; A5D9
B011_A5DC:
    RTS                         ; A5DC
B011_A5DD:
; data region $0225DD-$0225DD (table): bank 011 $A5DD: low byte of word 0 ($A5DF) of the anim-set list $A5DD of type 1 (type table word at $A003, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A5DE, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A5DC
    .addr B011_A5DF             ; A5DD
B011_A5DF:
    .addr B011_A5E1             ; A5DF
B011_A5E1:
; data region $0225E1-$0225E2 (table): bank 011 $A5E1-$A5E2: entry 0 ($A5E1) of the action table $A5E1 (type 1, ObjAnimSet high nibble 0, low nibble 0, bank 011): pointer $A5EB to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B011_A5EB             ; A5E1
    .addr B011_A5F5             ; A5E3
    .addr B011_A6BE             ; A5E5
    .addr B011_A702             ; A5E7
    .addr B011_A746             ; A5E9
B011_A5EB:
; data region $0225EB-$0225F3 (table): bank 011 $A5EB-$A5F3: bytes of the action record $A5EB-$A5F3 (type 1, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 011): +0/+1 handler $A5F4 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $01 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A5F4             ; A5EB
    .byte $10,$01,$00,$00,$00,$00,$01
B011_A5F4:
; data region $0225F4-$0225F4 (code): bank 011 $A5F4-$A5F4: handler $A5F4 of action record $A5EB (type 1, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    RTS                         ; A5F4
B011_A5F5:
    .addr B011_A5FE             ; A5F5
    .byte $10,$01,$00,$FF,$00,$00,$01
B011_A5FE:
    JSR CheckCarNearPlayer      ; A5FE
    TXA                         ; A601
    EOR FrameCount              ; A602
    AND #$01                    ; A604
    BNE B011_A67B               ; A606
    JSR GetObjectTopLeftPoint   ; A608
    JSR GetCollisionAtPoint     ; A60B
    LDA $0E                     ; A60E
    AND #$80                    ; A610
    BNE B011_A62C               ; A612
    JSR GetObjectTopPoint       ; A614
    JSR GetCollisionAtPoint     ; A617
    LDA $0E                     ; A61A
    AND #$80                    ; A61C
    BNE B011_A62C               ; A61E
    JSR GetObjectTopRightPoint  ; A620
    JSR GetCollisionAtPoint     ; A623
    LDA $0E                     ; A626
    AND #$80                    ; A628
    BEQ B011_A646               ; A62A
B011_A62C:
    LDA $0E                     ; A62C
    AND #$07                    ; A62E
    CMP #$01                    ; A630
    BNE B011_A646               ; A632
    LDA #$04                    ; A634
    STA ObjAction,X             ; A636
    LDA ObjConvert,X            ; A639
    AND #$8F                    ; A63C
    ORA #$80                    ; A63E
    STA ObjConvert,X            ; A640
    JSR PlaySfx4                ; A643
B011_A646:
    JSR GetObjectPosition       ; A646
    JSR GetCollisionAtPoint     ; A649
    LDA $0E                     ; A64C
    AND #$07                    ; A64E
    CMP #$03                    ; A650
    BNE B011_A664               ; A652
    LDA #$02                    ; A654
    STA ObjAction,X             ; A656
    LDA ObjConvert,X            ; A659
    AND #$8F                    ; A65C
    ORA #$80                    ; A65E
    STA ObjConvert,X            ; A660
    RTS                         ; A663
B011_A664:
    LDA $0E                     ; A664
    AND #$07                    ; A666
    CMP #$04                    ; A668
    BNE B011_A67B               ; A66A
    LDA #$03                    ; A66C
    STA ObjAction,X             ; A66E
    LDA ObjConvert,X            ; A671
    AND #$8F                    ; A674
    ORA #$80                    ; A676
    STA ObjConvert,X            ; A678
B011_A67B:
    JSR BanditRacerCheckPlayerContact; A67B
    RTS                         ; A67E
BanditRacerCheckPlayerContact:
; touching ($04F0 bit 6) an object of class 1 ($04E8, the player) whose action is not 7: PlaySfx4, player action 7, own action 4
    LDA ObjHitBy,X              ; A67F
    AND #$40                    ; A682
    BEQ B011_A6BD               ; A684
    LDA ObjHitBy,X              ; A686
    AND #$3F                    ; A689
    TAY                         ; A68B
    LDA ObjHitClass,Y           ; A68C
    AND #$0F                    ; A68F
    CMP #$01                    ; A691
    BNE B011_A6BD               ; A693
    LDA ObjAction,Y             ; A695
    CMP #$07                    ; A698
    BEQ B011_A6BD               ; A69A
    JSR PlaySfx4                ; A69C
    LDA #$07                    ; A69F
    STA ObjAction,Y             ; A6A1
    LDA ObjConvert,Y            ; A6A4
    AND #$8F                    ; A6A7
    ORA #$80                    ; A6A9
    STA ObjConvert,Y            ; A6AB
    LDA #$04                    ; A6AE
    STA ObjAction,X             ; A6B0
    LDA ObjConvert,X            ; A6B3
    AND #$8F                    ; A6B6
    ORA #$80                    ; A6B8
    STA ObjConvert,X            ; A6BA
B011_A6BD:
    RTS                         ; A6BD
B011_A6BE:
; data region $0226BE-$0226BE (table): bank 011 $A6BE: low byte of the handler word $A6C7 at +0 of the action record $A6BE (type 1, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A5E5 of the action table, through type table word $A003, anim-set list word $A5DD and action-table list word $A5DF); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $0226BF covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A6BD
    .addr B011_A6C7             ; A6BE
    .byte $10,$01,$00,$FF,$80,$00,$01
B011_A6C7:
; data region $0226C7-$0226E6 (code): bank 011 $A6C7-$A6E6: handler $A6C7 of action record $A6BE (type 1, ObjAnimSet high nibble 0, low nibble 0, action 2); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckCarNearPlayer      ; A6C7
    JSR GetObjectPosition       ; A6CA
    JSR GetCollisionAtPoint     ; A6CD
    LDA $0E                     ; A6D0
    AND #$07                    ; A6D2
    CMP #$02                    ; A6D4
    BNE B011_A6E7               ; A6D6
    LDA #$01                    ; A6D8
    STA ObjAction,X             ; A6DA
    LDA ObjConvert,X            ; A6DD
    AND #$8F                    ; A6E0
    ORA #$80                    ; A6E2
    STA ObjConvert,X            ; A6E4
B011_A6E7:
    LDA $0E                     ; A6E7
    AND #$07                    ; A6E9
    CMP #$04                    ; A6EB
    BNE B011_A6FE               ; A6ED
    LDA #$03                    ; A6EF
    STA ObjAction,X             ; A6F1
    LDA ObjConvert,X            ; A6F4
    AND #$8F                    ; A6F7
    ORA #$80                    ; A6F9
    STA ObjConvert,X            ; A6FB
B011_A6FE:
    JSR BanditRacerCheckPlayerContact; A6FE
    RTS                         ; A701
B011_A702:
; data region $022702-$02270A (table): bank 011 $A702-$A70A: bytes of the action record $A702-$A70A (type 1, ObjAnimSet high nibble 0, low nibble 0, action 3, bank 011): +0/+1 handler $A70B (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $01 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A70B             ; A702
    .byte $10,$01,$00,$FF,$80,$FF,$01
B011_A70B:
; data region $02270B-$022745 (code): bank 011 $A70B-$A745: handler $A70B of action record $A702 (type 1, ObjAnimSet high nibble 0, low nibble 0, action 3); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckCarNearPlayer      ; A70B
    JSR GetObjectPosition       ; A70E
    JSR GetCollisionAtPoint     ; A711
    LDA $0E                     ; A714
    AND #$07                    ; A716
    CMP #$02                    ; A718
    BNE B011_A72B               ; A71A
    LDA #$01                    ; A71C
    STA ObjAction,X             ; A71E
    LDA ObjConvert,X            ; A721
    AND #$8F                    ; A724
    ORA #$80                    ; A726
    STA ObjConvert,X            ; A728
B011_A72B:
    LDA $0E                     ; A72B
    AND #$07                    ; A72D
    CMP #$03                    ; A72F
    BNE B011_A742               ; A731
    LDA #$02                    ; A733
    STA ObjAction,X             ; A735
    LDA ObjConvert,X            ; A738
    AND #$8F                    ; A73B
    ORA #$80                    ; A73D
    STA ObjConvert,X            ; A73F
B011_A742:
    JSR BanditRacerCheckPlayerContact; A742
    RTS                         ; A745
B011_A746:
; data region $022746-$022746 (table): first byte of a data block right after an RTS: the word at file $0225E9 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B011_A756             ; A746
    .byte $10,$08,$00,$00,$00,$00,$01,$FF,$01,$FF,$01,$FF,$01,$FF
B011_A756:
    JSR CheckAnimLastTick       ; A756
    BNE B011_A75E               ; A759
    JSR ClearObject             ; A75B
B011_A75E:
    RTS                         ; A75E
B011_A75F:
; data region $02275F-$02275F (table): bank 011 $A75F: low byte of word 0 ($A761) of the anim-set list $A75F of type 2 (type table word at $A005, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A760, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A75E
    .addr B011_A761             ; A75F
B011_A761:
    .addr B011_A763             ; A761
B011_A763:
    .addr B011_A765             ; A763
B011_A765:
    .addr B011_A76E             ; A765
    .byte $10,$01,$00,$00,$00,$00,$02
B011_A76E:
    LDA ObjHitBy,X              ; A76E
    AND #$40                    ; A771
    BNE B011_A778               ; A773
    JMP B011_A7D8               ; A775
B011_A778:
    LDA ObjHitBy,X              ; A778
    AND #$3F                    ; A77B
    TAY                         ; A77D
    LDA ObjHitClass,Y           ; A77E
    AND #$0F                    ; A781
    CMP #$01                    ; A783
    BNE B011_A7A1               ; A785
    LDA ObjAction,Y             ; A787
    CMP #$01                    ; A78A
    BNE B011_A7A0               ; A78C
    JSR PlaySfx4                ; A78E
    LDA #$02                    ; A791
    STA ObjAction,Y             ; A793
    LDA ObjConvert,Y            ; A796
    AND #$8F                    ; A799
    ORA #$80                    ; A79B
    STA ObjConvert,Y            ; A79D
B011_A7A0:
    RTS                         ; A7A0
B011_A7A1:
    CMP #$02                    ; A7A1
    BNE B011_A7C4               ; A7A3
    LDA ObjAction,Y             ; A7A5
    CMP #$04                    ; A7A8
    BEQ B011_A7A0               ; A7AA
    JSR PlaySfx4                ; A7AC
    LDA #$04                    ; A7AF
    STA ObjAction,Y             ; A7B1
    LDA #$00                    ; A7B4
    STA ObjHitClass,Y           ; A7B6
    LDA ObjConvert,Y            ; A7B9
    AND #$8F                    ; A7BC
    ORA #$80                    ; A7BE
    STA ObjConvert,Y            ; A7C0
    RTS                         ; A7C3
B011_A7C4:
    CMP #$06                    ; A7C4
    BNE B011_A7D8               ; A7C6
    LDA #$03                    ; A7C8
    STA ObjAction,Y             ; A7CA
    LDA ObjConvert,Y            ; A7CD
    AND #$8F                    ; A7D0
    ORA #$80                    ; A7D2
    STA ObjConvert,Y            ; A7D4
    RTS                         ; A7D7
B011_A7D8:
    RTS                         ; A7D8
B011_A7D9:
; data region $0227D9-$0227D9 (table): bank 011 $A7D9: low byte of word 0 ($A7DB) of the anim-set list $A7D9 of type 3 (type table word at $A007, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A7DA, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A7D8
    .addr B011_A7DB             ; A7D9
B011_A7DB:
    .addr B011_A7DD             ; A7DB
B011_A7DD:
    .addr B011_A7E1             ; A7DD
    .addr B011_A83B             ; A7DF
B011_A7E1:
    .addr B011_A7EA             ; A7E1
    .byte $10,$01,$00,$00,$00,$00,$03
B011_A7EA:
    LDA ObjHitBy,X              ; A7EA
    AND #$40                    ; A7ED
    BNE B011_A7F4               ; A7EF
    JMP B011_A820               ; A7F1
B011_A7F4:
    LDA ObjHitBy,X              ; A7F4
    AND #$3F                    ; A7F7
    TAY                         ; A7F9
    LDA ObjHitClass,Y           ; A7FA
    AND #$0F                    ; A7FD
    CMP #$01                    ; A7FF
    BNE B011_A820               ; A801
    LDA ObjAction,Y             ; A803
    CMP #$01                    ; A806
    BNE B011_A81F               ; A808
    JSR PlaySfx5                ; A80A
    LDA #$01                    ; A80D
    STA ObjAction,X             ; A80F
    LDA ObjConvert,X            ; A812
    AND #$8F                    ; A815
    ORA #$80                    ; A817
    STA ObjConvert,X            ; A819
    JSR BanditRacerAddFuelTen   ; A81C
B011_A81F:
    RTS                         ; A81F
B011_A820:
    RTS                         ; A820
BanditRacerAddFuelTen:
; fuel tens digit $0609 + 1; at 9 the fuel is set to 99 ($0608 = $0609 = 9)
    LDA $0609                   ; A821
    CMP #$09                    ; A824
    BEQ B011_A832               ; A826
    LDA $0609                   ; A828
    CLC                         ; A82B
    ADC #$01                    ; A82C
    STA $0609                   ; A82E
    RTS                         ; A831
B011_A832:
    LDA #$09                    ; A832
    STA $0608                   ; A834
    STA $0609                   ; A837
    RTS                         ; A83A
B011_A83B:
    .addr B011_A844             ; A83B
    .byte $10,$01,$00,$00,$00,$00
; data region $022843-$022843 (table): bank 011 $A843-$A843: bytes of the action record $A83B-$A843 (type 3, ObjAnimSet high nibble 0, low nibble 0, action 1, bank 011): +0/+1 handler $A844 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $FF (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .byte $FF
B011_A844:
    JSR ClearObject             ; A844
    RTS                         ; A847
B011_A848:
; data region $022848-$022848 (table): bank 011 $A848: low byte of word 0 ($A84A) of the anim-set list $A848 of type 4 (type table word at $A009, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A849, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A847
    .addr B011_A84A             ; A848
B011_A84A:
    .addr B011_A84C             ; A84A
B011_A84C:
    .addr B011_A850             ; A84C
    .addr B011_A8E4             ; A84E
B011_A850:
    .addr B011_A859             ; A850
    .byte $10,$01,$00,$00,$00,$00,$04
B011_A859:
    LDA ObjHitBy,X              ; A859
    AND #$40                    ; A85C
    BNE B011_A863               ; A85E
    JMP B011_A88F               ; A860
B011_A863:
    LDA ObjHitBy,X              ; A863
    AND #$3F                    ; A866
    TAY                         ; A868
    LDA ObjHitClass,Y           ; A869
    AND #$0F                    ; A86C
    CMP #$01                    ; A86E
    BNE B011_A88F               ; A870
    LDA ObjAction,Y             ; A872
    CMP #$01                    ; A875
    BNE B011_A88E               ; A877
    JSR PlaySfx5                ; A879
    LDA #$01                    ; A87C
    STA ObjAction,X             ; A87E
    LDA ObjConvert,X            ; A881
    AND #$8F                    ; A884
    ORA #$80                    ; A886
    STA ObjConvert,X            ; A888
    JSR BanditRacerAddScoreDigit2; A88B
B011_A88E:
    RTS                         ; A88E
B011_A88F:
    RTS                         ; A88F
BanditRacerAddScoreDigit2:
; score digit $060D + 1 with decimal carry into $060E-$0610 (stops when $0610 is 9)
    LDA $060D                   ; A890
    CMP #$09                    ; A893
    BEQ B011_A8A1               ; A895
    LDA $060D                   ; A897
    CLC                         ; A89A
    ADC #$01                    ; A89B
    STA $060D                   ; A89D
    RTS                         ; A8A0
B011_A8A1:
    LDA #$00                    ; A8A1
    STA $060D                   ; A8A3
    LDA $060E                   ; A8A6
    CMP #$09                    ; A8A9
    BEQ B011_A8B7               ; A8AB
    LDA $060E                   ; A8AD
    CLC                         ; A8B0
    ADC #$01                    ; A8B1
    STA $060E                   ; A8B3
    RTS                         ; A8B6
B011_A8B7:
    LDA #$00                    ; A8B7
    STA $060E                   ; A8B9
    LDA $060F                   ; A8BC
    CMP #$09                    ; A8BF
    BEQ B011_A8CD               ; A8C1
    LDA $060F                   ; A8C3
    CLC                         ; A8C6
    ADC #$01                    ; A8C7
    STA $060F                   ; A8C9
    RTS                         ; A8CC
B011_A8CD:
    LDA #$00                    ; A8CD
    STA $060F                   ; A8CF
    LDA $0610                   ; A8D2
    CMP #$09                    ; A8D5
    BEQ B011_A8E3               ; A8D7
    LDA $0610                   ; A8D9
    CLC                         ; A8DC
    ADC #$01                    ; A8DD
    STA $0610                   ; A8DF
    RTS                         ; A8E2
B011_A8E3:
    RTS                         ; A8E3
B011_A8E4:
    .addr B011_A8ED             ; A8E4
    .byte $10,$01,$00,$00,$00,$00
; data region $0228EC-$0228EC (table): bank 011 $A8EC-$A8EC: bytes of the action record $A8E4-$A8EC (type 4, ObjAnimSet high nibble 0, low nibble 0, action 1, bank 011): +0/+1 handler $A8ED (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $FF (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .byte $FF
B011_A8ED:
    JSR ClearObject             ; A8ED
    RTS                         ; A8F0
B011_A8F1:
; data region $0228F1-$0228F1 (table): bank 011 $A8F1: low byte of word 0 ($A8F3) of the anim-set list $A8F1 of type 5 (type table word at $A00B, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1), and recordings read the high byte $A8F2, so this byte is read in the same pass; its own CPU-read flag is the discarded read after the RTS at $A8F0
    .addr B011_A8F3             ; A8F1
B011_A8F3:
    .addr B011_A8F5             ; A8F3
B011_A8F5:
; data region $0228F5-$0228F6 (table): bank 011 $A8F5-$A8F6: entry 0 ($A8F5) of the action table $A8F5 (type 5, ObjAnimSet high nibble 0, low nibble 0, bank 011): pointer $A8FF to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B011_A8FF             ; A8F5
    .addr B011_A909             ; A8F7
    .addr B011_A993             ; A8F9
    .addr B011_A9D7             ; A8FB
    .addr B011_AA1B             ; A8FD
B011_A8FF:
; data region $0228FF-$022907 (table): bank 011 $A8FF-$A907: bytes of the action record $A8FF-$A907 (type 5, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 011): +0/+1 handler $A908 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $05 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A908             ; A8FF
    .byte $10,$01,$00,$00,$00,$00,$05
B011_A908:
; data region $022908-$022908 (code): bank 011 $A908-$A908: handler $A908 of action record $A8FF (type 5, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    RTS                         ; A908
B011_A909:
    .addr B011_A912             ; A909
    .byte $10,$01,$00,$FF,$00,$00,$05
B011_A912:
    JSR CheckCarNearPlayer      ; A912
    TXA                         ; A915
    EOR FrameCount              ; A916
    AND #$01                    ; A918
    BNE B011_A98F               ; A91A
    JSR GetObjectTopLeftPoint   ; A91C
    JSR GetCollisionAtPoint     ; A91F
    LDA $0E                     ; A922
    AND #$80                    ; A924
    BNE B011_A940               ; A926
    JSR GetObjectTopPoint       ; A928
    JSR GetCollisionAtPoint     ; A92B
    LDA $0E                     ; A92E
    AND #$80                    ; A930
    BNE B011_A940               ; A932
    JSR GetObjectTopRightPoint  ; A934
    JSR GetCollisionAtPoint     ; A937
    LDA $0E                     ; A93A
    AND #$80                    ; A93C
    BEQ B011_A95A               ; A93E
B011_A940:
    LDA $0E                     ; A940
    AND #$07                    ; A942
    CMP #$01                    ; A944
    BNE B011_A95A               ; A946
    LDA #$04                    ; A948
    STA ObjAction,X             ; A94A
    LDA ObjConvert,X            ; A94D
    AND #$8F                    ; A950
    ORA #$80                    ; A952
    STA ObjConvert,X            ; A954
    JSR PlaySfx4                ; A957
B011_A95A:
    JSR GetObjectPosition       ; A95A
    JSR GetCollisionAtPoint     ; A95D
    LDA $0E                     ; A960
    AND #$07                    ; A962
    CMP #$03                    ; A964
    BNE B011_A978               ; A966
    LDA #$02                    ; A968
    STA ObjAction,X             ; A96A
    LDA ObjConvert,X            ; A96D
    AND #$8F                    ; A970
    ORA #$80                    ; A972
    STA ObjConvert,X            ; A974
    RTS                         ; A977
B011_A978:
    LDA $0E                     ; A978
    AND #$07                    ; A97A
    CMP #$04                    ; A97C
    BNE B011_A98F               ; A97E
    LDA #$03                    ; A980
    STA ObjAction,X             ; A982
    LDA ObjConvert,X            ; A985
    AND #$8F                    ; A988
    ORA #$80                    ; A98A
    STA ObjConvert,X            ; A98C
B011_A98F:
    JSR BanditRacerCheckPlayerContact; A98F
    RTS                         ; A992
B011_A993:
; data region $022993-$022993 (table): bank 011 $A993: low byte of the handler word $A99C at +0 of the action record $A993 (type 5, ObjAnimSet high nibble 0, low nibble 0, action 2: word at $A8F9 of the action table, through type table word $A00B, anim-set list word $A8F1 and action-table list word $A8F3); EVTCVTFun copies the handler to ObjHandlerLo/Hi with LDA ($04),Y at $E734 (Y = 0) and $E73A (Y = 1); no recording sets up this action, and the line at $022994 covers the rest of the record by the same pointer chain; its own CPU-read flag is the discarded read after the RTS at $A992
    .addr B011_A99C             ; A993
    .byte $10,$01,$00,$FF,$80,$00,$05
B011_A99C:
; data region $02299C-$0229BB (code): bank 011 $A99C-$A9BB: handler $A99C of action record $A993 (type 5, ObjAnimSet high nibble 0, low nibble 0, action 2); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckCarNearPlayer      ; A99C
    JSR GetObjectPosition       ; A99F
    JSR GetCollisionAtPoint     ; A9A2
    LDA $0E                     ; A9A5
    AND #$07                    ; A9A7
    CMP #$02                    ; A9A9
    BNE B011_A9BC               ; A9AB
    LDA #$01                    ; A9AD
    STA ObjAction,X             ; A9AF
    LDA ObjConvert,X            ; A9B2
    AND #$8F                    ; A9B5
    ORA #$80                    ; A9B7
    STA ObjConvert,X            ; A9B9
B011_A9BC:
    LDA $0E                     ; A9BC
    AND #$07                    ; A9BE
    CMP #$04                    ; A9C0
    BNE B011_A9D3               ; A9C2
    LDA #$03                    ; A9C4
    STA ObjAction,X             ; A9C6
    LDA ObjConvert,X            ; A9C9
    AND #$8F                    ; A9CC
    ORA #$80                    ; A9CE
    STA ObjConvert,X            ; A9D0
B011_A9D3:
    JSR BanditRacerCheckPlayerContact; A9D3
    RTS                         ; A9D6
B011_A9D7:
; data region $0229D7-$0229DF (table): bank 011 $A9D7-$A9DF: bytes of the action record $A9D7-$A9DF (type 5, ObjAnimSet high nibble 0, low nibble 0, action 3, bank 011): +0/+1 handler $A9E0 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $10, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $05 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_A9E0             ; A9D7
    .byte $10,$01,$00,$FF,$80,$FF,$05
B011_A9E0:
; data region $0229E0-$022A1A (code): bank 011 $A9E0-$AA1A: handler $A9E0 of action record $A9D7 (type 5, ObjAnimSet high nibble 0, low nibble 0, action 3); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckCarNearPlayer      ; A9E0
    JSR GetObjectPosition       ; A9E3
    JSR GetCollisionAtPoint     ; A9E6
    LDA $0E                     ; A9E9
    AND #$07                    ; A9EB
    CMP #$02                    ; A9ED
    BNE B011_AA00               ; A9EF
    LDA #$01                    ; A9F1
    STA ObjAction,X             ; A9F3
    LDA ObjConvert,X            ; A9F6
    AND #$8F                    ; A9F9
    ORA #$80                    ; A9FB
    STA ObjConvert,X            ; A9FD
B011_AA00:
    LDA $0E                     ; AA00
    AND #$07                    ; AA02
    CMP #$03                    ; AA04
    BNE B011_AA17               ; AA06
    LDA #$02                    ; AA08
    STA ObjAction,X             ; AA0A
    LDA ObjConvert,X            ; AA0D
    AND #$8F                    ; AA10
    ORA #$80                    ; AA12
    STA ObjConvert,X            ; AA14
B011_AA17:
    JSR BanditRacerCheckPlayerContact; AA17
    RTS                         ; AA1A
B011_AA1B:
; data region $022A1B-$022A1B (table): first byte of a data block right after an RTS: the word at file $0228FD points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B011_AA2B             ; AA1B
    .byte $10,$08,$00,$00,$00,$00,$05,$FF,$05,$FF,$05,$FF,$05,$FF
B011_AA2B:
    JSR CheckAnimLastTick       ; AA2B
    BNE B011_AA33               ; AA2E
    JSR ClearObject             ; AA30
B011_AA33:
    RTS                         ; AA33
B011_AA34:
; data region $022A34-$022A34 (table): bank 011 $AA34: low byte of word 0 ($AA36) of the anim-set list $AA34 of type 6 (type table word at $A00D, LDA SubGameObjectTypes,Y at $E6D7 with Y = 2 * ObjType); EVTCVTFun reads the word at the list + (ObjAnimSet & $F0) / 8 with LDA ($02),Y at $E702 (Y = 0) and $E707 (Y = 1); no recording sets up this type, and the line at $022A35 covers the high byte by the same pointer; its own CPU-read flag is the discarded read after the RTS at $AA33
    .addr B011_AA36             ; AA34
B011_AA36:
; data region $022A36-$022A37 (table): bank 011 $AA36-$AA37: word 0 ($AA36) of the action-table list $AA36 (type 6, ObjAnimSet high nibble 0, bank 011): pointer $AA38 to an action table, read by EVTCVTFun $E712 at the list + 2 * (ObjAnimSet & $0F)
    .addr B011_AA38             ; AA36
B011_AA38:
; data region $022A38-$022A39 (table): bank 011 $AA38-$AA39: entry 0 ($AA38) of the action table $AA38 (type 6, ObjAnimSet high nibble 0, low nibble 0, bank 011): pointer $AA3A to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B011_AA3A             ; AA38
B011_AA3A:
; data region $022A3A-$022A45 (table): bank 011 $AA3A-$AA45: bytes of the action record $AA3A-$AA45 (type 6, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 011): +0/+1 handler $AA46 (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $60, +3 frame count 4 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 4 frame numbers $07,$07,$07,$07 (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_AA46             ; AA3A
    .byte $60,$04,$00,$00,$00,$00,$07,$07,$07,$07
B011_AA46:
; data region $022A46-$022A6A (code): bank 011 $AA46-$AA6A: handler $AA46 of action record $AA3A (type 6, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)) (instructions decoded from that entry)
    JSR CheckAnimLastTick       ; AA46
    BNE B011_AA58               ; AA49
    TXA                         ; AA4B
    PHA                         ; AA4C
    JSR ClearAllObjects         ; AA4D
    LDA #$01                    ; AA50
    STA $0606                   ; AA52
    PLA                         ; AA55
    TAX                         ; AA56
    RTS                         ; AA57
B011_AA58:
    LDA ObjMoveMask,X           ; AA58
    ORA #$80                    ; AA5B
    STA ObjMoveMask,X           ; AA5D
    LDA #$A0                    ; AA60
    STA ObjDispY,X              ; AA62
    LDA #$50                    ; AA65
    STA ObjDispX,X              ; AA67
    RTS                         ; AA6A
; data region $022A6B-$022A6B (unused): bank 011 $AA6B-$AA6B: a second RTS directly after the RTS at $AA6A that ends the action handler $AA46 (Bandit Racer object type at $AA34, action record $AA3A): no branch, jump or data word in bank 011 or the fixed banks targets $AA6B
    .byte $60
B011_AA6C:
    .addr B011_AA6E             ; AA6C
B011_AA6E:
    .addr B011_AA70             ; AA6E
B011_AA70:
    .addr B011_AA72             ; AA70
B011_AA72:
    .addr B011_AA7E             ; AA72
    .byte $60,$04,$00,$00,$00,$00,$08,$09,$0A,$0B
B011_AA7E:
    JSR CheckAnimLastTick       ; AA7E
    BNE B011_AAA2               ; AA81
    LDA #$42                    ; AA83
    JSR SetStateMajor           ; AA85
    LDA #$FC                    ; AA88
    STA $06D7                   ; AA8A
    LDA #$FE                    ; AA8D
    STA $06D8                   ; AA8F
    LDA #$80                    ; AA92
    STA $06D9                   ; AA94
    LDA #$10                    ; AA97
    STA $06DA                   ; AA99
    LDA #$04                    ; AA9C
    STA $06DB                   ; AA9E
    RTS                         ; AAA1
B011_AAA2:
    LDA ObjAnimTick,X           ; AAA2
    BNE B011_AAB5               ; AAA5
    LDA ObjAnimFrame,X          ; AAA7
    CLC                         ; AAAA
    ADC #$01                    ; AAAB
    CMP ObjAnimFrames,X         ; AAAD
    BEQ B011_AAB5               ; AAB0
    JSR PlaySfx3                ; AAB2
B011_AAB5:
    LDA ObjMoveMask,X           ; AAB5
    ORA #$80                    ; AAB8
    STA ObjMoveMask,X           ; AABA
    JSR BanditRacerPlaceCountdown; AABD
    RTS                         ; AAC0
BanditRacerPlaceCountdown:
; jump table on stage $0604: screen position $0448/$0450 of the count-down object
    LDA $0604                   ; AAC1
    JSR JumpTableA              ; AAC4
    .word BanditRacerCountdownPosStage0; AAC7
; data region $022AC9-$022ACA (table): bank 011 $AAC9-$AACA: entry 1 ($AADC) of the jump table after JSR JumpTableA $E1A0 at $AAC4 (in code reached from handler $AA7E of action record $AA72 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCountdownPosStage1; AAC9
; data region $022ACB-$022ACC (table): bank 011 $AACB-$AACC: entry 2 ($AAE7) of the jump table after JSR JumpTableA $E1A0 at $AAC4 (in code reached from handler $AA7E of action record $AA72 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCountdownPosStage2; AACB
; data region $022ACD-$022ACE (table): bank 011 $AACD-$AACE: entry 3 ($AAF2) of the jump table after JSR JumpTableA $E1A0 at $AAC4 (in code reached from handler $AA7E of action record $AA72 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCountdownPosStage3; AACD
; data region $022ACF-$022AD0 (table): bank 011 $AACF-$AAD0: entry 4 ($AAFD) of the jump table after JSR JumpTableA $E1A0 at $AAC4 (in code reached from handler $AA7E of action record $AA72 (type 7, ObjAnimSet high nibble 0, low nibble 0, action 0); EVTRunFun $E79A jumps to it through ObjHandlerLo/Hi (JMP ($0004)))
    .word BanditRacerCountdownPosStage4; AACF
BanditRacerCountdownPosStage0:
; jump-table entry: screen Y $40, X $50
    LDA #$40                    ; AAD1
    STA ObjDispY,X              ; AAD3
    LDA #$50                    ; AAD6
    STA ObjDispX,X              ; AAD8
    RTS                         ; AADB
BanditRacerCountdownPosStage1:
; jump-table entry: screen Y $40, X $50
    LDA #$40                    ; AADC
    STA ObjDispY,X              ; AADE
    LDA #$50                    ; AAE1
    STA ObjDispX,X              ; AAE3
    RTS                         ; AAE6
BanditRacerCountdownPosStage2:
; jump-table entry: screen Y $40, X $50
    LDA #$40                    ; AAE7
    STA ObjDispY,X              ; AAE9
    LDA #$50                    ; AAEC
    STA ObjDispX,X              ; AAEE
    RTS                         ; AAF1
BanditRacerCountdownPosStage3:
; jump-table entry: screen Y $40, X $50
    LDA #$40                    ; AAF2
    STA ObjDispY,X              ; AAF4
    LDA #$50                    ; AAF7
    STA ObjDispX,X              ; AAF9
    RTS                         ; AAFC
BanditRacerCountdownPosStage4:
; jump-table entry: screen Y $40, X $80
    LDA #$40                    ; AAFD
    STA ObjDispY,X              ; AAFF
    LDA #$80                    ; AB02
    STA ObjDispX,X              ; AB04
    RTS                         ; AB07
B011_AB08:
    .addr B011_AB0A             ; AB08
B011_AB0A:
    .addr B011_AB0C             ; AB0A
B011_AB0C:
    .addr B011_AB0E             ; AB0C
B011_AB0E:
    .addr B011_AB1A             ; AB0E
    .byte $60,$04,$00,$00,$00,$00,$06,$06,$06,$06
B011_AB1A:
    JSR CheckAnimLastTick       ; AB1A
    BNE B011_AB2C               ; AB1D
    TXA                         ; AB1F
    PHA                         ; AB20
    JSR ClearAllObjects         ; AB21
    LDA #$04                    ; AB24
    STA $0611                   ; AB26
    PLA                         ; AB29
    TAX                         ; AB2A
    RTS                         ; AB2B
B011_AB2C:
    LDA ObjMoveMask,X           ; AB2C
    ORA #$80                    ; AB2F
    STA ObjMoveMask,X           ; AB31
    LDA #$40                    ; AB34
    STA ObjDispY,X              ; AB36
    LDA #$80                    ; AB39
    STA ObjDispX,X              ; AB3B
    RTS                         ; AB3E
; data region $022B3F-$022B3F (unused): bank 011 $AB3F: a second RTS ($60) after the RTS at $AB3E, in front of type 9's anim-set list $AB40: no JSR/JMP operand, data word or lo/hi immediate pair in bank 011 or the fixed banks gives $AB3F and code cannot run into it past the RTS at $AB3E; certain: it is never reached; inferred: a leftover byte of the routine before it
    .byte $60
B011_AB40:
; data region $022B40-$022B41 (table): bank 011 $AB40-$AB41: word 0 ($AB40) of the anim-set list $AB40 of type 9 (bank 011): pointer $AB42, read by EVTCVTFun $E702 at the list + (ObjAnimSet & $F0) / 8
    .addr B011_AB42             ; AB40
B011_AB42:
; data region $022B42-$022B43 (table): bank 011 $AB42-$AB43: word 0 ($AB42) of the action-table list $AB42 (type 9, ObjAnimSet high nibble 0, bank 011): pointer $AB44 to an action table, read by EVTCVTFun $E712 at the list + 2 * (ObjAnimSet & $0F)
    .addr B011_AB44             ; AB42
B011_AB44:
; data region $022B44-$022B45 (table): bank 011 $AB44-$AB45: entry 0 ($AB44) of the action table $AB44 (type 9, ObjAnimSet high nibble 0, low nibble 0, bank 011): pointer $AB46 to action record 0, read by EVTCVTFun $E729 at the table + 2 * ObjAction
    .addr B011_AB46             ; AB44
B011_AB46:
; data region $022B46-$022B4E (table): bank 011 $AB46-$AB4E: bytes of the action record $AB46-$AB4E (type 9, ObjAnimSet high nibble 0, low nibble 0, action 0, bank 011): +0/+1 handler $AB4F (EVTCVTFun $E734 to ObjHandlerLo/Hi), +2 ticks $80, +3 frame count 1 (ObjAnimTicks/ObjAnimFrames), +4..+7 speeds (SetObjectSpeed $EA30), +8.. 1 frame numbers $0C (EVTActFun $E7EE reads them through ObjAnimList = record + 8)
    .addr B011_AB4F             ; AB46
    .byte $80,$01,$00,$00,$00,$00,$0C
B011_AB4F:
    LDA PauseState              ; AB4F
    BNE B011_AB57               ; AB51
    JSR ClearObject             ; AB53
    RTS                         ; AB56
B011_AB57:
    LDA #$80                    ; AB57
    STA ObjMoveMask,X           ; AB59
    LDA #$60                    ; AB5C
    STA ObjDispY,X              ; AB5E
    LDA #$80                    ; AB61
    STA ObjDispX,X              ; AB63
    LDA ObjFrame,X              ; AB66
    CMP #$FF                    ; AB69
    BEQ B011_AB71               ; AB6B
    LDA #$80                    ; AB6D
    STA PauseState              ; AB6F
B011_AB71:
    RTS                         ; AB71
TvTiltBoyCursorType:
; object record of type 10 ($A015): chain to action $AB78, handler $AB81, frame $33
; data region $022B72-$022C8B (unused): the TV TILT BOY menu objects: object records and handlers of types 10 and 11 of bank $11's object table ($A015 -> $AB72 cursor, $A017 -> $AC4D control marker) and their position tables; no LDA #$0A/#$0B stored as an object type and no spawn record of type 10/11 anywhere in the engine; shown running in a patched copy (docs/unused.md)
    .byte $74,$AB,$76,$AB,$78,$AB,$81,$AB,$08,$01,$00,$00,$00,$00,$33
TvTiltBoyMoveCursor:
; moves the sub-game number in $90 with the pad (Up/Down in a column of five, Left/Right between columns, Select +1), sound $14, places the arrow beside the name
    .byte $A5,$90,$29,$0F,$85,$0F,$A5,$32,$29,$20,$F0,$12,$A5,$0F,$18,$69
    .byte $01,$C9,$0A,$90,$02,$A9,$00,$85,$0F,$A9,$14,$8D,$CD,$07,$A5,$32
    .byte $29,$02,$F0,$10,$A5,$0F,$C9,$05,$90,$0A,$38,$E9,$05,$85,$0F,$A9
    .byte $14,$8D,$CD,$07,$A5,$32,$29,$01,$F0,$10,$A5,$0F,$C9,$05,$B0,$0A
    .byte $18,$69,$05,$85,$0F,$A9,$14,$8D,$CD,$07,$A9,$00,$85,$01,$A5,$0F
    .byte $C9,$05,$90,$09,$A9,$05,$85,$01,$A5,$0F,$38,$E9,$05,$85,$00,$A5
    .byte $32,$29,$08,$F0,$17,$A5,$00,$38,$E9,$01,$B0,$02,$A9,$04,$85,$00
    .byte $A5,$00,$18,$65,$01,$85,$0F,$A9,$14,$8D,$CD,$07,$A5,$32,$29,$04
    .byte $F0,$19,$A5,$00,$18,$69,$01,$C9,$05,$90,$02,$A9,$00,$85,$00,$A5
    .byte $00,$18,$65,$01,$85,$0F,$A9,$14,$8D,$CD,$07,$A9,$80,$9D,$C8,$04
    .byte $A5,$90,$29,$F0,$05,$0F,$85,$90,$29,$0F,$A8,$B9,$39,$AC,$9D,$48
    .byte $04,$B9,$43,$AC,$9D,$50,$04,$60
TvTiltBoyCursorY:
; 10 bytes: Y $84-$C4 per sub-game
    .byte $84,$94,$A4,$B4,$C4,$84,$94,$A4,$B4,$C4
TvTiltBoyCursorX:
; 10 bytes: X $0C (sub-games 0-4) or $8C (5-9)
    .byte $0C,$0C,$0C,$0C,$0C,$8C,$8C,$8C,$8C,$8C
TvTiltBoyControlMarkerType:
; object record of type 11 ($A017): handler $AC5C, frame $32
    .addr B011_AC4F             ; AC4D
B011_AC4F:
    .addr B011_AC51             ; AC4F
B011_AC51:
    .addr B011_AC53             ; AC51
B011_AC53:
    .addr TvTiltBoyToggleControl; AC53
    .byte $08,$01,$00,$00,$00,$00,$32
TvTiltBoyToggleControl:
; Select flips bit 4 of $90 (Joypad/Tilt), sound $14, places the marker on the chosen box
    .byte $A5,$32,$29,$20,$F0,$0B,$A5,$90,$49,$10,$85,$90,$A9,$14,$8D,$CD
    .byte $07,$A9,$80,$9D,$C8,$04,$A5,$90,$29,$10,$4A,$4A,$4A,$4A,$A8,$B9
    .byte $88,$AC,$9D,$48,$04,$B9,$8A,$AC,$9D,$50,$04,$60
TvTiltBoyMarkerY:
; 2 bytes: Y $D7
    .byte $D7,$D7
TvTiltBoyMarkerX:
; 2 bytes: X $40 (Joypad) or $C0 (Tilt)
    .byte $40,$C0
BanditRacerMain:
    LDA MajorState              ; AC8C
    AND #$0F                    ; AC8E
    JSR JumpTableA              ; AC90
    .word BanditRacerState0     ; AC93
    .word BanditRacerState1     ; AC95
    .word BanditRacerState2     ; AC97
    .word BanditRacerState3     ; AC99
    .word BanditRacerState4     ; AC9B
BanditRacerState0:
    LDA #$00                    ; AC9D
    STA MirroringValue          ; AC9F
    JSR BlackOutPalette         ; ACA1
    LDA #$00                    ; ACA4
    STA MapRecordByte1          ; ACA6
    LDA #$00                    ; ACA8
    STA $0607                   ; ACAA
    JSR BanditRacerInitFuel     ; ACAD
    JSR BanditRacerDrawStatusBar; ACB0
    JSR BanditRacerSpawnCountdown; ACB3
    JSR BanditRacerLoadStageStart; ACB6
    JSR LoadMap                 ; ACB9
    JSR PlaySubGameMusic        ; ACBC
    LDA #$41                    ; ACBF
    JSR SetStateMajor           ; ACC1
    LDA #$00                    ; ACC4
    STA ObjRecord               ; ACC6
    LDA #$00                    ; ACC8
    STA ObjRecord+1             ; ACCA
    LDA #$00                    ; ACCC
    STA ObjRecord+2             ; ACCE
    LDA #$00                    ; ACD0
    STA ObjRecord+3             ; ACD2
    LDA #$01                    ; ACD4
    STA ObjRecord+8             ; ACD6
    LDA #$00                    ; ACD8
    STA ObjRecord+9             ; ACDA
    LDA #$FF                    ; ACDC
    STA ObjRecord+10            ; ACDE
    LDA #$00                    ; ACE0
    STA ObjRecord+11            ; ACE2
    LDA #$01                    ; ACE4
    STA ObjRecord+12            ; ACE6
    LDA #$02                    ; ACE8
    STA ObjRecord+13            ; ACEA
    LDA #$04                    ; ACEC
    STA ObjRecord+14            ; ACEE
    LDA #$00                    ; ACF0
    STA ObjRecord+15            ; ACF2
    LDA #$A0                    ; ACF4
    STA $04                     ; ACF6
    LDA #$00                    ; ACF8
    STA $05                     ; ACFA
    JSR DoNothing               ; ACFC
    JSR SpawnObjectSlot0        ; ACFF
    LDA #$FC                    ; AD02
    STA $06D7                   ; AD04
    LDA #$FE                    ; AD07
    STA $06D8                   ; AD09
    LDA #$80                    ; AD0C
    STA $06D9                   ; AD0E
    LDA #$10                    ; AD11
    STA $06DA                   ; AD13
    LDA #$04                    ; AD16
    STA $06DB                   ; AD18
    LDA #$01                    ; AD1B
    STA IrqEnableIndex          ; AD1D
    LDA #$CF                    ; AD1F
    STA IrqLatchValue           ; AD21
    LDA #$2C                    ; AD23
    STA IrqPpuAddrHi            ; AD25
    LDA #$00                    ; AD27
    STA IrqPpuAddrLo            ; AD29
    LDA #$00                    ; AD2B
    STA IrqScrollX              ; AD2D
    LDA #$00                    ; AD2F
    STA IrqScrollY              ; AD31
    LDA PpuCtrlCopy             ; AD33
    AND #$FC                    ; AD35
    ORA #$03                    ; AD37
    STA IrqPPUCTRL              ; AD39
    LDA PpuMaskCopy             ; AD3B
    AND #$EF                    ; AD3D
    STA IrqPPUMASK              ; AD3F
    RTS                         ; AD41
BanditRacerState1:
    LDA #$00                    ; AD42
    STA PadPressed1             ; AD44
    STA PadHeld1                ; AD46
    JSR UpdateEngineSound       ; AD48
    RTS                         ; AD4B
BanditRacerState2:
    LDA #$00                    ; AD4C
    STA MapSpeedY               ; AD4E
    LDA #$00                    ; AD50
    STA MapSpeedX               ; AD52
    LDA #$80                    ; AD54
    STA MapScrollRequest        ; AD56
    LDX #$00                    ; AD58
    LDA ObjStepYLo,X            ; AD5A
    STA MapSpeedY               ; AD5D
    JSR BanditRacerClearFarObjects; AD5F
    JSR BanditRacerCountFuelFrames; AD62
    JSR BanditRacerUpdateStatusBar; AD65
    JSR BanditRacerCheckFuelOut ; AD68
    JSR BanditRacerCheckStageEnd; AD6B
    JSR UpdateEngineSpeed       ; AD6E
    JSR UpdateEngineSound       ; AD71
    LDA #$00                    ; AD74
    STA EngineToneFlags         ; AD76
    JSR HandlePause             ; AD78
    RTS                         ; AD7B
BanditRacerState3:
    LDA #$00                    ; AD7C
    STA PadPressed1             ; AD7E
    STA PadHeld1                ; AD80
    JSR BanditRacerSpawnStageEndObject; AD82
    JSR BanditRacerStageEndSplitOff; AD85
    JSR BanditRacerCheckStageEndDone; AD88
    JSR UpdateEngineSpeed       ; AD8B
    JSR SilenceSquare1          ; AD8E
    RTS                         ; AD91
BanditRacerState4:
    LDA #$00                    ; AD92
    STA PadPressed1             ; AD94
    STA PadHeld1                ; AD96
    JSR BanditRacerSpawnTimeOver; AD98
    JSR BanditRacerTimeOverSplitOff; AD9B
    JSR BanditRacerCheckTimeOverDone; AD9E
    LDA #$00                    ; ADA1
    STA MapSpeedY               ; ADA3
    LDA #$00                    ; ADA5
    STA MapSpeedX               ; ADA7
    LDA #$80                    ; ADA9
    STA MapScrollRequest        ; ADAB
    LDX #$00                    ; ADAD
    LDA ObjStepYLo,X            ; ADAF
    STA MapSpeedY               ; ADB2
    JSR SilenceSquare1          ; ADB4
    RTS                         ; ADB7
BanditRacerClearFarObjects:
; objects 1-7 in use whose Y/X high bytes ($0428/$0440) differ from the camera's ($89/$8B): ClearObject
    LDX #$01                    ; ADB8
B011_ADBA:
    LDA ObjType,X               ; ADBA
    CMP #$FF                    ; ADBD
    BEQ B011_ADDE               ; ADBF
    LDA ObjYLo,X                ; ADC1
    SEC                         ; ADC4
    SBC CameraY                 ; ADC5
    LDA ObjYHi,X                ; ADC7
    SBC CameraY+1               ; ADCA
    BNE B011_ADDB               ; ADCC
    LDA ObjXLo,X                ; ADCE
    SEC                         ; ADD1
    SBC CameraX                 ; ADD2
    LDA ObjXHi,X                ; ADD4
    SBC CameraX+1               ; ADD7
    BEQ B011_ADDE               ; ADD9
B011_ADDB:
    JSR ClearObject             ; ADDB
B011_ADDE:
    INX                         ; ADDE
    CPX #$08                    ; ADDF
    BNE B011_ADBA               ; ADE1
    RTS                         ; ADE3
BanditRacerLoadStageStart:
; 16-byte record of stage $0604 (table at $AE2E): camera $88-$8B, map screen $5A/$5B, $5E/$5F, map $58, $A4-$A7
    LDA $0604                   ; ADE4
    ASL A                       ; ADE7
    ASL A                       ; ADE8
    ASL A                       ; ADE9
    ASL A                       ; ADEA
    TAY                         ; ADEB
    LDA B011_AE2E,Y             ; ADEC
    STA CameraY                 ; ADEF
    LDA B011_AE2F,Y             ; ADF1
    STA CameraY+1               ; ADF4
    LDA B011_AE30,Y             ; ADF6
    STA CameraX                 ; ADF9
    LDA B011_AE31,Y             ; ADFB
    STA CameraX+1               ; ADFE
    LDA B011_AE32,Y             ; AE00
    STA CamScreenRow            ; AE03
    LDA B011_AE33,Y             ; AE05
    STA CamScreenCol            ; AE08
    LDA B011_AE34,Y             ; AE0A
    STA CamMetaRow              ; AE0D
    LDA B011_AE35,Y             ; AE0F
    STA CamMetaCol              ; AE12
    LDA B011_AE36,Y             ; AE14
    STA MapNumber               ; AE17
    LDA B011_AE37,Y             ; AE19
    STA ObjRecord+4             ; AE1C
    LDA B011_AE38,Y             ; AE1E
    STA ObjRecord+5             ; AE21
    LDA B011_AE39,Y             ; AE23
    STA ObjRecord+6             ; AE26
    LDA B011_AE3A,Y             ; AE28
    STA ObjRecord+7             ; AE2B
    RTS                         ; AE2D
B011_AE2E:
; data region $022E2E-$022E2E (table): bank 011 $AE2E: byte 0 of stage 0's record in the Bandit Racer stage start table $AE2E (16 bytes per stage, 13 used), read by LDA $AE2E,Y at $ADEC in BanditRacerLoadStageStart with Y = $0604 * 16 (ASL x4 at $ADE7-$ADEA), stored to $88; the next 12 bytes go to $89-$8B, $5A/$5B, $5E/$5F, $58, $A4-$A7 at $ADF1-$AE2B; a traced run of Bandit Racer reads it there with Y = 0
    .byte $00
B011_AE2F:
    .byte $1D
B011_AE30:
    .byte $00
B011_AE31:
    .byte $00
B011_AE32:
    .byte $1D
B011_AE33:
    .byte $00
B011_AE34:
    .byte $00
B011_AE35:
    .byte $00
B011_AE36:
    .byte $00
B011_AE37:
    .byte $88
B011_AE38:
    .byte $1D
B011_AE39:
    .byte $50
B011_AE3A:
    .byte $00
; data region $022E3B-$022E3D (unused): bank 011 $AE3B-$AE3D: bytes +13..+15 (0) of Bandit Racer stage record 0 ($AE2E, 16 bytes per stage): BanditRacerLoadStageStart $ADE4 reads only +0..+12 ($AE2E..$AE3A,Y with Y = 16 * stage)
    .byte $00,$00,$00
; data region $022E3E-$022E6D (table): bank 011 $AE3E-$AE6D: stage records 1-3 of BanditRacerLoadStageStart ($ADE4), 16 bytes each, indexed by stage $0604 (0-3)
    .byte $00,$1D,$00,$00,$1D,$00,$00,$00,$01,$88,$1D,$50,$00,$00,$00,$00
    .byte $00,$1D,$00,$00,$1D,$00,$00,$00,$02,$88,$1D,$50,$00,$00,$00,$00
    .byte $00,$1D,$00,$00,$1D,$00,$00,$00,$03,$88,$1D,$50,$00,$00,$00,$00
BanditRacerCheckStageEnd:
; jump table on stage $0604 to a test of the player's Y
    LDA $0604                   ; AE6E
    JSR JumpTableA              ; AE71
    .word BanditRacerCheckStage0End; AE74
; data region $022E76-$022E7D (table): bank 011 $AE76-$AE7D: entries 1-4 (BanditRacerCheckStage1End-4End) of the jump table after JSR JumpTableA at $AE71 in BanditRacerCheckStageEnd, indexed by stage $0604; the stage-end checks set $0604 to 1-4 ($AE90, $AEB3, $AED6, $AEF9)
    .word BanditRacerCheckStage1End; AE76
    .word BanditRacerCheckStage2End; AE78
    .word BanditRacerCheckStage3End; AE7A
    .word BanditRacerCheckStage4End; AE7C
BanditRacerCheckStage0End:
; jump-table entry: player Y ($0420/$0428) below $0088: stage 1, SetStateMajor $43, $0605/$0606 = 0
    LDA ObjYHi                  ; AE7E
    CMP #$00                    ; AE81
    BEQ B011_AE86               ; AE83
    RTS                         ; AE85
B011_AE86:
    LDA ObjYLo                  ; AE86
    CMP #$88                    ; AE89
    BCC B011_AE8E               ; AE8B
    RTS                         ; AE8D
B011_AE8E:
    LDA #$01                    ; AE8E
    STA $0604                   ; AE90
    LDA #$43                    ; AE93
    JSR SetStateMajor           ; AE95
    LDA #$00                    ; AE98
    STA $0605                   ; AE9A
    STA $0606                   ; AE9D
    RTS                         ; AEA0
BanditRacerCheckStage1End:
; jump-table entry: player Y below $0088: stage 2, SetStateMajor $43
    LDA ObjYHi                  ; AEA1
    CMP #$00                    ; AEA4
    BEQ B011_AEA9               ; AEA6
    RTS                         ; AEA8
B011_AEA9:
    LDA ObjYLo                  ; AEA9
    CMP #$88                    ; AEAC
    BCC B011_AEB1               ; AEAE
    RTS                         ; AEB0
B011_AEB1:
    LDA #$02                    ; AEB1
    STA $0604                   ; AEB3
    LDA #$43                    ; AEB6
    JSR SetStateMajor           ; AEB8
    LDA #$00                    ; AEBB
    STA $0605                   ; AEBD
    STA $0606                   ; AEC0
    RTS                         ; AEC3
BanditRacerCheckStage2End:
; jump-table entry: player Y below $0080: stage 3, SetStateMajor $43
    LDA ObjYHi                  ; AEC4
    CMP #$00                    ; AEC7
    BEQ B011_AECC               ; AEC9
    RTS                         ; AECB
B011_AECC:
    LDA ObjYLo                  ; AECC
    CMP #$80                    ; AECF
    BCC B011_AED4               ; AED1
    RTS                         ; AED3
B011_AED4:
    LDA #$03                    ; AED4
    STA $0604                   ; AED6
    LDA #$43                    ; AED9
    JSR SetStateMajor           ; AEDB
    LDA #$00                    ; AEDE
    STA $0605                   ; AEE0
    STA $0606                   ; AEE3
    RTS                         ; AEE6
BanditRacerCheckStage3End:
; jump-table entry: player Y below $0078: stage 4, SetStateMajor $43
    LDA ObjYHi                  ; AEE7
    CMP #$00                    ; AEEA
    BEQ B011_AEEF               ; AEEC
    RTS                         ; AEEE
B011_AEEF:
    LDA ObjYLo                  ; AEEF
    CMP #$78                    ; AEF2
    BCC B011_AEF7               ; AEF4
    RTS                         ; AEF6
B011_AEF7:
    LDA #$04                    ; AEF7
    STA $0604                   ; AEF9
    LDA #$43                    ; AEFC
    JSR SetStateMajor           ; AEFE
    LDA #$00                    ; AF01
    STA $0605                   ; AF03
    STA $0606                   ; AF06
    RTS                         ; AF09
BanditRacerCheckStage4End:
; jump-table entry: player Y below $0088: stage 5, SetStateMajor $43
    LDA ObjYHi                  ; AF0A
    CMP #$00                    ; AF0D
    BEQ B011_AF12               ; AF0F
    RTS                         ; AF11
B011_AF12:
    LDA ObjYLo                  ; AF12
    CMP #$88                    ; AF15
    BCC B011_AF1A               ; AF17
    RTS                         ; AF19
B011_AF1A:
    LDA #$05                    ; AF1A
    STA $0604                   ; AF1C
    LDA #$43                    ; AF1F
    JSR SetStateMajor           ; AF21
    LDA #$00                    ; AF24
    STA $0605                   ; AF26
    STA $0606                   ; AF29
    RTS                         ; AF2C
BanditRacerSpawnStageEndObject:
; state 3, once ($0606 = 0): player action 8, spawns object type 6 (SpawnObjectSlots1to5), $0606 = $80
    LDA $0606                   ; AF2D
    AND #$01                    ; AF30
    BNE B011_AF96               ; AF32
    LDA $0606                   ; AF34
    AND #$02                    ; AF37
    BNE B011_AF96               ; AF39
    LDA $0606                   ; AF3B
    AND #$80                    ; AF3E
    BNE B011_AF96               ; AF40
    LDX #$00                    ; AF42
    LDA #$08                    ; AF44
    STA ObjAction,X             ; AF46
    LDA ObjConvert,X            ; AF49
    AND #$BF                    ; AF4C
    ORA #$A0                    ; AF4E
    STA ObjConvert,X            ; AF50
    LDA #$06                    ; AF53
    STA ObjRecord               ; AF55
    LDA #$00                    ; AF57
    STA ObjRecord+1             ; AF59
    LDA #$00                    ; AF5B
    STA ObjRecord+2             ; AF5D
    LDA #$00                    ; AF5F
    STA ObjRecord+3             ; AF61
    LDA #$00                    ; AF63
    STA ObjRecord+8             ; AF65
    LDA #$00                    ; AF67
    STA ObjRecord+9             ; AF69
    LDA #$FF                    ; AF6B
    STA ObjRecord+10            ; AF6D
    LDA #$00                    ; AF6F
    STA ObjRecord+11            ; AF71
    LDA #$01                    ; AF73
    STA ObjRecord+12            ; AF75
    LDA #$02                    ; AF77
    STA ObjRecord+13            ; AF79
    LDA #$04                    ; AF7B
    STA ObjRecord+14            ; AF7D
    LDA #$00                    ; AF7F
    STA ObjRecord+15            ; AF81
    LDA #$A0                    ; AF83
    STA $04                     ; AF85
    LDA #$00                    ; AF87
    STA $05                     ; AF89
    JSR DoNothing               ; AF8B
    JSR SpawnObjectSlots1to5    ; AF8E
    LDA #$80                    ; AF91
    STA $0606                   ; AF93
B011_AF96:
    RTS                         ; AF96
BanditRacerStageEndSplitOff:
; $0606 bit 0 (set when the type 6 object ends): IRQ split off ($45 = 0, $1F = $FF), $0606 = 2
    LDA $0606                   ; AF97
    AND #$01                    ; AF9A
    BNE B011_AF9F               ; AF9C
    RTS                         ; AF9E
B011_AF9F:
    LDA #$00                    ; AF9F
    STA IrqEnableIndex          ; AFA1
    LDA #$FF                    ; AFA3
    STA IrqLatchValue           ; AFA5
    LDA #$02                    ; AFA7
    STA $0606                   ; AFA9
    LDA #$00                    ; AFAC
    STA $0605                   ; AFAE
    RTS                         ; AFB1
BanditRacerCheckStageEndDone:
; $0606 bit 1: BanditRacerNextStage
    LDA $0606                   ; AFB2
    AND #$02                    ; AFB5
    BNE B011_AFBA               ; AFB7
    RTS                         ; AFB9
B011_AFBA:
    JSR BanditRacerNextStage    ; AFBA
    RTS                         ; AFBD
BanditRacerNextStage:
; jump table on stage $0604 (already advanced)
    LDA $0604                   ; AFBE
    JSR JumpTableA              ; AFC1
; data region $022FC4-$022FC5 (unused): bank 011 $AFC4-$AFC5: entry 0 (BanditRacerNextStage0) of the jump table after JSR JumpTableA at $AFC1 in BanditRacerNextStage, indexed by stage $0604: it runs only in BanditRacerState3, and the five ways into that state (SetStateMajor $43 at $AE95, $AEB8, $AEDB, $AEFE, $AF21) first store $0604 = 1-5, so entry 0 is never read
    .word BanditRacerNextStage0 ; AFC4
; data region $022FC6-$022FCF (table): bank 011 $AFC6-$AFCF: entries 1-5 (BanditRacerStartStage1-3, BanditRacerRestartAfterStage3/4) of the jump table after JSR JumpTableA at $AFC1 in BanditRacerNextStage, indexed by stage $0604 = 1-5 (set at $AE90, $AEB3, $AED6, $AEF9, $AF1C before SetStateMajor $43)
    .word BanditRacerStartStage1; AFC6
    .word BanditRacerStartStage2; AFC8
    .word BanditRacerStartStage3; AFCA
    .word BanditRacerRestartAfterStage3; AFCC
    .word BanditRacerRestartAfterStage4; AFCE
BanditRacerNextStage0:
; jump-table entry: StopMusic only
    JSR StopMusic               ; AFD0
    RTS                         ; AFD3
BanditRacerStartStage1:
; jump-table entry: SetStateMajor $40 (state 0 loads stage $0604), StopMusic
    LDA #$40                    ; AFD4
    JSR SetStateMajor           ; AFD6
    JSR StopMusic               ; AFD9
    RTS                         ; AFDC
BanditRacerStartStage2:
; jump-table entry: SetStateMajor $40, StopMusic
    LDA #$40                    ; AFDD
    JSR SetStateMajor           ; AFDF
    JSR StopMusic               ; AFE2
    RTS                         ; AFE5
BanditRacerStartStage3:
; jump-table entry: SetStateMajor $40, StopMusic
    LDA #$40                    ; AFE6
    JSR SetStateMajor           ; AFE8
    JSR StopMusic               ; AFEB
    RTS                         ; AFEE
BanditRacerRestartAfterStage3:
; jump-table entry for stage 4: SetStateMajor $30 (restart), StopMusic, stage 0, score digits $060B-$0610 = 0
    LDA #$30                    ; AFEF
    JSR SetStateMajor           ; AFF1
    JSR StopMusic               ; AFF4
    LDA #$00                    ; AFF7
    STA $0604                   ; AFF9
    LDA #$00                    ; AFFC
    STA $060B                   ; AFFE
    STA $060C                   ; B001
    STA $060D                   ; B004
    STA $060E                   ; B007
    STA $060F                   ; B00A
    STA $0610                   ; B00D
    RTS                         ; B010
BanditRacerRestartAfterStage4:
; jump-table entry for stage 5: SetStateMajor $30, stage 0
    LDA #$30                    ; B011
    JSR SetStateMajor           ; B013
    LDA #$00                    ; B016
    STA $0604                   ; B018
    RTS                         ; B01B
BanditRacerSpawnCountdown:
; spawns object type 7 (the count-down; its handler sets state $42 when it ends) with SpawnObjectSlots1to5
    LDA #$07                    ; B01C
    STA ObjRecord               ; B01E
    LDA #$00                    ; B020
    STA ObjRecord+1             ; B022
    LDA #$00                    ; B024
    STA ObjRecord+2             ; B026
    LDA #$00                    ; B028
    STA ObjRecord+3             ; B02A
    LDA #$00                    ; B02C
    STA ObjRecord+8             ; B02E
    LDA #$00                    ; B030
    STA ObjRecord+9             ; B032
    LDA #$FF                    ; B034
    STA ObjRecord+10            ; B036
    LDA #$00                    ; B038
    STA ObjRecord+11            ; B03A
    LDA #$01                    ; B03C
    STA ObjRecord+12            ; B03E
    LDA #$02                    ; B040
    STA ObjRecord+13            ; B042
    LDA #$04                    ; B044
    STA ObjRecord+14            ; B046
    LDA #$00                    ; B048
    STA ObjRecord+15            ; B04A
    LDA #$A0                    ; B04C
    STA $04                     ; B04E
    LDA #$00                    ; B050
    STA $05                     ; B052
    JSR DoNothing               ; B054
    JSR SpawnObjectSlots1to5    ; B057
    RTS                         ; B05A
BanditRacerDrawStatusBar:
; BanditRacerDrawStatusPanel and BanditRacerSetStatusAttributes
    JSR BanditRacerDrawStatusPanel; B05B
    JSR BanditRacerSetStatusAttributes; B05E
    RTS                         ; B061
BanditRacerDrawTileRect:
; rows of $07+1 tiles from ($04) to VRAM $02/$03, $06 rows, each row flushed at once (WaitVBlankStart, FlushVramQueue)
    LDA PpuCtrlCopy             ; B062
    AND #$7F                    ; B064
    STA PPUCTRL                 ; B066
B011_B069:
    LDX VramQueueTail           ; B069
    LDA $03                     ; B06B
    STA VramQueueBytes,X        ; B06D
    INX                         ; B070
    LDA $02                     ; B071
    STA VramQueueBytes,X        ; B073
    INX                         ; B076
    LDA $07                     ; B077
    ORA #$40                    ; B079
    STA VramQueueBytes,X        ; B07B
    INX                         ; B07E
B011_B07F:
    LDY #$00                    ; B07F
    LDA ($04),Y                 ; B081
    STA VramQueueBytes,X        ; B083
    INX                         ; B086
    LDA $04                     ; B087
    CLC                         ; B089
    ADC #$01                    ; B08A
    STA $04                     ; B08C
    LDA $05                     ; B08E
    ADC #$00                    ; B090
    STA $05                     ; B092
    LDA $02                     ; B094
    CLC                         ; B096
    ADC #$01                    ; B097
    STA $02                     ; B099
    LDA $03                     ; B09B
    ADC #$00                    ; B09D
    STA $03                     ; B09F
    LDA $07                     ; B0A1
    SEC                         ; B0A3
    SBC #$01                    ; B0A4
    STA $07                     ; B0A6
    CMP #$FF                    ; B0A8
    BNE B011_B07F               ; B0AA
    STX VramQueueTail           ; B0AC
    JSR WaitVBlankStart         ; B0AE
    JSR FlushVramQueue          ; B0B1
    LDA #$00                    ; B0B4
    STA PPUSCROLL               ; B0B6
    STA PPUSCROLL               ; B0B9
    LDA $06                     ; B0BC
    SEC                         ; B0BE
    SBC #$01                    ; B0BF
    STA $06                     ; B0C1
    BEQ B011_B0CC               ; B0C3
    LDA SpeedDigitTens          ; B0C5
    STA $07                     ; B0C7
    JMP B011_B069               ; B0C9
B011_B0CC:
    LDA PpuCtrlCopy             ; B0CC
    STA PPUCTRL                 ; B0CE
    RTS                         ; B0D1
BanditRacerDrawStatusPanel:
; BanditRacerDrawTileRect: 6 rows of 64 tiles from $B10E to VRAM $2C00
    LDA #<B011_B10E             ; B0D2
    STA $04                     ; B0D4
    LDA #>B011_B10E             ; B0D6
    STA $05                     ; B0D8
    LDA #$00                    ; B0DA
    STA $02                     ; B0DC
    LDA #$2C                    ; B0DE
    STA $03                     ; B0E0
    LDA #$06                    ; B0E2
    STA $06                     ; B0E4
    LDA #$3F                    ; B0E6
    STA $07                     ; B0E8
    STA SpeedDigitTens          ; B0EA
    JSR BanditRacerDrawTileRect ; B0EC
    RTS                         ; B0EF
BanditRacerSetStatusAttributes:
; BanditRacerDrawTileRect: 9 bytes from $B1CE to VRAM $2FC0 (attribute table)
    LDA #<B011_B1CE             ; B0F0
    STA $04                     ; B0F2
    LDA #>B011_B1CE             ; B0F4
    STA $05                     ; B0F6
    LDA #$C0                    ; B0F8
    STA $02                     ; B0FA
    LDA #$2F                    ; B0FC
    STA $03                     ; B0FE
    LDA #$01                    ; B100
    STA $06                     ; B102
    LDA #$08                    ; B104
    STA $07                     ; B106
    STA SpeedDigitTens          ; B108
    JSR BanditRacerDrawTileRect ; B10A
    RTS                         ; B10D
B011_B10E:
; data region $02310E-$02310E (map): bank 011 $B10E: first tile of the Bandit Racer status bar picture: pointer $B10E from LDA #$0E / LDA #$B1 at $B0D2/$B0D6, read by LDA ($04),Y (Y = 0, pointer stepped) at $B081 in BanditRacerDrawTileRect $B062, which queues 6 rows of 64 bytes ($06 = 6, $07 = $3F counted down to $FF) for PPU $2C00, i.e. $B10E-$B28D; a traced run of Bandit Racer reads $B10E there
    .byte $7F,$80,$80,$80,$80,$80,$81,$82,$82,$82,$82,$82,$82,$7F,$80,$80
    .byte $80,$80,$81,$82,$82,$7F,$80,$80,$80,$80,$80,$81,$82,$82,$82,$82
    .byte $83,$84,$85,$86,$87,$88,$89,$8A,$8A,$8A,$8A,$8A,$8A,$83,$90,$91
    .byte $88,$92,$89,$8A,$8A,$83,$84,$95,$88,$88,$96,$89,$8A,$8A,$8A,$00
    .byte $99,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$99,$9A,$9A
    .byte $9A,$9A,$9A,$9A,$9A,$99,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B011_B1CE:
    .byte $05,$0D,$0F,$07,$0D,$07,$05,$0F
BanditRacerInitFuel:
; jump table on stage $0604: fuel digits $0608 (ones) / $0609 (tens)
    LDA $0604                   ; B1D6
    JSR JumpTableA              ; B1D9
    .word BanditRacerInitFuelStage0; B1DC
    .word BanditRacerInitFuelStage1; B1DE
    .word BanditRacerInitFuelStage2; B1E0
    .word BanditRacerInitFuelStage3; B1E2
    .byte $12,$B2
BanditRacerInitFuelStage0:
; jump-table entry: fuel 60 ($0609 = 6, $0608 = 0)
    LDA #$00                    ; B1E6
    STA $0608                   ; B1E8
    LDA #$06                    ; B1EB
    STA $0609                   ; B1ED
    RTS                         ; B1F0
BanditRacerInitFuelStage1:
; jump-table entry: fuel 50
; data region $0231F1-$0231F1 (code): bank 011 $B1F1: opcode of LDA #$00 (then STA $0608 / LDA #$05 / STA $0609 / RTS to $B1FB), entry 1 (word $B1F1 at $B1DE) of the jump table after LDA $0604 / JSR JumpTableA at $B1D6-$B1D9 (start fuel digits per stage); no recording reaches stage 1, and the byte is also data: it lies inside the 384 bytes $B10E-$B28D that BanditRacerDrawTileRect copies through LDA ($04),Y at $B081 (see $02310E), which a traced run of Bandit Racer reads
    LDA #$00                    ; B1F1
    STA $0608                   ; B1F3
    LDA #$05                    ; B1F6
    STA $0609                   ; B1F8
    RTS                         ; B1FB
BanditRacerInitFuelStage2:
; jump-table entry: fuel 70
    LDA #$00                    ; B1FC
    STA $0608                   ; B1FE
    LDA #$07                    ; B201
    STA $0609                   ; B203
    RTS                         ; B206
BanditRacerInitFuelStage3:
; jump-table entry: fuel 60
    LDA #$00                    ; B207
    STA $0608                   ; B209
    LDA #$06                    ; B20C
    STA $0609                   ; B20E
    RTS                         ; B211
; data region $023212-$023212 (table): first byte of a data block right after an RTS: the word at file $0231E4 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .byte $A9,$00,$8D,$08,$06,$A9,$06,$8D,$09,$06,$60
BanditRacerCountFuelFrames:
; $0607 counts 60 frames, then BanditRacerDecrementFuel
    LDA $0607                   ; B21D
    CMP #$3C                    ; B220
    BEQ B011_B22E               ; B222
    LDA $0607                   ; B224
    CLC                         ; B227
    ADC #$01                    ; B228
    STA $0607                   ; B22A
    RTS                         ; B22D
B011_B22E:
    LDA #$00                    ; B22E
    STA $0607                   ; B230
    JSR BanditRacerDecrementFuel; B233
    RTS                         ; B236
BanditRacerDecrementFuel:
; two-digit fuel $0609/$0608 minus 1, stops at 00
    LDA $0609                   ; B237
    ORA $0608                   ; B23A
    BEQ B011_B25F               ; B23D
    LDA $0608                   ; B23F
    CMP #$00                    ; B242
    BEQ B011_B250               ; B244
    LDA $0608                   ; B246
    SEC                         ; B249
    SBC #$01                    ; B24A
    STA $0608                   ; B24C
    RTS                         ; B24F
B011_B250:
    LDA $0609                   ; B250
    SEC                         ; B253
    SBC #$01                    ; B254
    STA $0609                   ; B256
    LDA #$09                    ; B259
    STA $0608                   ; B25B
    RTS                         ; B25E
B011_B25F:
    RTS                         ; B25F
BanditRacerUpdateStatusBar:
; by frame $24 & 3: fuel, speed, score+draw, fuel
    LDA FrameCount              ; B260
    AND #$03                    ; B262
    JSR JumpTableA              ; B264
    .word BanditRacerDrawFuel   ; B267
    .word BanditRacerDrawSpeed  ; B269
    .word BanditRacerAddScore   ; B26B
    .word BanditRacerDrawFuel   ; B26D
    .byte $60
BanditRacerDrawFuel:
; queues the two fuel digits (tiles from $B29D) at VRAM $2C33
    LDX VramQueueTail           ; B270
    LDA #$2C                    ; B272
    STA VramQueueBytes,X        ; B274
    INX                         ; B277
    LDA #$33                    ; B278
    STA VramQueueBytes,X        ; B27A
    INX                         ; B27D
    LDA #$41                    ; B27E
    STA VramQueueBytes,X        ; B280
    INX                         ; B283
    LDA $0609                   ; B284
    TAY                         ; B287
    LDA B011_B29D,Y             ; B288
    STA VramQueueBytes,X        ; B28B
    LDA $0608                   ; B28E
    TAY                         ; B291
    INX                         ; B292
    LDA B011_B29D,Y             ; B293
    STA VramQueueBytes,X        ; B296
    INX                         ; B299
    STX VramQueueTail           ; B29A
    RTS                         ; B29C
B011_B29D:
; data region $02329D-$02329D (table): bank 011 $B29D: entry 0 (tile $8A, digit 0) of the Bandit Racer digit tile table $B29D, read by LDA $B29D,Y at $B2C1/$B2CB (fuel digits $0609/$0608) and $B420/$B42B/$B436 with Y = a decimal digit; a traced run of Bandit Racer reads it at all five with Y = 0
    .byte $8A,$8B,$8C,$8D,$8E,$8F,$93,$94,$97,$98
BanditRacerDrawSpeed:
; BanditRacerGetSpeedDigits, queues three digits at VRAM $2C3C
    JSR BanditRacerGetSpeedDigits; B2A7
    LDX VramQueueTail           ; B2AA
    LDA #$2C                    ; B2AC
    STA VramQueueBytes,X        ; B2AE
    INX                         ; B2B1
    LDA #$3C                    ; B2B2
    STA VramQueueBytes,X        ; B2B4
    INX                         ; B2B7
    LDA #$42                    ; B2B8
    STA VramQueueBytes,X        ; B2BA
    INX                         ; B2BD
    LDA $0F                     ; B2BE
    TAY                         ; B2C0
    LDA B011_B29D,Y             ; B2C1
    STA VramQueueBytes,X        ; B2C4
    LDA SpeedDigitTens          ; B2C7
    TAY                         ; B2C9
    INX                         ; B2CA
    LDA B011_B29D,Y             ; B2CB
    STA VramQueueBytes,X        ; B2CE
    LDA HitHalfWidth            ; B2D1
    TAY                         ; B2D3
    INX                         ; B2D4
    LDA B011_B29D,Y             ; B2D5
    STA VramQueueBytes,X        ; B2D8
    INX                         ; B2DB
    STX VramQueueTail           ; B2DC
    RTS                         ; B2DE
BanditRacerGetSpeedDigits:
; |player Y speed| / 8 split into hundreds $0F, tens $11, ones $10
    LDX #$00                    ; B2DF
    LDA ObjSpeedYLo,X           ; B2E1
    STA $01                     ; B2E4
    LDA ObjSpeedYFrac,X         ; B2E6
    STA $00                     ; B2E9
    LSR $01                     ; B2EB
    ROR $00                     ; B2ED
    LSR $01                     ; B2EF
    ROR $00                     ; B2F1
    LSR $01                     ; B2F3
    ROR $00                     ; B2F5
    LDA $00                     ; B2F7
    ORA $01                     ; B2F9
    BEQ B011_B309               ; B2FB
    LDA $00                     ; B2FD
    EOR #$FF                    ; B2FF
    STA $00                     ; B301
    LDA $01                     ; B303
    EOR #$FF                    ; B305
    STA $01                     ; B307
B011_B309:
    LDA #$00                    ; B309
    STA $0F                     ; B30B
    STA SpeedDigitTens          ; B30D
    STA HitHalfWidth            ; B30F
B011_B311:
    LDA $00                     ; B311
    CMP #$64                    ; B313
    BCC B011_B321               ; B315
    SEC                         ; B317
    SBC #$64                    ; B318
    STA $00                     ; B31A
    INC $0F                     ; B31C
    JMP B011_B311               ; B31E
B011_B321:
    LDA $00                     ; B321
    CMP #$0A                    ; B323
    BCC B011_B331               ; B325
    SEC                         ; B327
    SBC #$0A                    ; B328
    STA $00                     ; B32A
    INC SpeedDigitTens          ; B32C
    JMP B011_B321               ; B32E
B011_B331:
    LDA $00                     ; B331
    STA HitHalfWidth            ; B333
    RTS                         ; B335
BanditRacerAddScore:
; adds the speed's tens ($11) to score digit $060B and hundreds ($0F) to $060C with decimal carries up to $0610; queues the six digits at VRAM $2C27
    JSR BanditRacerGetSpeedDigits; B336
    LDA $060B                   ; B339
    CLC                         ; B33C
    ADC SpeedDigitTens          ; B33D
    CMP #$0A                    ; B33F
    BCS B011_B34D               ; B341
    STA $060B                   ; B343
    LDA #$00                    ; B346
    STA CurObjSlot              ; B348
    JMP B011_B35A               ; B34A
B011_B34D:
    SEC                         ; B34D
    SBC #$0A                    ; B34E
    STA $060B                   ; B350
    LDA #$01                    ; B353
    STA CurObjSlot              ; B355
    JMP B011_B35A               ; B357
B011_B35A:
    LDA $060C                   ; B35A
    CLC                         ; B35D
    ADC CurObjSlot              ; B35E
    STA $060C                   ; B360
    LDA $060C                   ; B363
    CLC                         ; B366
    ADC $0F                     ; B367
    CMP #$0A                    ; B369
    BCS B011_B377               ; B36B
    STA $060C                   ; B36D
    LDA #$00                    ; B370
    STA CurObjSlot              ; B372
    JMP B011_B384               ; B374
B011_B377:
    SEC                         ; B377
    SBC #$0A                    ; B378
    STA $060C                   ; B37A
    LDA #$01                    ; B37D
    STA CurObjSlot              ; B37F
    JMP B011_B384               ; B381
B011_B384:
    LDA $060D                   ; B384
    CLC                         ; B387
    ADC CurObjSlot              ; B388
    CMP #$0A                    ; B38A
    BCS B011_B398               ; B38C
    STA $060D                   ; B38E
    LDA #$00                    ; B391
    STA CurObjSlot              ; B393
    JMP B011_B3A5               ; B395
B011_B398:
    SEC                         ; B398
    SBC #$0A                    ; B399
    STA $060D                   ; B39B
    LDA #$01                    ; B39E
    STA CurObjSlot              ; B3A0
    JMP B011_B3A5               ; B3A2
B011_B3A5:
    LDA $060E                   ; B3A5
    CLC                         ; B3A8
    ADC CurObjSlot              ; B3A9
    CMP #$0A                    ; B3AB
    BCS B011_B3B9               ; B3AD
    STA $060E                   ; B3AF
    LDA #$00                    ; B3B2
    STA CurObjSlot              ; B3B4
    JMP B011_B3C6               ; B3B6
B011_B3B9:
    SEC                         ; B3B9
    SBC #$0A                    ; B3BA
    STA $060E                   ; B3BC
    LDA #$01                    ; B3BF
    STA CurObjSlot              ; B3C1
    JMP B011_B3C6               ; B3C3
B011_B3C6:
    LDA $060F                   ; B3C6
    CLC                         ; B3C9
    ADC CurObjSlot              ; B3CA
    CMP #$0A                    ; B3CC
    BCS B011_B3DA               ; B3CE
    STA $060F                   ; B3D0
    LDA #$00                    ; B3D3
    STA CurObjSlot              ; B3D5
    JMP B011_B3E7               ; B3D7
B011_B3DA:
    SEC                         ; B3DA
    SBC #$0A                    ; B3DB
    STA $060F                   ; B3DD
    LDA #$01                    ; B3E0
    STA CurObjSlot              ; B3E2
    JMP B011_B3E7               ; B3E4
B011_B3E7:
    LDA $0610                   ; B3E7
    CLC                         ; B3EA
    ADC CurObjSlot              ; B3EB
    CMP #$0A                    ; B3ED
    BCS B011_B3FB               ; B3EF
    STA $0610                   ; B3F1
    LDA #$00                    ; B3F4
    STA CurObjSlot              ; B3F6
    JMP B011_B408               ; B3F8
B011_B3FB:
    SEC                         ; B3FB
    SBC #$0A                    ; B3FC
    STA $0610                   ; B3FE
    LDA #$01                    ; B401
    STA CurObjSlot              ; B403
    JMP B011_B408               ; B405
B011_B408:
    LDX VramQueueTail           ; B408
    LDA #$2C                    ; B40A
    STA VramQueueBytes,X        ; B40C
    INX                         ; B40F
    LDA #$27                    ; B410
    STA VramQueueBytes,X        ; B412
    INX                         ; B415
    LDA #$45                    ; B416
    STA VramQueueBytes,X        ; B418
    INX                         ; B41B
    LDA $0610                   ; B41C
    TAY                         ; B41F
    LDA B011_B29D,Y             ; B420
    STA VramQueueBytes,X        ; B423
    LDA $060F                   ; B426
    TAY                         ; B429
    INX                         ; B42A
    LDA B011_B29D,Y             ; B42B
    STA VramQueueBytes,X        ; B42E
    LDA $060E                   ; B431
    TAY                         ; B434
    INX                         ; B435
    LDA B011_B29D,Y             ; B436
    STA VramQueueBytes,X        ; B439
    LDA $060D                   ; B43C
    TAY                         ; B43F
    INX                         ; B440
    LDA B011_B29D,Y             ; B441
    STA VramQueueBytes,X        ; B444
    LDA $060C                   ; B447
    TAY                         ; B44A
    INX                         ; B44B
    LDA B011_B29D,Y             ; B44C
    STA VramQueueBytes,X        ; B44F
    LDA $060B                   ; B452
    TAY                         ; B455
    INX                         ; B456
    LDA B011_B29D,Y             ; B457
    STA VramQueueBytes,X        ; B45A
    INX                         ; B45D
    STX VramQueueTail           ; B45E
    RTS                         ; B460
BanditRacerCheckFuelOut:
; fuel 00: SetStateMajor $44, $0611 = 1; else $0611 = 0
    LDA $0609                   ; B461
    ORA $0608                   ; B464
    BEQ B011_B46F               ; B467
    LDA #$00                    ; B469
    STA $0611                   ; B46B
    RTS                         ; B46E
B011_B46F:
    LDA #$44                    ; B46F
    JSR SetStateMajor           ; B471
    LDA #$01                    ; B474
    STA $0611                   ; B476
    RTS                         ; B479
BanditRacerSpawnTimeOver:
; $0611 bit 0: player action 8, spawns object type 8 (its handler clears all objects and sets $0611 = 4), $0611 = 2
    LDA $0611                   ; B47A
    AND #$01                    ; B47D
    BEQ B011_B4D5               ; B47F
    LDX #$00                    ; B481
    LDA #$08                    ; B483
    STA ObjAction,X             ; B485
    LDA ObjConvert,X            ; B488
    AND #$BF                    ; B48B
    ORA #$A0                    ; B48D
    STA ObjConvert,X            ; B48F
    LDA #$08                    ; B492
    STA ObjRecord               ; B494
    LDA #$00                    ; B496
    STA ObjRecord+1             ; B498
    LDA #$00                    ; B49A
    STA ObjRecord+2             ; B49C
    LDA #$00                    ; B49E
    STA ObjRecord+3             ; B4A0
    LDA #$00                    ; B4A2
    STA ObjRecord+8             ; B4A4
    LDA #$00                    ; B4A6
    STA ObjRecord+9             ; B4A8
    LDA #$FF                    ; B4AA
    STA ObjRecord+10            ; B4AC
    LDA #$00                    ; B4AE
    STA ObjRecord+11            ; B4B0
    LDA #$01                    ; B4B2
    STA ObjRecord+12            ; B4B4
    LDA #$02                    ; B4B6
    STA ObjRecord+13            ; B4B8
    LDA #$04                    ; B4BA
    STA ObjRecord+14            ; B4BC
    LDA #$00                    ; B4BE
    STA ObjRecord+15            ; B4C0
    LDA #$A0                    ; B4C2
    STA $04                     ; B4C4
    LDA #$00                    ; B4C6
    STA $05                     ; B4C8
    JSR DoNothing               ; B4CA
    JSR SpawnObjectSlots1to5    ; B4CD
    LDA #$02                    ; B4D0
    STA $0611                   ; B4D2
B011_B4D5:
    RTS                         ; B4D5
BanditRacerTimeOverSplitOff:
; $0611 bit 2: IRQ split off ($45 = 0, $1F = $FF), $0611 = 8
    LDA $0611                   ; B4D6
    AND #$04                    ; B4D9
    BEQ B011_B4EF               ; B4DB
    LDA #$00                    ; B4DD
    STA IrqEnableIndex          ; B4DF
    LDA #$FF                    ; B4E1
    STA IrqLatchValue           ; B4E3
    LDA #$00                    ; B4E5
    STA $0605                   ; B4E7
    LDA #$08                    ; B4EA
    STA $0611                   ; B4EC
B011_B4EF:
    RTS                         ; B4EF
BanditRacerCheckTimeOverDone:
; $0611 bit 3: SetStateMajor $30 (restart), StopMusic, score digits $060B-$0610 = 0
    LDA $0611                   ; B4F0
    AND #$08                    ; B4F3
    BNE B011_B4F8               ; B4F5
    RTS                         ; B4F7
B011_B4F8:
    LDA #$30                    ; B4F8
    JSR SetStateMajor           ; B4FA
    JSR StopMusic               ; B4FD
    LDA #$00                    ; B500
    STA $060B                   ; B502
    STA $060C                   ; B505
    STA $060D                   ; B508
    STA $060E                   ; B50B
    STA $060F                   ; B50E
    STA $0610                   ; B511
    RTS                         ; B514
BirdDroppingsMain:
    LDA FrameBusy               ; B515
    ORA #$80                    ; B517
    STA FrameBusy               ; B519
    JSR ClrACTFun               ; B51B
    JSR BiosKeyFun              ; B51E
    JSR BirdDroppingsRunState   ; B521
    LDA FrameBusy               ; B524
    AND #$7F                    ; B526
    STA FrameBusy               ; B528
    JSR WaitNMI                 ; B52A
    LDA $0674                   ; B52D
    BEQ BirdDroppingsMain       ; B530
    LDA #$00                    ; B532
    STA $0674                   ; B534
    LDA #$30                    ; B537
    JSR SetStateMajor           ; B539
    JSR StopMusic               ; B53C
    RTS                         ; B53F
BirdDroppingsRunState:
; JumpTableA on StateMinor ($2D & $0F) to BirdDroppingsState0-4
    LDA MajorState              ; B540
    AND #$0F                    ; B542
    JSR JumpTableA              ; B544
    .word BirdDroppingsState0   ; B547
    .word BirdDroppingsState1   ; B549
    .word BirdDroppingsState2   ; B54B
    .word BirdDroppingsState3   ; B54D
; data region $02354F-$023550 (unused): bank 011 $B54F-$B550: entry 4 (BirdDroppingsState4 $B614, a bare RTS) of the state jump table after JSR JumpTableA at $B544 (A = MajorState & $0F): Bird Droppings only sets MajorState $30, $41, $42, $43 ($B4F8, $B537, $B569, $B5A4, $B8B4) and the fixed banks only $30 and $40 ($C1E9, $C207), so state 4 never runs
    .word BirdDroppingsState4   ; B54F
BirdDroppingsState0:
    LDA #$A8                    ; B551
    STA PpuCtrlCopy             ; B553
    LDA #$00                    ; B555
    STA StageStartNametable     ; B557
    LDA #$00                    ; B559
    STA StageStartScrollY       ; B55B
    STA StageStartScrollX       ; B55D
    LDA #$05                    ; B55F
    STA StageNumber             ; B561
    JSR LoadStage               ; B563
    JSR PlaySubGameMusic        ; B566
    LDA #$41                    ; B569
    JSR SetStateMajor           ; B56B
    LDA #$00                    ; B56E
    STA Bank8000Number          ; B570
    JSR MapRom8000              ; B572
    LDA #$00                    ; B575
    STA $00                     ; B577
    LDA #$06                    ; B579
    STA $01                     ; B57B
    LDA #$0C                    ; B57D
    STA ObjRecord+14            ; B57F
    JSR SetSpriteChrBanks       ; B581
    LDA #<B010_9361             ; B584
    STA $04                     ; B586
    LDA #>B010_9361             ; B588
    STA $05                     ; B58A
    JSR LoadSpritePalettes      ; B58C
    LDA #$00                    ; B58F
    STA $0630                   ; B591
    RTS                         ; B594
BirdDroppingsState1:
    INC $0630                   ; B595
    LDA $0630                   ; B598
    CMP #$9F                    ; B59B
    BCC B011_B5AC               ; B59D
    LDA #$00                    ; B59F
    STA $0630                   ; B5A1
    LDA #$42                    ; B5A4
    JSR SetStateMajor           ; B5A6
    JSR BirdDroppingsInitRound  ; B5A9
B011_B5AC:
    LDA $0630                   ; B5AC
    AND #$3F                    ; B5AF
    CMP #$20                    ; B5B1
    BCS B011_B5B8               ; B5B3
    JSR BirdDroppingsDrawReady  ; B5B5
B011_B5B8:
    RTS                         ; B5B8
BirdDroppingsState2:
    INC $0630                   ; B5B9
    JSR BirdDroppingsReadPad    ; B5BC
    LDA PadPressed1             ; B5BF
    AND #$10                    ; B5C1
    BNE B011_B5D8               ; B5C3
    JSR BirdDroppingsDropItem   ; B5C5
    JSR BirdDroppingsMoveItems  ; B5C8
    JSR BirdDroppingsMoveHand   ; B5CB
    JSR BirdDroppingsIncreaseLean; B5CE
    JSR BirdDroppingsComputeLine; B5D1
    JSR BirdDroppingsDrawSprites; B5D4
    RTS                         ; B5D7
B011_B5D8:
    LDA FrameBusy               ; B5D8
    ORA #$80                    ; B5DA
    STA FrameBusy               ; B5DC
    LDA #$01                    ; B5DE
    STA $0601                   ; B5E0
    JSR ClrACTFun               ; B5E3
    JSR BiosKeyFun              ; B5E6
    JSR BirdDroppingsComputeLine; B5E9
    JSR BirdDroppingsDrawSprites; B5EC
    LDA FrameBusy               ; B5EF
    AND #$7F                    ; B5F1
    STA FrameBusy               ; B5F3
    JSR WaitNMI                 ; B5F5
    LDA PadPressed1             ; B5F8
    AND #$10                    ; B5FA
    BEQ B011_B5D8               ; B5FC
    LDA #$00                    ; B5FE
    STA $0601                   ; B600
    RTS                         ; B603
BirdDroppingsState3:
    LDA PadPressed1             ; B604
    AND #$80                    ; B606
    BEQ B011_B60F               ; B608
    LDA #$01                    ; B60A
    STA $0674                   ; B60C
B011_B60F:
    JSR BirdDroppingsDrawEndMessage; B60F
    RTS                         ; B612
; data region $023613-$023613 (unused): bank 011 $B613: a second RTS ($60) between the RTS at $B612 and BirdDroppingsState4 $B614 (the state table word at $B54F gives $B614): no JSR/JMP operand, data word or lo/hi immediate pair in bank 011 or the fixed banks gives $B613 and code cannot run into it past the RTS at $B612
    .byte $60
BirdDroppingsState4:
    RTS                         ; B614
BirdDroppingsInitRound:
; clears $0600-$06FF; lives $0671/$0672 = 1/0 (10), eggs 0, hand X/Y $060B/$060C = $80/$B8, bird offset $0629/$062A = 0/$90, egg chance $0634 = $40
    LDX #$00                    ; B615
B011_B617:
    LDA #$00                    ; B617
    STA $0600,X                 ; B619
    INX                         ; B61C
    BNE B011_B617               ; B61D
    LDA #$00                    ; B61F
    STA $066F                   ; B621
    STA $0670                   ; B624
    STA $0672                   ; B627
    LDA #$01                    ; B62A
    STA $0671                   ; B62C
    LDA #$80                    ; B62F
    STA $060B                   ; B631
    LDA #$B8                    ; B634
    STA $060C                   ; B636
    LDA #$00                    ; B639
    STA $0629                   ; B63B
    LDA #$90                    ; B63E
    STA $062A                   ; B640
    LDA #$E0                    ; B643
    STA $062F                   ; B645
    LDA #$40                    ; B648
    STA $0633                   ; B64A
    LDA #$40                    ; B64D
    STA $0634                   ; B64F
    RTS                         ; B652
B011_B653:
    LDA #$00                    ; B653
    STA $0600                   ; B655
    LSR PadHeld1                ; B658
    BCC B011_B65F               ; B65A
    INC $0600                   ; B65C
B011_B65F:
    LSR PadHeld1                ; B65F
    BCC B011_B666               ; B661
    DEC $0600                   ; B663
B011_B666:
    RTS                         ; B666
BirdDroppingsReadPad:
; unless pad bit 7 is held: $0600 = +1 for Right, -1 for Left, else 0 (shifts $34)
    LDA PadHeld1                ; B667
    AND #$80                    ; B669
    BEQ B011_B653               ; B66B
    RTS                         ; B66D
B011_B66E:
    RTS                         ; B66E
B011_B66F:
    LDA $0636                   ; B66F
    CMP #$07                    ; B672
    BCS B011_B66E               ; B674
    LDX $066E                   ; B676
    LDA $0629                   ; B679
    CLC                         ; B67C
    ADC $060B                   ; B67D
    CLC                         ; B680
    ADC #$0C                    ; B681
    STA $0647,X                 ; B683
    LDA $062A                   ; B686
    CLC                         ; B689
    ADC $060C                   ; B68A
    ADC #$04                    ; B68D
    STA $0649,X                 ; B68F
    LDA #$00                    ; B692
    STA $0646,X                 ; B694
    STA $0648,X                 ; B697
    STA $064A,X                 ; B69A
    INC $0636                   ; B69D
    LDA $066E                   ; B6A0
    CLC                         ; B6A3
    ADC #$05                    ; B6A4
    CMP #$23                    ; B6A6
    BNE B011_B6AC               ; B6A8
    LDA #$00                    ; B6AA
B011_B6AC:
    STA $066E                   ; B6AC
    RTS                         ; B6AF
BirdDroppingsDropItem:
; every 128 frames ($0630): random $3E below $0634 drops an egg (list $0637, up to 3), else a dropping (list $0646, up to 7), at the bird's position + ($0C, $04)
    LDA $0630                   ; B6B0
    AND #$7F                    ; B6B3
    BNE B011_B66E               ; B6B5
    JSR RandomNext              ; B6B7
    LDA RandomValue             ; B6BA
    CMP $0634                   ; B6BC
    BCS B011_B66F               ; B6BF
    LDA $0635                   ; B6C1
    CMP #$03                    ; B6C4
    BCS B011_B66E               ; B6C6
    LDX $066C                   ; B6C8
    LDA $0629                   ; B6CB
    CLC                         ; B6CE
    ADC $060B                   ; B6CF
    CLC                         ; B6D2
    ADC #$0C                    ; B6D3
    STA $0638,X                 ; B6D5
    LDA $062A                   ; B6D8
    CLC                         ; B6DB
    ADC $060C                   ; B6DC
    ADC #$04                    ; B6DF
    STA $063A,X                 ; B6E1
    LDA #$00                    ; B6E4
    STA $0637,X                 ; B6E6
    STA $0639,X                 ; B6E9
    STA $063B,X                 ; B6EC
    INC $0635                   ; B6EF
    LDA $066C                   ; B6F2
    CLC                         ; B6F5
    ADC #$05                    ; B6F6
    CMP #$0F                    ; B6F8
    BNE B011_B6FE               ; B6FA
    LDA #$00                    ; B6FC
B011_B6FE:
    STA $066C                   ; B6FE
    RTS                         ; B701
B011_B702:
    RTS                         ; B702
BirdDroppingsMoveDroppings:
; droppings (5-byte entries from $0646, ring index $066D) fall with growing speed; at Y $B8: BirdDroppingsCheckDroppingHit and the entry is freed
    LDA $0636                   ; B703
    STA $06                     ; B706
    LDX $066D                   ; B708
B011_B70B:
    LDA $06                     ; B70B
    BEQ B011_B702               ; B70D
    LDA $064A,X                 ; B70F
    STA $00                     ; B712
    LDA #$00                    ; B714
    STA $01                     ; B716
    INC $064A,X                 ; B718
    LDA $00                     ; B71B
    CLC                         ; B71D
    ADC $0648,X                 ; B71E
    STA $0648,X                 ; B721
    LDA $01                     ; B724
    ADC $0649,X                 ; B726
    STA $0649,X                 ; B729
    CMP #$B8                    ; B72C
    BCC B011_B745               ; B72E
    DEC $0636                   ; B730
    JSR BirdDroppingsCheckDroppingHit; B733
    LDA $066D                   ; B736
    CLC                         ; B739
    ADC #$05                    ; B73A
    CMP #$23                    ; B73C
    BNE B011_B742               ; B73E
    LDA #$00                    ; B740
B011_B742:
    STA $066D                   ; B742
B011_B745:
    TXA                         ; B745
    CLC                         ; B746
    ADC #$05                    ; B747
    CMP #$23                    ; B749
    BNE B011_B74F               ; B74B
    LDA #$00                    ; B74D
B011_B74F:
    TAX                         ; B74F
    DEC $06                     ; B750
    JMP B011_B70B               ; B752
B011_B755:
    JMP BirdDroppingsMoveDroppings; B755
BirdDroppingsMoveItems:
; eggs (5-byte entries from $0637, ring index $066B) fall with growing speed; at Y $B8: BirdDroppingsCheckEggCaught; then BirdDroppingsMoveDroppings
    LDA $0635                   ; B758
    STA $06                     ; B75B
    LDX $066B                   ; B75D
B011_B760:
    LDA $06                     ; B760
    BEQ B011_B755               ; B762
    LDA $063B,X                 ; B764
    STA $00                     ; B767
    LDA #$00                    ; B769
    STA $01                     ; B76B
    INC $063B,X                 ; B76D
    LDA $00                     ; B770
    CLC                         ; B772
    ADC $0639,X                 ; B773
    STA $0639,X                 ; B776
    LDA $01                     ; B779
    ADC $063A,X                 ; B77B
    STA $063A,X                 ; B77E
    CMP #$B8                    ; B781
    BCC B011_B79A               ; B783
    DEC $0635                   ; B785
    JSR BirdDroppingsCheckEggCaught; B788
    LDA $066B                   ; B78B
    CLC                         ; B78E
    ADC #$05                    ; B78F
    CMP #$0F                    ; B791
    BNE B011_B797               ; B793
    LDA #$00                    ; B795
B011_B797:
    STA $066B                   ; B797
B011_B79A:
    TXA                         ; B79A
    CLC                         ; B79B
    ADC #$05                    ; B79C
    CMP #$0F                    ; B79E
    BNE B011_B7A4               ; B7A0
    LDA #$00                    ; B7A2
B011_B7A4:
    TAX                         ; B7A4
    DEC $06                     ; B7A5
    JMP B011_B760               ; B7A7
BirdDroppingsCheckDroppingHit:
; dropping X within 12 px of hand X $060B + 8: sound $1B, lives $0671/$0672 minus 1; a hit at 00 sets SetStateMajor $43
    LDA $0647,X                 ; B7AA
    SEC                         ; B7AD
    SBC $060B                   ; B7AE
    SEC                         ; B7B1
    SBC #$08                    ; B7B2
    BPL B011_B7BF               ; B7B4
    STA $0669                   ; B7B6
    LDA #$00                    ; B7B9
    SEC                         ; B7BB
    SBC $0669                   ; B7BC
B011_B7BF:
    CMP #$0C                    ; B7BF
    BCS B011_B7DD               ; B7C1
    LDA #$1B                    ; B7C3
    STA SndRequest              ; B7C5
    LDA $0672                   ; B7C8
    BNE B011_B7DE               ; B7CB
    LDA #$09                    ; B7CD
    STA $0672                   ; B7CF
    LDA $0671                   ; B7D2
    BNE B011_B7DA               ; B7D5
    JMP B011_B8B4               ; B7D7
B011_B7DA:
    DEC $0671                   ; B7DA
B011_B7DD:
    RTS                         ; B7DD
B011_B7DE:
    DEC $0672                   ; B7DE
    RTS                         ; B7E1
BirdDroppingsCheckEggCaught:
; egg X within 12 px of hand X $060B + 8: sound $14, eggs $066F/$0670 + 1; at 10 eggs $0673 = 1 and SetStateMajor $43
    LDA $0638,X                 ; B7E2
    SEC                         ; B7E5
    SBC $060B                   ; B7E6
    SEC                         ; B7E9
    SBC #$08                    ; B7EA
    BPL B011_B7F7               ; B7EC
    STA $0669                   ; B7EE
    LDA #$00                    ; B7F1
    SEC                         ; B7F3
    SBC $0669                   ; B7F4
B011_B7F7:
    CMP #$0C                    ; B7F7
    BCS B011_B815               ; B7F9
    LDA #$14                    ; B7FB
    STA SndRequest              ; B7FD
    INC $0670                   ; B800
    LDA $0670                   ; B803
    CMP #$0A                    ; B806
    BCC B011_B815               ; B808
    INC $066F                   ; B80A
; data region $02380D-$02380D (code): bank 011 $B80D: opcode of LDA #$00, between INC $066F at $B80A and the code region at $02380E (its operand, then STA $0670 / JMP $B816): BirdDroppingsCheckEggCaught falls into it when the egg count $0670 reaches 10 (CMP #$0A / BCC at $B806 not taken); its CPU-read flag alone is the discarded read of the taken branch at $B8ED (page crossing)
    LDA #$00                    ; B80D
    STA $0670                   ; B80F
    JMP B011_B816               ; B812
B011_B815:
    RTS                         ; B815
B011_B816:
; data region $023816-$023816 (code): bank 011 $B816: opcode of LDA #$01, the target of JMP $B816 at $B812 (then STA $0673 / LDA #$43 / JSR SetStateMajor / RTS in the code region at $023817); its CPU-read flag alone is the discarded read after the RTS at $B815
    LDA #$01                    ; B816
    STA $0673                   ; B818
    LDA #$43                    ; B81B
    JSR SetStateMajor           ; B81D
    RTS                         ; B820
B011_B821:
    RTS                         ; B821
B011_B822:
    LDA $0602                   ; B822
    BEQ B011_B821               ; B825
    SEC                         ; B827
    SBC #$01                    ; B828
    TAX                         ; B82A
    LDA B011_BCA5,X             ; B82B
    CMP $00                     ; B82E
    BEQ B011_B840               ; B830
    BCC B011_B821               ; B832
    JMP B011_B88C               ; B834
B011_B837:
    LDA #$00                    ; B837
    SEC                         ; B839
    SBC B011_BCA5,X             ; B83A
    STA $0629                   ; B83D
B011_B840:
    TXA                         ; B840
    STA $0602                   ; B841
    LDA B011_BCE5,X             ; B844
    STA $062A                   ; B847
    LDA #$00                    ; B84A
    STA $0675                   ; B84C
    RTS                         ; B84F
B011_B850:
    DEC $060B                   ; B850
    INC $0629                   ; B853
    LDA $0629                   ; B856
    STA $00                     ; B859
    LDA #$01                    ; B85B
    STA $0631                   ; B85D
B011_B860:
    LDA $0629                   ; B860
    BPL B011_B874               ; B863
    LDA #$00                    ; B865
    SEC                         ; B867
    SBC $00                     ; B868
    STA $00                     ; B86A
    LDA $0631                   ; B86C
    EOR #$01                    ; B86F
    STA $0631                   ; B871
B011_B874:
    LDA $0631                   ; B874
    BEQ B011_B822               ; B877
    LDA $0602                   ; B879
    CMP #$39                    ; B87C
    BCS B011_B8B4               ; B87E
    ADC #$01                    ; B880
    TAX                         ; B882
    LDA B011_BCA5,X             ; B883
    CMP $00                     ; B886
    BEQ B011_B840               ; B888
    BCS B011_B821               ; B88A
B011_B88C:
    LDA $0629                   ; B88C
    BMI B011_B837               ; B88F
    LDA B011_BCA5,X             ; B891
    STA $0629                   ; B894
    JMP B011_B840               ; B897
BirdDroppingsMoveHand:
; $0600 moves hand X $060B one pixel and the bird offset $0629 the other way; updates the lean index $0602 from the table at $BCA5
    LDA $0600                   ; B89A
    BEQ B011_B821               ; B89D
    BMI B011_B850               ; B89F
    INC $060B                   ; B8A1
    DEC $0629                   ; B8A4
    LDA $0629                   ; B8A7
    STA $00                     ; B8AA
    LDA #$00                    ; B8AC
    STA $0631                   ; B8AE
    JMP B011_B860               ; B8B1
B011_B8B4:
    LDA #$43                    ; B8B4
    JSR SetStateMajor           ; B8B6
    RTS                         ; B8B9
B011_B8BA:
    JSR BirdDroppingsLeanStepTwice; B8BA
    JMP BirdDroppingsLeanStepTwice; B8BD
B011_B8C0:
    CMP #$30                    ; B8C0
    BCS B011_B8BA               ; B8C2
    JSR BirdDroppingsLeanStepTwice; B8C4
    JMP BirdDroppingsLeanStep   ; B8C7
B011_B8CA:
    LDA #$00                    ; B8CA
    SEC                         ; B8CC
    SBC B011_BCA5,X             ; B8CD
    STA $0629                   ; B8D0
B011_B8D3:
    RTS                         ; B8D3
BirdDroppingsIncreaseLean:
; lean $0602 nonzero: BirdDroppingsLeanStep once below $10, twice below $20, three times below $30, four times above
    LDA $0602                   ; B8D4
    BEQ B011_B8D3               ; B8D7
    CMP #$10                    ; B8D9
    BCC BirdDroppingsLeanStep   ; B8DB
    CMP #$20                    ; B8DD
    BCS B011_B8C0               ; B8DF
BirdDroppingsLeanStepTwice:
; BirdDroppingsLeanStep twice
    JSR BirdDroppingsLeanStep   ; B8E1
BirdDroppingsLeanStep:
; $0675 += $20; on carry lean $0602 + 1 (at $40 SetStateMajor $43), bird offset $062A/$0629 from the tables at $BCE5/$BCA5
    LDA $0675                   ; B8E4
    CLC                         ; B8E7
    ADC #$20                    ; B8E8
    STA $0675                   ; B8EA
    BCC B011_B90D               ; B8ED
    LDA $0602                   ; B8EF
    ADC #$00                    ; B8F2
    CMP #$40                    ; B8F4
    BCS B011_B8B4               ; B8F6
    STA $0602                   ; B8F8
    TAX                         ; B8FB
    LDA B011_BCE5,X             ; B8FC
    STA $062A                   ; B8FF
    LDA $0629                   ; B902
    BMI B011_B8CA               ; B905
    LDA B011_BCA5,X             ; B907
    STA $0629                   ; B90A
B011_B90D:
    RTS                         ; B90D
B011_B90E:
    LDA #$00                    ; B90E
    SEC                         ; B910
    SBC B011_BBE5,Y             ; B911
    STA $0607                   ; B914
    STA $00                     ; B917
    LDA #$00                    ; B919
    SBC B011_BBA5,Y             ; B91B
    STA $0608                   ; B91E
    STA $01                     ; B921
    JMP B011_B95E               ; B923
BirdDroppingsComputeLine:
; 14 points of the dotted line from the hand ($060B/$060C) toward the bird, direction from the tables at $BBA5-$BC65 by lean $0602, into $060D-$0628
    LDA #$00                    ; B926
    STA $062B                   ; B928
    STA $062C                   ; B92B
    STA $062D                   ; B92E
    STA $062E                   ; B931
    STA $0603                   ; B934
    STA $0605                   ; B937
    LDA $060B                   ; B93A
    STA $0604                   ; B93D
    LDA $060C                   ; B940
    STA $0606                   ; B943
    LDY $0602                   ; B946
    LDA $0629                   ; B949
    BMI B011_B90E               ; B94C
    LDA B011_BBE5,Y             ; B94E
    STA $0607                   ; B951
    STA $00                     ; B954
    LDA B011_BBA5,Y             ; B956
    STA $0608                   ; B959
    STA $01                     ; B95C
B011_B95E:
    LDA B011_BC65,Y             ; B95E
    STA $0609                   ; B961
    STA $04                     ; B964
    LDA B011_BC25,Y             ; B966
    STA $060A                   ; B969
    STA $05                     ; B96C
    LDX #$03                    ; B96E
    LDA $062F                   ; B970
    STA $06                     ; B973
B011_B975:
    ASL $06                     ; B975
    BCC B011_B99B               ; B977
    CLC                         ; B979
    LDA $062B                   ; B97A
    ADC $00                     ; B97D
    STA $062B                   ; B97F
    LDA $062C                   ; B982
    ADC $01                     ; B985
    STA $062C                   ; B987
    CLC                         ; B98A
    LDA $062D                   ; B98B
    ADC $04                     ; B98E
    STA $062D                   ; B990
    LDA $062E                   ; B993
    ADC $05                     ; B996
    STA $062E                   ; B998
B011_B99B:
    DEX                         ; B99B
    BEQ B011_B9AD               ; B99C
    ASL $062B                   ; B99E
    ROL $062C                   ; B9A1
    ASL $062D                   ; B9A4
    ROL $062E                   ; B9A7
    JMP B011_B975               ; B9AA
B011_B9AD:
    LDA $062F                   ; B9AD
    CLC                         ; B9B0
    ADC #$20                    ; B9B1
    STA $062F                   ; B9B3
    CLC                         ; B9B6
    LDA $062B                   ; B9B7
    ADC $0603                   ; B9BA
    STA $0603                   ; B9BD
    LDA $062C                   ; B9C0
    ADC $0604                   ; B9C3
    STA $0604                   ; B9C6
    CLC                         ; B9C9
    LDA $062D                   ; B9CA
    ADC $0605                   ; B9CD
    STA $0605                   ; B9D0
    LDA $062E                   ; B9D3
    ADC $0606                   ; B9D6
    STA $0606                   ; B9D9
    LDA $0604                   ; B9DC
    STA $060D                   ; B9DF
    LDA $0606                   ; B9E2
    STA $060E                   ; B9E5
    ASL $0607                   ; B9E8
    ROL $0608                   ; B9EB
    ASL $0609                   ; B9EE
    ROL $060A                   ; B9F1
    ASL $0607                   ; B9F4
    ROL $0608                   ; B9F7
    ASL $0609                   ; B9FA
    ROL $060A                   ; B9FD
    ASL $0607                   ; BA00
    ROL $0608                   ; BA03
    ASL $0609                   ; BA06
    ROL $060A                   ; BA09
    LDX #$01                    ; BA0C
B011_BA0E:
    CLC                         ; BA0E
    LDA $0607                   ; BA0F
    ADC $0603                   ; BA12
    STA $0603                   ; BA15
    LDA $0608                   ; BA18
    ADC $0604                   ; BA1B
    STA $0604                   ; BA1E
    CLC                         ; BA21
    LDA $0609                   ; BA22
    ADC $0605                   ; BA25
    STA $0605                   ; BA28
    LDA $060A                   ; BA2B
    ADC $0606                   ; BA2E
    STA $0606                   ; BA31
    TXA                         ; BA34
    ASL A                       ; BA35
    TAY                         ; BA36
    LDA $0604                   ; BA37
    STA $060D,Y                 ; BA3A
    LDA $0606                   ; BA3D
    STA $060E,Y                 ; BA40
    INX                         ; BA43
    CPX #$0E                    ; BA44
    BNE B011_BA0E               ; BA46
    RTS                         ; BA48
BirdDroppingsDrawSprites:
; DrawSpriteByIndex: hand $52, bird $50, the 14 line dots $51, eggs $4E and droppings $4F (not while paused $0601), egg and life digits, PAUSE $61
    LDA #$00                    ; BA49
    STA Bank8000Number          ; BA4B
    JSR MapRom8000              ; BA4D
    LDA #$00                    ; BA50
    STA ObjRecord+9             ; BA52
    LDA #$04                    ; BA54
    STA ObjRecord+14            ; BA56
    LDA $060B                   ; BA58
    STA ObjRecord+6             ; BA5B
    LDA $060C                   ; BA5D
    STA ObjRecord+4             ; BA60
    LDA #$52                    ; BA62
    JSR DrawSpriteByIndex       ; BA64
    LDA $0629                   ; BA67
    CLC                         ; BA6A
    ADC $060B                   ; BA6B
    STA ObjRecord+6             ; BA6E
    LDA $062A                   ; BA70
    CLC                         ; BA73
    ADC $060C                   ; BA74
    STA ObjRecord+4             ; BA77
    LDA #$50                    ; BA79
    JSR DrawSpriteByIndex       ; BA7B
    LDX #$00                    ; BA7E
B011_BA80:
    LDA $060D,X                 ; BA80
    STA ObjRecord+6             ; BA83
    INX                         ; BA85
    LDA $060D,X                 ; BA86
    STA ObjRecord+4             ; BA89
    TXA                         ; BA8B
    PHA                         ; BA8C
    LDA #$51                    ; BA8D
    JSR DrawSpriteByIndex       ; BA8F
    PLA                         ; BA92
    TAX                         ; BA93
    INX                         ; BA94
    CPX #$1C                    ; BA95
    BNE B011_BA80               ; BA97
    LDA $0601                   ; BA99
    BNE B011_BACE               ; BA9C
    LDA $0635                   ; BA9E
    STA $0669                   ; BAA1
    LDX $066B                   ; BAA4
B011_BAA7:
    LDA $0669                   ; BAA7
    BEQ B011_BACE               ; BAAA
    LDA $063A,X                 ; BAAC
    STA ObjRecord+4             ; BAAF
    LDA $0638,X                 ; BAB1
    STA ObjRecord+6             ; BAB4
    TXA                         ; BAB6
    PHA                         ; BAB7
    LDA #$4E                    ; BAB8
    JSR DrawSpriteByIndex       ; BABA
    PLA                         ; BABD
    CLC                         ; BABE
    ADC #$05                    ; BABF
    CMP #$0F                    ; BAC1
    BNE B011_BAC7               ; BAC3
    LDA #$00                    ; BAC5
B011_BAC7:
    TAX                         ; BAC7
    DEC $0669                   ; BAC8
    JMP B011_BAA7               ; BACB
B011_BACE:
    LDA $0601                   ; BACE
    BNE B011_BB03               ; BAD1
    LDA $0636                   ; BAD3
    STA $0669                   ; BAD6
    LDX $066D                   ; BAD9
B011_BADC:
    LDA $0669                   ; BADC
    BEQ B011_BB03               ; BADF
    LDA $0649,X                 ; BAE1
    STA ObjRecord+4             ; BAE4
    LDA $0647,X                 ; BAE6
    STA ObjRecord+6             ; BAE9
    TXA                         ; BAEB
    PHA                         ; BAEC
    LDA #$4F                    ; BAED
    JSR DrawSpriteByIndex       ; BAEF
    PLA                         ; BAF2
    CLC                         ; BAF3
    ADC #$05                    ; BAF4
    CMP #$23                    ; BAF6
    BNE B011_BAFC               ; BAF8
    LDA #$00                    ; BAFA
B011_BAFC:
    TAX                         ; BAFC
    DEC $0669                   ; BAFD
    JMP B011_BADC               ; BB00
B011_BB03:
    LDA #$0B                    ; BB03
    STA ObjRecord+4             ; BB05
    LDA #$58                    ; BB07
    STA ObjRecord+6             ; BB09
    LDY $066F                   ; BB0B
    LDA B011_BB9B,Y             ; BB0E
    JSR DrawSpriteByIndex       ; BB11
    LDA #$60                    ; BB14
    STA ObjRecord+6             ; BB16
    LDY $0670                   ; BB18
    LDA B011_BB9B,Y             ; BB1B
    JSR DrawSpriteByIndex       ; BB1E
    LDA #$D0                    ; BB21
    STA ObjRecord+6             ; BB23
    LDY $0671                   ; BB25
    LDA B011_BB9B,Y             ; BB28
    JSR DrawSpriteByIndex       ; BB2B
    LDA #$D8                    ; BB2E
    STA ObjRecord+6             ; BB30
    LDY $0672                   ; BB32
    LDA B011_BB9B,Y             ; BB35
    JSR DrawSpriteByIndex       ; BB38
    LDA $0601                   ; BB3B
    BEQ B011_BB4D               ; BB3E
    LDA #$80                    ; BB40
    STA ObjRecord+6             ; BB42
    LDA #$80                    ; BB44
    STA ObjRecord+4             ; BB46
    LDA #$61                    ; BB48
    JSR DrawSpriteByIndex       ; BB4A
B011_BB4D:
    RTS                         ; BB4D
B011_BB4E:
    LDA #$80                    ; BB4E
    STA ObjRecord+6             ; BB50
    LDA #$80                    ; BB52
    STA ObjRecord+4             ; BB54
    LDA #$54                    ; BB56
    JSR DrawSpriteByIndex       ; BB58
    RTS                         ; BB5B
BirdDroppingsDrawEndMessage:
; state 3: sprite $54 at $80,$80 when $0673 is set (10 eggs), else sprite $56
    LDA #$00                    ; BB5C
    STA Bank8000Number          ; BB5E
    JSR MapRom8000              ; BB60
    LDA #$00                    ; BB63
    STA ObjRecord+9             ; BB65
    LDA #$04                    ; BB67
    STA ObjRecord+14            ; BB69
    LDA $0673                   ; BB6B
    BNE B011_BB4E               ; BB6E
    LDA #$80                    ; BB70
    STA ObjRecord+6             ; BB72
    LDA #$80                    ; BB74
    STA ObjRecord+4             ; BB76
    LDA #$56                    ; BB78
    JSR DrawSpriteByIndex       ; BB7A
    RTS                         ; BB7D
BirdDroppingsDrawReady:
; sprite $53 at $80,$80 (state 1 shows it on 32 of every 64 frames)
    LDA #$00                    ; BB7E
    STA Bank8000Number          ; BB80
    JSR MapRom8000              ; BB82
    LDA #$00                    ; BB85
    STA ObjRecord+9             ; BB87
    LDA #$04                    ; BB89
    STA ObjRecord+14            ; BB8B
    LDA #$80                    ; BB8D
    STA ObjRecord+6             ; BB8F
    LDA #$80                    ; BB91
    STA ObjRecord+4             ; BB93
    LDA #$53                    ; BB95
    JSR DrawSpriteByIndex       ; BB97
    RTS                         ; BB9A
B011_BB9B:
; data region $023B9B-$023B9B (table): bank 011 $BB9B: entry 0 (sprite $57, digit 0) of the Bird Droppings digit sprite table $BB9B, read by LDA $BB9B,Y at $BB0E/$BB1B/$BB28/$BB35 with Y = a digit of the egg and score counters ($066F/$0670 start at 0 in BirdDroppingsInitRound); a traced run of Bird Droppings reads it at all four with Y = 0
    .byte $57,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60
B011_BBA5:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B011_BBE5:
    .byte $00,$06,$0C,$12,$19,$1F,$25,$2B,$31,$38,$3E,$44,$4A,$50,$56,$5C
    .byte $61,$67,$6D,$73,$78,$7E,$83,$88,$8E,$93,$98,$9D,$A2,$A7,$AB,$B0
    .byte $B5,$B9,$BD,$C1,$C5,$C9,$CD,$D1,$D4,$D8,$DB,$DE,$E1,$E4,$E7,$EA
    .byte $EC,$EE,$F1,$F3,$F4,$F6,$F8,$F9,$FB,$FC,$FD,$FE,$FE,$FF,$FF,$FF
B011_BC25:
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
B011_BC65:
    .byte $00,$01,$01,$01,$02,$02,$03,$04,$05,$07,$08,$0A,$0C,$0D,$0F,$12
    .byte $14,$16,$19,$1C,$1F,$22,$25,$28,$2C,$2F,$33,$37,$3B,$3F,$43,$47
    .byte $4B,$50,$55,$59,$5E,$63,$68,$6D,$72,$78,$7D,$82,$88,$8D,$93,$99
    .byte $9F,$A4,$AA,$B0,$B6,$BC,$C2,$C8,$CF,$D5,$DB,$E1,$E7,$EE,$F4,$FA
B011_BCA5:
    .byte $00,$02,$05,$08,$0A,$0D,$10,$13,$15,$18,$1B,$1D,$20,$23,$25,$28
    .byte $2A,$2D,$2F,$32,$34,$37,$39,$3B,$3E,$40,$42,$44,$47,$49,$4B,$4D
    .byte $4F,$51,$52,$54,$56,$58,$59,$5B,$5D,$5E,$60,$61,$62,$64,$65,$66
    .byte $67,$68,$69,$6A,$6B,$6B,$6C,$6D,$6D,$6E,$6E,$6F,$6F,$6F,$6F,$6F
B011_BCE5:
    .byte $90,$90,$90,$90,$90,$90,$91,$91,$92,$92,$93,$94,$94,$95,$96,$97
    .byte $98,$99,$9A,$9B,$9D,$9E,$9F,$A1,$A2,$A4,$A6,$A7,$A9,$AB,$AD,$AE
    .byte $B0,$B2,$B4,$B6,$B8,$BB,$BD,$BF,$C1,$C4,$C6,$C8,$CB,$CD,$D0,$D2
    .byte $D5,$D7,$DA,$DC,$DF,$E2,$E4,$E7,$EA,$EC,$EF,$F2,$F5,$F7,$FA,$FD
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
