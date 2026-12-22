; Quick Shot -- bank $081, file $102000-$103FFF, CPU $A000-$BFFF
; code 6202 bytes, CPU data 1454, graphics 0, untouched 582
.segment "BANK_081"

; data region $102000-$102000 (unused): bank 081 $A000: bank number byte $02 (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .byte $02
B081_A001:
    .addr B081_A019             ; A001
    .addr B081_A04F             ; A003
    .addr B081_A099             ; A005
    .addr B081_A0D9             ; A007
    .addr B081_A16B             ; A009
    .addr B081_A17D             ; A00B
; data region $10200D-$10200E (table): bank 081 $A001: object type pointer 6 (the second shot type, spawned by SpawnPlayerShot with $058A = 1), read by EVTCVTFun ($E94A)
    .addr B081_A19E             ; A00D
    .addr B081_A1BF             ; A00F
; data region $102011-$102012 (table): bank 081 $A001: object type pointer 8 (dropped by kind-4 creatures: $B4B9[4] = 8 in DropFromColumn), read by EVTCVTFun ($E94A)
    .addr B081_A1DD             ; A011
; data region $102013-$102014 (table): bank 081 $A013: entry 9 of the object type pointer table at $A001 (word $A1FB, the record of object type 9), read by the object spawner with SpawnType; type 9 is stored only at $B4DA inside the uncalled routine $B4C4 (the other SpawnType stores give $0A, 3, 4, $0B and the tables $A3CB, $AD58 and $B4B9, which hold 0-8 and $0A-$0B)
    .addr B081_A1FB             ; A013
    .addr B081_A257             ; A015
    .addr B081_A27F             ; A017
B081_A019:
    .addr B081_A01B             ; A019
B081_A01B:
    .addr B081_A01D             ; A01B
B081_A01D:
    .addr B081_A01F             ; A01D
B081_A01F:
    .addr RunTitleCursorStart   ; A01F
    .byte $10,$04,$00,$00,$00,$00,$0A,$FF,$0A,$FF
RunTitleCursorStart:
; handler of object type 0 (title cursor on START): A clears it and starts the game (state $43); Right moves the cursor (MoveTitleCursorRight)
    LDA PadPressed              ; A02B
    AND #$80                    ; A02D
    BEQ B081_A03A               ; A02F
    JSR ClearObject             ; A031
    LDA #$43                    ; A034
    JSR SetStateMajor           ; A036
    RTS                         ; A039
B081_A03A:
    LDA PadPressed              ; A03A
    AND #$01                    ; A03C
    BEQ B081_A04E               ; A03E
    LDA #$15                    ; A040
    STA SndRequest              ; A042
    JSR MoveTitleCursorRight    ; A045
    LDA #$00                    ; A048
    STA ScreenTimer             ; A04A
    RTS                         ; A04D
B081_A04E:
    RTS                         ; A04E
B081_A04F:
; data region $10204F-$10204F (table): bank 081 $A04F: the low byte of the first word ($A051, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A050 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A050 only as the second byte of this word); recordings read $A050, so the load before it read $A04F. Its own read flag is also the dummy read after the RTS at $A04E
    .addr B081_A051             ; A04F
B081_A051:
    .addr B081_A053             ; A051
B081_A053:
    .addr B081_A055             ; A053
B081_A055:
    .addr RunTitleCursorScore   ; A055
    .byte $10,$04,$00,$00,$00,$00,$0B,$FF,$0B,$FF
RunTitleCursorScore:
; handler of object type 1 (cursor on SCORE): A clears it and goes to state $48 (top scores); Right moves the cursor
    LDA PadPressed              ; A061
    AND #$80                    ; A063
    BEQ B081_A070               ; A065
    JSR ClearObject             ; A067
    LDA #$48                    ; A06A
    JSR SetStateMajor           ; A06C
    RTS                         ; A06F
B081_A070:
    LDA PadPressed              ; A070
    AND #$01                    ; A072
    BEQ B081_A084               ; A074
    LDA #$15                    ; A076
    STA SndRequest              ; A078
    JSR MoveTitleCursorRight    ; A07B
    LDA #$00                    ; A07E
    STA ScreenTimer             ; A080
    RTS                         ; A083
B081_A084:
    LDA PadPressed              ; A084
    AND #$02                    ; A086
    BEQ B081_A098               ; A088
    LDA #$15                    ; A08A
    STA SndRequest              ; A08C
    JSR MoveTitleCursorLeft     ; A08F
    LDA #$00                    ; A092
    STA ScreenTimer             ; A094
    RTS                         ; A097
B081_A098:
    RTS                         ; A098
B081_A099:
; data region $102099-$102099 (table): bank 081 $A099: the low byte of the first word ($A09B, animation-set group 0) of object type 2's table, which the type table word at $A005 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A09A by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A09A only as the second byte of this word); recordings read $A09A, so the load before it read $A099. Its own read flag is also the dummy read after the RTS at $A098
    .addr B081_A09B             ; A099
B081_A09B:
    .addr B081_A09D             ; A09B
B081_A09D:
    .addr B081_A09F             ; A09D
B081_A09F:
    .addr B081_A0AB             ; A09F
    .byte $10,$04,$00,$00,$00,$00,$0C,$FF,$0C,$FF
B081_A0AB:
    LDA PadPressed              ; A0AB
    AND #$80                    ; A0AD
    BEQ B081_A0B5               ; A0AF
    JMP ReturnToMenu            ; A0B1
; data region $1020B4-$1020B4 (unused): bank 081 $A0B4: RTS byte after JMP ReturnToMenu at $A0B1; no branch, jump or call reaches it
    .byte $60
B081_A0B5:
    LDA PadPressed              ; A0B5
    AND #$01                    ; A0B7
    BEQ B081_A0C4               ; A0B9
    JSR MoveTitleCursorRight    ; A0BB
    LDA #$00                    ; A0BE
    STA ScreenTimer             ; A0C0
    RTS                         ; A0C3
B081_A0C4:
    LDA PadPressed              ; A0C4
    AND #$02                    ; A0C6
    BEQ B081_A0D8               ; A0C8
    LDA #$15                    ; A0CA
    STA SndRequest              ; A0CC
    JSR MoveTitleCursorLeft     ; A0CF
    LDA #$00                    ; A0D2
    STA ScreenTimer             ; A0D4
    RTS                         ; A0D7
B081_A0D8:
    RTS                         ; A0D8
B081_A0D9:
; data region $1020D9-$1020D9 (table): bank 081 $A0D9: the low byte of the first word ($A0DB, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A0DA by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A0DA only as the second byte of this word); recordings read $A0DA, so the load before it read $A0D9. Its own read flag is also the dummy read after the RTS at $A0D8
    .addr B081_A0DB             ; A0D9
B081_A0DB:
    .addr B081_A0DD             ; A0DB
B081_A0DD:
    .addr B081_A0DF             ; A0DD
B081_A0DF:
    .addr RunPlayer             ; A0DF
    .byte $20,$01,$00,$00,$00,$00,$00
RunPlayer:
; handler of object type 3: a hit by an object of collision class 3 or 4 ($09ED & $0F) ends it (SpawnPlayerDeathObject, sound $10); Right/Left set X speed +2/-2 within $0C-$EF; A calls TryFireShot
    LDA #$00                    ; A0E8
    STA ObjSpeedYFrac,X         ; A0EA
    STA ObjSpeedYLo,X           ; A0ED
    STA ObjSpeedYHi,X           ; A0F0
    STA ObjSpeedXFrac,X         ; A0F3
    STA ObjSpeedXLo,X           ; A0F6
    STA ObjSpeedXHi,X           ; A0F9
    STA ObjXHi,X                ; A0FC
B081_A0FF:
    LDA ObjHitBy,X              ; A0FF
B081_A102:
    AND #$40                    ; A102
    BEQ B081_A11C               ; A104
    STX HitObjectSlot           ; A106
    LDA ObjHitBy,X              ; A109
    AND #$3F                    ; A10C
    TAY                         ; A10E
    LDA ObjHitClass,Y           ; A10F
    AND #$0F                    ; A112
    CMP #$03                    ; A114
    BEQ B081_A156               ; A116
    CMP #$04                    ; A118
    BEQ B081_A156               ; A11A
B081_A11C:
    LDA PadHeld                 ; A11C
    AND #$01                    ; A11E
    BEQ B081_A134               ; A120
    LDA ObjXLo,X                ; A122
    CMP #$F0                    ; A125
    BCS B081_A134               ; A127
    LDA #$02                    ; A129
    STA ObjSpeedXLo,X           ; A12B
    LDA #$00                    ; A12E
    STA ObjSpeedXHi,X           ; A130
    RTS                         ; A133
B081_A134:
    LDA PadHeld                 ; A134
    AND #$02                    ; A136
    BEQ B081_A14C               ; A138
    LDA ObjXLo,X                ; A13A
    CMP #$0C                    ; A13D
    BCC B081_A14C               ; A13F
    LDA #$FE                    ; A141
    STA ObjSpeedXLo,X           ; A143
    LDA #$FF                    ; A146
    STA ObjSpeedXHi,X           ; A148
    RTS                         ; A14B
B081_A14C:
    LDA PadPressed              ; A14C
    AND #$80                    ; A14E
    BEQ B081_A155               ; A150
    JSR TryFireShot             ; A152
B081_A155:
    RTS                         ; A155
B081_A156:
    TYA                         ; A156
    TAX                         ; A157
    JSR ClearObject             ; A158
    LDA HitObjectSlot           ; A15B
    TAX                         ; A15E
    JSR ClearObject             ; A15F
    LDA #$10                    ; A162
    STA SndRequest              ; A164
    JSR SpawnPlayerDeathObject  ; A167
    RTS                         ; A16A
B081_A16B:
; data region $10216B-$10216B (table): bank 081 $A16B: the low byte of the first word ($A16D, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A16C by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A16C only as the second byte of this word); recordings read $A16C, so the load before it read $A16B. Its own read flag is also the dummy read after the RTS at $A16A
    .addr B081_A16D             ; A16B
B081_A16D:
    .addr B081_A16F             ; A16D
B081_A16F:
    .addr B081_A171             ; A16F
B081_A171:
    .addr B081_A17C             ; A171
    .byte $10,$03,$00,$00,$00,$00,$02,$03,$04
B081_A17C:
    RTS                         ; A17C
B081_A17D:
; data region $10217D-$10217D (table): bank 081 $A17D: the low byte of the first word ($A17F, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A17E by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A17E only as the second byte of this word); recordings read $A17E, so the load before it read $A17D. Its own read flag is also the dummy read after the RTS at $A17C
    .addr B081_A17F             ; A17D
B081_A17F:
    .addr B081_A181             ; A17F
B081_A181:
    .addr B081_A183             ; A181
B081_A183:
    .addr RunPlayerShot         ; A183
    .byte $10,$01,$80,$FB,$00,$00,$05
RunPlayerShot:
; handler of object type 5 (moves up): above Y $18 it is freed ($0588 - 1), else CheckShotHitsFormation
    LDA ObjYLo,X                ; A18C
    CMP #$18                    ; A18F
    BCS B081_A19A               ; A191
    JSR ClearObject             ; A193
    DEC ShotsOnScreen           ; A196
    RTS                         ; A199
B081_A19A:
    JSR CheckShotHitsFormation  ; A19A
    RTS                         ; A19D
B081_A19E:
; data region $10219E-$10219E (table): bank 081 $A19E: the low byte of the first word ($A1A0) of object type 6's table, which the type table word at $A00D points to; the next line holds the rest of the chain. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 when an object of type 6 is converted; type 6 is the second shot type (table $A3CB entry 1). No recording had such an object: the byte's only read flag is the dummy read after the RTS at $A19D
    .addr B081_A1A0             ; A19E
B081_A1A0:
    .addr B081_A1A2             ; A1A0
B081_A1A2:
    .addr B081_A1A4             ; A1A2
B081_A1A4:
    .addr B081_A1AD             ; A1A4
    .byte $10,$01,$00,$FB,$00,$00,$06
B081_A1AD:
; data region $1021AD-$1021BE (code): bank 081 $A1AD: handler of object type 6 (the second shot), reached through EVTRunFun ($EA08) from the type 6 record; same code as RunPlayerShot
    LDA ObjYLo,X                ; A1AD
    CMP #$18                    ; A1B0
    BCS B081_A1BB               ; A1B2
    JSR ClearObject             ; A1B4
    DEC ShotsOnScreen           ; A1B7
    RTS                         ; A1BA
B081_A1BB:
    JSR CheckShotHitsFormation  ; A1BB
    RTS                         ; A1BE
B081_A1BF:
; data region $1021BF-$1021BF (table): first byte of a data block right after an RTS: the word at file $10200F points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B081_A1C1             ; A1BF
B081_A1C1:
    .addr B081_A1C3             ; A1C1
B081_A1C3:
    .addr B081_A1C5             ; A1C3
B081_A1C5:
    .addr RunFormationDrop      ; A1C5
    .byte $10,$01,$00,$02,$00,$00,$05
RunFormationDrop:
; handler of object type 7 (falls 2 pixels a frame): freed at Y $E0, else CheckDropHitsBarriers
    LDA ObjYLo,X                ; A1CE
    CMP #$E0                    ; A1D1
    BCC B081_A1D9               ; A1D3
    JSR ClearObject             ; A1D5
    RTS                         ; A1D8
B081_A1D9:
    JSR CheckDropHitsBarriers   ; A1D9
    RTS                         ; A1DC
B081_A1DD:
; data region $1021DD-$1021DD (table): bank 081 $A1DD: the low byte of the first word ($A1DF) of object type 8's table, which the type table word at $A011 points to; the next line holds the rest of the chain. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 when an object of type 8 is converted (dropped by kind-4 creatures, $B4B9 entry 4). No recording had such an object: the byte's only read flag is the dummy read after the RTS at $A1DC
    .addr B081_A1DF             ; A1DD
B081_A1DF:
    .addr B081_A1E1             ; A1DF
B081_A1E1:
    .addr B081_A1E3             ; A1E1
B081_A1E3:
    .addr B081_A1EC             ; A1E3
    .byte $10,$01,$80,$02,$00,$00,$07
B081_A1EC:
; data region $1021EC-$1021FA (code): bank 081 $A1EC: handler of object type 8, reached through EVTRunFun ($EA08) from the type 8 record; frees it at Y $E0, else JSR $A6E5
    LDA ObjYLo,X                ; A1EC
    CMP #$E0                    ; A1EF
    BCC B081_A1F7               ; A1F1
    JSR ClearObject             ; A1F3
    RTS                         ; A1F6
B081_A1F7:
    JSR CheckBigDropHitsBarriers; A1F7
    RTS                         ; A1FA
B081_A1FB:
; data region $1021FB-$102209 (unused): bank 081 $A1FB-$A209: object record of type 9 (word chain $A1FD/$A1FF/$A201, the handler pointer $A20A, then the tick count $10 and frame bytes), named only by entry 9 of the type pointer table $A001; type 9 is spawned only by the uncalled routine $B4C4, so no object ever uses it
    .byte $FD,$A1,$FF,$A1,$01,$A2,$0A,$A2,$10,$01,$00,$00,$00,$01,$01
; data region $10220A-$102256 (unused): code: handler $A20A of object type 9 (frees the object when $0888,X is 0; when hit (bit 6 of $09FE,X) by an object whose kind $09ED,Y AND $0F is 1 or 2: $0D1F = $11, frees both objects, $059C = 0, DEC $0588, JSR $A91E), named only by the type-9 record at $A1FB; type 9 is spawned only by the uncalled routine $B4C4
    .byte $BD,$88,$08,$F0,$09,$20,$16,$EA,$A9,$00,$8D,$9C,$05,$60,$BD,$FE
    .byte $09,$29,$40,$F0,$16,$8E,$A0,$05,$BD,$FE,$09,$29,$3F,$A8,$B9,$ED
    .byte $09,$29,$0F,$C9,$01,$F0,$05,$C9,$02,$F0,$01,$60,$A9,$11,$8D,$1F
    .byte $0D,$98,$AA,$20,$16,$EA,$AD,$A0,$05,$AA,$20,$16,$EA,$A9,$00,$8D
    .byte $9C,$05,$CE,$88,$05,$8A,$48,$20,$1E,$A9,$68,$AA,$60
B081_A257:
    .addr B081_A259             ; A257
B081_A259:
    .addr B081_A25B             ; A259
B081_A25B:
    .addr B081_A25D             ; A25B
B081_A25D:
    .addr RunPlayerDeathObject  ; A25D
    .byte $10,$08,$00,$00,$00,$00,$08,$FF,$FF,$FF,$FF,$FF,$FF,$FF
RunPlayerDeathObject:
; handler of object type $0A: IRQEnable = 0 when its animation ends (CheckAnimationEnding)
    JSR CheckAnimationEnding    ; A26D
    BNE B081_A27E               ; A270
    LDA #$00                    ; A272
    STA IRQEnable               ; A274
    JSR ClearObject             ; A276
    LDA #$45                    ; A279
    JSR SetStateMajor           ; A27B
B081_A27E:
    RTS                         ; A27E
B081_A27F:
; data region $10227F-$10227F (table): bank 081 $A27F: the low byte of the first word ($A281, animation-set group 0) of object type 11's table, which the type table word at $A017 points to. EVTCVTFun reads it by LDA ($02),Y at $E975 with Y = 0 and the high byte $A280 by LDA ($02),Y at $E97A with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A280 only as the second byte of this word); recordings read $A280, so the load before it read $A27F. Its own read flag is also the dummy read after the RTS at $A27E
    .addr B081_A281             ; A27F
B081_A281:
    .addr B081_A283             ; A281
B081_A283:
    .addr B081_A285             ; A283
B081_A285:
    .addr RunPauseMessage       ; A285
    .byte $10,$08,$00,$00,$00,$00,$09
; data region $10228E-$102294 (unused): bank 081 $A28E-$A294: frame list entries 1-7 ($FF,$09,$FF,$09,$FF,$09,$FF) of the pause message's action record $A285 (object type $0B, 16 ticks per entry); the message runs (EVTActFun/EVTRunFun) only while PauseState is $FF, until its handler $A295 sees frame 9 shown and stores $80 (HandlePause $E8E7 then loops on DrawObjects only), and in the frame after Start clears PauseState, when the handler frees it ($A299); it is spawned in slot 1-2 ($BF1A), so the header slot (NMIFlag bit 3, cleared each frame at $F9AC) can only be taken first by slot 0-1 objects, and the tick never reaches 16 to read entry 1
    .byte $FF,$09,$FF,$09,$FF,$09,$FF
RunPauseMessage:
; handler of object type $0B: while paused ($3F) keeps its display position at Y $80, X $78; when not paused frees itself
    LDA PauseState              ; A295
    BNE B081_A29D               ; A297
    JSR ClearObject             ; A299
    RTS                         ; A29C
B081_A29D:
    LDA #$80                    ; A29D
    STA ObjMoveMask,X           ; A29F
    LDA #$80                    ; A2A2
    STA ObjDispY,X              ; A2A4
    LDA #$78                    ; A2A7
    STA ObjDispX,X              ; A2A9
    LDA ObjFrame,X              ; A2AC
    CMP #$FF                    ; A2AF
    BEQ B081_A2B7               ; A2B1
    LDA #$80                    ; A2B3
    STA PauseState              ; A2B5
B081_A2B7:
    RTS                         ; A2B7
B081_A2B8:
    RTS                         ; A2B8
MoveTitleCursorRight:
; title cursor $0570 + 1 (up to 2): ClearObject, SpawnTitleCursor
    LDA TitleCursor             ; A2B9
    CMP #$02                    ; A2BC
    BEQ B081_A2B8               ; A2BE
    INC TitleCursor             ; A2C0
    JSR ClearObject             ; A2C3
    JSR SpawnTitleCursor        ; A2C6
    RTS                         ; A2C9
B081_A2CA:
    RTS                         ; A2CA
MoveTitleCursorLeft:
; title cursor $0570 - 1 unless already 0: ClearObject, SpawnTitleCursor (Left on the title screen)
    LDA TitleCursor             ; A2CB
    BEQ B081_A2CA               ; A2CE
    DEC TitleCursor             ; A2D0
    JSR ClearObject             ; A2D3
    JSR SpawnTitleCursor        ; A2D6
    RTS                         ; A2D9
B081_A2DA:
; data region $1022DA-$1022DA (table): first byte of a data block right after an RTS: the base of the table that the instruction at file $1022FF reads; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .byte $24,$2C,$34,$5C,$64,$6C,$94,$9C,$A4,$CC,$D4,$DC
TryFireShot:
; SpawnPlayerShot unless the X of object X is within 4 pixels of a barrier column ($A2DA) whose level $0703+n is not 0
    LDA ObjXLo,X                ; A2E6
    STA TestX                   ; A2E9
    LDA #$04                    ; A2EC
    STA TestHalfWidth           ; A2EE
    LDA #$00                    ; A2F1
    STA BarrierIndex            ; A2F3
    LDA #$00                    ; A2F6
    STA OverlapFlag             ; A2F8
B081_A2FB:
    LDA BarrierIndex            ; A2FB
    TAY                         ; A2FE
    LDA B081_A2DA,Y             ; A2FF
    STA TargetX                 ; A302
    LDA BarrierIndex            ; A305
    TAY                         ; A308
    LDA BarrierLevel,Y          ; A309
    BEQ B081_A311               ; A30C
    JSR CheckNearBarrierColumn  ; A30E
B081_A311:
    INC BarrierIndex            ; A311
    LDA BarrierIndex            ; A314
    CMP #$0C                    ; A317
    BCS B081_A31E               ; A319
    JMP B081_A2FB               ; A31B
B081_A31E:
    LDA OverlapFlag             ; A31E
    BNE B081_A326               ; A321
    JSR SpawnPlayerShot         ; A323
B081_A326:
    RTS                         ; A326
CheckNearBarrierColumn:
; $059B = 1 when |$0595 - $0599| is below $0596
    LDA TestX                   ; A327
    CMP TargetX                 ; A32A
    BCC B081_A341               ; A32D
    LDA TestX                   ; A32F
    SEC                         ; A332
    SBC TargetX                 ; A333
    CMP TestHalfWidth           ; A336
    BCS B081_A355               ; A339
    LDA #$01                    ; A33B
    STA OverlapFlag             ; A33D
    RTS                         ; A340
B081_A341:
    LDA TestX                   ; A341
    SEC                         ; A344
    SBC TargetX                 ; A345
    EOR #$FF                    ; A348
    CMP TestHalfWidth           ; A34A
    BCS B081_A355               ; A34D
    LDA #$01                    ; A34F
    STA OverlapFlag             ; A351
    RTS                         ; A354
B081_A355:
    RTS                         ; A355
B081_A356:
    RTS                         ; A356
SpawnPlayerShot:
; while shots on screen $0588 < the limit $0589: sound $16, $0588 + 1, shot type 5 or 6 (by $058A) at the X of object X, 8 above it, in slots 5-7
    LDA ShotsOnScreen           ; A357
    CMP ShotLimit               ; A35A
    BCS B081_A356               ; A35D
    LDA #$16                    ; A35F
    STA SndRequest              ; A361
    INC ShotsOnScreen           ; A364
    LDY ShotType                ; A367
    LDA B081_A3CB,Y             ; A36A
    STA SpawnType               ; A36D
    LDA B081_A3CD,Y             ; A370
    STA SpawnHitClass           ; A373
    LDA #$00                    ; A376
    STA SpawnAction             ; A378
    LDA #$00                    ; A37B
    STA SpawnAnimSet            ; A37D
    LDA #$00                    ; A380
    STA SpawnAngle              ; A382
    LDA ObjXLo,X                ; A385
    STA SpawnX                  ; A388
    LDA ObjYLo,X                ; A38B
    SEC                         ; A38E
    SBC #$08                    ; A38F
    STA SpawnY                  ; A391
    LDA #$00                    ; A394
    STA SpawnYHi                ; A396
    STA SpawnXHi                ; A399
    LDA #$00                    ; A39C
    STA SpawnFlags              ; A39E
    LDA #$FF                    ; A3A1
    STA SpawnHealth             ; A3A3
    LDA #$00                    ; A3A6
    STA SpawnDamage             ; A3A8
    LDA #$02                    ; A3AB
    STA SpawnProBank            ; A3AD
    LDA #$00                    ; A3B0
    STA SpawnFrameBank          ; A3B2
    LDA #$0A                    ; A3B5
    STA SpawnSpriteAttr         ; A3B7
    LDA #$00                    ; A3BA
    STA SpawnByte15             ; A3BC
    LDA #$42                    ; A3BF
    STA $04                     ; A3C1
    LDA #$0C                    ; A3C3
    STA $05                     ; A3C5
    JSR SpawnObjectSlots5to7    ; A3C7
    RTS                         ; A3CA
B081_A3CB:
; data region $1023CB-$1023CB (table): bank 081 $A3CB: entry 0 ($05, the shot object type for shot type 0) of the 2-entry table read by LDA $A3CB,Y at $A36A in SpawnPlayerShot with Y = ShotType $058A (0-1); the next line holds entry 1 and the second table. Its own read flag is also the dummy read after the RTS at $A3CA
    .byte $05
; data region $1023CC-$1023CE (table): bank 081 $A3CB/$A3CD: shot object type and $0C4A by shot type $058A (0-1; 1 after CollectShotTypeItem at $A541), read by SpawnPlayerShot ($A357)
    .byte $06
B081_A3CD:
    .byte $01,$02
CheckShotHitsFormation:
; shot X against every creature with state 2 or more (positions $AF56 + formation offset $0590/$0591) until one is hit ($05A1)
    LDA ObjXLo,X                ; A3CF
    STA TestX                   ; A3D2
    LDA ObjYLo,X                ; A3D5
    STA TestY                   ; A3D8
    LDA ObjHitRight,X           ; A3DB
    CLC                         ; A3DE
    ADC #$04                    ; A3DF
    STA TestHalfWidth           ; A3E1
    LDA ObjHitBottom,X          ; A3E4
    CLC                         ; A3E7
    ADC #$04                    ; A3E8
    STA TestHalfHeight          ; A3EA
    LDA #$00                    ; A3ED
    STA CurCreature             ; A3EF
    STA HitFound                ; A3F2
B081_A3F5:
    LDA CurCreature             ; A3F5
    ASL A                       ; A3F8
    TAY                         ; A3F9
    LDA B081_AF56,Y             ; A3FA
    CLC                         ; A3FD
    ADC FormationX              ; A3FE
    STA TargetX                 ; A401
    LDA B081_AF57,Y             ; A404
    CLC                         ; A407
    ADC FormationY              ; A408
    STA TargetY                 ; A40B
    LDA CurCreature             ; A40E
    ASL A                       ; A411
    ASL A                       ; A412
    ASL A                       ; A413
    TAY                         ; A414
    LDA CreatureState,Y         ; A415
    CMP #$02                    ; A418
    BCC B081_A41F               ; A41A
    JSR CheckShotHitsCreature   ; A41C
B081_A41F:
    INC CurCreature             ; A41F
    LDA CurCreature             ; A422
    CMP #$20                    ; A425
    BCS B081_A431               ; A427
    LDA HitFound                ; A429
    BNE B081_A431               ; A42C
    JMP B081_A3F5               ; A42E
B081_A431:
    RTS                         ; A431
CheckShotHitsCreature:
; CheckOverlapX and CheckOverlapY; on a hit HitCreatureByKind and $05A1 = 1
    LDA #$00                    ; A432
    STA OverlapFlag             ; A434
    JSR CheckOverlapX           ; A437
    JSR CheckOverlapY           ; A43A
    LDA OverlapFlag             ; A43D
    BEQ B081_A44A               ; A440
    JSR HitCreatureByKind       ; A442
    LDA #$01                    ; A445
    STA HitFound                ; A447
B081_A44A:
    RTS                         ; A44A
B081_A44B:
    RTS                         ; A44B
CheckOverlapX:
; $059B = 1 when |$0595 - $0599| is below $0596
    LDA TestX                   ; A44C
    CMP TargetX                 ; A44F
    BCC B081_A466               ; A452
    LDA TestX                   ; A454
    SEC                         ; A457
    SBC TargetX                 ; A458
    CMP TestHalfWidth           ; A45B
    BCS B081_A44B               ; A45E
    LDA #$01                    ; A460
    STA OverlapFlag             ; A462
    RTS                         ; A465
B081_A466:
    LDA TestX                   ; A466
    SEC                         ; A469
    SBC TargetX                 ; A46A
    EOR #$FF                    ; A46D
    CMP TestHalfWidth           ; A46F
    BCS B081_A44B               ; A472
    LDA #$01                    ; A474
    STA OverlapFlag             ; A476
    RTS                         ; A479
B081_A47A:
    RTS                         ; A47A
CheckOverlapY:
; only if $059B is set: $059B = 1 again when |$0597 - $059A| is below $0598
    LDA OverlapFlag             ; A47B
    BEQ B081_A47A               ; A47E
    LDA #$00                    ; A480
    STA OverlapFlag             ; A482
    LDA TestY                   ; A485
    CMP TargetY                 ; A488
    BCC B081_A49F               ; A48B
    LDA TestY                   ; A48D
    SEC                         ; A490
    SBC TargetY                 ; A491
    CMP TestHalfHeight          ; A494
    BCS B081_A47A               ; A497
    LDA #$01                    ; A499
    STA OverlapFlag             ; A49B
    RTS                         ; A49E
B081_A49F:
    LDA TestY                   ; A49F
    SEC                         ; A4A2
    SBC TargetY                 ; A4A3
    EOR #$FF                    ; A4A6
    CMP TestHalfHeight          ; A4A8
    BCS B081_A47A               ; A4AB
    LDA #$01                    ; A4AD
    STA OverlapFlag             ; A4AF
    RTS                         ; A4B2
HitCreatureByKind:
; jumps through the table after JumpTableA by the kind of creature $0572 ($0601 & $0F)
    LDA CurCreature             ; A4B3
    ASL A                       ; A4B6
    ASL A                       ; A4B7
    ASL A                       ; A4B8
    TAY                         ; A4B9
    LDA CreatureKind,Y          ; A4BA
    AND #$0F                    ; A4BD
    JSR JumpTableA              ; A4BF
; data region $1024C2-$1024C3 (unused): bank 081 $A4C2: entry 0 (HitCreatureKind0, an RTS) of the jump table of HitCreatureByKind ($A4BF, index CreatureKind AND $0F); it runs only for creatures with CreatureState >= 2 ($A418), and states 2-4 carry kinds 1-8: state 2 from PutAllCreaturesInFormation with the level kinds (all 1-4, LoadFormationKinds $B0F0) or back from state 3 ($B240), state 3 set only on state-2 creatures ($B383/$B3A7), state 4 with an item kind 5-8 ($B3C8 skips 0, $B3D6); kind 0 is stored only for state-0 creatures ($B805) and kind 9 only with state 1 ($A566)
    .word HitCreatureKind0      ; A4C2
; data region $1024C4-$1024C5 (table): bank 081 $A4C2: jump table of HitCreatureByKind ($A4B3), entries 1-8 (kinds of creatures in states 2-4 tested by CheckShotHitsFormation: formation kinds 1-4, items 5-8)
    .word ScoreCreatureKind1    ; A4C4
    .word ScoreCreatureKind2    ; A4C6
    .word ScoreCreatureKind3    ; A4C8
; data region $1024CA-$1024D3 (table): bank 081 $A4C2: jump table of HitCreatureByKind ($A4B3), entries 1-8 (kinds of creatures in states 2-4 tested by CheckShotHitsFormation: formation kinds 1-4, items 5-8)
    .word ScoreCreatureKind4    ; A4CA
    .word CollectExtraShotItem  ; A4CC
    .word CollectBarrierItem    ; A4CE
    .word CollectShotTypeItem   ; A4D0
    .word CollectFreezeItem     ; A4D2
HitCreatureKind0:
; RTS only; kind 0 entry of HitCreatureByKind
    RTS                         ; A4D4
ScoreCreatureKind1:
; sound $11, ShootCreature, AddScoreAndDraw with 20
    LDA #$11                    ; A4D5
    STA SndRequest              ; A4D7
    JSR ShootCreature           ; A4DA
    LDA #$14                    ; A4DD
    STA ScoreAdd                ; A4DF
    JSR AddScoreAndDraw         ; A4E2
    RTS                         ; A4E5
ScoreCreatureKind2:
; sound $11, ShootCreature, AddScoreAndDraw with 15
    LDA #$11                    ; A4E6
    STA SndRequest              ; A4E8
    JSR ShootCreature           ; A4EB
    LDA #$0F                    ; A4EE
    STA ScoreAdd                ; A4F0
    JSR AddScoreAndDraw         ; A4F3
    RTS                         ; A4F6
ScoreCreatureKind3:
; sound $11, ShootCreature, AddScoreAndDraw with 10
    LDA #$11                    ; A4F7
    STA SndRequest              ; A4F9
    JSR ShootCreature           ; A4FC
    LDA #$0A                    ; A4FF
    STA ScoreAdd                ; A501
    JSR AddScoreAndDraw         ; A504
    RTS                         ; A507
ScoreCreatureKind4:
; sound $11, ShootCreature, AddScoreAndDraw with 50
    LDA #$11                    ; A508
    STA SndRequest              ; A50A
    JSR ShootCreature           ; A50D
    LDA #$32                    ; A510
    STA ScoreAdd                ; A512
    JSR AddScoreAndDraw         ; A515
    RTS                         ; A518
CollectExtraShotItem:
; sound $12, shot limit $0589 + 1 (up to 4), RemoveCreature
    LDA #$12                    ; A519
    STA SndRequest              ; A51B
    LDA ShotLimit               ; A51E
    CMP #$04                    ; A521
    BCS B081_A528               ; A523
    INC ShotLimit               ; A525
B081_A528:
    JSR RemoveCreature          ; A528
    RTS                         ; A52B
CollectBarrierItem:
; sound $12, RemoveCreature, RepairBarriers
    LDA #$12                    ; A52C
    STA SndRequest              ; A52E
    JSR RemoveCreature          ; A531
    TXA                         ; A534
    PHA                         ; A535
    JSR RepairBarriers          ; A536
    PLA                         ; A539
    TAX                         ; A53A
    RTS                         ; A53B
CollectShotTypeItem:
; sound $12, shot type $058A = 1, RemoveCreature
    LDA #$12                    ; A53C
    STA SndRequest              ; A53E
    LDA #$01                    ; A541
    STA ShotType                ; A543
    JSR RemoveCreature          ; A546
    RTS                         ; A549
CollectFreezeItem:
; sound $12, freeze timer $05A7 = $A0, RemoveCreature
    LDA #$12                    ; A54A
    STA SndRequest              ; A54C
    LDA #$A0                    ; A54F
    STA FreezeTimer             ; A551
    JSR RemoveCreature          ; A554
    RTS                         ; A557
ShootCreature:
; creature $0572 gets state 1 and a hit animation (frames $17-$1B), DrawCreature; the shot (object X) is freed and $0588 - 1
    LDA CurCreature             ; A558
    ASL A                       ; A55B
    ASL A                       ; A55C
    ASL A                       ; A55D
    TAY                         ; A55E
    LDA #$01                    ; A55F
    STA CreatureState,Y         ; A561
    LDA #$09                    ; A564
    STA CreatureKind,Y          ; A566
    LDA #$00                    ; A569
    STA CreatureTick,Y          ; A56B
    LDA #$06                    ; A56E
    STA CreatureTickLen,Y       ; A570
    LDA #$17                    ; A573
    STA CreatureFrame,Y         ; A575
    LDA #$1B                    ; A578
    STA CreatureLastFrame,Y     ; A57A
    TXA                         ; A57D
    PHA                         ; A57E
    JSR DrawCreature            ; A57F
    PLA                         ; A582
    TAX                         ; A583
    JSR ClearObject             ; A584
    DEC ShotsOnScreen           ; A587
    RTS                         ; A58A
RemoveCreature:
; creature $0572 state 0, EraseCreature; the shot (object X) is freed and $0588 - 1
    LDA CurCreature             ; A58B
    ASL A                       ; A58E
    ASL A                       ; A58F
    ASL A                       ; A590
    TAY                         ; A591
    LDA #$00                    ; A592
    STA CreatureState,Y         ; A594
    TXA                         ; A597
    PHA                         ; A598
    JSR EraseCreature           ; A599
    PLA                         ; A59C
    TAX                         ; A59D
    JSR ClearObject             ; A59E
    DEC ShotsOnScreen           ; A5A1
    RTS                         ; A5A4
RepairBarriers:
; each of the 12 barrier levels $0703+n below 6 goes up one, DrawBarrier
    LDA #$00                    ; A5A5
    STA BarrierIndex            ; A5A7
B081_A5AA:
    LDA BarrierIndex            ; A5AA
    TAY                         ; A5AD
    LDA BarrierLevel,Y          ; A5AE
    CMP #$06                    ; A5B1
    BCS B081_A5BE               ; A5B3
    CLC                         ; A5B5
    ADC #$01                    ; A5B6
    STA BarrierLevel,Y          ; A5B8
    JSR DrawBarrier             ; A5BB
B081_A5BE:
    INC BarrierIndex            ; A5BE
    LDA BarrierIndex            ; A5C1
    CMP #$0C                    ; A5C4
    BCS B081_A5CB               ; A5C6
    JMP B081_A5AA               ; A5C8
B081_A5CB:
    RTS                         ; A5CB
DrawBarrier:
; barrier $0700: 1x3 tile block for its level (tables at $B0AE) at the PPU offset from $B096
    LDA BarrierIndex            ; A5CC
    ASL A                       ; A5CF
    TAY                         ; A5D0
    LDA B081_B0AE,Y             ; A5D1
    STA $00                     ; A5D4
    LDA B081_B0AE+1,Y           ; A5D6
    STA $01                     ; A5D9
    LDY BarrierIndex            ; A5DB
    LDA BarrierLevel,Y          ; A5DE
    ASL A                       ; A5E1
    TAY                         ; A5E2
    LDA ($00),Y                 ; A5E3
    STA BlockSrcLo              ; A5E5
    INY                         ; A5E8
    LDA ($00),Y                 ; A5E9
    STA BlockSrcHi              ; A5EB
    LDA BarrierIndex            ; A5EE
    ASL A                       ; A5F1
    TAY                         ; A5F2
    LDA B081_B096,Y             ; A5F3
    STA BlockPpuLo              ; A5F6
    LDA B081_B097,Y             ; A5F9
    STA BlockPpuHi              ; A5FC
    LDA #$01                    ; A5FF
    STA BlockWidth              ; A601
    LDA #$03                    ; A604
    STA BlockHeight             ; A606
    JSR QueueTileBlock          ; A609
    RTS                         ; A60C
B081_A60D:
    RTS                         ; A60D
CheckDropHitsBarriers:
; object X at Y $B0 or below: against the 12 barriers (hit boxes by level from the tables at $AFD6) until one is hit
    LDA ObjYLo,X                ; A60E
    CMP #$B0                    ; A611
    BCC B081_A60D               ; A613
    LDA ObjXLo,X                ; A615
    STA TestX                   ; A618
    LDA ObjYLo,X                ; A61B
    STA TestY                   ; A61E
    LDA ObjHitRight,X           ; A621
    CLC                         ; A624
    ADC #$01                    ; A625
    STA TestHalfWidth           ; A627
    LDA ObjHitBottom,X          ; A62A
    CLC                         ; A62D
    ADC #$02                    ; A62E
    STA TestHalfHeight          ; A630
    LDA #$00                    ; A633
    STA BarrierIndex            ; A635
    STA HitFound                ; A638
B081_A63B:
    LDA BarrierIndex            ; A63B
    ASL A                       ; A63E
    TAY                         ; A63F
    LDA B081_AFD6,Y             ; A640
    STA $00                     ; A643
    LDA B081_AFD6+1,Y           ; A645
    STA $01                     ; A648
    LDA BarrierIndex            ; A64A
    TAY                         ; A64D
    LDA BarrierLevel,Y          ; A64E
    ASL A                       ; A651
    TAY                         ; A652
    LDA ($00),Y                 ; A653
    STA TargetX                 ; A655
    INY                         ; A658
    LDA ($00),Y                 ; A659
    STA TargetY                 ; A65B
    LDA BarrierIndex            ; A65E
    TAY                         ; A661
    LDA BarrierLevel,Y          ; A662
    BEQ B081_A66A               ; A665
    JSR CheckDropHitsBarrier    ; A667
B081_A66A:
    INC BarrierIndex            ; A66A
    LDA BarrierIndex            ; A66D
    CMP #$0C                    ; A670
    BCS B081_A67C               ; A672
    LDA HitFound                ; A674
    BNE B081_A67C               ; A677
    JMP B081_A63B               ; A679
B081_A67C:
    RTS                         ; A67C
CheckDropHitsBarrier:
; CheckOverlapX and CheckOverlapY; on a hit DamageBarrier and $05A1 = 1
    LDA #$00                    ; A67D
    STA OverlapFlag             ; A67F
    JSR CheckOverlapX           ; A682
    JSR CheckOverlapY           ; A685
    LDA OverlapFlag             ; A688
    BEQ B081_A695               ; A68B
    JSR DamageBarrier           ; A68D
    LDA #$01                    ; A690
    STA HitFound                ; A692
B081_A695:
    RTS                         ; A695
DamageBarrier:
; barrier $0700 level - 1, its tiles redrawn, object X freed
    LDA BarrierIndex            ; A696
    ASL A                       ; A699
    TAY                         ; A69A
    LDA B081_B0AE,Y             ; A69B
    STA $00                     ; A69E
    LDA B081_B0AE+1,Y           ; A6A0
    STA $01                     ; A6A3
    LDY BarrierIndex            ; A6A5
    LDA BarrierLevel,Y          ; A6A8
    SEC                         ; A6AB
    SBC #$01                    ; A6AC
    STA BarrierLevel,Y          ; A6AE
    ASL A                       ; A6B1
    TAY                         ; A6B2
    LDA ($00),Y                 ; A6B3
    STA BlockSrcLo              ; A6B5
    INY                         ; A6B8
    LDA ($00),Y                 ; A6B9
    STA BlockSrcHi              ; A6BB
    LDA BarrierIndex            ; A6BE
    ASL A                       ; A6C1
    TAY                         ; A6C2
    LDA B081_B096,Y             ; A6C3
    STA BlockPpuLo              ; A6C6
    LDA B081_B097,Y             ; A6C9
    STA BlockPpuHi              ; A6CC
    LDA #$01                    ; A6CF
    STA BlockWidth              ; A6D1
    LDA #$03                    ; A6D4
    STA BlockHeight             ; A6D6
    TXA                         ; A6D9
    PHA                         ; A6DA
    JSR QueueTileBlock          ; A6DB
    PLA                         ; A6DE
    TAX                         ; A6DF
    JSR ClearObject             ; A6E0
    RTS                         ; A6E3
B081_A6E4:
    RTS                         ; A6E4
CheckBigDropHitsBarriers:
; object type 8 at Y $B0 or below: as CheckDropHitsBarriers, but a hit goes to DamageBarrierGroup
    LDA ObjYLo,X                ; A6E5
    CMP #$B0                    ; A6E8
    BCC B081_A6E4               ; A6EA
    LDA ObjXLo,X                ; A6EC
    STA TestX                   ; A6EF
    LDA ObjYLo,X                ; A6F2
    STA TestY                   ; A6F5
    LDA ObjHitRight,X           ; A6F8
    CLC                         ; A6FB
    ADC #$01                    ; A6FC
    STA TestHalfWidth           ; A6FE
    LDA ObjHitBottom,X          ; A701
    CLC                         ; A704
    ADC #$02                    ; A705
    STA TestHalfHeight          ; A707
    LDA #$00                    ; A70A
    STA BarrierIndex            ; A70C
    STA HitFound                ; A70F
B081_A712:
    LDA BarrierIndex            ; A712
    ASL A                       ; A715
    TAY                         ; A716
    LDA B081_AFD6,Y             ; A717
    STA $00                     ; A71A
    LDA B081_AFD6+1,Y           ; A71C
    STA $01                     ; A71F
    LDA BarrierIndex            ; A721
    TAY                         ; A724
    LDA BarrierLevel,Y          ; A725
    ASL A                       ; A728
    TAY                         ; A729
    LDA ($00),Y                 ; A72A
    STA TargetX                 ; A72C
    INY                         ; A72F
    LDA ($00),Y                 ; A730
    STA TargetY                 ; A732
    LDA BarrierIndex            ; A735
    TAY                         ; A738
    LDA BarrierLevel,Y          ; A739
    BEQ B081_A741               ; A73C
    JSR CheckBigDropHitsBarrier ; A73E
B081_A741:
    INC BarrierIndex            ; A741
    LDA BarrierIndex            ; A744
    CMP #$0C                    ; A747
    BCS B081_A753               ; A749
    LDA HitFound                ; A74B
    BNE B081_A753               ; A74E
    JMP B081_A712               ; A750
B081_A753:
    RTS                         ; A753
CheckBigDropHitsBarrier:
; CheckOverlapX and CheckOverlapY; on a hit DamageBarrierGroup and $05A1 = 1
    LDA #$00                    ; A754
    STA OverlapFlag             ; A756
    JSR CheckOverlapX           ; A759
    JSR CheckOverlapY           ; A75C
    LDA OverlapFlag             ; A75F
    BEQ B081_A76C               ; A762
    JSR DamageBarrierGroup      ; A764
    LDA #$01                    ; A767
    STA HitFound                ; A769
B081_A76C:
    RTS                         ; A76C
DamageBarrierGroup:
; frees object X, then by the barrier hit $0700 (jump table) damages its whole group of three barriers
    JSR ClearObject             ; A76D
    LDA BarrierIndex            ; A770
    AND #$0F                    ; A773
    JSR JumpTableA              ; A775
; data region $102778-$10278F (table): bank 081 $A778: jump table after JSR JumpTableA at $A775, 12 words indexed by barrier $0700 (0-11, CMP #$0C at $A747)
    .word DamageBarriers0To2    ; A778
    .word DamageBarriers0To2    ; A77A
    .word DamageBarriers0To2    ; A77C
    .word DamageBarriers3To5    ; A77E
    .word DamageBarriers3To5    ; A780
    .word DamageBarriers3To5    ; A782
    .word DamageBarriers6To8    ; A784
    .word DamageBarriers6To8    ; A786
    .word DamageBarriers6To8    ; A788
    .word DamageBarriers9To11   ; A78A
    .word DamageBarriers9To11   ; A78C
    .word DamageBarriers9To11   ; A78E
DamageBarriers0To2:
; jump-table entries 0-2 of DamageBarrierGroup: $0701 = 0, DamageThreeBarriers
; data region $102790-$1027D2 (code): bank 081 $A790: handlers of the $A778 jump table (damage the group of 3 barriers from $0701 = 0/3/6/9) and their loop at $A7B4, reached from the type 8 barrier check
    LDA #$00                    ; A790
    STA GroupBarrierIndex       ; A792
    JSR DamageThreeBarriers     ; A795
    RTS                         ; A798
DamageBarriers3To5:
; jump-table entries 3-5: $0701 = 3, DamageThreeBarriers
    LDA #$03                    ; A799
    STA GroupBarrierIndex       ; A79B
    JSR DamageThreeBarriers     ; A79E
    RTS                         ; A7A1
DamageBarriers6To8:
; jump-table entries 6-8: $0701 = 6, DamageThreeBarriers
    LDA #$06                    ; A7A2
    STA GroupBarrierIndex       ; A7A4
    JSR DamageThreeBarriers     ; A7A7
    RTS                         ; A7AA
DamageBarriers9To11:
; jump-table entries 9-11: $0701 = 9, DamageThreeBarriers
    LDA #$09                    ; A7AB
    STA GroupBarrierIndex       ; A7AD
    JSR DamageThreeBarriers     ; A7B0
    RTS                         ; A7B3
DamageThreeBarriers:
; three barriers from $0701 on: level - 1 unless already 0, tiles redrawn (as DamageBarrier)
    LDA #$00                    ; A7B4
    STA GroupBarrierCount       ; A7B6
B081_A7B9:
    LDA GroupBarrierIndex       ; A7B9
    TAY                         ; A7BC
    LDA BarrierLevel,Y          ; A7BD
    BEQ B081_A80C               ; A7C0
    LDA GroupBarrierIndex       ; A7C2
    ASL A                       ; A7C5
    TAY                         ; A7C6
    LDA B081_B0AE,Y             ; A7C7
    STA $00                     ; A7CA
    LDA B081_B0AE+1,Y           ; A7CC
    STA $01                     ; A7CF
    LDY GroupBarrierIndex       ; A7D1
    LDA BarrierLevel,Y          ; A7D4
    SEC                         ; A7D7
    SBC #$01                    ; A7D8
    STA BarrierLevel,Y          ; A7DA
    ASL A                       ; A7DD
    TAY                         ; A7DE
    LDA ($00),Y                 ; A7DF
    STA BlockSrcLo              ; A7E1
    INY                         ; A7E4
    LDA ($00),Y                 ; A7E5
    STA BlockSrcHi              ; A7E7
    LDA GroupBarrierIndex       ; A7EA
    ASL A                       ; A7ED
    TAY                         ; A7EE
    LDA B081_B096,Y             ; A7EF
    STA BlockPpuLo              ; A7F2
    LDA B081_B097,Y             ; A7F5
    STA BlockPpuHi              ; A7F8
    LDA #$01                    ; A7FB
    STA BlockWidth              ; A7FD
    LDA #$03                    ; A800
    STA BlockHeight             ; A802
; data region $102805-$10281C (code): bank 081 $A790: handlers of the $A778 jump table (damage the group of 3 barriers from $0701 = 0/3/6/9) and their loop at $A7B4, reached from the type 8 barrier check
    TXA                         ; A805
    PHA                         ; A806
    JSR QueueTileBlock          ; A807
    PLA                         ; A80A
    TAX                         ; A80B
B081_A80C:
    INC GroupBarrierCount       ; A80C
    INC GroupBarrierIndex       ; A80F
    LDA GroupBarrierCount       ; A812
    CMP #$03                    ; A815
    BCS B081_A81C               ; A817
    JMP B081_A7B9               ; A819
B081_A81C:
    RTS                         ; A81C
B081_A81D:
; data region $10281D-$10281D (table): first byte of a data block right after an RTS: the base of the table that the instruction at file $102862 reads; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .byte $00
B081_A81E:
    .byte $08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08
; data region $102829-$102830 (table): bank 081 $A81D: digit tile sources 0-9 (words), read by DrawLevelNumber ($B54C) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF) and by DrawLives
    .byte $0C,$08,$0E,$08,$10,$08,$12,$08
AddScoreAndDraw:
; score $05A4/$05A5 += $05A6, then its five digits (DivideKeepRemainder by 10000 ... 10) and a last digit queued as tiles at offset $86
    TXA                         ; A831
    PHA                         ; A832
    LDA Score                   ; A833
    CLC                         ; A836
    ADC ScoreAdd                ; A837
    STA Score                   ; A83A
    LDA Score+1                 ; A83D
    ADC #$00                    ; A840
    STA Score+1                 ; A842
    LDA Score                   ; A845
    STA DivDividend             ; A848
    LDA Score+1                 ; A84B
    STA DivDividend+1           ; A84E
    LDA #$10                    ; A851
    STA DivDivisor              ; A853
    LDA #$27                    ; A856
    STA DivDivisor+1            ; A858
    JSR DivideKeepRemainder     ; A85B
    LDA $00                     ; A85E
    ASL A                       ; A860
    TAY                         ; A861
    LDA B081_A81D,Y             ; A862
    STA BlockSrcLo              ; A865
    LDA B081_A81E,Y             ; A868
    STA BlockSrcHi              ; A86B
    LDA #$86                    ; A86E
    STA BlockPpuLo              ; A870
    LDA #$00                    ; A873
    STA BlockPpuHi              ; A875
    LDA #$01                    ; A878
    STA BlockWidth              ; A87A
    STA BlockHeight             ; A87D
    JSR QueueTileBlock          ; A880
    LDA #$E8                    ; A883
    STA DivDivisor              ; A885
    LDA #$03                    ; A888
    STA DivDivisor+1            ; A88A
    JSR DivideKeepRemainder     ; A88D
    LDA $00                     ; A890
    ASL A                       ; A892
    TAY                         ; A893
    LDA B081_A81D,Y             ; A894
    STA BlockSrcLo              ; A897
    LDA B081_A81E,Y             ; A89A
    STA BlockSrcHi              ; A89D
    LDA BlockPpuLo              ; A8A0
    CLC                         ; A8A3
    ADC #$02                    ; A8A4
    STA BlockPpuLo              ; A8A6
    JSR QueueTileBlock          ; A8A9
    LDA #$64                    ; A8AC
    STA DivDivisor              ; A8AE
    LDA #$00                    ; A8B1
    STA DivDivisor+1            ; A8B3
    JSR DivideKeepRemainder     ; A8B6
    LDA $00                     ; A8B9
    ASL A                       ; A8BB
    TAY                         ; A8BC
    LDA B081_A81D,Y             ; A8BD
    STA BlockSrcLo              ; A8C0
    LDA B081_A81E,Y             ; A8C3
    STA BlockSrcHi              ; A8C6
    LDA BlockPpuLo              ; A8C9
    CLC                         ; A8CC
    ADC #$02                    ; A8CD
    STA BlockPpuLo              ; A8CF
    JSR QueueTileBlock          ; A8D2
    LDA #$0A                    ; A8D5
    STA DivDivisor              ; A8D7
    LDA #$00                    ; A8DA
    STA DivDivisor+1            ; A8DC
    JSR DivideKeepRemainder     ; A8DF
    LDA $00                     ; A8E2
    ASL A                       ; A8E4
    TAY                         ; A8E5
    LDA B081_A81D,Y             ; A8E6
    STA BlockSrcLo              ; A8E9
    LDA B081_A81E,Y             ; A8EC
    STA BlockSrcHi              ; A8EF
    LDA BlockPpuLo              ; A8F2
    CLC                         ; A8F5
    ADC #$02                    ; A8F6
    STA BlockPpuLo              ; A8F8
    JSR QueueTileBlock          ; A8FB
    LDA DivDividend             ; A8FE
    ASL A                       ; A901
    TAY                         ; A902
    LDA B081_A81D,Y             ; A903
    STA BlockSrcLo              ; A906
    LDA B081_A81E,Y             ; A909
    STA BlockSrcHi              ; A90C
    LDA BlockPpuLo              ; A90F
    CLC                         ; A912
    ADC #$02                    ; A913
    STA BlockPpuLo              ; A915
    JSR QueueTileBlock          ; A918
    PLA                         ; A91B
    TAX                         ; A91C
    RTS                         ; A91D
; data region $10291E-$10291E (unused): bank 081 $A91E: the opcode of JSR $A925 that begins the routine at $A91E (JSR $A925 / JSR $B573 / RTS), which the next line identifies: its only caller is JSR $A91E at $A251 in the handler $A20A of object type 9, a type spawned only by the uncalled routine $B4C4, so the handler never runs. No other operand or pointer in banks 080-08F gives $A91E (the byte pair $1E $A9 at $E000 of bank 08F is the bank's first byte and the opcode of the never-run LDA #$FF at $E001, not a pointer). Its only read flag is the dummy read after the RTS at $A91D
    .byte $20
; data region $10291F-$10293C (unused): code: routine $A91E (from its second byte), which adds a life: JSR $A925 (the lives counter $05A2, LivesOnes, wraps at 10 into $05A3) and JSR $B573, which redraws it (seen in the emulator with $B4C4 patched in: shooting the saucer raised the lives from 3 to 4); its only caller is the JSR $A91E in the type-9 object handler $A20A, which never runs (no other JSR/JMP operand, pointer or immediate pair for $A91E/$A925 in banks 080-08F)
    .byte $25,$A9,$20,$73,$B5,$60,$EE,$A2,$05,$AD,$A2,$05,$C9,$0A,$B0,$01
    .byte $60,$AD,$A2,$05,$38,$E9,$0A,$8D,$A2,$05,$EE,$A3,$05,$60
SpawnPlayerDeathObject:
; object type $0A at the X/Y of object X in slot 0
    LDA #$0A                    ; A93D
    STA SpawnType               ; A93F
    LDA #$00                    ; A942
    STA SpawnHitClass           ; A944
    LDA #$00                    ; A947
    STA SpawnAction             ; A949
    LDA #$00                    ; A94C
    STA SpawnAnimSet            ; A94E
    LDA #$00                    ; A951
    STA SpawnAngle              ; A953
    LDA ObjXLo,X                ; A956
    STA SpawnX                  ; A959
    LDA ObjYLo,X                ; A95C
    STA SpawnY                  ; A95F
    LDA #$00                    ; A962
    STA SpawnYHi                ; A964
    STA SpawnXHi                ; A967
    LDA #$00                    ; A96A
    STA SpawnFlags              ; A96C
    LDA #$FF                    ; A96F
    STA SpawnHealth             ; A971
    LDA #$00                    ; A974
    STA SpawnDamage             ; A976
    LDA #$02                    ; A979
    STA SpawnProBank            ; A97B
    LDA #$00                    ; A97E
    STA SpawnFrameBank          ; A980
    LDA #$0A                    ; A983
    STA SpawnSpriteAttr         ; A985
    LDA #$00                    ; A988
    STA SpawnByte15             ; A98A
    LDA #$42                    ; A98D
    STA $04                     ; A98F
    LDA #$0C                    ; A991
    STA $05                     ; A993
    JSR SpawnObjectSlot0        ; A995
    RTS                         ; A998
DispatchGameState:
; called by StateMajor4 ($C481): JumpTableA on the low nibble of StateMajor to State40-State49
    LDA StateMajor              ; A999
    AND #$0F                    ; A99B
    JSR JumpTableA              ; A99D
    .word State40               ; A9A0
    .word State41               ; A9A2
    .word State42               ; A9A4
    .word State43               ; A9A6
    .word State44               ; A9A8
    .word State45               ; A9AA
    .word State46               ; A9AC
    .word State47               ; A9AE
    .word State48               ; A9B0
    .word State49               ; A9B2
State40:
    JSR InitGameVariables       ; A9B4
    LDA #$41                    ; A9B7
    JSR SetStateMajor           ; A9B9
    RTS                         ; A9BC
State41:
    LDA #$00                    ; A9BD
    STA SndRequest              ; A9BF
    LDA #$88                    ; A9C2
    STA PPUCTRL_Shadow          ; A9C4
    LDA PPUMASK_Shadow          ; A9C6
    ORA #$1E                    ; A9C8
    STA PPUMASK_Shadow          ; A9CA
    LDA #$40                    ; A9CC
    STA Reg2010_Shadow          ; A9CE
    LDA #$00                    ; A9D0
    STA CameraY                 ; A9D2
    STA CameraY+1               ; A9D4
    STA CameraX                 ; A9D6
    STA CameraX+1               ; A9D8
    LDA #$00                    ; A9DA
    STA StageStartNametable     ; A9DC
    LDA #$00                    ; A9DE
    STA StageStartScrollY       ; A9E0
    STA StageStartScrollX       ; A9E2
    LDA #$00                    ; A9E4
    STA StageNumber             ; A9E6
    JSR LoadStage               ; A9E8
    JSR SpawnTitleCursor        ; A9EB
    LDA #$00                    ; A9EE
    STA LivesTens               ; A9F0
    STA Score                   ; A9F3
    STA Score+1                 ; A9F6
    LDA #$03                    ; A9F9
    STA LivesOnes               ; A9FB
    LDA #$01                    ; A9FE
    STA LevelNumber             ; AA00
    LDA #$42                    ; AA03
    JSR SetStateMajor           ; AA05
    RTS                         ; AA08
State42:
    INC ScreenTimer             ; AA09
    LDA ScreenTimer             ; AA0C
    CMP #$FF                    ; AA0F
    BNE B081_AA23               ; AA11
    LDA #$00                    ; AA13
    STA ScreenTimer             ; AA15
    STA InfoScreenKind          ; AA18
    JSR ClearAllObjects         ; AA1B
    LDA #$46                    ; AA1E
    JSR SetStateMajor           ; AA20
B081_AA23:
    RTS                         ; AA23
State43:
    LDA #$00                    ; AA24
    STA SndRequest              ; AA26
    JSR InitLevelVariables      ; AA29
    LDA #$88                    ; AA2C
    STA PPUCTRL_Shadow          ; AA2E
    LDA PPUMASK_Shadow          ; AA30
    ORA #$1E                    ; AA32
    STA PPUMASK_Shadow          ; AA34
    LDA #$00                    ; AA36
    STA CameraY                 ; AA38
    STA CameraY+1               ; AA3A
    STA CameraX                 ; AA3C
    STA CameraX+1               ; AA3E
    LDA #$00                    ; AA40
    STA StageStartNametable     ; AA42
    LDA #$00                    ; AA44
    STA StageStartScrollY       ; AA46
    STA StageStartScrollX       ; AA48
    JSR SetLevelStage           ; AA4A
    JSR LoadStage               ; AA4D
    JSR SetLevelBackdrop        ; AA50
    JSR LoadFormationKinds      ; AA53
    JSR DrawLevelNumber         ; AA56
    JSR DrawLives               ; AA59
    JSR DrawScore               ; AA5C
    JSR SetFormationVramOffset  ; AA5F
    JSR SetFormationYOffset     ; AA62
    JSR DrawFormation           ; AA65
    LDA #$00                    ; AA68
    STA FormationScrollX        ; AA6A
    LDA #$00                    ; AA6D
    STA FormationDir            ; AA6F
    LDA #$01                    ; AA72
    STA IRQEnable               ; AA74
    LDA #$25                    ; AA76
    STA PortC000Val             ; AA78
    LDA #$00                    ; AA7A
    STA FreezeTimer             ; AA7C
    LDA PPUCTRL_Shadow          ; AA7F
    AND #$FC                    ; AA81
    ORA #$00                    ; AA83
    STA IrqPPUCTRL              ; AA85
    STA SplitPpuCtrl            ; AA87
    JSR SpawnPlayer             ; AA8A
    JSR SpawnObjectType4        ; AA8D
    LDA #$20                    ; AA90
    STA StartDelay              ; AA92
    LDA #$44                    ; AA95
    JSR SetStateMajor           ; AA97
    RTS                         ; AA9A
State44:
    JSR MoveFormation           ; AA9B
    JSR CheckFormationEdges     ; AA9E
    JSR CheckLowestRowCleared   ; AAA1
    JSR CountDownFreeze         ; AAA4
    JSR MoveFormationDown       ; AAA7
    JSR AnimateRandomCreature   ; AAAA
    JSR UpdateFormationCreatures; AAAD
    JSR UpdateFormationFire     ; AAB0
    JSR CheckFormationCleared   ; AAB3
    JSR HandlePause             ; AAB6
    RTS                         ; AAB9
State45:
    JSR ClearAllObjects         ; AABA
    LDA #$FE                    ; AABD
    STA SndRequest              ; AABF
    LDA #$00                    ; AAC2
    STA IRQEnable               ; AAC4
    JSR LoseLife                ; AAC6
    RTS                         ; AAC9
State46:
    LDA #$00                    ; AACA
    STA SndRequest              ; AACC
    LDA #$88                    ; AACF
    STA PPUCTRL_Shadow          ; AAD1
    LDA PPUMASK_Shadow          ; AAD3
    ORA #$1E                    ; AAD5
    STA PPUMASK_Shadow          ; AAD7
    LDA #$00                    ; AAD9
    STA CameraY                 ; AADB
    STA CameraY+1               ; AADD
    STA CameraX                 ; AADF
    STA CameraX+1               ; AAE1
    LDA #$00                    ; AAE3
    STA StageStartNametable     ; AAE5
    LDA #$00                    ; AAE7
    STA StageStartScrollY       ; AAE9
    STA StageStartScrollX       ; AAEB
    LDA #$05                    ; AAED
    STA StageNumber             ; AAEF
    JSR LoadStage               ; AAF1
    JSR DrawInfoScreenText      ; AAF4
    LDA #$47                    ; AAF7
    JSR SetStateMajor           ; AAF9
    RTS                         ; AAFC
State47:
    INC ScreenTimer             ; AAFD
    JSR RunInfoScreen           ; AB00
    RTS                         ; AB03
State48:
    LDA #$88                    ; AB04
    STA PPUCTRL_Shadow          ; AB06
    LDA PPUMASK_Shadow          ; AB08
    ORA #$1E                    ; AB0A
    STA PPUMASK_Shadow          ; AB0C
    LDA #$00                    ; AB0E
    STA CameraY                 ; AB10
    STA CameraY+1               ; AB12
    STA CameraX                 ; AB14
    STA CameraX+1               ; AB16
    LDA #$00                    ; AB18
    STA StageStartNametable     ; AB1A
    LDA #$00                    ; AB1C
    STA StageStartScrollY       ; AB1E
    LDA #$00                    ; AB20
    STA StageStartScrollX       ; AB22
    LDA #$04                    ; AB24
    STA StageNumber             ; AB26
    JSR LoadStage               ; AB28
    JSR DrawTopScoreTable       ; AB2B
    JSR DrawPlayerScoreOnTable  ; AB2E
    LDA #$49                    ; AB31
    JSR SetStateMajor           ; AB33
    RTS                         ; AB36
State49:
    INC ScreenTimer             ; AB37
    LDA ScreenTimer             ; AB3A
    CMP #$FF                    ; AB3D
    BNE B081_AB46               ; AB3F
    LDA #$41                    ; AB41
    JSR SetStateMajor           ; AB43
B081_AB46:
    RTS                         ; AB46
InitGameVariables:
; title cursor 0, level $057E = 1, lives $05A3/$05A2 = 0/3, InitTopScoreTable
    LDA #$00                    ; AB47
    STA TitleCursor             ; AB49
    STA ScreenTimer             ; AB4C
    LDA #$01                    ; AB4F
    STA LevelNumber             ; AB51
    LDA #$00                    ; AB54
    STA LivesTens               ; AB56
    LDA #$03                    ; AB59
    STA LivesOnes               ; AB5B
    JSR InitTopScoreTable       ; AB5E
    RTS                         ; AB61
B081_AB62:
    RTS                         ; AB62
InitTopScoreTable:
; 24 bytes (eight entries: score high, low, level) from $AB73 to $0720
    LDY #$00                    ; AB63
B081_AB65:
    LDA B081_AB73,Y             ; AB65
    STA TopScoreHi,Y            ; AB68
    INY                         ; AB6B
    CPY #$18                    ; AB6C
    BCS B081_AB62               ; AB6E
    JMP B081_AB65               ; AB70
B081_AB73:
    .byte $13,$88,$08,$0F,$A0,$07,$0B,$B8,$06,$09,$C4,$05,$07,$D0,$04,$05
    .byte $DC,$03,$03,$E8,$02,$01,$F4,$01
InitLevelVariables:
; clears the formation counters, shot limit 1, four rows $05AE, descent limit $05AC = $0B, travel $057B = $40; InitBarriers, PutAllCreaturesInFormation, SetFormationSpeed
    LDA #$00                    ; AB8B
    STA BlockQueueCount         ; AB8D
    STA TravelPixels            ; AB90
    STA FirstTurnDone           ; AB93
    STA AnimTick                ; AB96
    STA ShotsOnScreen           ; AB99
    STA Descent                 ; AB9C
    STA FormationXFrac          ; AB9F
    STA FormationY              ; ABA2
    STA FormationX              ; ABA5
    STA SaucerActive            ; ABA8
    STA FireTick                ; ABAB
    STA SaucerTickCount         ; ABAE
    STA SaucerFrameCount        ; ABB1
    STA MoveDownFlag            ; ABB4
    STA PassCount               ; ABB7
    STA ShotType                ; ABBA
    LDA #$01                    ; ABBD
    STA ShotLimit               ; ABBF
    LDA #$08                    ; ABC2
    STA RightEdgeColumn         ; ABC4
    STA LeftEdgeColumn          ; ABC7
    LDA #$04                    ; ABCA
    STA RowsLeft                ; ABCC
    LDA #$0B                    ; ABCF
    STA DescentLimit            ; ABD1
    LDA #$40                    ; ABD4
    STA TravelLimit             ; ABD6
    JSR InitBarriers            ; ABD9
    JSR PutAllCreaturesInFormation; ABDC
    LDA #$0C                    ; ABDF
    STA SaucerInterval          ; ABE1
    LDA #$08                    ; ABE4
    STA FireInterval            ; ABE6
    JSR SetFormationSpeed       ; ABE9
    RTS                         ; ABEC
B081_ABED:
    RTS                         ; ABED
PutAllCreaturesInFormation:
; state 2 in all 32 creature records ($0600, 8 bytes each)
    LDA #$00                    ; ABEE
    STA CurCreature             ; ABF0
B081_ABF3:
    LDY CurCreature             ; ABF3
    LDA #$02                    ; ABF6
    STA CreatureState,Y         ; ABF8
    LDA CurCreature             ; ABFB
    CLC                         ; ABFE
    ADC #$08                    ; ABFF
    STA CurCreature             ; AC01
    LDA CurCreature             ; AC04
    BEQ B081_ABED               ; AC07
    JMP B081_ABF3               ; AC09
B081_AC0C:
; data region $102C0C-$102C0D (unused): bank 081 $AC0C-$AC0D: entry 0 ($0080) of the formation speed words read by SetFormationSpeed ($AC25/$AC2B, Y = 2 x LevelNumber $057E); the only caller is InitLevelVariables in State43, which runs only after LevelNumber = 1 ($AA00 in the same routine that spawns the title cursor that starts it, $AB51) or INC to 2-9 ($B9F9, 10 ends the game at $B9FF); LoseLife keeps the level
    .byte $80
B081_AC0D:
    .byte $00,$80,$00
; data region $102C10-$102C1F (table): bank 081 $AC0C: formation speed words of levels 1-9, read by SetFormationSpeed ($AC20) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF)
    .byte $80,$00,$80,$00,$C0,$00,$C0,$00,$C0,$00,$00,$01,$00,$01,$00,$01
SetFormationSpeed:
; $058C/$058D from the word table at $AC0C by level $057E
    LDA LevelNumber             ; AC20
    ASL A                       ; AC23
    TAY                         ; AC24
    LDA B081_AC0C,Y             ; AC25
    STA FormationSpeed          ; AC28
    LDA B081_AC0D,Y             ; AC2B
    STA FormationSpeed+1        ; AC2E
    RTS                         ; AC31
B081_AC32:
    RTS                         ; AC32
InitBarriers:
; the 12 barrier levels $0703-$070E = 6
    LDY #$00                    ; AC33
B081_AC35:
    LDA #$06                    ; AC35
    STA BarrierLevel,Y          ; AC37
    INY                         ; AC3A
    CPY #$0C                    ; AC3B
    BCS B081_AC32               ; AC3D
    JMP B081_AC35               ; AC3F
SpawnPlayer:
; object type 3 at X $64, Y $E0 in slot 0
    LDA #$03                    ; AC42
    STA SpawnType               ; AC44
    LDA #$00                    ; AC47
    STA SpawnAction             ; AC49
    LDA #$00                    ; AC4C
    STA SpawnAnimSet            ; AC4E
    LDA #$00                    ; AC51
    STA SpawnAngle              ; AC53
    LDA #$64                    ; AC56
    STA SpawnX                  ; AC58
    LDA #$E0                    ; AC5B
    STA SpawnY                  ; AC5D
    LDA #$00                    ; AC60
    STA SpawnYHi                ; AC62
    STA SpawnXHi                ; AC65
    LDA #$06                    ; AC68
    STA SpawnHitClass           ; AC6A
    LDA #$00                    ; AC6D
    STA SpawnFlags              ; AC6F
    LDA #$FF                    ; AC72
    STA SpawnHealth             ; AC74
    LDA #$00                    ; AC77
    STA SpawnDamage             ; AC79
    LDA #$02                    ; AC7C
    STA SpawnProBank            ; AC7E
    LDA #$00                    ; AC81
    STA SpawnFrameBank          ; AC83
    LDA #$0A                    ; AC86
    STA SpawnSpriteAttr         ; AC88
    LDA #$00                    ; AC8B
    STA SpawnByte15             ; AC8D
    LDA #$42                    ; AC90
    STA $04                     ; AC92
    LDA #$0C                    ; AC94
    STA $05                     ; AC96
    JSR SpawnObjectSlot0        ; AC98
    RTS                         ; AC9B
SpawnObjectType4:
; object type 4 at X $85, Y $BC into slots 3-4; called right after SpawnPlayer at the start of a level
    LDA #$04                    ; AC9C
    STA SpawnType               ; AC9E
    LDA #$00                    ; ACA1
    STA SpawnAction             ; ACA3
    LDA #$00                    ; ACA6
    STA SpawnAnimSet            ; ACA8
    LDA #$00                    ; ACAB
    STA SpawnAngle              ; ACAD
    LDA #$85                    ; ACB0
    STA SpawnX                  ; ACB2
    LDA #$BC                    ; ACB5
    STA SpawnY                  ; ACB7
    LDA #$00                    ; ACBA
    STA SpawnYHi                ; ACBC
    STA SpawnXHi                ; ACBF
    LDA #$00                    ; ACC2
    STA SpawnHitClass           ; ACC4
    LDA #$00                    ; ACC7
    STA SpawnFlags              ; ACC9
    LDA #$FF                    ; ACCC
    STA SpawnHealth             ; ACCE
    LDA #$00                    ; ACD1
    STA SpawnDamage             ; ACD3
    LDA #$02                    ; ACD6
    STA SpawnProBank            ; ACD8
    LDA #$00                    ; ACDB
    STA SpawnFrameBank          ; ACDD
    LDA #$0A                    ; ACE0
    STA SpawnSpriteAttr         ; ACE2
    LDA #$00                    ; ACE5
    STA SpawnByte15             ; ACE7
    LDA #$42                    ; ACEA
    STA $04                     ; ACEC
    LDA #$0C                    ; ACEE
    STA $05                     ; ACF0
    JSR SpawnObjectSlots3to4    ; ACF2
    RTS                         ; ACF5
SpawnTitleCursor:
; object type $0570 (0-2) at X $3C/$7C/$B8, Y $BC in slot 0
    LDY TitleCursor             ; ACF6
    LDA B081_AD58,Y             ; ACF9
    STA SpawnType               ; ACFC
    LDA #$00                    ; ACFF
    STA SpawnAction             ; AD01
    LDA #$00                    ; AD04
    STA SpawnAnimSet            ; AD06
    LDA #$00                    ; AD09
    STA SpawnAngle              ; AD0B
    LDY TitleCursor             ; AD0E
    LDA B081_AD5B,Y             ; AD11
    STA SpawnX                  ; AD14
    LDA #$BC                    ; AD17
    STA SpawnY                  ; AD19
    LDA #$00                    ; AD1C
    STA SpawnYHi                ; AD1E
    STA SpawnXHi                ; AD21
    LDA #$00                    ; AD24
    STA SpawnHitClass           ; AD26
    LDA #$00                    ; AD29
    STA SpawnFlags              ; AD2B
    LDA #$FF                    ; AD2E
    STA SpawnHealth             ; AD30
    LDA #$00                    ; AD33
    STA SpawnDamage             ; AD35
    LDA #$02                    ; AD38
    STA SpawnProBank            ; AD3A
    LDA #$00                    ; AD3D
    STA SpawnFrameBank          ; AD3F
    LDA #$0A                    ; AD42
    STA SpawnSpriteAttr         ; AD44
    LDA #$00                    ; AD47
    STA SpawnByte15             ; AD49
    LDA #$42                    ; AD4C
    STA $04                     ; AD4E
    LDA #$0C                    ; AD50
    STA $05                     ; AD52
    JSR SpawnObjectSlot0        ; AD54
    RTS                         ; AD57
B081_AD58:
; data region $102D58-$102D58 (table): bank 081 $AD58: entry 0 ($00) of the 3-entry object type table read by LDA $AD58,Y at $ACF9 in SpawnTitleCursor with Y = TitleCursor $0570 (0-2); entries 1 and 2 were read in recordings. Its own read flag is also the dummy read after the RTS at $AD57
    .byte $00,$01,$02
B081_AD5B:
    .byte $3C,$7C,$B8
B081_AD5E:
; data region $102D5E-$102D5F (unused): bank 081 $AD5E-$AD5F: entry 0 (word $AD72, the same formation as level 1) of the formation pointers read by LoadFormationKinds ($B0F5/$B0FA, Y = 2 x LevelNumber); LevelNumber is 1-9 when State43 runs (see $AC0C)
    .addr B081_AD72             ; AD5E
    .addr B081_AD72             ; AD60
; data region $102D62-$102D71 (table): bank 081 $AD5E: formation pointers of levels 1-9, read by LoadFormationKinds ($B0F0) with level $057E (1-9: set to 1 at $AA00/$AB51, INC at $B9F9, 10 ends the game at $B9FF)
    .addr B081_AD92             ; AD62
    .addr B081_ADB2             ; AD64
    .addr B081_ADD2             ; AD66
    .addr B081_ADF2             ; AD68
    .addr B081_AE12             ; AD6A
    .addr B081_AE32             ; AD6C
    .addr B081_AE52             ; AD6E
    .addr B081_AE72             ; AD70
B081_AD72:
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AD92:
; data region $102D92-$102DB1 (map): bank 081 $AD92: level 2 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$01,$01,$04,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADB2:
; data region $102DB2-$102DD1 (map): bank 081 $ADB2: level 3 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$01,$01,$01,$04,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADD2:
; data region $102DD2-$102DF1 (map): bank 081 $ADD2: level 4 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$04,$01,$01,$04,$01,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_ADF2:
; data region $102DF2-$102E11 (map): bank 081 $ADF2: level 5 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$01,$01,$04,$01,$01,$04,$02,$02,$02,$02,$02,$02,$04
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE12:
; data region $102E12-$102E31 (map): bank 081 $AE12: level 6 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $01,$04,$01,$04,$01,$01,$04,$01,$02,$02,$04,$02,$02,$04,$02,$02
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE32:
; data region $102E32-$102E51 (map): bank 081 $AE32: level 7 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$01,$01,$01,$01,$01,$04,$02,$04,$02,$02,$02,$02,$04,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE52:
; data region $102E52-$102E71 (map): bank 081 $AE52: level 8 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$01,$04,$01,$01,$01,$04,$02,$04,$02,$02,$02,$04,$02,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE72:
; data region $102E72-$102E91 (map): bank 081 $AE72: level 9 formation, 32 creature kinds copied to $0601+8n by LoadFormationKinds ($B0F0, CPY #$20)
    .byte $04,$01,$04,$01,$04,$01,$04,$01,$02,$04,$02,$02,$02,$04,$02,$02
    .byte $03,$03,$04,$03,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
B081_AE92:
    .byte $48
B081_AE93:
    .byte $01,$4E,$01,$54,$01,$5A,$01,$60,$01,$66,$01,$6C,$01,$72,$01,$C8
    .byte $01,$CE,$01,$D4,$01,$DA,$01,$E0,$01,$E6,$01,$EC,$01,$F2,$01,$48
    .byte $02,$4E,$02,$54,$02,$5A,$02,$60,$02,$66,$02,$6C,$02,$72,$02,$C8
    .byte $02,$CE,$02,$D4,$02,$DA,$02,$E0,$02,$E6,$02,$EC,$02,$F2,$02
B081_AED2:
; data region $102ED2-$102ED3 (unused): bank 081 $AED2-$AED3: entry 0 ($0148) of the row offsets read by RestoreRowAboveFormation ($B70C/$B713, Y = 2 x Descent $0594); its only caller MoveFormationDown ($B6E2) runs it right after INC Descent ($B6D7), and Descent is otherwise only reset to 0 ($AB9C), so the index is 1 or more
    .byte $48
B081_AED3:
    .byte $01,$48,$01,$88,$01,$C8,$01,$08,$02
; data region $102EDC-$102EE7 (table): bank 081 $AED2: stage-screen offsets of the row above the formation, read by RestoreRowAboveFormation ($B704) with descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .byte $48,$02,$88,$02,$C8,$02,$08,$03,$48,$03,$88,$03
; data region $102EE8-$102EF3 (table): bank 081: entries 11-16 ($03C8-$0508) of the row offsets $AED2 read by RestoreRowAboveFormation ($B70C/$B713, Y = 2 x Descent); Descent runs up to DescentLimit - 1 ($B6DD), and DescentLimit starts at $0B ($ABD1) and gains 2 for each cleared bottom row (CheckRowEmpty $B85A/$B85D, rows checked from the bottom by RowsLeft 4-1), so up to $11 while a row is left: entries 11-16 are read once a bottom row has been shot away
    .byte $C8,$03,$08,$04,$48,$04,$88,$04,$C8,$04,$08,$05
B081_AEF4:
    .byte $00
B081_AEF5:
    .byte $00,$40,$00,$80,$00,$C0,$00,$00,$01
; data region $102EFE-$102EFF (table): bank 081 $AEF4: formation VRAM offsets, read by SetFormationVramOffset ($B120) with descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .byte $40,$01,$80,$01,$C0,$01,$00,$02,$40,$02,$80,$02
; data region $102F0A-$102F15 (table): bank 081: entries 11-16 ($02C0-$0400) of the formation VRAM offsets $AEF4 read by SetFormationVramOffset ($B125/$B12B, Y = 2 x Descent) from MoveFormationDown ($B6E5); Descent reaches 11-16 after bottom rows are cleared (DescentLimit + 2 per row at $B85A, see $AEE8)
    .byte $C0,$02,$00,$03,$40,$03,$80,$03,$C0,$03,$00,$04
B081_AF16:
    .byte $40
B081_AF17:
    .byte $08,$44,$08,$48,$08,$4C,$08
; data region $102F1E-$102F27 (table): bank 081 $AF16: tile sources by kind 1-9 (formation kinds 1-4 of the level tables, items 5-8 from $AF96, 9 set by ShootCreature), read by DrawCreature ($B2C6)
    .byte $50,$08,$54,$08,$58,$08,$5C,$08,$60,$08,$64,$08,$68,$08,$6C,$08
    .byte $70,$08,$74,$08,$78,$08,$7C,$08,$C0,$08,$C4,$08,$C8,$08,$CC,$08
    .byte $D0,$08,$D4,$08
; data region $102F42-$102F45 (table): bank 081 $AF16: tile sources of animation frames $10-$1A (kind animations $B3AB, hit animation $17-$1B of ShootCreature), read by DrawCreatureAnimFrame ($B285)
    .byte $D8,$08,$DC,$08,$E0,$08,$E4,$08,$E8,$08
; data region $102F4C-$102F55 (unused): bank 081 $AF4C-$AF55: entries $1B-$1F ($08EC-$08FC, continuing the tile series) of the tile-source table $AF16; its readers use the creature kind 0-9 ($B171, $B2EF, $B7D1) or the animation frame ($B2AE), and frames only go from the start value + 1 up to below the last value ($B27F/$B20C): kind animations $0F-$15 to $12-$18 ($B3AB) and the hit animation $17 to $1B ($A573/$A578), so the highest frame drawn is $1A
    .byte $EC,$08,$F0,$08,$F4,$08,$F8,$08,$FC,$08
B081_AF56:
    .byte $28
B081_AF57:
    .byte $30,$40,$30,$58,$30,$70,$30,$88,$30,$A0,$30,$B8,$30,$D0,$30,$28
    .byte $40,$40,$40,$58,$40,$70,$40,$88,$40,$A0,$40,$B8,$40,$D0,$40,$28
    .byte $50,$40,$50,$58,$50,$70,$50,$88,$50,$A0,$50,$B8,$50,$D0,$50,$28
    .byte $60,$40,$60,$58,$60,$70,$60,$88,$60,$A0,$60,$B8,$60,$D0,$60
B081_AF96:
    .byte $05
; data region $102F97-$102FB5 (table): bank 081 $AF96: item table, 32 entries indexed by RandomSeed AND #$1F in MaybeLeaveItem ($B3C0)
    .byte $00,$00,$00,$00,$00,$06,$00,$00,$00,$00,$00,$07,$00,$00,$00,$00
    .byte $00,$08,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$06,$00
B081_AFB6:
    .byte $00,$08,$01,$08,$02,$08,$03,$08,$04,$08,$05,$08,$06,$08,$07,$08
    .byte $07,$08,$06,$08,$05,$08,$04,$08,$03,$08,$02,$08,$01,$08,$00,$08
B081_AFD6:
    .addr B081_AFEE             ; AFD6
    .addr B081_AFFC             ; AFD8
    .addr B081_B00A             ; AFDA
    .addr B081_B018             ; AFDC
    .addr B081_B026             ; AFDE
    .addr B081_B034             ; AFE0
    .addr B081_B042             ; AFE2
    .addr B081_B050             ; AFE4
    .addr B081_B05E             ; AFE6
    .addr B081_B06C             ; AFE8
    .addr B081_B07A             ; AFEA
    .addr B081_B088             ; AFEC
B081_AFEE:
; data region $102FEE-$102FF5 (table): bank 081 $AFEE: barrier 0 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$24,$D4,$24,$D4,$24,$CC,$24,$CC,$24,$C4,$24,$C4
B081_AFFC:
; data region $102FFC-$102FFD (table): bank 081 $AFFC: barrier 1 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$2C,$D4,$2C,$D4,$2C,$CC,$2C,$CC,$2C,$C4,$2C,$C4
B081_B00A:
    .byte $00,$00,$34,$D4,$34,$D4,$34,$CC,$34,$CC,$34,$C4,$34,$C4
B081_B018:
    .byte $00,$00,$5C,$D4,$5C,$D4,$5C,$CC,$5C,$CC,$5C,$C4,$5C,$C4
B081_B026:
; data region $103026-$103029 (table): bank 081 $B026: barrier 4 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$64,$D4,$64,$D4,$64,$CC,$64,$CC,$64,$C4,$64,$C4
B081_B034:
    .byte $00,$00,$6C,$D4,$6C,$D4,$6C,$CC,$6C,$CC,$6C,$C4,$6C,$C4
B081_B042:
; data region $103042-$103045 (table): bank 081 $B042: barrier 6 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$94,$D4,$94,$D4,$94,$CC,$94,$CC,$94,$C4,$94,$C4
B081_B050:
    .byte $00,$00,$9C,$D4,$9C,$D4,$9C,$CC,$9C,$CC,$9C,$C4,$9C,$C4
B081_B05E:
    .byte $00,$00,$A4,$D4,$A4,$D4,$A4,$CC,$A4,$CC,$A4,$C4,$A4,$C4
B081_B06C:
; data region $10306C-$10306D (table): bank 081 $B06C: barrier 9 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$CC,$D4,$CC,$D4,$CC,$CC,$CC,$CC,$CC,$C4,$CC,$C4
B081_B07A:
; data region $10307A-$10307F (table): bank 081 $B07A: barrier 10 record of the table $AFD6, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by CheckDropHitsBarriers ($A63B, hit boxes)
    .byte $00,$00,$D4,$D4,$D4,$D4,$D4,$CC,$D4,$CC,$D4,$C4,$D4,$C4
B081_B088:
    .byte $00,$00,$DC,$D4,$DC,$D4,$DC,$CC,$DC,$CC,$DC,$C4,$DC,$C4
B081_B096:
    .byte $08
B081_B097:
    .byte $06,$0A,$06,$0C,$06,$16,$06,$18,$06,$1A,$06,$24,$06,$26,$06,$28
    .byte $06,$32,$06,$34,$06,$36,$06
B081_B0AE:
    .addr B081_B0C6             ; B0AE
    .addr B081_B0D4             ; B0B0
    .addr B081_B0E2             ; B0B2
    .addr B081_B0C6             ; B0B4
    .addr B081_B0D4             ; B0B6
    .addr B081_B0E2             ; B0B8
    .addr B081_B0C6             ; B0BA
    .addr B081_B0D4             ; B0BC
    .addr B081_B0E2             ; B0BE
    .addr B081_B0C6             ; B0C0
    .addr B081_B0D4             ; B0C2
    .addr B081_B0E2             ; B0C4
B081_B0C6:
    .byte $00,$0E,$02,$0E,$04,$0E,$06,$0E,$08,$0E,$0A,$0E
; data region $1030D2-$1030D3 (table): bank 081 $B0C6: barrier 0 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $24,$0E
B081_B0D4:
    .byte $0C,$0E,$0E,$0E,$10,$0E,$12,$0E,$14,$0E,$16,$0E
; data region $1030E0-$1030E1 (table): bank 081 $B0D4: barrier 1 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $26,$0E
B081_B0E2:
    .byte $18,$0E,$1A,$0E,$1C,$0E,$1E,$0E,$20,$0E,$22,$0E
; data region $1030EE-$1030EF (table): bank 081 $B0E2: barrier 2 record of the table $B0AE, words for barrier levels 0-6 ($0703+n: 6 at InitBarriers, -1 per hit, +1 by RepairBarriers), read by DrawBarrier/DamageBarrier ($A5CC/$A696, tile sources)
    .byte $28,$0E
LoadFormationKinds:
; the 32 creature kinds $0601+8n from the table at $AD5E by level $057E
    LDA LevelNumber             ; B0F0
    ASL A                       ; B0F3
    TAY                         ; B0F4
    LDA B081_AD5E,Y             ; B0F5
    STA $00                     ; B0F8
    LDA B081_AD5E+1,Y           ; B0FA
    STA $01                     ; B0FD
    LDY #$00                    ; B0FF
    LDA #$00                    ; B101
    STA CurCreature             ; B103
B081_B106:
    LDX CurCreature             ; B106
    LDA ($00),Y                 ; B109
    STA CreatureKind,X          ; B10B
    INY                         ; B10E
    LDA CurCreature             ; B10F
    CLC                         ; B112
    ADC #$08                    ; B113
    STA CurCreature             ; B115
    CPY #$20                    ; B118
    BCS B081_B11F               ; B11A
    JMP B081_B106               ; B11C
B081_B11F:
    RTS                         ; B11F
SetFormationVramOffset:
; $0592/$0593 from the table at $AEF4 by descent $0594
    LDA Descent                 ; B120
    ASL A                       ; B123
    TAY                         ; B124
    LDA B081_AEF4,Y             ; B125
    STA FormationVram           ; B128
    LDA B081_AEF5,Y             ; B12B
    STA FormationVram+1         ; B12E
    RTS                         ; B131
SetFormationYOffset:
; $0591 = descent $0594 * 8
    LDA Descent                 ; B132
    ASL A                       ; B135
    ASL A                       ; B136
    ASL A                       ; B137
    STA FormationY              ; B138
    RTS                         ; B13B
DrawFormation:
; DrawCreature-style tile blocks for all 32 creatures by kind
    LDA #$00                    ; B13C
    STA CurCreature             ; B13E
B081_B141:
    LDA CurCreature             ; B141
    ASL A                       ; B144
    TAY                         ; B145
    LDA B081_AE92,Y             ; B146
    STA BlockPpuLo              ; B149
    LDA B081_AE93,Y             ; B14C
    STA BlockPpuHi              ; B14F
    LDA BlockPpuLo              ; B152
    CLC                         ; B155
    ADC FormationVram           ; B156
    STA BlockPpuLo              ; B159
    LDA BlockPpuHi              ; B15C
    ADC FormationVram+1         ; B15F
    STA BlockPpuHi              ; B162
    LDA CurCreature             ; B165
    ASL A                       ; B168
    ASL A                       ; B169
    ASL A                       ; B16A
    TAY                         ; B16B
    LDA CreatureKind,Y          ; B16C
    ASL A                       ; B16F
    TAY                         ; B170
    LDA B081_AF16,Y             ; B171
    STA BlockSrcLo              ; B174
    LDA B081_AF17,Y             ; B177
    STA BlockSrcHi              ; B17A
    LDA #$02                    ; B17D
    STA BlockWidth              ; B17F
    STA BlockHeight             ; B182
    JSR QueueTileBlock          ; B185
    INC CurCreature             ; B188
    LDA CurCreature             ; B18B
    CMP #$20                    ; B18E
    BCS B081_B195               ; B190
    JMP B081_B141               ; B192
B081_B195:
    RTS                         ; B195
QueueTileBlock:
; QueueScreenBlockX2 with source $0573/$0574, PPU offset $0575/$0576, size $0577 x $0578; after every 5 blocks WaitFrameDrawingObjects
    LDA BlockSrcLo              ; B196
    STA $04                     ; B199
    LDA BlockSrcHi              ; B19B
    STA $05                     ; B19E
    LDA BlockPpuLo              ; B1A0
    STA $02                     ; B1A3
    LDA BlockPpuHi              ; B1A5
    STA $03                     ; B1A8
    LDA BlockWidth              ; B1AA
    STA $06                     ; B1AD
    LDA BlockHeight             ; B1AF
    STA $07                     ; B1B2
    JSR QueueScreenBlockX2      ; B1B4
    INC BlockQueueCount         ; B1B7
    LDA BlockQueueCount         ; B1BA
    CMP #$05                    ; B1BD
    BCS B081_B1C2               ; B1BF
    RTS                         ; B1C1
B081_B1C2:
    JSR WaitFrameDrawingObjects ; B1C2
    LDA #$00                    ; B1C5
    STA BlockQueueCount         ; B1C7
    RTS                         ; B1CA
UpdateFormationCreatures:
; UpdateCreature for the 32 creatures
    LDA #$00                    ; B1CB
    STA CurCreature             ; B1CD
B081_B1D0:
    JSR UpdateCreature          ; B1D0
    INC CurCreature             ; B1D3
    LDA CurCreature             ; B1D6
    CMP #$20                    ; B1D9
    BCS B081_B1E0               ; B1DB
    JMP B081_B1D0               ; B1DD
B081_B1E0:
    RTS                         ; B1E0
UpdateCreature:
; jumps through the table after JumpTableA by the state of creature $0572 ($0600+8n & $0F)
    LDA CurCreature             ; B1E1
    ASL A                       ; B1E4
    ASL A                       ; B1E5
    ASL A                       ; B1E6
    TAY                         ; B1E7
    LDA CreatureState,Y         ; B1E8
    AND #$0F                    ; B1EB
    JSR JumpTableA              ; B1ED
    .word UpdateCreatureState0  ; B1F0
    .word UpdateHitCreature     ; B1F2
    .word UpdateCreatureState2  ; B1F4
    .word UpdateAnimatingCreature; B1F6
    .word UpdateCreatureItem    ; B1F8
; data region $1031FA-$1031FB (unused): bank 081 $B1FA: entry 5 (UpdateCreatureState5) of the jump table of UpdateCreature ($B1ED, index CreatureState AND $0F); CreatureState is only stored with 0-4 ($A561 1, $A594 0, $ABF8 2, $B219 0, $B240 2, $B24F 0, $B3A7 3, $B3DB 4)
    .word UpdateCreatureState5  ; B1FA
UpdateCreatureState0:
; RTS only; state 0 entry of UpdateCreature
    RTS                         ; B1FC
B081_B1FD:
    RTS                         ; B1FD
UpdateHitCreature:
; creature state 1: steps the hit animation; at its end state 0, EraseCreature, MaybeLeaveItem
    JSR StepCreatureTick        ; B1FE
    CMP AnimLimit               ; B201
    BNE B081_B1FD               ; B204
    JSR StepCreatureFrame       ; B206
    CMP AnimLimit               ; B209
    BCS B081_B217               ; B20C
    LDA #$00                    ; B20E
    STA CreatureTick,Y          ; B210
    JSR DrawCreatureAnimFrame   ; B213
    RTS                         ; B216
B081_B217:
    LDA #$00                    ; B217
    STA CreatureState,Y         ; B219
    JSR EraseCreature           ; B21C
    JSR MaybeLeaveItem          ; B21F
    RTS                         ; B222
UpdateCreatureState2:
; RTS only; state 2 entry of UpdateCreature
    RTS                         ; B223
B081_B224:
    RTS                         ; B224
UpdateAnimatingCreature:
; creature state 3: steps its animation; at its end back to state 2
    JSR StepCreatureTick        ; B225
    CMP AnimLimit               ; B228
    BNE B081_B224               ; B22B
    JSR StepCreatureFrame       ; B22D
    CMP AnimLimit               ; B230
    BCS B081_B23E               ; B233
    LDA #$00                    ; B235
    STA CreatureTick,Y          ; B237
    JSR DrawCreatureAnimFrame   ; B23A
    RTS                         ; B23D
B081_B23E:
    LDA #$02                    ; B23E
    STA CreatureState,Y         ; B240
    RTS                         ; B243
B081_B244:
    RTS                         ; B244
UpdateCreatureItem:
; creature state 4: after $C0 frames state 0 and EraseCreature
    JSR StepCreatureTick        ; B245
    CMP AnimLimit               ; B248
    BNE B081_B244               ; B24B
    LDA #$00                    ; B24D
    STA CreatureState,Y         ; B24F
    JSR EraseCreature           ; B252
    RTS                         ; B255
UpdateCreatureState5:
; RTS only; state 5 entry of UpdateCreature
    RTS                         ; B256
StepCreatureTick:
; tick $0602 + 1 of creature $0572; its length $0603 -> $0586
    LDA CurCreature             ; B257
    ASL A                       ; B25A
    ASL A                       ; B25B
    ASL A                       ; B25C
    TAY                         ; B25D
    LDA CreatureTickLen,Y       ; B25E
    STA AnimLimit               ; B261
    LDA CreatureTick,Y          ; B264
    CLC                         ; B267
    ADC #$01                    ; B268
    STA CreatureTick,Y          ; B26A
    RTS                         ; B26D
StepCreatureFrame:
; frame $0604 + 1 of creature $0572; last frame $0605 -> $0586
    LDA CurCreature             ; B26E
    ASL A                       ; B271
    ASL A                       ; B272
    ASL A                       ; B273
    TAY                         ; B274
    LDA CreatureLastFrame,Y     ; B275
    STA AnimLimit               ; B278
    LDA CreatureFrame,Y         ; B27B
    CLC                         ; B27E
    ADC #$01                    ; B27F
    STA CreatureFrame,Y         ; B281
    RTS                         ; B284
DrawCreatureAnimFrame:
; 2x2 tile block for frame $0604 (table at $AF16) at the creature's offset ($AE92 + $0592/$0593)
    LDA CurCreature             ; B285
    ASL A                       ; B288
    TAX                         ; B289
    LDA B081_AE92,X             ; B28A
    STA BlockPpuLo              ; B28D
    LDA B081_AE93,X             ; B290
    STA BlockPpuHi              ; B293
    LDA BlockPpuLo              ; B296
    CLC                         ; B299
    ADC FormationVram           ; B29A
    STA BlockPpuLo              ; B29D
    LDA BlockPpuHi              ; B2A0
    ADC FormationVram+1         ; B2A3
    STA BlockPpuHi              ; B2A6
    LDA CreatureFrame,Y         ; B2A9
    ASL A                       ; B2AC
    TAX                         ; B2AD
    LDA B081_AF16,X             ; B2AE
    STA BlockSrcLo              ; B2B1
    LDA B081_AF17,X             ; B2B4
    STA BlockSrcHi              ; B2B7
    LDA #$02                    ; B2BA
    STA BlockWidth              ; B2BC
    STA BlockHeight             ; B2BF
    JSR QueueTileBlock          ; B2C2
    RTS                         ; B2C5
DrawCreature:
; 2x2 tile block for kind $0601 (table at $AF16) at the creature's offset
    LDA CurCreature             ; B2C6
    ASL A                       ; B2C9
    TAX                         ; B2CA
    LDA B081_AE92,X             ; B2CB
    STA BlockPpuLo              ; B2CE
    LDA B081_AE93,X             ; B2D1
    STA BlockPpuHi              ; B2D4
    LDA BlockPpuLo              ; B2D7
    CLC                         ; B2DA
    ADC FormationVram           ; B2DB
    STA BlockPpuLo              ; B2DE
    LDA BlockPpuHi              ; B2E1
    ADC FormationVram+1         ; B2E4
    STA BlockPpuHi              ; B2E7
    LDA CreatureKind,Y          ; B2EA
    ASL A                       ; B2ED
    TAX                         ; B2EE
    LDA B081_AF16,X             ; B2EF
    STA BlockSrcLo              ; B2F2
    LDA B081_AF17,X             ; B2F5
    STA BlockSrcHi              ; B2F8
    LDA #$02                    ; B2FB
    STA BlockWidth              ; B2FD
    STA BlockHeight             ; B300
    JSR QueueTileBlock          ; B303
    RTS                         ; B306
EraseCreature:
; copies the stage screen's own 2x2 tiles back over the creature's offset
    LDA CurCreature             ; B307
    ASL A                       ; B30A
    TAX                         ; B30B
    LDA B081_AE92,X             ; B30C
    STA BlockPpuLo              ; B30F
    LDA B081_AE93,X             ; B312
    STA BlockPpuHi              ; B315
    LDA BlockPpuLo              ; B318
    CLC                         ; B31B
    ADC FormationVram           ; B31C
    STA BlockPpuLo              ; B31F
    STA BlockSrcLo              ; B322
    LDA BlockPpuHi              ; B325
    ADC FormationVram+1         ; B328
    STA BlockPpuHi              ; B32B
    STA BlockSrcHi              ; B32E
    LDA #$02                    ; B331
    STA BlockWidth              ; B333
    STA BlockHeight             ; B336
    JSR QueueTileBlock          ; B339
    RTS                         ; B33C
DivideKeepRemainder:
; $057F/$0580 / $0581/$0582 with Divide32by16: quotient in $00, remainder back to $057F/$0580
    LDA DivDividend             ; B33D
    STA $00                     ; B340
    LDA DivDividend+1           ; B342
    STA $01                     ; B345
    LDA #$00                    ; B347
    STA $02                     ; B349
    STA $03                     ; B34B
    LDA DivDivisor              ; B34D
    STA $04                     ; B350
    LDA DivDivisor+1            ; B352
    STA $05                     ; B355
    JSR Divide32by16            ; B357
    LDA $06                     ; B35A
    STA DivDividend             ; B35C
    LDA $07                     ; B35F
    STA DivDividend+1           ; B361
    RTS                         ; B364
B081_B365:
    RTS                         ; B365
AnimateRandomCreature:
; every 16 frames a random creature still in formation gets an animation from $B3AB by kind and state 3
    INC AnimTick                ; B366
    LDA AnimTick                ; B369
    CMP #$10                    ; B36C
    BCC B081_B365               ; B36E
    LDA #$00                    ; B370
    STA AnimTick                ; B372
    JSR RandomNext              ; B375
    LDA RandomSeed              ; B378
    AND #$1F                    ; B37A
    ASL A                       ; B37C
    ASL A                       ; B37D
    ASL A                       ; B37E
    TAY                         ; B37F
    LDA CreatureState,Y         ; B380
    CMP #$02                    ; B383
    BNE B081_B365               ; B385
    LDA CreatureKind,Y          ; B387
    ASL A                       ; B38A
    ASL A                       ; B38B
    TAX                         ; B38C
    LDA B081_B3AB,X             ; B38D
    STA CreatureTick,Y          ; B390
    LDA B081_B3AC,X             ; B393
    STA CreatureTickLen,Y       ; B396
    LDA B081_B3AD,X             ; B399
    STA CreatureFrame,Y         ; B39C
    LDA B081_B3AE,X             ; B39F
    STA CreatureLastFrame,Y     ; B3A2
    LDA #$03                    ; B3A5
    STA CreatureState,Y         ; B3A7
    RTS                         ; B3AA
B081_B3AB:
; data region $1033AB-$1033AB (unused): bank 081 $B3AB: byte 0 ($00) of entry 0 of the 4-byte animation records read by LDA $B3AB,X at $B38D in AnimateRandomCreature with X = 4 x CreatureKind; the next line shows that entry 0 is never used (only creatures in state 2 are picked at $B383, and those have kinds 1-4). Its only read flag is the dummy read after the RTS at $B3AA
    .byte $00
B081_B3AC:
; data region $1033AC-$1033AE (unused): bank 081 $B3AC-$B3AE: bytes 1-3 ($18,$0F,$12) of entry 0 of the animation records $B3AB (4 bytes per kind) read by AnimateRandomCreature ($B38D-$B39F, X = 4 x CreatureKind); only creatures in state 2 are picked ($B383), and those have kinds 1-4 (see $A4C2)
    .byte $18
B081_B3AD:
    .byte $0F
B081_B3AE:
    .byte $12,$00,$18,$0F,$12,$00,$18,$11,$14,$00,$18,$13,$16
; data region $1033BB-$1033BE (table): bank 081 $B3AB: animation records of formation kinds 1-4 (4 bytes each), read by AnimateRandomCreature ($B366) with kind*4
    .byte $00,$18,$15,$18
B081_B3BF:
    RTS                         ; B3BF
MaybeLeaveItem:
; random entry of the table at $AF96: a kind 5-8 turns creature $0572 into an item (state 4)
    JSR RandomNext              ; B3C0
    LDA RandomSeed              ; B3C3
    AND #$1F                    ; B3C5
    TAY                         ; B3C7
    LDA B081_AF96,Y             ; B3C8
    BEQ B081_B3BF               ; B3CB
    PHA                         ; B3CD
    LDA CurCreature             ; B3CE
    ASL A                       ; B3D1
    ASL A                       ; B3D2
    ASL A                       ; B3D3
    TAY                         ; B3D4
    PLA                         ; B3D5
    STA CreatureKind,Y          ; B3D6
    LDA #$04                    ; B3D9
    STA CreatureState,Y         ; B3DB
    LDA #$00                    ; B3DE
    STA CreatureTick,Y          ; B3E0
    LDA #$C0                    ; B3E3
    STA CreatureTickLen,Y       ; B3E5
    JSR DrawCreature            ; B3E8
    RTS                         ; B3EB
B081_B3EC:
    RTS                         ; B3EC
UpdateFormationFire:
; unless frozen ($05A7), every $0585 frames a random column (table $AFB6) drops something (DropFromColumn)
    LDA FreezeTimer             ; B3ED
    BNE B081_B3EC               ; B3F0
    INC FireTick                ; B3F2
    LDA FireTick                ; B3F5
    CMP FireInterval            ; B3F8
    BCC B081_B3EC               ; B3FB
    LDA #$00                    ; B3FD
    STA FireTick                ; B3FF
    JSR RandomNext              ; B402
    LDA RandomSeed              ; B405
    AND #$1F                    ; B407
    TAY                         ; B409
    LDA B081_AFB6,Y             ; B40A
    CMP #$08                    ; B40D
    BEQ B081_B3EC               ; B40F
    STA CurCreature             ; B411
    JSR DropFromColumn          ; B414
    RTS                         ; B417
B081_B418:
    RTS                         ; B418
DropFromColumn:
; the first creature with state 2 from row 0 down in column $0572 spawns object type 7 or 8 (by kind) at its position in slots 8-15
    LDA CurCreature             ; B419
    ASL A                       ; B41C
    ASL A                       ; B41D
    ASL A                       ; B41E
    TAY                         ; B41F
    LDA CreatureState,Y         ; B420
    CMP #$02                    ; B423
    BEQ B081_B437               ; B425
    LDA CurCreature             ; B427
    CLC                         ; B42A
    ADC #$08                    ; B42B
    STA CurCreature             ; B42D
    CMP #$20                    ; B430
    BCS B081_B418               ; B432
    JMP DropFromColumn          ; B434
B081_B437:
    LDA CurCreature             ; B437
    ASL A                       ; B43A
    ASL A                       ; B43B
    ASL A                       ; B43C
    TAY                         ; B43D
    LDA CreatureKind,Y          ; B43E
    TAY                         ; B441
    LDA B081_B4B9,Y             ; B442
    STA SpawnType               ; B445
    LDA B081_B4BE,Y             ; B448
    STA SpawnHitClass           ; B44B
    LDA #$00                    ; B44E
    STA SpawnAction             ; B450
    LDA #$00                    ; B453
    STA SpawnAnimSet            ; B455
    LDA #$00                    ; B458
    STA SpawnAngle              ; B45A
    LDA CurCreature             ; B45D
    ASL A                       ; B460
    TAY                         ; B461
    LDA B081_AF56,Y             ; B462
    CLC                         ; B465
    ADC FormationX              ; B466
    STA TargetX                 ; B469
    LDA B081_AF57,Y             ; B46C
    CLC                         ; B46F
    ADC FormationY              ; B470
    STA TargetY                 ; B473
    LDA TargetX                 ; B476
    STA SpawnX                  ; B479
    LDA TargetY                 ; B47C
    STA SpawnY                  ; B47F
    LDA #$00                    ; B482
    STA SpawnYHi                ; B484
    STA SpawnXHi                ; B487
    LDA #$00                    ; B48A
    STA SpawnFlags              ; B48C
    LDA #$FF                    ; B48F
    STA SpawnHealth             ; B491
    LDA #$00                    ; B494
    STA SpawnDamage             ; B496
    LDA #$02                    ; B499
    STA SpawnProBank            ; B49B
    LDA #$00                    ; B49E
    STA SpawnFrameBank          ; B4A0
    LDA #$0A                    ; B4A3
    STA SpawnSpriteAttr         ; B4A5
    LDA #$00                    ; B4A8
    STA SpawnByte15             ; B4AA
    LDA #$42                    ; B4AD
    STA $04                     ; B4AF
    LDA #$0C                    ; B4B1
    STA $05                     ; B4B3
    JSR SpawnObjectSlots8to15   ; B4B5
    RTS                         ; B4B8
B081_B4B9:
; data region $1034B9-$1034B9 (unused): bank 081 $B4B9: entry 0 ($07) of the drop object type table read by LDA $B4B9,Y at $B442 in DropFromColumn with Y = CreatureKind of the first creature in state 2 of the column ($B423); creatures in state 2 have kinds 1-4 (LoadFormationKinds; kind 0 is stored only for state-0 creatures at $B805, see the line for $A4C2), so entry 0 is never read, like entry 0 of the second table at $B4BE. Its only read flag is the dummy read after the RTS at $B4B8
    .byte $07,$07,$07,$07
; data region $1034BD-$1034BD (table): bank 081 $B4B9: drop object type by kind 1-4 (kind 4 gives type 8), read by DropFromColumn ($B442)
    .byte $08
B081_B4BE:
; data region $1034BE-$1034BE (unused): bank 081 $B4BE: entry 0 of the drop $0C4A table read by DropFromColumn ($B448, Y = CreatureKind) for the first creature in state 2 of the column ($B423), whose kind is 1-4 (see $A4C2); $B4B9 (entry 0 of the type table) is only the discarded read after the RTS at $B4B8
    .byte $03,$03,$03,$03
; data region $1034C2-$1034C2 (table): bank 081 $B4BE: drop object $0C4A by kind 1-4, read by DropFromColumn ($B448)
    .byte $04
; data region $1034C3-$1034C3 (unused): bank 081 $B4C3: RTS that is the early exit of the uncalled routine $B4C4 (its BCC $B4C3 and BNE $B4C3 branch back to it); the table at $B4B9-$B4C2 ends just before it, so nothing else reaches it
    .byte $60
; data region $1034C4-$1034EB (unused): code: routine $B4C4 (JSR $B538; when $059E >= $059F and $059C = 0 fills the spawn record $0C42 with type 9 and JSR SpawnObjectSlots1to2 $ED19, $059C = 1), the only place that spawns object type 9; nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 080-08F)
    .byte $20,$38,$B5,$AD,$9E,$05,$CD,$9F,$05,$90,$F4,$A9,$00,$8D,$9E,$05
    .byte $AD,$9C,$05,$D0,$EA,$A9,$09,$8D,$42,$0C,$A9,$00,$8D,$43,$0C,$A9
    .byte $00,$8D,$44,$0C,$A9,$00,$8D,$45
; data region $1034EC-$1034EC (unused): bank 081 $B4EC: the high operand byte of STA $0C45 at $B4EA inside the uncalled routine $B4C4 that the lines before and after identify (it stores the type-9 spawn record). Its only read flag is the wrong-page dummy read of the taken BEQ $B3EC at $B40F
    .byte $0C
; data region $1034ED-$103500 (unused): code: middle of the uncalled routine $B4C4 (stores of the type-9 spawn record $0C42-$0C51)
    .byte $A9,$00,$8D,$48,$0C,$A9,$20,$8D,$46,$0C,$A9,$00,$8D,$47,$0C,$8D
    .byte $49,$0C,$A9,$05,$8D,$4A,$0C,$A9,$00,$8D,$4B,$0C,$A9,$FF,$8D,$4C
    .byte $0C,$A9,$00,$8D,$4D,$0C,$A9,$02,$8D,$4E,$0C,$A9,$00,$8D,$4F,$0C
    .byte $A9,$0A,$8D,$50,$0C,$A9,$00,$8D,$51,$0C,$A9,$42,$85,$04,$A9,$0C
    .byte $85,$05,$20
; data region $103530-$10354B (unused): code: end of the uncalled routine $B4C4 (JSR $ED19 with $04/$05 = $0C42, $059C = 1, RTS) and its helpers $B538/$B543 (count $059D up to $40, then $059D = 0 and INC $059E), called only from it (JSR $B538 at $B4C4)
    .byte $19,$ED,$A9,$01,$8D,$9C,$05,$60,$AD,$9D,$05,$C9,$40,$F0,$04,$EE
    .byte $9D,$05,$60,$A9,$00,$8D,$9D,$05,$EE,$9E,$05,$60
DrawLevelNumber:
; level $057E as a digit tile at offset $A8
    LDA LevelNumber             ; B54C
    ASL A                       ; B54F
    TAY                         ; B550
    LDA B081_A81D,Y             ; B551
    STA BlockSrcLo              ; B554
    LDA B081_A81E,Y             ; B557
    STA BlockSrcHi              ; B55A
    LDA #$A8                    ; B55D
    STA BlockPpuLo              ; B55F
    LDA #$00                    ; B562
    STA BlockPpuHi              ; B564
    LDA #$01                    ; B567
    STA BlockWidth              ; B569
    STA BlockHeight             ; B56C
    JSR QueueTileBlock          ; B56F
    RTS                         ; B572
DrawLives:
; lives $05A3 and $05A2 as two digit tiles at offset $B4 (the second keeps the first's source high byte; all digits share it)
    LDA LivesTens               ; B573
    ASL A                       ; B576
    TAY                         ; B577
    LDA B081_A81D,Y             ; B578
    STA BlockSrcLo              ; B57B
    LDA B081_A81E,Y             ; B57E
    STA BlockSrcHi              ; B581
    LDA #$B4                    ; B584
    STA BlockPpuLo              ; B586
    LDA #$00                    ; B589
    STA BlockPpuHi              ; B58B
    LDA #$01                    ; B58E
    STA BlockWidth              ; B590
    STA BlockHeight             ; B593
    JSR QueueTileBlock          ; B596
    LDA LivesOnes               ; B599
    ASL A                       ; B59C
    TAY                         ; B59D
    LDA B081_A81D,Y             ; B59E
    STA BlockSrcLo              ; B5A1
    LDA B081_A81E,Y             ; B5A4
    LDA BlockPpuLo              ; B5A7
    CLC                         ; B5AA
    ADC #$02                    ; B5AB
    STA BlockPpuLo              ; B5AD
    JSR QueueTileBlock          ; B5B0
    RTS                         ; B5B3
B081_B5B4:
    RTS                         ; B5B4
CountDownFreeze:
; $05A7 - 1 while set
    LDA FreezeTimer             ; B5B5
    BEQ B081_B5B4               ; B5B8
    DEC FreezeTimer             ; B5BA
    RTS                         ; B5BD
CheckFormationEdges:
; by direction $0571 checks the outer columns from $05A8 or $05A9 with CheckEdgeColumnEmpty
    LDA FormationDir            ; B5BE
    BEQ B081_B5C7               ; B5C1
    JSR CheckLeftFormationEdge  ; B5C3
    RTS                         ; B5C6
B081_B5C7:
    LDA RightEdgeColumn         ; B5C7
    AND #$0F                    ; B5CA
    JSR JumpTableA              ; B5CC
; data region $1035CF-$1035D0 (unused): bank 081 $B5CF: entry 0 (SkipRightEdgeCheck) of the jump table of CheckFormationEdges by RightEdgeColumn $05A8 ($B5CC); it starts at 8 ($ABC4) and drops by 1 ($B6C9) only when the next column from the left has all 4 creatures in state 0 (CheckEdgeColumnEmpty $B694), and state 0 is final, so 0 means no creature is left: CheckFormationCleared ($B9D7, later in the same State44 frame $AAB3) then sets state $43 or $46, and State43 resets the column to 8 before State44 runs again
    .word SkipRightEdgeCheck    ; B5CF
; data region $1035D1-$1035DE (table): bank 081 $B5CF: jump table of CheckFormationEdges by right column $05A8 (8 at $ABC4, DEC at $B6C9 as columns empty), entries 1-8
    .word CheckRightEdgeColumn0 ; B5D1
    .word CheckRightEdgeColumn1 ; B5D3
    .word CheckRightEdgeColumn2 ; B5D5
    .word CheckRightEdgeColumn3 ; B5D7
    .word CheckRightEdgeColumn4 ; B5D9
    .word CheckRightEdgeColumn5 ; B5DB
    .word CheckRightEdgeColumn6 ; B5DD
    .word CheckRightEdgeColumn7 ; B5DF
SkipRightEdgeCheck:
; RTS only; entry 0 of the $05A8 table in CheckFormationEdges
    RTS                         ; B5E1
CheckRightEdgeColumn0:
; $0572 = 0, CheckEdgeColumnEmpty
    LDA #$00                    ; B5E2
    STA CurCreature             ; B5E4
    JSR CheckEdgeColumnEmpty    ; B5E7
    RTS                         ; B5EA
CheckRightEdgeColumn1:
; $0572 = 1, CheckEdgeColumnEmpty
    LDA #$01                    ; B5EB
    STA CurCreature             ; B5ED
    JSR CheckEdgeColumnEmpty    ; B5F0
    RTS                         ; B5F3
CheckRightEdgeColumn2:
; $0572 = 2, CheckEdgeColumnEmpty
    LDA #$02                    ; B5F4
    STA CurCreature             ; B5F6
    JSR CheckEdgeColumnEmpty    ; B5F9
    RTS                         ; B5FC
CheckRightEdgeColumn3:
; $0572 = 3, CheckEdgeColumnEmpty
    LDA #$03                    ; B5FD
    STA CurCreature             ; B5FF
    JSR CheckEdgeColumnEmpty    ; B602
    RTS                         ; B605
CheckRightEdgeColumn4:
; $0572 = 4, CheckEdgeColumnEmpty
    LDA #$04                    ; B606
    STA CurCreature             ; B608
    JSR CheckEdgeColumnEmpty    ; B60B
    RTS                         ; B60E
CheckRightEdgeColumn5:
; $0572 = 5, CheckEdgeColumnEmpty
    LDA #$05                    ; B60F
    STA CurCreature             ; B611
    JSR CheckEdgeColumnEmpty    ; B614
    RTS                         ; B617
CheckRightEdgeColumn6:
; $0572 = 6, CheckEdgeColumnEmpty
    LDA #$06                    ; B618
    STA CurCreature             ; B61A
    JSR CheckEdgeColumnEmpty    ; B61D
    RTS                         ; B620
CheckRightEdgeColumn7:
; $0572 = 7, CheckEdgeColumnEmpty
    LDA #$07                    ; B621
    STA CurCreature             ; B623
    JSR CheckEdgeColumnEmpty    ; B626
    RTS                         ; B629
CheckLeftFormationEdge:
; when direction $0571 is not 0: by $05A9 checks columns 7 down to 0 with CheckEdgeColumnEmpty
    LDA LeftEdgeColumn          ; B62A
    AND #$0F                    ; B62D
    JSR JumpTableA              ; B62F
; data region $103632-$103633 (unused): bank 081 $B632: entry 0 (SkipLeftEdgeCheck) of the jump table of CheckLeftFormationEdge by LeftEdgeColumn $05A9 ($B62F); 8 at $ABC7, DEC at $B6CD only for an empty column, so 0 only once every creature is gone, when CheckFormationCleared ends State44 in the same frame (see $B5CF)
    .word SkipLeftEdgeCheck     ; B632
; data region $103634-$103641 (table): bank 081 $B632: jump table of CheckFormationEdges by left column $05A9 (8 at $ABC7, DEC at $B6CD as columns empty), entries 1-8
    .word CheckLeftEdgeColumn7  ; B634
    .word CheckLeftEdgeColumn6  ; B636
    .word CheckLeftEdgeColumn5  ; B638
    .word CheckLeftEdgeColumn4  ; B63A
    .word CheckLeftEdgeColumn3  ; B63C
    .word CheckLeftEdgeColumn2  ; B63E
    .word CheckLeftEdgeColumn1  ; B640
    .word CheckLeftEdgeColumn0  ; B642
SkipLeftEdgeCheck:
; RTS only; entry 0 of the $05A9 table
    RTS                         ; B644
CheckLeftEdgeColumn7:
; $0572 = 7, CheckEdgeColumnEmpty
    LDA #$07                    ; B645
    STA CurCreature             ; B647
    JSR CheckEdgeColumnEmpty    ; B64A
    RTS                         ; B64D
CheckLeftEdgeColumn6:
; $0572 = 6, CheckEdgeColumnEmpty
    LDA #$06                    ; B64E
    STA CurCreature             ; B650
    JSR CheckEdgeColumnEmpty    ; B653
    RTS                         ; B656
CheckLeftEdgeColumn5:
; $0572 = 5, CheckEdgeColumnEmpty
    LDA #$05                    ; B657
    STA CurCreature             ; B659
    JSR CheckEdgeColumnEmpty    ; B65C
    RTS                         ; B65F
CheckLeftEdgeColumn4:
; $0572 = 4, CheckEdgeColumnEmpty
    LDA #$04                    ; B660
    STA CurCreature             ; B662
    JSR CheckEdgeColumnEmpty    ; B665
    RTS                         ; B668
CheckLeftEdgeColumn3:
; $0572 = 3, CheckEdgeColumnEmpty
    LDA #$03                    ; B669
    STA CurCreature             ; B66B
    JSR CheckEdgeColumnEmpty    ; B66E
    RTS                         ; B671
CheckLeftEdgeColumn2:
; $0572 = 2, CheckEdgeColumnEmpty
    LDA #$02                    ; B672
    STA CurCreature             ; B674
    JSR CheckEdgeColumnEmpty    ; B677
    RTS                         ; B67A
CheckLeftEdgeColumn1:
; $0572 = 1, CheckEdgeColumnEmpty
    LDA #$01                    ; B67B
    STA CurCreature             ; B67D
    JSR CheckEdgeColumnEmpty    ; B680
    RTS                         ; B683
CheckLeftEdgeColumn0:
; $0572 = 0, CheckEdgeColumnEmpty
    LDA #$00                    ; B684
    STA CurCreature             ; B686
    JSR CheckEdgeColumnEmpty    ; B689
    RTS                         ; B68C
CheckEdgeColumnEmpty:
; column $0572: when it has no creature left widens the travel $057B and steps $05A8 (formation moving right) or $05A9 (moving left)
    LDA CurCreature             ; B68D
    ASL A                       ; B690
    ASL A                       ; B691
    ASL A                       ; B692
    TAY                         ; B693
    LDA CreatureState,Y         ; B694
    BNE B081_B6A9               ; B697
    LDA CurCreature             ; B699
    CLC                         ; B69C
    ADC #$08                    ; B69D
    STA CurCreature             ; B69F
    CMP #$20                    ; B6A2
    BCS B081_B6AA               ; B6A4
    JMP CheckEdgeColumnEmpty    ; B6A6
B081_B6A9:
    RTS                         ; B6A9
B081_B6AA:
    LDA TravelLimit             ; B6AA
    CLC                         ; B6AD
    ADC #$18                    ; B6AE
    STA TravelLimit             ; B6B0
    LDA FormationSpeed          ; B6B3
    CLC                         ; B6B6
    ADC #$10                    ; B6B7
    STA FormationSpeed          ; B6B9
    LDA FormationSpeed+1        ; B6BC
    ADC #$00                    ; B6BF
    STA FormationSpeed+1        ; B6C1
    LDA FormationDir            ; B6C4
    BNE B081_B6CD               ; B6C7
    DEC RightEdgeColumn         ; B6C9
    RTS                         ; B6CC
B081_B6CD:
    DEC LeftEdgeColumn          ; B6CD
    RTS                         ; B6D0
B081_B6D1:
    RTS                         ; B6D1
MoveFormationDown:
; when $05AB is set: descent $0594 + 1; at the limit $05AC state $45, else RestoreRowAboveFormation, SetFormationVramOffset, RedrawFormationRows, $0591 + 8
    LDA MoveDownFlag            ; B6D2
    BEQ B081_B6D1               ; B6D5
    INC Descent                 ; B6D7
    LDA Descent                 ; B6DA
    CMP DescentLimit            ; B6DD
    BCS B081_B6FA               ; B6E0
    JSR RestoreRowAboveFormation; B6E2
    JSR SetFormationVramOffset  ; B6E5
    JSR RedrawFormationRows     ; B6E8
    LDA FormationY              ; B6EB
    CLC                         ; B6EE
    ADC #$08                    ; B6EF
    STA FormationY              ; B6F1
    LDA #$00                    ; B6F4
    STA MoveDownFlag            ; B6F6
    RTS                         ; B6F9
B081_B6FA:
    LDA #$00                    ; B6FA
    STA IRQEnable               ; B6FC
    LDA #$45                    ; B6FE
    JSR SetStateMajor           ; B700
    RTS                         ; B703
RestoreRowAboveFormation:
; WaitFrameDrawingObjects, then 24 tiles of the stage screen at $AED2[$0594] queued over themselves
    JSR WaitFrameDrawingObjects ; B704
    LDA Descent                 ; B707
    ASL A                       ; B70A
    TAY                         ; B70B
    LDA B081_AED2,Y             ; B70C
    STA $04                     ; B70F
    STA $02                     ; B711
    LDA B081_AED3,Y             ; B713
    STA $05                     ; B716
    STA $03                     ; B718
    LDA #$18                    ; B71A
    STA $06                     ; B71C
    LDA #$01                    ; B71E
    STA $07                     ; B720
    JSR QueueScreenBlockX2      ; B722
    JSR WaitFrameDrawingObjects ; B725
    RTS                         ; B728
WaitFrameDrawingObjects:
; one frame of object processing (AllEVTCVTFun, AllEVTPosiFun, AllEVTActFunBanked, DrawObjects) and WaitNMI
    LDA NMIFlag                 ; B729
    ORA #$80                    ; B72B
    STA NMIFlag                 ; B72D
    JSR ClrACTFun               ; B72F
    JSR AllEVTCVTFun            ; B732
    JSR AllEVTPosiFun           ; B735
    JSR AllEVTActFunBanked      ; B738
    JSR DrawObjects             ; B73B
    LDA NMIFlag                 ; B73E
    AND #$7F                    ; B740
    STA NMIFlag                 ; B742
    JSR WaitNMI                 ; B744
    LDA NMIFlag                 ; B747
    ORA #$80                    ; B749
    STA NMIFlag                 ; B74B
    JSR ClrACTFun               ; B74D
    RTS                         ; B750
RedrawFormationRows:
; jumps through the table after JumpTableA by descent $0594: redraw 32, 24, 16 or 8 creatures
    LDA Descent                 ; B751
    AND #$1F                    ; B754
    JSR JumpTableA              ; B756
; data region $103759-$10375A (unused): bank 081 $B759: entry 0 (SkipFormationRedraw) of the jump table of RedrawFormationRows ($B756, index Descent AND $1F); its only caller MoveFormationDown ($B6E8) runs after INC Descent ($B6D7), so the index is 1 or more
    .word SkipFormationRedraw   ; B759
    .word RedrawFormation32     ; B75B
    .word RedrawFormation32     ; B75D
    .word RedrawFormation32     ; B75F
    .word RedrawFormation32     ; B761
; data region $103763-$10376E (table): bank 081 $B759: jump table of RedrawFormationRows ($B751), entries 1-10 for descent $0594 (INC at $B6D7, stops at limit $05AC = $0B set at $ABD1, so 1-10 here)
    .word RedrawFormation32     ; B763
    .word RedrawFormation32     ; B765
    .word RedrawFormation32     ; B767
    .word RedrawFormation32     ; B769
    .word RedrawFormation32     ; B76B
    .word RedrawFormation32     ; B76D
; data region $10376F-$10377A (table): bank 081: entries 11-16 (RedrawFormation24 x 2, RedrawFormation16 x 2, RedrawFormation8 x 2) of the jump table of RedrawFormationRows ($B756, index Descent); Descent reaches 11-16 once bottom rows are cleared (DescentLimit + 2 per row at $B85A); the 24/16/8 entries match 3/2/1 rows left
    .word RedrawFormation24     ; B76F
    .word RedrawFormation24     ; B771
    .word RedrawFormation16     ; B773
    .word RedrawFormation16     ; B775
    .word RedrawFormation8      ; B777
    .word RedrawFormation8      ; B779
SkipFormationRedraw:
; RTS only; descent 0 entry of RedrawFormationRows
    RTS                         ; B77B
RedrawFormation32:
; $05AD = $20, RedrawFormation
    LDA #$20                    ; B77C
    STA RedrawCount             ; B77E
    JSR RedrawFormation         ; B781
    RTS                         ; B784
RedrawFormation24:
; $05AD = $18, RedrawFormation
    LDA #$18                    ; B785
    STA RedrawCount             ; B787
    JSR RedrawFormation         ; B78A
    RTS                         ; B78D
RedrawFormation16:
; $05AD = $10, RedrawFormation
    LDA #$10                    ; B78E
    STA RedrawCount             ; B790
    JSR RedrawFormation         ; B793
    RTS                         ; B796
RedrawFormation8:
; $05AD = 8, RedrawFormation
    LDA #$08                    ; B797
    STA RedrawCount             ; B799
    JSR RedrawFormation         ; B79C
    RTS                         ; B79F
RedrawFormation:
; creatures 0 to $05AD - 1: ClearEmptyCreatureKind, tile block by kind
    LDA #$00                    ; B7A0
    STA CurCreature             ; B7A2
B081_B7A5:
    LDA CurCreature             ; B7A5
    ASL A                       ; B7A8
    TAY                         ; B7A9
    LDA B081_AE92,Y             ; B7AA
    STA BlockPpuLo              ; B7AD
    LDA B081_AE93,Y             ; B7B0
    STA BlockPpuHi              ; B7B3
    LDA BlockPpuLo              ; B7B6
    CLC                         ; B7B9
    ADC FormationVram           ; B7BA
    STA BlockPpuLo              ; B7BD
    LDA BlockPpuHi              ; B7C0
    ADC FormationVram+1         ; B7C3
    STA BlockPpuHi              ; B7C6
    JSR ClearEmptyCreatureKind  ; B7C9
    LDA CreatureKind,Y          ; B7CC
    ASL A                       ; B7CF
    TAY                         ; B7D0
    LDA B081_AF16,Y             ; B7D1
    STA BlockSrcLo              ; B7D4
    LDA B081_AF17,Y             ; B7D7
    STA BlockSrcHi              ; B7DA
    LDA #$02                    ; B7DD
    STA BlockWidth              ; B7DF
    STA BlockHeight             ; B7E2
    JSR QueueTileBlock          ; B7E5
    INC CurCreature             ; B7E8
    LDA CurCreature             ; B7EB
    CMP RedrawCount             ; B7EE
    BCS B081_B7F6               ; B7F1
    JMP B081_B7A5               ; B7F3
B081_B7F6:
    RTS                         ; B7F6
ClearEmptyCreatureKind:
; kind $0601 = 0 for creature $0572 if its state is 0
    LDA CurCreature             ; B7F7
    ASL A                       ; B7FA
    ASL A                       ; B7FB
    ASL A                       ; B7FC
    TAY                         ; B7FD
    LDA CreatureState,Y         ; B7FE
    BNE B081_B7F6               ; B801
    LDA #$00                    ; B803
    STA CreatureKind,Y          ; B805
    RTS                         ; B808
CheckLowestRowCleared:
; by rows left $05AE: CheckRowEmpty from creature 0, 8, 16 or 24
    LDA RowsLeft                ; B809
    AND #$0F                    ; B80C
    JSR JumpTableA              ; B80E
; data region $103811-$103812 (unused): bank 081 $B811: entry 0 (SkipRowCheck) of the jump table of CheckLowestRowCleared ($B80E, index RowsLeft $05AE); RowsLeft drops from 4 ($ABCC) only when a whole row is in state 0 ($B860), and state 0 is final, so at 0 no creature is left and CheckFormationCleared ends State44 later in the same frame ($AAB3) before CheckLowestRowCleared ($AAA1) can run again; State43 sets 4 again
    .word SkipRowCheck          ; B811
; data region $103813-$103818 (table): bank 081 $B811: jump table of CheckLowestRowCleared ($B809) by rows $05AE (4 at $ABCC, DEC at $B860 per cleared row), entries 1-4
    .word CheckRow0Empty        ; B813
    .word CheckRow1Empty        ; B815
    .word CheckRow2Empty        ; B817
    .word CheckRow3Empty        ; B819
SkipRowCheck:
; RTS only; entry 0 (no rows left) of CheckLowestRowCleared
    RTS                         ; B81B
CheckRow0Empty:
; CheckRowEmpty from creature 0
    LDA #$00                    ; B81C
    STA CurCreature             ; B81E
    JSR CheckRowEmpty           ; B821
    RTS                         ; B824
CheckRow1Empty:
; CheckRowEmpty from creature 8
    LDA #$08                    ; B825
    STA CurCreature             ; B827
    JSR CheckRowEmpty           ; B82A
    RTS                         ; B82D
CheckRow2Empty:
; CheckRowEmpty from creature 16
    LDA #$10                    ; B82E
    STA CurCreature             ; B830
    JSR CheckRowEmpty           ; B833
    RTS                         ; B836
CheckRow3Empty:
; CheckRowEmpty from creature 24
    LDA #$18                    ; B837
    STA CurCreature             ; B839
    JSR CheckRowEmpty           ; B83C
    RTS                         ; B83F
B081_B840:
    RTS                         ; B840
CheckRowEmpty:
; when the 8 creatures from $0572 are all gone: descent limit $05AC + 2, rows $05AE - 1
    LDX #$00                    ; B841
B081_B843:
    LDA CurCreature             ; B843
    ASL A                       ; B846
    ASL A                       ; B847
    ASL A                       ; B848
    TAY                         ; B849
    LDA CreatureState,Y         ; B84A
    BNE B081_B840               ; B84D
    INX                         ; B84F
    INC CurCreature             ; B850
    CPX #$08                    ; B853
    BCS B081_B85A               ; B855
    JMP B081_B843               ; B857
B081_B85A:
    INC DescentLimit            ; B85A
    INC DescentLimit            ; B85D
    DEC RowsLeft                ; B860
    RTS                         ; B863
B081_B864:
    DEC StartDelay              ; B864
    RTS                         ; B867
B081_B868:
    RTS                         ; B868
MoveFormation:
; after the start delay $05B3 and unless frozen: moves the formation offsets $057C/$058E and $058F/$0590 by the speed $058C/$058D (right; MoveFormationLeft for direction $0571 = 1), then CheckFormationTurn
    LDA StartDelay              ; B869
    BNE B081_B864               ; B86C
    LDA FreezeTimer             ; B86E
    BNE B081_B868               ; B871
    LDA FormationDir            ; B873
    BEQ B081_B87C               ; B876
    JSR MoveFormationLeft       ; B878
    RTS                         ; B87B
B081_B87C:
    LDA TravelFrac              ; B87C
    CLC                         ; B87F
    ADC FormationSpeed          ; B880
    STA TravelFrac              ; B883
    LDA TravelPixels            ; B886
    ADC FormationSpeed+1        ; B889
    STA TravelPixels            ; B88C
    LDA FormationXFrac          ; B88F
    CLC                         ; B892
    ADC FormationSpeed          ; B893
    STA FormationXFrac          ; B896
    LDA FormationX              ; B899
    ADC FormationSpeed+1        ; B89C
    STA FormationX              ; B89F
    LDA FormationScrollX        ; B8A2
    AND #$80                    ; B8A5
    STA ScrollSignBit           ; B8A7
    LDA FormationScrollFrac     ; B8AA
    SEC                         ; B8AD
    SBC FormationSpeed          ; B8AE
    STA FormationScrollFrac     ; B8B1
    LDA FormationScrollX        ; B8B4
    SBC FormationSpeed+1        ; B8B7
    STA FormationScrollX        ; B8BA
    LDA FormationScrollX        ; B8BD
    CMP #$80                    ; B8C0
    BCS B081_B8C8               ; B8C2
    JSR CheckFormationTurn      ; B8C4
    RTS                         ; B8C7
B081_B8C8:
    AND #$80                    ; B8C8
    CMP ScrollSignBit           ; B8CA
    BEQ B081_B8DA               ; B8CD
    LDA SplitPpuCtrl            ; B8CF
    EOR #$01                    ; B8D2
    STA SplitPpuCtrl            ; B8D4
    JSR CountFormationPasses    ; B8D7
B081_B8DA:
    JSR CheckFormationTurn      ; B8DA
    RTS                         ; B8DD
MoveFormationLeft:
; the same with the X offset decreasing
    LDA TravelFrac              ; B8DE
    CLC                         ; B8E1
    ADC FormationSpeed          ; B8E2
    STA TravelFrac              ; B8E5
    LDA TravelPixels            ; B8E8
    ADC FormationSpeed+1        ; B8EB
    STA TravelPixels            ; B8EE
    LDA FormationXFrac          ; B8F1
    SEC                         ; B8F4
    SBC FormationSpeed          ; B8F5
    STA FormationXFrac          ; B8F8
    LDA FormationX              ; B8FB
    SBC FormationSpeed+1        ; B8FE
    STA FormationX              ; B901
    LDA FormationScrollX        ; B904
    AND #$80                    ; B907
    STA ScrollSignBit           ; B909
    LDA FormationScrollFrac     ; B90C
    CLC                         ; B90F
    ADC FormationSpeed          ; B910
    STA FormationScrollFrac     ; B913
    LDA FormationScrollX        ; B916
    ADC FormationSpeed+1        ; B919
    STA FormationScrollX        ; B91C
    LDA FormationScrollX        ; B91F
    CMP #$80                    ; B922
    BCC B081_B92A               ; B924
    JSR CheckFormationTurn      ; B926
    RTS                         ; B929
B081_B92A:
    AND #$80                    ; B92A
    CMP ScrollSignBit           ; B92C
    BEQ B081_B93C               ; B92F
    LDA SplitPpuCtrl            ; B931
    EOR #$01                    ; B934
    STA SplitPpuCtrl            ; B936
    JSR CountFormationPasses    ; B939
B081_B93C:
    JSR CheckFormationTurn      ; B93C
    RTS                         ; B93F
CheckFormationTurn:
; when the travel $057C reaches $057B ($20 the first time): direction $0571 reversed, travel cleared
    LDA FirstTurnDone           ; B940
    BEQ B081_B95E               ; B943
    LDA TravelPixels            ; B945
    CMP TravelLimit             ; B948
    BCC B081_B95D               ; B94B
    LDA FormationDir            ; B94D
    EOR #$01                    ; B950
    STA FormationDir            ; B952
    LDA #$00                    ; B955
    STA TravelPixels            ; B957
    STA TravelFrac              ; B95A
B081_B95D:
    RTS                         ; B95D
B081_B95E:
    LDA TravelPixels            ; B95E
    CMP #$20                    ; B961
    BCC B081_B95D               ; B963
    LDA FormationDir            ; B965
    EOR #$01                    ; B968
    STA FormationDir            ; B96A
    LDA #$00                    ; B96D
    STA TravelPixels            ; B96F
    STA TravelFrac              ; B972
    LDA #$01                    ; B975
    STA FirstTurnDone           ; B977
    RTS                         ; B97A
CountFormationPasses:
; $05AA + 1; at 4: $05AB = 1 (MoveFormationDown) and the count restarts
    INC PassCount               ; B97B
    LDA PassCount               ; B97E
    CMP #$04                    ; B981
    BCS B081_B986               ; B983
    RTS                         ; B985
B081_B986:
    LDA #$01                    ; B986
    STA MoveDownFlag            ; B988
    LDA #$00                    ; B98B
    STA PassCount               ; B98D
    RTS                         ; B990
DrawScore:
; AddScoreAndDraw with 0
    LDA #$00                    ; B991
    STA ScoreAdd                ; B993
    JSR AddScoreAndDraw         ; B996
    RTS                         ; B999
SetLevelBackdrop:
; colour from the table at $B9B9 by level into entry 0 of the eight palettes ($0400-$041C)
    LDY LevelNumber             ; B99A
    LDA B081_B9B9,Y             ; B99D
    STA PaletteBuffer           ; B9A0
    STA PaletteBytes+4          ; B9A3
    STA PaletteBytes+8          ; B9A6
    STA PaletteBytes+12         ; B9A9
    STA PaletteBytes+16         ; B9AC
    STA PaletteBytes+20         ; B9AF
    STA PaletteBytes+24         ; B9B2
    STA PaletteBytes+28         ; B9B5
    RTS                         ; B9B8
B081_B9B9:
; data region $1039B9-$1039B9 (unused): bank 081 $B9B9: entry 0 ($21) of the backdrop colour table read by LDA $B9B9,Y at $B99D in SetLevelBackdrop with Y = LevelNumber $057E; the level is 1-9 whenever the routine runs (called at $AA50 after LevelNumber is set to 1 at $AA00/$AB51 or INC to 2-9 at $B9F9; 10 ends the game at $B9FF), so entry 0 is never read. Its only read flag is the dummy read after the RTS at $B9B8
    .byte $21,$21
; data region $1039BB-$1039C2 (table): bank 081 $B9B9: backdrop colour of levels 1-9, read by SetLevelBackdrop ($B99A)
    .byte $13,$03,$13,$03,$21,$03,$13,$21
SetLevelStage:
; stage number $52 from the table at $B9CC by level $057E
    LDY LevelNumber             ; B9C3
    LDA B081_B9CC,Y             ; B9C6
    STA StageNumber             ; B9C9
    RTS                         ; B9CB
B081_B9CC:
; data region $1039CC-$1039CC (unused): bank 081 $B9CC: entry 0 ($01) of the stage number table read by LDA $B9CC,Y at $B9C6 in SetLevelStage with Y = LevelNumber $057E; the level is 1-9 whenever the routine runs (called at $AA4A after LevelNumber is set to 1 at $AA00/$AB51 or INC to 2-9 at $B9F9; 10 ends the game at $B9FF), so entry 0 is never read. Its only read flag is the dummy read after the RTS at $B9CB
    .byte $01,$01
; data region $1039CE-$1039D5 (table): bank 081 $B9CC: stage number of levels 1-9, read by SetLevelStage ($B9C3)
    .byte $01,$01,$02,$02,$02,$03,$03,$03
B081_B9D6:
    RTS                         ; B9D6
CheckFormationCleared:
; when no creature is left next level (state $43), once the level number reaches 10 the final screen ($05B2 = 2, state $46)
    LDA #$00                    ; B9D7
    STA CurCreature             ; B9D9
B081_B9DC:
    LDA CurCreature             ; B9DC
    ASL A                       ; B9DF
    ASL A                       ; B9E0
    ASL A                       ; B9E1
    TAY                         ; B9E2
    LDA CreatureState,Y         ; B9E3
    BNE B081_B9D6               ; B9E6
    INC CurCreature             ; B9E8
    LDA CurCreature             ; B9EB
    CMP #$20                    ; B9EE
    BCS B081_B9F5               ; B9F0
    JMP B081_B9DC               ; B9F2
B081_B9F5:
    LDA #$00                    ; B9F5
    STA IRQEnable               ; B9F7
    INC LevelNumber             ; B9F9
    LDA LevelNumber             ; B9FC
    CMP #$0A                    ; B9FF
    BCS B081_BA0C               ; BA01
    JSR ClearAllObjects         ; BA03
    LDA #$43                    ; BA06
    JSR SetStateMajor           ; BA08
    RTS                         ; BA0B
B081_BA0C:
    LDA #$00                    ; BA0C
    STA ScreenTimer             ; BA0E
    LDA #$02                    ; BA11
    STA InfoScreenKind          ; BA13
    JSR ClearAllObjects         ; BA16
    LDA #$46                    ; BA19
    JSR SetStateMajor           ; BA1B
    RTS                         ; BA1E
B081_BA1F:
    RTS                         ; BA1F
InsertTopScore:
; score $05A5/$05A4 against the eight entries at $0720; overwrites the first lower entry with score and level (the entries below are not moved down)
    LDY #$00                    ; BA20
B081_BA22:
    LDA TopScoreHi,Y            ; BA22
    CMP Score+1                 ; BA25
    BCS B081_BA3D               ; BA28
    LDA Score+1                 ; BA2A
    STA TopScoreHi,Y            ; BA2D
    LDA Score                   ; BA30
    STA TopScoreLo,Y            ; BA33
    LDA LevelNumber             ; BA36
    STA TopScoreLevel,Y         ; BA39
    RTS                         ; BA3C
B081_BA3D:
    CMP Score+1                 ; BA3D
    BEQ B081_BA4C               ; BA40
    INY                         ; BA42
    INY                         ; BA43
    INY                         ; BA44
    CPY #$18                    ; BA45
    BCS B081_BA1F               ; BA47
    JMP B081_BA22               ; BA49
B081_BA4C:
    LDA TopScoreLo,Y            ; BA4C
    CMP Score                   ; BA4F
    BCS B081_BA67               ; BA52
    LDA Score+1                 ; BA54
    STA TopScoreHi,Y            ; BA57
    LDA Score                   ; BA5A
    STA TopScoreLo,Y            ; BA5D
    LDA LevelNumber             ; BA60
    STA TopScoreLevel,Y         ; BA63
    RTS                         ; BA66
B081_BA67:
    INY                         ; BA67
    INY                         ; BA68
    INY                         ; BA69
    CPY #$18                    ; BA6A
    BCS B081_BA1F               ; BA6C
    JMP B081_BA22               ; BA6E
B081_BA71:
    .byte $00
B081_BA72:
    .byte $08
; data region $103A73-$103A78 (table): bank 081 $BA71: digit tile sources 0-9, read by DrawPlayerScoreOnTable ($BBE8) for the score digits
    .byte $02,$08,$04,$08,$06,$08,$08,$08,$0A,$08
; data region $103A7D-$103A84 (table): bank 081 $BA71: digit tile sources 0-9, read by DrawPlayerScoreOnTable ($BBE8) for the score digits
    .byte $0C,$08,$0E,$08,$10,$08,$12,$08
B081_BA85:
    .byte $40
B081_BA86:
    .byte $08,$42,$08,$44,$08,$46,$08,$48,$08,$4A,$08,$4C,$08,$4E,$08,$50
    .byte $08
; data region $103A97-$103A98 (table): bank 081 $BA85: digit tile sources 0-9, read by DrawTopScoreTable ($BAB9) for the score digits
    .byte $52,$08
B081_BA99:
    .byte $96
B081_BA9A:
    .byte $02,$16,$03,$96,$03,$16,$04,$96,$04,$16,$05,$96,$05,$16,$06
B081_BAA9:
    .byte $B4
B081_BAAA:
    .byte $02,$34,$03,$B4,$03,$34,$04,$B4,$04,$34,$05,$B4,$05,$34,$06
DrawTopScoreTable:
; eight entries of $0720: five score digits, a last digit and the level, as tiles at the offsets from $BA99
    LDA #$00                    ; BAB9
    STA TopScoreOffset          ; BABB
    STA TopScoreEntry           ; BABE
B081_BAC1:
    LDY TopScoreOffset          ; BAC1
    LDA TopScoreHi,Y            ; BAC4
    STA DivDividend+1           ; BAC7
    LDA TopScoreLo,Y            ; BACA
    STA DivDividend             ; BACD
    LDA #$10                    ; BAD0
    STA DivDivisor              ; BAD2
    LDA #$27                    ; BAD5
    STA DivDivisor+1            ; BAD7
    JSR DivideKeepRemainder     ; BADA
    LDA $00                     ; BADD
    ASL A                       ; BADF
    TAY                         ; BAE0
    LDA B081_BA85,Y             ; BAE1
    STA BlockSrcLo              ; BAE4
    LDA B081_BA86,Y             ; BAE7
    STA BlockSrcHi              ; BAEA
    LDA TopScoreEntry           ; BAED
    ASL A                       ; BAF0
    TAY                         ; BAF1
    LDA B081_BA99,Y             ; BAF2
    STA BlockPpuLo              ; BAF5
    LDA B081_BA9A,Y             ; BAF8
    STA BlockPpuHi              ; BAFB
    LDA #$01                    ; BAFE
    STA BlockWidth              ; BB00
    STA BlockHeight             ; BB03
    JSR QueueTileBlock          ; BB06
    LDA #$E8                    ; BB09
    STA DivDivisor              ; BB0B
    LDA #$03                    ; BB0E
    STA DivDivisor+1            ; BB10
    JSR DivideKeepRemainder     ; BB13
    LDA $00                     ; BB16
    ASL A                       ; BB18
    TAY                         ; BB19
    LDA B081_BA85,Y             ; BB1A
    STA BlockSrcLo              ; BB1D
    LDA B081_BA86,Y             ; BB20
    STA BlockSrcHi              ; BB23
    LDA BlockPpuLo              ; BB26
    CLC                         ; BB29
    ADC #$02                    ; BB2A
    STA BlockPpuLo              ; BB2C
    JSR QueueTileBlock          ; BB2F
    LDA #$64                    ; BB32
    STA DivDivisor              ; BB34
    LDA #$00                    ; BB37
    STA DivDivisor+1            ; BB39
    JSR DivideKeepRemainder     ; BB3C
    LDA $00                     ; BB3F
    ASL A                       ; BB41
    TAY                         ; BB42
    LDA B081_BA85,Y             ; BB43
    STA BlockSrcLo              ; BB46
    LDA B081_BA86,Y             ; BB49
    STA BlockSrcHi              ; BB4C
    LDA BlockPpuLo              ; BB4F
    CLC                         ; BB52
    ADC #$02                    ; BB53
    STA BlockPpuLo              ; BB55
    JSR QueueTileBlock          ; BB58
    LDA #$0A                    ; BB5B
    STA DivDivisor              ; BB5D
    LDA #$00                    ; BB60
    STA DivDivisor+1            ; BB62
    JSR DivideKeepRemainder     ; BB65
    LDA $00                     ; BB68
    ASL A                       ; BB6A
    TAY                         ; BB6B
    LDA B081_BA85,Y             ; BB6C
    STA BlockSrcLo              ; BB6F
    LDA B081_BA86,Y             ; BB72
    STA BlockSrcHi              ; BB75
    LDA BlockPpuLo              ; BB78
    CLC                         ; BB7B
    ADC #$02                    ; BB7C
    STA BlockPpuLo              ; BB7E
    JSR QueueTileBlock          ; BB81
    LDA DivDividend             ; BB84
    ASL A                       ; BB87
    TAY                         ; BB88
    LDA B081_BA85,Y             ; BB89
    STA BlockSrcLo              ; BB8C
    LDA B081_BA86,Y             ; BB8F
    STA BlockSrcHi              ; BB92
    LDA BlockPpuLo              ; BB95
    CLC                         ; BB98
    ADC #$02                    ; BB99
    STA BlockPpuLo              ; BB9B
    JSR QueueTileBlock          ; BB9E
    LDY TopScoreOffset          ; BBA1
    LDA TopScoreLevel,Y         ; BBA4
    ASL A                       ; BBA7
    TAY                         ; BBA8
    LDA B081_BA85,Y             ; BBA9
    STA BlockSrcLo              ; BBAC
    LDA B081_BA86,Y             ; BBAF
    STA BlockSrcHi              ; BBB2
    LDA TopScoreEntry           ; BBB5
    ASL A                       ; BBB8
    TAY                         ; BBB9
    LDA B081_BAA9,Y             ; BBBA
    STA BlockPpuLo              ; BBBD
    LDA B081_BAAA,Y             ; BBC0
    STA BlockPpuHi              ; BBC3
    LDA #$01                    ; BBC6
    STA BlockWidth              ; BBC8
    STA BlockHeight             ; BBCB
    JSR QueueTileBlock          ; BBCE
    LDA TopScoreOffset          ; BBD1
    CLC                         ; BBD4
    ADC #$03                    ; BBD5
    STA TopScoreOffset          ; BBD7
    INC TopScoreEntry           ; BBDA
    LDA TopScoreEntry           ; BBDD
    CMP #$08                    ; BBE0
    BCS B081_BBE7               ; BBE2
    JMP B081_BAC1               ; BBE4
B081_BBE7:
    RTS                         ; BBE7
DrawPlayerScoreOnTable:
; score $05A4/$05A5 as digits at offset $06A6
    LDA Score                   ; BBE8
    STA DivDividend             ; BBEB
    LDA Score+1                 ; BBEE
    STA DivDividend+1           ; BBF1
    LDA #$10                    ; BBF4
    STA DivDivisor              ; BBF6
    LDA #$27                    ; BBF9
    STA DivDivisor+1            ; BBFB
    JSR DivideKeepRemainder     ; BBFE
    LDA $00                     ; BC01
    ASL A                       ; BC03
    TAY                         ; BC04
    LDA B081_BA71,Y             ; BC05
    STA BlockSrcLo              ; BC08
    LDA B081_BA72,Y             ; BC0B
    STA BlockSrcHi              ; BC0E
    LDA #$A6                    ; BC11
    STA BlockPpuLo              ; BC13
    LDA #$06                    ; BC16
    STA BlockPpuHi              ; BC18
    LDA #$01                    ; BC1B
    STA BlockWidth              ; BC1D
    STA BlockHeight             ; BC20
    JSR QueueTileBlock          ; BC23
    LDA #$E8                    ; BC26
    STA DivDivisor              ; BC28
    LDA #$03                    ; BC2B
    STA DivDivisor+1            ; BC2D
    JSR DivideKeepRemainder     ; BC30
    LDA $00                     ; BC33
    ASL A                       ; BC35
    TAY                         ; BC36
    LDA B081_BA71,Y             ; BC37
    STA BlockSrcLo              ; BC3A
    LDA B081_BA72,Y             ; BC3D
    STA BlockSrcHi              ; BC40
    LDA BlockPpuLo              ; BC43
    CLC                         ; BC46
    ADC #$02                    ; BC47
    STA BlockPpuLo              ; BC49
    JSR QueueTileBlock          ; BC4C
    LDA #$64                    ; BC4F
    STA DivDivisor              ; BC51
    LDA #$00                    ; BC54
    STA DivDivisor+1            ; BC56
    JSR DivideKeepRemainder     ; BC59
    LDA $00                     ; BC5C
    ASL A                       ; BC5E
    TAY                         ; BC5F
    LDA B081_BA71,Y             ; BC60
    STA BlockSrcLo              ; BC63
    LDA B081_BA72,Y             ; BC66
    STA BlockSrcHi              ; BC69
    LDA BlockPpuLo              ; BC6C
    CLC                         ; BC6F
    ADC #$02                    ; BC70
    STA BlockPpuLo              ; BC72
    JSR QueueTileBlock          ; BC75
    LDA #$0A                    ; BC78
    STA DivDivisor              ; BC7A
    LDA #$00                    ; BC7D
    STA DivDivisor+1            ; BC7F
    JSR DivideKeepRemainder     ; BC82
    LDA $00                     ; BC85
    ASL A                       ; BC87
    TAY                         ; BC88
    LDA B081_BA71,Y             ; BC89
    STA BlockSrcLo              ; BC8C
    LDA B081_BA72,Y             ; BC8F
    STA BlockSrcHi              ; BC92
    LDA BlockPpuLo              ; BC95
    CLC                         ; BC98
    ADC #$02                    ; BC99
    STA BlockPpuLo              ; BC9B
    JSR QueueTileBlock          ; BC9E
    LDA DivDividend             ; BCA1
    ASL A                       ; BCA4
    TAY                         ; BCA5
    LDA B081_BA71,Y             ; BCA6
    STA BlockSrcLo              ; BCA9
    LDA B081_BA72,Y             ; BCAC
    STA BlockSrcHi              ; BCAF
    LDA BlockPpuLo              ; BCB2
    CLC                         ; BCB5
    ADC #$02                    ; BCB6
    STA BlockPpuLo              ; BCB8
    JSR QueueTileBlock          ; BCBB
    RTS                         ; BCBE
LoseLife:
; lives $05A2/$05A3 (decimal) minus one; restart the level (state $43), or game over ($05B2 = 1, state $46)
    LDA LivesOnes               ; BCBF
    BEQ B081_BCD2               ; BCC2
    DEC LivesOnes               ; BCC4
    LDA LivesOnes               ; BCC7
    BEQ B081_BCE0               ; BCCA
    LDA #$43                    ; BCCC
    JSR SetStateMajor           ; BCCE
    RTS                         ; BCD1
B081_BCD2:
    DEC LivesTens               ; BCD2
    LDA #$09                    ; BCD5
    STA LivesOnes               ; BCD7
    LDA #$43                    ; BCDA
    JSR SetStateMajor           ; BCDC
    RTS                         ; BCDF
B081_BCE0:
    LDA LivesTens               ; BCE0
    BEQ B081_BCEB               ; BCE3
    LDA #$43                    ; BCE5
    JSR SetStateMajor           ; BCE7
    RTS                         ; BCEA
B081_BCEB:
    LDA #$01                    ; BCEB
    STA InfoScreenKind          ; BCED
    LDA #$46                    ; BCF0
    JSR SetStateMajor           ; BCF2
    RTS                         ; BCF5
DrawInfoScreenText:
; jumps through the table after JumpTableA by $05B2: points table, game over or final text
    LDA InfoScreenKind          ; BCF6
    AND #$0F                    ; BCF9
    JSR JumpTableA              ; BCFB
    .word DrawPointsScreenText  ; BCFE
    .word DrawGameOverText      ; BD00
; data region $103D02-$103D03 (table): bank 081 $BCFE: jump table of DrawInfoScreenText, entry 2 ($05B2 = 2 set at $BA13 after level 9, the final screen)
    .word DrawFinalText         ; BD02
DrawPointsScreenText:
; eight 16x1 tile blocks with QueueTileBlockAndWait ($05B2 = 0, after the title)
    LDA #$00                    ; BD04
    STA BlockSrcLo              ; BD06
    LDA #$08                    ; BD09
    STA BlockSrcHi              ; BD0B
    LDA #$90                    ; BD0E
    STA BlockPpuLo              ; BD10
    LDA #$02                    ; BD13
    STA BlockPpuHi              ; BD15
    LDA #$10                    ; BD18
    STA BlockWidth              ; BD1A
    LDA #$01                    ; BD1D
    STA BlockHeight             ; BD1F
    JSR QueueTileBlockAndWait   ; BD22
    LDA #$40                    ; BD25
    STA BlockSrcLo              ; BD27
    LDA #$08                    ; BD2A
    STA BlockSrcHi              ; BD2C
    LDA #$D0                    ; BD2F
    STA BlockPpuLo              ; BD31
    LDA #$02                    ; BD34
    STA BlockPpuHi              ; BD36
    JSR QueueTileBlockAndWait   ; BD39
    LDA #$80                    ; BD3C
    STA BlockSrcLo              ; BD3E
    LDA #$08                    ; BD41
    STA BlockSrcHi              ; BD43
    LDA #$10                    ; BD46
    STA BlockPpuLo              ; BD48
    LDA #$03                    ; BD4B
    STA BlockPpuHi              ; BD4D
    JSR QueueTileBlockAndWait   ; BD50
    LDA #$C0                    ; BD53
    STA BlockSrcLo              ; BD55
    LDA #$08                    ; BD58
    STA BlockSrcHi              ; BD5A
    LDA #$50                    ; BD5D
    STA BlockPpuLo              ; BD5F
    LDA #$03                    ; BD62
    STA BlockPpuHi              ; BD64
    JSR QueueTileBlockAndWait   ; BD67
    LDA #$00                    ; BD6A
    STA BlockSrcLo              ; BD6C
    LDA #$09                    ; BD6F
    STA BlockSrcHi              ; BD71
    LDA #$90                    ; BD74
    STA BlockPpuLo              ; BD76
    LDA #$03                    ; BD79
    STA BlockPpuHi              ; BD7B
    JSR QueueTileBlockAndWait   ; BD7E
    LDA #$40                    ; BD81
    STA BlockSrcLo              ; BD83
    LDA #$09                    ; BD86
    STA BlockSrcHi              ; BD88
    LDA #$D0                    ; BD8B
    STA BlockPpuLo              ; BD8D
    LDA #$03                    ; BD90
    STA BlockPpuHi              ; BD92
    JSR QueueTileBlockAndWait   ; BD95
    LDA #$80                    ; BD98
    STA BlockSrcLo              ; BD9A
    LDA #$09                    ; BD9D
    STA BlockSrcHi              ; BD9F
    LDA #$10                    ; BDA2
    STA BlockPpuLo              ; BDA4
    LDA #$04                    ; BDA7
    STA BlockPpuHi              ; BDA9
    JSR QueueTileBlockAndWait   ; BDAC
    LDA #$C0                    ; BDAF
    STA BlockSrcLo              ; BDB1
    LDA #$09                    ; BDB4
    STA BlockSrcHi              ; BDB6
    LDA #$50                    ; BDB9
    STA BlockPpuLo              ; BDBB
    LDA #$04                    ; BDBE
    STA BlockPpuHi              ; BDC0
    JSR QueueTileBlockAndWait   ; BDC3
    RTS                         ; BDC6
DrawGameOverText:
; three 24x1 tile blocks ($05B2 = 1, after the last life)
    LDA #$00                    ; BDC7
    STA BlockSrcLo              ; BDC9
    LDA #$0A                    ; BDCC
    STA BlockSrcHi              ; BDCE
    LDA #$48                    ; BDD1
    STA BlockPpuLo              ; BDD3
    LDA #$03                    ; BDD6
    STA BlockPpuHi              ; BDD8
    LDA #$18                    ; BDDB
    STA BlockWidth              ; BDDD
    LDA #$01                    ; BDE0
    STA BlockHeight             ; BDE2
    JSR QueueTileBlockAndWait   ; BDE5
    LDA #$40                    ; BDE8
    STA BlockSrcLo              ; BDEA
    LDA #$0A                    ; BDED
    STA BlockSrcHi              ; BDEF
    LDA #$88                    ; BDF2
    STA BlockPpuLo              ; BDF4
    LDA #$03                    ; BDF7
    STA BlockPpuHi              ; BDF9
    JSR QueueTileBlockAndWait   ; BDFC
    LDA #$80                    ; BDFF
    STA BlockSrcLo              ; BE01
    LDA #$0A                    ; BE04
    STA BlockSrcHi              ; BE06
    LDA #$C8                    ; BE09
    STA BlockPpuLo              ; BE0B
    LDA #$03                    ; BE0E
    STA BlockPpuHi              ; BE10
    JSR QueueTileBlockAndWait   ; BE13
    RTS                         ; BE16
DrawFinalText:
; two 12x1 tile blocks ($05B2 = 2, set by CheckFormationCleared)
    LDA #$C0                    ; BE17
    STA BlockSrcLo              ; BE19
    LDA #$0A                    ; BE1C
    STA BlockSrcHi              ; BE1E
    LDA #$54                    ; BE21
    STA BlockPpuLo              ; BE23
    LDA #$03                    ; BE26
    STA BlockPpuHi              ; BE28
    LDA #$0C                    ; BE2B
    STA BlockWidth              ; BE2D
    LDA #$01                    ; BE30
    STA BlockHeight             ; BE32
    JSR QueueTileBlockAndWait   ; BE35
    LDA #$00                    ; BE38
    STA BlockSrcLo              ; BE3A
    LDA #$0B                    ; BE3D
    STA BlockSrcHi              ; BE3F
    LDA #$94                    ; BE42
    STA BlockPpuLo              ; BE44
    LDA #$03                    ; BE47
    STA BlockPpuHi              ; BE49
    JSR QueueTileBlockAndWait   ; BE4C
    RTS                         ; BE4F
QueueTileBlockAndWait:
; QueueScreenBlockX2 with the block in $0573-$0578, then ends the frame and WaitNMI
    LDA BlockSrcLo              ; BE50
    STA $04                     ; BE53
    LDA BlockSrcHi              ; BE55
    STA $05                     ; BE58
    LDA BlockPpuLo              ; BE5A
    STA $02                     ; BE5D
    LDA BlockPpuHi              ; BE5F
    STA $03                     ; BE62
    LDA BlockWidth              ; BE64
    STA $06                     ; BE67
    LDA BlockHeight             ; BE69
    STA $07                     ; BE6C
    JSR QueueScreenBlockX2      ; BE6E
    LDA NMIFlag                 ; BE71
    AND #$7F                    ; BE73
    STA NMIFlag                 ; BE75
    JSR WaitNMI                 ; BE77
    RTS                         ; BE7A
RunInfoScreen:
; jumps through the table after JumpTableA by $05B2
    LDA InfoScreenKind          ; BE7B
    AND #$0F                    ; BE7E
    JSR JumpTableA              ; BE80
    .word WaitPointsScreen      ; BE83
    .word WaitGameOverScreen    ; BE85
; data region $103E87-$103E88 (table): bank 081 $BE83: jump table of RunInfoScreen, entry 2 ($05B2 = 2 set at $BA13 after level 9)
    .word WaitFinalScreen       ; BE87
WaitPointsScreen:
; after $FF frames ($05B1) back to the title (state $41)
    LDA ScreenTimer             ; BE89
    CMP #$FF                    ; BE8C
    BNE B081_BE95               ; BE8E
    LDA #$41                    ; BE90
    JSR SetStateMajor           ; BE92
B081_BE95:
    RTS                         ; BE95
WaitGameOverScreen:
; after $FF frames InsertTopScore and state $48
    LDA ScreenTimer             ; BE96
    CMP #$FF                    ; BE99
    BNE B081_BEAA               ; BE9B
    LDA #$00                    ; BE9D
    STA ScreenTimer             ; BE9F
    JSR InsertTopScore          ; BEA2
    LDA #$48                    ; BEA5
    JSR SetStateMajor           ; BEA7
B081_BEAA:
    RTS                         ; BEAA
WaitFinalScreen:
; after $FF frames InsertTopScore and state $48
    LDA ScreenTimer             ; BEAB
    CMP #$FF                    ; BEAE
    BNE B081_BEBF               ; BEB0
    LDA #$00                    ; BEB2
    STA ScreenTimer             ; BEB4
    JSR InsertTopScore          ; BEB7
    LDA #$48                    ; BEBA
    JSR SetStateMajor           ; BEBC
B081_BEBF:
    RTS                         ; BEBF
SpawnPauseMessage:
; object type $0B at X $78, Y $80 in slots 1-2; called from the fixed bank ($E8F6)
    LDY #$00                    ; BEC0
    LDA #$0B                    ; BEC2
    STA SpawnType               ; BEC4
    LDA #$00                    ; BEC7
    STA SpawnAction             ; BEC9
    LDA #$00                    ; BECC
    STA SpawnAnimSet            ; BECE
    LDA #$00                    ; BED1
    STA SpawnAngle              ; BED3
    LDA #$80                    ; BED6
    STA SpawnY                  ; BED8
    LDA #$00                    ; BEDB
    STA SpawnYHi                ; BEDD
    LDA #$78                    ; BEE0
    STA SpawnX                  ; BEE2
    LDA #$00                    ; BEE5
    STA SpawnXHi                ; BEE7
    LDA #$00                    ; BEEA
    STA SpawnHitClass           ; BEEC
    LDA #$00                    ; BEEF
    STA SpawnFlags              ; BEF1
    LDA #$FF                    ; BEF4
    STA SpawnHealth             ; BEF6
    LDA #$00                    ; BEF9
    STA SpawnDamage             ; BEFB
    LDA #$0A                    ; BEFE
    STA SpawnSpriteAttr         ; BF00
    LDA #$02                    ; BF03
    STA SpawnProBank            ; BF05
    LDA #$00                    ; BF08
    STA SpawnFrameBank          ; BF0A
    LDA #$00                    ; BF0D
    STA SpawnByte15             ; BF0F
    LDA #$42                    ; BF12
    STA $04                     ; BF14
    LDA #$0C                    ; BF16
    STA $05                     ; BF18
    JSR SpawnObjectSlots1to2    ; BF1A
    RTS                         ; BF1D
; data region $103F1E-$103F1E (other): bank 081 $BF1E: the first byte of the $00 fill after the last code of the bank (RTS at $BF1D) that the next line identifies up to $BFFF; no operand, word or immediate pair in banks 080-08F gives $BF1E. Its only read flag is the dummy read after that RTS
    .byte $00
; data region $103F1F-$103FFF (other): bank 081 $BF1F-$BFFF: $00 fill after the last code of the bank up to the end of the 8 KB bank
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
    .byte $00
