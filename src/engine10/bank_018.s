; Shared engine (10 games) -- bank $018, file $030000-$031FFF, CPU $A000-$BFFF
; code 7284 bytes, CPU data 515, graphics 0, untouched 2900
.segment "BANK_018"

; data region $030000-$030000 (unused): bank number byte $08 at the start of bank 018 (each engine bank starts with its index in the engine, $00-$0F); the type table SubGameObjectTypes follows at $A001 and is read at $A001 + 2 * type (EVTCVTFun $E6D7); no code reads $A000 (no operand or data word for it; the LDA #$00/#$A0 pairs that make $A000 store the pointer $00A0)
    .byte $08
ButterflyCatchMain:
    LDA FrameBusy               ; A001
    ORA #$80                    ; A003
    STA FrameBusy               ; A005
    JSR ClrACTFun               ; A007
    JSR BiosKeyFun              ; A00A
    JSR ButterflyCatchRunState  ; A00D
    LDA FrameBusy               ; A010
    AND #$7F                    ; A012
    STA FrameBusy               ; A014
    JSR WaitNMI                 ; A016
    LDA MajorState              ; A019
    CMP #$30                    ; A01B
    BEQ B018_A022               ; A01D
    JMP ButterflyCatchMain      ; A01F
B018_A022:
    RTS                         ; A022
ButterflyCatchRunState:
; JumpTableA on StateMinor ($2D & $0F) to ButterflyCatchState0-9 (called from the game's own loop ButterflyCatchMain)
    LDA MajorState              ; A023
    AND #$0F                    ; A025
    JSR JumpTableA              ; A027
    .word ButterflyCatchState0  ; A02A
    .word ButterflyCatchState1  ; A02C
    .word ButterflyCatchState2  ; A02E
    .word ButterflyCatchState3  ; A030
    .word ButterflyCatchState4  ; A032
    .word ButterflyCatchState5  ; A034
    .word ButterflyCatchState6  ; A036
    .word ButterflyCatchState7  ; A038
    .word ButterflyCatchState8  ; A03A
    .word ButterflyCatchState9  ; A03C
ButterflyCatchState0:
    LDA #$88                    ; A03E
    STA PpuCtrlCopy             ; A040
    LDA #$00                    ; A042
    STA StageStartNametable     ; A044
    LDA #$00                    ; A046
    STA StageStartScrollY       ; A048
    STA StageStartScrollX       ; A04A
    LDA #$04                    ; A04C
    STA StageNumber             ; A04E
    JSR LoadStage               ; A050
    JSR PlaySubGameMusic        ; A053
    LDA #$41                    ; A056
    JSR SetStateMajor           ; A058
    LDA #$07                    ; A05B
    STA Bank8000Number          ; A05D
    JSR MapRom8000              ; A05F
    LDA #$C0                    ; A062
    STA $00                     ; A064
    LDA #$04                    ; A066
    STA $01                     ; A068
    LDA #$0C                    ; A06A
    STA ObjRecord+14            ; A06C
    JSR SetSpriteChrBanks       ; A06E
    LDA #<B017_8D19             ; A071
    STA $04                     ; A073
    LDA #>B017_8D19             ; A075
    STA $05                     ; A077
    JSR LoadSpritePalettes      ; A079
    JSR ButterflyCatchInitGame  ; A07C
    LDA #$00                    ; A07F
    STA $06DF                   ; A081
    RTS                         ; A084
ButterflyCatchState1:
    JSR SetScrollSpeedFromPad   ; A085
    LDA #$07                    ; A088
    STA Bank8000Number          ; A08A
    JSR MapRom8000              ; A08C
    LDA #$00                    ; A08F
    STA PadHeld1                ; A091
    STA PadPressed1             ; A093
    LDA #$45                    ; A095
    JSR SetStateMajor           ; A097
    RTS                         ; A09A
ButterflyCatchState2:
    JSR ButterflyCatchCyclePalette; A09B
    LDA #$07                    ; A09E
    STA Bank8000Number          ; A0A0
    JSR MapRom8000              ; A0A2
    JSR ButterflyCatchReadPad   ; A0A5
    JSR ButterflyCatchUpdateCreatures; A0A8
    JSR ButterflyCatchCheckCatch1; A0AB
    JSR ButterflyCatchCheckLifeLost2; A0AE
    JSR ButterflyCatchCheckLifeLost3; A0B1
    JSR ButterflyCatchCheckLifeLost4; A0B4
    JSR ButterflyCatchCheckLifeLost5; A0B7
    JSR ButterflyCatchDrawStatusBar; A0BA
    INC $0603                   ; A0BD
    RTS                         ; A0C0
ButterflyCatchState3:
    JSR ReadPadsRaw             ; A0C1
    LDA PadPressed1             ; A0C4
    BNE B018_A0E3               ; A0C6
    LDA #$80                    ; A0C8
    STA ObjRecord+4             ; A0CA
    LDA #$80                    ; A0CC
    STA ObjRecord+6             ; A0CE
    LDA #$00                    ; A0D0
    STA ObjRecord+9             ; A0D2
    LDA #$04                    ; A0D4
    STA ObjRecord+14            ; A0D6
    LDA #$40                    ; A0D8
    JSR DrawSpriteByIndex       ; A0DA
    JSR ButterflyCatchDrawStatusBar; A0DD
    JMP B018_A0EB               ; A0E0
B018_A0E3:
    LDA #$30                    ; A0E3
    JSR SetStateMajor           ; A0E5
    JSR StopMusic               ; A0E8
B018_A0EB:
    RTS                         ; A0EB
ButterflyCatchState4:
    JSR ReadPadsRaw             ; A0EC
    LDA PadPressed1             ; A0EF
    CMP #$80                    ; A0F1
    BEQ B018_A110               ; A0F3
    LDA #$80                    ; A0F5
    STA ObjRecord+4             ; A0F7
    LDA #$80                    ; A0F9
    STA ObjRecord+6             ; A0FB
    LDA #$00                    ; A0FD
    STA ObjRecord+9             ; A0FF
    LDA #$04                    ; A101
    STA ObjRecord+14            ; A103
; data region $030105-$030105 (code): bank 018 $A105-$A105: LDA #$3F (first byte): straight-line code after STA ObjRecord+14 at $A103, reached when PadPressed1 is not $80 (BEQ $A110 at $A0F3 not taken)
    .byte $A9
; data region $030106-$030106 (code): bank 018 $A106: the operand byte $3F of LDA #$3F at $A105, between the code regions at $030105 (its opcode) and $030107 (JSR DrawSpriteByIndex $F4B2 / ...): the path where PadPressed1 is not $80 (BEQ $A110 at $A0F3 not taken); its CPU-read flag alone is the discarded read of the taken branch at $A1E4 (page crossing)
    .byte $3F
; data region $030107-$03010F (code): bank 018 $A107-$A10F: JSR DrawSpriteByIndex $F4B2 (A = $3F) / JSR $B8FA / JMP $A118 (RTS): straight-line code after LDA #$3F at $A105 (the path where PadPressed1 is not $80)
    .byte $20,$B2,$F4,$20,$FA,$B8,$4C,$18,$A1
B018_A110:
    LDA #$30                    ; A110
    JSR SetStateMajor           ; A112
    JSR StopMusic               ; A115
    RTS                         ; A118
ButterflyCatchState5:
    JSR ReadPadsRaw             ; A119
    LDA $06DF                   ; A11C
    CMP #$07                    ; A11F
    BCS B018_A174               ; A121
    INC $06DF                   ; A123
    LDA PadPressed1             ; A126
    AND #$20                    ; A128
    BEQ B018_A13C               ; A12A
    INC $060E                   ; A12C
    LDA $060E                   ; A12F
    SEC                         ; A132
    SBC #$06                    ; A133
    BCC B018_A13C               ; A135
    LDA #$01                    ; A137
    STA $060E                   ; A139
B018_A13C:
    JSR ButterflyCatchDrawStatusBar; A13C
    LDA #$F0                    ; A13F
    STA $0601                   ; A141
    JSR ButterflyCatchDelay     ; A144
    LDA #$F0                    ; A147
    STA $0601                   ; A149
    JSR ButterflyCatchDelay     ; A14C
    LDA $060A                   ; A14F
    EOR #$01                    ; A152
    STA $060A                   ; A154
    BNE B018_A181               ; A157
    LDA #$80                    ; A159
    STA ObjRecord+4             ; A15B
    LDA #$80                    ; A15D
    STA ObjRecord+6             ; A15F
    LDA #$00                    ; A161
    STA ObjRecord+9             ; A163
    LDA #$04                    ; A165
    STA ObjRecord+14            ; A167
    LDA #$34                    ; A169
    JSR DrawSpriteByIndex       ; A16B
    INC $0603                   ; A16E
    JMP B018_A181               ; A171
B018_A174:
    LDA #$00                    ; A174
    STA $06DF                   ; A176
    JSR ButterflyCatchInitRound ; A179
    LDA #$48                    ; A17C
    JSR SetStateMajor           ; A17E
B018_A181:
    RTS                         ; A181
ButterflyCatchState6:
    LDA #$E0                    ; A182
    STA ObjRecord+4             ; A184
    LDA #$80                    ; A186
    STA ObjRecord+6             ; A188
    LDA #$00                    ; A18A
    STA ObjRecord+9             ; A18C
    LDA #$04                    ; A18E
    STA ObjRecord+14            ; A190
    LDA #$42                    ; A192
    JSR DrawSpriteByIndex       ; A194
    JSR ButterflyCatchShowLifeLost; A197
    JSR ButterflyCatchDrawStatusBar; A19A
    LDA $0610                   ; A19D
    BNE B018_A1A7               ; A1A0
    LDA #$44                    ; A1A2
    JSR SetStateMajor           ; A1A4
B018_A1A7:
    RTS                         ; A1A7
ButterflyCatchState7:
    LDA #$E0                    ; A1A8
    STA ObjRecord+4             ; A1AA
    LDA #$80                    ; A1AC
    STA ObjRecord+6             ; A1AE
    LDA #$00                    ; A1B0
    STA ObjRecord+9             ; A1B2
    LDA #$04                    ; A1B4
    STA ObjRecord+14            ; A1B6
    LDA #$43                    ; A1B8
    JSR DrawSpriteByIndex       ; A1BA
    JSR ButterflyCatchShowCatch ; A1BD
    JSR ButterflyCatchDrawStatusBar; A1C0
    RTS                         ; A1C3
ButterflyCatchState8:
    JSR ButterflyCatchSetupStage; A1C4
    RTS                         ; A1C7
ButterflyCatchState9:
    JSR ReadPadsRaw             ; A1C8
    LDA PadPressed1             ; A1CB
    AND #$10                    ; A1CD
    BNE B018_A201               ; A1CF
    LDA #$F0                    ; A1D1
    STA $0601                   ; A1D3
    JSR ButterflyCatchDelay     ; A1D6
    JSR ButterflyCatchDrawStatusBar; A1D9
    LDA $0611                   ; A1DC
    EOR #$01                    ; A1DF
    STA $0611                   ; A1E1
    BNE B018_A206               ; A1E4
    LDA #$80                    ; A1E6
    STA ObjRecord+4             ; A1E8
    LDA #$80                    ; A1EA
    STA ObjRecord+6             ; A1EC
    LDA #$00                    ; A1EE
    STA ObjRecord+9             ; A1F0
    LDA #$04                    ; A1F2
    STA ObjRecord+14            ; A1F4
    LDA #$41                    ; A1F6
    JSR DrawSpriteByIndex       ; A1F8
    INC $0603                   ; A1FB
    JMP B018_A206               ; A1FE
B018_A201:
    .byte $A9,$42,$20,$B5,$E1
B018_A206:
    RTS                         ; A206
; data region $030207-$030207 (unused): bank 018 $A207: a $00 byte between the RTS at $A206 and the first Butterfly Catch path table: ButterflyCatchSetPath0 points ($B0) at $A208 (LDA #<$A208 / #>$A208 at $A496/$A49A) and the path readers index it with step $0633 = 0-14, so $A207 is not a step; no operand, data word or lo/hi immediate pair in bank 018 or the fixed banks gives $A207 (the #$A2 / #$07 immediates at $A532/$A536 belong to the two pointers $A2F8 and $A307); certain: nothing reads it; inferred: a pad byte in front of the all-zero X steps of path 0
    .byte $00
B018_A208:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B018_A217:
    .byte $11,$12,$12,$13,$13,$13,$14,$14,$14,$14,$13,$13,$12,$12,$11
B018_A226:
    .byte $01,$02,$02,$03,$03,$03,$04,$04,$04,$04,$03,$03,$02,$02,$01
B018_A235:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B018_A244:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B018_A253:
    .byte $01,$02,$02,$03,$03,$03,$04,$04,$04,$04,$03,$03,$02,$02,$01
B018_A262:
    .byte $11,$12,$12,$13
; data region $030266-$030270 (table): bank 018 $A266-$A270: steps 4-14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A262 is set by LDA #<$A262 at $A4CF in ButterflyCatchSetPath3
    .byte $13,$13,$14,$14,$14,$14,$13,$13,$12,$12,$11
B018_A271:
    .byte $00,$00,$00,$00
; data region $030275-$03027F (table): bank 018 $A275-$A27F: steps 4-14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A271 is set by LDA #<$A271 at $A4D7 in ButterflyCatchSetPath3
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B018_A280:
    .byte $00,$01,$01,$02,$02,$02,$03,$03,$03,$03,$02,$02,$01,$01,$01
B018_A28F:
    .byte $11,$12,$12,$13,$13,$13,$14,$14,$14,$14,$13,$13,$12,$12,$12
B018_A29E:
    .byte $01,$02,$02,$03,$03,$03,$04
; data region $0302A5-$0302AC (table): bank 018 $A2A5-$A2AC: steps 7-14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A29E is set by LDA #<$A29E at $A4F5 in ButterflyCatchSetPath5
    .byte $04,$04,$04,$03,$03,$02,$02,$01
B018_A2AD:
    .byte $01,$02,$02,$03,$03,$03,$04
; data region $0302B4-$0302BB (table): bank 018 $A2B4-$A2BB: steps 7-14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A2AD is set by LDA #<$A2AD at $A4FD in ButterflyCatchSetPath5
    .byte $04,$04,$04,$03,$03,$02,$02,$01
B018_A2BC:
    .byte $11,$12,$12,$13,$13,$13,$14,$14,$14,$14,$13,$13,$12,$12,$11
B018_A2CB:
    .byte $01,$02,$02,$03,$03,$03,$04,$04,$04,$04,$03,$03,$02,$02,$01
B018_A2DA:
    .byte $10,$11,$11,$12,$12,$12,$13,$13,$13,$13,$12,$12,$11,$11
; data region $0302E8-$0302E8 (table): bank 018 $A2E8-$A2E8: step 14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A2DA is set by LDA #<$A2DA at $A51B in ButterflyCatchSetPath7
    .byte $11
B018_A2E9:
    .byte $11,$12,$12,$13,$13,$13,$14,$14,$14,$14,$13,$13,$12,$12
; data region $0302F7-$0302F7 (table): bank 018 $A2F7-$A2F7: step 14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A2E9 is set by LDA #<$A2E9 at $A523 in ButterflyCatchSetPath7
    .byte $12
B018_A2F8:
    .byte $01,$02,$03,$04,$03,$02,$01,$01,$11,$12,$13,$12,$11,$10,$10
B018_A307:
    .byte $00,$01,$02,$03,$04,$05,$05,$04,$03,$02,$01,$00,$00,$00,$00
B018_A316:
    .byte $11,$12,$13,$14,$13,$12,$11,$11,$01,$02,$03,$02,$01,$00,$00
B018_A325:
    .byte $00,$01,$02,$03,$04,$05,$05,$04,$03,$02,$01,$00,$00,$00,$00
B018_A334:
    .byte $01,$02,$03,$04,$03,$02,$01,$01,$11,$12,$13,$12,$11,$10,$10
B018_A343:
    .byte $10,$11,$12,$13,$14,$15,$15,$14,$13,$12,$11,$10,$10,$10,$10
B018_A352:
    .byte $11,$12,$13,$14,$13,$12,$11,$11,$01,$02,$03,$02,$01,$00,$00
B018_A361:
    .byte $00,$01,$02,$03,$04,$05,$05,$04,$03,$02,$01,$00,$00,$00,$00
B018_A370:
    .byte $00,$01,$02,$03,$04,$05,$05,$04,$03,$02,$01,$00,$00,$00,$00
B018_A37F:
    .byte $01,$02,$03,$04,$03,$02,$01,$01,$11,$12,$13,$12,$11,$10,$10
B018_A38E:
    .byte $10,$11,$12,$13,$14,$15,$15,$14,$13,$12,$11,$10,$10,$10,$10
B018_A39D:
    .byte $01,$02,$03,$04,$03,$02,$01,$01,$11,$12,$13,$12,$11,$10,$10
B018_A3AC:
    .byte $00,$01,$02,$03,$04,$05,$05,$04,$03,$02,$01,$00,$00,$00,$00
B018_A3BB:
    .byte $11,$12,$13,$14,$13,$12,$11,$11,$01,$02,$03,$02,$01,$00,$00
B018_A3CA:
    .byte $10,$11,$12,$13,$14,$15,$15,$14,$13,$12,$11,$10,$10,$10
; data region $0303D8-$0303D8 (table): bank 018 $A3D8-$A3D8: step 14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A3CA is set by LDA #<$A3CA at $A5B3 in ButterflyCatchSetPath15
    .byte $10
B018_A3D9:
    .byte $11,$12,$13,$14,$13,$12,$11,$11,$01,$02,$03,$02,$01,$00
; data region $0303E7-$0303E7 (table): bank 018 $A3E7-$A3E7: step 14 of the Butterfly Catch path table (15 steps: bit 4 = negative, low nibble = step), read by ButterflyCatchStepPath1 $A7DC/$A7E2 and ButterflyCatchSetFrame1 $A849/$A850 through (EngineSpeedOld),Y / (EngineNearDistance),Y ($B0/$B2) with Y = step $0633 (0-14); the pointer to $A3D9 is set by LDA #<$A3D9 at $A5BB in ButterflyCatchSetPath15
    .byte $00
ButterflyCatchSelectPath:
; by $B4 & $0F jumps to one of 16 entries that set the flight path step tables $B0/$B1 (X) and $B2/$B3 (Y)
    LDA SfxStreamPtr            ; A3E8
    AND #$0F                    ; A3EA
    BEQ B018_A466               ; A3EC
    LDA SfxStreamPtr            ; A3EE
    AND #$0F                    ; A3F0
    CMP #$01                    ; A3F2
    BEQ B018_A469               ; A3F4
    LDA SfxStreamPtr            ; A3F6
    AND #$0F                    ; A3F8
    CMP #$02                    ; A3FA
    BEQ B018_A46C               ; A3FC
    LDA SfxStreamPtr            ; A3FE
    AND #$0F                    ; A400
    CMP #$03                    ; A402
    BEQ B018_A46F               ; A404
    LDA SfxStreamPtr            ; A406
    AND #$0F                    ; A408
    CMP #$04                    ; A40A
    BEQ B018_A472               ; A40C
    LDA SfxStreamPtr            ; A40E
    AND #$0F                    ; A410
    CMP #$05                    ; A412
    BEQ B018_A475               ; A414
    LDA SfxStreamPtr            ; A416
    AND #$0F                    ; A418
    CMP #$06                    ; A41A
    BEQ B018_A478               ; A41C
    LDA SfxStreamPtr            ; A41E
    AND #$0F                    ; A420
    CMP #$07                    ; A422
    BEQ B018_A47B               ; A424
    LDA SfxStreamPtr            ; A426
    AND #$0F                    ; A428
    CMP #$08                    ; A42A
    BEQ B018_A47E               ; A42C
    LDA SfxStreamPtr            ; A42E
    AND #$0F                    ; A430
    CMP #$09                    ; A432
    BEQ B018_A481               ; A434
    LDA SfxStreamPtr            ; A436
    AND #$0F                    ; A438
    CMP #$0A                    ; A43A
    BEQ B018_A484               ; A43C
    LDA SfxStreamPtr            ; A43E
    AND #$0F                    ; A440
    CMP #$0B                    ; A442
    BEQ B018_A487               ; A444
    LDA SfxStreamPtr            ; A446
    AND #$0F                    ; A448
    CMP #$0C                    ; A44A
    BEQ B018_A48A               ; A44C
    LDA SfxStreamPtr            ; A44E
    AND #$0F                    ; A450
    CMP #$0D                    ; A452
    BEQ B018_A48D               ; A454
    LDA SfxStreamPtr            ; A456
    AND #$0F                    ; A458
    CMP #$0E                    ; A45A
    BEQ B018_A490               ; A45C
    LDA SfxStreamPtr            ; A45E
    AND #$0F                    ; A460
    CMP #$0F                    ; A462
    BEQ B018_A493               ; A464
B018_A466:
    JMP ButterflyCatchSetPath0  ; A466
B018_A469:
    JMP ButterflyCatchSetPath1  ; A469
B018_A46C:
    JMP ButterflyCatchSetPath2  ; A46C
B018_A46F:
    JMP ButterflyCatchSetPath3  ; A46F
B018_A472:
    JMP ButterflyCatchSetPath4  ; A472
B018_A475:
    JMP ButterflyCatchSetPath5  ; A475
B018_A478:
    JMP ButterflyCatchSetPath6  ; A478
B018_A47B:
    JMP ButterflyCatchSetPath7  ; A47B
B018_A47E:
    JMP ButterflyCatchSetPath8  ; A47E
B018_A481:
    JMP ButterflyCatchSetPath9  ; A481
B018_A484:
    JMP ButterflyCatchSetPath10 ; A484
B018_A487:
    JMP ButterflyCatchSetPath11 ; A487
B018_A48A:
    JMP ButterflyCatchSetPath12 ; A48A
B018_A48D:
    JMP ButterflyCatchSetPath13 ; A48D
B018_A490:
    JMP ButterflyCatchSetPath14 ; A490
B018_A493:
    JMP ButterflyCatchSetPath15 ; A493
ButterflyCatchSetPath0:
; ButterflyCatchSelectPath entry 0: sets the path table pointers $B0-$B3
    LDA #<B018_A208             ; A496
    STA EngineSpeedOld          ; A498
    LDA #>B018_A208             ; A49A
    STA EngineSpeed             ; A49C
    LDA #<B018_A217             ; A49E
    STA EngineNearDistance      ; A4A0
    LDA #>B018_A217             ; A4A2
    STA PathPointerYHi          ; A4A4
    JMP B018_A5C3               ; A4A6
ButterflyCatchSetPath1:
; ButterflyCatchSelectPath entry 1: sets the path table pointers $B0-$B3
    LDA #<B018_A226             ; A4A9
    STA EngineSpeedOld          ; A4AB
    LDA #>B018_A226             ; A4AD
    STA EngineSpeed             ; A4AF
    LDA #<B018_A235             ; A4B1
    STA EngineNearDistance      ; A4B3
    LDA #>B018_A235             ; A4B5
    STA PathPointerYHi          ; A4B7
    JMP B018_A5C3               ; A4B9
ButterflyCatchSetPath2:
; ButterflyCatchSelectPath entry 2: sets the path table pointers $B0-$B3
    LDA #<B018_A244             ; A4BC
    STA EngineSpeedOld          ; A4BE
    LDA #>B018_A244             ; A4C0
    STA EngineSpeed             ; A4C2
    LDA #<B018_A253             ; A4C4
    STA EngineNearDistance      ; A4C6
    LDA #>B018_A253             ; A4C8
    STA PathPointerYHi          ; A4CA
    JMP B018_A5C3               ; A4CC
ButterflyCatchSetPath3:
; ButterflyCatchSelectPath entry 3: sets the path table pointers $B0-$B3
    LDA #<B018_A262             ; A4CF
    STA EngineSpeedOld          ; A4D1
    LDA #>B018_A262             ; A4D3
    STA EngineSpeed             ; A4D5
    LDA #<B018_A271             ; A4D7
    STA EngineNearDistance      ; A4D9
    LDA #>B018_A271             ; A4DB
    STA PathPointerYHi          ; A4DD
    JMP B018_A5C3               ; A4DF
ButterflyCatchSetPath4:
; ButterflyCatchSelectPath entry 4: sets the path table pointers $B0-$B3
    LDA #<B018_A280             ; A4E2
    STA EngineSpeedOld          ; A4E4
    LDA #>B018_A280             ; A4E6
    STA EngineSpeed             ; A4E8
    LDA #<B018_A28F             ; A4EA
    STA EngineNearDistance      ; A4EC
    LDA #>B018_A28F             ; A4EE
    STA PathPointerYHi          ; A4F0
    JMP B018_A5C3               ; A4F2
ButterflyCatchSetPath5:
; ButterflyCatchSelectPath entry 5: sets the path table pointers $B0-$B3
    LDA #<B018_A29E             ; A4F5
    STA EngineSpeedOld          ; A4F7
    LDA #>B018_A29E             ; A4F9
    STA EngineSpeed             ; A4FB
    LDA #<B018_A2AD             ; A4FD
    STA EngineNearDistance      ; A4FF
    LDA #>B018_A2AD             ; A501
    STA PathPointerYHi          ; A503
    JMP B018_A5C3               ; A505
ButterflyCatchSetPath6:
; ButterflyCatchSelectPath entry 6: sets the path table pointers $B0-$B3
    LDA #<B018_A2BC             ; A508
    STA EngineSpeedOld          ; A50A
    LDA #>B018_A2BC             ; A50C
    STA EngineSpeed             ; A50E
    LDA #<B018_A2CB             ; A510
    STA EngineNearDistance      ; A512
    LDA #>B018_A2CB             ; A514
    STA PathPointerYHi          ; A516
    JMP B018_A5C3               ; A518
ButterflyCatchSetPath7:
; ButterflyCatchSelectPath entry 7: sets the path table pointers $B0-$B3
    LDA #<B018_A2DA             ; A51B
    STA EngineSpeedOld          ; A51D
    LDA #>B018_A2DA             ; A51F
    STA EngineSpeed             ; A521
    LDA #<B018_A2E9             ; A523
    STA EngineNearDistance      ; A525
    LDA #>B018_A2E9             ; A527
    STA PathPointerYHi          ; A529
    JMP B018_A5C3               ; A52B
ButterflyCatchSetPath8:
; ButterflyCatchSelectPath entry 8: sets the path table pointers $B0-$B3
    LDA #<B018_A2F8             ; A52E
    STA EngineSpeedOld          ; A530
    LDA #>B018_A2F8             ; A532
    STA EngineSpeed             ; A534
    LDA #<B018_A307             ; A536
    STA EngineNearDistance      ; A538
    LDA #>B018_A307             ; A53A
    STA PathPointerYHi          ; A53C
    JMP B018_A5C3               ; A53E
ButterflyCatchSetPath9:
; ButterflyCatchSelectPath entry 9: sets the path table pointers $B0-$B3
    LDA #<B018_A316             ; A541
    STA EngineSpeedOld          ; A543
    LDA #>B018_A316             ; A545
    STA EngineSpeed             ; A547
    LDA #<B018_A325             ; A549
    STA EngineNearDistance      ; A54B
    LDA #>B018_A325             ; A54D
    STA PathPointerYHi          ; A54F
    JMP B018_A5C3               ; A551
ButterflyCatchSetPath10:
; ButterflyCatchSelectPath entry 10: sets the path table pointers $B0-$B3
    LDA #<B018_A334             ; A554
    STA EngineSpeedOld          ; A556
    LDA #>B018_A334             ; A558
    STA EngineSpeed             ; A55A
    LDA #<B018_A343             ; A55C
    STA EngineNearDistance      ; A55E
    LDA #>B018_A343             ; A560
    STA PathPointerYHi          ; A562
    JMP B018_A5C3               ; A564
ButterflyCatchSetPath11:
; ButterflyCatchSelectPath entry 11: sets the path table pointers $B0-$B3
    LDA #<B018_A352             ; A567
    STA EngineSpeedOld          ; A569
    LDA #>B018_A352             ; A56B
    STA EngineSpeed             ; A56D
    LDA #<B018_A361             ; A56F
    STA EngineNearDistance      ; A571
    LDA #>B018_A361             ; A573
    STA PathPointerYHi          ; A575
    JMP B018_A5C3               ; A577
ButterflyCatchSetPath12:
; ButterflyCatchSelectPath entry 12: sets the path table pointers $B0-$B3
    LDA #<B018_A370             ; A57A
    STA EngineSpeedOld          ; A57C
    LDA #>B018_A370             ; A57E
    STA EngineSpeed             ; A580
    LDA #<B018_A37F             ; A582
    STA EngineNearDistance      ; A584
    LDA #>B018_A37F             ; A586
    STA PathPointerYHi          ; A588
    JMP B018_A5C3               ; A58A
ButterflyCatchSetPath13:
; ButterflyCatchSelectPath entry 13: sets the path table pointers $B0-$B3
    LDA #<B018_A38E             ; A58D
    STA EngineSpeedOld          ; A58F
    LDA #>B018_A38E             ; A591
    STA EngineSpeed             ; A593
    LDA #<B018_A39D             ; A595
    STA EngineNearDistance      ; A597
    LDA #>B018_A39D             ; A599
    STA PathPointerYHi          ; A59B
    JMP B018_A5C3               ; A59D
ButterflyCatchSetPath14:
; ButterflyCatchSelectPath entry 14: sets the path table pointers $B0-$B3
    LDA #<B018_A3AC             ; A5A0
    STA EngineSpeedOld          ; A5A2
    LDA #>B018_A3AC             ; A5A4
    STA EngineSpeed             ; A5A6
    LDA #<B018_A3BB             ; A5A8
    STA EngineNearDistance      ; A5AA
    LDA #>B018_A3BB             ; A5AC
    STA PathPointerYHi          ; A5AE
    JMP B018_A5C3               ; A5B0
ButterflyCatchSetPath15:
; ButterflyCatchSelectPath entry 15: sets the path table pointers $B0-$B3
    LDA #<B018_A3CA             ; A5B3
    STA EngineSpeedOld          ; A5B5
    LDA #>B018_A3CA             ; A5B7
    STA EngineSpeed             ; A5B9
    LDA #<B018_A3D9             ; A5BB
    STA EngineNearDistance      ; A5BD
    LDA #>B018_A3D9             ; A5BF
    STA PathPointerYHi          ; A5C1
B018_A5C3:
    RTS                         ; A5C3
ButterflyCatchInitGame:
; caught counter, stage $060E=1, to-catch $060F=5, $0610=3, palette copies $0612-$0614, falls into $A5FD
    LDA #$00                    ; A5C4
    STA SfxStreamPtr            ; A5C6
    LDA #$00                    ; A5C8
    STA $060B                   ; A5CA
    LDA #$00                    ; A5CD
    STA $060D                   ; A5CF
    LDA #$01                    ; A5D2
    STA $060E                   ; A5D4
    LDA #$05                    ; A5D7
    STA $060F                   ; A5D9
    LDA #$03                    ; A5DC
    STA $0610                   ; A5DE
    LDA #$06                    ; A5E1
    STA $0615                   ; A5E3
    LDA #$00                    ; A5E6
    STA $0616                   ; A5E8
    LDA PaletteCopy+9           ; A5EB
    STA $0612                   ; A5EE
    LDA PaletteCopy+10          ; A5F1
    STA $0613                   ; A5F4
    LDA PaletteCopy+11          ; A5F7
    STA $0614                   ; A5FA
ButterflyCatchInitRound:
; net position $06CE/$06D0, net frames and speeds $06CA-$06DA, butterfly 1 state $0629-$0634, ...
    LDA #$D0                    ; A5FD
    STA $06CE                   ; A5FF
    LDA #$40                    ; A602
    STA $06D0                   ; A604
    LDA #$28                    ; A607
    STA $06CB                   ; A609
    STA $06CC                   ; A60C
    LDA #$01                    ; A60F
    STA $06CA                   ; A611
    LDA #$06                    ; A614
    STA $06CD                   ; A616
    LDA #$04                    ; A619
    STA $06DA                   ; A61B
    LDA #$C0                    ; A61E
    STA $06D7                   ; A620
    STA $06D9                   ; A623
    LDA #$00                    ; A626
    STA $06D3                   ; A628
    STA $06D2                   ; A62B
    STA $06D5                   ; A62E
    STA $06D4                   ; A631
    LDA #$30                    ; A634
    STA $062D                   ; A636
    LDA #$50                    ; A639
    STA $062E                   ; A63B
    LDA #$00                    ; A63E
    STA $062B                   ; A640
    LDA #$0F                    ; A643
    STA $0633                   ; A645
    LDA #$03                    ; A648
    STA $0634                   ; A64A
    LDA #$00                    ; A64D
    STA $0629                   ; A64F
    LDA #$40                    ; A652
    STA $0641                   ; A654
    LDA #$80                    ; A657
    STA $0642                   ; A659
    LDA #$08                    ; A65C
    STA $063F                   ; A65E
    LDA #$0F                    ; A661
    STA $0647                   ; A663
    LDA #$03                    ; A666
    STA $0648                   ; A668
    LDA #$01                    ; A66B
    STA $063D                   ; A66D
    LDA #$60                    ; A670
    STA $0655                   ; A672
    LDA #$50                    ; A675
    STA $0656                   ; A677
    LDA #$10                    ; A67A
    STA $0653                   ; A67C
    LDA #$0F                    ; A67F
    STA $065B                   ; A681
    LDA #$03                    ; A684
    STA $065C                   ; A686
    LDA #$01                    ; A689
    STA $0651                   ; A68B
    LDA #$A0                    ; A68E
    STA $0669                   ; A690
    LDA #$A0                    ; A693
    STA $066A                   ; A695
    LDA #$18                    ; A698
    STA $0667                   ; A69A
    LDA #$0F                    ; A69D
    STA $066F                   ; A69F
    LDA #$03                    ; A6A2
    STA $0670                   ; A6A4
    LDA #$01                    ; A6A7
    STA $0665                   ; A6A9
    LDA #$30                    ; A6AC
    STA $067D                   ; A6AE
    LDA #$D0                    ; A6B1
    STA $067E                   ; A6B3
    LDA #$20                    ; A6B6
    STA $067B                   ; A6B8
    LDA #$0F                    ; A6BB
    STA $0683                   ; A6BD
    LDA #$03                    ; A6C0
    STA $0684                   ; A6C2
    LDA #$01                    ; A6C5
    STA $0679                   ; A6C7
    RTS                         ; A6CA
ButterflyCatchReadPad:
; ReadPadsRaw; direction bits call $B5D6/$B5EE/$B606/$B61E; Start pressed: SetStateMajor $49
    JSR ReadPadsRaw             ; A6CB
    LDA PadHeld1                ; A6CE
    AND #$02                    ; A6D0
    BEQ B018_A6D7               ; A6D2
    JSR ButterflyCatchSetNetLeft; A6D4
B018_A6D7:
    LDA PadHeld1                ; A6D7
    AND #$01                    ; A6D9
    BEQ B018_A6E0               ; A6DB
    JSR ButterflyCatchSetNetRight; A6DD
B018_A6E0:
    LDA PadHeld1                ; A6E0
    AND #$08                    ; A6E2
    BEQ B018_A6E9               ; A6E4
    JSR ButterflyCatchSetNetUp  ; A6E6
B018_A6E9:
    LDA PadHeld1                ; A6E9
    AND #$04                    ; A6EB
    BEQ B018_A6F2               ; A6ED
    JSR ButterflyCatchSetNetDown; A6EF
B018_A6F2:
    LDA PadPressed1             ; A6F2
    AND #$80                    ; A6F4
    BEQ B018_A6F8               ; A6F6
B018_A6F8:
    LDA PadPressed1             ; A6F8
    AND #$40                    ; A6FA
    BEQ B018_A6FE               ; A6FC
B018_A6FE:
    LDA PadPressed1             ; A6FE
    AND #$10                    ; A700
    BEQ B018_A709               ; A702
    LDA #$49                    ; A704
    JSR SetStateMajor           ; A706
B018_A709:
    RTS                         ; A709
ButterflyCatchUpdateCreatures:
; ButterflyCatchDelay $20, net ($AFC4) and the five butterflies ($A725, $A8D1, $AA8A, $AC46, $AE04)
    LDA #$20                    ; A70A
    STA $0601                   ; A70C
    JSR ButterflyCatchDelay     ; A70F
    JSR ButterflyCatchUpdateNet ; A712
    JSR ButterflyCatchUpdateButterfly1; A715
    JSR ButterflyCatchUpdateButterfly2; A718
    JSR ButterflyCatchUpdateButterfly3; A71B
    JSR ButterflyCatchUpdateButterfly4; A71E
    JSR ButterflyCatchUpdateButterfly5; A721
    RTS                         ; A724
ButterflyCatchUpdateButterfly1:
; starts a flight ($A774), steps the path, picks and animates the frame, draws it with DrawSpriteByIndex when inside the field
    JSR ButterflyCatchStartFlight1; A725
    LDA $0629                   ; A728
    AND #$01                    ; A72B
    BEQ B018_A773               ; A72D
    JSR ButterflyCatchCheckPathEnd1; A72F
    JSR ButterflyCatchSetFrame1 ; A732
    JSR ButterflyCatchAnimate1  ; A735
    JSR ButterflyCatchStepPath1 ; A738
    LDA $062D                   ; A73B
    SEC                         ; A73E
    SBC #$10                    ; A73F
    BCC B018_A773               ; A741
    LDA $062D                   ; A743
    SEC                         ; A746
    SBC #$F0                    ; A747
    BCS B018_A773               ; A749
    LDA $062E                   ; A74B
    SEC                         ; A74E
    SBC #$20                    ; A74F
    BCC B018_A773               ; A751
    LDA $062E                   ; A753
    SEC                         ; A756
    SBC #$E8                    ; A757
    BCS B018_A773               ; A759
    LDA $062E                   ; A75B
    STA ObjRecord+4             ; A75E
    LDA $062D                   ; A760
    STA ObjRecord+6             ; A763
    LDA #$00                    ; A765
    STA ObjRecord+9             ; A767
    LDA #$04                    ; A769
    STA ObjRecord+14            ; A76B
    LDA $062C                   ; A76D
    JSR DrawSpriteByIndex       ; A770
B018_A773:
    RTS                         ; A773
ButterflyCatchStartFlight1:
; when $0629 bit 0 clear: SelectPath by $0603, entry point on a screen edge, path step $0633 = 0
    LDA $0629                   ; A774
    AND #$01                    ; A777
    BNE B018_A7C8               ; A779
    LDA $0603                   ; A77B
    STA SfxStreamPtr            ; A77E
    JSR ButterflyCatchSelectPath; A780
    LDA #$00                    ; A783
    STA $0633                   ; A785
    LDA $0629                   ; A788
    ORA #$01                    ; A78B
    STA $0629                   ; A78D
    LDA $0603                   ; A790
    AND #$01                    ; A793
    BNE B018_A7B1               ; A795
    LDA $0603                   ; A797
    STA $062D                   ; A79A
    AND #$02                    ; A79D
    BEQ B018_A7A9               ; A79F
    LDA #$10                    ; A7A1
    STA $062E                   ; A7A3
    JMP B018_A7C8               ; A7A6
B018_A7A9:
    LDA #$F0                    ; A7A9
    STA $062E                   ; A7AB
    JMP B018_A7C8               ; A7AE
B018_A7B1:
    LDA $0603                   ; A7B1
    STA $062E                   ; A7B4
    AND #$02                    ; A7B7
    BEQ B018_A7C3               ; A7B9
    LDA #$10                    ; A7BB
    STA $062D                   ; A7BD
    JMP B018_A7C8               ; A7C0
B018_A7C3:
    LDA #$F0                    ; A7C3
    STA $062D                   ; A7C5
B018_A7C8:
    RTS                         ; A7C8
B018_A7C9:
    LDA $0629                   ; A7C9
    AND #$FE                    ; A7CC
    STA $0629                   ; A7CE
    RTS                         ; A7D1
ButterflyCatchStepPath1:
; moves X $062D / Y $062E by path step $0633 of ($B0)/($B2) (bit 4 = negative)
    LDA $0633                   ; A7D2
    CMP #$0F                    ; A7D5
    BEQ B018_A83E               ; A7D7
    LDY $0633                   ; A7D9
    LDA (EngineSpeedOld),Y      ; A7DC
    AND #$10                    ; A7DE
    BEQ B018_A7F8               ; A7E0
    LDA (EngineSpeedOld),Y      ; A7E2
    AND #$0F                    ; A7E4
    STA $0602                   ; A7E6
    LDA $062D                   ; A7E9
    SEC                         ; A7EC
    SBC $0602                   ; A7ED
    BCC B018_A7C9               ; A7F0
    STA $062D                   ; A7F2
    JMP B018_A805               ; A7F5
B018_A7F8:
    LDA (EngineSpeedOld),Y      ; A7F8
    AND #$0F                    ; A7FA
    CLC                         ; A7FC
    ADC $062D                   ; A7FD
    BCS B018_A7C9               ; A800
    STA $062D                   ; A802
B018_A805:
    LDA (EngineNearDistance),Y  ; A805
    AND #$10                    ; A807
    BEQ B018_A821               ; A809
    LDA (EngineNearDistance),Y  ; A80B
    AND #$0F                    ; A80D
    STA $0602                   ; A80F
    LDA $062E                   ; A812
    SEC                         ; A815
    SBC $0602                   ; A816
    BCC B018_A7C9               ; A819
    STA $062E                   ; A81B
    JMP B018_A82E               ; A81E
B018_A821:
    LDA (EngineNearDistance),Y  ; A821
    AND #$0F                    ; A823
    CLC                         ; A825
    ADC $062E                   ; A826
    BCS B018_A7C9               ; A829
    STA $062E                   ; A82B
B018_A82E:
    DEC $0634                   ; A82E
    LDA $0634                   ; A831
    BNE B018_A83E               ; A834
    INC $0633                   ; A836
    LDA #$03                    ; A839
    STA $0634                   ; A83B
B018_A83E:
    RTS                         ; A83E
ButterflyCatchSetFrame1:
; chooses the frame $062B by the larger component and sign of the current path step
    LDA $0633                   ; A83F
    CMP #$0F                    ; A842
    BEQ B018_A883               ; A844
    LDY $0633                   ; A846
    LDA (EngineNearDistance),Y  ; A849
    AND #$0F                    ; A84B
    STA $0602                   ; A84D
    LDA (EngineSpeedOld),Y      ; A850
    AND #$0F                    ; A852
    SEC                         ; A854
    SBC $0602                   ; A855
    BCC B018_A870               ; A858
    LDA (EngineSpeedOld),Y      ; A85A
    AND #$10                    ; A85C
    BEQ B018_A868               ; A85E
    LDA #$06                    ; A860
    STA $062B                   ; A862
    JMP B018_A883               ; A865
B018_A868:
    LDA #$02                    ; A868
    STA $062B                   ; A86A
    JMP B018_A883               ; A86D
B018_A870:
    LDA (EngineNearDistance),Y  ; A870
    AND #$10                    ; A872
    BEQ B018_A87E               ; A874
    LDA #$00                    ; A876
    STA $062B                   ; A878
    JMP B018_A883               ; A87B
B018_A87E:
    LDA #$04                    ; A87E
    STA $062B                   ; A880
B018_A883:
    RTS                         ; A883
ButterflyCatchAnimate1:
; $062C alternates between base frame $062B and the next frame
    LDA $062C                   ; A884
    CMP $062B                   ; A887
    BEQ B018_A895               ; A88A
    LDA $062B                   ; A88C
    STA $062C                   ; A88F
    JMP B018_A898               ; A892
B018_A895:
    INC $062C                   ; A895
B018_A898:
    RTS                         ; A898
ButterflyCatchCheckPathEnd1:
; at path end ($0633=$0F) outside the field: SelectPath again, step 0
    LDA $0633                   ; A899
    CMP #$0F                    ; A89C
    BNE B018_A8D0               ; A89E
    LDA $062D                   ; A8A0
    SEC                         ; A8A3
    SBC #$10                    ; A8A4
    BCC B018_A8C3               ; A8A6
    LDA #$F0                    ; A8A8
    SEC                         ; A8AA
    SBC $062D                   ; A8AB
    BCC B018_A8C3               ; A8AE
    LDA $062E                   ; A8B0
    SEC                         ; A8B3
    SBC #$20                    ; A8B4
    BCC B018_A8C3               ; A8B6
    LDA #$E8                    ; A8B8
    SEC                         ; A8BA
    SBC $062E                   ; A8BB
    BCC B018_A8C3               ; A8BE
    JMP B018_A8D0               ; A8C0
B018_A8C3:
    LDA $0603                   ; A8C3
    STA SfxStreamPtr            ; A8C6
    JSR ButterflyCatchSelectPath; A8C8
    LDA #$00                    ; A8CB
    STA $0633                   ; A8CD
B018_A8D0:
    RTS                         ; A8D0
ButterflyCatchUpdateButterfly2:
; copy of $A725 for the block at $063D-$0647, enabled by $063E
    LDA $063E                   ; A8D1
    BEQ B018_A924               ; A8D4
    JSR ButterflyCatchStartFlight2; A8D6
    LDA $063D                   ; A8D9
    AND #$01                    ; A8DC
    BEQ B018_A924               ; A8DE
    JSR ButterflyCatchCheckPathEnd2; A8E0
    JSR ButterflyCatchSetFrame2 ; A8E3
    JSR ButterflyCatchAnimate2  ; A8E6
    JSR ButterflyCatchStepPath2 ; A8E9
    LDA $0641                   ; A8EC
    SEC                         ; A8EF
    SBC #$10                    ; A8F0
    BCC B018_A924               ; A8F2
    LDA $0641                   ; A8F4
    SEC                         ; A8F7
    SBC #$F0                    ; A8F8
    BCS B018_A924               ; A8FA
    LDA $0642                   ; A8FC
    SEC                         ; A8FF
    SBC #$20                    ; A900
    BCC B018_A924               ; A902
    LDA $0642                   ; A904
    SEC                         ; A907
    SBC #$E8                    ; A908
    BCS B018_A924               ; A90A
    LDA $0642                   ; A90C
    STA ObjRecord+4             ; A90F
    LDA $0641                   ; A911
    STA ObjRecord+6             ; A914
    LDA #$00                    ; A916
    STA ObjRecord+9             ; A918
    LDA #$04                    ; A91A
    STA ObjRecord+14            ; A91C
    LDA $0640                   ; A91E
    JSR DrawSpriteByIndex       ; A921
B018_A924:
    RTS                         ; A924
ButterflyCatchStartFlight2:
; copy of ButterflyCatchStartFlight1 for butterfly 2 ($063D-$0647)
    LDA $063D                   ; A925
    AND #$01                    ; A928
    BNE B018_A980               ; A92A
    LDA $0603                   ; A92C
    ROR A                       ; A92F
    STA SfxStreamPtr            ; A930
    JSR ButterflyCatchSelectPath; A932
    LDA #$00                    ; A935
    STA $0647                   ; A937
    LDA $063D                   ; A93A
    ORA #$01                    ; A93D
    STA $063D                   ; A93F
    LDA $0603                   ; A942
    AND #$01                    ; A945
    BNE B018_A966               ; A947
    LDA $0603                   ; A949
    CLC                         ; A94C
    ADC #$13                    ; A94D
    STA $0641                   ; A94F
    AND #$02                    ; A952
    BEQ B018_A95E               ; A954
    LDA #$10                    ; A956
    STA $0642                   ; A958
    JMP B018_A980               ; A95B
B018_A95E:
    LDA #$F0                    ; A95E
    STA $0642                   ; A960
    JMP B018_A980               ; A963
B018_A966:
    LDA $0603                   ; A966
    CLC                         ; A969
    ADC #$13                    ; A96A
    STA $0642                   ; A96C
    AND #$02                    ; A96F
    BEQ B018_A97B               ; A971
    LDA #$10                    ; A973
    STA $0641                   ; A975
    JMP B018_A980               ; A978
B018_A97B:
    LDA #$F0                    ; A97B
    STA $0641                   ; A97D
B018_A980:
    RTS                         ; A980
B018_A981:
    LDA $063D                   ; A981
    AND #$FE                    ; A984
    STA $063D                   ; A986
    RTS                         ; A989
ButterflyCatchStepPath2:
; copy of ButterflyCatchStepPath1 for butterfly 2
    LDA $0647                   ; A98A
    CMP #$0F                    ; A98D
    BEQ B018_A9F6               ; A98F
    LDY $0647                   ; A991
    LDA (EngineSpeedOld),Y      ; A994
    AND #$10                    ; A996
    BEQ B018_A9B0               ; A998
    LDA (EngineSpeedOld),Y      ; A99A
    AND #$0F                    ; A99C
    STA $0602                   ; A99E
    LDA $0641                   ; A9A1
    SEC                         ; A9A4
    SBC $0602                   ; A9A5
    BCC B018_A981               ; A9A8
    STA $0641                   ; A9AA
    JMP B018_A9BD               ; A9AD
B018_A9B0:
    LDA (EngineSpeedOld),Y      ; A9B0
    AND #$0F                    ; A9B2
    CLC                         ; A9B4
    ADC $0641                   ; A9B5
    BCS B018_A981               ; A9B8
    STA $0641                   ; A9BA
B018_A9BD:
    LDA (EngineNearDistance),Y  ; A9BD
    AND #$10                    ; A9BF
    BEQ B018_A9D9               ; A9C1
    LDA (EngineNearDistance),Y  ; A9C3
    AND #$0F                    ; A9C5
    STA $0602                   ; A9C7
    LDA $0642                   ; A9CA
    SEC                         ; A9CD
    SBC $0602                   ; A9CE
    BCC B018_A981               ; A9D1
    STA $0642                   ; A9D3
    JMP B018_A9E6               ; A9D6
B018_A9D9:
    LDA (EngineNearDistance),Y  ; A9D9
    AND #$0F                    ; A9DB
    CLC                         ; A9DD
    ADC $0642                   ; A9DE
    BCS B018_A981               ; A9E1
    STA $0642                   ; A9E3
B018_A9E6:
    DEC $0648                   ; A9E6
    LDA $0648                   ; A9E9
    BNE B018_A9F6               ; A9EC
    INC $0647                   ; A9EE
    LDA #$03                    ; A9F1
    STA $0648                   ; A9F3
B018_A9F6:
    RTS                         ; A9F6
ButterflyCatchSetFrame2:
; copy of ButterflyCatchSetFrame1 for butterfly 2
    LDA $0647                   ; A9F7
    CMP #$0F                    ; A9FA
    BEQ B018_AA3B               ; A9FC
    LDY $0647                   ; A9FE
    LDA (EngineNearDistance),Y  ; AA01
    AND #$0F                    ; AA03
    STA $0602                   ; AA05
    LDA (EngineSpeedOld),Y      ; AA08
    AND #$0F                    ; AA0A
    SEC                         ; AA0C
    SBC $0602                   ; AA0D
    BCC B018_AA28               ; AA10
    LDA (EngineSpeedOld),Y      ; AA12
    AND #$10                    ; AA14
    BEQ B018_AA20               ; AA16
    LDA #$0E                    ; AA18
    STA $063F                   ; AA1A
    JMP B018_AA3B               ; AA1D
B018_AA20:
    LDA #$0A                    ; AA20
    STA $063F                   ; AA22
    JMP B018_AA3B               ; AA25
B018_AA28:
    LDA (EngineNearDistance),Y  ; AA28
    AND #$10                    ; AA2A
    BEQ B018_AA36               ; AA2C
    LDA #$08                    ; AA2E
    STA $063F                   ; AA30
    JMP B018_AA3B               ; AA33
B018_AA36:
    LDA #$0C                    ; AA36
    STA $063F                   ; AA38
B018_AA3B:
    RTS                         ; AA3B
ButterflyCatchAnimate2:
; $0640 alternates between base frame $063F and the next frame
    LDA $0640                   ; AA3C
    CMP $063F                   ; AA3F
    BEQ B018_AA4D               ; AA42
    LDA $063F                   ; AA44
    STA $0640                   ; AA47
    JMP B018_AA50               ; AA4A
B018_AA4D:
    INC $0640                   ; AA4D
B018_AA50:
    RTS                         ; AA50
ButterflyCatchCheckPathEnd2:
; copy of ButterflyCatchCheckPathEnd1 for butterfly 2 (path step $0647)
    LDA $0647                   ; AA51
    CMP #$0F                    ; AA54
    BNE B018_AA89               ; AA56
    LDA $0641                   ; AA58
    SEC                         ; AA5B
    SBC #$10                    ; AA5C
    BCC B018_AA7B               ; AA5E
    LDA #$F0                    ; AA60
    SEC                         ; AA62
    SBC $0641                   ; AA63
    BCC B018_AA7B               ; AA66
    LDA $0642                   ; AA68
    SEC                         ; AA6B
    SBC #$20                    ; AA6C
    BCC B018_AA7B               ; AA6E
    LDA #$E8                    ; AA70
    SEC                         ; AA72
    SBC $0642                   ; AA73
    BCC B018_AA7B               ; AA76
    JMP B018_AA89               ; AA78
B018_AA7B:
    LDA $0603                   ; AA7B
    ROR A                       ; AA7E
    STA SfxStreamPtr            ; AA7F
    JSR ButterflyCatchSelectPath; AA81
    LDA #$00                    ; AA84
    STA $0647                   ; AA86
B018_AA89:
    RTS                         ; AA89
ButterflyCatchUpdateButterfly3:
; copy of $A725 for the block at $0651-, enabled by $0652
    LDA $0652                   ; AA8A
    BEQ B018_AADD               ; AA8D
    JSR ButterflyCatchStartFlight3; AA8F
    LDA $0651                   ; AA92
    AND #$01                    ; AA95
    BEQ B018_AADD               ; AA97
    JSR ButterflyCatchCheckPathEnd3; AA99
    JSR ButterflyCatchSetFrame3 ; AA9C
    JSR ButterflyCatchAnimate3  ; AA9F
    JSR ButterflyCatchStepPath3 ; AAA2
    LDA $0655                   ; AAA5
    SEC                         ; AAA8
    SBC #$10                    ; AAA9
    BCC B018_AADD               ; AAAB
    LDA $0655                   ; AAAD
    SEC                         ; AAB0
    SBC #$F0                    ; AAB1
    BCS B018_AADD               ; AAB3
    LDA $0656                   ; AAB5
    SEC                         ; AAB8
    SBC #$20                    ; AAB9
    BCC B018_AADD               ; AABB
    LDA $0656                   ; AABD
    SEC                         ; AAC0
    SBC #$E8                    ; AAC1
    BCS B018_AADD               ; AAC3
    LDA $0656                   ; AAC5
    STA ObjRecord+4             ; AAC8
    LDA $0655                   ; AACA
    STA ObjRecord+6             ; AACD
    LDA #$00                    ; AACF
    STA ObjRecord+9             ; AAD1
    LDA #$04                    ; AAD3
    STA ObjRecord+14            ; AAD5
    LDA $0654                   ; AAD7
    JSR DrawSpriteByIndex       ; AADA
B018_AADD:
    RTS                         ; AADD
ButterflyCatchStartFlight3:
; copy of ButterflyCatchStartFlight1 for butterfly 3 ($0651-)
    LDA $0651                   ; AADE
    AND #$01                    ; AAE1
    BNE B018_AB3A               ; AAE3
    LDA $0603                   ; AAE5
    ROR A                       ; AAE8
    ROR A                       ; AAE9
    STA SfxStreamPtr            ; AAEA
    JSR ButterflyCatchSelectPath; AAEC
    LDA #$00                    ; AAEF
    STA $065B                   ; AAF1
    LDA $0651                   ; AAF4
    ORA #$01                    ; AAF7
    STA $0651                   ; AAF9
    LDA $0603                   ; AAFC
    AND #$01                    ; AAFF
    BNE B018_AB20               ; AB01
    LDA $0603                   ; AB03
    CLC                         ; AB06
    ADC #$35                    ; AB07
    STA $0655                   ; AB09
    AND #$02                    ; AB0C
    BEQ B018_AB18               ; AB0E
    LDA #$10                    ; AB10
    STA $0656                   ; AB12
    JMP B018_AB3A               ; AB15
B018_AB18:
    LDA #$F0                    ; AB18
    STA $0656                   ; AB1A
    JMP B018_AB3A               ; AB1D
B018_AB20:
    LDA $0603                   ; AB20
    CLC                         ; AB23
    ADC #$35                    ; AB24
    STA $0656                   ; AB26
    AND #$02                    ; AB29
    BEQ B018_AB35               ; AB2B
    LDA #$10                    ; AB2D
    STA $0655                   ; AB2F
    JMP B018_AB3A               ; AB32
B018_AB35:
    LDA #$F0                    ; AB35
    STA $0655                   ; AB37
B018_AB3A:
    RTS                         ; AB3A
B018_AB3B:
    LDA $0651                   ; AB3B
    AND #$FE                    ; AB3E
    STA $0651                   ; AB40
    RTS                         ; AB43
ButterflyCatchStepPath3:
; copy of ButterflyCatchStepPath1 for butterfly 3 (path step $065B)
    LDA $065B                   ; AB44
    CMP #$0F                    ; AB47
    BEQ B018_ABB0               ; AB49
    LDY $065B                   ; AB4B
    LDA (EngineSpeedOld),Y      ; AB4E
    AND #$10                    ; AB50
    BEQ B018_AB6A               ; AB52
    LDA (EngineSpeedOld),Y      ; AB54
    AND #$0F                    ; AB56
    STA $0602                   ; AB58
    LDA $0655                   ; AB5B
    SEC                         ; AB5E
    SBC $0602                   ; AB5F
    BCC B018_AB3B               ; AB62
    STA $0655                   ; AB64
    JMP B018_AB77               ; AB67
B018_AB6A:
    LDA (EngineSpeedOld),Y      ; AB6A
    AND #$0F                    ; AB6C
    CLC                         ; AB6E
    ADC $0655                   ; AB6F
    BCS B018_AB3B               ; AB72
    STA $0655                   ; AB74
B018_AB77:
    LDA (EngineNearDistance),Y  ; AB77
    AND #$10                    ; AB79
    BEQ B018_AB93               ; AB7B
    LDA (EngineNearDistance),Y  ; AB7D
    AND #$0F                    ; AB7F
    STA $0602                   ; AB81
    LDA $0656                   ; AB84
    SEC                         ; AB87
    SBC $0602                   ; AB88
    BCC B018_AB3B               ; AB8B
    STA $0656                   ; AB8D
    JMP B018_ABA0               ; AB90
B018_AB93:
    LDA (EngineNearDistance),Y  ; AB93
    AND #$0F                    ; AB95
    CLC                         ; AB97
    ADC $0656                   ; AB98
    BCS B018_AB3B               ; AB9B
    STA $0656                   ; AB9D
B018_ABA0:
    DEC $065C                   ; ABA0
    LDA $065C                   ; ABA3
    BNE B018_ABB0               ; ABA6
    INC $065B                   ; ABA8
    LDA #$03                    ; ABAB
    STA $065C                   ; ABAD
B018_ABB0:
    RTS                         ; ABB0
ButterflyCatchSetFrame3:
; copy of ButterflyCatchSetFrame1 for butterfly 3
    LDA $065B                   ; ABB1
    CMP #$0F                    ; ABB4
    BEQ B018_ABF5               ; ABB6
    LDY $065B                   ; ABB8
    LDA (EngineNearDistance),Y  ; ABBB
    AND #$0F                    ; ABBD
    STA $0602                   ; ABBF
    LDA (EngineSpeedOld),Y      ; ABC2
    AND #$0F                    ; ABC4
    SEC                         ; ABC6
    SBC $0602                   ; ABC7
    BCC B018_ABE2               ; ABCA
    LDA (EngineSpeedOld),Y      ; ABCC
    AND #$10                    ; ABCE
    BEQ B018_ABDA               ; ABD0
    LDA #$16                    ; ABD2
    STA $0653                   ; ABD4
    JMP B018_ABF5               ; ABD7
B018_ABDA:
    LDA #$12                    ; ABDA
    STA $0653                   ; ABDC
    JMP B018_ABF5               ; ABDF
B018_ABE2:
    LDA (EngineNearDistance),Y  ; ABE2
    AND #$10                    ; ABE4
    BEQ B018_ABF0               ; ABE6
    LDA #$10                    ; ABE8
    STA $0653                   ; ABEA
    JMP B018_ABF5               ; ABED
B018_ABF0:
    LDA #$14                    ; ABF0
    STA $0653                   ; ABF2
B018_ABF5:
    RTS                         ; ABF5
ButterflyCatchAnimate3:
; copy of ButterflyCatchAnimate1 for butterfly 3
    LDA $0654                   ; ABF6
    CMP $0653                   ; ABF9
    BEQ B018_AC07               ; ABFC
    LDA $0653                   ; ABFE
    STA $0654                   ; AC01
    JMP B018_AC0A               ; AC04
B018_AC07:
    INC $0654                   ; AC07
B018_AC0A:
    RTS                         ; AC0A
ButterflyCatchCheckPathEnd3:
; copy of ButterflyCatchCheckPathEnd1 for butterfly 3
    LDA $065B                   ; AC0B
    CMP #$0F                    ; AC0E
    BNE B018_AC45               ; AC10
    LDA $0655                   ; AC12
    SEC                         ; AC15
    SBC #$10                    ; AC16
    BCC B018_AC35               ; AC18
    LDA #$F0                    ; AC1A
    SEC                         ; AC1C
    SBC $0655                   ; AC1D
    BCC B018_AC35               ; AC20
    LDA $0656                   ; AC22
    SEC                         ; AC25
    SBC #$20                    ; AC26
    BCC B018_AC35               ; AC28
    LDA #$E8                    ; AC2A
    SEC                         ; AC2C
    SBC $0656                   ; AC2D
    BCC B018_AC35               ; AC30
    JMP B018_AC45               ; AC32
B018_AC35:
    LDA $0603                   ; AC35
    ROR A                       ; AC38
    ROR A                       ; AC39
    ROR A                       ; AC3A
    STA SfxStreamPtr            ; AC3B
    JSR ButterflyCatchSelectPath; AC3D
    LDA #$00                    ; AC40
    STA $065B                   ; AC42
B018_AC45:
    RTS                         ; AC45
ButterflyCatchUpdateButterfly4:
; copy of $A725 for the block at $0665-, enabled by $0666
    LDA $0666                   ; AC46
    BEQ B018_AC99               ; AC49
    JSR ButterflyCatchStartFlight4; AC4B
    LDA $0665                   ; AC4E
    AND #$01                    ; AC51
    BEQ B018_AC99               ; AC53
    JSR ButterflyCatchCheckPathEnd4; AC55
    JSR ButterflyCatchSetFrame4 ; AC58
    JSR ButterflyCatchAnimate4  ; AC5B
    JSR ButterflyCatchStepPath4 ; AC5E
    LDA $0669                   ; AC61
    SEC                         ; AC64
    SBC #$10                    ; AC65
    BCC B018_AC99               ; AC67
    LDA $0669                   ; AC69
    SEC                         ; AC6C
    SBC #$F0                    ; AC6D
    BCS B018_AC99               ; AC6F
    LDA $066A                   ; AC71
    SEC                         ; AC74
    SBC #$20                    ; AC75
    BCC B018_AC99               ; AC77
    LDA $066A                   ; AC79
    SEC                         ; AC7C
    SBC #$E8                    ; AC7D
    BCS B018_AC99               ; AC7F
    LDA $066A                   ; AC81
    STA ObjRecord+4             ; AC84
    LDA $0669                   ; AC86
    STA ObjRecord+6             ; AC89
    LDA #$00                    ; AC8B
    STA ObjRecord+9             ; AC8D
    LDA #$04                    ; AC8F
    STA ObjRecord+14            ; AC91
    LDA $0668                   ; AC93
    JSR DrawSpriteByIndex       ; AC96
B018_AC99:
    RTS                         ; AC99
ButterflyCatchStartFlight4:
; copy of ButterflyCatchStartFlight1 for butterfly 4 ($0665-)
    LDA $0665                   ; AC9A
    AND #$01                    ; AC9D
    BNE B018_ACF7               ; AC9F
    LDA $0603                   ; ACA1
    ROR A                       ; ACA4
    ROR A                       ; ACA5
    ROR A                       ; ACA6
    STA SfxStreamPtr            ; ACA7
    JSR ButterflyCatchSelectPath; ACA9
    LDA #$00                    ; ACAC
    STA $066F                   ; ACAE
    LDA $0665                   ; ACB1
    ORA #$01                    ; ACB4
    STA $0665                   ; ACB6
    LDA $0603                   ; ACB9
    AND #$01                    ; ACBC
    BNE B018_ACDD               ; ACBE
    LDA $0603                   ; ACC0
    CLC                         ; ACC3
    ADC #$57                    ; ACC4
    STA $0669                   ; ACC6
    AND #$02                    ; ACC9
    BEQ B018_ACD5               ; ACCB
    LDA #$10                    ; ACCD
    STA $066A                   ; ACCF
    JMP B018_ACF7               ; ACD2
B018_ACD5:
    LDA #$F0                    ; ACD5
    STA $066A                   ; ACD7
    JMP B018_ACF7               ; ACDA
B018_ACDD:
    LDA $0603                   ; ACDD
    CLC                         ; ACE0
    ADC #$57                    ; ACE1
    STA $066A                   ; ACE3
    AND #$02                    ; ACE6
    BEQ B018_ACF2               ; ACE8
    LDA #$10                    ; ACEA
    STA $0669                   ; ACEC
    JMP B018_ACF7               ; ACEF
B018_ACF2:
    LDA #$F0                    ; ACF2
    STA $0669                   ; ACF4
B018_ACF7:
    RTS                         ; ACF7
B018_ACF8:
    LDA $0665                   ; ACF8
    AND #$FE                    ; ACFB
    STA $0665                   ; ACFD
    RTS                         ; AD00
ButterflyCatchStepPath4:
; copy of ButterflyCatchStepPath1 for butterfly 4
    LDA $066F                   ; AD01
    CMP #$0F                    ; AD04
    BEQ B018_AD6D               ; AD06
    LDY $066F                   ; AD08
    LDA (EngineSpeedOld),Y      ; AD0B
    AND #$10                    ; AD0D
    BEQ B018_AD27               ; AD0F
    LDA (EngineSpeedOld),Y      ; AD11
    AND #$0F                    ; AD13
    STA $0602                   ; AD15
    LDA $0669                   ; AD18
    SEC                         ; AD1B
    SBC $0602                   ; AD1C
    BCC B018_ACF8               ; AD1F
    STA $0669                   ; AD21
    JMP B018_AD34               ; AD24
B018_AD27:
    LDA (EngineSpeedOld),Y      ; AD27
    AND #$0F                    ; AD29
    CLC                         ; AD2B
    ADC $0669                   ; AD2C
    BCS B018_ACF8               ; AD2F
    STA $0669                   ; AD31
B018_AD34:
    LDA (EngineNearDistance),Y  ; AD34
    AND #$10                    ; AD36
    BEQ B018_AD50               ; AD38
    LDA (EngineNearDistance),Y  ; AD3A
    AND #$0F                    ; AD3C
    STA $0602                   ; AD3E
    LDA $066A                   ; AD41
    SEC                         ; AD44
    SBC $0602                   ; AD45
    BCC B018_ACF8               ; AD48
    STA $066A                   ; AD4A
    JMP B018_AD5D               ; AD4D
B018_AD50:
    LDA (EngineNearDistance),Y  ; AD50
    AND #$0F                    ; AD52
    CLC                         ; AD54
    ADC $066A                   ; AD55
    BCS B018_ACF8               ; AD58
    STA $066A                   ; AD5A
B018_AD5D:
    DEC $0670                   ; AD5D
    LDA $0670                   ; AD60
    BNE B018_AD6D               ; AD63
    INC $066F                   ; AD65
    LDA #$03                    ; AD68
    STA $0670                   ; AD6A
B018_AD6D:
    RTS                         ; AD6D
ButterflyCatchSetFrame4:
; copy of ButterflyCatchSetFrame1 for butterfly 4
    LDA $066F                   ; AD6E
    CMP #$0F                    ; AD71
    BEQ B018_ADB2               ; AD73
    LDY $066F                   ; AD75
    LDA (EngineNearDistance),Y  ; AD78
    AND #$0F                    ; AD7A
    STA $0602                   ; AD7C
    LDA (EngineSpeedOld),Y      ; AD7F
    AND #$0F                    ; AD81
    SEC                         ; AD83
    SBC $0602                   ; AD84
    BCC B018_AD9F               ; AD87
    LDA (EngineSpeedOld),Y      ; AD89
    AND #$10                    ; AD8B
    BEQ B018_AD97               ; AD8D
    LDA #$1E                    ; AD8F
    STA $0667                   ; AD91
    JMP B018_ADB2               ; AD94
B018_AD97:
    LDA #$1A                    ; AD97
    STA $0667                   ; AD99
    JMP B018_ADB2               ; AD9C
B018_AD9F:
    LDA (EngineNearDistance),Y  ; AD9F
    AND #$10                    ; ADA1
    BEQ B018_ADAD               ; ADA3
    LDA #$18                    ; ADA5
    STA $0667                   ; ADA7
    JMP B018_ADB2               ; ADAA
B018_ADAD:
    LDA #$1C                    ; ADAD
    STA $0667                   ; ADAF
B018_ADB2:
    RTS                         ; ADB2
ButterflyCatchAnimate4:
; copy of ButterflyCatchAnimate1 for butterfly 4
    LDA $0668                   ; ADB3
    CMP $0667                   ; ADB6
    BEQ B018_ADC4               ; ADB9
    LDA $0667                   ; ADBB
    STA $0668                   ; ADBE
    JMP B018_ADC7               ; ADC1
B018_ADC4:
    INC $0668                   ; ADC4
B018_ADC7:
    RTS                         ; ADC7
ButterflyCatchCheckPathEnd4:
; copy of ButterflyCatchCheckPathEnd1 for butterfly 4 (path step $066F)
    LDA $066F                   ; ADC8
    CMP #$0F                    ; ADCB
    BNE B018_AE03               ; ADCD
    LDA $0669                   ; ADCF
    SEC                         ; ADD2
    SBC #$10                    ; ADD3
    BCC B018_ADF2               ; ADD5
    LDA #$F0                    ; ADD7
    SEC                         ; ADD9
    SBC $0669                   ; ADDA
    BCC B018_ADF2               ; ADDD
    LDA $066A                   ; ADDF
    SEC                         ; ADE2
    SBC #$20                    ; ADE3
    BCC B018_ADF2               ; ADE5
    LDA #$E8                    ; ADE7
    SEC                         ; ADE9
    SBC $066A                   ; ADEA
    BCC B018_ADF2               ; ADED
    JMP B018_AE03               ; ADEF
B018_ADF2:
    LDA $0603                   ; ADF2
    ROR A                       ; ADF5
    ROR A                       ; ADF6
    ROR A                       ; ADF7
    ROR A                       ; ADF8
    STA SfxStreamPtr            ; ADF9
    JSR ButterflyCatchSelectPath; ADFB
    LDA #$00                    ; ADFE
    STA $066F                   ; AE00
B018_AE03:
    RTS                         ; AE03
ButterflyCatchUpdateButterfly5:
; copy of $A725 for the block at $0679-, enabled by $067A
    LDA $067A                   ; AE04
    BEQ B018_AE57               ; AE07
    JSR ButterflyCatchStartFlight5; AE09
    LDA $0679                   ; AE0C
    AND #$01                    ; AE0F
    BEQ B018_AE57               ; AE11
    JSR ButterflyCatchCheckPathEnd5; AE13
    JSR ButterflyCatchSetFrame5 ; AE16
    JSR ButterflyCatchAnimate5  ; AE19
    JSR ButterflyCatchStepPath5 ; AE1C
    LDA $067D                   ; AE1F
    SEC                         ; AE22
    SBC #$10                    ; AE23
    BCC B018_AE57               ; AE25
    LDA $067D                   ; AE27
    SEC                         ; AE2A
    SBC #$F0                    ; AE2B
    BCS B018_AE57               ; AE2D
    LDA $067E                   ; AE2F
    SEC                         ; AE32
    SBC #$20                    ; AE33
    BCC B018_AE57               ; AE35
    LDA $067E                   ; AE37
    SEC                         ; AE3A
    SBC #$E8                    ; AE3B
    BCS B018_AE57               ; AE3D
    LDA $067E                   ; AE3F
    STA ObjRecord+4             ; AE42
    LDA $067D                   ; AE44
    STA ObjRecord+6             ; AE47
    LDA #$00                    ; AE49
    STA ObjRecord+9             ; AE4B
    LDA #$04                    ; AE4D
    STA ObjRecord+14            ; AE4F
    LDA $067C                   ; AE51
    JSR DrawSpriteByIndex       ; AE54
B018_AE57:
    RTS                         ; AE57
ButterflyCatchStartFlight5:
; copy of ButterflyCatchStartFlight1 for butterfly 5 ($0679-)
    LDA $0679                   ; AE58
    AND #$01                    ; AE5B
    BNE B018_AEB6               ; AE5D
    LDA $0603                   ; AE5F
    ROR A                       ; AE62
    ROR A                       ; AE63
    ROR A                       ; AE64
    ROR A                       ; AE65
    STA SfxStreamPtr            ; AE66
    JSR ButterflyCatchSelectPath; AE68
    LDA #$00                    ; AE6B
    STA $0683                   ; AE6D
    LDA $0679                   ; AE70
    ORA #$01                    ; AE73
    STA $0679                   ; AE75
    LDA $0603                   ; AE78
    AND #$01                    ; AE7B
    BNE B018_AE9C               ; AE7D
    LDA $0603                   ; AE7F
    CLC                         ; AE82
    ADC #$79                    ; AE83
    STA $067D                   ; AE85
    AND #$02                    ; AE88
    BEQ B018_AE94               ; AE8A
    LDA #$10                    ; AE8C
    STA $067E                   ; AE8E
    JMP B018_AEB6               ; AE91
B018_AE94:
    LDA #$F0                    ; AE94
    STA $067E                   ; AE96
    JMP B018_AEB6               ; AE99
B018_AE9C:
    LDA $0603                   ; AE9C
    CLC                         ; AE9F
    ADC #$79                    ; AEA0
    STA $067E                   ; AEA2
    AND #$02                    ; AEA5
    BEQ B018_AEB1               ; AEA7
    LDA #$10                    ; AEA9
    STA $067D                   ; AEAB
    JMP B018_AEB6               ; AEAE
B018_AEB1:
    LDA #$F0                    ; AEB1
    STA $067D                   ; AEB3
B018_AEB6:
    RTS                         ; AEB6
B018_AEB7:
    LDA $0679                   ; AEB7
    AND #$FE                    ; AEBA
    STA $0679                   ; AEBC
    RTS                         ; AEBF
ButterflyCatchStepPath5:
; copy of ButterflyCatchStepPath1 for butterfly 5
    LDA $0683                   ; AEC0
    CMP #$0F                    ; AEC3
    BEQ B018_AF2C               ; AEC5
    LDY $0683                   ; AEC7
    LDA (EngineSpeedOld),Y      ; AECA
    AND #$10                    ; AECC
    BEQ B018_AEE6               ; AECE
    LDA (EngineSpeedOld),Y      ; AED0
    AND #$0F                    ; AED2
    STA $0602                   ; AED4
    LDA $067D                   ; AED7
    SEC                         ; AEDA
    SBC $0602                   ; AEDB
    BCC B018_AEB7               ; AEDE
    STA $067D                   ; AEE0
    JMP B018_AEF3               ; AEE3
B018_AEE6:
    LDA (EngineSpeedOld),Y      ; AEE6
    AND #$0F                    ; AEE8
    CLC                         ; AEEA
    ADC $067D                   ; AEEB
    BCS B018_AEB7               ; AEEE
    STA $067D                   ; AEF0
B018_AEF3:
    LDA (EngineNearDistance),Y  ; AEF3
    AND #$10                    ; AEF5
    BEQ B018_AF0F               ; AEF7
    LDA (EngineNearDistance),Y  ; AEF9
    AND #$0F                    ; AEFB
    STA $0602                   ; AEFD
    LDA $067E                   ; AF00
    SEC                         ; AF03
    SBC $0602                   ; AF04
    BCC B018_AEB7               ; AF07
    STA $067E                   ; AF09
    JMP B018_AF1C               ; AF0C
B018_AF0F:
    LDA (EngineNearDistance),Y  ; AF0F
; data region $030F11-$030F11 (code): bank 018 $AF11-$AF11: AND #$0F (first byte) after LDA ($B2),Y at $AF0F (branch target B018_AF0F): straight-line code of the second path stepper
    .byte $29
; data region $030F12-$030F12 (code): bank 018 $AF12: the operand byte $0F of AND #$0F at $AF11, between the code regions at $030F11 (its opcode) and $030F13 (CLC / ADC $067E / ...) in the second path stepper; its CPU-read flag alone is the discarded read of the taken branch at $AFF3 (page crossing)
    .byte $0F
; data region $030F13-$030F1B (code): bank 018 $AF13-$AF1B: CLC / ADC $067E / BCS $AEB7 / STA $067E: straight-line code after AND #$0F at $AF11, falling into $AF1C
    .byte $18,$6D,$7E,$06,$B0,$9E,$8D,$7E,$06
B018_AF1C:
    DEC $0684                   ; AF1C
    LDA $0684                   ; AF1F
    BNE B018_AF2C               ; AF22
    INC $0683                   ; AF24
    LDA #$03                    ; AF27
    STA $0684                   ; AF29
B018_AF2C:
    RTS                         ; AF2C
ButterflyCatchSetFrame5:
; copy of ButterflyCatchSetFrame1 for butterfly 5
    LDA $0683                   ; AF2D
    CMP #$0F                    ; AF30
    BEQ B018_AF71               ; AF32
    LDY $0683                   ; AF34
    LDA (EngineNearDistance),Y  ; AF37
    AND #$0F                    ; AF39
    STA $0602                   ; AF3B
    LDA (EngineSpeedOld),Y      ; AF3E
    AND #$0F                    ; AF40
    SEC                         ; AF42
    SBC $0602                   ; AF43
    BCC B018_AF5E               ; AF46
    LDA (EngineSpeedOld),Y      ; AF48
    AND #$10                    ; AF4A
    BEQ B018_AF56               ; AF4C
    LDA #$26                    ; AF4E
    STA $067B                   ; AF50
    JMP B018_AF71               ; AF53
B018_AF56:
    LDA #$22                    ; AF56
    STA $067B                   ; AF58
    JMP B018_AF71               ; AF5B
B018_AF5E:
    LDA (EngineNearDistance),Y  ; AF5E
    AND #$10                    ; AF60
    BEQ B018_AF6C               ; AF62
    LDA #$20                    ; AF64
    STA $067B                   ; AF66
    JMP B018_AF71               ; AF69
B018_AF6C:
    LDA #$24                    ; AF6C
    STA $067B                   ; AF6E
B018_AF71:
    RTS                         ; AF71
ButterflyCatchAnimate5:
; copy of ButterflyCatchAnimate1 for butterfly 5
    LDA $067C                   ; AF72
    CMP $067B                   ; AF75
    BEQ B018_AF83               ; AF78
    LDA $067B                   ; AF7A
    STA $067C                   ; AF7D
    JMP B018_AF86               ; AF80
B018_AF83:
    INC $067C                   ; AF83
B018_AF86:
    RTS                         ; AF86
ButterflyCatchCheckPathEnd5:
; copy of ButterflyCatchCheckPathEnd1 for butterfly 5 (path step $0683)
    LDA $0683                   ; AF87
    CMP #$0F                    ; AF8A
    BNE B018_AFC3               ; AF8C
    LDA $067D                   ; AF8E
    SEC                         ; AF91
    SBC #$10                    ; AF92
    BCC B018_AFB1               ; AF94
    LDA #$F0                    ; AF96
    SEC                         ; AF98
    SBC $067D                   ; AF99
    BCC B018_AFB1               ; AF9C
    LDA $067E                   ; AF9E
    SEC                         ; AFA1
    SBC #$20                    ; AFA2
    BCC B018_AFB1               ; AFA4
    LDA #$E8                    ; AFA6
    SEC                         ; AFA8
    SBC $067E                   ; AFA9
    BCC B018_AFB1               ; AFAC
    JMP B018_AFC3               ; AFAE
B018_AFB1:
    LDA $0603                   ; AFB1
    ROR A                       ; AFB4
    ROR A                       ; AFB5
    ROR A                       ; AFB6
    ROR A                       ; AFB7
    ROR A                       ; AFB8
    STA SfxStreamPtr            ; AFB9
    JSR ButterflyCatchSelectPath; AFBB
    LDA #$00                    ; AFBE
    STA $0683                   ; AFC0
B018_AFC3:
    RTS                         ; AFC3
ButterflyCatchUpdateNet:
; net active ($06CA bit 0): frame by direction, animation, movement, DrawSpriteByIndex at $06CE/$06D0
    LDA $06CA                   ; AFC4
    AND #$01                    ; AFC7
    BEQ B018_AFEC               ; AFC9
    JSR ButterflyCatchSetNetFrame; AFCB
    JSR ButterflyCatchAnimateNet; AFCE
    JSR ButterflyCatchMoveNet   ; AFD1
    LDA $06D0                   ; AFD4
    STA ObjRecord+4             ; AFD7
    LDA $06CE                   ; AFD9
    STA ObjRecord+6             ; AFDC
    LDA #$00                    ; AFDE
    STA ObjRecord+9             ; AFE0
    LDA #$04                    ; AFE2
    STA ObjRecord+14            ; AFE4
    LDA $06CC                   ; AFE6
    JSR DrawSpriteByIndex       ; AFE9
B018_AFEC:
    RTS                         ; AFEC
ButterflyCatchAnimateNet:
; every 6 frames ($06CD) steps $06CC through 3 frames from $06CB
    DEC $06CD                   ; AFED
    LDA $06CD                   ; AFF0
    BNE B018_B012               ; AFF3
    LDA #$06                    ; AFF5
    STA $06CD                   ; AFF7
    INC $06CC                   ; AFFA
    LDA $06CC                   ; AFFD
    SEC                         ; B000
    SBC $06CB                   ; B001
    SEC                         ; B004
    SBC #$03                    ; B005
    BCS B018_B00C               ; B007
    JMP B018_B012               ; B009
B018_B00C:
    LDA $06CB                   ; B00C
    STA $06CC                   ; B00F
B018_B012:
    RTS                         ; B012
ButterflyCatchMoveNet:
; adds/subtracts speeds $06D2/$06D3 (X) and $06D4/$06D5 (Y) by direction bits of $06C9, with checks against the field edge (e.g. $20)
    LDA $06CF                   ; B013
    STA $0604                   ; B016
    LDA $06CE                   ; B019
    STA $0605                   ; B01C
    JSR ButterflyCatchAccelNetX ; B01F
    LDA $06C9                   ; B022
    AND #$04                    ; B025
    BNE B018_B044               ; B027
    LDA $06CF                   ; B029
    SEC                         ; B02C
    SBC $06D3                   ; B02D
    STA $06CF                   ; B030
    LDA $06CE                   ; B033
    SBC $06D2                   ; B036
    STA $06CE                   ; B039
    SEC                         ; B03C
    SBC #$20                    ; B03D
    BCC B018_B05F               ; B03F
    JMP B018_B070               ; B041
B018_B044:
    LDA $06CF                   ; B044
    CLC                         ; B047
    ADC $06D3                   ; B048
    STA $06CF                   ; B04B
    LDA $06CE                   ; B04E
    ADC $06D2                   ; B051
    STA $06CE                   ; B054
    SEC                         ; B057
    SBC #$E0                    ; B058
    BCS B018_B05F               ; B05A
    JMP B018_B070               ; B05C
B018_B05F:
    LDA $0604                   ; B05F
    STA $06CF                   ; B062
    LDA $0605                   ; B065
    STA $06CE                   ; B068
    LDA #$00                    ; B06B
    STA $06D2                   ; B06D
B018_B070:
    LDA $06D1                   ; B070
    STA $0604                   ; B073
    LDA $06D0                   ; B076
    STA $0605                   ; B079
    JSR ButterflyCatchAccelNetY ; B07C
    LDA $06C9                   ; B07F
    AND #$08                    ; B082
    BEQ B018_B0A1               ; B084
    LDA $06D1                   ; B086
    SEC                         ; B089
    SBC $06D5                   ; B08A
    STA $06D1                   ; B08D
    LDA $06D0                   ; B090
    SBC $06D4                   ; B093
    STA $06D0                   ; B096
    SEC                         ; B099
    SBC #$28                    ; B09A
    BCC B018_B0BC               ; B09C
    JMP B018_B0CD               ; B09E
B018_B0A1:
    LDA $06D1                   ; B0A1
    CLC                         ; B0A4
    ADC $06D5                   ; B0A5
    STA $06D1                   ; B0A8
    LDA $06D0                   ; B0AB
    ADC $06D4                   ; B0AE
    STA $06D0                   ; B0B1
    SEC                         ; B0B4
    SBC #$D8                    ; B0B5
    BCS B018_B0BC               ; B0B7
    JMP B018_B0CD               ; B0B9
B018_B0BC:
    LDA $0604                   ; B0BC
    STA $06D1                   ; B0BF
    LDA $0605                   ; B0C2
    STA $06D0                   ; B0C5
    LDA #$00                    ; B0C8
    STA $06D4                   ; B0CA
B018_B0CD:
    RTS                         ; B0CD
ButterflyCatchAccelNetX:
; on a horizontal press ($06DD): X speed += $06D6/$06D7 up to $06DA, reversed direction keeps the old speed in $06DB/$06DC
    LDA $06DD                   ; B0CE
    BEQ B018_B143               ; B0D1
    LDA #$00                    ; B0D3
    STA $06DD                   ; B0D5
    LDA $06C9                   ; B0D8
    LSR A                       ; B0DB
    LSR A                       ; B0DC
    EOR $06C9                   ; B0DD
    AND #$01                    ; B0E0
    BNE B018_B11B               ; B0E2
    LDA $06D3                   ; B0E4
    STA $06DB                   ; B0E7
    LDA $06D2                   ; B0EA
    STA $06DC                   ; B0ED
    LDA $06D3                   ; B0F0
    CLC                         ; B0F3
    ADC $06D7                   ; B0F4
    STA $06D3                   ; B0F7
    LDA $06D2                   ; B0FA
    ADC $06D6                   ; B0FD
    STA $06D2                   ; B100
    SEC                         ; B103
    SBC $06DA                   ; B104
    BCS B018_B10C               ; B107
    JMP B018_B143               ; B109
B018_B10C:
    LDA $06DB                   ; B10C
    STA $06D3                   ; B10F
    LDA $06DC                   ; B112
    STA $06D2                   ; B115
    JMP B018_B143               ; B118
B018_B11B:
    LDA $06D3                   ; B11B
    SEC                         ; B11E
    SBC $06D7                   ; B11F
    STA $06D3                   ; B122
    LDA $06D2                   ; B125
    SBC $06D6                   ; B128
    STA $06D2                   ; B12B
    BMI B018_B133               ; B12E
    JMP B018_B143               ; B130
B018_B133:
    LDA #$00                    ; B133
    STA $06D3                   ; B135
    STA $06D2                   ; B138
    LDA $06C9                   ; B13B
    EOR #$04                    ; B13E
    STA $06C9                   ; B140
B018_B143:
    RTS                         ; B143
ButterflyCatchAccelNetY:
; same for a vertical press ($06DE), speed $06D4/$06D5, accel $06D8/$06D9
    LDA $06DE                   ; B144
    BEQ B018_B1B9               ; B147
    LDA #$00                    ; B149
    STA $06DE                   ; B14B
    LDA $06C9                   ; B14E
    LSR A                       ; B151
    LSR A                       ; B152
    EOR $06C9                   ; B153
    AND #$02                    ; B156
    BNE B018_B191               ; B158
    LDA $06D5                   ; B15A
    STA $06DB                   ; B15D
    LDA $06D4                   ; B160
    STA $06DC                   ; B163
    LDA $06D5                   ; B166
    CLC                         ; B169
    ADC $06D9                   ; B16A
    STA $06D5                   ; B16D
    LDA $06D4                   ; B170
    ADC $06D8                   ; B173
    STA $06D4                   ; B176
    SEC                         ; B179
    SBC $06DA                   ; B17A
    BCS B018_B182               ; B17D
    JMP B018_B1B9               ; B17F
B018_B182:
    LDA $06DB                   ; B182
    STA $06D5                   ; B185
    LDA $06DC                   ; B188
    STA $06D4                   ; B18B
    JMP B018_B1B9               ; B18E
B018_B191:
    LDA $06D5                   ; B191
    SEC                         ; B194
    SBC $06D9                   ; B195
    STA $06D5                   ; B198
    LDA $06D4                   ; B19B
    SBC $06D8                   ; B19E
    STA $06D4                   ; B1A1
    BMI B018_B1A9               ; B1A4
    JMP B018_B1B9               ; B1A6
B018_B1A9:
    LDA #$00                    ; B1A9
    STA $06D5                   ; B1AB
    STA $06D4                   ; B1AE
    LDA $06C9                   ; B1B1
    EOR #$08                    ; B1B4
    STA $06C9                   ; B1B6
B018_B1B9:
    RTS                         ; B1B9
ButterflyCatchSetNetFrame:
; base frame $06CB $28/$2B/$2E/... by direction bits 7-4 of $06C9
    LDA $06C9                   ; B1BA
    AND #$80                    ; B1BD
    BEQ B018_B1C9               ; B1BF
    LDA #$28                    ; B1C1
    STA $06CB                   ; B1C3
    JMP B018_B1F3               ; B1C6
B018_B1C9:
    LDA $06C9                   ; B1C9
    AND #$40                    ; B1CC
    BEQ B018_B1D8               ; B1CE
    LDA #$2B                    ; B1D0
    STA $06CB                   ; B1D2
    JMP B018_B1F3               ; B1D5
B018_B1D8:
    LDA $06C9                   ; B1D8
    AND #$20                    ; B1DB
    BEQ B018_B1E7               ; B1DD
    LDA #$2E                    ; B1DF
    STA $06CB                   ; B1E1
    JMP B018_B1F3               ; B1E4
B018_B1E7:
    LDA $06C9                   ; B1E7
    AND #$10                    ; B1EA
    BEQ B018_B1F3               ; B1EC
    LDA #$31                    ; B1EE
    STA $06CB                   ; B1F0
B018_B1F3:
    RTS                         ; B1F3
ButterflyCatchCheckCatch1:
; butterfly 1 within 13 px of the net in X and Y: sound $14, SetStateMajor $47
    LDA $062D                   ; B1F4
    SEC                         ; B1F7
    SBC $06CE                   ; B1F8
    BCC B018_B218               ; B1FB
    LDA $062D                   ; B1FD
    SEC                         ; B200
    SBC $06CE                   ; B201
    SEC                         ; B204
    SBC #$0D                    ; B205
    BCC B018_B233               ; B207
    LDA $062D                   ; B209
    SEC                         ; B20C
    SBC $06CE                   ; B20D
    SEC                         ; B210
    SBC #$28                    ; B211
    BCC B018_B257               ; B213
    JMP B018_B29F               ; B215
B018_B218:
    LDA $06CE                   ; B218
    SEC                         ; B21B
    SBC $062D                   ; B21C
    SEC                         ; B21F
    SBC #$0D                    ; B220
    BCC B018_B233               ; B222
    LDA $06CE                   ; B224
    SEC                         ; B227
    SBC $062D                   ; B228
    SEC                         ; B22B
    SBC #$28                    ; B22C
    BCC B018_B257               ; B22E
    JMP B018_B29F               ; B230
B018_B233:
    LDA $062E                   ; B233
    SEC                         ; B236
    SBC $06D0                   ; B237
    BCC B018_B24B               ; B23A
    LDA $062E                   ; B23C
    SEC                         ; B23F
    SBC $06D0                   ; B240
    SEC                         ; B243
    SBC #$0D                    ; B244
    BCC B018_B27E               ; B246
    JMP B018_B257               ; B248
B018_B24B:
    LDA $06D0                   ; B24B
    SEC                         ; B24E
    SBC $062E                   ; B24F
    SEC                         ; B252
    SBC #$0D                    ; B253
    BCC B018_B27E               ; B255
B018_B257:
    LDA $062E                   ; B257
    SEC                         ; B25A
    SBC $06D0                   ; B25B
    BCC B018_B26F               ; B25E
    LDA $062E                   ; B260
    SEC                         ; B263
    SBC $06D0                   ; B264
    SEC                         ; B267
    SBC #$28                    ; B268
    BCC B018_B28B               ; B26A
    JMP B018_B29F               ; B26C
B018_B26F:
    LDA $06D0                   ; B26F
    SEC                         ; B272
    SBC $062E                   ; B273
    SEC                         ; B276
    SBC #$28                    ; B277
    BCC B018_B28B               ; B279
    JMP B018_B29F               ; B27B
B018_B27E:
    LDA #$14                    ; B27E
    STA SndRequest              ; B280
    LDA #$47                    ; B283
    JSR SetStateMajor           ; B285
    JMP B018_B29F               ; B288
B018_B28B:
    LDA $0633                   ; B28B
    CMP #$0F                    ; B28E
    BNE B018_B29F               ; B290
    LDA $0603                   ; B292
    STA SfxStreamPtr            ; B295
    LDA #$00                    ; B297
    STA $0633                   ; B299
    JSR ButterflyCatchSelectPath; B29C
B018_B29F:
    RTS                         ; B29F
ButterflyCatchCheckLifeLost2:
; butterfly 2 ($063E enabled) within 13 px of the net: sound $14, it stops on the net, lives $0610 minus 1, SetStateMajor $46 (not a catch)
    LDA $063E                   ; B2A0
    BNE B018_B2A8               ; B2A3
    JMP B018_B36B               ; B2A5
B018_B2A8:
    LDA $0641                   ; B2A8
    SEC                         ; B2AB
    SBC $06CE                   ; B2AC
    BCC B018_B2CC               ; B2AF
    LDA $0641                   ; B2B1
    SEC                         ; B2B4
    SBC $06CE                   ; B2B5
    SEC                         ; B2B8
    SBC #$0D                    ; B2B9
    BCC B018_B2E7               ; B2BB
    LDA $0641                   ; B2BD
    SEC                         ; B2C0
    SBC $06CE                   ; B2C1
    SEC                         ; B2C4
    SBC #$28                    ; B2C5
    BCC B018_B30B               ; B2C7
    JMP B018_B36B               ; B2C9
B018_B2CC:
    LDA $06CE                   ; B2CC
    SEC                         ; B2CF
    SBC $0641                   ; B2D0
    SEC                         ; B2D3
    SBC #$0D                    ; B2D4
    BCC B018_B2E7               ; B2D6
    LDA $06CE                   ; B2D8
    SEC                         ; B2DB
    SBC $0641                   ; B2DC
    SEC                         ; B2DF
    SBC #$28                    ; B2E0
    BCC B018_B30B               ; B2E2
    JMP B018_B36B               ; B2E4
B018_B2E7:
    LDA $0642                   ; B2E7
    SEC                         ; B2EA
    SBC $06D0                   ; B2EB
    BCC B018_B2FF               ; B2EE
    LDA $0642                   ; B2F0
    SEC                         ; B2F3
    SBC $06D0                   ; B2F4
    SEC                         ; B2F7
    SBC #$0D                    ; B2F8
    BCC B018_B332               ; B2FA
    JMP B018_B30B               ; B2FC
B018_B2FF:
    LDA $06D0                   ; B2FF
    SEC                         ; B302
    SBC $0642                   ; B303
    SEC                         ; B306
    SBC #$0D                    ; B307
    BCC B018_B332               ; B309
B018_B30B:
    LDA $0642                   ; B30B
    SEC                         ; B30E
    SBC $06D0                   ; B30F
    BCC B018_B323               ; B312
    LDA $0642                   ; B314
    SEC                         ; B317
    SBC $06D0                   ; B318
    SEC                         ; B31B
    SBC #$28                    ; B31C
    BCC B018_B356               ; B31E
    JMP B018_B36B               ; B320
B018_B323:
    LDA $06D0                   ; B323
    SEC                         ; B326
    SBC $0642                   ; B327
    SEC                         ; B32A
    SBC #$28                    ; B32B
    BCC B018_B356               ; B32D
    JMP B018_B36B               ; B32F
B018_B332:
    LDA #$14                    ; B332
    STA SndRequest              ; B334
    LDA $063D                   ; B337
    AND #$FE                    ; B33A
    STA $063D                   ; B33C
    LDA $06CE                   ; B33F
    STA $0641                   ; B342
    LDA $06D0                   ; B345
    STA $0642                   ; B348
    DEC $0610                   ; B34B
    LDA #$46                    ; B34E
    JSR SetStateMajor           ; B350
    JMP B018_B36B               ; B353
B018_B356:
    LDA $0647                   ; B356
    CMP #$0F                    ; B359
    BNE B018_B36B               ; B35B
    LDA $0603                   ; B35D
    ROR A                       ; B360
    STA SfxStreamPtr            ; B361
    LDA #$00                    ; B363
    STA $0647                   ; B365
    JSR ButterflyCatchSelectPath; B368
B018_B36B:
    RTS                         ; B36B
ButterflyCatchCheckLifeLost3:
; same for butterfly 3 ($0652 enabled): lives $0610 minus 1, SetStateMajor $46
    LDA $0652                   ; B36C
    BNE B018_B374               ; B36F
    JMP B018_B438               ; B371
B018_B374:
    LDA $0655                   ; B374
    SEC                         ; B377
    SBC $06CE                   ; B378
    BCC B018_B398               ; B37B
    LDA $0655                   ; B37D
    SEC                         ; B380
    SBC $06CE                   ; B381
    SEC                         ; B384
    SBC #$0D                    ; B385
    BCC B018_B3B3               ; B387
    LDA $0655                   ; B389
    SEC                         ; B38C
    SBC $06CE                   ; B38D
    SEC                         ; B390
    SBC #$28                    ; B391
    BCC B018_B3D7               ; B393
    JMP B018_B438               ; B395
B018_B398:
    LDA $06CE                   ; B398
    SEC                         ; B39B
    SBC $0655                   ; B39C
    SEC                         ; B39F
    SBC #$0D                    ; B3A0
    BCC B018_B3B3               ; B3A2
    LDA $06CE                   ; B3A4
    SEC                         ; B3A7
    SBC $0655                   ; B3A8
    SEC                         ; B3AB
    SBC #$28                    ; B3AC
    BCC B018_B3D7               ; B3AE
    JMP B018_B438               ; B3B0
B018_B3B3:
    LDA $0656                   ; B3B3
    SEC                         ; B3B6
    SBC $06D0                   ; B3B7
    BCC B018_B3CB               ; B3BA
    LDA $0656                   ; B3BC
    SEC                         ; B3BF
    SBC $06D0                   ; B3C0
    SEC                         ; B3C3
    SBC #$0D                    ; B3C4
    BCC B018_B3FE               ; B3C6
    JMP B018_B3D7               ; B3C8
B018_B3CB:
    LDA $06D0                   ; B3CB
    SEC                         ; B3CE
    SBC $0656                   ; B3CF
    SEC                         ; B3D2
    SBC #$0D                    ; B3D3
    BCC B018_B3FE               ; B3D5
B018_B3D7:
    LDA $0656                   ; B3D7
    SEC                         ; B3DA
    SBC $06D0                   ; B3DB
    BCC B018_B3EF               ; B3DE
    LDA $0656                   ; B3E0
    SEC                         ; B3E3
    SBC $06D0                   ; B3E4
    SEC                         ; B3E7
    SBC #$28                    ; B3E8
    BCC B018_B422               ; B3EA
    JMP B018_B438               ; B3EC
B018_B3EF:
    LDA $06D0                   ; B3EF
    SEC                         ; B3F2
    SBC $0656                   ; B3F3
    SEC                         ; B3F6
    SBC #$28                    ; B3F7
    BCC B018_B422               ; B3F9
    JMP B018_B438               ; B3FB
B018_B3FE:
    LDA #$14                    ; B3FE
    STA SndRequest              ; B400
    LDA $0651                   ; B403
    AND #$FE                    ; B406
    STA $0651                   ; B408
    LDA $06CE                   ; B40B
    STA $0655                   ; B40E
    LDA $06D0                   ; B411
    STA $0656                   ; B414
    DEC $0610                   ; B417
    LDA #$46                    ; B41A
    JSR SetStateMajor           ; B41C
    JMP B018_B438               ; B41F
B018_B422:
    LDA $065B                   ; B422
    CMP #$0F                    ; B425
    BNE B018_B438               ; B427
    LDA $0603                   ; B429
    ROR A                       ; B42C
    ROR A                       ; B42D
    STA SfxStreamPtr            ; B42E
    LDA #$00                    ; B430
    STA $065B                   ; B432
    JSR ButterflyCatchSelectPath; B435
B018_B438:
    RTS                         ; B438
ButterflyCatchCheckLifeLost4:
; same for butterfly 4 ($0666 enabled): lives $0610 minus 1, SetStateMajor $46
    LDA $0666                   ; B439
    BNE B018_B441               ; B43C
    JMP B018_B506               ; B43E
B018_B441:
    LDA $0669                   ; B441
    SEC                         ; B444
    SBC $06CE                   ; B445
    BCC B018_B465               ; B448
    LDA $0669                   ; B44A
    SEC                         ; B44D
    SBC $06CE                   ; B44E
    SEC                         ; B451
    SBC #$0D                    ; B452
    BCC B018_B480               ; B454
    LDA $0669                   ; B456
    SEC                         ; B459
    SBC $06CE                   ; B45A
    SEC                         ; B45D
    SBC #$28                    ; B45E
    BCC B018_B4A4               ; B460
    JMP B018_B506               ; B462
B018_B465:
    LDA $06CE                   ; B465
    SEC                         ; B468
    SBC $0669                   ; B469
    SEC                         ; B46C
    SBC #$0D                    ; B46D
    BCC B018_B480               ; B46F
    LDA $06CE                   ; B471
    SEC                         ; B474
    SBC $0669                   ; B475
    SEC                         ; B478
    SBC #$28                    ; B479
    BCC B018_B4A4               ; B47B
    JMP B018_B506               ; B47D
B018_B480:
    LDA $066A                   ; B480
    SEC                         ; B483
    SBC $06D0                   ; B484
    BCC B018_B498               ; B487
    LDA $066A                   ; B489
    SEC                         ; B48C
    SBC $06D0                   ; B48D
    SEC                         ; B490
    SBC #$0D                    ; B491
    BCC B018_B4CB               ; B493
    JMP B018_B4A4               ; B495
B018_B498:
    LDA $06D0                   ; B498
    SEC                         ; B49B
    SBC $066A                   ; B49C
    SEC                         ; B49F
    SBC #$0D                    ; B4A0
    BCC B018_B4CB               ; B4A2
B018_B4A4:
    LDA $066A                   ; B4A4
    SEC                         ; B4A7
    SBC $06D0                   ; B4A8
    BCC B018_B4BC               ; B4AB
    LDA $066A                   ; B4AD
    SEC                         ; B4B0
    SBC $06D0                   ; B4B1
    SEC                         ; B4B4
    SBC #$28                    ; B4B5
    BCC B018_B4EF               ; B4B7
    JMP B018_B506               ; B4B9
B018_B4BC:
    LDA $06D0                   ; B4BC
    SEC                         ; B4BF
    SBC $066A                   ; B4C0
    SEC                         ; B4C3
    SBC #$28                    ; B4C4
    BCC B018_B4EF               ; B4C6
    JMP B018_B506               ; B4C8
B018_B4CB:
    LDA #$14                    ; B4CB
    STA SndRequest              ; B4CD
    LDA $0665                   ; B4D0
    AND #$FE                    ; B4D3
    STA $0665                   ; B4D5
    LDA $06CE                   ; B4D8
    STA $0669                   ; B4DB
    LDA $06D0                   ; B4DE
    STA $066A                   ; B4E1
    DEC $0610                   ; B4E4
    LDA #$46                    ; B4E7
    JSR SetStateMajor           ; B4E9
    JMP B018_B506               ; B4EC
B018_B4EF:
    LDA $066F                   ; B4EF
    CMP #$0F                    ; B4F2
    BNE B018_B506               ; B4F4
    LDA $0603                   ; B4F6
    ROR A                       ; B4F9
    ROR A                       ; B4FA
    ROR A                       ; B4FB
    STA SfxStreamPtr            ; B4FC
    LDA #$00                    ; B4FE
    STA $066F                   ; B500
    JSR ButterflyCatchSelectPath; B503
B018_B506:
    RTS                         ; B506
ButterflyCatchCheckLifeLost5:
; same for butterfly 5 ($067A enabled): lives $0610 minus 1, SetStateMajor $46
    LDA $067A                   ; B507
    BNE B018_B50F               ; B50A
    JMP B018_B5D5               ; B50C
B018_B50F:
    LDA $067D                   ; B50F
    SEC                         ; B512
    SBC $06CE                   ; B513
    BCC B018_B533               ; B516
    LDA $067D                   ; B518
    SEC                         ; B51B
    SBC $06CE                   ; B51C
    SEC                         ; B51F
    SBC #$0D                    ; B520
    BCC B018_B54E               ; B522
    LDA $067D                   ; B524
    SEC                         ; B527
    SBC $06CE                   ; B528
    SEC                         ; B52B
    SBC #$28                    ; B52C
    BCC B018_B572               ; B52E
    JMP B018_B5D5               ; B530
B018_B533:
    LDA $06CE                   ; B533
    SEC                         ; B536
    SBC $067D                   ; B537
    SEC                         ; B53A
    SBC #$0D                    ; B53B
    BCC B018_B54E               ; B53D
    LDA $06CE                   ; B53F
    SEC                         ; B542
    SBC $067D                   ; B543
    SEC                         ; B546
    SBC #$28                    ; B547
    BCC B018_B572               ; B549
    JMP B018_B5D5               ; B54B
B018_B54E:
    LDA $067E                   ; B54E
    SEC                         ; B551
    SBC $06D0                   ; B552
    BCC B018_B566               ; B555
    LDA $067E                   ; B557
    SEC                         ; B55A
    SBC $06D0                   ; B55B
    SEC                         ; B55E
    SBC #$0D                    ; B55F
    BCC B018_B599               ; B561
    JMP B018_B572               ; B563
B018_B566:
    LDA $06D0                   ; B566
    SEC                         ; B569
    SBC $067E                   ; B56A
    SEC                         ; B56D
    SBC #$0D                    ; B56E
    BCC B018_B599               ; B570
B018_B572:
    LDA $067E                   ; B572
    SEC                         ; B575
    SBC $06D0                   ; B576
    BCC B018_B58A               ; B579
    LDA $067E                   ; B57B
    SEC                         ; B57E
    SBC $06D0                   ; B57F
    SEC                         ; B582
    SBC #$28                    ; B583
    BCC B018_B5BD               ; B585
    JMP B018_B5D5               ; B587
B018_B58A:
    LDA $06D0                   ; B58A
    SEC                         ; B58D
    SBC $067E                   ; B58E
    SEC                         ; B591
    SBC #$28                    ; B592
    BCC B018_B5BD               ; B594
    JMP B018_B5D5               ; B596
B018_B599:
    LDA #$14                    ; B599
    STA SndRequest              ; B59B
    LDA $0679                   ; B59E
    AND #$FE                    ; B5A1
    STA $0679                   ; B5A3
    LDA $06CE                   ; B5A6
    STA $067D                   ; B5A9
    LDA $06D0                   ; B5AC
    STA $067E                   ; B5AF
    DEC $0610                   ; B5B2
    LDA #$46                    ; B5B5
    JSR SetStateMajor           ; B5B7
    JMP B018_B5D5               ; B5BA
B018_B5BD:
    LDA $0683                   ; B5BD
    CMP #$0F                    ; B5C0
    BNE B018_B5D5               ; B5C2
    LDA $0603                   ; B5C4
    ROR A                       ; B5C7
    ROR A                       ; B5C8
    ROR A                       ; B5C9
    ROR A                       ; B5CA
    STA SfxStreamPtr            ; B5CB
    LDA #$00                    ; B5CD
    STA $0683                   ; B5CF
    JSR ButterflyCatchSelectPath; B5D2
B018_B5D5:
    RTS                         ; B5D5
ButterflyCatchSetNetLeft:
; $06C9: direction bit 7, bit 0 clear; $06DD = 1
    LDA $06C9                   ; B5D6
    ORA #$80                    ; B5D9
    AND #$8F                    ; B5DB
    STA $06C9                   ; B5DD
    LDA $06C9                   ; B5E0
    AND #$FE                    ; B5E3
    STA $06C9                   ; B5E5
    LDA #$01                    ; B5E8
    STA $06DD                   ; B5EA
    RTS                         ; B5ED
ButterflyCatchSetNetRight:
; $06C9: direction bit 6, bit 0 set; $06DD = 1
    LDA $06C9                   ; B5EE
    ORA #$40                    ; B5F1
    AND #$4F                    ; B5F3
    STA $06C9                   ; B5F5
    LDA $06C9                   ; B5F8
    ORA #$01                    ; B5FB
    STA $06C9                   ; B5FD
    LDA #$01                    ; B600
    STA $06DD                   ; B602
    RTS                         ; B605
ButterflyCatchSetNetUp:
; $06C9: direction bit 5, bit 1 set; $06DE = 1
    LDA $06C9                   ; B606
    ORA #$20                    ; B609
    AND #$2F                    ; B60B
    STA $06C9                   ; B60D
    LDA $06C9                   ; B610
    ORA #$02                    ; B613
    STA $06C9                   ; B615
    LDA #$01                    ; B618
    STA $06DE                   ; B61A
    RTS                         ; B61D
ButterflyCatchSetNetDown:
; $06C9: direction bit 4, bit 1 clear; $06DE = 1
    LDA $06C9                   ; B61E
    ORA #$10                    ; B621
    AND #$1F                    ; B623
    STA $06C9                   ; B625
    LDA $06C9                   ; B628
    AND #$FD                    ; B62B
    STA $06C9                   ; B62D
    LDA #$01                    ; B630
    STA $06DE                   ; B632
    RTS                         ; B635
ButterflyCatchDrawButterfly1:
; if flying ($0629 bit 0) falls into $B63D
    LDA $0629                   ; B636
    AND #$01                    ; B639
    BEQ B018_B678               ; B63B
ButterflyCatchDrawButterfly1Now:
; ButterflyCatchAnimate1 and DrawSpriteByIndex inside $18-$E8
    JSR ButterflyCatchAnimate1  ; B63D
    LDA $062D                   ; B640
    SEC                         ; B643
    SBC #$18                    ; B644
    BCC B018_B678               ; B646
    LDA $062D                   ; B648
    SEC                         ; B64B
    SBC #$E8                    ; B64C
    BCS B018_B678               ; B64E
    LDA $062E                   ; B650
    SEC                         ; B653
    SBC #$18                    ; B654
    BCC B018_B678               ; B656
    LDA $062E                   ; B658
    SEC                         ; B65B
    SBC #$E8                    ; B65C
    BCS B018_B678               ; B65E
    LDA $062D                   ; B660
    STA ObjRecord+6             ; B663
    LDA $062E                   ; B665
    STA ObjRecord+4             ; B668
    LDA #$00                    ; B66A
    STA ObjRecord+9             ; B66C
    LDA #$04                    ; B66E
    STA ObjRecord+14            ; B670
    LDA $062C                   ; B672
    JSR DrawSpriteByIndex       ; B675
B018_B678:
    RTS                         ; B678
ButterflyCatchDrawButterfly2:
; same for butterfly 2
    LDA $063D                   ; B679
    AND #$01                    ; B67C
    BEQ B018_B6C0               ; B67E
ButterflyCatchDrawButterfly2Now:
; same for butterfly 2
    LDA $063E                   ; B680
    BEQ B018_B6C0               ; B683
    JSR ButterflyCatchAnimate2  ; B685
    LDA $0641                   ; B688
    SEC                         ; B68B
    SBC #$10                    ; B68C
    BCC B018_B6C0               ; B68E
    LDA $0641                   ; B690
    SEC                         ; B693
    SBC #$F0                    ; B694
    BCS B018_B6C0               ; B696
    LDA $0642                   ; B698
    SEC                         ; B69B
    SBC #$20                    ; B69C
    BCC B018_B6C0               ; B69E
    LDA $0642                   ; B6A0
    SEC                         ; B6A3
    SBC #$E8                    ; B6A4
    BCS B018_B6C0               ; B6A6
    LDA $0641                   ; B6A8
    STA ObjRecord+6             ; B6AB
    LDA $0642                   ; B6AD
    STA ObjRecord+4             ; B6B0
    LDA #$00                    ; B6B2
    STA ObjRecord+9             ; B6B4
    LDA #$04                    ; B6B6
    STA ObjRecord+14            ; B6B8
    LDA $0640                   ; B6BA
    JSR DrawSpriteByIndex       ; B6BD
B018_B6C0:
    RTS                         ; B6C0
ButterflyCatchDrawButterfly3:
; same for butterfly 3
    LDA $0651                   ; B6C1
    AND #$01                    ; B6C4
    BEQ B018_B708               ; B6C6
ButterflyCatchDrawButterfly3Now:
; same for butterfly 3
    LDA $0652                   ; B6C8
    BEQ B018_B708               ; B6CB
    JSR ButterflyCatchAnimate3  ; B6CD
    LDA $0655                   ; B6D0
    SEC                         ; B6D3
    SBC #$10                    ; B6D4
    BCC B018_B708               ; B6D6
    LDA $0655                   ; B6D8
    SEC                         ; B6DB
    SBC #$F0                    ; B6DC
    BCS B018_B708               ; B6DE
    LDA $0656                   ; B6E0
    SEC                         ; B6E3
    SBC #$20                    ; B6E4
    BCC B018_B708               ; B6E6
    LDA $0656                   ; B6E8
    SEC                         ; B6EB
    SBC #$E8                    ; B6EC
    BCS B018_B708               ; B6EE
    LDA $0655                   ; B6F0
    STA ObjRecord+6             ; B6F3
    LDA $0656                   ; B6F5
    STA ObjRecord+4             ; B6F8
    LDA #$00                    ; B6FA
    STA ObjRecord+9             ; B6FC
    LDA #$04                    ; B6FE
    STA ObjRecord+14            ; B700
    LDA $0654                   ; B702
    JSR DrawSpriteByIndex       ; B705
B018_B708:
    RTS                         ; B708
ButterflyCatchDrawButterfly4:
; same for butterfly 4
    LDA $0665                   ; B709
    AND #$01                    ; B70C
    BEQ B018_B750               ; B70E
ButterflyCatchDrawButterfly4Now:
; same for butterfly 4
    LDA $0666                   ; B710
    BEQ B018_B750               ; B713
    JSR ButterflyCatchAnimate4  ; B715
    LDA $0669                   ; B718
    SEC                         ; B71B
    SBC #$10                    ; B71C
    BCC B018_B750               ; B71E
    LDA $0669                   ; B720
    SEC                         ; B723
    SBC #$F0                    ; B724
    BCS B018_B750               ; B726
    LDA $066A                   ; B728
    SEC                         ; B72B
    SBC #$20                    ; B72C
    BCC B018_B750               ; B72E
    LDA $066A                   ; B730
    SEC                         ; B733
    SBC #$E8                    ; B734
    BCS B018_B750               ; B736
    LDA $0669                   ; B738
    STA ObjRecord+6             ; B73B
    LDA $066A                   ; B73D
    STA ObjRecord+4             ; B740
    LDA #$00                    ; B742
    STA ObjRecord+9             ; B744
    LDA #$04                    ; B746
    STA ObjRecord+14            ; B748
    LDA $0668                   ; B74A
    JSR DrawSpriteByIndex       ; B74D
B018_B750:
    RTS                         ; B750
ButterflyCatchDrawButterfly5:
; same for butterfly 5
    LDA $0679                   ; B751
    AND #$01                    ; B754
    BEQ B018_B798               ; B756
ButterflyCatchDrawButterfly5Now:
; same for butterfly 5
    LDA $067A                   ; B758
    BEQ B018_B798               ; B75B
    JSR ButterflyCatchAnimate5  ; B75D
    LDA $067D                   ; B760
    SEC                         ; B763
    SBC #$10                    ; B764
    BCC B018_B798               ; B766
    LDA $067D                   ; B768
    SEC                         ; B76B
    SBC #$F0                    ; B76C
    BCS B018_B798               ; B76E
    LDA $067E                   ; B770
    SEC                         ; B773
    SBC #$20                    ; B774
    BCC B018_B798               ; B776
    LDA $067E                   ; B778
    SEC                         ; B77B
    SBC #$E8                    ; B77C
    BCS B018_B798               ; B77E
    LDA $067D                   ; B780
    STA ObjRecord+6             ; B783
    LDA $067E                   ; B785
    STA ObjRecord+4             ; B788
    LDA #$00                    ; B78A
    STA ObjRecord+9             ; B78C
    LDA #$04                    ; B78E
    STA ObjRecord+14            ; B790
    LDA $067C                   ; B792
    JSR DrawSpriteByIndex       ; B795
B018_B798:
    RTS                         ; B798
ButterflyCatchDrawNet:
; ButterflyCatchAnimateNet, DrawSpriteByIndex frame $06CC at $06CE/$06D0
    JSR ButterflyCatchAnimateNet; B799
    LDA $06CE                   ; B79C
    STA ObjRecord+6             ; B79F
    LDA $06D0                   ; B7A1
    STA ObjRecord+4             ; B7A4
    LDA #$00                    ; B7A6
    STA ObjRecord+9             ; B7A8
    LDA #$04                    ; B7AA
    STA ObjRecord+14            ; B7AC
    LDA $06CC                   ; B7AE
    JSR DrawSpriteByIndex       ; B7B1
    RTS                         ; B7B4
ButterflyCatchShowCatch:
; state 7 (after a catch): butterfly 1 placed on the net, all drawn, paths reset, caught count $060B + 1
    LDA #$20                    ; B7B5
    STA $0601                   ; B7B7
    JSR ButterflyCatchDelay     ; B7BA
    JSR ButterflyCatchDrawNet   ; B7BD
    LDA $06CE                   ; B7C0
    STA $062D                   ; B7C3
    LDA $06D0                   ; B7C6
    STA $062E                   ; B7C9
    JSR ButterflyCatchDrawButterfly1; B7CC
    JSR ButterflyCatchDrawButterfly2; B7CF
    JSR ButterflyCatchDrawButterfly3; B7D2
    JSR ButterflyCatchDrawButterfly4; B7D5
    JSR ButterflyCatchDrawButterfly5; B7D8
    LDA #$0F                    ; B7DB
    STA $0633                   ; B7DD
    STA $0647                   ; B7E0
    STA $065B                   ; B7E3
    STA $066F                   ; B7E6
    STA $0683                   ; B7E9
    INC $060B                   ; B7EC
    LDA $060B                   ; B7EF
    SEC                         ; B7F2
    SBC #$10                    ; B7F3
    BCC B018_B821               ; B7F5
    LDA $0629                   ; B7F7
    AND #$FE                    ; B7FA
    STA $0629                   ; B7FC
    LDA $060B                   ; B7FF
    SEC                         ; B802
    SBC #$30                    ; B803
    BCC B018_B821               ; B805
    LDA #$00                    ; B807
    STA $060B                   ; B809
    LDA #$48                    ; B80C
    JSR SetStateMajor           ; B80E
    DEC $060F                   ; B811
    LDA $060F                   ; B814
    BNE B018_B821               ; B817
    INC $060E                   ; B819
    LDA #$05                    ; B81C
    STA $060F                   ; B81E
B018_B821:
    RTS                         ; B821
ButterflyCatchShowLifeLost:
; state 6 (entered when butterflies 2-5 touch the net): draws net and butterflies with ButterflyCatchDelay $20, all five shown for the first 16 frames ($060D); after 48 frames SetStateMajor $45
    LDA #$20                    ; B822
    STA $0601                   ; B824
    JSR ButterflyCatchDelay     ; B827
    JSR ButterflyCatchDrawNet   ; B82A
    JSR ButterflyCatchDrawButterfly1; B82D
    JSR ButterflyCatchDrawButterfly2; B830
    JSR ButterflyCatchDrawButterfly3; B833
    JSR ButterflyCatchDrawButterfly4; B836
    JSR ButterflyCatchDrawButterfly5; B839
    INC $060D                   ; B83C
    LDA $060D                   ; B83F
    SEC                         ; B842
    SBC #$10                    ; B843
    BCS B018_B856               ; B845
    JSR ButterflyCatchDrawButterfly1Now; B847
    JSR ButterflyCatchDrawButterfly2Now; B84A
    JSR ButterflyCatchDrawButterfly3Now; B84D
    JSR ButterflyCatchDrawButterfly4Now; B850
    JSR ButterflyCatchDrawButterfly5Now; B853
B018_B856:
    LDA $060D                   ; B856
    SEC                         ; B859
    SBC #$30                    ; B85A
    BCC B018_B868               ; B85C
    LDA #$00                    ; B85E
    STA $060D                   ; B860
    LDA #$45                    ; B863
    JSR SetStateMajor           ; B865
B018_B868:
    RTS                         ; B868
ButterflyCatchSetupStage:
; state 8: stage $060E 1-5 enables 0-4 of butterflies 2-5 ($067A first, then $0666, $0652, $063E) and SetStateMajor $42; any other stage: $060E = 1, SetStateMajor $43
    LDA $060E                   ; B869
    CMP #$01                    ; B86C
    BEQ B018_B89C               ; B86E
    LDA $060E                   ; B870
    CMP #$02                    ; B873
    BEQ B018_B8AD               ; B875
    LDA $060E                   ; B877
    CMP #$03                    ; B87A
    BEQ B018_B8C0               ; B87C
    LDA $060E                   ; B87E
    CMP #$04                    ; B881
    BEQ B018_B8D3               ; B883
    LDA $060E                   ; B885
    CMP #$05                    ; B888
    BNE B018_B88F               ; B88A
    JMP B018_B8E6               ; B88C
B018_B88F:
    LDA #$01                    ; B88F
    STA $060E                   ; B891
    LDA #$43                    ; B894
    JSR SetStateMajor           ; B896
    JMP B018_B8F9               ; B899
B018_B89C:
    LDA #$00                    ; B89C
    STA $063E                   ; B89E
    STA $0652                   ; B8A1
    STA $0666                   ; B8A4
    STA $067A                   ; B8A7
    JMP B018_B8F4               ; B8AA
B018_B8AD:
    LDA #$00                    ; B8AD
    STA $063E                   ; B8AF
    STA $0652                   ; B8B2
    STA $0666                   ; B8B5
    LDA #$01                    ; B8B8
    STA $067A                   ; B8BA
    JMP B018_B8F4               ; B8BD
B018_B8C0:
    LDA #$00                    ; B8C0
    STA $063E                   ; B8C2
    STA $0652                   ; B8C5
    LDA #$01                    ; B8C8
    STA $0666                   ; B8CA
    STA $067A                   ; B8CD
    JMP B018_B8F4               ; B8D0
B018_B8D3:
    LDA #$00                    ; B8D3
    STA $063E                   ; B8D5
    LDA #$01                    ; B8D8
    STA $0652                   ; B8DA
    STA $0666                   ; B8DD
    STA $067A                   ; B8E0
    JMP B018_B8F4               ; B8E3
B018_B8E6:
    LDA #$01                    ; B8E6
    STA $063E                   ; B8E8
    STA $0652                   ; B8EB
    STA $0666                   ; B8EE
    STA $067A                   ; B8F1
B018_B8F4:
    LDA #$42                    ; B8F4
    JSR SetStateMajor           ; B8F6
B018_B8F9:
    RTS                         ; B8F9
ButterflyCatchDrawStatusBar:
; sprites $3D and $3E, digits $060F, $060E and $0610 with DrawSpriteByIndex
    LDA #$45                    ; B8FA
    STA ObjRecord+6             ; B8FC
    LDA #$17                    ; B8FE
    STA ObjRecord+4             ; B900
    LDA #$00                    ; B902
    STA ObjRecord+9             ; B904
    LDA #$04                    ; B906
    STA ObjRecord+14            ; B908
    LDA #$3D                    ; B90A
    JSR DrawSpriteByIndex       ; B90C
    LDA #$4D                    ; B90F
    STA ObjRecord+6             ; B911
    LDA #$18                    ; B913
    STA ObjRecord+4             ; B915
    LDA #$00                    ; B917
    STA ObjRecord+9             ; B919
    LDA #$04                    ; B91B
    STA ObjRecord+14            ; B91D
    LDA #$3E                    ; B91F
    JSR DrawSpriteByIndex       ; B921
    LDA #$70                    ; B924
    STA ObjRecord+6             ; B926
    LDA #$18                    ; B928
    STA ObjRecord+4             ; B92A
    LDA #$00                    ; B92C
    STA ObjRecord+9             ; B92E
    LDA #$04                    ; B930
    STA ObjRecord+14            ; B932
    LDA #$35                    ; B934
    CLC                         ; B936
    ADC $060F                   ; B937
    JSR DrawSpriteByIndex       ; B93A
    LDA #$A8                    ; B93D
    STA ObjRecord+6             ; B93F
    LDA #$18                    ; B941
    STA ObjRecord+4             ; B943
    LDA #$00                    ; B945
    STA ObjRecord+9             ; B947
    LDA #$04                    ; B949
    STA ObjRecord+14            ; B94B
    LDA #$35                    ; B94D
    CLC                         ; B94F
    ADC $060E                   ; B950
    JSR DrawSpriteByIndex       ; B953
    LDA #$E8                    ; B956
    STA ObjRecord+6             ; B958
    LDA #$18                    ; B95A
    STA ObjRecord+4             ; B95C
    LDA #$00                    ; B95E
    STA ObjRecord+9             ; B960
    LDA #$04                    ; B962
    STA ObjRecord+14            ; B964
    LDA #$35                    ; B966
    CLC                         ; B968
    ADC $0610                   ; B969
    JSR DrawSpriteByIndex       ; B96C
    RTS                         ; B96F
ButterflyCatchDelay:
; busy loop of $0601 * 255 iterations; saves A, P, X, Y but restores them in the wrong order
    PHA                         ; B970
    PHP                         ; B971
    TXA                         ; B972
    PHA                         ; B973
    TYA                         ; B974
    PHA                         ; B975
    LDX $0601                   ; B976
B018_B979:
    LDY #$FF                    ; B979
B018_B97B:
    DEY                         ; B97B
    TYA                         ; B97C
    BNE B018_B97B               ; B97D
    DEX                         ; B97F
    TXA                         ; B980
    BNE B018_B979               ; B981
    PLA                         ; B983
    PLP                         ; B984
    PLA                         ; B985
    TAX                         ; B986
    PLA                         ; B987
    TAY                         ; B988
    RTS                         ; B989
ButterflyCatchCyclePalette:
; every 10 frames writes $0612-$0614 to palette RAM $0169-$016B in alternating order
    DEC $0615                   ; B98A
    LDA $0615                   ; B98D
    BEQ B018_B995               ; B990
    JMP B018_B9DE               ; B992
B018_B995:
    LDA #$0A                    ; B995
    STA $0615                   ; B997
    LDA $0616                   ; B99A
    BNE B018_B9A2               ; B99D
    JMP B018_B9B1               ; B99F
B018_B9A2:
    LDA $0616                   ; B9A2
    CMP #$01                    ; B9A5
    BNE B018_B9AC               ; B9A7
    JMP B018_B9C9               ; B9A9
B018_B9AC:
    LDA #$00                    ; B9AC
    STA $0616                   ; B9AE
B018_B9B1:
    LDA $0612                   ; B9B1
    STA PaletteCopy+9           ; B9B4
    LDA $0613                   ; B9B7
    STA PaletteCopy+10          ; B9BA
    LDA $0614                   ; B9BD
    STA PaletteCopy+11          ; B9C0
    INC $0616                   ; B9C3
    JMP B018_B9DE               ; B9C6
B018_B9C9:
    LDA $0612                   ; B9C9
    STA PaletteCopy+11          ; B9CC
    LDA $0613                   ; B9CF
    STA PaletteCopy+10          ; B9D2
    LDA $0614                   ; B9D5
    STA PaletteCopy+9           ; B9D8
    INC $0616                   ; B9DB
B018_B9DE:
    RTS                         ; B9DE
; data region $0319DF-$0319DF (unused): bank 018 $B9DF: opcode of DEC $0615, the first instruction of the palette-cycling routine $B9DF whose remaining bytes are the unused region at $0319E0: no JSR/JMP operand, table word or lo/hi immediate pair in bank 018 or the fixed banks gives $B9DF; its CPU-read flag alone is the discarded read after the RTS at $B9DE
    .byte $CE
; data region $0319E0-$031A07 (unused): bank 018 $B9E0-$BA07: rest of a routine $B9DF that nothing calls: DEC $0615 / LDA $0615 / BEQ $B9EA / JMP $BA07 (RTS) / LDA #$0A / STA $0615 / then rotates the three palette bytes $0169-$016B through $0612 / RTS (like the palette cycling of $B9C9 above it); no operand, data word or lo/hi immediate pair in bank 018 gives $B9DF, and no recording executes it (the CDL read of $B9DF is the dummy read after RTS $B9DE)
    .byte $15,$06,$AD,$15,$06,$F0,$03,$4C,$07,$BA,$A9,$0A,$8D,$15,$06,$AD
    .byte $69,$01,$8D,$12,$06,$AD,$6A,$01,$8D,$69,$01,$AD,$6B,$01,$8D,$6A
    .byte $01,$AD,$12,$06,$8D,$6B,$01,$60
GoBallMain:
    LDA MajorState              ; BA08
    AND #$0F                    ; BA0A
    JSR JumpTableA              ; BA0C
    .word GoBallState0          ; BA0F
    .word GoBallState1          ; BA11
    .word GoBallState2          ; BA13
    .word GoBallState3          ; BA15
    .word GoBallState4          ; BA17
    .word GoBallState5          ; BA19
GoBallState0:
    LDA #$00                    ; BA1B
    STA $0620                   ; BA1D
    STA $0614                   ; BA20
    STA $0617                   ; BA23
    LDA #$40                    ; BA26
    STA $0616                   ; BA28
    LDA #$41                    ; BA2B
    JSR SetStateMajor           ; BA2D
GoBallState1:
    JSR GoBallInitRound         ; BA30
    LDA #$A8                    ; BA33
    STA PpuCtrlCopy             ; BA35
    LDA PpuMaskCopy             ; BA37
    ORA #$1E                    ; BA39
    STA PpuMaskCopy             ; BA3B
    LDA #$00                    ; BA3D
    STA CameraY                 ; BA3F
    LDA #$00                    ; BA41
    STA CameraY+1               ; BA43
    LDA #$00                    ; BA45
    STA CameraX                 ; BA47
    LDA #$00                    ; BA49
    STA CameraX+1               ; BA4B
    LDA #$00                    ; BA4D
    STA StageStartNametable     ; BA4F
    LDA #$00                    ; BA51
    STA StageStartScrollY       ; BA53
    STA StageStartScrollX       ; BA55
    LDA #$06                    ; BA57
    STA StageNumber             ; BA59
    JSR LoadStage               ; BA5B
    JSR PlaySubGameMusic        ; BA5E
    LDA #$05                    ; BA61
    STA ObjRecord               ; BA63
    JSR GoBallSpawnCentreObject ; BA65
    LDA #$C0                    ; BA68
    STA $0615                   ; BA6A
    LDA #$42                    ; BA6D
    JSR SetStateMajor           ; BA6F
    RTS                         ; BA72
GoBallState2:
    DEC $0615                   ; BA73
    BNE B018_BA92               ; BA76
    JSR ClearAllObjects         ; BA78
    JSR GoBallSpawnStatusDisplay; BA7B
    JSR GoBallSpawnPlayer       ; BA7E
    JSR GoBallSetupHoles        ; BA81
    JSR GoBallDrawHoles         ; BA84
    JSR GoBallSpawnObjectAtHole ; BA87
    JSR GoBallSpawnType3        ; BA8A
    LDA #$43                    ; BA8D
    JSR SetStateMajor           ; BA8F
B018_BA92:
    RTS                         ; BA92
GoBallState3:
    JSR GoBallSetTimeTiles      ; BA93
    JSR GoBallCountDownTime     ; BA96
    JSR GoBallSplitTime         ; BA99
    JSR HandlePause             ; BA9C
    RTS                         ; BA9F
GoBallState4:
    LDA PadPressed1             ; BAA0
    BEQ B018_BAAC               ; BAA2
    JSR ClearAllObjects         ; BAA4
    LDA #$41                    ; BAA7
    JSR SetStateMajor           ; BAA9
B018_BAAC:
    RTS                         ; BAAC
GoBallState5:
    LDA PadPressed1             ; BAAD
    BEQ B018_BABC               ; BAAF
    JSR ClearAllObjects         ; BAB1
    LDA #$30                    ; BAB4
    JSR SetStateMajor           ; BAB6
    JSR StopMusic               ; BAB9
B018_BABC:
    RTS                         ; BABC
GoBallSpawnObjectAtHole:
; object type 1 at the position of hole $0605-1 ($0622/$0623,X), SpawnObjectSlots1to5
    LDA #$01                    ; BABD
    STA ObjRecord               ; BABF
    LDA #$00                    ; BAC1
    STA ObjRecord+1             ; BAC3
    LDA #$00                    ; BAC5
    STA ObjRecord+2             ; BAC7
    LDA #$00                    ; BAC9
    STA ObjRecord+3             ; BACB
    LDA #$00                    ; BACD
    STA ObjRecord+5             ; BACF
    STA ObjRecord+7             ; BAD1
    DEC $0605                   ; BAD3
    LDA $0605                   ; BAD6
    ASL A                       ; BAD9
    TAX                         ; BADA
    INC $0605                   ; BADB
    LDA $0622,X                 ; BADE
    STA ObjRecord+6             ; BAE1
    LDA $0623,X                 ; BAE3
    STA ObjRecord+4             ; BAE6
    LDA #$00                    ; BAE8
    STA ObjRecord+8             ; BAEA
    LDA #$00                    ; BAEC
    STA ObjRecord+9             ; BAEE
    LDA #$FF                    ; BAF0
    STA ObjRecord+10            ; BAF2
    LDA #$00                    ; BAF4
    STA ObjRecord+11            ; BAF6
    LDA #$06                    ; BAF8
    STA ObjRecord+12            ; BAFA
    LDA #$07                    ; BAFC
    STA ObjRecord+13            ; BAFE
    LDA #$04                    ; BB00
    STA ObjRecord+14            ; BB02
    LDA #$00                    ; BB04
    STA ObjRecord+15            ; BB06
    LDA #$A0                    ; BB08
    STA $04                     ; BB0A
    LDA #$00                    ; BB0C
    STA $05                     ; BB0E
    JSR SpawnObjectSlots1to5    ; BB10
    RTS                         ; BB13
GoBallSetupHoles:
; $BB5F then $BB1B
    JSR GoBallLoadHolePositions ; BB14
    JSR GoBallBuildHoleList     ; BB17
    RTS                         ; BB1A
GoBallBuildHoleList:
; hole records at $0632 (3 bytes: kind 2, Y, X) from $0622-; last one kind 1 with $062F,Y = 4
    LDA #$32                    ; BB1B
    STA $00                     ; BB1D
    LDA #$06                    ; BB1F
    STA $01                     ; BB21
    LDA #$03                    ; BB23
    STA $0603                   ; BB25
    LDA #$0F                    ; BB28
    STA $0604                   ; BB2A
    LDY #$00                    ; BB2D
    LDX #$00                    ; BB2F
B018_BB31:
    TYA                         ; BB31
    CMP $0604                   ; BB32
    BEQ B018_BB55               ; BB35
    LDA #$02                    ; BB37
    STA ($00),Y                 ; BB39
    LDA $0622,X                 ; BB3B
    STA $0633,Y                 ; BB3E
    LDA $0623,X                 ; BB41
    STA $0634,Y                 ; BB44
    TXA                         ; BB47
    CLC                         ; BB48
    ADC #$02                    ; BB49
    TAX                         ; BB4B
    TYA                         ; BB4C
    CLC                         ; BB4D
    ADC $0603                   ; BB4E
    TAY                         ; BB51
    JMP B018_BB31               ; BB52
B018_BB55:
    LDA #$01                    ; BB55
    STA ($00),Y                 ; BB57
    LDA #$04                    ; BB59
    STA $062F,Y                 ; BB5B
    RTS                         ; BB5E
GoBallLoadHolePositions:
; hole positions $0622-$062C for layout $0614 from the table at $BEE6 ($0628/$0629 loaded twice)
    LDA $0614                   ; BB5F
    ASL A                       ; BB62
    ASL A                       ; BB63
    ASL A                       ; BB64
    ASL A                       ; BB65
    TAX                         ; BB66
    LDA B018_BEE6,X             ; BB67
    STA $0622                   ; BB6A
    LDA B018_BEE7,X             ; BB6D
    STA $0623                   ; BB70
    LDA B018_BEE8,X             ; BB73
    STA $0624                   ; BB76
    LDA B018_BEE9,X             ; BB79
    STA $0625                   ; BB7C
    LDA B018_BEEA,X             ; BB7F
    STA $0626                   ; BB82
    LDA B018_BEEB,X             ; BB85
    STA $0627                   ; BB88
    LDA B018_BEEC,X             ; BB8B
    STA $0628                   ; BB8E
    LDA B018_BEED,X             ; BB91
    STA $0629                   ; BB94
    LDA B018_BEEC,X             ; BB97
    STA $0628                   ; BB9A
    LDA B018_BEED,X             ; BB9D
    STA $0629                   ; BBA0
    LDA B018_BEEE,X             ; BBA3
    STA $062A                   ; BBA6
    LDA B018_BEEF,X             ; BBA9
    STA $062B                   ; BBAC
    LDA B018_BEF0,X             ; BBAF
    STA $062C                   ; BBB2
    RTS                         ; BBB5
GoBallSpawnType3:
; object type 3 at Y $18, X $1E; $0602 = 1
    LDA #$03                    ; BBB6
    STA ObjRecord               ; BBB8
    LDA #$00                    ; BBBA
    STA ObjRecord+1             ; BBBC
    LDA #$00                    ; BBBE
    STA ObjRecord+2             ; BBC0
    LDA #$00                    ; BBC2
    STA ObjRecord+3             ; BBC4
    LDA #$18                    ; BBC6
    STA ObjRecord+4             ; BBC8
    LDA #$00                    ; BBCA
    STA ObjRecord+5             ; BBCC
    LDA #$1E                    ; BBCE
    STA ObjRecord+6             ; BBD0
    LDA #$00                    ; BBD2
    STA ObjRecord+7             ; BBD4
    LDA #$01                    ; BBD6
    STA $0602                   ; BBD8
    LDA #$00                    ; BBDB
    STA ObjRecord+8             ; BBDD
    LDA #$00                    ; BBDF
    STA ObjRecord+9             ; BBE1
    LDA #$FF                    ; BBE3
    STA ObjRecord+10            ; BBE5
    LDA #$00                    ; BBE7
    STA ObjRecord+11            ; BBE9
    LDA #$06                    ; BBEB
    STA ObjRecord+12            ; BBED
    LDA #$07                    ; BBEF
    STA ObjRecord+13            ; BBF1
    LDA #$04                    ; BBF3
    STA ObjRecord+14            ; BBF5
    LDA #$00                    ; BBF7
    STA ObjRecord+15            ; BBF9
    LDA #$A0                    ; BBFB
    STA $04                     ; BBFD
    LDA #$00                    ; BBFF
    STA $05                     ; BC01
    JSR SpawnObjectSlots1to5    ; BC03
    RTS                         ; BC06
GoBallSpawnStatusDisplay:
; CopyMemory $2C bytes $BCF3 -> $0650, object type 4 in slots 6-7
    LDA #<B018_BCF3             ; BC07
    STA $04                     ; BC09
    LDA #>B018_BCF3             ; BC0B
    STA $05                     ; BC0D
    LDA #$50                    ; BC0F
    STA $02                     ; BC11
    LDA #$06                    ; BC13
    STA $03                     ; BC15
    LDA #$2C                    ; BC17
    STA $06                     ; BC19
    LDA #$00                    ; BC1B
    STA $07                     ; BC1D
    JSR CopyMemory              ; BC1F
    LDA #$04                    ; BC22
    STA ObjRecord               ; BC24
    LDA #$18                    ; BC26
    STA ObjRecord+4             ; BC28
    LDA #$00                    ; BC2A
    STA ObjRecord+5             ; BC2C
    LDA #$4E                    ; BC2E
    STA ObjRecord+6             ; BC30
    LDA #$00                    ; BC32
    STA ObjRecord+7             ; BC34
    LDA #$00                    ; BC36
    STA ObjRecord+1             ; BC38
    LDA #$00                    ; BC3A
    STA ObjRecord+2             ; BC3C
    LDA #$00                    ; BC3E
    STA ObjRecord+3             ; BC40
    LDA #$00                    ; BC42
    STA ObjRecord+8             ; BC44
    LDA #$00                    ; BC46
    STA ObjRecord+9             ; BC48
    LDA #$FF                    ; BC4A
    STA ObjRecord+10            ; BC4C
    LDA #$00                    ; BC4E
    STA ObjRecord+11            ; BC50
    LDA #$06                    ; BC52
    STA ObjRecord+12            ; BC54
    LDA #$07                    ; BC56
    STA ObjRecord+13            ; BC58
    LDA #$04                    ; BC5A
    STA ObjRecord+14            ; BC5C
    LDA #$00                    ; BC5E
    STA ObjRecord+15            ; BC60
    LDA #$A0                    ; BC62
    STA $04                     ; BC64
    LDA #$00                    ; BC66
    STA $05                     ; BC68
    JSR SpawnObjectSlots6to7    ; BC6A
    RTS                         ; BC6D
GoBallCountDownTime:
; every 60 frames $060F - 1; at 0: $0620 + 1, below 3 state $44 and message object 6
    INC $060A                   ; BC6E
    LDA $060A                   ; BC71
    CMP #$3C                    ; BC74
    BNE B018_BC85               ; BC76
    LDA #$00                    ; BC78
    STA $060A                   ; BC7A
    LDA $060F                   ; BC7D
    BEQ B018_BC8D               ; BC80
    DEC $060F                   ; BC82
B018_BC85:
    RTS                         ; BC85
B018_BC86:
    LDA #$00                    ; BC86
    TAX                         ; BC88
    JSR ClearObject             ; BC89
    RTS                         ; BC8C
B018_BC8D:
    INC $0620                   ; BC8D
    LDA $0620                   ; BC90
    CMP #$03                    ; BC93
    BCS B018_BC86               ; BC95
    LDA #$44                    ; BC97
    JSR SetStateMajor           ; BC99
    JSR ClearAllObjects         ; BC9C
    LDA #$06                    ; BC9F
    STA ObjRecord               ; BCA1
    JSR GoBallSpawnCentreObject ; BCA3
    RTS                         ; BCA6
GoBallSplitTime:
; on a change of $060F: minutes $060D, tens $060C, ones $060B
    LDA $060F                   ; BCA7
    CMP $0612                   ; BCAA
    BEQ B018_BCF2               ; BCAD
    LDA #$00                    ; BCAF
    STA $060B                   ; BCB1
    STA $060D                   ; BCB4
    STA $060C                   ; BCB7
    STA $060E                   ; BCBA
    LDA $060F                   ; BCBD
    STA $0612                   ; BCC0
B018_BCC3:
    STA $0610                   ; BCC3
    CMP #$3C                    ; BCC6
    BCC B018_BCD9               ; BCC8
    INC $060D                   ; BCCA
    LDA $0610                   ; BCCD
    SEC                         ; BCD0
    SBC #$3C                    ; BCD1
    STA $0610                   ; BCD3
    JMP B018_BCC3               ; BCD6
B018_BCD9:
    STA $0611                   ; BCD9
    CMP #$0A                    ; BCDC
    BCC B018_BCEF               ; BCDE
    INC $060C                   ; BCE0
    LDA $0611                   ; BCE3
    SEC                         ; BCE6
    SBC #$0A                    ; BCE7
    STA $0611                   ; BCE9
    JMP B018_BCD9               ; BCEC
B018_BCEF:
    STA $060B                   ; BCEF
B018_BCF2:
    RTS                         ; BCF2
B018_BCF3:
; data region $031CF3-$031CF3 (table): bank 018 $BCF3: first of the $2C bytes $BCF3-$BD1E that CopyMemory $E039 copies to $0650 (LDA #<$BCF3 / #>$BCF3 at $BC07/$BC0B into $04/$05, LDA ($04),Y at $E03B with the pointer stepped); a traced run of Go Ball reads it there
    .byte $80,$06
    .addr B017_8F15             ; BCF5
    .byte $00,$00
    .addr B017_8F1D             ; BCF9
    .addr B017_8F21             ; BCFB
    .byte $10,$14,$10,$14,$10,$14,$10,$14,$13,$06,$F0,$EC,$23,$03,$00,$EC
    .byte $0F,$02,$00,$F4,$0F,$02,$00,$FC,$25,$02,$00,$04,$0F,$02,$00,$0C
    .byte $0F,$02
GoBallDrawHoles:
; for the 5 holes converts position to tile coordinates $0607/$0608 and calls $BD4A
    LDA $0605                   ; BD1F
    ASL A                       ; BD22
    TAX                         ; BD23
    INC $0605                   ; BD24
    LDA $0622,X                 ; BD27
    LSR A                       ; BD2A
    LSR A                       ; BD2B
    LSR A                       ; BD2C
    STA $0607                   ; BD2D
    DEC $0607                   ; BD30
    LDA $0623,X                 ; BD33
    LSR A                       ; BD36
    LSR A                       ; BD37
    LSR A                       ; BD38
    STA $0608                   ; BD39
    DEC $0608                   ; BD3C
    JSR GoBallDrawHole          ; BD3F
    LDA $0605                   ; BD42
    CMP #$05                    ; BD45
    BCC GoBallDrawHoles         ; BD47
    RTS                         ; BD49
GoBallDrawHole:
; queues the 2x2 hole tiles 1-4 at the nametable address and flushes at once (WaitVBlankStart, FlushVramQueue)
    LDA #$00                    ; BD4A
    STA $02                     ; BD4C
    LDA #$20                    ; BD4E
    STA $03                     ; BD50
    LDA #$00                    ; BD52
    STA $0609                   ; BD54
B018_BD57:
    LDA $0609                   ; BD57
    CMP $0608                   ; BD5A
    BCS B018_BD72               ; BD5D
    LDA #$20                    ; BD5F
    CLC                         ; BD61
    ADC $02                     ; BD62
    STA $02                     ; BD64
    LDA $03                     ; BD66
    ADC #$00                    ; BD68
    STA $03                     ; BD6A
    INC $0609                   ; BD6C
    JMP B018_BD57               ; BD6F
B018_BD72:
    LDA $0609                   ; BD72
    CMP $0608                   ; BD75
    BCC B018_BD57               ; BD78
    LDA $0607                   ; BD7A
    CLC                         ; BD7D
    ADC $02                     ; BD7E
    STA $02                     ; BD80
    LDA $03                     ; BD82
    ADC #$00                    ; BD84
    STA $03                     ; BD86
    LDX VramQueueTail           ; BD88
    LDA $03                     ; BD8A
    STA VramQueueBytes,X        ; BD8C
    INX                         ; BD8F
    LDA $02                     ; BD90
    STA VramQueueBytes,X        ; BD92
    INX                         ; BD95
    LDA #$41                    ; BD96
    STA VramQueueBytes,X        ; BD98
    INX                         ; BD9B
    LDA #$01                    ; BD9C
    STA VramQueueBytes,X        ; BD9E
    INX                         ; BDA1
    LDA #$02                    ; BDA2
    STA VramQueueBytes,X        ; BDA4
    INX                         ; BDA7
    LDA #$20                    ; BDA8
    CLC                         ; BDAA
    ADC $02                     ; BDAB
    STA $02                     ; BDAD
    LDA $03                     ; BDAF
    ADC #$00                    ; BDB1
    STA $03                     ; BDB3
    LDA $03                     ; BDB5
    STA VramQueueBytes,X        ; BDB7
    INX                         ; BDBA
    LDA $02                     ; BDBB
    STA VramQueueBytes,X        ; BDBD
    INX                         ; BDC0
    LDA #$41                    ; BDC1
    STA VramQueueBytes,X        ; BDC3
    INX                         ; BDC6
    LDA #$03                    ; BDC7
    STA VramQueueBytes,X        ; BDC9
    INX                         ; BDCC
    LDA #$04                    ; BDCD
    STA VramQueueBytes,X        ; BDCF
    INX                         ; BDD2
    STX VramQueueTail           ; BDD3
    LDA PpuCtrlCopy             ; BDD5
    AND #$7F                    ; BDD7
    STA PPUCTRL                 ; BDD9
    JSR WaitVBlankStart         ; BDDC
    JSR FlushVramQueue          ; BDDF
    LDA #$00                    ; BDE2
    STA PPUSCROLL               ; BDE4
    LDA #$00                    ; BDE7
    STA PPUSCROLL               ; BDE9
    LDA PpuCtrlCopy             ; BDEC
    STA PPUCTRL                 ; BDEE
    RTS                         ; BDF1
GoBallSetTimeTiles:
; time digits $060B-$060E * 2 + $0F into the status sprites at $066A-$067A
    LDA $060B                   ; BDF2
    ASL A                       ; BDF5
    CLC                         ; BDF6
    ADC #$0F                    ; BDF7
    STA $067A                   ; BDF9
    LDA $060C                   ; BDFC
    ASL A                       ; BDFF
    CLC                         ; BE00
    ADC #$0F                    ; BE01
    STA $0676                   ; BE03
    LDA $060D                   ; BE06
    ASL A                       ; BE09
    CLC                         ; BE0A
    ADC #$0F                    ; BE0B
    STA $066E                   ; BE0D
    LDA $060E                   ; BE10
    ASL A                       ; BE13
    CLC                         ; BE14
    ADC #$0F                    ; BE15
    STA $066A                   ; BE17
    RTS                         ; BE1A
GoBallInitRound:
; hole index $0605 = 0, count $0606 = 10, time $060F = $0616 - $0617, $BE33
    LDA #$00                    ; BE1B
    STA $0605                   ; BE1D
    LDA #$0A                    ; BE20
    STA $0606                   ; BE22
    LDA $0616                   ; BE25
    SEC                         ; BE28
    SBC $0617                   ; BE29
    STA $060F                   ; BE2C
    JSR GoBallClearHolePositions; BE2F
    RTS                         ; BE32
GoBallClearHolePositions:
; $0622..$0622+$0606-1 = 0
    LDX #$00                    ; BE33
B018_BE35:
    LDA #$00                    ; BE35
    STA $0622,X                 ; BE37
    TXA                         ; BE3A
    CLC                         ; BE3B
    ADC #$01                    ; BE3C
    CMP $0606                   ; BE3E
    BEQ B018_BE47               ; BE41
    TAX                         ; BE43
    JMP B018_BE35               ; BE44
B018_BE47:
    RTS                         ; BE47
GoBallSpawnCentreObject:
; object of type $A0 at Y $68, X $78 (READY 5, after time over 6)
    LDA #$00                    ; BE48
    STA ObjRecord+1             ; BE4A
    LDA #$00                    ; BE4C
    STA ObjRecord+2             ; BE4E
    LDA #$00                    ; BE50
    STA ObjRecord+3             ; BE52
    LDA #$68                    ; BE54
    STA ObjRecord+4             ; BE56
    LDA #$00                    ; BE58
    STA ObjRecord+5             ; BE5A
    LDA #$78                    ; BE5C
    STA ObjRecord+6             ; BE5E
    LDA #$00                    ; BE60
    STA ObjRecord+7             ; BE62
    LDA #$01                    ; BE64
    STA $0602                   ; BE66
    LDA #$00                    ; BE69
    STA ObjRecord+8             ; BE6B
    LDA #$00                    ; BE6D
    STA ObjRecord+9             ; BE6F
    LDA #$FF                    ; BE71
    STA ObjRecord+10            ; BE73
    LDA #$00                    ; BE75
    STA ObjRecord+11            ; BE77
    LDA #$06                    ; BE79
    STA ObjRecord+12            ; BE7B
    LDA #$07                    ; BE7D
    STA ObjRecord+13            ; BE7F
    LDA #$04                    ; BE81
    STA ObjRecord+14            ; BE83
    LDA #$00                    ; BE85
    STA ObjRecord+15            ; BE87
    LDA #$A0                    ; BE89
    STA $04                     ; BE8B
    LDA #$00                    ; BE8D
    STA $05                     ; BE8F
    JSR SpawnObjectSlots1to5    ; BE91
    RTS                         ; BE94
GoBallSpawnPlayer:
; object type 0 at Y $78, X $80; $0602 = 1
    LDA #$00                    ; BE95
    STA ObjRecord               ; BE97
    LDA #$00                    ; BE99
    STA ObjRecord+1             ; BE9B
    LDA #$00                    ; BE9D
    STA ObjRecord+2             ; BE9F
    LDA #$00                    ; BEA1
    STA ObjRecord+3             ; BEA3
    LDA #$78                    ; BEA5
    STA ObjRecord+4             ; BEA7
    LDA #$00                    ; BEA9
    STA ObjRecord+5             ; BEAB
    LDA #$80                    ; BEAD
    STA ObjRecord+6             ; BEAF
    LDA #$00                    ; BEB1
    STA ObjRecord+7             ; BEB3
    LDA #$01                    ; BEB5
    STA $0602                   ; BEB7
    LDA #$00                    ; BEBA
    STA ObjRecord+8             ; BEBC
    LDA #$00                    ; BEBE
    STA ObjRecord+9             ; BEC0
    LDA #$FF                    ; BEC2
    STA ObjRecord+10            ; BEC4
    LDA #$00                    ; BEC6
    STA ObjRecord+11            ; BEC8
    LDA #$06                    ; BECA
    STA ObjRecord+12            ; BECC
    LDA #$07                    ; BECE
    STA ObjRecord+13            ; BED0
    LDA #$04                    ; BED2
    STA ObjRecord+14            ; BED4
    LDA #$00                    ; BED6
    STA ObjRecord+15            ; BED8
    LDA #$A0                    ; BEDA
    STA $04                     ; BEDC
    LDA #$00                    ; BEDE
    STA $05                     ; BEE0
    JSR SpawnObjectSlot0        ; BEE2
    RTS                         ; BEE5
B018_BEE6:
; data region $031EE6-$031EE6 (table): bank 018 $BEE6: byte 0 of layout 0 in the Go Ball hole position table $BEE6 (16 bytes per layout), read by LDA $BEE6,X at $BB67 in GoBallLoadHolePositions with X = layout $0614 * 16 (ASL x4), stored to $0622; a traced run of Go Ball reads it there with X = 0
    .byte $30
B018_BEE7:
    .byte $40
B018_BEE8:
    .byte $80
B018_BEE9:
    .byte $60
B018_BEEA:
    .byte $40
B018_BEEB:
    .byte $A0
B018_BEEC:
    .byte $D0
B018_BEED:
    .byte $90
B018_BEEE:
    .byte $50
B018_BEEF:
    .byte $70
B018_BEF0:
    .byte $00,$00,$00,$00,$00,$00,$80,$60,$60,$50,$70,$C0,$90,$40,$70,$90
    .byte $00
; data region $031F01-$031F05 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 1 ($BEF6): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F06-$031F10 (table): bytes 0-10 of the Go Ball hole layout record 2 ($BF06): hole positions read by GoBallLoadHolePositions $BB5F (LDA $BEE6,X .. $BEF0,X, X = $0614 * 16); the layout number $0614 goes 0-6 and back to 0, one step per star hole ($016:$A1D6)
    .byte $A0,$A0,$60,$B0,$30,$C0,$60,$40,$70,$80,$00
; data region $031F11-$031F15 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 2 ($BF06): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F16-$031F20 (table): bytes 0-10 of the Go Ball hole layout record 3 ($BF16): hole positions read by GoBallLoadHolePositions $BB5F (LDA $BEE6,X .. $BEF0,X, X = $0614 * 16); the layout number $0614 goes 0-6 and back to 0, one step per star hole ($016:$A1D6)
    .byte $30,$40,$70,$50,$80,$70,$60,$A0,$A0,$40,$00
; data region $031F21-$031F25 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 3 ($BF16): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F26-$031F30 (table): bytes 0-10 of the Go Ball hole layout record 4 ($BF26): hole positions read by GoBallLoadHolePositions $BB5F (LDA $BEE6,X .. $BEF0,X, X = $0614 * 16); the layout number $0614 goes 0-6 and back to 0, one step per star hole ($016:$A1D6)
    .byte $30,$50,$40,$70,$80,$A0,$60,$40,$90,$70,$00
; data region $031F31-$031F35 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 4 ($BF26): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F36-$031F40 (table): bytes 0-10 of the Go Ball hole layout record 5 ($BF36): hole positions read by GoBallLoadHolePositions $BB5F (LDA $BEE6,X .. $BEF0,X, X = $0614 * 16); the layout number $0614 goes 0-6 and back to 0, one step per star hole ($016:$A1D6)
    .byte $80,$50,$70,$C0,$90,$70,$40,$40,$70,$A0,$00
; data region $031F41-$031F45 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 5 ($BF36): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F46-$031F50 (table): bytes 0-10 of the Go Ball hole layout record 6 ($BF46): hole positions read by GoBallLoadHolePositions $BB5F (LDA $BEE6,X .. $BEF0,X, X = $0614 * 16); the layout number $0614 goes 0-6 and back to 0, one step per star hole ($016:$A1D6)
    .byte $50,$50,$90,$90,$30,$60,$80,$70,$A0,$B0,$00
; data region $031F51-$031F55 (unused): bytes 11-15 of the 16-byte Go Ball hole layout record 6 ($BF46): GoBallLoadHolePositions $BB5F reads only bytes 0-10 of a record (LDA $BEE6,X .. $BEF0,X with X = layout * 16)
    .byte $00,$00,$00,$00,$00
; data region $031F56-$031FFF (other): $00 fill after the last Go Ball hole layout record (layout 6 ends at $BF55) to the end of bank 018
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
