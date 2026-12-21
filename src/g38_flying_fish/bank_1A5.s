; Flying Fish -- bank $1A5, file $34A000-$34BFFF, CPU $A000-$BFFF
; code 3969 bytes, CPU data 525, graphics 0, untouched 3937
.segment "BANK_1A5"

    .byte $0A
B1A5_A001:
    .addr B1A5_A023             ; A001
    .addr B1A5_A11F             ; A003
    .addr B1A5_A146             ; A005
    .addr B1A5_A187             ; A007
    .addr B1A5_A21F             ; A009
    .addr B1A5_A2A8             ; A00B
    .addr B1A5_A340             ; A00D
    .addr B1A5_A3E3             ; A00F
    .addr B1A5_A438             ; A011
    .addr B1A5_A48D             ; A013
    .addr B1A5_A543             ; A015
    .addr B1A5_A5AA             ; A017
    .addr B1A5_A61A             ; A019
    .addr B1A5_A66D             ; A01B
    .addr B1A5_A6C0             ; A01D
    .addr B1A5_A713             ; A01F
    .addr B1A5_A766             ; A021
B1A5_A023:
    .addr B1A5_A025             ; A023
B1A5_A025:
    .addr B1A5_A027             ; A025
B1A5_A027:
    .addr B1A5_A029             ; A027
B1A5_A029:
    .addr B1A5_A041             ; A029
    .byte $10,$01,$00,$00,$00,$00,$00,$01,$FF
B1A5_A034:
    LDA CatchPause              ; A034
    BNE B1A5_A03C               ; A037
    JMP MovePlayerDown          ; A039
B1A5_A03C:
    DEC CatchPause              ; A03C
    RTS                         ; A03F
B1A5_A040:
    RTS                         ; A040
B1A5_A041:
    LDA PlayStarted             ; A041
    BEQ B1A5_A040               ; A044
    JSR RandomNext              ; A046
    JSR CheckPlayerCatch        ; A049
    LDA ObjConvert,X            ; A04C
    ORA #$10                    ; A04F
    STA ObjConvert,X            ; A051
    LDA CatchState              ; A054
    STA ObjAnimFrame,X          ; A057
    LDA CatchState              ; A05A
    CMP #$01                    ; A05D
    BEQ B1A5_A034               ; A05F
    CMP #$02                    ; A061
    BEQ B1A5_A0C6               ; A063
    LDA PlayerJumpState         ; A065
    CMP #$01                    ; A068
    BEQ B1A5_A0A1               ; A06A
    CMP #$02                    ; A06C
    BEQ MovePlayerDown          ; A06E
    LDA PadHeld                 ; A070
    AND #$01                    ; A072
    BEQ B1A5_A083               ; A074
    LDA PlayerX                 ; A076
    CMP #$E8                    ; A079
    BCS B1A5_A083               ; A07B
    CLC                         ; A07D
    ADC #$03                    ; A07E
    STA PlayerX                 ; A080
B1A5_A083:
    LDA PadHeld                 ; A083
    AND #$02                    ; A085
    BEQ B1A5_A096               ; A087
    LDA PlayerX                 ; A089
    CMP #$0A                    ; A08C
    BCC B1A5_A096               ; A08E
    SEC                         ; A090
    SBC #$03                    ; A091
    STA PlayerX                 ; A093
B1A5_A096:
    LDA PadHeld                 ; A096
    AND #$80                    ; A098
    BEQ ApplyPlayerPos          ; A09A
    LDA #$01                    ; A09C
    STA PlayerJumpState         ; A09E
B1A5_A0A1:
    LDA PlayerY                 ; A0A1
    CMP #$20                    ; A0A4
    BCC MovePlayerDown          ; A0A6
    SEC                         ; A0A8
    SBC #$08                    ; A0A9
    STA PlayerY                 ; A0AB
    JMP ApplyPlayerPos          ; A0AE
MovePlayerDown:
; evidence: sets $0571=2, adds 8 to player Y $0570 while below $A8, then ApplyPlayerPos
    LDA #$02                    ; A0B1
    STA PlayerJumpState         ; A0B3
    LDA PlayerY                 ; A0B6
    CMP #$A8                    ; A0B9
    BCS B1A5_A0F2               ; A0BB
    CLC                         ; A0BD
    ADC #$08                    ; A0BE
    STA PlayerY                 ; A0C0
    JMP ApplyPlayerPos          ; A0C3
B1A5_A0C6:
    LDA #$02                    ; A0C6
    STA PlayerJumpState         ; A0C8
    LDA PlayerY                 ; A0CB
    CMP #$A8                    ; A0CE
    BCS B1A5_A0DB               ; A0D0
    CLC                         ; A0D2
    ADC #$01                    ; A0D3
    STA PlayerY                 ; A0D5
    JMP ApplyPlayerPos          ; A0D8
B1A5_A0DB:
    LDA #$01                    ; A0DB
    STA RoundEndStep            ; A0DD
    INC LivesLost               ; A0E0
    JSR EraseLifeIcon           ; A0E3
    JSR ClearObject             ; A0E6
    LDA #$00                    ; A0E9
    STA CatchState              ; A0EB
    JSR DrawScore               ; A0EE
    RTS                         ; A0F1
B1A5_A0F2:
    LDA #$00                    ; A0F2
    STA PlayerJumpState         ; A0F4
    STA CatchState              ; A0F7
ApplyPlayerPos:
; evidence: sets $0A0D,X bit 7, copies $0570 to Y ($08BD/$0854) and $056F to X ($08D2/$0893)
    LDA ObjMoveMask,X           ; A0FA
    ORA #$80                    ; A0FD
B1A5_A0FF:
    STA ObjMoveMask,X           ; A0FF
B1A5_A102:
    LDA PlayerY                 ; A102
    STA ObjDispY,X              ; A105
    STA ObjYLo,X                ; A108
    LDA #$00                    ; A10B
    STA ObjYHi,X                ; A10D
    LDA PlayerX                 ; A110
    STA ObjDispX,X              ; A113
    STA ObjXLo,X                ; A116
    LDA #$00                    ; A119
    STA ObjXHi,X                ; A11B
    RTS                         ; A11E
B1A5_A11F:
; data region $34A11F-$34A11F (table): bank 1A5 $A11F: low byte of entry 0 (word $A121, the set list) of the group list $A11F of object type 1 (type table $A001 entry 1), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A120 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A11E, so its own flag proves nothing
    .addr B1A5_A121             ; A11F
B1A5_A121:
    .addr B1A5_A123             ; A121
B1A5_A123:
    .addr B1A5_A125             ; A123
B1A5_A125:
    .addr B1A5_A12E             ; A125
    .byte $10,$01,$00,$00,$00,$00,$02
B1A5_A12E:
    LDA ObjMoveMask,X           ; A12E
    ORA #$80                    ; A131
    STA ObjMoveMask,X           ; A133
    LDA PlayerY                 ; A136
    CLC                         ; A139
    ADC #$20                    ; A13A
    STA ObjDispY,X              ; A13C
    LDA PlayerX                 ; A13F
    STA ObjDispX,X              ; A142
    RTS                         ; A145
B1A5_A146:
; data region $34A146-$34A146 (table): bank 1A5 $A146: low byte of entry 0 (word $A148, the set list) of the group list $A146 of object type 2 (type table $A001 entry 2), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A147 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A145, so its own flag proves nothing
    .addr B1A5_A148             ; A146
B1A5_A148:
    .addr B1A5_A14A             ; A148
B1A5_A14A:
    .addr B1A5_A14C             ; A14A
B1A5_A14C:
    .addr B1A5_A155             ; A14C
    .byte $10,$01,$00,$00,$00,$00,$03
B1A5_A155:
    LDA PlayerY                 ; A155
    CMP #$60                    ; A158
    BCS B1A5_A174               ; A15A
    LDA ObjMoveMask,X           ; A15C
    ORA #$80                    ; A15F
    STA ObjMoveMask,X           ; A161
    LDA PlayerY                 ; A164
    CLC                         ; A167
    ADC #$60                    ; A168
    STA ObjDispY,X              ; A16A
    LDA PlayerX                 ; A16D
    STA ObjDispX,X              ; A170
    RTS                         ; A173
B1A5_A174:
    LDA ObjMoveMask,X           ; A174
    ORA #$80                    ; A177
    STA ObjMoveMask,X           ; A179
    LDA #$00                    ; A17C
    STA ObjDispX,X              ; A17E
    LDA #$B8                    ; A181
    STA ObjDispY,X              ; A183
    RTS                         ; A186
B1A5_A187:
; data region $34A187-$34A187 (table): bank 1A5 $A187: low byte of entry 0 (word $A189, the set list) of the group list $A187 of object type 3 (type table $A001 entry 3), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A188 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A186, so its own flag proves nothing
    .addr B1A5_A189             ; A187
B1A5_A189:
    .addr B1A5_A18B             ; A189
B1A5_A18B:
    .addr B1A5_A18D             ; A18B
B1A5_A18D:
    .addr B1A5_A198             ; A18D
    .byte $10,$01,$00,$00,$00,$00,$08,$09,$FF
B1A5_A198:
    LDA ObjInitByte15,X         ; A198
    BEQ B1A5_A1A7               ; A19B
    JMP B1A5_A20C               ; A19D
; data region $34A1A0-$34A1A6 (unused): code: LDA CatchState ($0574) / CMP #$02 / BEQ $A20C right after the JMP $A20C at $A19D of an object handler: the JMP always leaves, the branch would go to the same place, and nothing refers to $A1A0 (no word, immediate pair or operand), so these 7 bytes never run
    .byte $AD,$74,$05,$C9,$02,$F0,$65
B1A5_A1A7:
    LDA LaunchRecords+6         ; A1A7
    STA ObjAnimFrame,X          ; A1AA
    LDA LaunchRecords           ; A1AD
    CMP #$01                    ; A1B0
    BEQ B1A5_A20C               ; A1B2
    LDA LaunchRecords+7         ; A1B4
    BNE B1A5_A1E9               ; A1B7
    LDA LaunchRecords+1         ; A1B9
    STA ObjXLo,X                ; A1BC
    LDA LaunchRecords+2         ; A1BF
    STA ObjYLo,X                ; A1C2
    LDA #$00                    ; A1C5
    STA ObjSpeedYFrac,X         ; A1C7
    LDA LaunchRecords+3         ; A1CA
    STA ObjSpeedYLo,X           ; A1CD
    LDA #$FF                    ; A1D0
    STA ObjSpeedYHi,X           ; A1D2
    LDA #$F0                    ; A1D5
    STA ObjSpeedXFrac,X         ; A1D7
    LDA #$00                    ; A1DA
    STA ObjSpeedXLo,X           ; A1DC
    LDA #$00                    ; A1DF
    STA ObjSpeedXHi,X           ; A1E1
    LDA #$01                    ; A1E4
    STA LaunchRecords+7         ; A1E6
B1A5_A1E9:
    LDA LaunchRecords+5         ; A1E9
    STA ObjAccelYFrac,X         ; A1EC
    LDA #$00                    ; A1EF
    STA ObjAccelYLo,X           ; A1F1
    LDA #$00                    ; A1F4
    STA ObjAccelYHi,X           ; A1F6
    LDA LaunchRecords+2         ; A1F9
    CMP ObjYLo,X                ; A1FC
    BCC B1A5_A20C               ; A1FF
    LDA ObjSpeedYHi,X           ; A201
    BNE B1A5_A20B               ; A204
    LDA #$01                    ; A206
    STA LaunchRecords+6         ; A208
B1A5_A20B:
    RTS                         ; A20B
B1A5_A20C:
    LDA #$01                    ; A20C
    STA LaunchRecords           ; A20E
    LDA #$02                    ; A211
    STA LaunchRecords+6         ; A213
    LDA #$00                    ; A216
    STA ObjInitByte15,X         ; A218
    JSR ResetObjectMotion       ; A21B
    RTS                         ; A21E
B1A5_A21F:
; data region $34A21F-$34A21F (table): bank 1A5 $A21F: low byte of entry 0 (word $A221, the set list) of the group list $A21F of object type 4 (type table $A001 entry 4), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A220 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A21E, so its own flag proves nothing
    .addr B1A5_A221             ; A21F
B1A5_A221:
    .addr B1A5_A223             ; A221
B1A5_A223:
    .addr B1A5_A225             ; A223
B1A5_A225:
    .addr B1A5_A230             ; A225
    .byte $10,$01,$00,$00,$00,$00,$0A,$0B,$FF
B1A5_A230:
    LDA ObjInitByte15,X         ; A230
    BEQ B1A5_A23F               ; A233
    JMP B1A5_A295               ; A235
; data region $34A238-$34A23E (unused): code: LDA CatchState ($0574) / CMP #$02 / BEQ $A295 right after the JMP $A295 at $A235 of an object handler: the JMP always leaves, the branch would go to the same place, and nothing refers to $A238 (no word, immediate pair or operand), so these 7 bytes never run
    .byte $AD,$74,$05,$C9,$02,$F0,$56
B1A5_A23F:
    LDA LaunchRecords+14        ; A23F
    STA ObjAnimFrame,X          ; A242
    LDA LaunchRecords+8         ; A245
    CMP #$01                    ; A248
    BEQ B1A5_A295               ; A24A
    LDA LaunchRecords+15        ; A24C
    BNE B1A5_A272               ; A24F
    LDA LaunchRecords+9         ; A251
    STA ObjXLo,X                ; A254
    LDA LaunchRecords+10        ; A257
    STA ObjYLo,X                ; A25A
    LDA #$00                    ; A25D
    STA ObjSpeedYFrac,X         ; A25F
    LDA LaunchRecords+11        ; A262
    STA ObjSpeedYLo,X           ; A265
    LDA #$FF                    ; A268
    STA ObjSpeedYHi,X           ; A26A
    LDA #$01                    ; A26D
    STA LaunchRecords+15        ; A26F
B1A5_A272:
    LDA LaunchRecords+13        ; A272
    STA ObjAccelYFrac,X         ; A275
    LDA #$00                    ; A278
    STA ObjAccelYLo,X           ; A27A
    LDA #$00                    ; A27D
    STA ObjAccelYHi,X           ; A27F
    LDA LaunchRecords+10        ; A282
    CMP ObjYLo,X                ; A285
    BCC B1A5_A295               ; A288
    LDA ObjSpeedYHi,X           ; A28A
    BNE B1A5_A294               ; A28D
    LDA #$01                    ; A28F
    STA LaunchRecords+14        ; A291
B1A5_A294:
    RTS                         ; A294
B1A5_A295:
    LDA #$01                    ; A295
    STA LaunchRecords+8         ; A297
    LDA #$02                    ; A29A
    STA LaunchRecords+14        ; A29C
    LDA #$00                    ; A29F
    STA ObjInitByte15,X         ; A2A1
    JSR ResetObjectMotion       ; A2A4
    RTS                         ; A2A7
B1A5_A2A8:
; data region $34A2A8-$34A2A8 (table): bank 1A5 $A2A8: low byte of entry 0 (word $A2AA, the set list) of the group list $A2A8 of object type 5 (type table $A001 entry 5), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A2A9 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A2A7, so its own flag proves nothing
    .addr B1A5_A2AA             ; A2A8
B1A5_A2AA:
    .addr B1A5_A2AC             ; A2AA
B1A5_A2AC:
    .addr B1A5_A2AE             ; A2AC
B1A5_A2AE:
    .addr B1A5_A2B9             ; A2AE
    .byte $10,$01,$00,$00,$00,$00,$08,$09,$FF
B1A5_A2B9:
    LDA ObjInitByte15,X         ; A2B9
    BEQ B1A5_A2C8               ; A2BC
    JMP B1A5_A32D               ; A2BE
; data region $34A2C1-$34A2C7 (unused): code: LDA CatchState ($0574) / CMP #$02 / BEQ $A32D right after the JMP $A32D at $A2BE of an object handler: the JMP always leaves, the branch would go to the same place, and nothing refers to $A2C1 (no word, immediate pair or operand), so these 7 bytes never run
    .byte $AD,$74,$05,$C9,$02,$F0,$65
B1A5_A2C8:
    LDA LaunchRecords+22        ; A2C8
    STA ObjAnimFrame,X          ; A2CB
    LDA LaunchRecords+16        ; A2CE
    CMP #$01                    ; A2D1
    BEQ B1A5_A32D               ; A2D3
    LDA LaunchRecords+23        ; A2D5
    BNE B1A5_A30A               ; A2D8
    LDA LaunchRecords+17        ; A2DA
    STA ObjXLo,X                ; A2DD
    LDA LaunchRecords+18        ; A2E0
    STA ObjYLo,X                ; A2E3
    LDA #$00                    ; A2E6
    STA ObjSpeedYFrac,X         ; A2E8
    LDA LaunchRecords+19        ; A2EB
    STA ObjSpeedYLo,X           ; A2EE
    LDA #$FF                    ; A2F1
    STA ObjSpeedYHi,X           ; A2F3
    LDA #$20                    ; A2F6
    STA ObjSpeedXFrac,X         ; A2F8
    LDA #$01                    ; A2FB
    STA ObjSpeedXLo,X           ; A2FD
    LDA #$00                    ; A300
    STA ObjSpeedXHi,X           ; A302
    LDA #$01                    ; A305
    STA LaunchRecords+23        ; A307
B1A5_A30A:
    LDA LaunchRecords+21        ; A30A
    STA ObjAccelYFrac,X         ; A30D
    LDA #$00                    ; A310
    STA ObjAccelYLo,X           ; A312
    LDA #$00                    ; A315
    STA ObjAccelYHi,X           ; A317
    LDA LaunchRecords+18        ; A31A
    CMP ObjYLo,X                ; A31D
    BCC B1A5_A32D               ; A320
    LDA ObjSpeedYHi,X           ; A322
    BNE B1A5_A32C               ; A325
    LDA #$01                    ; A327
    STA LaunchRecords+22        ; A329
B1A5_A32C:
    RTS                         ; A32C
B1A5_A32D:
    LDA #$01                    ; A32D
    STA LaunchRecords+16        ; A32F
    LDA #$02                    ; A332
    STA LaunchRecords+22        ; A334
    LDA #$00                    ; A337
    STA ObjInitByte15,X         ; A339
    JSR ResetObjectMotion       ; A33C
    RTS                         ; A33F
B1A5_A340:
; data region $34A340-$34A340 (table): bank 1A5 $A340: low byte of entry 0 (word $A342, the set list) of the group list $A340 of object type 6 (type table $A001 entry 6), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A341 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A33F, so its own flag proves nothing
    .addr B1A5_A342             ; A340
B1A5_A342:
    .addr B1A5_A344             ; A342
B1A5_A344:
    .addr B1A5_A346             ; A344
B1A5_A346:
    .addr B1A5_A351             ; A346
    .byte $10,$02,$00,$00,$00,$00,$0C,$0D,$FF
B1A5_A351:
    LDA ObjInitByte15,X         ; A351
    BEQ B1A5_A360               ; A354
    JMP B1A5_A3D0               ; A356
; data region $34A359-$34A35F (unused): code: LDA CatchState ($0574) / CMP #$02 / BEQ $A3D0 right after the JMP $A3D0 at $A356 of an object handler: the JMP always leaves, the branch would go to the same place, and nothing refers to $A359 (no word, immediate pair or operand), so these 7 bytes never run
    .byte $AD,$74,$05,$C9,$02,$F0,$70
B1A5_A360:
    LDA LaunchRecords+30        ; A360
    STA ObjAnimFrame,X          ; A363
    LDA LaunchRecords+24        ; A366
    CMP #$01                    ; A369
    BEQ B1A5_A3D0               ; A36B
    LDA Level                   ; A36D
    ASL A                       ; A370
    TAY                         ; A371
    LDA B1A5_A906,Y             ; A372
    STA LaunchRecords+28        ; A375
    LDA LaunchRecords+31        ; A378
    BNE B1A5_A3AD               ; A37B
    LDA LaunchRecords+25        ; A37D
    STA ObjXLo,X                ; A380
    LDA LaunchRecords+26        ; A383
    STA ObjYLo,X                ; A386
    LDA #$00                    ; A389
    STA ObjSpeedYFrac,X         ; A38B
    LDA LaunchRecords+27        ; A38E
    STA ObjSpeedYLo,X           ; A391
    LDA #$FF                    ; A394
    STA ObjSpeedYHi,X           ; A396
    LDA #$40                    ; A399
    STA ObjSpeedXFrac,X         ; A39B
    LDA #$01                    ; A39E
    STA ObjSpeedXLo,X           ; A3A0
    LDA #$00                    ; A3A3
    STA ObjSpeedXHi,X           ; A3A5
    LDA #$01                    ; A3A8
    STA LaunchRecords+31        ; A3AA
B1A5_A3AD:
    LDA LaunchRecords+29        ; A3AD
    STA ObjAccelYFrac,X         ; A3B0
    LDA #$00                    ; A3B3
    STA ObjAccelYLo,X           ; A3B5
    LDA #$00                    ; A3B8
    STA ObjAccelYHi,X           ; A3BA
    LDA LaunchRecords+26        ; A3BD
    CMP ObjYLo,X                ; A3C0
    BCC B1A5_A3D0               ; A3C3
    LDA ObjSpeedYHi,X           ; A3C5
    BNE B1A5_A3CF               ; A3C8
    LDA #$01                    ; A3CA
    STA LaunchRecords+30        ; A3CC
B1A5_A3CF:
    RTS                         ; A3CF
B1A5_A3D0:
    LDA #$01                    ; A3D0
    STA LaunchRecords+24        ; A3D2
    LDA #$02                    ; A3D5
    STA LaunchRecords+30        ; A3D7
    LDA #$00                    ; A3DA
    STA ObjInitByte15,X         ; A3DC
    JSR ResetObjectMotion       ; A3DF
    RTS                         ; A3E2
B1A5_A3E3:
; data region $34A3E3-$34A3E3 (table): bank 1A5 $A3E3: low byte of entry 0 (word $A3E5, the set list) of the group list $A3E3 of object type 7 (type table $A001 entry 7), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3E4 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3E2, so its own flag proves nothing
    .addr B1A5_A3E5             ; A3E3
B1A5_A3E5:
    .addr B1A5_A3E7             ; A3E5
B1A5_A3E7:
    .addr B1A5_A3EB             ; A3E7
    .addr B1A5_A40B             ; A3E9
B1A5_A3EB:
    .addr B1A5_A3F4             ; A3EB
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A3F4:
    LDA CatchState              ; A3F4
    CMP #$02                    ; A3F7
    BNE B1A5_A40A               ; A3F9
    LDA #$01                    ; A3FB
    STA ObjAction,X             ; A3FD
    LDA ObjConvert,X            ; A400
    AND #$8F                    ; A403
    ORA #$80                    ; A405
    STA ObjConvert,X            ; A407
B1A5_A40A:
    RTS                         ; A40A
B1A5_A40B:
; data region $34A40B-$34A40B (table): bank 1A5 $A40B: low byte of the handler word $A417 at +0 of action record $A40B (object type 7, group 0, set 0, action 1: entry 1 of action list $A3E7), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A40C at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A417 runs), so this byte is really read; it is also the discarded read after the RTS at $A40A, which is why its own flag proves nothing
    .addr B1A5_A417             ; A40B
    .byte $10,$04,$00,$00,$00,$00,$10,$11,$12,$13
B1A5_A417:
    LDA CatchState              ; A417
    BEQ B1A5_A434               ; A41A
    LDA ObjMoveMask,X           ; A41C
    ORA #$80                    ; A41F
    STA ObjMoveMask,X           ; A421
    LDA PlayerY                 ; A424
    CLC                         ; A427
    ADC #$16                    ; A428
    STA ObjDispY,X              ; A42A
    LDA PlayerX                 ; A42D
    STA ObjDispX,X              ; A430
    RTS                         ; A433
B1A5_A434:
    JSR ClearObject             ; A434
    RTS                         ; A437
B1A5_A438:
; data region $34A438-$34A438 (table): bank 1A5 $A438: low byte of entry 0 (word $A43A, the set list) of the group list $A438 of object type 8 (type table $A001 entry 8), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A439 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A437, so its own flag proves nothing
    .addr B1A5_A43A             ; A438
B1A5_A43A:
    .addr B1A5_A43C             ; A43A
B1A5_A43C:
    .addr B1A5_A440             ; A43C
    .addr B1A5_A460             ; A43E
B1A5_A440:
    .addr B1A5_A449             ; A440
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A449:
    LDA CatchState              ; A449
    CMP #$02                    ; A44C
    BNE B1A5_A45F               ; A44E
    LDA #$01                    ; A450
    STA ObjAction,X             ; A452
    LDA ObjConvert,X            ; A455
    AND #$8F                    ; A458
    ORA #$80                    ; A45A
    STA ObjConvert,X            ; A45C
B1A5_A45F:
    RTS                         ; A45F
B1A5_A460:
; data region $34A460-$34A460 (table): bank 1A5 $A460: low byte of the handler word $A46C at +0 of action record $A460 (object type 8, group 0, set 0, action 1: entry 1 of action list $A43C), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A461 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A46C runs), so this byte is really read; it is also the discarded read after the RTS at $A45F, which is why its own flag proves nothing
    .addr B1A5_A46C             ; A460
    .byte $10,$04,$00,$00,$00,$00,$14,$15,$16,$17
B1A5_A46C:
    LDA CatchState              ; A46C
    BEQ B1A5_A489               ; A46F
    LDA ObjMoveMask,X           ; A471
    ORA #$80                    ; A474
    STA ObjMoveMask,X           ; A476
    LDA PlayerY                 ; A479
    CLC                         ; A47C
    ADC #$0F                    ; A47D
    STA ObjDispY,X              ; A47F
    LDA PlayerX                 ; A482
    STA ObjDispX,X              ; A485
    RTS                         ; A488
B1A5_A489:
    JSR ClearObject             ; A489
    RTS                         ; A48C
B1A5_A48D:
; data region $34A48D-$34A48D (table): bank 1A5 $A48D: low byte of entry 0 (word $A48F, the set list) of the group list $A48D of object type 9 (type table $A001 entry 9), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A48E at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A48C, so its own flag proves nothing
    .addr B1A5_A48F             ; A48D
B1A5_A48F:
    .addr B1A5_A491             ; A48F
B1A5_A491:
    .addr B1A5_A499             ; A491
    .addr B1A5_A4C2             ; A493
    .addr B1A5_A4F3             ; A495
    .addr B1A5_A51A             ; A497
B1A5_A499:
    .addr B1A5_A4A3             ; A499
    .byte $20,$02,$00,$00,$00,$00,$05,$FF
B1A5_A4A3:
    INC HandlerTimer            ; A4A3
    LDA HandlerTimer            ; A4A6
    CMP #$A0                    ; A4A9
    BCC B1A5_A4C1               ; A4AB
    LDA #$01                    ; A4AD
    STA ObjAction,X             ; A4AF
    LDA ObjConvert,X            ; A4B2
    AND #$8F                    ; A4B5
    ORA #$80                    ; A4B7
    STA ObjConvert,X            ; A4B9
    LDA #$00                    ; A4BC
    STA HandlerTimer            ; A4BE
B1A5_A4C1:
    RTS                         ; A4C1
B1A5_A4C2:
; data region $34A4C2-$34A4C2 (table): bank 1A5 $A4C2: low byte of the handler word $A4CC at +0 of action record $A4C2 (object type 9, group 0, set 0, action 1: entry 1 of action list $A491), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4C3 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4CC runs), so this byte is really read; it is also the discarded read after the RTS at $A4C1, which is why its own flag proves nothing
    .addr B1A5_A4CC             ; A4C2
    .byte $20,$02,$00,$00,$00,$00,$06,$FF
B1A5_A4CC:
    INC HandlerTimer            ; A4CC
    LDA HandlerTimer            ; A4CF
    CMP #$60                    ; A4D2
    BCC B1A5_A4F2               ; A4D4
    LDA #$01                    ; A4D6
    STA PlayStarted             ; A4D8
    JSR QueueReadyEndBlock      ; A4DB
    LDA #$02                    ; A4DE
    STA ObjAction,X             ; A4E0
    LDA ObjConvert,X            ; A4E3
    AND #$8F                    ; A4E6
    ORA #$80                    ; A4E8
    STA ObjConvert,X            ; A4EA
    LDA #$00                    ; A4ED
    STA HandlerTimer            ; A4EF
B1A5_A4F2:
    RTS                         ; A4F2
B1A5_A4F3:
; data region $34A4F3-$34A4F3 (table): bank 1A5 $A4F3: low byte of the handler word $A4FC at +0 of action record $A4F3 (object type 9, group 0, set 0, action 2: entry 2 of action list $A491), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4F4 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4FC runs), so this byte is really read; it is also the discarded read after the RTS at $A4F2, which is why its own flag proves nothing
    .addr B1A5_A4FC             ; A4F3
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A4FC:
    LDA LivesLost               ; A4FC
    CMP #$04                    ; A4FF
    BCC B1A5_A519               ; A501
    LDA RoundEndStep            ; A503
    CMP #$03                    ; A506
    BNE B1A5_A519               ; A508
    LDA #$03                    ; A50A
    STA ObjAction,X             ; A50C
    LDA ObjConvert,X            ; A50F
    AND #$8F                    ; A512
    ORA #$80                    ; A514
    STA ObjConvert,X            ; A516
B1A5_A519:
    RTS                         ; A519
B1A5_A51A:
; data region $34A51A-$34A51A (table): bank 1A5 $A51A: low byte of the handler word $A524 at +0 of action record $A51A (object type 9, group 0, set 0, action 3: entry 3 of action list $A491), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A51B at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A524 runs), so this byte is really read; it is also the discarded read after the RTS at $A519, which is why its own flag proves nothing
    .addr B1A5_A524             ; A51A
    .byte $10,$01,$00,$00,$00,$00,$07
; data region $34A523-$34A523 (unused): entry 1 ($FF) of the frame list of the animation record at $A51A (handler $A524, 16 ticks, 1 frame): EVTActFun ($E97E) reads the list at ObjAnimFrame, which wraps at the frame count 1 ($E9D2) and is reset to 0 by EVTCVTFun ($E914) because the handler clears ObjConvert bit 4 and never writes ObjAnimFrame, so only entry 0 ($07) is read
    .byte $FF
B1A5_A524:
    LDA #$68                    ; A524
    STA ObjXLo,X                ; A526
    LDA #$58                    ; A529
    STA ObjYLo,X                ; A52B
    INC HandlerTimer            ; A52E
    LDA HandlerTimer            ; A531
    CMP #$B0                    ; A534
    BCC B1A5_A542               ; A536
    LDA #$00                    ; A538
    STA HandlerTimer            ; A53A
    LDA #$01                    ; A53D
    STA GameOverShown           ; A53F
B1A5_A542:
    RTS                         ; A542
B1A5_A543:
; data region $34A543-$34A543 (table): bank 1A5 $A543: low byte of entry 0 (word $A545, the set list) of the group list $A543 of object type 10 (type table $A001 entry 10), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A544 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A542, so its own flag proves nothing
    .addr B1A5_A545             ; A543
B1A5_A545:
    .addr B1A5_A547             ; A545
B1A5_A547:
    .addr B1A5_A54B             ; A547
    .addr B1A5_A569             ; A549
B1A5_A54B:
    .addr B1A5_A554             ; A54B
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A554:
    LDA RoundEndStep            ; A554
    BEQ B1A5_A568               ; A557
    LDA #$01                    ; A559
    STA ObjAction,X             ; A55B
    LDA ObjConvert,X            ; A55E
    AND #$8F                    ; A561
    ORA #$80                    ; A563
    STA ObjConvert,X            ; A565
B1A5_A568:
    RTS                         ; A568
B1A5_A569:
; data region $34A569-$34A569 (table): bank 1A5 $A569: low byte of the handler word $A573 at +0 of action record $A569 (object type 10, group 0, set 0, action 1: entry 1 of action list $A547), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A56A at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A573 runs), so this byte is really read; it is also the discarded read after the RTS at $A568, which is why its own flag proves nothing
    .addr B1A5_A573             ; A569
    .byte $20,$02,$00,$00,$00,$00,$18,$19
B1A5_A573:
    LDA ObjXLo,X                ; A573
    CMP #$70                    ; A576
    BCC B1A5_A58A               ; A578
    LDA #$00                    ; A57A
    STA ObjSpeedXFrac,X         ; A57C
    LDA #$FD                    ; A57F
    STA ObjSpeedXLo,X           ; A581
    LDA #$FF                    ; A584
    STA ObjSpeedXHi,X           ; A586
    RTS                         ; A589
B1A5_A58A:
    LDA #$02                    ; A58A
    STA RoundEndStep            ; A58C
    JSR ClearObjectVelX         ; A58F
    INC HandlerTimer            ; A592
    LDA HandlerTimer            ; A595
    CMP #$C0                    ; A598
    BCC B1A5_A5A9               ; A59A
    JSR ClearObject             ; A59C
    LDA #$03                    ; A59F
    STA RoundEndStep            ; A5A1
    LDA #$00                    ; A5A4
    STA HandlerTimer            ; A5A6
B1A5_A5A9:
    RTS                         ; A5A9
B1A5_A5AA:
; data region $34A5AA-$34A5AA (table): bank 1A5 $A5AA: low byte of entry 0 (word $A5AC, the set list) of the group list $A5AA of object type 11 (type table $A001 entry 11), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A5AB at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A5A9, so its own flag proves nothing
    .addr B1A5_A5AC             ; A5AA
B1A5_A5AC:
    .addr B1A5_A5AE             ; A5AC
B1A5_A5AE:
    .addr B1A5_A5B4             ; A5AE
    .addr B1A5_A5D2             ; A5B0
    .addr B1A5_A606             ; A5B2
B1A5_A5B4:
    .addr B1A5_A5BD             ; A5B4
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A5BD:
    LDA RoundEndStep            ; A5BD
    BEQ B1A5_A5D1               ; A5C0
    LDA #$01                    ; A5C2
    STA ObjAction,X             ; A5C4
    LDA ObjConvert,X            ; A5C7
    AND #$8F                    ; A5CA
    ORA #$80                    ; A5CC
    STA ObjConvert,X            ; A5CE
B1A5_A5D1:
    RTS                         ; A5D1
B1A5_A5D2:
; data region $34A5D2-$34A5D2 (table): bank 1A5 $A5D2: low byte of the handler word $A5DC at +0 of action record $A5D2 (object type 11, group 0, set 0, action 1: entry 1 of action list $A5AE), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A5D3 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A5DC runs), so this byte is really read; it is also the discarded read after the RTS at $A5D1, which is why its own flag proves nothing
    .addr B1A5_A5DC             ; A5D2
    .byte $20,$01,$00,$00,$00,$00,$1A
; data region $34A5DB-$34A5DB (unused): entry 1 ($1B) of the frame list of the animation record at $A5D2 (handler $A5DC, 32 ticks, 1 frame): ObjAnimFrame wraps at the frame count 1 ($E9D2) and the handler clears ObjConvert bit 4 and never writes ObjAnimFrame, so EVTActFun ($E98C/$E9B5) only reads entry 0 ($1A)
    .byte $1B
B1A5_A5DC:
    LDA ObjXLo,X                ; A5DC
    CMP #$74                    ; A5DF
    BCS B1A5_A5F3               ; A5E1
    LDA #$00                    ; A5E3
    STA ObjSpeedXFrac,X         ; A5E5
    LDA #$03                    ; A5E8
    STA ObjSpeedXLo,X           ; A5EA
    LDA #$00                    ; A5ED
    STA ObjSpeedXHi,X           ; A5EF
    RTS                         ; A5F2
B1A5_A5F3:
    JSR ClearObjectVelX         ; A5F3
    LDA #$02                    ; A5F6
    STA ObjAction,X             ; A5F8
    LDA ObjConvert,X            ; A5FB
    AND #$8F                    ; A5FE
    ORA #$80                    ; A600
    STA ObjConvert,X            ; A602
    RTS                         ; A605
B1A5_A606:
; data region $34A606-$34A606 (table): bank 1A5 $A606: low byte of the handler word $A60F at +0 of action record $A606 (object type 11, group 0, set 0, action 2: entry 2 of action list $A5AE), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A607 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A60F runs), so this byte is really read; it is also the discarded read after the RTS at $A605, which is why its own flag proves nothing
    .addr B1A5_A60F             ; A606
    .byte $20,$01,$00,$00,$00,$00,$1B
B1A5_A60F:
    LDA RoundEndStep            ; A60F
    CMP #$03                    ; A612
    BNE B1A5_A619               ; A614
    JSR ClearObject             ; A616
B1A5_A619:
    RTS                         ; A619
B1A5_A61A:
; data region $34A61A-$34A61A (table): bank 1A5 $A61A: low byte of entry 0 (word $A61C, the set list) of the group list $A61A of object type 12 (type table $A001 entry 12), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A61B at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A619, so its own flag proves nothing
    .addr B1A5_A61C             ; A61A
B1A5_A61C:
    .addr B1A5_A61E             ; A61C
B1A5_A61E:
    .addr B1A5_A622             ; A61E
    .addr B1A5_A642             ; A620
B1A5_A622:
    .addr B1A5_A62B             ; A622
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A62B:
    LDA RoundEndStep            ; A62B
    CMP #$02                    ; A62E
    BNE B1A5_A641               ; A630
    LDA #$01                    ; A632
    STA ObjAction,X             ; A634
    LDA ObjConvert,X            ; A637
    AND #$8F                    ; A63A
    ORA #$80                    ; A63C
    STA ObjConvert,X            ; A63E
B1A5_A641:
    RTS                         ; A641
B1A5_A642:
; data region $34A642-$34A642 (table): bank 1A5 $A642: low byte of the handler word $A654 at +0 of action record $A642 (object type 12, group 0, set 0, action 1: entry 1 of action list $A61E), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A643 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A654 runs), so this byte is really read; it is also the discarded read after the RTS at $A641, which is why its own flag proves nothing
    .addr B1A5_A654             ; A642
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24
; data region $34A653-$34A653 (table): entry 9 ($25, the digit 9 sprite) of the frame list of the catch counter ones-digit object at $A642, read by EVTActFun (LDA ($04),Y at $E98C/$E9B5) with Y = ObjAnimFrame, which the handler $A654 sets from CatchDigits ($057C, 0-9: CheckPlayerCatch wraps it at 9, $A7F4)
    .byte $25
B1A5_A654:
    LDA ObjConvert,X            ; A654
    ORA #$10                    ; A657
    STA ObjConvert,X            ; A659
    LDA CatchDigits             ; A65C
    STA ObjAnimFrame,X          ; A65F
    LDA RoundEndStep            ; A662
    CMP #$03                    ; A665
    BNE B1A5_A66C               ; A667
    JSR ClearObject             ; A669
B1A5_A66C:
    RTS                         ; A66C
B1A5_A66D:
; data region $34A66D-$34A66D (table): bank 1A5 $A66D: low byte of entry 0 (word $A66F, the set list) of the group list $A66D of object type 13 (type table $A001 entry 13), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A66E at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A66C, so its own flag proves nothing
    .addr B1A5_A66F             ; A66D
B1A5_A66F:
    .addr B1A5_A671             ; A66F
B1A5_A671:
    .addr B1A5_A675             ; A671
    .addr B1A5_A695             ; A673
B1A5_A675:
    .addr B1A5_A67E             ; A675
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A67E:
    LDA RoundEndStep            ; A67E
    CMP #$02                    ; A681
    BNE B1A5_A694               ; A683
    LDA #$01                    ; A685
    STA ObjAction,X             ; A687
    LDA ObjConvert,X            ; A68A
    AND #$8F                    ; A68D
    ORA #$80                    ; A68F
    STA ObjConvert,X            ; A691
B1A5_A694:
    RTS                         ; A694
B1A5_A695:
; data region $34A695-$34A695 (table): bank 1A5 $A695: low byte of the handler word $A6A7 at +0 of action record $A695 (object type 13, group 0, set 0, action 1: entry 1 of action list $A671), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A696 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6A7 runs), so this byte is really read; it is also the discarded read after the RTS at $A694, which is why its own flag proves nothing
    .addr B1A5_A6A7             ; A695
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D
; data region $34A69F-$34A6A6 (table): entries 2-9 ($1E-$25, the digit 2-9 sprites) of the frame list of the catch counter tens-digit object at $A695, read by EVTActFun (LDA ($04),Y at $E98C/$E9B5) with Y = ObjAnimFrame, which the handler $A6A7 sets from CatchDigits+1 ($057D, 0-9, held at 9 by $A800)
    .byte $1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A6A7:
    LDA ObjConvert,X            ; A6A7
    ORA #$10                    ; A6AA
    STA ObjConvert,X            ; A6AC
    LDA CatchDigits+1           ; A6AF
    STA ObjAnimFrame,X          ; A6B2
    LDA RoundEndStep            ; A6B5
    CMP #$03                    ; A6B8
    BNE B1A5_A6BF               ; A6BA
    JSR ClearObject             ; A6BC
B1A5_A6BF:
    RTS                         ; A6BF
B1A5_A6C0:
; data region $34A6C0-$34A6C0 (table): bank 1A5 $A6C0: low byte of entry 0 (word $A6C2, the set list) of the group list $A6C0 of object type 14 (type table $A001 entry 14), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A6C1 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A6BF, so its own flag proves nothing
    .addr B1A5_A6C2             ; A6C0
B1A5_A6C2:
    .addr B1A5_A6C4             ; A6C2
B1A5_A6C4:
    .addr B1A5_A6C8             ; A6C4
    .addr B1A5_A6E8             ; A6C6
B1A5_A6C8:
    .addr B1A5_A6D1             ; A6C8
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A6D1:
    LDA RoundEndStep            ; A6D1
    CMP #$02                    ; A6D4
    BNE B1A5_A6E7               ; A6D6
    LDA #$01                    ; A6D8
    STA ObjAction,X             ; A6DA
    LDA ObjConvert,X            ; A6DD
    AND #$8F                    ; A6E0
    ORA #$80                    ; A6E2
    STA ObjConvert,X            ; A6E4
B1A5_A6E7:
    RTS                         ; A6E7
B1A5_A6E8:
; data region $34A6E8-$34A6E8 (table): bank 1A5 $A6E8: low byte of the handler word $A6FA at +0 of action record $A6E8 (object type 14, group 0, set 0, action 1: entry 1 of action list $A6C4), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6E9 at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6FA runs), so this byte is really read; it is also the discarded read after the RTS at $A6E7, which is why its own flag proves nothing
    .addr B1A5_A6FA             ; A6E8
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24
; data region $34A6F9-$34A6F9 (table): entry 9 ($25, the digit 9 sprite) of the frame list of the second catch counter ones-digit object at $A6E8, read by EVTActFun ($E98C/$E9B5) with Y = ObjAnimFrame = CatchDigits ($057C, 0-9, set by the handler at $A702)
    .byte $25
B1A5_A6FA:
    LDA ObjConvert,X            ; A6FA
    ORA #$10                    ; A6FD
    STA ObjConvert,X            ; A6FF
    LDA CatchDigits             ; A702
    STA ObjAnimFrame,X          ; A705
    LDA RoundEndStep            ; A708
    CMP #$03                    ; A70B
    BNE B1A5_A712               ; A70D
    JSR ClearObject             ; A70F
B1A5_A712:
    RTS                         ; A712
B1A5_A713:
; data region $34A713-$34A713 (table): bank 1A5 $A713: low byte of entry 0 (word $A715, the set list) of the group list $A713 of object type 15 (type table $A001 entry 15), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A714 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A712, so its own flag proves nothing
    .addr B1A5_A715             ; A713
B1A5_A715:
    .addr B1A5_A717             ; A715
B1A5_A717:
    .addr B1A5_A71B             ; A717
    .addr B1A5_A73B             ; A719
B1A5_A71B:
    .addr B1A5_A724             ; A71B
    .byte $10,$01,$00,$00,$00,$00,$FF
B1A5_A724:
    LDA RoundEndStep            ; A724
    CMP #$02                    ; A727
    BNE B1A5_A73A               ; A729
    LDA #$01                    ; A72B
    STA ObjAction,X             ; A72D
    LDA ObjConvert,X            ; A730
    AND #$8F                    ; A733
    ORA #$80                    ; A735
    STA ObjConvert,X            ; A737
B1A5_A73A:
    RTS                         ; A73A
B1A5_A73B:
; data region $34A73B-$34A73B (table): bank 1A5 $A73B: low byte of the handler word $A74D at +0 of action record $A73B (object type 15, group 0, set 0, action 1: entry 1 of action list $A717), read by EVTCVTFun $E8D2 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A73C at $E8D8; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A74D runs), so this byte is really read; it is also the discarded read after the RTS at $A73A, which is why its own flag proves nothing
    .addr B1A5_A74D             ; A73B
    .byte $10,$01,$00,$00,$00,$00,$1C,$1D
; data region $34A745-$34A74C (table): entries 2-9 ($1E-$25, the digit 2-9 sprites) of the frame list of the second catch counter tens-digit object at $A73B, read by EVTActFun ($E98C/$E9B5) with Y = ObjAnimFrame = CatchDigits+1 ($057D, 0-9, set by the handler at $A755)
    .byte $1E,$1F,$20,$21,$22,$23,$24,$25
B1A5_A74D:
    LDA ObjConvert,X            ; A74D
    ORA #$10                    ; A750
    STA ObjConvert,X            ; A752
    LDA CatchDigits+1           ; A755
    STA ObjAnimFrame,X          ; A758
    LDA RoundEndStep            ; A75B
    CMP #$03                    ; A75E
    BNE B1A5_A765               ; A760
    JSR ClearObject             ; A762
B1A5_A765:
    RTS                         ; A765
B1A5_A766:
; data region $34A766-$34A766 (table): bank 1A5 $A766: low byte of entry 0 (word $A768, the set list) of the group list $A766 of object type 16 (type table $A001 entry 16), read by EVTCVTFun $E8A0 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A767 at $E8A5, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A765, so its own flag proves nothing
    .addr B1A5_A768             ; A766
B1A5_A768:
    .addr B1A5_A76A             ; A768
B1A5_A76A:
    .addr B1A5_A76C             ; A76A
B1A5_A76C:
    .addr B1A5_A775             ; A76C
    .byte $80,$01,$00,$00,$00,$00,$04
B1A5_A775:
    LDA PauseState              ; A775
    BNE B1A5_A77D               ; A777
    JSR ClearObject             ; A779
    RTS                         ; A77C
B1A5_A77D:
    LDA #$80                    ; A77D
    STA ObjMoveMask,X           ; A77F
    LDA #$60                    ; A782
    STA ObjDispY,X              ; A784
    LDA #$70                    ; A787
    STA ObjDispX,X              ; A789
    LDA ObjFrame,X              ; A78C
    CMP #$FF                    ; A78F
    BEQ B1A5_A797               ; A791
    LDA #$80                    ; A793
    STA PauseState              ; A795
B1A5_A797:
    RTS                         ; A797
ResetObjectMotion:
; evidence: ClearObjectVelY, ClearObjectAccelY, ClearObjectVelX, ClearObjectAccelX, then zeroes the X and Y position triples
    JSR ClearObjectVelY         ; A798
    JSR ClearObjectAccelY       ; A79B
    JSR ClearObjectVelX         ; A79E
    JSR ClearObjectAccelX       ; A7A1
    LDA #$00                    ; A7A4
    STA ObjXFrac,X              ; A7A6
    STA ObjXLo,X                ; A7A9
    STA ObjXHi,X                ; A7AC
    STA ObjYFrac,X              ; A7AF
    STA ObjYLo,X                ; A7B2
    STA ObjYHi,X                ; A7B5
    RTS                         ; A7B8
B1A5_A7B9:
    LDA #$09                    ; A7B9
    STA ScoreDigits+1           ; A7BB
    STA ScoreDigits             ; A7BE
    RTS                         ; A7C1
CheckPlayerCatch:
; unless $0574 is set: when object X has a hit partner ($0A76 bit 6), partner $0A61 low nibble 3: sound $12, partner $0BB1 = 1, $0574 = 1, catch count $057C/$057D + 1 and score digits $0579-$057B + 1; low nibble 4: sound $14, $0574 = 2
    LDA CatchState              ; A7C2
    BNE B1A5_A843               ; A7C5
    LDA ObjHitBy,X              ; A7C7
    AND #$40                    ; A7CA
    BEQ B1A5_A843               ; A7CC
    LDA ObjHitBy,X              ; A7CE
    AND #$3F                    ; A7D1
    TAY                         ; A7D3
    LDA ObjHitClass,Y           ; A7D4
    AND #$0F                    ; A7D7
    CMP #$03                    ; A7D9
    BNE B1A5_A830               ; A7DB
    LDA #$12                    ; A7DD
    STA SndRequest              ; A7DF
    LDA #$01                    ; A7E2
    STA ObjInitByte15,Y         ; A7E4
    LDA #$01                    ; A7E7
    STA CatchState              ; A7E9
    LDA #$08                    ; A7EC
    STA CatchPause              ; A7EE
    LDA CatchDigits             ; A7F1
    CMP #$09                    ; A7F4
    BNE B1A5_A80A               ; A7F6
    LDA #$00                    ; A7F8
    STA CatchDigits             ; A7FA
    LDA CatchDigits+1           ; A7FD
    CMP #$09                    ; A800
    BEQ B1A5_A80D               ; A802
    INC CatchDigits+1           ; A804
    JMP B1A5_A80D               ; A807
B1A5_A80A:
    INC CatchDigits             ; A80A
B1A5_A80D:
    LDA ScoreDigits             ; A80D
    CMP #$09                    ; A810
    BNE B1A5_A844               ; A812
    LDA #$00                    ; A814
    STA ScoreDigits             ; A816
    LDA ScoreDigits+1           ; A819
    CMP #$09                    ; A81C
    BNE B1A5_A848               ; A81E
    LDA #$00                    ; A820
    STA ScoreDigits+1           ; A822
    LDA ScoreDigits+2           ; A825
    CMP #$09                    ; A828
    BEQ B1A5_A7B9               ; A82A
    INC ScoreDigits+2           ; A82C
    RTS                         ; A82F
B1A5_A830:
    CMP #$04                    ; A830
    BNE B1A5_A843               ; A832
    LDA #$14                    ; A834
    STA SndRequest              ; A836
    LDA #$01                    ; A839
    STA ObjInitByte15,Y         ; A83B
    LDA #$02                    ; A83E
    STA CatchState              ; A840
B1A5_A843:
    RTS                         ; A843
B1A5_A844:
    INC ScoreDigits             ; A844
    RTS                         ; A847
B1A5_A848:
    INC ScoreDigits+1           ; A848
    RTS                         ; A84B
DrawScore:
; evidence: draws decimal digits $057B/$057A/$0579 at offsets $1C/$1E/$20 with QueueScreenBlockX2; A80D carries $0579 into $057A
    LDA #$1E                    ; A84C
    STA $02                     ; A84E
    LDA #$00                    ; A850
    STA $03                     ; A852
    LDA ScoreDigits+1           ; A854
    ASL A                       ; A857
    TAY                         ; A858
    LDA B1A5_A8BC,Y             ; A859
    STA $04                     ; A85C
    LDA B1A5_A8BD,Y             ; A85E
    STA $05                     ; A861
    LDA #$01                    ; A863
    STA $06                     ; A865
    LDA #$02                    ; A867
    STA $07                     ; A869
    JSR QueueScreenBlockX2      ; A86B
    LDA ScoreDigits             ; A86E
    ASL A                       ; A871
    TAY                         ; A872
    LDA B1A5_A8BC,Y             ; A873
    STA $04                     ; A876
    LDA B1A5_A8BD,Y             ; A878
    STA $05                     ; A87B
    LDA #$20                    ; A87D
    STA $02                     ; A87F
    LDA #$00                    ; A881
    STA $03                     ; A883
    LDA #$01                    ; A885
    STA $06                     ; A887
    LDA #$02                    ; A889
    STA $07                     ; A88B
    JSR QueueScreenBlockX2      ; A88D
    LDA #$1C                    ; A890
    STA $02                     ; A892
    LDA #$00                    ; A894
    STA $03                     ; A896
    LDA ScoreDigits+2           ; A898
    ASL A                       ; A89B
    TAY                         ; A89C
    LDA B1A5_A8BC,Y             ; A89D
    STA $04                     ; A8A0
    LDA B1A5_A8BD,Y             ; A8A2
    STA $05                     ; A8A5
    LDA #$01                    ; A8A7
    STA $06                     ; A8A9
    LDA #$02                    ; A8AB
    STA $07                     ; A8AD
    JSR QueueScreenBlockX2      ; A8AF
    LDA NMIFlag                 ; A8B2
    AND #$7F                    ; A8B4
    STA NMIFlag                 ; A8B6
    JSR WaitNMI                 ; A8B8
    RTS                         ; A8BB
B1A5_A8BC:
; data region $34A8BC-$34A8BC (table): bank 1A5 $A8BC: low byte of entry 0 (tile word $001C, digit 0) of the 10-word score digit table $A8BC, read by LDA $A8BC,Y at $A859/$A873/$A89D in DrawScore with Y = 2 * a score digit (ASL A, TAY before each), just before LDA $A8BD,Y with the same Y; the high byte $A8BD of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (a digit 0) occurred there; $A8BC itself is also the discarded read after the RTS at $A8BB, so its own flag is not the evidence
    .byte $1C
B1A5_A8BD:
    .byte $00,$1E,$00,$20,$00,$22,$00,$2A,$00,$2C,$00,$34,$00,$36,$00,$38
    .byte $00
; data region $34A8CE-$34A8CF (table): entry 9 (the digit 9 tile word) of the score digit table at $A8BC, read by LDA $A8BC,Y / $A8BD,Y at $A859-$A8A2 (DrawScore) with Y = 2 * a score digit ($0579-$057B, decimal 0-9, held at 999 by $A7B9)
    .byte $3A,$00
EraseLifeIcon:
; 2x2 stage block (offset $0018) to the PPU address picked by lives lost $057E (table $A8FC), then waits for the NMI
    LDA LivesLost               ; A8D0
    ASL A                       ; A8D3
    TAY                         ; A8D4
    LDA B1A5_A8FC,Y             ; A8D5
    STA $02                     ; A8D8
    LDA B1A5_A8FD,Y             ; A8DA
    STA $03                     ; A8DD
    LDA #$18                    ; A8DF
    STA $04                     ; A8E1
    LDA #$00                    ; A8E3
    STA $05                     ; A8E5
    LDA #$02                    ; A8E7
    STA $06                     ; A8E9
    LDA #$02                    ; A8EB
    STA $07                     ; A8ED
    JSR QueueScreenBlockX2      ; A8EF
    LDA NMIFlag                 ; A8F2
    AND #$7F                    ; A8F4
    STA NMIFlag                 ; A8F6
    JSR WaitNMI                 ; A8F8
    RTS                         ; A8FB
B1A5_A8FC:
; data region $34A8FC-$34A8FC (unused): bank 1A5 $A8FC: low byte of entry 0 of the life icon PPU offset table $A8FC, read by LDA $A8FC,Y at $A8D5 in EraseLifeIcon with Y = 2 * LivesLost (ASL A, TAY at $A8D3); both callers increase LivesLost first (INC LivesLost at $A0E0 before JSR EraseLifeIcon at $A0E3, and at $AE0F before the JSR at $AE12), so Y is at least 2 and entry 0 is never read (the high byte $A8FD is noted as unused for the same reason and has no flag); the only instruction naming $A8FC is that LDA; its only flag in the recordings is the discarded read after the RTS at $A8FB
    .byte $12
B1A5_A8FD:
; data region $34A8FD-$34A8FD (unused): high byte of entry 0 of the life icon PPU offset table at $A8FC, read by LDA $A8FC,Y / $A8FD,Y at $A8D5/$A8DA (EraseLifeIcon) with Y = 2 * LivesLost ($057E); both callers ($A0E0, $AE0F) INC LivesLost before the JSR, so Y is at least 2 and entry 0 is never read (the recorded read of $A8FC is the dummy read of the RTS at $A8FB)
    .byte $00,$12,$00,$0E,$00,$0A,$00,$06,$00
B1A5_A906:
    .byte $FF
; data region $34A907-$34A907 (unused): high byte ($00) of entry 0 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A908-$34A908 (table): low byte of entry 1 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $FF
; data region $34A909-$34A909 (unused): high byte ($00) of entry 1 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A90A-$34A90A (table): low byte of entry 2 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $F0
; data region $34A90B-$34A90B (unused): high byte ($00) of entry 2 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A90C-$34A90C (table): low byte of entry 3 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $F0
; data region $34A90D-$34A90D (unused): high byte ($00) of entry 3 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A90E-$34A90E (table): low byte of entry 4 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $80
; data region $34A90F-$34A90F (unused): high byte ($00) of entry 4 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A910-$34A910 (table): low byte of entry 5 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $80
; data region $34A911-$34A911 (unused): high byte ($00) of entry 5 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
; data region $34A912-$34A912 (table): low byte of entry 6 of the word table at $A906, read by LDA $A906,Y at $A372 (type 6 object handler $A351) with Y = 2 * Level ($0586, 0-6: $AE19 raises it, State42 restarts at 0 when it reaches 7)
    .byte $60
; data region $34A913-$34A913 (unused): high byte ($00) of entry 6 of the word table at $A906, read only through its low bytes (LDA $A906,Y at $A372 with Y = 2 * Level, stored to LaunchRecords+28 $05A6); nothing reads $A907 + 2n (no operand or word for $A907)
    .byte $00
QueueReadyEndBlock:
; 6x2 stage block (offset $0930) to PPU $031C on both nametables (QueueScreenBlockX2, _2), then waits for the NMI; called when an object's $60-frame count ends and $0575 (play started) is set
    LDA #$30                    ; A914
    STA $04                     ; A916
    LDA #$09                    ; A918
    STA $05                     ; A91A
    LDA #$1C                    ; A91C
    STA $02                     ; A91E
    LDA #$03                    ; A920
    STA $03                     ; A922
    LDA #$06                    ; A924
    STA $06                     ; A926
    LDA #$02                    ; A928
    STA $07                     ; A92A
    JSR QueueScreenBlockX2      ; A92C
    LDA #$30                    ; A92F
    STA $04                     ; A931
    LDA #$09                    ; A933
    STA $05                     ; A935
    LDA #$1C                    ; A937
    STA $02                     ; A939
    LDA #$03                    ; A93B
    STA $03                     ; A93D
    LDA #$06                    ; A93F
    STA $06                     ; A941
    LDA #$02                    ; A943
    STA $07                     ; A945
    JSR QueueScreenBlockX2_2    ; A947
    LDA NMIFlag                 ; A94A
    AND #$7F                    ; A94C
    STA NMIFlag                 ; A94E
    JSR WaitNMI                 ; A950
    RTS                         ; A953
B1A5_A954:
    LDA StateMajor              ; A954
    AND #$0F                    ; A956
    JSR JumpTableA              ; A958
    .word State40               ; A95B
    .word State41               ; A95D
    .word State42               ; A95F
State40:
    LDA #$88                    ; A961
    STA PPUCTRL_Shadow          ; A963
    LDA PPUMASK_Shadow          ; A965
    ORA #$1E                    ; A967
    STA PPUMASK_Shadow          ; A969
    LDA #$40                    ; A96B
    STA Reg2010_Shadow          ; A96D
    LDA #$00                    ; A96F
    STA StageStartNametable     ; A971
    LDA #$02                    ; A973
    STA StageStartScrollY       ; A975
    LDA #$00                    ; A977
    STA StageStartScrollX       ; A979
    LDA #$00                    ; A97B
    STA StageNumber             ; A97D
    JSR LoadStage               ; A97F
    LDA #$00                    ; A982
    STA LivesLost               ; A984
    STA Level                   ; A987
    STA GameOverShown           ; A98A
    STA ScoreDigits             ; A98D
    STA ScoreDigits+1           ; A990
    STA ScoreDigits+2           ; A993
    STA BandScrollX             ; A996
    STA BandScrollX+1           ; A999
    STA BandScrollX+2           ; A99C
    LDA #$41                    ; A99F
    JSR SetStateMajor           ; A9A1
    LDA #$01                    ; A9A4
    STA IRQEnable               ; A9A6
    LDA #$58                    ; A9A8
    STA PortC000Val             ; A9AA
    LDA #$00                    ; A9AC
    STA SndRequest              ; A9AE
    RTS                         ; A9B1
State41:
    LDA #$00                    ; A9B2
    STA CameraY                 ; A9B4
    STA CameraY+1               ; A9B6
    STA CameraX                 ; A9B8
    STA CameraX+1               ; A9BA
    LDA #$00                    ; A9BC
    STA StageStartNametable     ; A9BE
    LDA #$02                    ; A9C0
    STA StageStartScrollY       ; A9C2
    LDA #$00                    ; A9C4
    STA StageStartScrollX       ; A9C6
    STA CatchState              ; A9C8
    STA RoundEndStep            ; A9CB
    STA CatchDigits             ; A9CE
    STA CatchDigits+1           ; A9D1
    JSR InitLevelTime           ; A9D4
    JSR DrawScore               ; A9D7
    JSR QueueRoundStartBlock    ; A9DA
    JSR QueueLevelBlock         ; A9DD
    JSR QueueRoundStartBanner   ; A9E0
    JSR SpawnStageObjects       ; A9E3
    LDA #$42                    ; A9E6
    JSR SetStateMajor           ; A9E8
    RTS                         ; A9EB
State42:
    JSR RandomNext              ; A9EC
    LDA PlayStarted             ; A9EF
    BEQ B1A5_AA4C               ; A9F2
    LDA GameOverShown           ; A9F4
    BNE B1A5_AA33               ; A9F7
    LDA RoundEndStep            ; A9F9
    BEQ B1A5_AA3C               ; A9FC
    CMP #$01                    ; A9FE
    BEQ B1A5_AA4C               ; AA00
    CMP #$02                    ; AA02
    BEQ B1A5_AA4C               ; AA04
    LDA LivesLost               ; AA06
    CMP #$04                    ; AA09
    BCS B1A5_AA4C               ; AA0B
    LDA Level                   ; AA0D
    CMP #$07                    ; AA10
    BCC B1A5_AA2A               ; AA12
    JSR QueueAllLevelsBanner    ; AA14
    JSR QueueRoundStartBlock    ; AA17
    LDA $5000                   ; AA1A
    LDA #$02                    ; AA1D
    STA CatchState              ; AA1F
    LDA #$00                    ; AA22
    STA Level                   ; AA24
    JMP B1A5_AA33               ; AA27
B1A5_AA2A:
    JSR ClearObjectsAndSprites  ; AA2A
    LDA #$41                    ; AA2D
    JSR SetStateMajor           ; AA2F
    RTS                         ; AA32
B1A5_AA33:
    JSR ClearObjectsAndSprites  ; AA33
    LDA #$40                    ; AA36
    JSR SetStateMajor           ; AA38
    RTS                         ; AA3B
B1A5_AA3C:
    JSR HandlePause             ; AA3C
    LDA CatchState              ; AA3F
    CMP #$02                    ; AA42
    BEQ B1A5_AA4C               ; AA44
    JSR UpdateTimeCounter       ; AA46
    JSR UpdateLaunchRecords     ; AA49
B1A5_AA4C:
    RTS                         ; AA4C
SpawnPlayer:
; evidence: sets player X/Y $056F/$0570 = $7C/$A8, spawns type 0 there with SpawnObjectSlot0
    LDA #$7C                    ; AA4D
    STA PlayerX                 ; AA4F
    LDA #$A8                    ; AA52
    STA PlayerY                 ; AA54
    LDA #$00                    ; AA57
    STA SpawnType               ; AA59
    LDA PlayerY                 ; AA5C
    STA SpawnY                  ; AA5F
    LDA #$00                    ; AA62
    STA SpawnYHi                ; AA64
    LDA PlayerX                 ; AA67
    STA SpawnX                  ; AA6A
    LDA #$00                    ; AA6D
    STA SpawnXHi                ; AA6F
    LDA #$0A                    ; AA72
    STA SpawnSpriteAttr         ; AA74
    LDA #$01                    ; AA77
    STA SpawnHitClass           ; AA79
    JSR FillSpawnTemplate       ; AA7C
    JSR SpawnObjectSlot0        ; AA7F
    RTS                         ; AA82
SpawnObjectType1:
; object type 1 at (0,0) in slots 1-16 (FillSpawnTemplate, SpawnObjectSlots1to16)
    LDA #$01                    ; AA83
    STA SpawnType               ; AA85
    LDA #$00                    ; AA88
    STA SpawnX                  ; AA8A
    STA SpawnXHi                ; AA8D
    STA SpawnY                  ; AA90
    STA SpawnYHi                ; AA93
    LDA #$00                    ; AA96
    STA SpawnHitClass           ; AA98
    LDA #$0A                    ; AA9B
    STA SpawnSpriteAttr         ; AA9D
    JSR FillSpawnTemplate       ; AAA0
    JSR SpawnObjectSlots1to16   ; AAA3
    RTS                         ; AAA6
SpawnObjectType2:
; object type 2 at X 0, Y $B8 in slots 1-16
    LDA #$02                    ; AAA7
    STA SpawnType               ; AAA9
    LDA #$B8                    ; AAAC
    STA SpawnY                  ; AAAE
    LDA #$00                    ; AAB1
    STA SpawnX                  ; AAB3
    STA SpawnXHi                ; AAB6
    STA SpawnYHi                ; AAB9
    LDA #$00                    ; AABC
    STA SpawnHitClass           ; AABE
    LDA #$0A                    ; AAC1
    STA SpawnSpriteAttr         ; AAC3
    JSR FillSpawnTemplate       ; AAC6
    JSR SpawnObjectSlots1to16   ; AAC9
    RTS                         ; AACC
SpawnObjectType3:
; object type 3 at the position of launch record 0 ($058B X, $058C Y) in slots 1-16
    LDA #$03                    ; AACD
    STA SpawnType               ; AACF
    LDA LaunchRecords+2         ; AAD2
    STA SpawnY                  ; AAD5
    LDA LaunchRecords+1         ; AAD8
    STA SpawnX                  ; AADB
    LDA #$00                    ; AADE
    STA SpawnXHi                ; AAE0
    STA SpawnYHi                ; AAE3
    LDA #$2A                    ; AAE6
    STA SpawnSpriteAttr         ; AAE8
    LDA #$03                    ; AAEB
    STA SpawnHitClass           ; AAED
    LDA #$00                    ; AAF0
    STA SpawnByte15             ; AAF2
    JSR FillSpawnTemplate       ; AAF5
    JSR SpawnObjectSlots1to16   ; AAF8
    RTS                         ; AAFB
SpawnObjectType4:
; object type 4 at launch record 1 ($0593/$0594) in slots 1-16
    LDA #$04                    ; AAFC
    STA SpawnType               ; AAFE
    LDA LaunchRecords+10        ; AB01
    STA SpawnY                  ; AB04
    LDA LaunchRecords+9         ; AB07
    STA SpawnX                  ; AB0A
    LDA #$00                    ; AB0D
    STA SpawnXHi                ; AB0F
    STA SpawnYHi                ; AB12
    LDA #$2A                    ; AB15
    STA SpawnSpriteAttr         ; AB17
    LDA #$03                    ; AB1A
    STA SpawnHitClass           ; AB1C
    LDA #$00                    ; AB1F
    STA SpawnByte15             ; AB21
    JSR FillSpawnTemplate       ; AB24
    JSR SpawnObjectSlots1to16   ; AB27
    RTS                         ; AB2A
SpawnObjectType5:
; object type 5 at launch record 2 ($059B/$059C) in slots 1-16
    LDA #$05                    ; AB2B
    STA SpawnType               ; AB2D
    LDA LaunchRecords+18        ; AB30
    STA SpawnY                  ; AB33
    LDA LaunchRecords+17        ; AB36
    STA SpawnX                  ; AB39
    LDA #$00                    ; AB3C
    STA SpawnXHi                ; AB3E
    STA SpawnYHi                ; AB41
    LDA #$2A                    ; AB44
    STA SpawnSpriteAttr         ; AB46
    LDA #$03                    ; AB49
    STA SpawnHitClass           ; AB4B
    LDA #$00                    ; AB4E
    STA SpawnByte15             ; AB50
    JSR FillSpawnTemplate       ; AB53
    JSR SpawnObjectSlots1to16   ; AB56
    RTS                         ; AB59
SpawnObjectType6:
; object type 6 at launch record 3 ($05A3/$05A4) in slots 1-16
    LDA #$06                    ; AB5A
    STA SpawnType               ; AB5C
    LDA LaunchRecords+26        ; AB5F
    STA SpawnY                  ; AB62
    LDA LaunchRecords+25        ; AB65
    STA SpawnX                  ; AB68
    LDA #$00                    ; AB6B
    STA SpawnXHi                ; AB6D
    STA SpawnYHi                ; AB70
    LDA #$2A                    ; AB73
    STA SpawnSpriteAttr         ; AB75
    LDA #$04                    ; AB78
    STA SpawnHitClass           ; AB7A
    LDA #$00                    ; AB7D
    STA SpawnByte15             ; AB7F
    JSR FillSpawnTemplate       ; AB82
    JSR SpawnObjectSlots1to16   ; AB85
    RTS                         ; AB88
SpawnObjectType7:
; object type 7 at (0,0) in slots 1-16
    LDA #$07                    ; AB89
    STA SpawnType               ; AB8B
    STA SpawnType               ; AB8E
    LDA #$00                    ; AB91
    STA SpawnX                  ; AB93
    STA SpawnXHi                ; AB96
    STA SpawnY                  ; AB99
    STA SpawnYHi                ; AB9C
    LDA #$00                    ; AB9F
    STA SpawnHitClass           ; ABA1
    LDA #$4A                    ; ABA4
    STA SpawnSpriteAttr         ; ABA6
    JSR FillSpawnTemplate       ; ABA9
    JSR SpawnObjectSlots1to16   ; ABAC
    RTS                         ; ABAF
SpawnObjectType8:
; object type 8 at (0,0) in slots 1-16
    LDA #$08                    ; ABB0
    STA SpawnType               ; ABB2
    STA SpawnType               ; ABB5
    LDA #$00                    ; ABB8
    STA SpawnX                  ; ABBA
    STA SpawnXHi                ; ABBD
    STA SpawnY                  ; ABC0
    STA SpawnYHi                ; ABC3
    LDA #$00                    ; ABC6
    STA SpawnHitClass           ; ABC8
    LDA #$4A                    ; ABCB
    STA SpawnSpriteAttr         ; ABCD
    JSR FillSpawnTemplate       ; ABD0
    JSR SpawnObjectSlots1to16   ; ABD3
    RTS                         ; ABD6
SpawnObjectType9:
; clears $0575/$0576, object type 9 at ($78,$68) in slots 1-16
    LDA #$00                    ; ABD7
    STA PlayStarted             ; ABD9
    STA HandlerTimer            ; ABDC
    LDA #$09                    ; ABDF
    STA SpawnType               ; ABE1
    STA SpawnType               ; ABE4
    LDA #$78                    ; ABE7
    STA SpawnX                  ; ABE9
    LDA #$68                    ; ABEC
    STA SpawnY                  ; ABEE
    LDA #$00                    ; ABF1
    STA SpawnXHi                ; ABF3
    STA SpawnYHi                ; ABF6
    LDA #$00                    ; ABF9
    STA SpawnHitClass           ; ABFB
    LDA #$0A                    ; ABFE
    STA SpawnSpriteAttr         ; AC00
    JSR FillSpawnTemplate       ; AC03
    JSR SpawnObjectSlots1to16   ; AC06
    RTS                         ; AC09
SpawnObjectType10:
; object type $0A at ($F0,$60) in slots 1-16
    LDA #$0A                    ; AC0A
    STA SpawnType               ; AC0C
    STA SpawnType               ; AC0F
    LDA #$F0                    ; AC12
    STA SpawnX                  ; AC14
    LDA #$60                    ; AC17
    STA SpawnY                  ; AC19
    LDA #$00                    ; AC1C
    STA SpawnXHi                ; AC1E
    STA SpawnYHi                ; AC21
    LDA #$00                    ; AC24
    STA SpawnHitClass           ; AC26
    LDA #$6A                    ; AC29
    STA SpawnSpriteAttr         ; AC2B
    JSR FillSpawnTemplate       ; AC2E
    JSR SpawnObjectSlots1to16   ; AC31
    RTS                         ; AC34
SpawnObjectType11:
; object type $0B at ($00,$70) in slots 1-16
    LDA #$0B                    ; AC35
    STA SpawnType               ; AC37
    STA SpawnType               ; AC3A
    LDA #$00                    ; AC3D
    STA SpawnX                  ; AC3F
    LDA #$70                    ; AC42
    STA SpawnY                  ; AC44
    LDA #$00                    ; AC47
    STA SpawnXHi                ; AC49
    STA SpawnYHi                ; AC4C
    LDA #$00                    ; AC4F
    STA SpawnHitClass           ; AC51
    LDA #$6A                    ; AC54
    STA SpawnSpriteAttr         ; AC56
    JSR FillSpawnTemplate       ; AC59
    JSR SpawnObjectSlots1to16   ; AC5C
    RTS                         ; AC5F
SpawnObjectType12:
; object type $0C at ($9A,$60) in slots 1-16
    LDA #$0C                    ; AC60
    STA SpawnType               ; AC62
    STA SpawnType               ; AC65
    LDA #$9A                    ; AC68
    STA SpawnX                  ; AC6A
    LDA #$60                    ; AC6D
    STA SpawnY                  ; AC6F
    LDA #$00                    ; AC72
    STA SpawnXHi                ; AC74
    STA SpawnYHi                ; AC77
    LDA #$00                    ; AC7A
    STA SpawnHitClass           ; AC7C
    LDA #$6A                    ; AC7F
    STA SpawnSpriteAttr         ; AC81
    JSR FillSpawnTemplate       ; AC84
    JSR SpawnObjectSlots1to16   ; AC87
    RTS                         ; AC8A
SpawnObjectType13:
; object type $0D at ($92,$60) in slots 1-16
    LDA #$0D                    ; AC8B
    STA SpawnType               ; AC8D
    STA SpawnType               ; AC90
    LDA #$92                    ; AC93
    STA SpawnX                  ; AC95
    LDA #$60                    ; AC98
    STA SpawnY                  ; AC9A
    LDA #$00                    ; AC9D
    STA SpawnXHi                ; AC9F
    STA SpawnYHi                ; ACA2
    LDA #$00                    ; ACA5
    STA SpawnHitClass           ; ACA7
    LDA #$6A                    ; ACAA
    STA SpawnSpriteAttr         ; ACAC
    JSR FillSpawnTemplate       ; ACAF
    JSR SpawnObjectSlots1to16   ; ACB2
    RTS                         ; ACB5
SpawnObjectType14:
; object type $0E at ($85,$70) in slots 1-16
    LDA #$0E                    ; ACB6
    STA SpawnType               ; ACB8
    STA SpawnType               ; ACBB
    LDA #$85                    ; ACBE
    STA SpawnX                  ; ACC0
    LDA #$70                    ; ACC3
    STA SpawnY                  ; ACC5
    LDA #$00                    ; ACC8
    STA SpawnXHi                ; ACCA
    STA SpawnYHi                ; ACCD
    LDA #$00                    ; ACD0
    STA SpawnHitClass           ; ACD2
    LDA #$6A                    ; ACD5
    STA SpawnSpriteAttr         ; ACD7
    JSR FillSpawnTemplate       ; ACDA
    JSR SpawnObjectSlots1to16   ; ACDD
    RTS                         ; ACE0
SpawnObjectType15:
; object type $0F at ($7D,$70) in slots 1-16
    LDA #$0F                    ; ACE1
    STA SpawnType               ; ACE3
    STA SpawnType               ; ACE6
    LDA #$7D                    ; ACE9
    STA SpawnX                  ; ACEB
    LDA #$70                    ; ACEE
    STA SpawnY                  ; ACF0
    LDA #$00                    ; ACF3
    STA SpawnXHi                ; ACF5
    STA SpawnYHi                ; ACF8
    LDA #$00                    ; ACFB
    STA SpawnHitClass           ; ACFD
    LDA #$6A                    ; AD00
    STA SpawnSpriteAttr         ; AD02
    JSR FillSpawnTemplate       ; AD05
    JSR SpawnObjectSlots1to16   ; AD08
    RTS                         ; AD0B
UpdateLaunchRecords:
; four 8-byte records at $058A (state, X, Y, Y speed, timer, Y acceleration): state 0, or a state other than 2 whose timer $058E has run out, becomes 2 with random X $0A-$E7, Y $58-$97, Y speed high byte $F9-$FC, GetLaunchGravity and timer $20-$4F; other states except 2 count the timer down
    LDA #$8A                    ; AD0C
    STA $00                     ; AD0E
    LDA #$05                    ; AD10
    STA $01                     ; AD12
    LDA #$08                    ; AD14
    STA LaunchRecordStride      ; AD16
    LDA #$20                    ; AD19
    STA LaunchRecordsEnd        ; AD1B
    LDY #$00                    ; AD1E
    LDX #$00                    ; AD20
B1A5_AD22:
    TYA                         ; AD22
    CMP LaunchRecordsEnd        ; AD23
    BEQ B1A5_AD97               ; AD26
    LDA ($00),Y                 ; AD28
    BEQ B1A5_AD3E               ; AD2A
    CMP #$02                    ; AD2C
    BEQ B1A5_AD8E               ; AD2E
    LDA LaunchRecords+4,Y       ; AD30
    BEQ B1A5_AD3E               ; AD33
    SEC                         ; AD35
    SBC #$01                    ; AD36
    STA LaunchRecords+4,Y       ; AD38
    JMP B1A5_AD8E               ; AD3B
B1A5_AD3E:
    LDA #$02                    ; AD3E
    STA ($00),Y                 ; AD40
B1A5_AD42:
    JSR RandomNext              ; AD42
    LDA RandomSeed              ; AD45
    CMP #$0A                    ; AD47
    BCC B1A5_AD42               ; AD49
    CMP #$E8                    ; AD4B
    BCS B1A5_AD42               ; AD4D
    STA LaunchRecords+1,Y       ; AD4F
B1A5_AD52:
    JSR RandomNext              ; AD52
    LDA RandomSeed              ; AD55
    CMP #$58                    ; AD57
    BCC B1A5_AD52               ; AD59
    CMP #$98                    ; AD5B
    BCS B1A5_AD52               ; AD5D
    STA LaunchRecords+2,Y       ; AD5F
B1A5_AD62:
    JSR RandomNext              ; AD62
    LDA RandomSeed              ; AD65
    CMP #$F9                    ; AD67
    BCC B1A5_AD62               ; AD69
    CMP #$FD                    ; AD6B
    BCS B1A5_AD62               ; AD6D
    STA LaunchRecords+3,Y       ; AD6F
    JSR GetLaunchGravity        ; AD72
    STA LaunchRecords+5,Y       ; AD75
B1A5_AD78:
    JSR RandomNext              ; AD78
    CMP #$20                    ; AD7B
    BCC B1A5_AD78               ; AD7D
    CMP #$50                    ; AD7F
    BCS B1A5_AD78               ; AD81
    STA LaunchRecords+4,Y       ; AD83
    LDA #$00                    ; AD86
    STA LaunchRecords+6,Y       ; AD88
    STA LaunchRecords+7,Y       ; AD8B
B1A5_AD8E:
    TYA                         ; AD8E
    CLC                         ; AD8F
    ADC LaunchRecordStride      ; AD90
    TAY                         ; AD93
    JMP B1A5_AD22               ; AD94
B1A5_AD97:
    RTS                         ; AD97
SpawnStageObjects:
; evidence: calls SpawnPlayer and the type 1-$0F spawn routines AA83-ACE1 in turn
    JSR SpawnPlayer             ; AD98
    JSR SpawnObjectType1        ; AD9B
    JSR SpawnObjectType2        ; AD9E
    JSR SpawnObjectType3        ; ADA1
    JSR SpawnObjectType4        ; ADA4
    JSR SpawnObjectType5        ; ADA7
    JSR SpawnObjectType6        ; ADAA
    JSR SpawnObjectType7        ; ADAD
    JSR SpawnObjectType8        ; ADB0
    JSR SpawnObjectType9        ; ADB3
    JSR SpawnObjectType10       ; ADB6
    JSR SpawnObjectType11       ; ADB9
    JSR SpawnObjectType12       ; ADBC
    JSR SpawnObjectType13       ; ADBF
    JSR SpawnObjectType14       ; ADC2
    JSR SpawnObjectType15       ; ADC5
    RTS                         ; ADC8
FillSpawnTemplate:
; evidence: sets the fixed template fields $0D43-$0D45, $0D4B-$0D4F, $0D51 and $04/$05 = $0D42 before every SpawnObject call
    LDA #$00                    ; ADC9
    STA SpawnAction             ; ADCB
    LDA #$00                    ; ADCE
    STA SpawnAnimSet            ; ADD0
    LDA #$00                    ; ADD3
    STA SpawnAngle              ; ADD5
    LDA #$00                    ; ADD8
    STA SpawnFlags              ; ADDA
    LDA #$FF                    ; ADDD
    STA SpawnHealth             ; ADDF
    LDA #$00                    ; ADE2
    STA SpawnDamage             ; ADE4
    LDA #$0A                    ; ADE7
    STA SpawnProBank            ; ADE9
    LDA #$08                    ; ADEC
    STA SpawnFrameBank          ; ADEE
    LDA #$00                    ; ADF1
    STA SpawnByte15             ; ADF3
    LDA #$42                    ; ADF6
    STA $04                     ; ADF8
    LDA #$0D                    ; ADFA
    STA $05                     ; ADFC
    RTS                         ; ADFE
B1A5_ADFF:
    LDA #$01                    ; ADFF
    STA RoundEndStep            ; AE01
    JSR DrawScore               ; AE04
    LDA CatchDigits+1           ; AE07
    CMP CatchTarget             ; AE0A
    BCS B1A5_AE19               ; AE0D
    INC LivesLost               ; AE0F
    JSR EraseLifeIcon           ; AE12
    JSR QueueRoundFailedBlock   ; AE15
    RTS                         ; AE18
B1A5_AE19:
    INC Level                   ; AE19
    JSR QueueRoundClearedBlock  ; AE1C
    RTS                         ; AE1F
UpdateTimeCounter:
; evidence: every $60 frames ($057F) counts digits $0580/$0581/$0582 up and redraws; at 999 jumps to ADFF which sets $0578 = 1
    LDA TimeDigits+2            ; AE20
    CMP #$09                    ; AE23
    BNE B1A5_AE35               ; AE25
    LDA TimeDigits+1            ; AE27
    CMP #$09                    ; AE2A
    BNE B1A5_AE35               ; AE2C
    LDA TimeDigits              ; AE2E
    CMP #$09                    ; AE31
    BEQ B1A5_ADFF               ; AE33
B1A5_AE35:
    INC TimeFrameCounter        ; AE35
    LDA TimeFrameCounter        ; AE38
    CMP #$60                    ; AE3B
    BCC B1A5_AE51               ; AE3D
    LDA #$00                    ; AE3F
    STA TimeFrameCounter        ; AE41
    LDA TimeDigits              ; AE44
    CMP #$09                    ; AE47
    BEQ B1A5_AE52               ; AE49
    INC TimeDigits              ; AE4B
    JSR DrawTimeDigits          ; AE4E
B1A5_AE51:
    RTS                         ; AE51
B1A5_AE52:
    LDA #$00                    ; AE52
    STA TimeDigits              ; AE54
    LDA TimeDigits+1            ; AE57
    CMP #$09                    ; AE5A
    BEQ B1A5_AE65               ; AE5C
    INC TimeDigits+1            ; AE5E
    JSR DrawTimeDigits          ; AE61
    RTS                         ; AE64
B1A5_AE65:
    LDA #$00                    ; AE65
    STA TimeDigits+1            ; AE67
    LDA TimeDigits+2            ; AE6A
    CMP #$09                    ; AE6D
    BEQ B1A5_AE78               ; AE6F
    INC TimeDigits+2            ; AE71
    JSR DrawTimeDigits          ; AE74
    RTS                         ; AE77
B1A5_AE78:
    LDA #$00                    ; AE78
    STA TimeDigits              ; AE7A
    STA TimeDigits+1            ; AE7D
    STA TimeDigits+2            ; AE80
    JSR DrawTimeDigits          ; AE83
    RTS                         ; AE86
DrawTimeDigits:
; evidence: draws digits $0582/$0581/$0580 at offsets $34/$36/$38 with QueueScreenBlockX2
    LDA TimeDigits+2            ; AE87
    ASL A                       ; AE8A
    TAY                         ; AE8B
    LDA B1A5_AF97,Y             ; AE8C
    STA $04                     ; AE8F
    LDA B1A5_AF98,Y             ; AE91
    STA $05                     ; AE94
    LDA #$34                    ; AE96
    STA $02                     ; AE98
    LDA #$00                    ; AE9A
    STA $03                     ; AE9C
    LDA #$01                    ; AE9E
    STA $06                     ; AEA0
    LDA #$02                    ; AEA2
    STA $07                     ; AEA4
    JSR QueueScreenBlockX2      ; AEA6
    LDA TimeDigits+1            ; AEA9
    ASL A                       ; AEAC
    TAY                         ; AEAD
    LDA B1A5_AF97,Y             ; AEAE
    STA $04                     ; AEB1
    LDA B1A5_AF98,Y             ; AEB3
    STA $05                     ; AEB6
    LDA #$36                    ; AEB8
    STA $02                     ; AEBA
    LDA #$00                    ; AEBC
    STA $03                     ; AEBE
    LDA #$01                    ; AEC0
    STA $06                     ; AEC2
    LDA #$02                    ; AEC4
    STA $07                     ; AEC6
    JSR QueueScreenBlockX2      ; AEC8
    LDA TimeDigits              ; AECB
    ASL A                       ; AECE
    TAY                         ; AECF
    LDA B1A5_AF97,Y             ; AED0
    STA $04                     ; AED3
    LDA B1A5_AF98,Y             ; AED5
    STA $05                     ; AED8
    LDA #$38                    ; AEDA
    STA $02                     ; AEDC
    LDA #$00                    ; AEDE
    STA $03                     ; AEE0
    LDA #$01                    ; AEE2
    STA $06                     ; AEE4
    LDA #$02                    ; AEE6
    STA $07                     ; AEE8
    JSR QueueScreenBlockX2      ; AEEA
    RTS                         ; AEED
InitLevelTime:
; evidence: sets $0581/$0580 from a table by level $0586 and $0582 = 9, DrawTimeDigits, waits NMI
    LDA Level                   ; AEEE
    ASL A                       ; AEF1
    TAY                         ; AEF2
    LDA B1A5_AFB9,Y             ; AEF3
    STA TimeDigits+1            ; AEF6
    LDA B1A5_AFBA,Y             ; AEF9
    STA TimeDigits              ; AEFC
    LDA #$09                    ; AEFF
    STA TimeDigits+2            ; AF01
    JSR DrawTimeDigits          ; AF04
    LDA NMIFlag                 ; AF07
    AND #$7F                    ; AF09
    STA NMIFlag                 ; AF0B
    JSR WaitNMI                 ; AF0D
    LDA Level                   ; AF10
    ASL A                       ; AF13
    TAY                         ; AF14
    LDA B1A5_AFAC,Y             ; AF15
    STA CatchTarget             ; AF18
    LDA Level                   ; AF1B
    ASL A                       ; AF1E
    TAY                         ; AF1F
    LDA B1A5_AFAB,Y             ; AF20
    ASL A                       ; AF23
    TAY                         ; AF24
    LDA B1A5_AF97,Y             ; AF25
    STA $04                     ; AF28
    LDA B1A5_AF98,Y             ; AF2A
    STA $05                     ; AF2D
    LDA #$2A                    ; AF2F
    STA $02                     ; AF31
    LDA #$00                    ; AF33
    STA $03                     ; AF35
    LDA #$01                    ; AF37
    STA $06                     ; AF39
    LDA #$02                    ; AF3B
    STA $07                     ; AF3D
    JSR QueueScreenBlockX2      ; AF3F
    LDA #$1C                    ; AF42
    STA $04                     ; AF44
    LDA #$00                    ; AF46
    STA $05                     ; AF48
    LDA #$22                    ; AF4A
    STA $02                     ; AF4C
    LDA #$00                    ; AF4E
    STA $03                     ; AF50
    JSR QueueBlock1x2           ; AF52
    LDA NMIFlag                 ; AF55
    AND #$7F                    ; AF57
    STA NMIFlag                 ; AF59
    JSR WaitNMI                 ; AF5B
    LDA #$1C                    ; AF5E
    STA $04                     ; AF60
    LDA #$00                    ; AF62
    STA $05                     ; AF64
    LDA #$2C                    ; AF66
    STA $02                     ; AF68
    LDA #$00                    ; AF6A
    STA $03                     ; AF6C
    JSR QueueBlock1x2           ; AF6E
    LDA NMIFlag                 ; AF71
    AND #$7F                    ; AF73
    STA NMIFlag                 ; AF75
    JSR WaitNMI                 ; AF77
    LDA #$18                    ; AF7A
    STA $04                     ; AF7C
    LDA #$00                    ; AF7E
    STA $05                     ; AF80
    LDA #$3A                    ; AF82
    STA $02                     ; AF84
    LDA #$00                    ; AF86
    STA $03                     ; AF88
    JSR QueueBlock1x2           ; AF8A
    LDA NMIFlag                 ; AF8D
    AND #$7F                    ; AF8F
    STA NMIFlag                 ; AF91
    JSR WaitNMI                 ; AF93
    RTS                         ; AF96
B1A5_AF97:
; data region $34AF97-$34AF97 (table): bank 1A5 $AF97: low byte of entry 0 (tile word $003A) of the 10-word time digit table $AF97, read by LDA $AF97,Y at $AE8C/$AEAE/$AED0 in DrawTimeDigits with Y = 2 * a time digit and at $AF25 with Y = 2 * the level's value from $AFAB, just before LDA $AF98,Y with the same Y; the high byte $AF98 of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 occurred there; $AF97 itself is also the discarded read after the RTS at $AF96, so its own flag is not the evidence
    .byte $3A
B1A5_AF98:
    .byte $00,$38,$00,$36,$00,$34,$00,$2C,$00,$2A,$00,$22,$00,$20,$00,$1E
    .byte $00,$1C,$00
B1A5_AFAB:
    .byte $06
B1A5_AFAC:
    .byte $03
; data region $34AFAD-$34AFB8 (table): entries 1-6 (byte pairs) of the level table at $AFAB: LDA $AFAC,Y at $AF15 (catch target to $0587) and LDA $AFAB,Y at $AF20 (target digit picture) in InitLevelTime, Y = 2 * Level ($0586, 0-6)
    .byte $05,$04,$06,$03,$05,$04,$06,$03,$05,$04,$05,$04
B1A5_AFB9:
    .byte $03
B1A5_AFBA:
    .byte $09
; data region $34AFBB-$34AFC6 (table): entries 1-6 of the level time table at $AFB9, read by LDA $AFB9,Y / $AFBA,Y at $AEF3/$AEF9 (InitLevelTime, the time digits $0581/$0580) with Y = 2 * Level (0-6)
    .byte $03,$09,$03,$09,$03,$09,$03,$09,$03,$09,$03,$09
GetLaunchGravity:
; A = Y speed high byte: $F9 -> $40, $FA -> $38, $FB -> $30, else $28 (stored as the record's Y acceleration $058F, used for $0C44)
    CMP #$F9                    ; AFC7
    BNE B1A5_AFCE               ; AFC9
    LDA #$40                    ; AFCB
    RTS                         ; AFCD
B1A5_AFCE:
    CMP #$FA                    ; AFCE
    BNE B1A5_AFD5               ; AFD0
    LDA #$38                    ; AFD2
    RTS                         ; AFD4
B1A5_AFD5:
    CMP #$FB                    ; AFD5
    BNE B1A5_AFDC               ; AFD7
    LDA #$30                    ; AFD9
    RTS                         ; AFDB
B1A5_AFDC:
    LDA #$28                    ; AFDC
    RTS                         ; AFDE
SpawnPauseObject:
; object type $10 at object 0's position in slots 1-16; called (JSR $AFDF) by HandlePause when Start pauses the game
    LDY #$00                    ; AFDF
    LDA #$10                    ; AFE1
    STA SpawnType               ; AFE3
    LDA #$00                    ; AFE6
    STA SpawnAction             ; AFE8
    LDA #$00                    ; AFEB
    STA SpawnAnimSet            ; AFED
    LDA #$00                    ; AFF0
    STA SpawnAngle              ; AFF2
    LDA ObjYLo,Y                ; AFF5
    STA SpawnY                  ; AFF8
    LDA ObjYHi,Y                ; AFFB
    STA SpawnYHi                ; AFFE
    LDA ObjXLo,Y                ; B001
    STA SpawnX                  ; B004
    LDA ObjXHi,Y                ; B007
    STA SpawnXHi                ; B00A
    LDA #$00                    ; B00D
    STA SpawnHitClass           ; B00F
    LDA #$00                    ; B012
    STA SpawnFlags              ; B014
    LDA #$FF                    ; B017
    STA SpawnHealth             ; B019
    LDA #$00                    ; B01C
    STA SpawnDamage             ; B01E
    LDA #$0A                    ; B021
    STA SpawnProBank            ; B023
    LDA #$08                    ; B026
    STA SpawnFrameBank          ; B028
    LDA #$0A                    ; B02B
    STA SpawnSpriteAttr         ; B02D
    LDA #$00                    ; B030
    STA SpawnByte15             ; B032
    LDA #$42                    ; B035
    STA $04                     ; B037
    LDA #$0D                    ; B039
    STA $05                     ; B03B
    JSR EmptyStub               ; B03D
    JSR SpawnObjectSlots1to16   ; B040
    RTS                         ; B043
QueueRoundFailedBlock:
; 4x2 stage block (offset $0888) to PPU $031C on both nametables, waits for the NMI; called when the time runs out with fewer catches $057D than $0587 (after EraseLifeIcon)
    LDA #$88                    ; B044
    STA $04                     ; B046
    LDA #$08                    ; B048
    STA $05                     ; B04A
    LDA #$1C                    ; B04C
    STA $02                     ; B04E
    LDA #$03                    ; B050
    STA $03                     ; B052
    LDA #$04                    ; B054
    STA $06                     ; B056
    LDA #$02                    ; B058
    STA $07                     ; B05A
    JSR QueueScreenBlockX2      ; B05C
    LDA #$88                    ; B05F
    STA $04                     ; B061
    LDA #$08                    ; B063
    STA $05                     ; B065
    LDA #$1C                    ; B067
    STA $02                     ; B069
    LDA #$03                    ; B06B
    STA $03                     ; B06D
    LDA #$04                    ; B06F
    STA $06                     ; B071
    LDA #$02                    ; B073
    STA $07                     ; B075
    JSR QueueScreenBlockX2_2    ; B077
    LDA NMIFlag                 ; B07A
    AND #$7F                    ; B07C
    STA NMIFlag                 ; B07E
    JSR WaitNMI                 ; B080
    RTS                         ; B083
QueueLevelBlock:
; 6x2 stage block picked by level $0586 (table $B0D2) to PPU $031C on both nametables, waits for the NMI; called at round start
    LDA Level                   ; B084
    ASL A                       ; B087
    TAY                         ; B088
    LDA B1A5_B0D2,Y             ; B089
    STA $04                     ; B08C
    LDA B1A5_B0D3,Y             ; B08E
    STA $05                     ; B091
    LDA #$1C                    ; B093
    STA $02                     ; B095
    LDA #$03                    ; B097
    STA $03                     ; B099
    LDA #$06                    ; B09B
    STA $06                     ; B09D
    LDA #$02                    ; B09F
    STA $07                     ; B0A1
    JSR QueueScreenBlockX2      ; B0A3
    LDA Level                   ; B0A6
    ASL A                       ; B0A9
    TAY                         ; B0AA
    LDA B1A5_B0D2,Y             ; B0AB
    STA $04                     ; B0AE
    LDA B1A5_B0D3,Y             ; B0B0
    STA $05                     ; B0B3
    LDA #$1C                    ; B0B5
    STA $02                     ; B0B7
    LDA #$03                    ; B0B9
    STA $03                     ; B0BB
    LDA #$06                    ; B0BD
    STA $06                     ; B0BF
    LDA #$02                    ; B0C1
    STA $07                     ; B0C3
    JSR QueueScreenBlockX2_2    ; B0C5
    LDA NMIFlag                 ; B0C8
    AND #$7F                    ; B0CA
    STA NMIFlag                 ; B0CC
    JSR WaitNMI                 ; B0CE
    RTS                         ; B0D1
B1A5_B0D2:
; data region $34B0D2-$34B0D2 (table): bank 1A5 $B0D2: low byte of entry 0 (block word $0900, level 0) of the level banner block table $B0D2, read by LDA $B0D2,Y at $B089 and $B0AB in QueueLevelBlock with Y = 2 * Level (0-6), just before LDA $B0D3,Y at $B08E/$B0B0 with the same Y; the high byte $B0D3 of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (the first level) occurred there; entries 1-6 are noted at $B0D4; $B0D2 itself is also the discarded read after the RTS at $B0D1, so its own flag is not the evidence
    .byte $00
B1A5_B0D3:
    .byte $09
; data region $34B0D4-$34B0DF (table): entries 1-6 of the level banner block table at $B0D2, read by LDA $B0D2,Y / $B0D3,Y at $B089/$B08E and $B0AB/$B0B0 (QueueLevelBlock) with Y = 2 * Level (0-6)
    .byte $0C,$09,$18,$09,$24,$09,$80,$09,$8C,$09,$98,$09
QueueAllLevelsBanner:
; 12x2 stage block (offset $0A00) to PPU $0294 on both nametables, waits for the NMI; called when the level counter $0586 reaches 7
    LDA #$00                    ; B0E0
    STA $04                     ; B0E2
    LDA #$0A                    ; B0E4
    STA $05                     ; B0E6
    LDA #$94                    ; B0E8
    STA $02                     ; B0EA
    LDA #$02                    ; B0EC
    STA $03                     ; B0EE
    LDA #$0C                    ; B0F0
    STA $06                     ; B0F2
    LDA #$02                    ; B0F4
    STA $07                     ; B0F6
    JSR QueueScreenBlockX2      ; B0F8
    LDA #$00                    ; B0FB
    STA $04                     ; B0FD
    LDA #$0A                    ; B0FF
    STA $05                     ; B101
    LDA #$94                    ; B103
    STA $02                     ; B105
    LDA #$02                    ; B107
    STA $03                     ; B109
    LDA #$0C                    ; B10B
    STA $06                     ; B10D
    LDA #$02                    ; B10F
    STA $07                     ; B111
    JSR QueueScreenBlockX2_2    ; B113
    LDA NMIFlag                 ; B116
    AND #$7F                    ; B118
    STA NMIFlag                 ; B11A
    JSR WaitNMI                 ; B11C
    RTS                         ; B11F
QueueBlock1x2:
; $06/$07 = 1x2, then QueueScreenBlockX2
    LDA #$01                    ; B120
    STA $06                     ; B122
    LDA #$02                    ; B124
    STA $07                     ; B126
    JSR QueueScreenBlockX2      ; B128
    RTS                         ; B12B
QueueRoundStartBlock:
; 4x2 stage block (offset $0890) to PPU $031C on both nametables, waits for the NMI; called at round start and after the last level
    LDA #$90                    ; B12C
    STA $04                     ; B12E
    LDA #$08                    ; B130
    STA $05                     ; B132
    LDA #$1C                    ; B134
    STA $02                     ; B136
    LDA #$03                    ; B138
    STA $03                     ; B13A
    LDA #$04                    ; B13C
    STA $06                     ; B13E
    LDA #$02                    ; B140
    STA $07                     ; B142
    JSR QueueScreenBlockX2      ; B144
    LDA #$90                    ; B147
    STA $04                     ; B149
    LDA #$08                    ; B14B
    STA $05                     ; B14D
    LDA #$1C                    ; B14F
    STA $02                     ; B151
    LDA #$03                    ; B153
    STA $03                     ; B155
    LDA #$04                    ; B157
    STA $06                     ; B159
    LDA #$02                    ; B15B
    STA $07                     ; B15D
    JSR QueueScreenBlockX2_2    ; B15F
    LDA NMIFlag                 ; B162
    AND #$7F                    ; B164
    STA NMIFlag                 ; B166
    JSR WaitNMI                 ; B168
    RTS                         ; B16B
QueueRoundClearedBlock:
; 4x2 stage block (offset $0898) to PPU $031C on both nametables, waits for the NMI; called when the time runs out with enough catches (level $0586 + 1)
    LDA #$98                    ; B16C
    STA $04                     ; B16E
    LDA #$08                    ; B170
    STA $05                     ; B172
    LDA #$1C                    ; B174
    STA $02                     ; B176
    LDA #$03                    ; B178
    STA $03                     ; B17A
    LDA #$04                    ; B17C
    STA $06                     ; B17E
    LDA #$02                    ; B180
    STA $07                     ; B182
    JSR QueueScreenBlockX2      ; B184
    LDA #$98                    ; B187
    STA $04                     ; B189
    LDA #$08                    ; B18B
    STA $05                     ; B18D
    LDA #$1C                    ; B18F
    STA $02                     ; B191
    LDA #$03                    ; B193
    STA $03                     ; B195
    LDA #$04                    ; B197
    STA $06                     ; B199
    LDA #$02                    ; B19B
    STA $07                     ; B19D
    JSR QueueScreenBlockX2_2    ; B19F
    LDA NMIFlag                 ; B1A2
    AND #$7F                    ; B1A4
    STA NMIFlag                 ; B1A6
    JSR WaitNMI                 ; B1A8
    RTS                         ; B1AB
QueueRoundStartBanner:
; 12x2 stage block (offset $0A18) to PPU $0294 on both nametables, waits for the NMI; called at round start
    LDA #$18                    ; B1AC
    STA $04                     ; B1AE
    LDA #$0A                    ; B1B0
    STA $05                     ; B1B2
    LDA #$94                    ; B1B4
    STA $02                     ; B1B6
    LDA #$02                    ; B1B8
    STA $03                     ; B1BA
    LDA #$0C                    ; B1BC
    STA $06                     ; B1BE
    LDA #$02                    ; B1C0
    STA $07                     ; B1C2
    JSR QueueScreenBlockX2      ; B1C4
    LDA #$18                    ; B1C7
    STA $04                     ; B1C9
    LDA #$0A                    ; B1CB
    STA $05                     ; B1CD
    LDA #$94                    ; B1CF
    STA $02                     ; B1D1
    LDA #$02                    ; B1D3
    STA $03                     ; B1D5
    LDA #$0C                    ; B1D7
    STA $06                     ; B1D9
    LDA #$02                    ; B1DB
    STA $07                     ; B1DD
    JSR QueueScreenBlockX2_2    ; B1DF
    LDA NMIFlag                 ; B1E2
    AND #$7F                    ; B1E4
    STA NMIFlag                 ; B1E6
    JSR WaitNMI                 ; B1E8
    RTS                         ; B1EB
    .incbin "baserom.bin", $34B1EC, $0E14   ; 0% read by CPU
