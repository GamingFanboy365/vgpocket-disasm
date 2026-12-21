; Shared engine (10 games) -- bank $01E, file $03C000-$03DFFF, CPU $C000-$DFFF
; code 5432 bytes, CPU data 1342, graphics 32, untouched 2035
.segment "BANK_01E"

LC000:
; data region $03C000-$03C000 (unused): bank number byte $0E at the start of bank 01E (index of the bank in the engine: $0D + 1 for $01D); no code reads $C000 (no operand, data word or immediate lo/hi pair for it in banks 010-01F)
    .byte $0E
LC001:
; data region $03C001-$03C006 (unused): entries 0-2 of the stage record table $C001 (words $C00F, $C02B, $C047): LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E
    .addr LC00F                 ; C001
    .addr LC02B                 ; C003
    .addr LC047                 ; C005
    .addr LC063                 ; C007
    .addr LC07F                 ; C009
    .addr LC09B                 ; C00B
    .addr LC0B7                 ; C00D
LC00F:
; data region $03C00F-$03C062 (unused): stage records 0-2 ($C00F, $C02B, $C047: 12 bytes each in the LoadStage format, layout 0, CHR offsets $0000/$0100/$0200, first screens 0/1/2, and the 16-byte palette each points at): LoadStage $C35C (bank 01E) is called only by Bird Droppings ($011:$B563, stage 5), Motor Rally ($013:$A8EF, stage 3), Butterfly Catch ($018:$A050, stage 4) and Go Ball ($018:$BA5B, stage 6): no code stores 0, 1 or 2 in StageNumber $4E. Loaded in a patched copy of the ROM (Go Ball with LDA #$00/$01/$02 at $018:$BA57) they show a "FAST RUNNER" title screen (a racing car), a "Rally RACER" title screen and a "TV TILT BOY" game menu
    .byte $00,$00,$10,$0F,$00,$00,$DE,$00,$00,$00
    .addr LC01B                 ; C019
LC01B:
    .byte $0E,$04,$03,$13,$0E,$20,$00,$28,$0E,$16,$28,$00,$0E,$20,$00,$04
LC02B:
    .byte $00,$00,$10,$0F,$00,$01,$FE,$00,$01,$00
    .addr LC037                 ; C035
LC037:
    .byte $0E,$03,$17,$28,$0E,$20,$16,$22,$0E,$20,$16,$03,$0E,$20,$22,$03
LC047:
    .byte $00,$00,$10,$0F,$00,$02,$F7,$00,$02,$00
    .addr LC053                 ; C051
LC053:
    .byte $0E,$09,$19,$20,$0E,$09,$00,$20,$0E,$07,$16,$38,$0E,$08,$18,$38
LC063:
    .byte $01,$00,$20,$0F,$00,$03,$00,$01,$03,$00
    .addr LC06F                 ; C06D
LC06F:
    .byte $20,$12,$21,$31,$20,$1B,$2A,$0E,$20,$10,$16,$1B,$20,$10,$20,$1B
LC07F:
    .byte $00,$00,$10,$0F,$80,$04,$6F,$00,$05,$00
    .addr LC08B                 ; C089
LC08B:
    .byte $27,$0E,$19,$2A,$27,$0E,$08,$18,$27,$01,$11,$21,$27,$0E,$38,$17
LC09B:
    .byte $00,$00,$10,$0F,$00,$05,$B3,$00,$06,$00
    .addr LC0A7                 ; C0A5
LC0A7:
    .byte $31,$20,$3C,$2C,$31,$23,$14,$0E,$31,$1A,$09,$0E,$31,$1A,$14,$0E
LC0B7:
    .byte $00,$00,$10,$0F,$00,$06,$11,$00,$07,$00
    .addr LC0C3                 ; C0C1
LC0C3:
    .byte $0E,$17,$27,$0E,$0E,$17,$27,$0E,$0E,$17,$27,$0E,$0E,$17,$27,$0E
LC0D3:
    .addr LC0F7                 ; C0D3
    .addr LC0FF                 ; C0D5
    .addr LC107                 ; C0D7
    .addr LC10F                 ; C0D9
    .addr LC117                 ; C0DB
    .addr LC11F                 ; C0DD
    .addr LC127                 ; C0DF
    .addr LC12F                 ; C0E1
    .addr LC137                 ; C0E3
    .addr LC13F                 ; C0E5
    .addr LC147                 ; C0E7
    .addr LC14F                 ; C0E9
    .addr LC157                 ; C0EB
    .addr LC15F                 ; C0ED
    .addr LC167                 ; C0EF
    .addr LC16F                 ; C0F1
    .addr LC177                 ; C0F3
    .addr LC17F                 ; C0F5
LC0F7:
    .byte $02,$00
    .addr B012_8447             ; C0F9
    .byte $03,$93
; data region $03C0FD-$03C0FE (unused): bytes +6/+7 of map record 0 ($C0F7): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $24,$96
LC0FF:
; data region $03C0FF-$03C116 (table): bank 01E $C0FF-$C116: map records 1-3 (bank, $7E, header pointer) read by LoadMap ($C623) from the word table $C0D3 for map $58 = 1-3 (Bandit Racer stages 1-3)
    .byte $02,$00
LC101:
    .addr $9625                 ; C101
    .addr $96B3                 ; C103
    .addr $9934                 ; C105
LC107:
    .byte $02,$00
    .addr $9935                 ; C109
    .byte $C3,$99,$94,$9C
LC10F:
    .byte $02,$00
    .addr $9C95                 ; C111
    .byte $23,$9D,$94,$9F
LC117:
    .byte $04,$00
    .addr B014_AD7D             ; C119
    .byte $B1,$BB
; data region $03C11D-$03C11E (unused): bytes +6/+7 of map record 4 ($C117): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $B2,$BB
LC11F:
    .byte $04,$00
    .addr $AEB3                 ; C121
    .byte $B1,$BB
; data region $03C125-$03C126 (unused): bytes +6/+7 of map record 5 ($C11F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $B2,$BB
LC127:
    .byte $04,$00
    .addr $AF89                 ; C129
    .byte $B1,$BB
; data region $03C12D-$03C12E (unused): bytes +6/+7 of map record 6 ($C127): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $B2,$BB
LC12F:
    .byte $04,$00
    .addr $B05F                 ; C131
    .byte $B1,$BB
; data region $03C135-$03C136 (unused): bytes +6/+7 of map record 7 ($C12F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $B2,$BB
LC137:
    .byte $00,$00
    .addr B010_9371             ; C139
    .byte $EC,$9F
; data region $03C13D-$03C13E (unused): bytes +6/+7 of map record 8 ($C137): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $ED,$9F
LC13F:
    .byte $07,$00
    .addr B017_8F25             ; C141
    .byte $04,$9A
; data region $03C145-$03C146 (unused): bytes +6/+7 of map record 9 ($C13F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $05,$9A
LC147:
    .byte $09,$00
    .addr B019_A9DF             ; C149
    .byte $C6,$BC
; data region $03C14D-$03C14E (unused): bytes +6/+7 of map record 10 ($C147): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $C7,$BC
LC14F:
    .byte $09,$00
    .addr $A9F5                 ; C151
    .byte $C8,$BC
; data region $03C155-$03C156 (unused): bytes +6/+7 of map record 11 ($C14F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $C9,$BC
LC157:
    .byte $09,$00
    .addr $AA0B                 ; C159
    .byte $CA,$BC
; data region $03C15D-$03C15E (unused): bytes +6/+7 of map record 12 ($C157): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $CB,$BC
LC15F:
    .byte $09,$00
    .addr $AA21                 ; C161
    .byte $CC,$BC
; data region $03C165-$03C166 (unused): bytes +6/+7 of map record 13 ($C15F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $CD,$BC
LC167:
    .byte $0B,$00
    .addr B01B_B333             ; C169
    .byte $D3,$BC
; data region $03C16D-$03C16E (unused): bytes +6/+7 of map record 14 ($C167): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $D4,$BC
LC16F:
    .byte $0B,$00
    .addr $B355                 ; C171
    .byte $D3,$BC
; data region $03C175-$03C176 (unused): bytes +6/+7 of map record 15 ($C16F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $D4,$BC
LC177:
    .byte $0B,$00
    .addr $B36F                 ; C179
    .byte $D3,$BC
; data region $03C17D-$03C17E (unused): bytes +6/+7 of map record 16 ($C177): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $D4,$BC
LC17F:
    .byte $0B,$00
    .addr $B389                 ; C181
    .byte $D3,$BC
; data region $03C185-$03C186 (unused): bytes +6/+7 of map record 17 ($C17F): the address just after the map's object list (the list pointer is +4/+5); LoadMap $C623 reads +0..+3 and SpawnMapObjects $D0C8 reads +4/+5 (LDY #$04, INY), and nothing reads +6/+7 (no LDY #$06 or #$07 on a map record)
    .byte $D4,$BC
SetScrollSpeedFromPad:
; $7A/$7B = 0, $83 = $80, then Right/Left set $7B = +2/-2 and Down/Up set $7A = +2/-2 (held pad $34)
    LDA #$00                    ; C187
    STA MapSpeedY               ; C189
    LDA #$00                    ; C18B
    STA MapSpeedX               ; C18D
    LDA #$80                    ; C18F
    STA MapScrollRequest        ; C191
    LDA PadHeld1                ; C193
    AND #$01                    ; C195
    BEQ LC19D                   ; C197
    LDA #$02                    ; C199
    STA MapSpeedX               ; C19B
LC19D:
    LDA PadHeld1                ; C19D
    AND #$02                    ; C19F
    BEQ LC1A7                   ; C1A1
    LDA #$FE                    ; C1A3
    STA MapSpeedX               ; C1A5
LC1A7:
    LDA PadHeld1                ; C1A7
    AND #$04                    ; C1A9
    BEQ LC1B1                   ; C1AB
    LDA #$02                    ; C1AD
    STA MapSpeedY               ; C1AF
LC1B1:
    LDA PadHeld1                ; C1B1
    AND #$08                    ; C1B3
    BEQ LC1BB                   ; C1B5
    LDA #$FE                    ; C1B7
    STA MapSpeedY               ; C1B9
LC1BB:
    RTS                         ; C1BB
RunStateMachine:
    LDA PadHeld1                ; C1BC
    AND #$03                    ; C1BE
    BEQ LC1C5                   ; C1C0
    JSR RandomNext              ; C1C2
LC1C5:
    LDA MajorState              ; C1C5
    LSR A                       ; C1C7
    LSR A                       ; C1C8
    LSR A                       ; C1C9
    LSR A                       ; C1CA
    JSR JumpTableA              ; C1CB
    .word StateMajor0           ; C1CE
; data region $03C1D0-$03C1D3 (unused): entries 1 and 2 of the StateMajor jump table at $C1CE (words StateMajor1/StateMajor2, two RTS stubs): the major state is only 0 or set by SetStateMajor with $30-$49, so entries 1 and 2 are never taken
    .word StateMajor1           ; C1D0
LC1D2:
    .word StateMajor2           ; C1D2
LC1D4:
    .word StateMajor3           ; C1D4
    .word StateMajor4           ; C1D6
; data region $03C1D8-$03C1DB (unused): entries 5 and 6 of the StateMajor jump table at $C1CE (words StateMajor5/StateMajor6, two RTS stubs): the major state is only 0 or set by SetStateMajor with $30-$49, so entries 5 and 6 are never taken
    .word StateMajor5           ; C1D8
    .word StateMajor6           ; C1DA
StateMajor0:
    LDA #$A0                    ; C1DC
    STA PpuCtrlCopy             ; C1DE
    LDA PpuMaskCopy             ; C1E0
    ORA #$1E                    ; C1E2
    STA PpuMaskCopy             ; C1E4
    JSR ClearAllObjects         ; C1E6
    LDA #$30                    ; C1E9
    JSR SetStateMajor           ; C1EB
    LDA #$00                    ; C1EE
    STA MirroringValue          ; C1F0
    LDA #$FE                    ; C1F2
    STA SndRequest              ; C1F4
    RTS                         ; C1F7
StateMajor1:
    RTS                         ; C1F8
StateMajor2:
    RTS                         ; C1F9
StateMajor3:
    LDA #$A0                    ; C1FA
    STA PpuCtrlCopy             ; C1FC
    LDA PpuMaskCopy             ; C1FE
    ORA #$1E                    ; C200
    STA PpuMaskCopy             ; C202
    JSR ClearAllObjects         ; C204
    LDA #$40                    ; C207
    JSR SetStateMajor           ; C209
    LDA PpuCtrlCopy             ; C20C
    AND #$7F                    ; C20E
    STA PPUCTRL                 ; C210
    LDA #$00                    ; C213
    STA IrqEnableIndex          ; C215
    LDA #$FF                    ; C217
    STA IrqLatchValue           ; C219
    JSR RestartIrqTimer         ; C21B
    JSR ClearGameRAM            ; C21E
    JSR WaitVBlankStart         ; C221
    LDA #$00                    ; C224
    STA OAMADDR                 ; C226
    LDA #$02                    ; C229
    STA OAMDMA                  ; C22B
    LDA SubGameNumber           ; C22E
    AND #$0F                    ; C230
    ASL A                       ; C232
    TAY                         ; C233
    LDA SubGameIRQHooks,Y       ; C234
    STA IrqHookPtr              ; C237
    LDA SubGameIRQHooks+1,Y     ; C239
    STA IrqHookPtr+1            ; C23C
    LDA SubGameNumber           ; C23E
    AND #$0F                    ; C240
    ASL A                       ; C242
    TAY                         ; C243
    LDA SubGameNMIHooks,Y       ; C244
    STA NmiHookPtr              ; C247
    LDA SubGameNMIHooks+1,Y     ; C249
    STA NmiHookPtr+1            ; C24C
    LDA PpuCtrlCopy             ; C24E
    STA PPUCTRL                 ; C250
    RTS                         ; C253
SubGameTitleStage:
; 10 bytes $00, $01, $FF x8, never read; fits a title stage per sub-game (FAST RUNNER for 0, Rally RACER for 1), inferred
; data region $03C254-$03C254 (unused): bank 01E $C254: first byte ($00, sub-game 0) of the ten-byte list SubGameTitleStage $C254-$C25D whose other nine bytes are the unused region at $03C255: no instruction has $C254 as its operand; the only indexed bases within reach are LDA $C1D3,Y / $C1D4,Y at $C64F-$C654 and $D0E5-$D0EA, the map record pointer table $C0D3 taken at +$100 for map numbers $80 and up, which would need map $C0, and that table has 18 words (maps 0-17); its CPU-read flag alone is the discarded read after the RTS at $C253
    .byte $00
; data region $03C255-$03C25D (unused): SubGameTitleStage $C254-$C25D: one byte per sub-game ($00, $01, then $FF eight times), nothing reads it (no $C254 operand, no indexed read); fits the title stage of each sub-game (stage 0 FAST RUNNER for sub-game 0, stage 1 Rally RACER for 1), inferred from its values; SubGameIRQHooks follows at $C25E
    .byte $01,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
SubGameIRQHooks:
    .addr DefaultIRQHook        ; C25E
    .addr IRQHookMotorRally     ; C260
    .addr DefaultIRQHook        ; C262
    .addr IRQHookAirWar         ; C264
    .addr IRQHookAeroEngine     ; C266
    .addr DefaultIRQHook        ; C268
    .addr DefaultIRQHook        ; C26A
    .addr DefaultIRQHook        ; C26C
    .addr DefaultIRQHook        ; C26E
    .addr DefaultIRQHook        ; C270
SubGameNMIHooks:
    .addr DefaultNMIHook        ; C272
    .addr DefaultNMIHook        ; C274
    .addr DefaultNMIHook        ; C276
    .addr NMIHookAirWar         ; C278
    .addr NMIHookAeroEngine     ; C27A
    .addr DefaultNMIHook        ; C27C
    .addr DefaultNMIHook        ; C27E
    .addr DefaultNMIHook        ; C280
    .addr DefaultNMIHook        ; C282
    .addr DefaultNMIHook        ; C284
StateMajor4:
    JSR StartSubGame            ; C286
    LDA SubGameNumber           ; C289
    AND #$0F                    ; C28B
    TAY                         ; C28D
    LDA SubGameKeepHooks,Y      ; C28E
    BNE LC2CA                   ; C291
    LDA PpuCtrlCopy             ; C293
    AND #$7F                    ; C295
    STA PPUCTRL                 ; C297
    LDA #$00                    ; C29A
    STA IrqEnableIndex          ; C29C
    LDA #$FF                    ; C29E
    STA IrqLatchValue           ; C2A0
    JSR RestartIrqTimer         ; C2A2
    LDA #$80                    ; C2A5
    STA FrameBusy               ; C2A7
    LDA SubGameNumber           ; C2A9
    AND #$1F                    ; C2AB
    STA SubGameNumber           ; C2AD
    LDA #<DefaultNMIHook        ; C2AF
    STA NmiHookPtr              ; C2B1
    LDA #>DefaultNMIHook        ; C2B3
    STA NmiHookPtr+1            ; C2B5
    LDA #<DefaultIRQHook        ; C2B7
    STA IrqHookPtr              ; C2B9
    LDA #>DefaultIRQHook        ; C2BB
    STA IrqHookPtr+1            ; C2BD
    JSR ClearAllObjects         ; C2BF
    JSR ClrACTFun               ; C2C2
    LDA PpuCtrlCopy             ; C2C5
    STA PPUCTRL                 ; C2C7
LC2CA:
    RTS                         ; C2CA
StartSubGame:
    LDA SubGameNumber           ; C2CB
    AND #$0F                    ; C2CD
    TAY                         ; C2CF
    LDA SubGameBank,Y           ; C2D0
    STA BankA000Number          ; C2D3
    JSR MapRomA000              ; C2D5
    LDA SubGameNumber           ; C2D8
    AND #$0F                    ; C2DA
    JSR JumpTableA              ; C2DC
    .addr BanditRacerMain       ; C2DF
    .addr MotorRallyMain        ; C2E1
    .addr RiverRacingMain       ; C2E3
    .addr AirWarMain            ; C2E5
    .addr AeroEngineMain        ; C2E7
    .addr ButterflyCatchMain    ; C2E9
    .addr PipelinesMain         ; C2EB
    .addr BirdDroppingsMain     ; C2ED
    .addr GoBallMain            ; C2EF
    .addr SpinBallMain          ; C2F1
SubGameBank:
    .byte $01,$03,$04,$05,$06,$08,$09,$01,$08,$0B
StateMajor5:
    RTS                         ; C2FD
StateMajor6:
    RTS                         ; C2FE
ClearGameRAM:
    LDA SubGameNumber           ; C2FF
    PHA                         ; C301
    LDA #$00                    ; C302
    STA $00                     ; C304
    LDA #$90                    ; C306
    STA $02                     ; C308
    LDA #$00                    ; C30A
    STA $03                     ; C30C
    LDA #$60                    ; C30E
    STA $06                     ; C310
    LDA #$00                    ; C312
    STA $07                     ; C314
    JSR FillMemory              ; C316
    LDA #$00                    ; C319
    STA $00                     ; C31B
    LDA #$00                    ; C31D
    STA $02                     ; C31F
    LDA #$04                    ; C321
    STA $03                     ; C323
    LDA #$00                    ; C325
    STA $06                     ; C327
    LDA #$03                    ; C329
    STA $07                     ; C32B
    JSR FillMemory              ; C32D
    PLA                         ; C330
    STA SubGameNumber           ; C331
    JSR ClrACTFun               ; C333
    LDA SubGameNumber           ; C336
    AND #$0F                    ; C338
    TAY                         ; C33A
    LDA SubGameKeepHooks,Y      ; C33B
    BEQ LC343                   ; C33E
    JSR ClearAllObjects         ; C340
LC343:
    RTS                         ; C343
SubGameKeepHooks:
; data region $03C344-$03C344 (table): bank 01E $C344: entry 0 ($FF, sub-game 0 Bandit Racer) of the ten-byte list SubGameKeepHooks $C344, read by LDA $C344,Y at $C28E (StateMajor4) and at $C33B with Y = SubGameNumber AND $0F; a traced run of Bandit Racer reads it at both with Y = 0
    .byte $FF,$FF,$FF,$00,$00,$00,$FF,$00,$FF,$FF
PlaySubGameMusic:
    LDA SubGameNumber           ; C34E
    AND #$0F                    ; C350
    STA SndRequest              ; C352
    RTS                         ; C355
StopMusic:
    LDA #$FE                    ; C356
    STA SndRequest              ; C358
    RTS                         ; C35B
LoadStage:
; stage $4E: 12-byte record (table at $C001) to $46/$47, $48-$4D, $4F/$50, $52/$53; CHR banks $3F/$40, DrawStageNametables, palettes to $0140/$0160/$0170, scroll and PPUCTRL
    LDA #$00                    ; C35C
    STA MapScrollRequest        ; C35E
    STA VramQueueTail           ; C360
    STA VramQueueHead           ; C362
    LDA PpuCtrlCopy             ; C364
    AND #$7F                    ; C366
    STA PPUCTRL                 ; C368
    LDA PpuMaskCopy             ; C36B
    AND #$F7                    ; C36D
    AND #$EF                    ; C36F
    STA PPUMASK                 ; C371
    JSR ClearPaletteBuffer      ; C374
    JSR WaitVBlankStart         ; C377
    JSR UploadPalette           ; C37A
    LDA MirroringValue          ; C37D
    STA MMC3_MIRROR             ; C37F
    LDA StageNumber             ; C382
    ASL A                       ; C384
    TAY                         ; C385
    LDA LC001,Y                 ; C386
    STA $04                     ; C389
    LDA LC001+1,Y               ; C38B
    STA $05                     ; C38E
    BCC LC39C                   ; C390
    LDA LC101,Y                 ; C392
    STA $04                     ; C395
    LDA LC101+1,Y               ; C397
    STA $05                     ; C39A
LC39C:
    LDY #$00                    ; C39C
    LDA ($04),Y                 ; C39E
    STA StageLayout             ; C3A0
    INY                         ; C3A2
    LDA ($04),Y                 ; C3A3
    STA StageRecordByte1        ; C3A5
    INY                         ; C3A7
    LDA ($04),Y                 ; C3A8
    STA StageRecordByte2        ; C3AA
    INY                         ; C3AC
    LDA ($04),Y                 ; C3AD
    STA StageRecordByte3        ; C3AF
    INY                         ; C3B1
    LDA ($04),Y                 ; C3B2
    STA StageChrOffset          ; C3B4
    INY                         ; C3B6
    LDA ($04),Y                 ; C3B7
    STA StageChrOffset+1        ; C3B9
    INY                         ; C3BB
    LDA ($04),Y                 ; C3BC
    STA StageChrSize            ; C3BE
    INY                         ; C3C0
    LDA ($04),Y                 ; C3C1
    STA StageChrSize+1          ; C3C3
    INY                         ; C3C5
    LDA ($04),Y                 ; C3C6
    STA StageFirstScreen        ; C3C8
    INY                         ; C3CA
    LDA ($04),Y                 ; C3CB
    STA StageFirstScreen+1      ; C3CD
    INY                         ; C3CF
    LDA ($04),Y                 ; C3D0
    STA StagePalettePtr         ; C3D2
    INY                         ; C3D4
    LDA ($04),Y                 ; C3D5
    STA StagePalettePtr+1       ; C3D7
    LDA StageChrOffset+1        ; C3D9
    STA $01                     ; C3DB
    LDA StageChrOffset          ; C3DD
    STA $00                     ; C3DF
    LSR $01                     ; C3E1
    ROR $00                     ; C3E3
    LSR $01                     ; C3E5
    ROR $00                     ; C3E7
    LSR $01                     ; C3E9
    ROR $00                     ; C3EB
    LSR $01                     ; C3ED
    ROR $00                     ; C3EF
    LSR $01                     ; C3F1
    ROR $00                     ; C3F3
    LSR $01                     ; C3F5
    ROR $00                     ; C3F7
    LDA $00                     ; C3F9
    CLC                         ; C3FB
    ADC #$00                    ; C3FC
    STA ChrBankRegs             ; C3FE
    LDA StageChrOffset          ; C400
    CLC                         ; C402
    ADC StageChrSize            ; C403
    STA $00                     ; C405
    LDA StageChrOffset+1        ; C407
    ADC StageChrSize+1          ; C409
    STA $01                     ; C40B
    LDA $00                     ; C40D
    SEC                         ; C40F
    SBC #$01                    ; C410
    STA $00                     ; C412
    LDA $01                     ; C414
    SBC #$00                    ; C416
    STA $01                     ; C418
    LSR $01                     ; C41A
    ROR $00                     ; C41C
    LSR $01                     ; C41E
    ROR $00                     ; C420
    LSR $01                     ; C422
    ROR $00                     ; C424
    LSR $01                     ; C426
    ROR $00                     ; C428
    LSR $01                     ; C42A
    ROR $00                     ; C42C
    LSR $01                     ; C42E
    ROR $00                     ; C430
    LDA $00                     ; C432
    CLC                         ; C434
    ADC #$00                    ; C435
    STA ChrBankRegs+1           ; C437
    JSR WriteChrBanks           ; C439
    JSR DrawStageNametables     ; C43C
    LDA StagePalettePtr         ; C43F
    STA $04                     ; C441
    LDA StagePalettePtr+1       ; C443
    STA $05                     ; C445
    LDA #$40                    ; C447
    STA $02                     ; C449
    LDA #$01                    ; C44B
    STA $03                     ; C44D
    LDA #$10                    ; C44F
    STA $06                     ; C451
    LDA #$00                    ; C453
    STA $07                     ; C455
    JSR CopyMemory              ; C457
    LDA StagePalettePtr         ; C45A
    STA $04                     ; C45C
    LDA StagePalettePtr+1       ; C45E
    STA $05                     ; C460
    LDA #$60                    ; C462
    STA $02                     ; C464
    LDA #$01                    ; C466
    STA $03                     ; C468
    LDA #$10                    ; C46A
    STA $06                     ; C46C
    LDA #$00                    ; C46E
    STA $07                     ; C470
    JSR CopyMemory              ; C472
    LDA StagePalettePtr         ; C475
    STA $04                     ; C477
    LDA StagePalettePtr+1       ; C479
    STA $05                     ; C47B
    LDA #$60                    ; C47D
    CLC                         ; C47F
    ADC #$10                    ; C480
    STA $02                     ; C482
    LDA #$01                    ; C484
    ADC #$00                    ; C486
    STA $03                     ; C488
    LDA #$10                    ; C48A
    STA $06                     ; C48C
    LDA #$00                    ; C48E
    STA $07                     ; C490
    JSR CopyMemory              ; C492
    LDA StageStartNametable     ; C495
    AND #$03                    ; C497
    STA $0F                     ; C499
    LDA PpuCtrlCopy             ; C49B
    AND #$FC                    ; C49D
    ORA $0F                     ; C49F
    STA PpuCtrlCopy             ; C4A1
    LDA StageStartScrollY       ; C4A3
    AND #$0F                    ; C4A5
    ASL A                       ; C4A7
    ASL A                       ; C4A8
    ASL A                       ; C4A9
    ASL A                       ; C4AA
    STA ScrollYPos              ; C4AB
    LDA StageStartScrollX       ; C4AD
    AND #$0F                    ; C4AF
    ASL A                       ; C4B1
    ASL A                       ; C4B2
    ASL A                       ; C4B3
    ASL A                       ; C4B4
    STA ScrollXPos              ; C4B5
    LDA StageStartScrollY       ; C4B7
    AND #$10                    ; C4B9
    LSR A                       ; C4BB
    LSR A                       ; C4BC
    LSR A                       ; C4BD
    STA $0F                     ; C4BE
    LDA StageStartScrollX       ; C4C0
    AND #$10                    ; C4C2
    LSR A                       ; C4C4
    LSR A                       ; C4C5
    LSR A                       ; C4C6
    LSR A                       ; C4C7
    ORA $0F                     ; C4C8
    CLC                         ; C4CA
    ADC #$00                    ; C4CB
    AND #$03                    ; C4CD
    STA $0F                     ; C4CF
    LDA PpuCtrlCopy             ; C4D1
    AND #$FC                    ; C4D3
    ORA $0F                     ; C4D5
    STA PpuCtrlCopy             ; C4D7
    JSR WaitVBlankStart         ; C4D9
    JSR UploadPalette           ; C4DC
    LDA ScrollXPos              ; C4DF
    STA PPUSCROLL               ; C4E1
    LDA ScrollYPos              ; C4E4
    STA PPUSCROLL               ; C4E6
    LDA PpuCtrlCopy             ; C4E9
    STA PPUCTRL                 ; C4EB
    LDA PpuMaskCopy             ; C4EE
    STA PPUMASK                 ; C4F0
    RTS                         ; C4F3
DrawStageNametables:
; jump table on $46 & 3: which nametables get a stage screen
    LDA StageLayout             ; C4F4
    AND #$03                    ; C4F6
    JSR JumpTableA              ; C4F8
    .word DrawStageLayout0      ; C4FB
    .word DrawStageLayout1      ; C4FD
; data region $03C4FF-$03C502 (unused): entries 2 and 3 of the DrawStageNametables jump table at $C4FB (DrawStageLayout2/3), indexed by StageLayout & 3: the stage records 0-6 have layouts 0 and 1 only
    .word DrawStageLayout2      ; C4FF
    .word DrawStageLayout3      ; C501
DrawStageLayout0:
; screen 0 at $2000
    LDA #$00                    ; C503
    STA ScreenOffset            ; C505
    LDA #$00                    ; C507
    STA $00                     ; C509
    LDA #$20                    ; C50B
    STA $01                     ; C50D
    JSR DrawNametable           ; C50F
    RTS                         ; C512
DrawStageLayout1:
; screen 0 at $2000, screen 1 at $2C00
    LDA #$00                    ; C513
    STA ScreenOffset            ; C515
    LDA #$00                    ; C517
    STA $00                     ; C519
    LDA #$20                    ; C51B
    STA $01                     ; C51D
    JSR DrawNametable           ; C51F
    LDA #$01                    ; C522
    STA ScreenOffset            ; C524
    LDA #$00                    ; C526
    STA $00                     ; C528
    LDA #$2C                    ; C52A
    STA $01                     ; C52C
    JSR DrawNametable           ; C52E
    RTS                         ; C531
DrawStageLayout2:
; same as layout 1
    LDA #$00                    ; C532
    STA ScreenOffset            ; C534
    LDA #$00                    ; C536
    STA $00                     ; C538
    LDA #$20                    ; C53A
    STA $01                     ; C53C
    JSR DrawNametable           ; C53E
    LDA #$01                    ; C541
    STA ScreenOffset            ; C543
    LDA #$00                    ; C545
    STA $00                     ; C547
    LDA #$2C                    ; C549
    STA $01                     ; C54B
    JSR DrawNametable           ; C54D
    RTS                         ; C550
DrawStageLayout3:
; screens 0-3 at $2000, $2400, $2800, $2C00
    LDA #$00                    ; C551
    STA ScreenOffset            ; C553
    LDA #$00                    ; C555
    STA $00                     ; C557
    LDA #$20                    ; C559
    STA $01                     ; C55B
    JSR DrawNametable           ; C55D
    LDA #$01                    ; C560
    STA ScreenOffset            ; C562
    LDA #$00                    ; C564
    STA $00                     ; C566
    LDA #$24                    ; C568
    STA $01                     ; C56A
    JSR DrawNametable           ; C56C
    LDA #$02                    ; C56F
    STA ScreenOffset            ; C571
    LDA #$00                    ; C573
    STA $00                     ; C575
    LDA #$28                    ; C577
    STA $01                     ; C579
    JSR DrawNametable           ; C57B
    LDA #$03                    ; C57E
    STA ScreenOffset            ; C580
    LDA #$00                    ; C582
    STA $00                     ; C584
    LDA #$2C                    ; C586
    STA $01                     ; C588
    JSR DrawNametable           ; C58A
    RTS                         ; C58D
DrawNametable:
    LDA StageFirstScreen        ; C58E
    CLC                         ; C590
    ADC ScreenOffset            ; C591
    STA $06                     ; C593
    LDA StageFirstScreen+1      ; C595
    ADC #$00                    ; C597
    STA $07                     ; C599
    LSR $06                     ; C59B
    ROR $07                     ; C59D
    LSR $06                     ; C59F
    ROR $07                     ; C5A1
    LSR $06                     ; C5A3
    ROR $07                     ; C5A5
    LSR $06                     ; C5A7
    ROR $07                     ; C5A9
    LDA #$0D                    ; C5AB
    CLC                         ; C5AD
    ADC $06                     ; C5AE
    STA $02                     ; C5B0
    LDA #$00                    ; C5B2
    CLC                         ; C5B4
    ADC $07                     ; C5B5
    STA $03                     ; C5B7
    LDA $02                     ; C5B9
    STA Bank8000Number          ; C5BB
    JSR MapRom8000              ; C5BD
    LDA StageFirstScreen        ; C5C0
    CLC                         ; C5C2
    ADC ScreenOffset            ; C5C3
    STA $07                     ; C5C5
    LDA StageFirstScreen+1      ; C5C7
    ADC #$00                    ; C5C9
    STA $06                     ; C5CB
    ASL $07                     ; C5CD
    ASL $07                     ; C5CF
    LDA $07                     ; C5D1
    CLC                         ; C5D3
    ADC #$80                    ; C5D4
    STA $05                     ; C5D6
    LDA $06                     ; C5D8
    STA $04                     ; C5DA
    LDA $01                     ; C5DC
    STA PPUADDR                 ; C5DE
    LDA $00                     ; C5E1
    STA PPUADDR                 ; C5E3
    LDA #$00                    ; C5E6
    STA $06                     ; C5E8
    LDA #$04                    ; C5EA
    STA $07                     ; C5EC
    LDY #$00                    ; C5EE
LC5F0:
    LDA ($04),Y                 ; C5F0
    STA PPUDATA                 ; C5F2
    LDA $04                     ; C5F5
    CLC                         ; C5F7
    ADC #$01                    ; C5F8
    STA $04                     ; C5FA
    LDA $05                     ; C5FC
    ADC #$00                    ; C5FE
    STA $05                     ; C600
    LDA $02                     ; C602
    CLC                         ; C604
    ADC #$01                    ; C605
    STA $02                     ; C607
    LDA $03                     ; C609
    ADC #$00                    ; C60B
    STA $03                     ; C60D
    LDA $06                     ; C60F
    SEC                         ; C611
    SBC #$01                    ; C612
    STA $06                     ; C614
    LDA $07                     ; C616
    SBC #$00                    ; C618
    STA $07                     ; C61A
    LDA $06                     ; C61C
    ORA $07                     ; C61E
    BNE LC5F0                   ; C620
    RTS                         ; C622
LoadMap:
; map $58: record (table at $C0D3) gives bank $7D, $7E and the map header -> $6A-$6F, $70-$79, $7F-$82, $8C/$8D; CHR banks $3F/$40, DrawMapScreen, palettes, scroll
    LDA PpuCtrlCopy             ; C623
    AND #$7F                    ; C625
    STA PPUCTRL                 ; C627
    LDA PpuMaskCopy             ; C62A
    ORA #$18                    ; C62C
    STA PPUMASK                 ; C62E
    JSR ClearPaletteBuffer      ; C631
    JSR WaitVBlankStart         ; C634
    JSR UploadPalette           ; C637
    LDA MirroringValue          ; C63A
    STA MMC3_MIRROR             ; C63C
    LDA MapNumber               ; C63F
    ASL A                       ; C641
    TAY                         ; C642
    LDA LC0D3,Y                 ; C643
    STA $04                     ; C646
    LDA LC0D3+1,Y               ; C648
    STA $05                     ; C64B
    BCC LC659                   ; C64D
    LDA LC1D2+1,Y               ; C64F
    STA $04                     ; C652
    LDA LC1D4,Y                 ; C654
    STA $05                     ; C657
LC659:
    LDY #$00                    ; C659
    LDA ($04),Y                 ; C65B
    STA MapBank                 ; C65D
    INY                         ; C65F
    LDA ($04),Y                 ; C660
    STA MapRecordByte1          ; C662
    INY                         ; C664
    LDA ($04),Y                 ; C665
    STA $00                     ; C667
    INY                         ; C669
    LDA ($04),Y                 ; C66A
    STA $01                     ; C66C
    LDA MapBank                 ; C66E
    STA Bank8000Number          ; C670
    JSR MapRom8000              ; C672
    LDY #$00                    ; C675
    LDA ($00),Y                 ; C677
    STA MapHeight               ; C679
    INY                         ; C67B
    LDA ($00),Y                 ; C67C
    STA MapWidth                ; C67E
    INY                         ; C680
    LDA ($00),Y                 ; C681
    STA MapBottomLimit          ; C683
    INY                         ; C685
    LDA ($00),Y                 ; C686
    STA MapBottomLimit+1        ; C688
    INY                         ; C68A
    LDA ($00),Y                 ; C68B
    STA MapRightLimit           ; C68D
    INY                         ; C68F
    LDA ($00),Y                 ; C690
    STA MapRightLimit+1         ; C692
    INY                         ; C694
    LDA ($00),Y                 ; C695
    STA MapChrOffset            ; C697
    INY                         ; C699
    LDA ($00),Y                 ; C69A
    STA MapChrOffset+1          ; C69C
    INY                         ; C69E
    LDA ($00),Y                 ; C69F
    STA MapChrSize              ; C6A1
    INY                         ; C6A3
    LDA ($00),Y                 ; C6A4
    STA MapChrSize+1            ; C6A6
    INY                         ; C6A8
    LDA ($00),Y                 ; C6A9
    STA MapScreenTable          ; C6AB
    INY                         ; C6AD
    LDA ($00),Y                 ; C6AE
    STA MapScreenTable+1        ; C6B0
    INY                         ; C6B2
    LDA ($00),Y                 ; C6B3
    STA MapMetatileTable        ; C6B5
    INY                         ; C6B7
    LDA ($00),Y                 ; C6B8
    STA MapMetatileTable+1      ; C6BA
    INY                         ; C6BC
    LDA ($00),Y                 ; C6BD
    STA MapPalettePtr           ; C6BF
    INY                         ; C6C1
    LDA ($00),Y                 ; C6C2
    STA MapPalettePtr+1         ; C6C4
    INY                         ; C6C6
    LDA ($00),Y                 ; C6C7
    STA MapScreenInfoTable      ; C6C9
    INY                         ; C6CB
    LDA ($00),Y                 ; C6CC
    STA MapScreenInfoTable+1    ; C6CE
    INY                         ; C6D0
    LDA ($00),Y                 ; C6D1
    STA MapCollisionScreens     ; C6D3
    INY                         ; C6D5
    LDA ($00),Y                 ; C6D6
    STA MapCollisionScreens+1   ; C6D8
    INY                         ; C6DA
    LDA ($00),Y                 ; C6DB
    STA MapCollisionBase        ; C6DD
    INY                         ; C6DF
    LDA ($00),Y                 ; C6E0
    STA MapCollisionBase+1      ; C6E2
    LDA #$00                    ; C6E4
    STA ScrollYPos              ; C6E6
    STA ScrollXPos              ; C6E8
    STA CamTileRow              ; C6EA
    STA CamTileCol              ; C6EC
    LDA #$00                    ; C6EE
    STA $00                     ; C6F0
    LDA #$00                    ; C6F2
    STA $02                     ; C6F4
    LDA #$7C                    ; C6F6
    STA $03                     ; C6F8
    LDA #$00                    ; C6FA
    STA $06                     ; C6FC
    LDA #$04                    ; C6FE
    STA $07                     ; C700
    JSR FillMemory              ; C702
    LDA #$00                    ; C705
    STA MapObjectIndex          ; C707
    STA MapObjectIndexHi        ; C709
    STA MapScrollRequest        ; C70B
    LDA MapChrOffset+1          ; C70D
    STA $01                     ; C70F
    LDA MapChrOffset            ; C711
    STA $00                     ; C713
    LSR $01                     ; C715
    ROR $00                     ; C717
    LSR $01                     ; C719
    ROR $00                     ; C71B
    LSR $01                     ; C71D
    ROR $00                     ; C71F
    LSR $01                     ; C721
    ROR $00                     ; C723
    LSR $01                     ; C725
    ROR $00                     ; C727
    LSR $01                     ; C729
    ROR $00                     ; C72B
    LDA $00                     ; C72D
    CLC                         ; C72F
    ADC #$40                    ; C730
    STA ChrBankRegs             ; C732
    LDA MapChrOffset            ; C734
    CLC                         ; C736
    ADC MapChrSize              ; C737
    STA $00                     ; C739
    LDA MapChrOffset+1          ; C73B
    ADC MapChrSize+1            ; C73D
    STA $01                     ; C73F
    LDA $00                     ; C741
    SEC                         ; C743
    SBC #$01                    ; C744
    STA $00                     ; C746
    LDA $01                     ; C748
    SBC #$00                    ; C74A
    STA $01                     ; C74C
    LSR $01                     ; C74E
    ROR $00                     ; C750
    LSR $01                     ; C752
    ROR $00                     ; C754
    LSR $01                     ; C756
    ROR $00                     ; C758
    LSR $01                     ; C75A
    ROR $00                     ; C75C
    LSR $01                     ; C75E
    ROR $00                     ; C760
    LSR $01                     ; C762
    ROR $00                     ; C764
    LDA $00                     ; C766
    CLC                         ; C768
    ADC #$40                    ; C769
    STA ChrBankRegs+1           ; C76B
    JSR WriteChrBanks           ; C76D
    JSR DrawMapScreen           ; C770
    LDA CamScreenRow            ; C773
    STA MapScreenRow            ; C775
    LDA CamScreenCol            ; C777
    STA MapScreenCol            ; C779
    LDA CamMetaRow              ; C77B
    STA MapMetaRow              ; C77D
    LDA CamMetaCol              ; C77F
    STA MapMetaCol              ; C781
    LDA CamTileRow              ; C783
    STA MapTileRow              ; C785
    LDA CamTileCol              ; C787
    STA MapTileCol              ; C789
    JSR GetMapScreenInfo        ; C78B
    STA MapScrollFlags          ; C78E
    LDA MapPalettePtr           ; C790
    STA $04                     ; C792
    LDA MapPalettePtr+1         ; C794
    STA $05                     ; C796
    LDA #$40                    ; C798
    STA $02                     ; C79A
    LDA #$01                    ; C79C
    STA $03                     ; C79E
    LDA #$10                    ; C7A0
    STA $06                     ; C7A2
    LDA #$00                    ; C7A4
    STA $07                     ; C7A6
    JSR CopyMemory              ; C7A8
    LDA MapPalettePtr           ; C7AB
    STA $04                     ; C7AD
    LDA MapPalettePtr+1         ; C7AF
    STA $05                     ; C7B1
    LDA #$60                    ; C7B3
    STA $02                     ; C7B5
    LDA #$01                    ; C7B7
    STA $03                     ; C7B9
    LDA #$10                    ; C7BB
    STA $06                     ; C7BD
    LDA #$00                    ; C7BF
    STA $07                     ; C7C1
    JSR CopyMemory              ; C7C3
    LDA MapPalettePtr           ; C7C6
    STA $04                     ; C7C8
    LDA MapPalettePtr+1         ; C7CA
    STA $05                     ; C7CC
    LDA #$60                    ; C7CE
    CLC                         ; C7D0
    ADC #$10                    ; C7D1
    STA $02                     ; C7D3
    LDA #$01                    ; C7D5
    ADC #$00                    ; C7D7
    STA $03                     ; C7D9
    LDA #$10                    ; C7DB
    STA $06                     ; C7DD
    LDA #$00                    ; C7DF
    STA $07                     ; C7E1
    JSR CopyMemory              ; C7E3
    JSR WaitVBlankStart         ; C7E6
    JSR UploadPalette           ; C7E9
    LDA ScrollXPos              ; C7EC
    STA PPUSCROLL               ; C7EE
    LDA ScrollYPos              ; C7F1
    STA PPUSCROLL               ; C7F3
    LDA PpuCtrlCopy             ; C7F6
    STA PPUCTRL                 ; C7F8
    LDA PpuMaskCopy             ; C7FB
    STA PPUMASK                 ; C7FD
    RTS                         ; C800
; data region $03C801-$03C801 (unused): bank 01E $C801: opcode of LDA $5A, the first instruction of the entry $C801 whose remaining bytes are the unused region at $03C802 (it runs into the map drawing loop at $C80F); no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $C801 (the byte pairs $01,$C8 in the code at $C8AB, $C966, $CA7D, $CAB6, $CB2A and $F364 are an operand byte followed by an INY opcode); its CPU-read flag alone is the discarded read after the RTS at $C800
    .byte $A5
; data region $03C802-$03C80E (unused): first instructions of an entry at $C801 that nothing calls (LDA $5A, STA $5C, LDA $5E, STA $60, LDA $62, STA $64, LDA #$1E), which runs into the map drawing loop at $C80F; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $5A,$85,$5C,$A5,$5E,$85,$60,$A5,$62,$85,$64,$A9,$1E
LC80F:
    PHA                         ; C80F
    LDA CamScreenCol            ; C810
    STA MapScreenCol            ; C812
    LDA CamMetaCol              ; C814
    STA MapMetaCol              ; C816
    LDA CamTileCol              ; C818
    STA MapTileCol              ; C81A
    JSR BuildMapRow             ; C81C
    JSR WaitVBlankStart         ; C81F
    JSR UploadMapRow            ; C822
    INC MapTileRow              ; C825
    LDA MapTileRow              ; C827
    CMP #$1E                    ; C829
    BNE LC82F                   ; C82B
    LDA #$00                    ; C82D
LC82F:
    STA MapTileRow              ; C82F
    AND #$01                    ; C831
    BNE LC843                   ; C833
    INC MapMetaRow              ; C835
    LDA MapMetaRow              ; C837
    CMP #$10                    ; C839
    BCC LC843                   ; C83B
    LDA #$00                    ; C83D
    STA MapMetaRow              ; C83F
    INC MapScreenRow            ; C841
LC843:
    PLA                         ; C843
    SEC                         ; C844
    SBC #$01                    ; C845
    BNE LC80F                   ; C847
    RTS                         ; C849
DrawMapScreen:
    LDA CamScreenCol            ; C84A
    STA MapScreenCol            ; C84C
    LDA CamMetaCol              ; C84E
    STA MapMetaCol              ; C850
    LDA CamTileCol              ; C852
    STA MapTileCol              ; C854
    LDA #$20                    ; C856
LC858:
    PHA                         ; C858
    LDA CamScreenRow            ; C859
    STA MapScreenRow            ; C85B
    LDA CamMetaRow              ; C85D
    STA MapMetaRow              ; C85F
    LDA CamTileRow              ; C861
    STA MapTileRow              ; C863
    JSR BuildMapColumn          ; C865
    JSR WaitVBlankStart         ; C868
    JSR UploadMapColumn         ; C86B
    JSR FlushVramQueue          ; C86E
    INC MapTileCol              ; C871
    LDA MapTileCol              ; C873
    AND #$3F                    ; C875
    STA MapTileCol              ; C877
    AND #$01                    ; C879
    BNE LC88B                   ; C87B
    INC MapMetaCol              ; C87D
    LDA MapMetaCol              ; C87F
    CMP #$10                    ; C881
    BCC LC88B                   ; C883
    LDA #$00                    ; C885
    STA MapMetaCol              ; C887
    INC MapScreenCol            ; C889
LC88B:
    PLA                         ; C88B
    SEC                         ; C88C
    SBC #$01                    ; C88D
    BNE LC858                   ; C88F
    RTS                         ; C891
BuildMapRow:
    JSR MapRowOffset            ; C892
    LDA #$10                    ; C895
    STA HitHalfWidth            ; C897
LC899:
    JSR MapScreenIndex          ; C899
    JSR MapMetatileOffset       ; C89C
    JSR GetMapMetatile          ; C89F
    LDA MapTileCol              ; C8A2
    AND #$1F                    ; C8A4
    TAX                         ; C8A6
    LDA ($04),Y                 ; C8A7
    STA MapRowStrip,X           ; C8A9
    INY                         ; C8AC
    INX                         ; C8AD
    LDA ($04),Y                 ; C8AE
    STA MapRowStrip,X           ; C8B0
    JSR SetMetatileAttribute    ; C8B3
    INC MapTileCol              ; C8B6
    INC MapTileCol              ; C8B8
    LDA MapTileCol              ; C8BA
    AND #$1F                    ; C8BC
    STA MapTileCol              ; C8BE
    AND #$01                    ; C8C0
    BNE LC8D2                   ; C8C2
    INC MapMetaCol              ; C8C4
    LDA MapMetaCol              ; C8C6
    CMP #$10                    ; C8C8
    BCC LC8D2                   ; C8CA
    LDA #$00                    ; C8CC
    STA MapMetaCol              ; C8CE
    INC MapScreenCol            ; C8D0
LC8D2:
    DEC HitHalfWidth            ; C8D2
    BNE LC899                   ; C8D4
    LDA MapScrollRequest        ; C8D6
    ORA #$10                    ; C8D8
    STA MapScrollRequest        ; C8DA
    LDA MapTileRow              ; C8DC
    STA MapRowPpuAddr           ; C8DE
    LDA #$00                    ; C8E0
    STA MapRowPpuAddr+1         ; C8E2
    ASL MapRowPpuAddr           ; C8E4
    ROL MapRowPpuAddr+1         ; C8E6
    ASL MapRowPpuAddr           ; C8E8
    ROL MapRowPpuAddr+1         ; C8EA
    ASL MapRowPpuAddr           ; C8EC
    ROL MapRowPpuAddr+1         ; C8EE
    ASL MapRowPpuAddr           ; C8F0
    ROL MapRowPpuAddr+1         ; C8F2
    ASL MapRowPpuAddr           ; C8F4
    ROL MapRowPpuAddr+1         ; C8F6
    LDA MapRowPpuAddr+1         ; C8F8
    CLC                         ; C8FA
    ADC #$20                    ; C8FB
    STA MapRowPpuAddr+1         ; C8FD
    LDA #$23                    ; C8FF
    STA $01                     ; C901
    LDA MapTileCol              ; C903
    LSR A                       ; C905
    LSR A                       ; C906
    CLC                         ; C907
    ADC #$C0                    ; C908
    STA $00                     ; C90A
    LDA MapTileRow              ; C90C
    AND #$1C                    ; C90E
    ASL A                       ; C910
    CLC                         ; C911
    ADC $00                     ; C912
    STA $00                     ; C914
    LDA #$08                    ; C916
    STA $0F                     ; C918
    LDA $00                     ; C91A
    AND #$3F                    ; C91C
    TAY                         ; C91E
    LDX VramQueueTail           ; C91F
LC921:
    LDA $01                     ; C921
    STA VramQueueBytes,X        ; C923
    INX                         ; C926
    LDA $00                     ; C927
    STA VramQueueBytes,X        ; C929
    INX                         ; C92C
    LDA #$00                    ; C92D
    STA VramQueueBytes,X        ; C92F
    INX                         ; C932
    LDA AttrTableCopy,Y         ; C933
    STA VramQueueBytes,X        ; C936
    INX                         ; C939
    LDA $00                     ; C93A
    CLC                         ; C93C
    ADC #$01                    ; C93D
    STA $00                     ; C93F
    TYA                         ; C941
    CLC                         ; C942
    ADC #$01                    ; C943
    TAY                         ; C945
    DEC $0F                     ; C946
    BNE LC921                   ; C948
    STX VramQueueTail           ; C94A
    RTS                         ; C94C
BuildMapColumn:
    JSR MapRowOffset            ; C94D
    LDA #$0F                    ; C950
    STA HitHalfWidth            ; C952
LC954:
    JSR MapScreenIndex          ; C954
    JSR MapMetatileOffset       ; C957
    JSR GetMapMetatile          ; C95A
    LDA MapTileRow              ; C95D
    AND #$1F                    ; C95F
    TAX                         ; C961
    LDA ($04),Y                 ; C962
    STA MapColumnStrip,X        ; C964
    INY                         ; C967
    INY                         ; C968
    INX                         ; C969
    LDA ($04),Y                 ; C96A
    STA MapColumnStrip,X        ; C96C
    JSR SetMetatileAttribute_2  ; C96F
    INC MapTileRow              ; C972
    INC MapTileRow              ; C974
    LDA MapTileRow              ; C976
    CMP #$1E                    ; C978
    BNE LC97E                   ; C97A
    LDA #$00                    ; C97C
LC97E:
    STA MapTileRow              ; C97E
    AND #$01                    ; C980
    BNE LC992                   ; C982
    INC MapMetaRow              ; C984
    LDA MapMetaRow              ; C986
    CMP #$10                    ; C988
    BCC LC992                   ; C98A
    LDA #$00                    ; C98C
    STA MapMetaRow              ; C98E
    INC MapScreenRow            ; C990
LC992:
    DEC HitHalfWidth            ; C992
    BNE LC954                   ; C994
    LDA MapScrollRequest        ; C996
    ORA #$20                    ; C998
    STA MapScrollRequest        ; C99A
    LDA MapTileCol              ; C99C
    STA MapColPpuAddr           ; C99E
    LDA #$20                    ; C9A0
    STA MapColPpuAddr+1         ; C9A2
    LDA #$23                    ; C9A4
    STA $01                     ; C9A6
    LDA MapTileCol              ; C9A8
    LSR A                       ; C9AA
    LSR A                       ; C9AB
    CLC                         ; C9AC
    ADC #$C0                    ; C9AD
    STA $00                     ; C9AF
    LDA #$08                    ; C9B1
    STA $0F                     ; C9B3
    LDA MapTileCol              ; C9B5
    LSR A                       ; C9B7
    LSR A                       ; C9B8
    TAY                         ; C9B9
    LDX VramQueueTail           ; C9BA
LC9BC:
    LDA $01                     ; C9BC
    STA VramQueueBytes,X        ; C9BE
    INX                         ; C9C1
    LDA $00                     ; C9C2
    STA VramQueueBytes,X        ; C9C4
    INX                         ; C9C7
    LDA #$00                    ; C9C8
    STA VramQueueBytes,X        ; C9CA
    INX                         ; C9CD
    LDA AttrTableCopy,Y         ; C9CE
    STA VramQueueBytes,X        ; C9D1
    INX                         ; C9D4
    LDA $00                     ; C9D5
    CLC                         ; C9D7
    ADC #$08                    ; C9D8
    STA $00                     ; C9DA
    TYA                         ; C9DC
    CLC                         ; C9DD
    ADC #$08                    ; C9DE
    TAY                         ; C9E0
    DEC $0F                     ; C9E1
    BNE LC9BC                   ; C9E3
    STX VramQueueTail           ; C9E5
    RTS                         ; C9E7
MapRowOffset:
    LDA MapScreenRow            ; C9E8
    STA $00                     ; C9EA
    LDA MapWidth                ; C9EC
    ASL A                       ; C9EE
    STA $01                     ; C9EF
    JSR Multiply8x8             ; C9F1
    LDA MapScreenRow            ; C9F4
    STA $03                     ; C9F6
    RTS                         ; C9F8
MapScreenIndex:
; $17 = word index of the map screen: $02 + 2 * column screen $5D (adjusted by 2 * width $6B when row $5C differs from $03)
    LDA $02                     ; C9F9
    STA ScreenOffset            ; C9FB
    LDA MapScreenRow            ; C9FD
    CMP $03                     ; C9FF
    BEQ MapScreenIndexAddX      ; CA01
    BCC LCA13                   ; CA03
    LDA ScreenOffset            ; CA05
    CLC                         ; CA07
    ADC MapWidth                ; CA08
    CLC                         ; CA0A
    ADC MapWidth                ; CA0B
    STA ScreenOffset            ; CA0D
    JSR MapScreenIndexAddX      ; CA0F
    RTS                         ; CA12
LCA13:
    LDA ScreenOffset            ; CA13
    SEC                         ; CA15
    SBC MapWidth                ; CA16
    SEC                         ; CA18
    SBC MapWidth                ; CA19
    STA ScreenOffset            ; CA1B
    JSR MapScreenIndexAddX      ; CA1D
    RTS                         ; CA20
MapScreenIndexAddX:
; $17 += 2 * column screen $5D (tail of MapScreenIndex)
    LDA MapScreenCol            ; CA21
    ASL A                       ; CA23
    CLC                         ; CA24
    ADC ScreenOffset            ; CA25
    STA ScreenOffset            ; CA27
    RTS                         ; CA29
MapMetatileOffset:
    LDA MapMetaRow              ; CA2A
    ASL A                       ; CA2C
    ASL A                       ; CA2D
    ASL A                       ; CA2E
    ASL A                       ; CA2F
    CLC                         ; CA30
    ADC MapMetaCol              ; CA31
    STA CurObjSlot              ; CA33
    RTS                         ; CA35
GetMapMetatile:
    LDA ScreenOffset            ; CA36
    TAY                         ; CA38
    LDA (MapScreenTable),Y      ; CA39
    STA $04                     ; CA3B
    INY                         ; CA3D
    LDA (MapScreenTable),Y      ; CA3E
    STA $05                     ; CA40
    LDY CurObjSlot              ; CA42
    LDA ($04),Y                 ; CA44
    STA $04                     ; CA46
    STA $00                     ; CA48
    LDA #$00                    ; CA4A
    STA $05                     ; CA4C
    STA $01                     ; CA4E
    ASL $04                     ; CA50
    ROL $05                     ; CA52
    ASL $04                     ; CA54
    ROL $05                     ; CA56
    LDA $04                     ; CA58
    CLC                         ; CA5A
    ADC $00                     ; CA5B
    STA $04                     ; CA5D
    LDA $05                     ; CA5F
    ADC $01                     ; CA61
    STA $05                     ; CA63
    LDA $04                     ; CA65
    CLC                         ; CA67
    ADC MapMetatileTable        ; CA68
    STA $04                     ; CA6A
    LDA $05                     ; CA6C
    ADC MapMetatileTable+1      ; CA6E
    STA $05                     ; CA70
    LDA MapTileRow              ; CA72
    AND #$01                    ; CA74
    ASL A                       ; CA76
    TAY                         ; CA77
    LDA MapTileCol              ; CA78
    AND #$01                    ; CA7A
    BEQ LCA7F                   ; CA7C
    INY                         ; CA7E
LCA7F:
    RTS                         ; CA7F
; data region $03CA80-$03CA80 (unused): bank 01E $CA80: opcode of LDA $17, the first instruction of the library routine $CA80 whose remaining bytes are the unused region at $03CA81; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $CA80; its CPU-read flag alone is the discarded read after the RTS at $CA7F
    .byte $A5
; data region $03CA81-$03CA8D (unused): two library routines at $CA80 and $CAF4 that nothing calls: each looks up a metatile through the collision table ($74) and the quadrant table ($78) and stores its two bytes into the map buffer $7C00 (one horizontally, one vertically), the same code as $D285/$D2F9 in Egg Catcher; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $17,$A8,$B1,$74,$85,$04,$C8,$B1,$74,$85,$05,$A4,$16,$B1,$04,$85
    .byte $04,$A9,$00,$85,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5,$04,$18
    .byte $65,$78,$85,$04,$A5,$05,$65,$79,$85,$05,$A5
; data region $03CAAC-$03CB01 (unused): two library routines at $CA80 and $CAF4 that nothing calls: each looks up a metatile through the collision table ($74) and the quadrant table ($78) and stores its two bytes into the map buffer $7C00 (one horizontally, one vertically), the same code as $D285/$D2F9 in Egg Catcher; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $64,$29,$01,$0A,$A8,$A5,$65,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $B1,$04,$48,$A5,$64,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05,$06
    .byte $04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$A5
    .byte $04,$18,$65,$65,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0,$00
    .byte $91,$04,$68,$A0,$01,$91,$04,$60,$A5,$17,$A8,$B1,$74,$85,$04,$C8
    .byte $B1,$74,$85,$05,$A4,$16,$B1,$04,$85,$04,$A9,$00,$85,$05,$06,$04
    .byte $26,$05,$06,$04,$26,$05,$A5,$04,$18,$65,$78,$85,$04,$A5,$05,$65
    .byte $79,$85,$05,$A5
; data region $03CB20-$03CB68 (unused): two library routines at $CA80 and $CAF4 that nothing calls: each looks up a metatile through the collision table ($74) and the quadrant table ($78) and stores its two bytes into the map buffer $7C00 (one horizontally, one vertically), the same code as $D285/$D2F9 in Egg Catcher; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $64,$29,$01,$0A,$A8,$A5,$65,$29,$01,$F0,$01,$C8,$B1,$04,$48,$C8
    .byte $C8,$B1,$04,$48,$A5,$64,$85,$04,$A9,$00,$85,$05,$06,$04,$26,$05
    .byte $06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05,$06,$04,$26,$05
    .byte $A5,$04,$18,$65,$65,$85,$04,$A5,$05,$18,$69,$7C,$85,$05,$68,$A0
    .byte $00,$91,$04,$68,$A0,$20,$91,$04,$60
UpdateMapScroll:
; when $83 = $80: map bank in, UpdateScreenScrollFlags, edge limits, ApplyMapScroll, the four DrawMapEdge*, MoveMapCamera; camera $88/$89 += $7A, $8A/$8B += $7B
    LDA MapScrollRequest        ; CB69
    CMP #$00                    ; CB6B
    BEQ LCBCB                   ; CB6D
    CMP #$FF                    ; CB6F
    BEQ LCBCB                   ; CB71
    CMP #$80                    ; CB73
    BNE LCBCB                   ; CB75
    LDA MapBank                 ; CB77
    STA Bank8000Number          ; CB79
    JSR MapRom8000              ; CB7B
    JSR UpdateScreenScrollFlags ; CB7E
    JSR LimitMapScrollX         ; CB81
    JSR LimitMapScrollX_2       ; CB84
    JSR ApplyMapScroll          ; CB87
    JSR DrawMapEdgeRight        ; CB8A
    JSR DrawMapEdgeLeft         ; CB8D
    JSR DrawMapEdgeBottom       ; CB90
    JSR DrawMapEdgeTop          ; CB93
    JSR MoveMapCamera           ; CB96
    LDA #$00                    ; CB99
    STA $01                     ; CB9B
    LDA MapSpeedY               ; CB9D
    BPL LCBA5                   ; CB9F
    LDA #$FF                    ; CBA1
    STA $01                     ; CBA3
LCBA5:
    LDA CameraY                 ; CBA5
    CLC                         ; CBA7
    ADC MapSpeedY               ; CBA8
    STA CameraY                 ; CBAA
    LDA CameraY+1               ; CBAC
    ADC $01                     ; CBAE
    STA CameraY+1               ; CBB0
    LDA #$00                    ; CBB2
    STA $01                     ; CBB4
    LDA MapSpeedX               ; CBB6
    BPL LCBBE                   ; CBB8
    LDA #$FF                    ; CBBA
    STA $01                     ; CBBC
LCBBE:
    LDA CameraX                 ; CBBE
    CLC                         ; CBC0
    ADC MapSpeedX               ; CBC1
    STA CameraX                 ; CBC3
    LDA CameraX+1               ; CBC5
    ADC $01                     ; CBC7
    STA CameraX+1               ; CBC9
LCBCB:
    RTS                         ; CBCB
ApplyMapScroll:
    LDA MapScrollFlags          ; CBCC
    AND #$01                    ; CBCE
    BEQ LCBEC                   ; CBD0
    LDA MapSpeedX               ; CBD2
    CMP #$80                    ; CBD4
    BCS LCBEC                   ; CBD6
    LDA ScrollXPos              ; CBD8
    CLC                         ; CBDA
    ADC MapSpeedX               ; CBDB
    STA ScrollXPos              ; CBDD
    LSR A                       ; CBDF
    LSR A                       ; CBE0
    LSR A                       ; CBE1
    CMP CamTileCol              ; CBE2
    BEQ LCBEC                   ; CBE4
    LDA MapScrollRequest        ; CBE6
    ORA #$01                    ; CBE8
    STA MapScrollRequest        ; CBEA
LCBEC:
    LDA MapScrollFlags          ; CBEC
    AND #$02                    ; CBEE
    BEQ LCC0C                   ; CBF0
    LDA MapSpeedX               ; CBF2
    CMP #$80                    ; CBF4
    BCC LCC0C                   ; CBF6
    LDA ScrollXPos              ; CBF8
    CLC                         ; CBFA
    ADC MapSpeedX               ; CBFB
    STA ScrollXPos              ; CBFD
    LSR A                       ; CBFF
    LSR A                       ; CC00
    LSR A                       ; CC01
    CMP CamTileCol              ; CC02
    BEQ LCC0C                   ; CC04
    LDA MapScrollRequest        ; CC06
    ORA #$02                    ; CC08
    STA MapScrollRequest        ; CC0A
LCC0C:
    LDA MapScrollFlags          ; CC0C
    AND #$04                    ; CC0E
    BEQ LCC32                   ; CC10
    LDA MapSpeedY               ; CC12
    CMP #$80                    ; CC14
    BCS LCC32                   ; CC16
    LDA ScrollYPos              ; CC18
    CLC                         ; CC1A
    ADC MapSpeedY               ; CC1B
    CMP #$F0                    ; CC1D
    BCC LCC23                   ; CC1F
    LDA #$00                    ; CC21
LCC23:
    STA ScrollYPos              ; CC23
    LSR A                       ; CC25
    LSR A                       ; CC26
    LSR A                       ; CC27
    CMP CamTileRow              ; CC28
    BEQ LCC32                   ; CC2A
    LDA MapScrollRequest        ; CC2C
    ORA #$04                    ; CC2E
    STA MapScrollRequest        ; CC30
LCC32:
    LDA MapScrollFlags          ; CC32
    AND #$08                    ; CC34
    BEQ LCC57                   ; CC36
    LDA MapSpeedY               ; CC38
    CMP #$80                    ; CC3A
    BCC LCC57                   ; CC3C
    LDA ScrollYPos              ; CC3E
    CLC                         ; CC40
    ADC MapSpeedY               ; CC41
    BCS LCC48                   ; CC43
    SEC                         ; CC45
    SBC #$10                    ; CC46
LCC48:
    STA ScrollYPos              ; CC48
    LSR A                       ; CC4A
    LSR A                       ; CC4B
    LSR A                       ; CC4C
    CMP CamTileRow              ; CC4D
    BEQ LCC57                   ; CC4F
    LDA MapScrollRequest        ; CC51
    ORA #$08                    ; CC53
    STA MapScrollRequest        ; CC55
LCC57:
    RTS                         ; CC57
MoveMapCamera:
    LDA MapScrollRequest        ; CC58
    AND #$01                    ; CC5A
    BEQ LCC88                   ; CC5C
    INC CamTileCol              ; CC5E
    LDA CamTileCol              ; CC60
    AND #$1F                    ; CC62
    STA CamTileCol              ; CC64
    AND #$01                    ; CC66
    BNE LCC88                   ; CC68
    INC CamMetaCol              ; CC6A
    LDA CamMetaCol              ; CC6C
    CMP #$10                    ; CC6E
    BCC LCC88                   ; CC70
    LDA #$00                    ; CC72
    STA CamMetaCol              ; CC74
    INC CamScreenCol            ; CC76
    LDA SubGameNumber           ; CC78
    AND #$40                    ; CC7A
    BEQ LCC88                   ; CC7C
    LDA CamScreenCol            ; CC7E
    CMP MapWidth                ; CC80
    BNE LCC88                   ; CC82
    LDA #$00                    ; CC84
    STA CamScreenCol            ; CC86
LCC88:
    LDA MapScrollRequest        ; CC88
    AND #$02                    ; CC8A
    BEQ LCCBB                   ; CC8C
    DEC CamTileCol              ; CC8E
    LDA CamTileCol              ; CC90
    AND #$1F                    ; CC92
    STA CamTileCol              ; CC94
    AND #$01                    ; CC96
    BEQ LCCBB                   ; CC98
    DEC CamMetaCol              ; CC9A
    LDA CamMetaCol              ; CC9C
    CMP #$FF                    ; CC9E
    BCC LCCBB                   ; CCA0
    LDA #$0F                    ; CCA2
    STA CamMetaCol              ; CCA4
    DEC CamScreenCol            ; CCA6
    LDA SubGameNumber           ; CCA8
    AND #$40                    ; CCAA
    BEQ LCCBB                   ; CCAC
    LDA CamScreenCol            ; CCAE
    CMP #$FF                    ; CCB0
    BNE LCCBB                   ; CCB2
    LDA MapWidth                ; CCB4
    SEC                         ; CCB6
    SBC #$01                    ; CCB7
    STA CamScreenCol            ; CCB9
LCCBB:
    LDA MapScrollRequest        ; CCBB
    AND #$04                    ; CCBD
    BEQ LCCEF                   ; CCBF
    INC CamTileRow              ; CCC1
    LDA CamTileRow              ; CCC3
    CMP #$1E                    ; CCC5
    BNE LCCCB                   ; CCC7
    LDA #$00                    ; CCC9
LCCCB:
    STA CamTileRow              ; CCCB
    AND #$01                    ; CCCD
    BNE LCCEF                   ; CCCF
    INC CamMetaRow              ; CCD1
    LDA CamMetaRow              ; CCD3
    CMP #$10                    ; CCD5
    BCC LCCEF                   ; CCD7
    LDA #$00                    ; CCD9
    STA CamMetaRow              ; CCDB
    INC CamScreenRow            ; CCDD
    LDA SubGameNumber           ; CCDF
    AND #$80                    ; CCE1
    BEQ LCCEF                   ; CCE3
    LDA CamScreenRow            ; CCE5
    CMP MapHeight               ; CCE7
    BNE LCCEF                   ; CCE9
    LDA #$00                    ; CCEB
    STA CamScreenRow            ; CCED
LCCEF:
    LDA MapScrollRequest        ; CCEF
    AND #$08                    ; CCF1
    BEQ LCD26                   ; CCF3
    DEC CamTileRow              ; CCF5
    LDA CamTileRow              ; CCF7
    CMP #$FF                    ; CCF9
    BNE LCCFF                   ; CCFB
    LDA #$1D                    ; CCFD
LCCFF:
    STA CamTileRow              ; CCFF
    AND #$01                    ; CD01
    BEQ LCD26                   ; CD03
    DEC CamMetaRow              ; CD05
    LDA CamMetaRow              ; CD07
    CMP #$FF                    ; CD09
    BCC LCD26                   ; CD0B
    LDA #$0F                    ; CD0D
    STA CamMetaRow              ; CD0F
    DEC CamScreenRow            ; CD11
    LDA SubGameNumber           ; CD13
    AND #$80                    ; CD15
    BEQ LCD26                   ; CD17
    LDA CamScreenRow            ; CD19
    CMP #$FF                    ; CD1B
    BNE LCD26                   ; CD1D
    LDA MapHeight               ; CD1F
    SEC                         ; CD21
    SBC #$01                    ; CD22
    STA CamScreenRow            ; CD24
LCD26:
    RTS                         ; CD26
DrawMapEdgeRight:
    LDA MapScrollRequest        ; CD27
    AND #$01                    ; CD29
    BEQ LCD65                   ; CD2B
    LDA CamScreenRow            ; CD2D
    STA MapScreenRow            ; CD2F
    LDA CamScreenCol            ; CD31
    STA MapScreenCol            ; CD33
    LDA CamMetaRow              ; CD35
    STA MapMetaRow              ; CD37
    LDA CamMetaCol              ; CD39
    CLC                         ; CD3B
    ADC #$10                    ; CD3C
    CMP #$10                    ; CD3E
    BCC LCD53                   ; CD40
    INC MapScreenCol            ; CD42
    PHA                         ; CD44
    LDA MapScreenCol            ; CD45
    CMP MapWidth                ; CD47
    BNE LCD4F                   ; CD49
    LDA #$00                    ; CD4B
    STA MapScreenCol            ; CD4D
LCD4F:
    PLA                         ; CD4F
    SEC                         ; CD50
    SBC #$10                    ; CD51
LCD53:
    STA MapMetaCol              ; CD53
    LDA CamTileRow              ; CD55
    STA MapTileRow              ; CD57
    LDA CamTileCol              ; CD59
    CLC                         ; CD5B
    ADC #$20                    ; CD5C
    AND #$1F                    ; CD5E
    STA MapTileCol              ; CD60
    JSR BuildMapColumn          ; CD62
LCD65:
    RTS                         ; CD65
DrawMapEdgeLeft:
    LDA MapScrollRequest        ; CD66
    AND #$02                    ; CD68
    BEQ LCD87                   ; CD6A
    LDA CamScreenRow            ; CD6C
    STA MapScreenRow            ; CD6E
    LDA CamScreenCol            ; CD70
    STA MapScreenCol            ; CD72
    LDA CamMetaRow              ; CD74
    STA MapMetaRow              ; CD76
    LDA CamMetaCol              ; CD78
    STA MapMetaCol              ; CD7A
    LDA CamTileRow              ; CD7C
    STA MapTileRow              ; CD7E
    LDA CamTileCol              ; CD80
    STA MapTileCol              ; CD82
    JSR BuildMapColumn          ; CD84
LCD87:
    RTS                         ; CD87
DrawMapEdgeBottom:
; $83 bit 2: builds the row that came into view at the bottom (BuildMapRow)
    LDA MapScrollRequest        ; CD88
    AND #$04                    ; CD8A
    BEQ LCDCB                   ; CD8C
    LDA CamScreenRow            ; CD8E
    STA MapScreenRow            ; CD90
    LDA CamScreenCol            ; CD92
    STA MapScreenCol            ; CD94
    LDA CamMetaRow              ; CD96
    CLC                         ; CD98
    ADC #$0F                    ; CD99
    CMP #$10                    ; CD9B
    BCC LCDB0                   ; CD9D
    INC MapScreenRow            ; CD9F
    PHA                         ; CDA1
    LDA MapScreenRow            ; CDA2
    CMP MapHeight               ; CDA4
    BNE LCDAC                   ; CDA6
    LDA #$00                    ; CDA8
    STA MapScreenRow            ; CDAA
LCDAC:
    PLA                         ; CDAC
    SEC                         ; CDAD
    SBC #$10                    ; CDAE
LCDB0:
    STA MapMetaRow              ; CDB0
    LDA CamMetaCol              ; CDB2
    STA MapMetaCol              ; CDB4
    LDA CamTileRow              ; CDB6
    CLC                         ; CDB8
    ADC #$1E                    ; CDB9
    CMP #$1E                    ; CDBB
    BCC LCDC2                   ; CDBD
    SEC                         ; CDBF
    SBC #$1E                    ; CDC0
LCDC2:
    STA MapTileRow              ; CDC2
    LDA CamTileCol              ; CDC4
    STA MapTileCol              ; CDC6
    JSR BuildMapRow             ; CDC8
LCDCB:
    RTS                         ; CDCB
DrawMapEdgeTop:
    LDA MapScrollRequest        ; CDCC
    AND #$08                    ; CDCE
    BEQ LCDED                   ; CDD0
    LDA CamScreenRow            ; CDD2
    STA MapScreenRow            ; CDD4
    LDA CamScreenCol            ; CDD6
    STA MapScreenCol            ; CDD8
    LDA CamMetaRow              ; CDDA
    STA MapMetaRow              ; CDDC
    LDA CamMetaCol              ; CDDE
    STA MapMetaCol              ; CDE0
    LDA CamTileRow              ; CDE2
    STA MapTileRow              ; CDE4
    LDA CamTileCol              ; CDE6
    STA MapTileCol              ; CDE8
    JSR BuildMapRow             ; CDEA
LCDED:
    RTS                         ; CDED
LimitMapScrollX:
    LDA SubGameNumber           ; CDEE
    AND #$40                    ; CDF0
    BNE LCE31                   ; CDF2
    LDA MapSpeedX               ; CDF4
    CMP #$80                    ; CDF6
    BCS LCE13                   ; CDF8
    LDA #$10                    ; CDFA
    STA $0F                     ; CDFC
    JSR CheckMapRightEdge       ; CDFE
    BCC LCE13                   ; CE01
    LDA ScrollXPos              ; CE03
    AND #$0F                    ; CE05
    BEQ LCE0F                   ; CE07
    LDA MapScrollFlags          ; CE09
    AND #$01                    ; CE0B
    BNE LCE13                   ; CE0D
LCE0F:
    LDA #$00                    ; CE0F
    STA MapSpeedX               ; CE11
LCE13:
    LDA MapSpeedX               ; CE13
    CMP #$80                    ; CE15
    BCC LCE31                   ; CE17
    LDA CamScreenCol            ; CE19
    BNE LCE31                   ; CE1B
    LDA CamMetaCol              ; CE1D
    BNE LCE31                   ; CE1F
    LDA ScrollXPos              ; CE21
    AND #$0F                    ; CE23
    BEQ LCE2D                   ; CE25
    LDA MapScrollFlags          ; CE27
    AND #$02                    ; CE29
    BNE LCE31                   ; CE2B
LCE2D:
    LDA #$00                    ; CE2D
    STA MapSpeedX               ; CE2F
LCE31:
    LDA SubGameNumber           ; CE31
    AND #$80                    ; CE33
    BNE LCE74                   ; CE35
    LDA MapSpeedY               ; CE37
    CMP #$80                    ; CE39
    BCS LCE56                   ; CE3B
    LDA #$0F                    ; CE3D
    STA $0F                     ; CE3F
    JSR CheckMapBottomEdge      ; CE41
    BCC LCE56                   ; CE44
    LDA ScrollYPos              ; CE46
    AND #$0F                    ; CE48
    BEQ LCE52                   ; CE4A
    LDA MapScrollFlags          ; CE4C
    AND #$04                    ; CE4E
    BNE LCE56                   ; CE50
LCE52:
    LDA #$00                    ; CE52
    STA MapSpeedY               ; CE54
LCE56:
    LDA MapSpeedY               ; CE56
    CMP #$80                    ; CE58
    BCC LCE74                   ; CE5A
    LDA CamScreenRow            ; CE5C
    BNE LCE74                   ; CE5E
    LDA CamMetaRow              ; CE60
    BNE LCE74                   ; CE62
    LDA ScrollYPos              ; CE64
    AND #$0F                    ; CE66
    BEQ LCE70                   ; CE68
    LDA MapScrollFlags          ; CE6A
    AND #$08                    ; CE6C
    BNE LCE74                   ; CE6E
LCE70:
    LDA #$00                    ; CE70
    STA MapSpeedY               ; CE72
LCE74:
    RTS                         ; CE74
GetMapScreenInfo:
    LDA MapScreenRow            ; CE75
    STA $00                     ; CE77
    LDA MapWidth                ; CE79
    STA $01                     ; CE7B
    JSR Multiply8x8             ; CE7D
    LDA $02                     ; CE80
    CLC                         ; CE82
    ADC MapScreenCol            ; CE83
    TAY                         ; CE85
    LDA (MapScreenInfoTable),Y  ; CE86
    RTS                         ; CE88
LimitMapScrollX_2:
    LDA SubGameNumber           ; CE89
    AND #$40                    ; CE8B
    BNE LCEFE                   ; CE8D
    LDA MapSpeedX               ; CE8F
    CMP #$80                    ; CE91
    BCS LCEC8                   ; CE93
    LDA MapTileCol              ; CE95
    AND #$01                    ; CE97
    BEQ LCEC8                   ; CE99
    LDA ScrollXPos              ; CE9B
    CLC                         ; CE9D
    ADC MapSpeedX               ; CE9E
    LSR A                       ; CEA0
    LSR A                       ; CEA1
    LSR A                       ; CEA2
    CMP MapTileCol              ; CEA3
    BEQ LCEC8                   ; CEA5
    LDA #$11                    ; CEA7
    STA $0F                     ; CEA9
    JSR CheckMapRightEdge       ; CEAB
    BCS LCEBF                   ; CEAE
    LDA MapMetaCol              ; CEB0
    CMP #$0F                    ; CEB2
    BCC LCEC8                   ; CEB4
    INC MapScreenCol            ; CEB6
    JSR GetMapScreenInfo        ; CEB8
    AND #$01                    ; CEBB
    BNE LCEC8                   ; CEBD
LCEBF:
    LDA #$08                    ; CEBF
    SEC                         ; CEC1
    SBC ScrollXPos              ; CEC2
    AND #$07                    ; CEC4
    STA MapSpeedX               ; CEC6
LCEC8:
    LDA MapSpeedX               ; CEC8
    CMP #$80                    ; CECA
    BCC LCEFE                   ; CECC
    LDA MapTileCol              ; CECE
    AND #$01                    ; CED0
    BNE LCEFE                   ; CED2
    LDA ScrollXPos              ; CED4
    CLC                         ; CED6
    ADC MapSpeedX               ; CED7
    LSR A                       ; CED9
    LSR A                       ; CEDA
    LSR A                       ; CEDB
    CMP MapTileCol              ; CEDC
    BEQ LCEFE                   ; CEDE
    LDA MapScreenCol            ; CEE0
    ORA MapMetaCol              ; CEE2
    BEQ LCEF3                   ; CEE4
    LDA MapMetaCol              ; CEE6
    BNE LCEFE                   ; CEE8
    DEC MapScreenCol            ; CEEA
    JSR GetMapScreenInfo        ; CEEC
    AND #$02                    ; CEEF
    BNE LCEFE                   ; CEF1
LCEF3:
    LDA ScrollXPos              ; CEF3
    AND #$07                    ; CEF5
    EOR #$FF                    ; CEF7
    CLC                         ; CEF9
    ADC #$01                    ; CEFA
    STA MapSpeedX               ; CEFC
LCEFE:
    LDA SubGameNumber           ; CEFE
    AND #$80                    ; CF00
    BNE LCF73                   ; CF02
    LDA MapSpeedY               ; CF04
    CMP #$80                    ; CF06
    BCS LCF3D                   ; CF08
    LDA MapTileRow              ; CF0A
    AND #$01                    ; CF0C
    BEQ LCF3D                   ; CF0E
    LDA ScrollYPos              ; CF10
    CLC                         ; CF12
    ADC MapSpeedY               ; CF13
    LSR A                       ; CF15
    LSR A                       ; CF16
    LSR A                       ; CF17
    CMP MapTileRow              ; CF18
    BEQ LCF3D                   ; CF1A
    LDA #$10                    ; CF1C
    STA $0F                     ; CF1E
    JSR CheckMapBottomEdge      ; CF20
    BCS LCF34                   ; CF23
    LDA MapMetaRow              ; CF25
    CMP #$0E                    ; CF27
    BCC LCF3D                   ; CF29
    INC MapScreenRow            ; CF2B
    JSR GetMapScreenInfo        ; CF2D
    AND #$04                    ; CF30
    BNE LCF3D                   ; CF32
LCF34:
    LDA #$08                    ; CF34
    SEC                         ; CF36
    SBC ScrollYPos              ; CF37
    AND #$07                    ; CF39
    STA MapSpeedY               ; CF3B
LCF3D:
    LDA MapSpeedY               ; CF3D
    CMP #$80                    ; CF3F
    BCC LCF73                   ; CF41
    LDA MapTileRow              ; CF43
    AND #$01                    ; CF45
    BNE LCF73                   ; CF47
    LDA ScrollYPos              ; CF49
    CLC                         ; CF4B
    ADC MapSpeedY               ; CF4C
    LSR A                       ; CF4E
    LSR A                       ; CF4F
    LSR A                       ; CF50
    CMP MapTileRow              ; CF51
    BEQ LCF73                   ; CF53
    LDA MapScreenRow            ; CF55
    ORA MapMetaRow              ; CF57
    BEQ LCF68                   ; CF59
    LDA MapMetaRow              ; CF5B
    BNE LCF73                   ; CF5D
    DEC MapScreenRow            ; CF5F
    JSR GetMapScreenInfo        ; CF61
    AND #$08                    ; CF64
    BNE LCF73                   ; CF66
LCF68:
    LDA ScrollYPos              ; CF68
    AND #$07                    ; CF6A
    EOR #$FF                    ; CF6C
    CLC                         ; CF6E
    ADC #$01                    ; CF6F
    STA MapSpeedY               ; CF71
LCF73:
    RTS                         ; CF73
UpdateScreenScrollFlags:
    LDA CamScreenRow            ; CF74
    STA MapScreenRow            ; CF76
    LDA CamScreenCol            ; CF78
    STA MapScreenCol            ; CF7A
    LDA CamMetaRow              ; CF7C
    STA MapMetaRow              ; CF7E
    LDA CamMetaCol              ; CF80
    STA MapMetaCol              ; CF82
    LDA CamTileRow              ; CF84
    STA MapTileRow              ; CF86
    LDA CamTileCol              ; CF88
    STA MapTileCol              ; CF8A
    LDA MapScrollFlags          ; CF8C
    AND #$50                    ; CF8E
    BNE LCFD0                   ; CF90
    LDA MapMetaRow              ; CF92
    BNE LCFB1                   ; CF94
    LDA MapTileRow              ; CF96
    AND #$01                    ; CF98
    BNE LCFB1                   ; CF9A
    LDA ScrollYPos              ; CF9C
    AND #$07                    ; CF9E
    BNE LCFB1                   ; CFA0
    LDA MapScrollFlags          ; CFA2
    AND #$03                    ; CFA4
    STA MapScrollFlags          ; CFA6
    JSR GetMapScreenInfo        ; CFA8
    AND #$0C                    ; CFAB
    ORA MapScrollFlags          ; CFAD
    STA MapScrollFlags          ; CFAF
LCFB1:
    LDA MapMetaCol              ; CFB1
    BNE LCFD0                   ; CFB3
    LDA MapTileCol              ; CFB5
    AND #$01                    ; CFB7
    BNE LCFD0                   ; CFB9
    LDA ScrollXPos              ; CFBB
    AND #$07                    ; CFBD
    BNE LCFD0                   ; CFBF
    LDA MapScrollFlags          ; CFC1
    AND #$0C                    ; CFC3
    STA MapScrollFlags          ; CFC5
    JSR GetMapScreenInfo        ; CFC7
    AND #$03                    ; CFCA
    ORA MapScrollFlags          ; CFCC
    STA MapScrollFlags          ; CFCE
LCFD0:
    RTS                         ; CFD0
CheckMapRightEdge:
; column (screen $5B * 16 + $5F + $0F) compared with the map width limit $8C/$8D; result in carry
    LDA CamScreenCol            ; CFD1
    STA $00                     ; CFD3
    LDA #$00                    ; CFD5
    STA $01                     ; CFD7
    ASL $00                     ; CFD9
    ROL $01                     ; CFDB
    ASL $00                     ; CFDD
    ROL $01                     ; CFDF
    ASL $00                     ; CFE1
    ROL $01                     ; CFE3
    ASL $00                     ; CFE5
    ROL $01                     ; CFE7
    LDA $00                     ; CFE9
    CLC                         ; CFEB
    ADC CamMetaCol              ; CFEC
    STA $00                     ; CFEE
    LDA $01                     ; CFF0
    ADC #$00                    ; CFF2
    STA $01                     ; CFF4
    LDA $00                     ; CFF6
    CLC                         ; CFF8
    ADC $0F                     ; CFF9
    STA $00                     ; CFFB
    LDA $01                     ; CFFD
    ADC #$00                    ; CFFF
    STA $01                     ; D001
    LDA $00                     ; D003
    SEC                         ; D005
    SBC MapRightLimit           ; D006
    LDA $01                     ; D008
    SBC MapRightLimit+1         ; D00A
    RTS                         ; D00C
CheckMapBottomEdge:
; row (screen $5A * 16 + $5E + $0F) compared with the map height limit $6C/$6D; result in carry
    LDA CamScreenRow            ; D00D
    STA $00                     ; D00F
    LDA #$00                    ; D011
    STA $01                     ; D013
    ASL $00                     ; D015
    ROL $01                     ; D017
    ASL $00                     ; D019
    ROL $01                     ; D01B
    ASL $00                     ; D01D
    ROL $01                     ; D01F
    ASL $00                     ; D021
    ROL $01                     ; D023
    LDA $00                     ; D025
    CLC                         ; D027
    ADC CamMetaRow              ; D028
    STA $00                     ; D02A
    LDA $01                     ; D02C
    ADC #$00                    ; D02E
    STA $01                     ; D030
    LDA $00                     ; D032
    CLC                         ; D034
    ADC $0F                     ; D035
    STA $00                     ; D037
    LDA $01                     ; D039
    ADC #$00                    ; D03B
    STA $01                     ; D03D
    LDA $00                     ; D03F
    SEC                         ; D041
    SBC MapBottomLimit          ; D042
    LDA $01                     ; D044
    SBC MapBottomLimit+1        ; D046
    RTS                         ; D048
SetMetatileAttribute:
    LDA MapTileRow              ; D049
    AND #$1C                    ; D04B
    ASL A                       ; D04D
    ASL A                       ; D04E
    ASL A                       ; D04F
    ORA MapTileCol              ; D050
    LSR A                       ; D052
    LSR A                       ; D053
    TAX                         ; D054
    LDA MapTileCol              ; D055
    AND #$02                    ; D057
    LSR A                       ; D059
    LSR A                       ; D05A
    PHP                         ; D05B
    LDA MapTileRow              ; D05C
    AND #$02                    ; D05E
    LSR A                       ; D060
    PLP                         ; D061
    ROL A                       ; D062
    ASL A                       ; D063
    ASL A                       ; D064
    LDY #$04                    ; D065
    CLC                         ; D067
    ADC ($04),Y                 ; D068
    TAY                         ; D06A
    LDA AttrTableCopy,X         ; D06B
    AND LD0B7,Y                 ; D06E
    ORA LD0A7,Y                 ; D071
    STA AttrTableCopy,X         ; D074
    RTS                         ; D077
SetMetatileAttribute_2:
    LDA MapTileRow              ; D078
    AND #$1C                    ; D07A
    ASL A                       ; D07C
    ASL A                       ; D07D
    ASL A                       ; D07E
    ORA MapTileCol              ; D07F
    LSR A                       ; D081
    LSR A                       ; D082
    TAX                         ; D083
    LDA MapTileCol              ; D084
    AND #$02                    ; D086
    LSR A                       ; D088
    LSR A                       ; D089
    PHP                         ; D08A
    LDA MapTileRow              ; D08B
    AND #$02                    ; D08D
    LSR A                       ; D08F
    PLP                         ; D090
    ROL A                       ; D091
    ASL A                       ; D092
    ASL A                       ; D093
    LDY #$04                    ; D094
    CLC                         ; D096
    ADC ($04),Y                 ; D097
    TAY                         ; D099
    LDA AttrTableCopy,X         ; D09A
    AND LD0B7,Y                 ; D09D
    ORA LD0A7,Y                 ; D0A0
    STA AttrTableCopy,X         ; D0A3
    RTS                         ; D0A6
LD0A7:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LD0B7:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
LD0C7:
    RTS                         ; D0C7
SpawnMapObjects:
; when $83 = $80: walks the map's object list (map record +4, 16 bytes each, index $8E) and spawns each entry in the camera's current 256x256 area ($88/$8A high bytes)
    LDA MapScrollRequest        ; D0C8
    CMP #$80                    ; D0CA
    BNE LD0C7                   ; D0CC
    LDA MapBank                 ; D0CE
    STA Bank8000Number          ; D0D0
    JSR MapRom8000              ; D0D2
LD0D5:
    LDA MapNumber               ; D0D5
    ASL A                       ; D0D7
    TAY                         ; D0D8
    LDA LC0D3,Y                 ; D0D9
    STA $02                     ; D0DC
    LDA LC0D3+1,Y               ; D0DE
    STA $03                     ; D0E1
    BCC LD0EF                   ; D0E3
    LDA LC1D2+1,Y               ; D0E5
    STA $02                     ; D0E8
    LDA LC1D4,Y                 ; D0EA
    STA $03                     ; D0ED
LD0EF:
    LDY #$04                    ; D0EF
    LDA ($02),Y                 ; D0F1
    STA $04                     ; D0F3
    INY                         ; D0F5
    LDA ($02),Y                 ; D0F6
    STA $05                     ; D0F8
    LDA MapObjectIndex          ; D0FA
    STA $00                     ; D0FC
    LDA #$00                    ; D0FE
    STA $01                     ; D100
    ASL $00                     ; D102
    ROL $01                     ; D104
    ASL $00                     ; D106
    ROL $01                     ; D108
    ASL $00                     ; D10A
    ROL $01                     ; D10C
    ASL $00                     ; D10E
    ROL $01                     ; D110
    LDA $04                     ; D112
    CLC                         ; D114
    ADC $00                     ; D115
    STA $02                     ; D117
    LDA $05                     ; D119
    ADC $01                     ; D11B
    STA $03                     ; D11D
    LDY #$00                    ; D11F
    LDA ($02),Y                 ; D121
    CMP #$FF                    ; D123
    BNE LD128                   ; D125
    RTS                         ; D127
LD128:
    STA ObjRecord               ; D128
    INY                         ; D12A
    LDA ($02),Y                 ; D12B
    STA ObjRecord+1             ; D12D
    INY                         ; D12F
    LDA ($02),Y                 ; D130
    STA ObjRecord+2             ; D132
    INY                         ; D134
    LDA ($02),Y                 ; D135
    STA ObjRecord+3             ; D137
    INY                         ; D139
    LDA ($02),Y                 ; D13A
    STA ObjRecord+4             ; D13C
    INY                         ; D13E
    LDA ($02),Y                 ; D13F
    STA ObjRecord+5             ; D141
    INY                         ; D143
    LDA ($02),Y                 ; D144
    STA ObjRecord+6             ; D146
    INY                         ; D148
    LDA ($02),Y                 ; D149
    STA ObjRecord+7             ; D14B
    INY                         ; D14D
    LDA ($02),Y                 ; D14E
    STA ObjRecord+8             ; D150
    INY                         ; D152
    LDA ($02),Y                 ; D153
    STA ObjRecord+9             ; D155
    INY                         ; D157
    LDA ($02),Y                 ; D158
    STA ObjRecord+10            ; D15A
    INY                         ; D15C
    LDA ($02),Y                 ; D15D
    STA ObjRecord+11            ; D15F
    INY                         ; D161
    LDA ($02),Y                 ; D162
    STA ObjRecord+12            ; D164
    INY                         ; D166
    LDA ($02),Y                 ; D167
    STA ObjRecord+13            ; D169
    INY                         ; D16B
    LDA ($02),Y                 ; D16C
    STA ObjRecord+14            ; D16E
    INY                         ; D170
    LDA ($02),Y                 ; D171
    STA ObjRecord+15            ; D173
    LDA ObjRecord+4             ; D175
    SEC                         ; D177
    SBC CameraY                 ; D178
    LDA ObjRecord+5             ; D17A
    SBC CameraY+1               ; D17C
    BNE LD199                   ; D17E
    LDA ObjRecord+6             ; D180
    SEC                         ; D182
    SBC CameraX                 ; D183
    LDA ObjRecord+7             ; D185
    SBC CameraX+1               ; D187
    BNE LD199                   ; D189
    LDA ObjRecord+8             ; D18B
    AND #$3F                    ; D18D
    STA ObjRecord+8             ; D18F
    JSR SpawnMapObject          ; D191
    INC MapObjectIndex          ; D194
    JMP LD0D5                   ; D196
LD199:
    RTS                         ; D199
SpawnMapObject:
; record at $A0; bits 4-5 of $A8 pick the slot group (jump table)
    LDA ObjRecord+8             ; D19A
    AND #$30                    ; D19C
    LSR A                       ; D19E
    LSR A                       ; D19F
    LSR A                       ; D1A0
    LSR A                       ; D1A1
    JSR JumpTableA              ; D1A2
    .word SpawnMapObjectSlots1to5; D1A5
    .word SpawnMapObjectNoSlots ; D1A7
    .word SpawnMapObjectNoSlots ; D1A9
    .word SpawnMapObjectSlots6to7; D1AB
SpawnMapObjectSlots1to5:
; $A8 &= $0F, SpawnObjectSlots1to5
    LDA ObjRecord+8             ; D1AD
    AND #$0F                    ; D1AF
    STA ObjRecord+8             ; D1B1
    LDA #$A0                    ; D1B3
    STA $04                     ; D1B5
    LDA #$00                    ; D1B7
    STA $05                     ; D1B9
    JSR DoNothing               ; D1BB
    JSR SpawnObjectSlots1to5    ; D1BE
    RTS                         ; D1C1
SpawnMapObjectNoSlots:
; $A8 &= $3F, SpawnObjectNoSlots (groups 1 and 2)
    LDA ObjRecord+8             ; D1C2
    AND #$3F                    ; D1C4
    STA ObjRecord+8             ; D1C6
    LDA #$A0                    ; D1C8
    STA $04                     ; D1CA
    LDA #$00                    ; D1CC
    STA $05                     ; D1CE
    JSR DoNothing               ; D1D0
    JSR SpawnObjectNoSlots      ; D1D3
    RTS                         ; D1D6
SpawnMapObjectSlots6to7:
; $A8 &= $0F, SpawnObjectSlots6to7
    LDA ObjRecord+8             ; D1D7
    AND #$0F                    ; D1D9
    STA ObjRecord+8             ; D1DB
    LDA #$A0                    ; D1DD
    STA $04                     ; D1DF
    LDA #$00                    ; D1E1
    STA $05                     ; D1E3
    JSR DoNothing               ; D1E5
    JSR SpawnObjectSlots6to7    ; D1E8
    RTS                         ; D1EB
HitCenterOfX:
; HitCenterYOfX and HitCenterXOfX: hitbox centre of object X in $12-$15, half sizes in $0E/$10
    JSR HitCenterYOfX           ; D1EC
    JSR HitCenterXOfX           ; D1EF
    RTS                         ; D1F2
HitCenterYOfX:
; $0E = (top $0530 + bottom $0540) / 2, $12/$13 = Y - top + $0E
    LDA ObjHitBottom,X          ; D1F3
    CLC                         ; D1F6
    ADC ObjHitTop,X             ; D1F7
    LSR A                       ; D1FA
    STA $0E                     ; D1FB
    LDA ObjYLo,X                ; D1FD
    SEC                         ; D200
    SBC ObjHitTop,X             ; D201
    STA HitCenterY              ; D204
    LDA ObjYHi,X                ; D206
    SBC #$00                    ; D209
    STA HitCenterY+1            ; D20B
    LDA HitCenterY              ; D20D
    CLC                         ; D20F
    ADC $0E                     ; D210
    STA HitCenterY              ; D212
    LDA HitCenterY+1            ; D214
    ADC #$00                    ; D216
    STA HitCenterY+1            ; D218
    RTS                         ; D21A
HitCenterXOfX:
; $10 = (left $0538 + right $0548) / 2, $14/$15 = X - left + $10
    LDA ObjHitRight,X           ; D21B
    CLC                         ; D21E
    ADC ObjHitLeft,X            ; D21F
    LSR A                       ; D222
    STA HitHalfWidth            ; D223
    LDA ObjXLo,X                ; D225
    SEC                         ; D228
    SBC ObjHitLeft,X            ; D229
    STA HitCenterX              ; D22C
    LDA ObjXHi,X                ; D22E
    SBC #$00                    ; D231
    STA HitCenterX+1            ; D233
    LDA HitCenterX              ; D235
    CLC                         ; D237
    ADC HitHalfWidth            ; D238
    STA HitCenterX              ; D23A
    LDA HitCenterX+1            ; D23C
    ADC #$00                    ; D23E
    STA HitCenterX+1            ; D240
    RTS                         ; D242
HitCenterOfY:
; HitCenterYOfY and HitCenterXOfY: hitbox centre of object Y in $06/$07 and $02/$03, half sizes in $00/$04
    JSR HitCenterYOfY           ; D243
    JSR HitCenterXOfY           ; D246
    RTS                         ; D249
HitCenterYOfY:
; $00 = half height, $06/$07 = Y - top + $00 (object Y)
    LDA ObjHitBottom,Y          ; D24A
    CLC                         ; D24D
    ADC ObjHitTop,Y             ; D24E
    LSR A                       ; D251
    STA $00                     ; D252
    LDA ObjYLo,Y                ; D254
    SEC                         ; D257
    SBC ObjHitTop,Y             ; D258
    STA $06                     ; D25B
    LDA ObjYHi,Y                ; D25D
    SBC #$00                    ; D260
    STA $07                     ; D262
    LDA $06                     ; D264
    CLC                         ; D266
    ADC $00                     ; D267
    STA $06                     ; D269
    LDA $07                     ; D26B
    ADC #$00                    ; D26D
    STA $07                     ; D26F
    RTS                         ; D271
HitCenterXOfY:
; $04 = half width, $02/$03 = X - left + $04 (object Y)
    LDA ObjHitRight,Y           ; D272
    CLC                         ; D275
    ADC ObjHitLeft,Y            ; D276
    LSR A                       ; D279
    STA $04                     ; D27A
    LDA ObjXLo,Y                ; D27C
    SEC                         ; D27F
    SBC ObjHitLeft,Y            ; D280
    STA $02                     ; D283
    LDA ObjXHi,Y                ; D285
    SBC #$00                    ; D288
    STA $03                     ; D28A
    LDA $02                     ; D28C
    CLC                         ; D28E
    ADC $04                     ; D28F
    STA $02                     ; D291
    LDA $03                     ; D293
    ADC #$00                    ; D295
    STA $03                     ; D297
    RTS                         ; D299
TestHitOverlap:
    LDA $0E                     ; D29A
    CLC                         ; D29C
    ADC $00                     ; D29D
    STA $00                     ; D29F
    LDA HitHalfWidth            ; D2A1
    CLC                         ; D2A3
    ADC $04                     ; D2A4
    STA $04                     ; D2A6
    LDA HitCenterY              ; D2A8
    SEC                         ; D2AA
    SBC $06                     ; D2AB
    STA $06                     ; D2AD
    LDA HitCenterY+1            ; D2AF
    SBC $07                     ; D2B1
    STA $07                     ; D2B3
    BPL LD2C8                   ; D2B5
    LDA $06                     ; D2B7
    EOR #$FF                    ; D2B9
    CLC                         ; D2BB
    ADC #$01                    ; D2BC
    STA $06                     ; D2BE
    LDA $07                     ; D2C0
    EOR #$FF                    ; D2C2
    ADC #$00                    ; D2C4
    STA $07                     ; D2C6
LD2C8:
    LDA HitCenterX              ; D2C8
    SEC                         ; D2CA
    SBC $02                     ; D2CB
    STA $02                     ; D2CD
    LDA HitCenterX+1            ; D2CF
    SBC $03                     ; D2D1
    STA $03                     ; D2D3
    BPL LD2E8                   ; D2D5
    LDA $02                     ; D2D7
    EOR #$FF                    ; D2D9
    CLC                         ; D2DB
    ADC #$01                    ; D2DC
    STA $02                     ; D2DE
    LDA $03                     ; D2E0
    EOR #$FF                    ; D2E2
    ADC #$00                    ; D2E4
    STA $03                     ; D2E6
LD2E8:
    LDA $07                     ; D2E8
    BNE LD2FB                   ; D2EA
    LDA $03                     ; D2EC
    BNE LD2FB                   ; D2EE
    LDA $00                     ; D2F0
    CMP $06                     ; D2F2
    BCC LD2FC                   ; D2F4
    LDA $04                     ; D2F6
    CMP $02                     ; D2F8
    RTS                         ; D2FA
LD2FB:
    CLC                         ; D2FB
LD2FC:
    RTS                         ; D2FC
RecordHit:
; $04F0 of each object = the other's slot | $40; each HP $04D8 (unless $FF) -= the other's damage $04E0, floored at 0
    TXA                         ; D2FD
    ORA #$40                    ; D2FE
    STA ObjHitBy,Y              ; D300
    TYA                         ; D303
    ORA #$40                    ; D304
    STA ObjHitBy,X              ; D306
    LDA ObjHealth,X             ; D309
    CMP #$FF                    ; D30C
    BEQ LD31B                   ; D30E
    SEC                         ; D310
    SBC ObjDamage,Y             ; D311
    BCS LD318                   ; D314
    LDA #$00                    ; D316
LD318:
    STA ObjHealth,X             ; D318
LD31B:
    LDA ObjHealth,Y             ; D31B
    CMP #$FF                    ; D31E
    BEQ LD32D                   ; D320
    SEC                         ; D322
    SBC ObjDamage,X             ; D323
    BCS LD32A                   ; D326
    LDA #$00                    ; D328
LD32A:
    STA ObjHealth,Y             ; D32A
LD32D:
    RTS                         ; D32D
    LDX #$00                    ; D32E
LD330:
    LDA ObjHitClass,X           ; D330
    AND #$0F                    ; D333
    BEQ LD35A                   ; D335
    JSR HitCenterOfX            ; D337
    LDY #$08                    ; D33A
LD33C:
    TYA                         ; D33C
    EOR FrameCount              ; D33D
    AND #$01                    ; D33F
    BNE LD355                   ; D341
    LDA ObjHitClass,Y           ; D343
    AND #$0F                    ; D346
    BEQ LD355                   ; D348
    JSR HitCenterOfY            ; D34A
    JSR TestHitOverlap          ; D34D
    BCC LD355                   ; D350
    JSR RecordHit               ; D352
LD355:
    INY                         ; D355
    CPY #$08                    ; D356
    BNE LD33C                   ; D358
LD35A:
    INX                         ; D35A
    CPX #$01                    ; D35B
    BNE LD330                   ; D35D
    RTS                         ; D35F
CheckPlayerHitsSlots1to5:
; object 0 against objects 1-5 on alternate frames (TestHitOverlap, RecordHit); Motor Rally doubles object 0's X for the test
    LDX #$00                    ; D360
LD362:
    LDA ObjHitClass,X           ; D362
    AND #$0F                    ; D365
    BEQ LD3AA                   ; D367
    LDA ObjXLo,X                ; D369
    PHA                         ; D36C
    LDA ObjXHi,X                ; D36D
    PHA                         ; D370
    LDA SubGameNumber           ; D371
    AND #$0F                    ; D373
    CMP #$01                    ; D375
    BNE LD37F                   ; D377
    ASL ObjXLo,X                ; D379
    ROL ObjXHi,X                ; D37C
LD37F:
    JSR HitCenterOfX            ; D37F
    PLA                         ; D382
    STA ObjXHi,X                ; D383
    PLA                         ; D386
    STA ObjXLo,X                ; D387
    LDY #$01                    ; D38A
LD38C:
    TYA                         ; D38C
    EOR FrameCount              ; D38D
    AND #$01                    ; D38F
    BNE LD3A5                   ; D391
    LDA ObjHitClass,Y           ; D393
    AND #$0F                    ; D396
    BEQ LD3A5                   ; D398
    JSR HitCenterOfY            ; D39A
    JSR TestHitOverlap          ; D39D
    BCC LD3A5                   ; D3A0
    JSR RecordHit               ; D3A2
LD3A5:
    INY                         ; D3A5
    CPY #$06                    ; D3A6
    BNE LD38C                   ; D3A8
LD3AA:
    INX                         ; D3AA
    CPX #$01                    ; D3AB
    BNE LD362                   ; D3AD
    RTS                         ; D3AF
CheckPlayerHitsSlots6to7:
; object 0 against objects 6-7 on alternate frames
    LDX #$00                    ; D3B0
LD3B2:
    LDA ObjHitClass,X           ; D3B2
    AND #$0F                    ; D3B5
    BEQ LD3DC                   ; D3B7
    JSR HitCenterOfX            ; D3B9
    LDY #$06                    ; D3BC
LD3BE:
    TYA                         ; D3BE
    EOR FrameCount              ; D3BF
    AND #$01                    ; D3C1
    BNE LD3D7                   ; D3C3
    LDA ObjHitClass,Y           ; D3C5
    AND #$0F                    ; D3C8
    BEQ LD3D7                   ; D3CA
    JSR HitCenterOfY            ; D3CC
    JSR TestHitOverlap          ; D3CF
    BCC LD3D7                   ; D3D2
    JSR RecordHit               ; D3D4
LD3D7:
    INY                         ; D3D7
    CPY #$08                    ; D3D8
    BNE LD3BE                   ; D3DA
LD3DC:
    INX                         ; D3DC
    CPX #$01                    ; D3DD
    BNE LD3B2                   ; D3DF
    RTS                         ; D3E1
    LDX #$01                    ; D3E2
LD3E4:
    LDA ObjHitClass,X           ; D3E4
    AND #$0F                    ; D3E7
    BEQ LD40E                   ; D3E9
    JSR HitCenterOfX            ; D3EB
    LDY #$08                    ; D3EE
LD3F0:
    TYA                         ; D3F0
    EOR FrameCount              ; D3F1
    AND #$01                    ; D3F3
    BNE LD409                   ; D3F5
    LDA ObjHitClass,Y           ; D3F7
    AND #$0F                    ; D3FA
    BEQ LD409                   ; D3FC
    JSR HitCenterOfY            ; D3FE
    JSR TestHitOverlap          ; D401
    BCC LD409                   ; D404
; data region $03D406-$03D406 (code): JSR RecordHit at $D406: the fall-through of BCC $D409 at $D404 in the hit check loop (taken when TestHitOverlap finds an overlap)
    .byte $20
; data region $03D407-$03D407 (code): bank 01E $D407: the low operand byte of JSR RecordHit $D2FD at $D406, between the code regions at $03D406 (its opcode) and $03D408 (its high operand byte): the fall-through of BCC $D409 at $D404 in the hit check loop; its CPU-read flag alone is the discarded read of the taken branch at $D4F4 (page crossing)
    .byte $FD
; data region $03D408-$03D408 (code): JSR RecordHit at $D406: the fall-through of BCC $D409 at $D404 in the hit check loop (taken when TestHitOverlap finds an overlap)
    .byte $D2
LD409:
    INY                         ; D409
    CPY #$08                    ; D40A
    BNE LD3F0                   ; D40C
LD40E:
    INX                         ; D40E
    CPX #$06                    ; D40F
    BNE LD3E4                   ; D411
    RTS                         ; D413
CheckSlots1to5HitSlots6to7:
; objects 1-5 against objects 6-7 on alternate frames
    LDX #$01                    ; D414
LD416:
    LDA ObjHitClass,X           ; D416
    AND #$0F                    ; D419
    BEQ LD440                   ; D41B
    JSR HitCenterOfX            ; D41D
    LDY #$06                    ; D420
LD422:
    TYA                         ; D422
    EOR FrameCount              ; D423
    AND #$01                    ; D425
    BNE LD43B                   ; D427
    LDA ObjHitClass,Y           ; D429
    AND #$0F                    ; D42C
    BEQ LD43B                   ; D42E
    JSR HitCenterOfY            ; D430
    JSR TestHitOverlap          ; D433
    BCC LD43B                   ; D436
    JSR RecordHit               ; D438
LD43B:
    INY                         ; D43B
    CPY #$08                    ; D43C
    BNE LD422                   ; D43E
LD440:
    INX                         ; D440
    CPX #$06                    ; D441
    BNE LD416                   ; D443
    RTS                         ; D445
; data region $03D446-$03D446 (unused): bank 01E $D446: opcode of LDX #$00, the first instruction of the hit check routine $D446 whose remaining bytes are the unused region at $03D447; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $D446; its CPU-read flag alone is the discarded read after the RTS at $D445
    .byte $A2
; data region $03D447-$03D482 (unused): routine at $D446 that nothing calls: a hit check loop on the hit classes at $04E8,X and $04E8,Y (& $0F), marking $05F0,X/$05F0,Y, with JSR $D1EC, $D243, $D29A and RecordHit $D2FD, like the hit checks around it; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $00,$BD,$E8,$04,$29,$0F,$F0,$2E,$A9,$FF,$9D,$F0,$05,$20,$EC,$D1
    .byte $A0,$08,$B9,$E8,$04,$29,$0F,$F0,$18,$A9,$FF,$99,$F0,$05,$20,$43
    .byte $D2,$20,$9A,$D2,$90,$0B,$20,$FD,$D2,$98,$9D,$F0,$05,$8A,$99,$F0
    .byte $05,$C8,$C0,$08,$D0,$DC,$E8,$E0,$01,$D0,$C6,$60
ClearHitFlags:
; clears bit 6 of $04F0 for the 8 objects
    LDX #$00                    ; D483
LD485:
    LDA ObjHitBy,X              ; D485
    AND #$40                    ; D488
    BEQ LD494                   ; D48A
    LDA ObjHitBy,X              ; D48C
    AND #$BF                    ; D48F
    STA ObjHitBy,X              ; D491
LD494:
    INX                         ; D494
    CPX #$08                    ; D495
    BNE LD485                   ; D497
    RTS                         ; D499
SilenceSquare1:
; square 1 volume $30, sweep $7F, period 0, with copies in $B8-$BB
    LDA #$30                    ; D49A
    STA SQ1_VOL                 ; D49C
    STA Sq1RegCopies            ; D49F
    LDA #$7F                    ; D4A1
    STA SQ1_SWEEP               ; D4A3
    STA Sq1RegCopies+1          ; D4A6
    LDA #$00                    ; D4A8
    STA SQ1_LO                  ; D4AA
    STA Sq1RegCopies+2          ; D4AD
    LDA #$00                    ; D4AF
    STA SQ1_HI                  ; D4B1
    STA Sq1RegCopies+3          ; D4B4
    RTS                         ; D4B6
UpdateEngineSpeed:
; $B0 = old $B1; $B1 = -(object 0's Y speed $0488/$0490) / 8 (engine tone of the racing games)
    LDA EngineSpeed             ; D4B7
    STA EngineSpeedOld          ; D4B9
    LDX #$00                    ; D4BB
    LDA ObjSpeedYLo,X           ; D4BD
    EOR #$FF                    ; D4C0
    CLC                         ; D4C2
    ADC #$01                    ; D4C3
    STA $01                     ; D4C5
    LDA ObjSpeedYFrac,X         ; D4C7
    EOR #$FF                    ; D4CA
    ADC #$00                    ; D4CC
    STA $00                     ; D4CE
    LSR $01                     ; D4D0
    ROR $00                     ; D4D2
    LSR $01                     ; D4D4
    ROR $00                     ; D4D6
    LSR $01                     ; D4D8
    ROR $00                     ; D4DA
    LDA $00                     ; D4DC
    STA EngineSpeed             ; D4DE
    RTS                         ; D4E0
CheckCarNearPlayer:
; |Y of object X - Y of object 0| < $48: $B2 = distance and SetEngineSoundNear
    LDY #$00                    ; D4E1
    LDA ObjYLo,X                ; D4E3
    SEC                         ; D4E6
    SBC ObjYLo,Y                ; D4E7
    STA $00                     ; D4EA
    LDA ObjYHi,X                ; D4EC
    SBC ObjYHi,Y                ; D4EF
    STA $01                     ; D4F2
    BPL LD507                   ; D4F4
    LDA $00                     ; D4F6
    EOR #$FF                    ; D4F8
    CLC                         ; D4FA
    ADC #$01                    ; D4FB
    STA $00                     ; D4FD
    LDA $01                     ; D4FF
    EOR #$FF                    ; D501
    ADC #$00                    ; D503
    STA $01                     ; D505
LD507:
    LDA $01                     ; D507
    BNE LD516                   ; D509
    LDA $00                     ; D50B
    CMP #$48                    ; D50D
    BCS LD516                   ; D50F
    STA EngineNearDistance      ; D511
    JSR SetEngineSoundNear      ; D513
LD516:
    RTS                         ; D516
SetEngineSoundNear:
; no effect playing ($CD = 0): $B7 |= 1 (engine tone 1, pitch from $B2)
    LDA WaveScriptPtr           ; D517
    BNE LD521                   ; D519
    LDA EngineToneFlags         ; D51B
    ORA #$01                    ; D51D
    STA EngineToneFlags         ; D51F
LD521:
    RTS                         ; D521
; data region $03D522-$03D522 (unused): bank 01E $D522: opcode of LDA $B7, the first instruction of the routine $D522 (EngineToneFlags |= $80, PlaySfx 1) whose remaining bytes are the unused region at $03D523; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $D522; its CPU-read flag alone is the discarded read after the RTS at $D521
    .byte $A5
; data region $03D523-$03D52D (unused): routine at $D522 that nothing calls: EngineToneFlags |= $80, PlaySfx 1, RTS; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $B7,$09,$80,$85,$B7,$A9,$01,$20,$39,$D8,$60
PlaySfx1Every16Frames:
; $B7 |= $80 (engine tone off) and PlaySfx 1 when ($24 & $0F) = 0
    LDA EngineToneFlags         ; D52E
    ORA #$80                    ; D530
    STA EngineToneFlags         ; D532
    LDA FrameCount              ; D534
    AND #$0F                    ; D536
    BNE LD53F                   ; D538
    LDA #$01                    ; D53A
    JSR PlaySfx                 ; D53C
LD53F:
    RTS                         ; D53F
PlaySfx3:
; $B7 |= $80, PlaySfx 3
    LDA EngineToneFlags         ; D540
    ORA #$80                    ; D542
    STA EngineToneFlags         ; D544
    LDA #$03                    ; D546
    JSR PlaySfx                 ; D548
    RTS                         ; D54B
PlaySfx4:
; PlaySfx 4
    LDA #$04                    ; D54C
    JSR PlaySfx                 ; D54E
    RTS                         ; D551
PlaySfx5:
; $B7 |= $80, PlaySfx 5
    LDA EngineToneFlags         ; D552
    ORA #$80                    ; D554
    STA EngineToneFlags         ; D556
    LDA #$05                    ; D558
    JSR PlaySfx                 ; D55A
    RTS                         ; D55D
; data region $03D55E-$03D55E (unused): bank 01E $D55E: opcode of LDA $B7, the first instruction of the routine $D55E (EngineToneFlags |= $80, PlaySfx 6) whose remaining bytes are the unused region at $03D55F; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $D55E; its CPU-read flag alone is the discarded read after the RTS at $D55D
    .byte $A5
; data region $03D55F-$03D569 (unused): routine at $D55E that nothing calls: EngineToneFlags |= $80, PlaySfx 6, RTS (the only use of effect 6); no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $B7,$09,$80,$85,$B7,$A9,$06,$20,$39,$D8,$60
LD56A:
    RTS                         ; D56A
UpdateEngineSound:
; UpdateSfx; with no effect and $B7 bit 7 clear, square 1 plays engine tone $B7 & $7F (jump table)
    JSR UpdateSfx               ; D56B
    LDA WaveScriptPtr           ; D56E
    BNE LD56A                   ; D570
    LDA EngineToneFlags         ; D572
    AND #$80                    ; D574
    BNE LD56A                   ; D576
    LDA EngineToneFlags         ; D578
    AND #$7F                    ; D57A
    JSR JumpTableA              ; D57C
    .word EngineToneSpeed       ; D57F
    .word EngineToneNear        ; D581
EngineToneSpeed:
; tone 0: square 1 period from the table at $D5CB indexed by speed $B0, with a wobble from ScaleEngineWobble
    LDA EngineSpeedOld          ; D583
    LSR A                       ; D585
    TAX                         ; D586
    LDA LD5CB,X                 ; D587
    SEC                         ; D58A
    SBC LD5CC,X                 ; D58B
    JSR ScaleEngineWobble       ; D58E
    LDA #$BF                    ; D591
    STA SQ1_VOL                 ; D593
    LDA #$7F                    ; D596
    STA SQ1_SWEEP               ; D598
    LDA LD5CB,X                 ; D59B
    SEC                         ; D59E
    SBC EngineWobble            ; D59F
    STA SQ1_LO                  ; D5A1
    LDA LD6CB,X                 ; D5A4
    SBC #$00                    ; D5A7
    CMP Sq1RegCopies+3          ; D5A9
    BEQ LD5B2                   ; D5AB
    STA SQ1_HI                  ; D5AD
    STA Sq1RegCopies+3          ; D5B0
LD5B2:
    RTS                         ; D5B2
ScaleEngineWobble:
; $B6 = (A / 4) * (($B1 & 3) + 1)
    STA EngineWobble            ; D5B3
    LDA EngineSpeed             ; D5B5
    AND #$03                    ; D5B7
    TAY                         ; D5B9
    LSR EngineWobble            ; D5BA
    LSR EngineWobble            ; D5BC
    LDA EngineWobble            ; D5BE
LD5C0:
    DEY                         ; D5C0
    BMI LD5C8                   ; D5C1
    CLC                         ; D5C3
    ADC EngineWobble            ; D5C4
    BCC LD5C0                   ; D5C6
LD5C8:
    STA EngineWobble            ; D5C8
    RTS                         ; D5CA
LD5CB:
; data region $03D5CB-$03D5CB (table): bank 01E $D5CB: entry 0 ($7E, speed 0) of the engine tone period low-byte table $D5CB, read by LDA $D5CB,X at $D587 and $D59B in EngineToneSpeed with X = EngineSpeedOld / 2 (LSR at $D585); traced runs of Motor Rally, Bandit Racer and River Racing read it at both with X = 0
    .byte $7E
LD5CC:
    .byte $63,$48,$2D,$12,$F8,$DF,$C6,$AD,$94,$7C,$64,$4D,$36,$1F,$08,$F2
    .byte $DC,$C7,$B2,$9D,$88,$74,$60,$4C,$38,$25,$12,$00,$ED,$DB,$C9,$B8
    .byte $A6,$95,$85,$74,$64,$53,$44,$34,$24,$15,$06,$F7,$E9,$DA,$CC,$BE
    .byte $B1,$A3,$96,$88,$7B,$6F,$62,$56,$49,$3D,$31,$26,$1A,$0F,$03,$F8
    .byte $ED,$E3,$D8,$CE,$C3,$B9,$AF,$A5,$9B,$92,$88,$7F,$76,$6D,$64,$5B
    .byte $52
; data region $03D61D-$03D64B (unused): bank 01E $D61D-$D64B: entries $52-$80 of the engine tone period low-byte table $D5CB (read at $D587 as $D5CB,X and at $D58B as $D5CC,X): EngineToneSpeed $D583 indexes it with X = EngineSpeedOld / 2, where EngineSpeedOld is object 0 speed / 8 (UpdateEngineSpeed $D4B7, MotorRallyGetSpeedDigits $B485, RiverRacingGetSpeed $AD5C); the speeds are capped: Motor Rally clears the +2/256 acceleration once the speed high byte reaches $06D7 = 5 (MotorRallyInitBikeParams $B048, MotorRallyLimitSpeed $A26B), so at most $05.0x and X <= $50; River Racing stores $060D = 4 ($A71B) as its limit (RiverRacingLimitSpeed $A349); Bandit Racer stops accelerating at speed high byte $06D7 = $FC ($AA88/$AD02, BanditRacerLimitSpeed $A196), about -4, and the coast and brake code of all three stop at speed 0, so X never exceeds $50 (the recordings read the low-byte table exactly up to $D5CC + $50 = $D61C)
    .byte $4A,$42,$39,$31,$29,$21,$19,$11,$0A,$02,$FB,$F4,$EC,$E5,$DE,$D8
    .byte $D1,$CA,$C3,$BD,$B7,$B0,$AA,$A4,$9E,$98,$92,$8C,$87,$81,$7B,$76
    .byte $71,$6B,$66,$61,$5C,$57,$52,$4D,$48,$43,$3F,$3A,$36,$31,$2D
; data region $03D64C-$03D6CA (unused): entries $81-$FF of the engine tone period low-byte table $D5CB: EngineToneSpeed reads $D5CB,X and $D5CC,X with X = EngineSpeedOld LSR A, at most $7F
    .byte $28,$24,$20,$1C,$18,$14,$10,$0C,$08,$04,$00,$FD,$F9,$F5,$F2,$EE
    .byte $EB,$E8,$E4,$E1,$DE,$DB,$D7,$D4,$D1,$CE,$CB,$C8,$C5,$C3,$C0,$BD
    .byte $BA,$B8,$B5,$B2,$B0,$AD,$AB,$A8,$A6,$A3,$A1,$9F,$9C,$9A,$98,$96
    .byte $93,$91,$8F,$8D,$8B,$89,$87,$85,$83,$81,$7F,$7E,$7C,$7A,$78,$76
    .byte $75,$73,$71,$70,$6E,$6D,$6B,$69,$68,$66,$65,$63,$62,$61,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
    .byte $5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F,$5F
LD6CB:
    .byte $07,$07,$07,$07,$07,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$04,$04,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
; data region $03D739-$03D74A (unused): bank 01E $D739-$D74A: entries $6E-$7F of the engine tone period high-byte table $D6CB (read at $D5A4 as $D6CB,X): EngineToneSpeed $D583 indexes it with X = EngineSpeedOld / 2, where EngineSpeedOld is object 0 speed / 8 (UpdateEngineSpeed $D4B7, MotorRallyGetSpeedDigits $B485, RiverRacingGetSpeed $AD5C); the speeds are capped: Motor Rally clears the +2/256 acceleration once the speed high byte reaches $06D7 = 5 (MotorRallyInitBikeParams $B048, MotorRallyLimitSpeed $A26B), so at most $05.0x and X <= $50; River Racing stores $060D = 4 ($A71B) as its limit (RiverRacingLimitSpeed $A349); Bandit Racer stops accelerating at speed high byte $06D7 = $FC ($AA88/$AD02, BanditRacerLimitSpeed $A196), about -4, and the coast and brake code of all three stop at speed 0, so X never exceeds $50 (the recordings read the low-byte table exactly up to $D5CC + $50 = $D61C); the recording marks on $D700-$D738 come from the page-crossing dummy reads of LDA $D7F1,X in EngineToneNear $D7CD (X = EngineNearDistance up to $47), which stop at $D738
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01
; data region $03D74B-$03D7CA (unused): entries $80-$FF of the engine tone period high-byte table $D6CB: EngineToneSpeed reads $D6CB,X with X = EngineSpeedOld LSR A, at most $7F
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
EngineToneNear:
; tone 1: square 1 volume from the table at $D7F1 by $B2, period $1AC + $48 - $B2
    LDX EngineNearDistance      ; D7CB
    LDA LD7F1,X                 ; D7CD
    STA SQ1_VOL                 ; D7D0
    LDA #$7F                    ; D7D3
    STA SQ1_SWEEP               ; D7D5
    LDA #$48                    ; D7D8
    SEC                         ; D7DA
    SBC EngineNearDistance      ; D7DB
    CLC                         ; D7DD
    ADC #$AC                    ; D7DE
    STA SQ1_LO                  ; D7E0
    LDA Sq1RegCopies+3          ; D7E3
    CMP #$01                    ; D7E5
    BEQ LD7F0                   ; D7E7
    LDA #$01                    ; D7E9
    STA SQ1_HI                  ; D7EB
    STA Sq1RegCopies+3          ; D7EE
LD7F0:
    RTS                         ; D7F0
LD7F1:
; data region $03D7F1-$03D7F1 (table): bank 01E $D7F1: entry 0 ($B1, distance 0) of the 72-byte square-1 volume table $D7F1, read by LDA $D7F1,X at $D7CD in EngineToneNear with X = EngineNearDistance $B2, which CheckCarNearPlayer $D4E1 stores at $D511 just before it requests this tone (JSR SetEngineSoundNear at $D513): the absolute Y distance between a car and the player, stored only when below $48 (CMP #$48 / BCS at $D50D), so the index is 0-$47 and 0 is a car level with the player
    .byte $B1,$B1,$B2,$B2,$B3,$B3,$B4,$B4,$B5,$B5,$B6,$B6,$B7,$B7,$B8,$B8
    .byte $B9,$B9,$BA,$BA,$BB,$BB,$BC,$BC,$BD,$BD,$BE,$BE,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF
    .byte $BF,$BF,$BF,$BF,$BC,$B8,$B4,$B0
PlaySfx:
; if no effect is playing ($CD = 0): $CD = A, stream pointer $B4/$B5 from the table at $D8D6, timer $CC = 1
    PHA                         ; D839
    LDA WaveScriptPtr           ; D83A
    BNE LD858                   ; D83C
    PLA                         ; D83E
    STA WaveScriptPtr           ; D83F
    TYA                         ; D841
    PHA                         ; D842
    LDA WaveScriptPtr           ; D843
    ASL A                       ; D845
    TAY                         ; D846
    LDA LD8D6,Y                 ; D847
    STA SfxStreamPtr            ; D84A
    LDA LD8D7,Y                 ; D84C
    STA SfxStreamPtr+1          ; D84F
    LDA #$01                    ; D851
    STA OamOffset               ; D853
    PLA                         ; D855
    TAY                         ; D856
    RTS                         ; D857
LD858:
    PLA                         ; D858
    RTS                         ; D859
UpdateSfx:
; runs the effect stream ($B4): period, volume and wait commands for the APU channels, copies in $B8-$BB; $CD = 0 at the end
    LDA SfxStreamPtr            ; D85A
    STA $04                     ; D85C
    LDA SfxStreamPtr+1          ; D85E
    STA $05                     ; D860
    LDA WaveScriptPtr           ; D862
    BEQ LD8CA                   ; D864
    LDA OamOffset               ; D866
    BEQ LD8C6                   ; D868
    DEC OamOffset               ; D86A
    BEQ LD872                   ; D86C
    RTS                         ; D86E
LD86F:
    JSR NextSfxByte             ; D86F
LD872:
    LDY #$00                    ; D872
    LDA ($04),Y                 ; D874
    AND #$C0                    ; D876
    BEQ LD89F                   ; D878
    SEC                         ; D87A
    SBC #$40                    ; D87B
    LSR A                       ; D87D
    LSR A                       ; D87E
    LSR A                       ; D87F
    LSR A                       ; D880
    TAX                         ; D881
    LDA ($04),Y                 ; D882
    AND #$3F                    ; D884
    ASL A                       ; D886
    TAY                         ; D887
    LDA LD94B,Y                 ; D888
    STA SQ1_LO,X                ; D88B
    STA Sq1RegCopies+2,X        ; D88E
    LDA LD94A,Y                 ; D890
    CMP Sq1RegCopies+3,X        ; D893
    BEQ LD86F                   ; D895
    STA SQ1_HI,X                ; D897
    STA Sq1RegCopies+3,X        ; D89A
    JMP LD86F                   ; D89C
LD89F:
    LDA ($04),Y                 ; D89F
    AND #$20                    ; D8A1
    BNE LD8AD                   ; D8A3
    LDA ($04),Y                 ; D8A5
    STA OamOffset               ; D8A7
    JSR NextSfxByte             ; D8A9
    RTS                         ; D8AC
LD8AD:
    LDA ($04),Y                 ; D8AD
    AND #$10                    ; D8AF
    BNE LD8C5                   ; D8B1
    LDA ($04),Y                 ; D8B3
    AND #$0F                    ; D8B5
    TAX                         ; D8B7
    JSR NextSfxByte             ; D8B8
    LDA ($04),Y                 ; D8BB
    STA SQ1_VOL,X               ; D8BD
    STA Sq1RegCopies,X          ; D8C0
    JMP LD86F                   ; D8C2
LD8C5:
    RTS                         ; D8C5
LD8C6:
    LDA #$00                    ; D8C6
    STA WaveScriptPtr           ; D8C8
LD8CA:
    RTS                         ; D8CA
NextSfxByte:
; INC $B4 and $04 (stream pointer)
    INC SfxStreamPtr            ; D8CB
    INC $04                     ; D8CD
    BNE LD8D5                   ; D8CF
    INC SfxStreamPtr+1          ; D8D1
    INC $05                     ; D8D3
LD8D5:
    RTS                         ; D8D5
LD8D6:
; data region $03D8D6-$03D8D6 (unused): bank 01E $D8D6: low byte of entry 0 ($D8E6) of the effect stream table $D8D6, read by LDA $D8D6,Y at $D847 in PlaySfx with Y = 2 * effect; its high byte is the unused region at $03D8D7 and the same holds for it: every JSR PlaySfx follows LDA #$01, #$03, #$04 or #$05 ($D53A-$D55A; #$01 and #$06 in the uncalled $D522/$D55E), so Y is never 0; its CPU-read flag alone is the discarded read after the RTS at $D8D5
    .byte $E6
LD8D7:
; data region $03D8D7-$03D8D7 (unused): high byte of entry 0 of the effect stream table $D8D6: effect 0 means none ($CD = 0) and is never started; PlaySfx $D839 is only called with effects 1, 3, 4 and 5 (LDA # before each JSR; effect 1 and 6 also from the unused $D522/$D55E)
    .byte $D8
    .addr LD8E7                 ; D8D8
    .byte $F9,$D8
    .addr LD90A                 ; D8DC
    .addr LD917                 ; D8DE
    .addr LD924                 ; D8E0
; data region $03D8E2-$03D8E6 (unused): entries 6 and 7 of the effect stream table $D8D6 (words $D93D, $D930) and the $00 byte at $D8E6 (entry 0 points at it): PlaySfx $D839 is only called with effects 1, 3, 4 and 5 (LDA # before each JSR; effect 1 and 6 also from the unused $D522/$D55E)
    .byte $3D,$D9,$30,$D9,$00
LD8E7:
    .byte $20,$9D,$21,$7F,$6A,$01,$6C,$01,$69,$01,$6C,$01,$69,$01,$6B,$23
    .byte $28,$00
; data region $03D8F9-$03D909 (unused): stream of effect 2 ($D8F9, entry 2 of the table $D8D6): period/volume/wait commands for UpdateSfx $D85A ending $00, never started: PlaySfx $D839 is only called with effects 1, 3, 4 and 5 (LDA # before each JSR; effect 1 and 6 also from the unused $D522/$D55E)
    .byte $20,$3F,$21,$7F,$5E,$01,$7C,$5D,$01,$7C,$5F,$01,$7C,$65,$01,$5C
    .byte $00
LD90A:
    .byte $20,$AF,$21,$C0,$7D,$18,$18,$20,$30,$21,$00,$7C,$00
LD917:
    .byte $20,$7F,$21,$A3,$7E,$10,$10,$20,$30,$21,$00,$7C,$00
LD924:
    .byte $20,$1F,$21,$AA,$7D,$18,$20,$30,$21,$00,$7C,$00
; data region $03D930-$03D949 (unused): streams of effects 7 ($D930) and 6 ($D93D), entries 7 and 6 of the table $D8D6: never started: PlaySfx $D839 is only called with effects 1, 3, 4 and 5 (LDA # before each JSR; effect 1 and 6 also from the unused $D522/$D55E)
    .byte $20,$1F,$21,$96,$7D,$18,$18,$20,$30,$21,$00,$7C,$00,$20,$1F,$21
    .byte $8B,$7D,$18,$18,$20,$30,$21,$00,$7C,$00
LD94A:
; data region $03D94A-$03D99B (table): effect note period table $D94A: 64 big-endian words (high byte first), read by UpdateSfx with Y = (command & $3F) * 2 (LDA $D94B,Y / LDA $D94A,Y at $D888/$D890); the effects in use play only the higher notes
    .byte $06
LD94B:
    .byte $AE,$06,$4E,$05,$F3,$05,$9E,$05,$4D,$05,$01,$04,$B9,$04,$75,$04
    .byte $35,$03,$F8,$03,$BF,$03,$89,$03,$57,$03,$27,$02,$F9,$02,$CF,$02
    .byte $A6,$02,$80,$02,$5C,$02,$3A,$02,$1A,$01,$FC,$01,$DF,$01,$C4,$01
    .byte $AB,$01,$93,$01,$7C,$01,$67,$01,$52,$01,$3F,$01,$2D,$01,$1C,$01
    .byte $0C,$00,$FD,$00,$EE,$00,$E1,$00,$D4,$00,$C8,$00,$BD,$00,$B2,$00
    .byte $A8,$00,$9F,$00,$96,$00,$8D,$00,$85,$00,$7E,$00,$76,$00,$70,$00
    .byte $69,$00,$63,$00,$5E,$00,$58,$00,$53,$00,$4F,$00,$4A,$00,$46,$00
    .byte $42,$00,$3E,$00,$24,$00,$20,$00,$00,$08,$EF,$0A,$BA
; data region $03D9C8-$03D9C9 (table): effect note period table $D94A: 64 big-endian words (high byte first), read by UpdateSfx with Y = (command & $3F) * 2 (LDA $D94B,Y / LDA $D94A,Y at $D888/$D890); the effects in use play only the higher notes
    .byte $00,$00
GetDirectionOffset:
; direction A: $E0/$E1 and $E2/$E3 from the tables at $DC31 and $DC71
    ASL A                       ; D9CA
    TAX                         ; D9CB
    LDA LDC31,X                 ; D9CC
    STA WorkVecX                ; D9CF
    LDA LDC32,X                 ; D9D1
    STA WorkVecX+1              ; D9D4
    LDA LDC71,X                 ; D9D6
    STA WorkVecY                ; D9D9
    LDA LDC72,X                 ; D9DB
    STA WorkVecY+1              ; D9DE
    RTS                         ; D9E0
GetDirectionVelocity:
; direction A, speed Y: $E0/$E1 = Y * table $DAF1[A], $E2/$E3 = Y * table $DB31[A] (shift-and-add)
    CPY #$04                    ; D9E1
    BNE LD9E8                   ; D9E3
    JMP GetDirectionVelocitySpeed4; D9E5
LD9E8:
    CPY #$08                    ; D9E8
    BNE LD9EF                   ; D9EA
    JMP GetDirectionVelocitySpeed8; D9EC
LD9EF:
    STX SavedSpeedY             ; D9EF
    STY ShooterLoopCount        ; D9F1
    ASL A                       ; D9F3
    TAX                         ; D9F4
    TYA                         ; D9F5
    PHA                         ; D9F6
    LDA #$00                    ; D9F7
    STA WorkVecX                ; D9F9
    STA WorkVecX+1              ; D9FB
    STA WorkVecY                ; D9FD
    STA WorkVecY+1              ; D9FF
    LDA LDAF1,X                 ; DA01
    STA WorkStepX               ; DA04
    LDA LDAF2,X                 ; DA06
    STA WorkStepX+1             ; DA09
    LDA LDB31,X                 ; DA0B
    STA WorkStepY               ; DA0E
    LDA LDB32,X                 ; DA10
    STA WorkStepY+1             ; DA13
    LDY #$07                    ; DA15
LDA17:
    LSR ShooterLoopCount        ; DA17
    BCC LDA1E                   ; DA19
    JSR AddDirectionStep        ; DA1B
LDA1E:
    ASL WorkStepX               ; DA1E
    ROL WorkStepX+1             ; DA20
    ASL WorkStepY               ; DA22
    ROL WorkStepY+1             ; DA24
    DEY                         ; DA26
    BPL LDA17                   ; DA27
    PLA                         ; DA29
    TAY                         ; DA2A
    LDX SavedSpeedY             ; DA2B
    RTS                         ; DA2D
AddDirectionStep:
; $E0/$E1 += $E4/$E5, $E2/$E3 += $E6/$E7 (one step of GetDirectionVelocity)
    LDA WorkVecX                ; DA2E
    CLC                         ; DA30
    ADC WorkStepX               ; DA31
    STA WorkVecX                ; DA33
    LDA WorkVecX+1              ; DA35
    ADC WorkStepX+1             ; DA37
    STA WorkVecX+1              ; DA39
    LDA WorkVecY                ; DA3B
    CLC                         ; DA3D
    ADC WorkStepY               ; DA3E
    STA WorkVecY                ; DA40
    LDA WorkVecY+1              ; DA42
    ADC WorkStepY+1             ; DA44
    STA WorkVecY+1              ; DA46
    RTS                         ; DA48
GetDirectionVelocitySpeed4:
; GetDirectionVelocity with Y = 4: table words $DAF1/$DB31[A] shifted left twice into $E0/$E1, $E2/$E3 (saves Y in $D1 but reloads it from $D0)
    STY SavedSpeedY             ; DA49
    ASL A                       ; DA4B
    TAY                         ; DA4C
    LDA LDAF2,Y                 ; DA4D
    STA WorkVecX+1              ; DA50
    LDA LDAF1,Y                 ; DA52
    ASL A                       ; DA55
    ROL WorkVecX+1              ; DA56
    ASL A                       ; DA58
    ROL WorkVecX+1              ; DA59
    STA WorkVecX                ; DA5B
    LDA LDB32,Y                 ; DA5D
    STA WorkVecY+1              ; DA60
    LDA LDB31,Y                 ; DA62
    ASL A                       ; DA65
    ROL WorkVecY+1              ; DA66
    ASL A                       ; DA68
    ROL WorkVecY+1              ; DA69
    STA WorkVecY                ; DA6B
    LDY ShooterLoopCount        ; DA6D
    RTS                         ; DA6F
GetDirectionVelocitySpeed8:
; GetDirectionVelocity with Y = 8: table words $DAF1/$DB31[A] shifted left three times into $E0/$E1, $E2/$E3 (saves Y in $D0 but reloads it from $D1)
; data region $03DA70-$03DA70 (code): bank 01E $DA70: opcode of STY $D0, the first instruction of GetDirectionVelocitySpeed8 $DA70-$DA9C, the target of JMP $DA70 at $D9EC (GetDirectionVelocity $D9E1: CPY #$08 / BNE $D9EF / JMP $DA70); no recording calls it with Y = 8, and the CPU-read flags on the routine's other bytes fit the discarded reads of LDA $DAF1,X / $DAF2,X at $DA01/$DA06 when X crosses into the next page (effective address - $100), not execution; its CPU-read flag alone is the discarded read after the RTS at $DA6F
    .byte $84
; data region $03DA71-$03DA9C (code): bank 01E $DA71-$DA9C: the rest of GetDirectionVelocitySpeed8 (its opcode byte is the line for $03DA70): STY $D0 / ASL A / TAY / the direction's X speed word from $DAF1,Y and Y speed word from $DB31,Y, each shifted left three times, into $E0/$E1 and $E2/$E3 / LDY $D1 / RTS. It is the target of JMP $DA70 at $D9EC in GetDirectionVelocity (CPY #$08 / BNE $D9EF / JMP $DA70), reached for speed 8, which no recording used. The bytes carry read flags and no execution flag: they fit the wrong-page dummy reads of LDA $DAF1,X / LDA $DAF2,X at $DA01/$DA06, which cross a page for X = $0F and up and first read the effective address less $100 ($DA71-$DA9C for X = $80-$AB)
    .byte $D0,$0A,$A8,$B9,$F2,$DA,$85,$E1,$B9,$F1,$DA,$0A,$26,$E1,$0A,$26
    .byte $E1,$0A,$26,$E1,$85,$E0,$B9,$32,$DB,$85,$E3,$B9,$31,$DB,$0A,$26
    .byte $E3,$0A,$26,$E3,$0A,$26,$E3,$85,$E2,$A4,$D1,$60
SetEnemyVelocity:
; GetDirectionVelocity(direction $0560, speed Y) into X speed $04C0/$04D0 and Y speed $0500/$0510
    LDA ObjSpriteAttr,X         ; DA9D
    JSR GetDirectionVelocity    ; DAA0
    LDA WorkVecX                ; DAA3
    STA ObjParent,X             ; DAA5
    LDA WorkVecX+1              ; DAA8
    STA ObjAngle,X              ; DAAA
    LDA WorkVecY                ; DAAD
    STA ObjAnimListLo,X         ; DAAF
    LDA WorkVecY+1              ; DAB2
    STA ObjHandlerLo,X          ; DAB4
    RTS                         ; DAB7
; data region $03DAB8-$03DAB8 (unused): bank 01E $DAB8: opcode of STX $D0, the first instruction of a routine $DAB8-$DAF0 that nothing calls (ASL / TAX / the direction's X and Y speed words from $DAF1,X and $DB31,X, each shifted left three times, into $0400/$0410,Y and $0440/$0450,Y / LDX $D0 / RTS: the speed-8 variant of SetEnemyVelocity for a second object set); no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $DAB8; the CPU-read flags on the rest of it fit the discarded page-crossing reads of LDA $DAF1,X / $DAF2,X at $DA01/$DA06 (effective address - $100), and the one on $DAB8 the discarded read after the RTS at $DAB7
    .byte $86
; data region $03DAB9-$03DAF0 (unused): bank 01E $DAB9-$DAF0: the rest of the routine $DAB8 that nothing calls (its opcode byte is the line for $03DAB8): STX $D0 / ASL A / TAX / the direction's X and Y speed words from $DAF1,X and $DB31,X, each shifted left three times, into $0400/$0410,Y and $0440/$0450,Y / LDX $D0 / RTS, a speed-8 velocity setter for the second object set. No JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $DAB8, and no branch enters the range. The bytes carry read flags and no execution flag: they fit the wrong-page dummy reads of LDA $DAF1,X / LDA $DAF2,X at $DA01/$DA06 (effective address $DBB9-$DBF0 less $100, X = $C8-$FF), as the line for $03DAB8 says
    .byte $D0,$0A,$AA,$BD,$F1,$DA,$85,$E0,$BD,$F2,$DA,$06,$E0,$2A,$06,$E0
    .byte $2A,$06,$E0,$2A,$99,$10,$04,$A5,$E0,$99,$00,$04,$BD,$31,$DB,$85
    .byte $E2,$BD,$32,$DB,$06,$E2,$2A,$06,$E2,$2A,$06,$E2,$2A,$99,$50,$04
    .byte $A5,$E2,$99,$40,$04,$A6,$D0,$60
LDAF1:
    .byte $00
LDAF2:
    .byte $00,$0C,$00,$18,$00,$24,$00,$30,$00,$3E,$00,$4A,$00,$56,$00,$60
    .byte $00,$6C,$00,$78,$00,$82,$00,$8E,$00,$98,$00,$A2,$00,$AA,$00,$B4
    .byte $00,$BC,$00,$C4,$00,$CC,$00,$D4,$00,$DA,$00,$E0,$00,$E6,$00,$EC
    .byte $00,$F0,$00,$F4,$00,$F8,$00,$FA,$00,$FC,$00,$FE,$00,$FE,$00
LDB31:
    .byte $00
LDB32:
    .byte $01,$FE,$00,$FE,$00,$FC,$00,$FA,$00,$F8,$00,$F4,$00,$F0,$00,$EC
    .byte $00,$E6,$00,$E0,$00,$DA,$00,$D4,$00,$CC,$00,$C4,$00,$BC,$00,$B4
    .byte $00,$AA,$00,$A2,$00,$98,$00,$8E,$00,$82,$00,$78,$00,$6C,$00,$60
    .byte $00,$56,$00,$4A,$00,$3E,$00,$30,$00,$24,$00,$18,$00,$0C,$00,$00
    .byte $00,$F4,$FF,$E8,$FF,$DC,$FF,$D0,$FF,$C2,$FF,$B6,$FF,$AA,$FF,$A0
    .byte $FF,$94,$FF,$88,$FF,$7E,$FF,$72,$FF,$68,$FF,$5E,$FF,$56,$FF,$4C
    .byte $FF,$44,$FF,$3C,$FF,$34,$FF,$2C,$FF,$26,$FF,$20,$FF,$1A,$FF,$14
    .byte $FF,$10,$FF,$0C,$FF,$08,$FF,$06,$FF,$04,$FF,$02,$FF,$02,$FF,$00
    .byte $FF,$02,$FF,$02,$FF,$04,$FF,$06,$FF,$08,$FF,$0C,$FF,$10,$FF,$14
    .byte $FF,$1A,$FF,$20,$FF,$26,$FF,$2C,$FF,$34,$FF,$3C,$FF,$44,$FF,$4C
    .byte $FF,$56,$FF,$5E,$FF,$68,$FF,$72,$FF,$7E,$FF,$88,$FF,$94,$FF,$A0
    .byte $FF,$AA,$FF,$B6,$FF,$C2,$FF,$D0,$FF,$DC,$FF,$E8,$FF,$F4,$FF,$00
    .byte $00,$0C,$00,$18,$00,$24,$00,$30,$00,$3E,$00,$4A,$00,$56,$00,$60
    .byte $00,$6C,$00,$78,$00,$82,$00,$8E,$00,$98,$00,$A2,$00,$AA,$00,$B4
    .byte $00,$BC,$00,$C4,$00,$CC,$00,$D4,$00,$DA,$00,$E0,$00,$E6,$00,$EC
    .byte $00,$F0,$00,$F4,$00,$F8,$00,$FA,$00,$FC,$00,$FE,$00,$FE,$00
LDC31:
    .byte $00
LDC32:
    .byte $00,$80,$01,$00,$03,$80,$04,$00,$06,$C0,$07,$40,$09,$C0,$0A,$00
    .byte $0C,$80,$0D,$00,$0F,$40,$10,$C0,$11,$00,$13,$40,$14,$40,$15,$80
    .byte $16,$80,$17,$80,$18,$80,$19,$80,$1A,$40,$1B,$00,$1C,$C0,$1C,$80
    .byte $1D,$00,$1E,$80,$1E,$00,$1F,$40,$1F,$80,$1F,$C0,$1F
; data region $03DC6F-$03DC70 (table): entry 31 of the sine word table $DC31 (128 directions, X = 2 * direction), read by GetDirectionOffset $D9CA; the directions come from the turning code (SteerTowardPlayer), so any of them can occur
    .byte $C0,$1F
LDC71:
    .byte $00
LDC72:
    .byte $20,$C0,$1F,$C0,$1F,$80,$1F,$40,$1F,$00,$1F,$80,$1E,$00,$1E,$80
    .byte $1D,$C0,$1C,$00,$1C,$40,$1B,$80,$1A,$80,$19,$80,$18,$80,$17,$80
    .byte $16,$40,$15,$40,$14,$00,$13,$C0,$11,$40,$10,$00,$0F,$80,$0D,$00
    .byte $0C,$C0,$0A,$40,$09,$C0,$07,$00,$06,$80,$04,$00,$03,$80,$01,$00
    .byte $00,$80,$FE,$00,$FD,$80,$FB,$00,$FA,$40,$F8,$C0,$F6,$40,$F5,$00
    .byte $F4,$80,$F2,$00,$F1,$C0,$EF,$40,$EE,$00,$ED,$C0,$EB,$C0,$EA,$80
    .byte $E9,$80,$E8,$80,$E7,$80,$E6,$80,$E5,$C0,$E4,$00,$E4,$40,$E3,$80
    .byte $E2,$00,$E2,$80,$E1,$00,$E1,$C0,$E0,$80,$E0,$40,$E0,$40,$E0,$00
    .byte $E0,$40,$E0,$40,$E0,$80,$E0,$C0,$E0,$00,$E1,$80,$E1,$00,$E2,$80
    .byte $E2,$40,$E3,$00,$E4,$C0,$E4,$80,$E5,$80,$E6,$80,$E7,$80,$E8,$80
    .byte $E9,$C0,$EA,$C0,$EB,$00,$ED,$40,$EE,$C0,$EF,$00,$F1,$80,$F2,$00
    .byte $F4,$40,$F5,$C0,$F6,$40,$F8,$00,$FA,$80,$FB,$00,$FD,$80,$FE,$00
    .byte $00,$80,$01,$00,$03,$80,$04,$00,$06,$C0,$07,$40,$09,$C0,$0A,$00
    .byte $0C,$80,$0D,$00,$0F,$40,$10,$C0,$11,$00,$13,$40,$14,$40,$15,$80
    .byte $16,$80,$17,$80,$18,$80,$19,$80,$1A,$40,$1B,$00,$1C,$C0,$1C,$80
    .byte $1D,$00,$1E,$80,$1E,$00,$1F,$40,$1F,$80,$1F,$C0,$1F
; data region $03DD6F-$03DD70 (table): last entry (direction 127) of the cosine word table $DC71 (the sine table 32 entries on), read by GetDirectionOffset $D9CA
    .byte $C0,$1F
SteerTowardPlayer:
; A = turn step: ChooseTurnTowardPlayer for the enemy at $04B0/$04F0 with direction $0560, and adds the result to $0560; carry set if no turn
    STA WorkHalfHeight          ; DD71
    LDA ObjSpeedXHi,X           ; DD73
    STA WorkX                   ; DD76
    LDA ObjHitBy,X              ; DD78
    STA WorkY                   ; DD7B
    LDA ObjSpriteAttr,X         ; DD7D
    STA WorkHalfWidth           ; DD80
    JSR ChooseTurnTowardPlayer  ; DD82
    BEQ LDD90                   ; DD85
    CLC                         ; DD87
    ADC ObjSpriteAttr,X         ; DD88
    STA ObjSpriteAttr,X         ; DD8B
    CLC                         ; DD8E
    RTS                         ; DD8F
LDD90:
    SEC                         ; DD90
    RTS                         ; DD91
ChooseTurnTowardPlayer:
; compares DistanceToPlayerAlong for direction $EA - $EB, $EA and $EA + $EB; A = -$EB, 0 or +$EB
    TXA                         ; DD92
    PHA                         ; DD93
    LDA WorkHalfWidth           ; DD94
    JSR DistanceToPlayerAlong   ; DD96
    LDA WorkStepX               ; DD99
    STA WorkStepY               ; DD9B
    LDA WorkStepX+1             ; DD9D
    STA WorkStepY+1             ; DD9F
    LDA WorkHalfWidth           ; DDA1
    SEC                         ; DDA3
    SBC WorkHalfHeight          ; DDA4
    JSR DistanceToPlayerAlong   ; DDA6
    LDA WorkStepX+1             ; DDA9
    CMP WorkStepY+1             ; DDAB
    BNE LDDB3                   ; DDAD
    LDA WorkStepX               ; DDAF
    CMP WorkStepY               ; DDB1
LDDB3:
    BEQ LDDBA                   ; DDB3
    BCS LDDBA                   ; DDB5
    JMP LDDDB                   ; DDB7
LDDBA:
    LDA WorkHalfWidth           ; DDBA
    CLC                         ; DDBC
    ADC WorkHalfHeight          ; DDBD
    JSR DistanceToPlayerAlong   ; DDBF
    LDA WorkStepX+1             ; DDC2
    CMP WorkStepY+1             ; DDC4
    BNE LDDCC                   ; DDC6
    LDA WorkStepX               ; DDC8
    CMP WorkStepY               ; DDCA
LDDCC:
    BEQ LDDD0                   ; DDCC
    BCC LDDD5                   ; DDCE
LDDD0:
    PLA                         ; DDD0
    TAX                         ; DDD1
    LDA #$00                    ; DDD2
    RTS                         ; DDD4
LDDD5:
    PLA                         ; DDD5
    TAX                         ; DDD6
    LDA WorkHalfHeight          ; DDD7
    CLC                         ; DDD9
    RTS                         ; DDDA
LDDDB:
    PLA                         ; DDDB
    TAX                         ; DDDC
    LDA #$00                    ; DDDD
    SEC                         ; DDDF
    SBC WorkHalfHeight          ; DDE0
    SEC                         ; DDE2
    RTS                         ; DDE3
DistanceToPlayerAlong:
; $E4/$E5 = squared distance from (position $E8/$E9 + GetDirectionOffset A) to the player $9B/$9C (SquareHalf of each axis)
    JSR GetDirectionOffset      ; DDE4
    LDA WorkX                   ; DDE7
    CLC                         ; DDE9
    ADC WorkVecX+1              ; DDEA
    SEC                         ; DDEC
    SBC ShooterPlayerX          ; DDED
    BCS LDDF6                   ; DDEF
    EOR #$FF                    ; DDF1
    CLC                         ; DDF3
    ADC #$01                    ; DDF4
LDDF6:
    JSR SquareHalf              ; DDF6
    LDA WorkVecX                ; DDF9
    STA WorkStepX               ; DDFB
    LDA WorkVecX+1              ; DDFD
    STA WorkStepX+1             ; DDFF
    LDA WorkY                   ; DE01
    CLC                         ; DE03
    ADC WorkVecY+1              ; DE04
    SEC                         ; DE06
    SBC ShooterPlayerY          ; DE07
    BCS LDE10                   ; DE09
    EOR #$FF                    ; DE0B
    CLC                         ; DE0D
    ADC #$01                    ; DE0E
LDE10:
    JSR SquareHalf              ; DE10
    CLC                         ; DE13
    LDA WorkStepX               ; DE14
    ADC WorkVecX                ; DE16
    STA WorkStepX               ; DE18
    LDA WorkStepX+1             ; DE1A
    ADC WorkVecX+1              ; DE1C
    STA WorkStepX+1             ; DE1E
    RTS                         ; DE20
; data region $03DE21-$03DE21 (unused): bank 01E $DE21: opcode of STA $EB, the first instruction of the routine $DE21 whose remaining bytes are the unused region at $03DE22; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $DE21; its CPU-read flag alone is the discarded read after the RTS at $DE20
    .byte $85
; data region $03DE22-$03DE41 (unused): routine at $DE21 that nothing calls: $EB = A, copies $0600,X/$05C0,X/$0630,X to $E8-$EA, JSR $DD92, adds to $0630,X, carry clear / set result; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $EB,$BD,$00,$06,$85,$E8,$BD,$C0,$05,$85,$E9,$BD,$30,$06,$85,$EA
    .byte $20,$92,$DD,$F0,$09,$18,$7D,$30,$06,$9D,$30,$06,$18,$60,$38,$60
SquareHalf:
; $E0/$E1 = A * A / 2
    STY SavedSpeedY             ; DE42
    STA ShooterLoopCount        ; DE44
    STA WorkVecX+1              ; DE46
    LDA #$00                    ; DE48
    LDY #$07                    ; DE4A
LDE4C:
    ASL A                       ; DE4C
    ROL WorkVecX+1              ; DE4D
    BCC LDE58                   ; DE4F
    CLC                         ; DE51
    ADC ShooterLoopCount        ; DE52
    BCC LDE58                   ; DE54
    INC WorkVecX+1              ; DE56
LDE58:
    DEY                         ; DE58
    BPL LDE4C                   ; DE59
    LSR WorkVecX+1              ; DE5B
    ROR A                       ; DE5D
    STA WorkVecX                ; DE5E
    LDY SavedSpeedY             ; DE60
    RTS                         ; DE62
SetEnemyFrameDiv10:
; $0490 = ($0560 & $7F) / 10 (DivideBy10)
    LDA ObjSpriteAttr,X         ; DE63
    AND #$7F                    ; DE66
    JSR DivideBy10              ; DE68
    LDA $01                     ; DE6B
    STA ObjSpeedYLo,X           ; DE6D
    RTS                         ; DE70
DivideBy10:
; A / 10: quotient $01, remainder $04 (repeated subtraction)
    STA $04                     ; DE71
    LDA #$0A                    ; DE73
    STA $00                     ; DE75
    LDA #$00                    ; DE77
    STA $01                     ; DE79
    TYA                         ; DE7B
    PHA                         ; DE7C
LDE7D:
    LDA $04                     ; DE7D
    SEC                         ; DE7F
    SBC $00                     ; DE80
    BCC LDE8B                   ; DE82
    STA $04                     ; DE84
    INC $01                     ; DE86
    JMP LDE7D                   ; DE88
LDE8B:
    PLA                         ; DE8B
    TAY                         ; DE8C
    RTS                         ; DE8D
; data region $03DE8E-$03DE8E (unused): bank 01E $DE8E: opcode of LDA $0560,X, the first instruction of the routine $DE8E (the 16-direction variant of SetEnemyFrameDiv8) whose remaining bytes are the unused region at $03DE8F; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $DE8E; its CPU-read flag alone is the discarded read after the RTS at $DE8D
    .byte $BD
; data region $03DE8F-$03DE9D (unused): routine at $DE8E that nothing calls: $0490,X = (($0560,X + 8) & $7F) / 16, the 16-direction variant of SetEnemyFrameDiv8 $DE9E; no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $60,$05,$18,$69,$08,$29,$7F,$4A,$4A,$4A,$4A,$9D,$90,$04,$60
SetEnemyFrameDiv8:
; $0490 = (($0560 + 4) & $7F) / 8
    LDA ObjSpriteAttr,X         ; DE9E
    CLC                         ; DEA1
    ADC #$04                    ; DEA2
    AND #$7F                    ; DEA4
    LSR A                       ; DEA6
    LSR A                       ; DEA7
    LSR A                       ; DEA8
    STA ObjSpeedYLo,X           ; DEA9
    RTS                         ; DEAC
; data region $03DEAD-$03DEAD (unused): bank 01E $DEAD: opcode of LDA $0560,X, the first instruction of the routine $DEAD, the first of the four uncalled routines in the unused region at $03DEAE; no JSR/JMP operand, table word or lo/hi immediate pair in banks 010-01F gives $DEAD (the byte pairs $AD,$DE in bank 013 at $AC01-$AC21 and bank 018 at $B144 are an operand byte followed by an LDA abs opcode or the reverse); its CPU-read flag alone is the discarded read after the RTS at $DEAC
    .byte $BD
; data region $03DEAE-$03DEF5 (unused): four routines that nothing calls: $DEAD ((($0560,X + 4) & $7F) / 8 | $10 to $0490,X), $DEBE ((($0560,X + 2) & $3F) / 4 to $0490,X), $DECC ($E0-$E3 to the speed bytes $04C0/$04D0/$0500/$0510 of object X) and $DEE1 (the same for object Y); no operand, data word or immediate lo/hi pair for it in banks 010-01F
    .byte $60,$05,$18,$69,$04,$29,$7F,$4A,$4A,$4A,$09,$10,$9D,$90,$04,$60
    .byte $BD,$60,$05,$18,$69,$02,$29,$3F,$4A,$4A,$9D,$90,$04,$60,$A5,$E0
    .byte $9D,$C0,$04,$A5,$E1,$9D,$D0,$04,$A5,$E2,$9D,$00,$05,$A5,$E3,$9D
    .byte $10,$05,$60,$A5,$E0,$99,$C0,$04,$A5,$E1,$99,$D0,$04,$A5,$E2,$99
    .byte $00,$05,$A5,$E3,$99,$10,$05,$60
GetVelocityTowardPlayer:
; $E0/$E1 = player X $9B - enemy X $04B0, $E2/$E3 = player Y $9C - enemy Y $04F0 (16-bit), doubled until one leaves -256..255, then doubled A+1 more times; A = 0 if the enemy is on the player
    STA ShooterLoopCount        ; DEF6
    LDA ShooterPlayerY          ; DEF8
    SEC                         ; DEFA
    SBC ObjHitBy,X              ; DEFB
    STA WorkVecY                ; DEFE
    LDA #$00                    ; DF00
    SBC #$00                    ; DF02
    STA WorkVecY+1              ; DF04
    LDA ShooterPlayerX          ; DF06
    SEC                         ; DF08
    SBC ObjSpeedXHi,X           ; DF09
    STA WorkVecX                ; DF0C
    LDA #$00                    ; DF0E
    SBC #$00                    ; DF10
    STA WorkVecX+1              ; DF12
    ORA WorkVecX                ; DF14
    ORA WorkVecY                ; DF16
    ORA WorkVecY+1              ; DF18
    BNE LDF1D                   ; DF1A
    RTS                         ; DF1C
LDF1D:
    ASL WorkVecX                ; DF1D
    ROL WorkVecX+1              ; DF1F
    ASL WorkVecY                ; DF21
    ROL WorkVecY+1              ; DF23
    LDA WorkVecX+1              ; DF25
    SEC                         ; DF27
    SBC #$01                    ; DF28
    CMP #$FE                    ; DF2A
    BCC LDF37                   ; DF2C
    LDA WorkVecY+1              ; DF2E
    SEC                         ; DF30
    SBC #$01                    ; DF31
    CMP #$FE                    ; DF33
    BCS LDF1D                   ; DF35
LDF37:
    ASL WorkVecX                ; DF37
    ROL WorkVecX+1              ; DF39
    ASL WorkVecY                ; DF3B
    ROL WorkVecY+1              ; DF3D
    DEC ShooterLoopCount        ; DF3F
    BPL LDF37                   ; DF41
    LDA #$01                    ; DF43
    RTS                         ; DF45
; data region $03DF46-$03DF46 (unused): bank 01E $DF46: first byte of the $00 fill that runs from the end of the last routine of bank 01E (RTS at $DF45) to $DFDF, the rest of which is the region at $03DF47: no operand, table word or lo/hi immediate pair in banks 010-01F gives $DF46; its CPU-read flag alone is the discarded read after the RTS at $DF45
    .byte $00
; data region $03DF47-$03DFDF (other): $00 fill from the end of the last routine of bank 01E (RTS at $DF45) to the end of the bank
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
