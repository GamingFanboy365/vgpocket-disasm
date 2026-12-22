; Earth'sstarfighter -- bank $05E, file $0BC000-$0BDFFF, CPU $C000-$DFFF
; code 7073 bytes, CPU data 775, graphics 0, untouched 726
.segment "BANK_05E"

LoadRoundPointers:
; InitRoundVariables, bank 0; by round $80: bank $83 (table $8F55) and the map, metatile, CHR-list and palette pointers $90-$99 (tables $8F59-$8F7A)
    JSR InitRoundVariables      ; C000
    JSR MapBank0At8000Direct    ; C003
    LDX RoundNumber             ; C006
    LDA B040_8F55,X             ; C008
    STA RoundBank               ; C00B
    LDA RoundNumber             ; C00D
    ASL A                       ; C00F
    TAY                         ; C010
    LDA B040_8F59,Y             ; C011
    STA MapDataPtr              ; C014
    LDA B040_8F59+1,Y           ; C016
    STA MapDataPtr+1            ; C019
    LDA B040_8F61,Y             ; C01B
    STA MapRowsPtr              ; C01E
    LDA B040_8F62,Y             ; C020
    STA MapRowsPtr+1            ; C023
    LDA B040_8F69,Y             ; C025
    STA MetatileTablePtr        ; C028
    LDA B040_8F6A,Y             ; C02A
    STA MetatileTablePtr+1      ; C02D
    LDA B040_8F71,Y             ; C02F
    STA ChrListPtr              ; C032
    LDA B040_8F71+1,Y           ; C034
    STA ChrListPtr+1            ; C037
    LDA B040_8F79,Y             ; C039
    STA PalettePtr              ; C03C
    LDA B040_8F79+1,Y           ; C03E
    STA PalettePtr+1            ; C041
    RTS                         ; C043
InitRoundScreen:
; MapRoundBank, ReadMapSize, LoadRoundPalette, DrawInitialMapScreen, LoadRoundChrBanks; $0500 = 4
    JSR MapRoundBank            ; C044
    JSR ReadMapSize             ; C047
    JSR LoadRoundPalette        ; C04A
    JSR DrawInitialMapScreen    ; C04D
    JSR LoadRoundChrBanks       ; C050
    LDA #$04                    ; C053
    STA RoundScreenFlag         ; C055
    RTS                         ; C058
SelectButtonStub:
; a lone RTS, called every frame while Select is held (Main's pad tests)
    RTS                         ; C059
UpdatePlayerAndStatus:
; DrawStatusBar, UpdateGameOver, UpdatePlayer1GameOver, RunPlayerState, DrawPlayer
    JSR DrawStatusBar           ; C05A
    JSR UpdateGameOver          ; C05D
    JSR UpdatePlayer1GameOver   ; C060
    JSR RunPlayerState          ; C063
    JSR DrawPlayer              ; C066
    RTS                         ; C069
RunAndDrawObjects:
; RunAllObjects, then DrawAllObjects
    JSR RunAllObjects           ; C06A
    JSR DrawAllObjects          ; C06D
    RTS                         ; C070
UpdateScrollAndRoundEnd:
; toggles the frame parity bit $0635, UpdateRoundClear, CheckMapScroll
    LDA FrameParity             ; C071
    EOR #$01                    ; C074
    STA FrameParity             ; C076
    JSR UpdateRoundClear        ; C079
    JSR CheckMapScroll          ; C07C
    RTS                         ; C07F
JumpIndirect06:
    JMP ($0006)                 ; C080
ResetBank8000:
    LDA #$00                    ; C083
    STA Bank8000Copy            ; C085
    JSR SetBank8000             ; C087
    RTS                         ; C08A
NumberToDigits:
    LDA #$10                    ; C08B
    STA DivDivisor              ; C08D
    LDA #$27                    ; C08F
    STA DivDivisor+1            ; C091
    JSR Divide32by16            ; C093
    LDA DivDividend             ; C096
    STA NumberDigits+4          ; C098
    JSR RemainderToDividend     ; C09A
    LDA #$E8                    ; C09D
    STA DivDivisor              ; C09F
    LDA #$03                    ; C0A1
    STA DivDivisor+1            ; C0A3
    JSR Divide32by16            ; C0A5
    LDA DivDividend             ; C0A8
    STA NumberDigits+3          ; C0AA
    JSR RemainderToDividend     ; C0AC
    LDA #$64                    ; C0AF
    STA DivDivisor              ; C0B1
    LDA #$00                    ; C0B3
    STA DivDivisor+1            ; C0B5
    JSR Divide32by16            ; C0B7
    LDA DivDividend             ; C0BA
    STA NumberDigits+2          ; C0BC
    JSR RemainderToDividend     ; C0BE
    LDA #$0A                    ; C0C1
    STA DivDivisor              ; C0C3
    LDA #$00                    ; C0C5
    STA DivDivisor+1            ; C0C7
    JSR Divide32by16            ; C0C9
    LDA DivDividend             ; C0CC
    STA NumberDigits+1          ; C0CE
    LDA MulProduct              ; C0D0
    STA NumberDigits            ; C0D2
    RTS                         ; C0D4
RemainderToDividend:
    LDA #$00                    ; C0D5
    STA DivDividend+2           ; C0D7
    STA DivDividend+3           ; C0D9
    LDA MulProduct              ; C0DB
    STA DivDividend             ; C0DD
    LDA MulProduct+1            ; C0DF
    STA DivDividend+1           ; C0E1
    RTS                         ; C0E3
StartMapScroll:
; $0600 = 0, scroll speed $0544 = 1, $0542 = 1, direction $0543 = $80 (up)
    LDA #$00                    ; C0E4
    STA ScrollStarted           ; C0E6
    LDA #$01                    ; C0E9
    STA ScrollStep              ; C0EB
    STA ScrollDistance          ; C0EE
    LDA #$80                    ; C0F1
    STA ScrollDirection         ; C0F3
    RTS                         ; C0F6
CheckMapScroll:
; while scroll Y high byte $53 is not 0 and $0600 = 0: StartMapScroll
    LDA ScrollYPos+1            ; C0F7
    CMP #$00                    ; C0F9
    BNE LC0FE                   ; C0FB
    RTS                         ; C0FD
LC0FE:
    LDA ScrollStarted           ; C0FE
    CMP #$00                    ; C101
    BEQ StartMapScroll          ; C103
    CLC                         ; C105
    ADC #$01                    ; C106
    STA ScrollStarted           ; C108
    RTS                         ; C10B
DrawPlayer:
; metasprite $0655 at player X $0651, Y $0653 (DrawMetasprite in bank 0)
    JSR ResetBank8000           ; C10C
    LDA PlayerX                 ; C10F
    STA MetaspriteX             ; C112
    LDA PlayerY                 ; C114
    STA MetaspriteY             ; C117
    LDA PlayerMetasprite        ; C119
    STA MetaspriteNumber        ; C11C
    JSR DrawMetasprite          ; C11E
    JSR MapRoundBank            ; C121
    RTS                         ; C124
RunPlayerState:
; jumps through the table at $C138 by player state $065E: explosion frames $24-$27 (sound $11), respawn at $80/$CC or game over, blinking
    LDA PlayerState             ; C125
    ASL A                       ; C128
    TAY                         ; C129
    LDA LC138,Y                 ; C12A
    STA $06                     ; C12D
    LDA LC138+1,Y               ; C12F
    STA $07                     ; C132
    JSR JumpIndirect06          ; C134
    RTS                         ; C137
LC138:
; data region $0BC138-$0BC138 (table): bank 05E $C138: low byte of entry 0 ($C14A, a lone RTS) of the player state jump table $C138 (9 words to $C149), read by LDA $C138,Y at $C12A in RunPlayerState $C125 with Y = PlayerState * 2; a traced run of Earth'sstarfighter reads it there with Y = 0 (player state 0, every frame of normal play)
    .addr LC14A                 ; C138
    .addr LC14B                 ; C13A
    .addr LC166                 ; C13C
    .addr LC188                 ; C13E
    .addr LC1AA                 ; C140
    .addr LC1CC                 ; C142
    .addr LC1E7                 ; C144
    .addr StartPlayerBlink      ; C146
    .addr LC24C                 ; C148
LC14A:
    RTS                         ; C14A
LC14B:
    LDA #$11                    ; C14B
    STA SndRequest              ; C14D
    LDA LC163                   ; C150
    STA PlayerMetasprite        ; C153
    LDA LC164                   ; C156
    STA PlayerTimer             ; C159
    LDA LC165                   ; C15C
    STA PlayerState             ; C15F
    RTS                         ; C162
LC163:
; data region $0BC163-$0BC163 (table): bank 05E $C163: byte 0 of the 3-byte parameter block $C163-$C165 ($24) placed after the code of the routine at $C14B, which reads it with an absolute address: LDA $C163 at $C150, followed by STA PlayerMetasprite (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $24
LC164:
    .byte $08
LC165:
    .byte $02
LC166:
    LDA PlayerTimer             ; C166
    SEC                         ; C169
    SBC #$01                    ; C16A
    BEQ LC172                   ; C16C
    STA PlayerTimer             ; C16E
    RTS                         ; C171
LC172:
    LDA LC185                   ; C172
    STA PlayerMetasprite        ; C175
    LDA LC186                   ; C178
    STA PlayerTimer             ; C17B
    LDA LC187                   ; C17E
    STA PlayerState             ; C181
    RTS                         ; C184
LC185:
; data region $0BC185-$0BC185 (table): bank 05E $C185: byte 0 of the 3-byte parameter block $C185-$C187 ($25) placed after the code of the routine at $C172, which reads it with an absolute address: LDA $C185 at $C172, followed by STA PlayerMetasprite (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $25
LC186:
    .byte $08
LC187:
    .byte $03
LC188:
    LDA PlayerTimer             ; C188
    SEC                         ; C18B
    SBC #$01                    ; C18C
    BEQ LC194                   ; C18E
    STA PlayerTimer             ; C190
    RTS                         ; C193
LC194:
    LDA LC1A7                   ; C194
    STA PlayerMetasprite        ; C197
    LDA LC1A8                   ; C19A
    STA PlayerTimer             ; C19D
    LDA LC1A9                   ; C1A0
    STA PlayerState             ; C1A3
    RTS                         ; C1A6
LC1A7:
; data region $0BC1A7-$0BC1A7 (table): bank 05E $C1A7: byte 0 of the 3-byte parameter block $C1A7-$C1A9 ($26) placed after the code of the routine at $C194, which reads it with an absolute address: LDA $C1A7 at $C194, followed by STA PlayerMetasprite (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $26
LC1A8:
    .byte $08
LC1A9:
    .byte $04
LC1AA:
    LDA PlayerTimer             ; C1AA
    SEC                         ; C1AD
    SBC #$01                    ; C1AE
    BEQ LC1B6                   ; C1B0
    STA PlayerTimer             ; C1B2
    RTS                         ; C1B5
LC1B6:
    LDA LC1C9                   ; C1B6
    STA PlayerMetasprite        ; C1B9
    LDA LC1CA                   ; C1BC
    STA PlayerTimer             ; C1BF
    LDA LC1CB                   ; C1C2
    STA PlayerState             ; C1C5
    RTS                         ; C1C8
LC1C9:
; data region $0BC1C9-$0BC1C9 (table): bank 05E $C1C9: byte 0 of the 3-byte parameter block $C1C9-$C1CB ($27) placed after the code of the routine at $C1B6, which reads it with an absolute address: LDA $C1C9 at $C1B6, followed by STA PlayerMetasprite (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $27
LC1CA:
    .byte $08
LC1CB:
    .byte $05
LC1CC:
    LDA PlayerTimer             ; C1CC
    SEC                         ; C1CF
    SBC #$01                    ; C1D0
    BEQ LC1D8                   ; C1D2
    STA PlayerTimer             ; C1D4
    RTS                         ; C1D7
LC1D8:
    LDA LC1E5                   ; C1D8
    STA PlayerTimer             ; C1DB
    LDA LC1E6                   ; C1DE
    STA PlayerState             ; C1E1
    RTS                         ; C1E4
LC1E5:
; data region $0BC1E5-$0BC1E5 (table): bank 05E $C1E5: byte 0 of the 2-byte parameter block $C1E5-$C1E6 ($08) placed after the code of the routine at $C1D8, which reads it with an absolute address: LDA $C1E5 at $C1D8, followed by STA PlayerTimer (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $08
LC1E6:
    .byte $06
LC1E7:
    LDA PlayerTimer             ; C1E7
    SEC                         ; C1EA
    SBC #$01                    ; C1EB
    BEQ LC1F3                   ; C1ED
    STA PlayerTimer             ; C1EF
    RTS                         ; C1F2
LC1F3:
    LDA GameOver                ; C1F3
    CMP #$01                    ; C1F6
    BEQ LC229                   ; C1F8
    LDA Player1Over             ; C1FA
    CMP #$01                    ; C1FD
    BEQ LC229                   ; C1FF
    LDA LC22F                   ; C201
    STA PlayerState             ; C204
    LDA LC230                   ; C207
    STA PlayerMetasprite        ; C20A
    LDA LC231                   ; C20D
    STA PlayerFlags             ; C210
    LDA LC232                   ; C213
    STA PlayerX                 ; C216
    LDA LC233                   ; C219
    STA PlayerY                 ; C21C
    LDA LC234                   ; C21F
    STA ShotPower               ; C222
    JSR StartPlayerBlink        ; C225
    RTS                         ; C228
LC229:
    LDA #$36                    ; C229
    STA PlayerMetasprite        ; C22B
    RTS                         ; C22E
LC22F:
; data region $0BC22F-$0BC22F (table): bank 05E $C22F: byte 0 of the 6-byte parameter block $C22F-$C234 ($07) placed after the code of the routine at $C1F3, which reads it with an absolute address: LDA $C22F at $C201, followed by STA PlayerState (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $07
LC230:
    .byte $00
LC231:
    .byte $03
LC232:
    .byte $80
LC233:
    .byte $CC
LC234:
    .byte $00
StartPlayerBlink:
; blink timer $065F = $40, player state $065E = 8, $065C bit 5 (no collisions while set)
    LDA LC24A                   ; C235
    STA PlayerTimer             ; C238
    LDA LC24B                   ; C23B
    STA PlayerState             ; C23E
    LDA PlayerFlags             ; C241
    ORA #$20                    ; C244
    STA PlayerFlags             ; C246
    RTS                         ; C249
LC24A:
; data region $0BC24A-$0BC24A (table): bank 05E $C24A: byte 0 of the 2-byte parameter block $C24A-$C24B ($40) placed after the code of StartPlayerBlink $C235, which reads it with an absolute address: LDA $C24A at $C235, followed by STA PlayerTimer (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $40
LC24B:
    .byte $08
LC24C:
    LDA PlayerTimer             ; C24C
    SEC                         ; C24F
    SBC #$01                    ; C250
    BEQ LC26C                   ; C252
    STA PlayerTimer             ; C254
    LDA PlayerMetasprite        ; C257
    CMP #$03                    ; C25A
    BCC LC265                   ; C25C
    SEC                         ; C25E
    SBC #$45                    ; C25F
    STA PlayerMetasprite        ; C261
    RTS                         ; C264
LC265:
    CLC                         ; C265
    ADC #$45                    ; C266
    STA PlayerMetasprite        ; C268
    RTS                         ; C26B
LC26C:
    LDA LC28B                   ; C26C
    STA PlayerState             ; C26F
    LDA PlayerFlags             ; C272
    AND #$DF                    ; C275
    STA PlayerFlags             ; C277
    LDA PlayerMetasprite        ; C27A
    CMP #$03                    ; C27D
    BCC LC287                   ; C27F
    SEC                         ; C281
    SBC #$45                    ; C282
    STA PlayerMetasprite        ; C284
LC287:
    STA PlayerMetasprite        ; C287
    RTS                         ; C28A
LC28B:
; data region $0BC28B-$0BC28B (table): bank 05E $C28B: the one-byte parameter at $C28B ($00) placed after the code of the routine at $C26C, which reads it with an absolute address: LDA $C28B at $C26C, followed by STA PlayerState (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC28C:
    RTS                         ; C28C
FirePlayerShot:
; A button: unless $065C = $13: sound $13, bank 0, then by shot type $0661 (0: SpawnForwardShots; 1 and 2 the better shots) and MapRoundBank
    LDA DemoIdleFlag            ; C28D
    CMP #$01                    ; C290
    BEQ LC29E                   ; C292
    LDA DemoMode                ; C294
    CMP #$01                    ; C297
    BNE LC29E                   ; C299
    JMP ExitDemoToSelect        ; C29B
LC29E:
    LDA PlayerFlags             ; C29E
    CMP #$13                    ; C2A1
    BEQ LC28C                   ; C2A3
    LDA #$13                    ; C2A5
    STA SndRequest              ; C2A7
    JSR MapBank0ForShot         ; C2AA
    LDA ShotPower               ; C2AD
    CMP #$00                    ; C2B0
    BEQ LC2BC                   ; C2B2
    CMP #$01                    ; C2B4
    BEQ LC2C3                   ; C2B6
    CMP #$02                    ; C2B8
    BEQ LC2CA                   ; C2BA
LC2BC:
    JSR SpawnForwardShots       ; C2BC
    JSR MapRoundBank            ; C2BF
    RTS                         ; C2C2
LC2C3:
    JSR SpawnDoubleShots        ; C2C3
    JSR MapRoundBank            ; C2C6
    RTS                         ; C2C9
LC2CA:
    JSR SpawnTripleShots        ; C2CA
    JSR MapRoundBank            ; C2CD
    RTS                         ; C2D0
MapBank0ForShot:
; $32 = 0 and SetBank8000, for FirePlayerShot
    LDA #$00                    ; C2D1
    STA Bank8000Copy            ; C2D3
    JMP SetBank8000             ; C2D5
LC2D8:
    PLA                         ; C2D8
    RTS                         ; C2D9
RunAllObjects:
; for the 40 slots with $0800 bit 0 set: $0608 = slot, handler from the table at $C318 by type $0940 & $7F, entry by state $0918
    LDA #$00                    ; C2DA
LC2DC:
    PHA                         ; C2DC
    TAY                         ; C2DD
    CMP #$28                    ; C2DE
    BEQ LC2D8                   ; C2E0
    LDA ObjActive,Y             ; C2E2
    AND #$01                    ; C2E5
    BEQ LC311                   ; C2E7
    STY CurObject               ; C2E9
    LDA ObjType,Y               ; C2EC
    AND #$7F                    ; C2EF
    ASL A                       ; C2F1
    TAY                         ; C2F2
    LDA LC318,Y                 ; C2F3
    STA $08                     ; C2F6
    LDA LC318+1,Y               ; C2F8
    STA $09                     ; C2FB
    LDY CurObject               ; C2FD
    LDA ObjState,Y              ; C300
    ASL A                       ; C303
    TAY                         ; C304
    LDA ($08),Y                 ; C305
    STA $06                     ; C307
    INY                         ; C309
    LDA ($08),Y                 ; C30A
    STA $07                     ; C30C
    JSR JumpIndirect06          ; C30E
LC311:
    PLA                         ; C311
    CLC                         ; C312
    ADC #$01                    ; C313
    JMP LC2DC                   ; C315
LC318:
; data region $0BC318-$0BC319 (unused): object type table LC318 entry 0: object types used are 1-$12 (spawn lists), $13-$1C (made by code) and $1D; type 0 marks a free slot and its handler word is never read
    .addr LC354                 ; C318
    .addr LC354                 ; C31A
    .addr LC370                 ; C31C
    .addr LC38C                 ; C31E
    .addr LC3A8                 ; C320
    .addr LC3C4                 ; C322
    .addr LC3E0                 ; C324
    .addr LC3FC                 ; C326
    .addr LC426                 ; C328
    .addr LC442                 ; C32A
    .addr LC45E                 ; C32C
    .addr LC47A                 ; C32E
    .addr LC496                 ; C330
    .addr LC4B2                 ; C332
    .addr LC4CE                 ; C334
    .addr LC4E0                 ; C336
    .addr LC4F2                 ; C338
    .addr LC504                 ; C33A
    .addr LC516                 ; C33C
    .addr LC528                 ; C33E
    .addr LC530                 ; C340
    .addr LC538                 ; C342
    .addr LC540                 ; C344
    .addr LC544                 ; C346
    .addr LC548                 ; C348
    .addr LC54C                 ; C34A
    .addr LC550                 ; C34C
    .addr LC554                 ; C34E
    .addr LC558                 ; C350
    .addr LC55C                 ; C352
LC354:
    .addr StartObjectMoveTimer  ; C354
    .addr MoveObjectThenTurn    ; C356
    .addr MoveObjectThenState3  ; C358
    .addr ObjectStateNone       ; C35A
    .addr StartHitFlicker       ; C35C
    .addr EndHitFlicker         ; C35E
    .addr WaitThenState5For10   ; C360
    .addr WaitThenState5For16   ; C362
    .addr WaitThenState5For22   ; C364
    .addr StartObjectExplosion  ; C366
    .addr ExplosionStep1        ; C368
    .addr ExplosionStep2        ; C36A
    .addr ExplosionStep3        ; C36C
    .addr EndObjectExplosion    ; C36E
LC370:
    .addr LC720                 ; C370
    .addr LC723                 ; C372
    .addr LC736                 ; C374
    .addr LC736                 ; C376
    .addr LC737                 ; C378
    .addr LC73A                 ; C37A
    .addr LC73D                 ; C37C
    .addr LC740                 ; C37E
    .addr LC743                 ; C380
    .addr LC746                 ; C382
    .addr LC749                 ; C384
    .addr LC74C                 ; C386
    .addr LC74F                 ; C388
    .addr LC752                 ; C38A
LC38C:
    .addr StartObjectMoveTimer20; C38C
    .addr MoveThenSetDirection00; C38E
    .addr MoveThenSetDirectionA0; C390
    .addr MoveObjectAlongDirection; C392
    .addr JmpStartHitFlickerB   ; C394
    .addr JmpEndHitFlickerB     ; C396
    .addr JmpWaitThenState5For10B; C398
    .addr JmpWaitThenState5For16B; C39A
    .addr JmpWaitThenState5For22B; C39C
    .addr JmpStartObjectExplosion; C39E
    .addr JmpExplosionStep1     ; C3A0
    .addr JmpExplosionStep2     ; C3A2
    .addr JmpExplosionStep3     ; C3A4
    .addr JmpEndObjectExplosion ; C3A6
LC3A8:
    .addr InitTurningObject     ; C3A8
    .addr MoveThenStartTurn     ; C3AA
    .addr TurnObjectDirectionPlus; C3AC
    .addr TurnObjectDirectionMinus; C3AE
    .addr JmpStartHitFlicker    ; C3B0
    .addr JmpEndHitFlicker      ; C3B2
    .addr JmpWaitThenState5For10; C3B4
    .addr JmpWaitThenState5For16; C3B6
    .addr JmpWaitThenState5For22; C3B8
    .addr JmpStartObjectExplosionB; C3BA
    .addr JmpExplosionStep1B    ; C3BC
    .addr JmpExplosionStep2B    ; C3BE
    .addr JmpExplosionStep3B    ; C3C0
    .addr JmpEndObjectExplosionB; C3C2
LC3C4:
    .addr LC94A                 ; C3C4
    .addr LC94D                 ; C3C6
    .addr LC950                 ; C3C8
    .addr LC953                 ; C3CA
    .addr LC956                 ; C3CC
    .addr LC959                 ; C3CE
    .addr LC95C                 ; C3D0
    .addr LC95F                 ; C3D2
    .addr LC962                 ; C3D4
    .addr LC965                 ; C3D6
    .addr LC968                 ; C3D8
    .addr LC96B                 ; C3DA
    .addr LC96E                 ; C3DC
    .addr LC971                 ; C3DE
LC3E0:
    .addr LC974                 ; C3E0
    .addr LC977                 ; C3E2
; data region $0BC3E4-$0BC3E7 (unused): bank 05E $C3E4-$C3E7: the words for states 2 and 3 (both $C98A, a lone RTS) of object type 6's state table $C3E0, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2; never fetched: no type 6 object gets state 2 or 3 (the line for $0BC98A has the trace: every store to ObjState $0918,Y is FreeObjectSlot (0), SpawnEnemy (the record's state byte), the object makers (state 0, types $13-$1C), SetObjectExplodeState (4, 9 or $10 by type), MarkObjectHit (3, type $1D only) or a state handler's own parameter byte; type 6 records have state 0, 4 or 6, and its handlers lead 0 -> 1, 1 stays, 4 -> 5 -> 0, 6 -> 5, 9 -> 13); tools/tablegaps.py listed the four bytes as a gap between read words
    .addr LC98A                 ; C3E4
    .addr LC98A                 ; C3E6
    .addr LC98B                 ; C3E8
    .addr LC98E                 ; C3EA
    .addr LC991                 ; C3EC
; data region $0BC3EE-$0BC3F1 (unused): bank 05E $C3EE-$C3F1: the words for states 7 and 8 (both $C994, a lone RTS) of object type 6's state table $C3E0, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2; never fetched: no type 6 object gets state 7 or 8 (see the lines for $0BC994 and $0BC98A: type 6 records have state 0, 4 or 6, the type is hit into state 9, and its handlers lead 0 -> 1, 1 stays, 4 -> 5 -> 0, 6 -> 5, 9 -> 13); tools/tablegaps.py listed the four bytes as a gap between read words
    .addr LC994                 ; C3EE
    .addr LC994                 ; C3F0
    .addr LC995                 ; C3F2
    .addr LC998                 ; C3F4
    .addr LC99B                 ; C3F6
    .addr LC99E                 ; C3F8
    .addr LC9A1                 ; C3FA
LC3FC:
    .addr LC9A4                 ; C3FC
    .addr LC9A7                 ; C3FE
    .addr LC9E9                 ; C400
    .addr LC9EC                 ; C402
    .addr LC9EF                 ; C404
    .addr LC9F2                 ; C406
    .addr LC9F5                 ; C408
    .addr LC9F8                 ; C40A
    .addr LC9FB                 ; C40C
    .addr LC9FE                 ; C40E
    .addr LCA19                 ; C410
    .addr LCA5B                 ; C412
    .addr LCA7B                 ; C414
    .addr LCA99                 ; C416
    .addr LCAB9                 ; C418
    .addr LCAD9                 ; C41A
    .addr LCAF9                 ; C41C
    .addr LCB17                 ; C41E
    .addr LCB3C                 ; C420
    .addr LCB61                 ; C422
    .addr LCB86                 ; C424
LC426:
    .addr LCBA0                 ; C426
    .addr LCBA3                 ; C428
; data region $0BC42A-$0BC437 (unused): bank 05E $C42A-$C437: the words for states 2-8 ($CBB6, $CBB6, $CBB7, $CBBA, $CBBD, $CBC0, $CBC0) of object type 8's state table $C426, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2; never fetched: no type 8 object gets a state from 2 to 8 (the line for $0BCBB6 has the trace: the 21 type 8 records of the four rounds' spawn lists all have state 0, the type is hit into state 9 at $D75C, and its handlers lead 0 -> 1, 1 stays, 9 -> 10 -> 11 -> 12 -> 13); tools/tablegaps.py listed the bytes as a gap between read words
    .addr LCBB6                 ; C42A
    .addr LCBB6                 ; C42C
    .addr LCBB7                 ; C42E
    .addr LCBBA                 ; C430
    .addr LCBBD                 ; C432
    .addr LCBC0                 ; C434
    .addr LCBC0                 ; C436
    .addr LCBC1                 ; C438
    .addr LCBC4                 ; C43A
    .addr LCBC7                 ; C43C
    .addr LCBCA                 ; C43E
    .addr LCBCD                 ; C440
LC442:
    .addr LCBD0                 ; C442
    .addr LCBD3                 ; C444
    .addr LCBD6                 ; C446
    .addr LCBD9                 ; C448
    .addr LCBDC                 ; C44A
    .addr LCBDF                 ; C44C
    .addr LCBE2                 ; C44E
    .addr LCBE5                 ; C450
    .addr LCBE8                 ; C452
    .addr LCBEB                 ; C454
    .addr LCBEE                 ; C456
    .addr LCBF1                 ; C458
    .addr LCBF4                 ; C45A
    .addr LCBF7                 ; C45C
LC45E:
    .addr LCBFA                 ; C45E
    .addr LCBFD                 ; C460
    .addr LCC00                 ; C462
    .addr LCC03                 ; C464
    .addr LCC06                 ; C466
    .addr LCC09                 ; C468
    .addr LCC0C                 ; C46A
    .addr LCC0F                 ; C46C
    .addr LCC12                 ; C46E
    .addr LCC15                 ; C470
    .addr LCC18                 ; C472
    .addr LCC1B                 ; C474
    .addr LCC1E                 ; C476
    .addr LCC21                 ; C478
LC47A:
    .addr LCC24                 ; C47A
    .addr LCC27                 ; C47C
    .addr LCC2A                 ; C47E
    .addr LCC2D                 ; C480
    .addr LCC30                 ; C482
    .addr LCC33                 ; C484
    .addr LCC36                 ; C486
    .addr LCC39                 ; C488
    .addr LCC3C                 ; C48A
    .addr LCC3F                 ; C48C
    .addr LCC42                 ; C48E
    .addr LCC45                 ; C490
    .addr LCC48                 ; C492
    .addr LCC4B                 ; C494
LC496:
    .addr LCC4E                 ; C496
    .addr LCC51                 ; C498
    .addr LCC54                 ; C49A
    .addr LCC57                 ; C49C
    .addr LCC5A                 ; C49E
    .addr LCC5D                 ; C4A0
    .addr LCC60                 ; C4A2
    .addr LCC63                 ; C4A4
    .addr LCC66                 ; C4A6
    .addr LCC69                 ; C4A8
    .addr LCC6C                 ; C4AA
    .addr LCC6F                 ; C4AC
    .addr LCC72                 ; C4AE
    .addr LCC75                 ; C4B0
LC4B2:
    .addr LCC78                 ; C4B2
    .addr LCC7B                 ; C4B4
    .addr LCC7E                 ; C4B6
    .addr LCC81                 ; C4B8
    .addr LCC84                 ; C4BA
    .addr LCC87                 ; C4BC
    .addr LCC8A                 ; C4BE
    .addr LCC8D                 ; C4C0
    .addr LCC90                 ; C4C2
    .addr LCC93                 ; C4C4
    .addr LCC96                 ; C4C6
    .addr LCC99                 ; C4C8
    .addr LCC9C                 ; C4CA
    .addr LCC9F                 ; C4CC
LC4CE:
    .addr LCCA2                 ; C4CE
    .addr LCCA5                 ; C4D0
    .addr LCCA8                 ; C4D2
    .addr LCCAB                 ; C4D4
    .addr LCCAE                 ; C4D6
    .addr LCCCC                 ; C4D8
    .addr LCCF1                 ; C4DA
    .addr LCD16                 ; C4DC
    .addr LCD3B                 ; C4DE
LC4E0:
    .addr LCD55                 ; C4E0
    .addr LCD58                 ; C4E2
    .addr LCD5B                 ; C4E4
    .addr LCD5E                 ; C4E6
    .addr LCD61                 ; C4E8
    .addr LCD64                 ; C4EA
    .addr LCD67                 ; C4EC
    .addr LCD6A                 ; C4EE
    .addr LCD6D                 ; C4F0
LC4F2:
    .addr LCD70                 ; C4F2
    .addr LCD73                 ; C4F4
    .addr LCD76                 ; C4F6
    .addr LCD79                 ; C4F8
    .addr LCD7C                 ; C4FA
    .addr LCD7F                 ; C4FC
    .addr LCD82                 ; C4FE
    .addr LCD85                 ; C500
    .addr LCD88                 ; C502
LC504:
    .addr LCD8B                 ; C504
    .addr LCD8E                 ; C506
    .addr LCD91                 ; C508
    .addr LCD94                 ; C50A
    .addr LCD97                 ; C50C
    .addr LCD9A                 ; C50E
    .addr LCD9D                 ; C510
    .addr LCDA0                 ; C512
    .addr LCDA3                 ; C514
LC516:
    .addr LCDA6                 ; C516
    .addr LCDA9                 ; C518
; data region $0BC51A-$0BC527 (table): type $12 state-handler words for states 2-8, read by LDA ($08),Y at $C305 (Y = ObjState*2); MoveObjectThenTurn sets state 2 when its timer runs out and state 2 leads on
    .addr LCDAC                 ; C51A
    .addr LCDAF                 ; C51C
    .addr LCDB2                 ; C51E
    .addr LCDB5                 ; C520
    .addr LCDB8                 ; C522
    .addr LCDBB                 ; C524
    .addr LCDBE                 ; C526
LC528:
    .addr LCDC1                 ; C528
    .addr LCDC4                 ; C52A
; data region $0BC52C-$0BC52F (table): type $13 state-handler words for states 2-3, read by LDA ($08),Y at $C305 (MoveObjectThenTurn sets state 2, state 2 sets 3)
    .addr LCDC7                 ; C52C
    .addr LCDCA                 ; C52E
LC530:
    .addr LCDCD                 ; C530
    .addr LCDD0                 ; C532
; data region $0BC534-$0BC537 (table): type $14 state-handler words for states 2-3, read at $C305
    .addr LCDD3                 ; C534
    .addr LCDD6                 ; C536
LC538:
    .addr LCDD9                 ; C538
    .addr LCDDC                 ; C53A
; data region $0BC53C-$0BC53F (table): type $15 state-handler words for states 2-3, read at $C305
    .addr LCDDF                 ; C53C
    .addr LCDE2                 ; C53E
LC540:
    .addr LCDE5                 ; C540
    .addr LCDE8                 ; C542
LC544:
    .addr LCE11                 ; C544
    .addr LCE14                 ; C546
LC548:
    .addr LCE4F                 ; C548
    .addr LCE52                 ; C54A
LC54C:
    .addr LCE55                 ; C54C
    .addr LCE58                 ; C54E
LC550:
    .addr LCE5B                 ; C550
    .addr LCE5E                 ; C552
LC554:
    .addr LCE61                 ; C554
    .addr LCE64                 ; C556
LC558:
    .addr LCE67                 ; C558
    .addr LCE6A                 ; C55A
LC55C:
    .addr LCE6D                 ; C55C
    .addr LCE70                 ; C55E
    .addr LCEAE                 ; C560
    .addr LCEEC                 ; C562
    .addr LCF0D                 ; C564
    .addr LCF32                 ; C566
    .addr LCF57                 ; C568
    .addr LCF7C                 ; C56A
    .addr LCFA1                 ; C56C
    .addr LCFC6                 ; C56E
StartObjectMoveTimer:
; object state handler: timer $0990 = $09E0 of the object, state $0918 = 1, frame delay $0A30/$0611 = 8
    LDY CurObject               ; C570
    LDA ObjTimerReload,Y        ; C573
    STA ObjTimerLo,Y            ; C576
    LDA LC589                   ; C579
    STA ObjState,Y              ; C57C
    LDA LC58A                   ; C57F
    STA ObjFrameCounter,Y       ; C582
    STA FrameDelay              ; C585
    RTS                         ; C588
LC589:
; data region $0BC589-$0BC589 (table): bank 05E $C589: byte 0 of the 2-byte parameter block $C589-$C58A ($01) placed after the code of StartObjectMoveTimer $C570, which reads it with an absolute address: LDA $C589 at $C579, followed by STA ObjState,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $01
LC58A:
    .byte $08
MoveObjectThenTurn:
; object state handler: AnimateObjectFrame and move along direction $08F0 until the timer runs out, then timer $0100, direction $30, state 2
    JSR AnimateObjectFrame      ; C58B
    LDY CurObject               ; C58E
    LDA ObjTimerLo,Y            ; C591
    ORA ObjTimerHi,Y            ; C594
    BNE LC5B2                   ; C597
    LDA LC5C2                   ; C599
    STA ObjTimerLo,Y            ; C59C
    LDA LC5C3                   ; C59F
    STA ObjTimerHi,Y            ; C5A2
    LDA LC5C4                   ; C5A5
    STA ObjDirection,Y          ; C5A8
    LDA LC5C5                   ; C5AB
    STA ObjState,Y              ; C5AE
    RTS                         ; C5B1
LC5B2:
    JSR DecrementObjectTimer    ; C5B2
    LDA ObjDirection,Y          ; C5B5
    STA MoveDirection           ; C5B8
    JSR SetVelocityFromDirection; C5BB
    JSR MoveObject              ; C5BE
    RTS                         ; C5C1
LC5C2:
; data region $0BC5C2-$0BC5C2 (table): bank 05E $C5C2: byte 0 of the 4-byte parameter block $C5C2-$C5C5 ($00) placed after the code of MoveObjectThenTurn $C58B, which reads it with an absolute address: LDA $C5C2 at $C599, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC5C3:
    .byte $01
LC5C4:
    .byte $30
LC5C5:
    .byte $02
MoveObjectThenState3:
; object state handler: AnimateObjectFrame and move along direction $08F0 until the timer runs out, then state 3
    JSR AnimateObjectFrame      ; C5C6
    LDY CurObject               ; C5C9
    LDA ObjTimerLo,Y            ; C5CC
    ORA ObjTimerHi,Y            ; C5CF
    BNE LC5DB                   ; C5D2
    LDA LC5EB                   ; C5D4
    STA ObjState,Y              ; C5D7
    RTS                         ; C5DA
LC5DB:
    JSR DecrementObjectTimer    ; C5DB
    LDA ObjDirection,Y          ; C5DE
    STA MoveDirection           ; C5E1
    JSR SetVelocityFromDirection; C5E4
    JSR MoveObject              ; C5E7
    RTS                         ; C5EA
LC5EB:
; data region $0BC5EB-$0BC5EB (table): bank 05E $C5EB: the one-byte parameter at $C5EB ($03) placed after the code of MoveObjectThenState3 $C5C6, which reads it with an absolute address: LDA $C5EB at $C5D4, followed by STA ObjState,Y (the instruction is decoded but no recording runs it)
    .byte $03
ObjectStateNone:
; object state handler: RTS only (state 3 in the table at $C354 and the JMP $C5EC slots)
; data region $0BC5EC-$0BC5EC (code): lone RTS: the state-3 handler (word at $C35A) and the target of the JMP $C5EC stubs
    RTS                         ; C5EC
StartHitFlicker:
; object state handler: hides the object ($0800 = 3) for 4 frames, then state 5
    LDY CurObject               ; C5ED
    LDA LC609                   ; C5F0
    STA ObjTimerLo,Y            ; C5F3
    LDA LC60A                   ; C5F6
    STA ObjTimerHi,Y            ; C5F9
    LDA LC60B                   ; C5FC
    STA ObjState,Y              ; C5FF
    LDA LC60C                   ; C602
    STA ObjActive,Y             ; C605
    RTS                         ; C608
LC609:
; data region $0BC609-$0BC609 (table): bank 05E $C609: byte 0 of the 4-byte parameter block $C609-$C60C ($04) placed after the code of StartHitFlicker $C5ED, which reads it with an absolute address: LDA $C609 at $C5F0, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $04
LC60A:
    .byte $00
LC60B:
    .byte $05
LC60C:
    .byte $03
EndHitFlicker:
; object state handler: when the timer runs out shows the object again ($0800 = 1), state 0
    LDY CurObject               ; C60D
    LDA ObjTimerLo,Y            ; C610
    ORA ObjTimerHi,Y            ; C613
    BNE LC625                   ; C616
    LDA LC629                   ; C618
    STA ObjState,Y              ; C61B
    LDA LC62A                   ; C61E
    STA ObjActive,Y             ; C621
    RTS                         ; C624
LC625:
    JSR DecrementObjectTimer    ; C625
    RTS                         ; C628
LC629:
; data region $0BC629-$0BC629 (table): bank 05E $C629: byte 0 of the 2-byte parameter block $C629-$C62A ($00) placed after the code of EndHitFlicker $C60D, which reads it with an absolute address: LDA $C629 at $C618, followed by STA ObjState,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC62A:
    .byte $01
WaitThenState5For10:
; object state handler: timer 10, state 5
    LDY CurObject               ; C62B
    LDA LC641                   ; C62E
    STA ObjTimerLo,Y            ; C631
    LDA LC642                   ; C634
    STA ObjTimerHi,Y            ; C637
    LDA LC643                   ; C63A
    STA ObjState,Y              ; C63D
    RTS                         ; C640
LC641:
; data region $0BC641-$0BC641 (table): bank 05E $C641: byte 0 of the 3-byte parameter block $C641-$C643 ($0A) placed after the code of WaitThenState5For10 $C62B, which reads it with an absolute address: LDA $C641 at $C62E, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $0A
LC642:
    .byte $00
LC643:
    .byte $05
; data region $0BC644-$0BC644 (unused): 4th byte ($03) after the 3-byte parameter block of WaitThenState5For10: the routine reads only 3 bytes; no operand or word gives $C644
    .byte $03
WaitThenState5For16:
; object state handler: timer 16, state 5
    LDY CurObject               ; C645
    LDA LC65B                   ; C648
    STA ObjTimerLo,Y            ; C64B
    LDA LC65C                   ; C64E
    STA ObjTimerHi,Y            ; C651
    LDA LC65D                   ; C654
    STA ObjState,Y              ; C657
    RTS                         ; C65A
LC65B:
; data region $0BC65B-$0BC65B (table): bank 05E $C65B: byte 0 of the 3-byte parameter block $C65B-$C65D ($10) placed after the code of WaitThenState5For16 $C645, which reads it with an absolute address: LDA $C65B at $C648, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $10
LC65C:
    .byte $00
LC65D:
    .byte $05
; data region $0BC65E-$0BC65E (unused): 4th byte ($03) after the 3-byte parameter block of WaitThenState5For16; only 3 bytes are read, no reference to $C65E
    .byte $03
WaitThenState5For22:
; object state handler: timer 22, state 5
    LDY CurObject               ; C65F
    LDA LC675                   ; C662
    STA ObjTimerLo,Y            ; C665
    LDA LC676                   ; C668
    STA ObjTimerHi,Y            ; C66B
    LDA LC677                   ; C66E
    STA ObjState,Y              ; C671
    RTS                         ; C674
LC675:
; data region $0BC675-$0BC675 (table): bank 05E $C675: byte 0 of the 3-byte parameter block $C675-$C677 ($16) placed after the code of WaitThenState5For22 $C65F, which reads it with an absolute address: LDA $C675 at $C662, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $16
LC676:
    .byte $00
LC677:
    .byte $05
; data region $0BC678-$0BC678 (unused): 4th byte ($03) after the 3-byte parameter block of WaitThenState5For22; only 3 bytes are read, no reference to $C678
    .byte $03
StartObjectExplosion:
; object state handler: sound $11, frame $24, timer 8, state 10
    LDA #$11                    ; C679
    STA SndRequest              ; C67B
    LDY CurObject               ; C67E
    LDA LC694                   ; C681
    STA ObjFrame,Y              ; C684
    LDA LC695                   ; C687
    STA ObjTimerLo,Y            ; C68A
    LDA LC696                   ; C68D
    STA ObjState,Y              ; C690
    RTS                         ; C693
LC694:
; data region $0BC694-$0BC694 (table): bank 05E $C694: byte 0 of the 3-byte parameter block $C694-$C696 ($24) placed after the code of StartObjectExplosion $C679, which reads it with an absolute address: LDA $C694 at $C681, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $24
LC695:
    .byte $08
LC696:
    .byte $0A
ExplosionStep1:
; object state handler: when the timer runs out frame $25, state 11
    LDY CurObject               ; C697
    LDA ObjTimerLo,Y            ; C69A
    SEC                         ; C69D
    SBC #$01                    ; C69E
    BEQ LC6A6                   ; C6A0
    STA ObjTimerLo,Y            ; C6A2
    RTS                         ; C6A5
LC6A6:
    LDA LC6B9                   ; C6A6
    STA ObjFrame,Y              ; C6A9
    LDA LC6BA                   ; C6AC
    STA ObjTimerLo,Y            ; C6AF
    LDA LC6BB                   ; C6B2
    STA ObjState,Y              ; C6B5
    RTS                         ; C6B8
LC6B9:
; data region $0BC6B9-$0BC6B9 (table): bank 05E $C6B9: byte 0 of the 3-byte parameter block $C6B9-$C6BB ($25) placed after the code of the routine at $C6A6, which reads it with an absolute address: LDA $C6B9 at $C6A6, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $25
LC6BA:
    .byte $08
LC6BB:
    .byte $0B
ExplosionStep2:
; object state handler: when the timer runs out frame $26, state 12
    LDY CurObject               ; C6BC
    LDA ObjTimerLo,Y            ; C6BF
    SEC                         ; C6C2
    SBC #$01                    ; C6C3
    BEQ LC6CB                   ; C6C5
    STA ObjTimerLo,Y            ; C6C7
    RTS                         ; C6CA
LC6CB:
    LDA LC6DE                   ; C6CB
    STA ObjFrame,Y              ; C6CE
    LDA LC6DF                   ; C6D1
    STA ObjTimerLo,Y            ; C6D4
    LDA LC6E0                   ; C6D7
    STA ObjState,Y              ; C6DA
    RTS                         ; C6DD
LC6DE:
; data region $0BC6DE-$0BC6DE (table): bank 05E $C6DE: byte 0 of the 3-byte parameter block $C6DE-$C6E0 ($26) placed after the code of the routine at $C6CB, which reads it with an absolute address: LDA $C6DE at $C6CB, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $26
LC6DF:
    .byte $08
LC6E0:
    .byte $0C
ExplosionStep3:
; object state handler: when the timer runs out frame $27, state 13
    LDY CurObject               ; C6E1
    LDA ObjTimerLo,Y            ; C6E4
    SEC                         ; C6E7
    SBC #$01                    ; C6E8
    BEQ LC6F0                   ; C6EA
    STA ObjTimerLo,Y            ; C6EC
    RTS                         ; C6EF
LC6F0:
    LDA LC703                   ; C6F0
    STA ObjFrame,Y              ; C6F3
    LDA LC704                   ; C6F6
    STA ObjTimerLo,Y            ; C6F9
    LDA LC705                   ; C6FC
    STA ObjState,Y              ; C6FF
    RTS                         ; C702
LC703:
; data region $0BC703-$0BC703 (table): bank 05E $C703: byte 0 of the 3-byte parameter block $C703-$C705 ($27) placed after the code of the routine at $C6F0, which reads it with an absolute address: LDA $C703 at $C6F0, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $27
LC704:
    .byte $08
LC705:
    .byte $0D
EndObjectExplosion:
; object state handler: when the timer runs out frees the slot ($0800 = 0) and ReplaceWithItem
    LDY CurObject               ; C706
    LDA ObjTimerLo,Y            ; C709
    SEC                         ; C70C
    SBC #$01                    ; C70D
    BEQ LC715                   ; C70F
    STA ObjTimerLo,Y            ; C711
    RTS                         ; C714
LC715:
    LDA LC71F                   ; C715
    STA ObjActive,Y             ; C718
    JSR ReplaceWithItem         ; C71B
    RTS                         ; C71E
LC71F:
; data region $0BC71F-$0BC71F (table): bank 05E $C71F: the one-byte parameter at $C71F ($00) placed after the code of the routine at $C715, which reads it with an absolute address: LDA $C71F at $C715, followed by STA ObjActive,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC720:
    JMP StartObjectMoveTimer    ; C720
LC723:
    LDY CurObject               ; C723
    JSR DecrementObjectTimer    ; C726
    LDA ObjDirection,Y          ; C729
    STA MoveDirection           ; C72C
    JSR SetVelocityFromDirection; C72F
    JSR MoveObject              ; C732
    RTS                         ; C735
LC736:
    .byte $60
LC737:
    JMP StartHitFlicker         ; C737
LC73A:
    JMP EndHitFlicker           ; C73A
LC73D:
    JMP WaitThenState5For10     ; C73D
LC740:
    .byte $4C,$45,$C6
LC743:
    .byte $4C,$5F,$C6
LC746:
    JMP StartObjectExplosion    ; C746
LC749:
    JMP ExplosionStep1          ; C749
LC74C:
    JMP ExplosionStep2          ; C74C
LC74F:
    JMP ExplosionStep3          ; C74F
LC752:
    JMP EndObjectExplosion      ; C752
StartObjectMoveTimer20:
; object state handler: timer $0020, state 1, frame delay $0A30/$0611 = 8
    LDY CurObject               ; C755
    LDA LC774                   ; C758
    STA ObjTimerLo,Y            ; C75B
    LDA LC775                   ; C75E
    STA ObjTimerHi,Y            ; C761
    LDA LC776                   ; C764
    STA ObjState,Y              ; C767
    LDA LC777                   ; C76A
    STA ObjFrameCounter,Y       ; C76D
    STA FrameDelay              ; C770
    RTS                         ; C773
LC774:
; data region $0BC774-$0BC774 (table): bank 05E $C774: byte 0 of the 4-byte parameter block $C774-$C777 ($20) placed after the code of StartObjectMoveTimer20 $C755, which reads it with an absolute address: LDA $C774 at $C758, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $20
LC775:
    .byte $00
LC776:
    .byte $01
LC777:
    .byte $08
MoveThenSetDirection00:
; object state handler: AnimateObjectFrame and move until the timer runs out, then timer $0020, direction $00, state 2
    JSR AnimateObjectFrame      ; C778
    LDY CurObject               ; C77B
    LDA ObjTimerLo,Y            ; C77E
    ORA ObjTimerHi,Y            ; C781
    BNE LC79F                   ; C784
    LDA LC7AF                   ; C786
    STA ObjTimerLo,Y            ; C789
    LDA LC7B0                   ; C78C
    STA ObjTimerHi,Y            ; C78F
    LDA LC7B1                   ; C792
    STA ObjDirection,Y          ; C795
    LDA LC7B2                   ; C798
    STA ObjState,Y              ; C79B
    RTS                         ; C79E
LC79F:
    JSR DecrementObjectTimer    ; C79F
    LDA ObjDirection,Y          ; C7A2
    STA MoveDirection           ; C7A5
    JSR SetVelocityFromDirection; C7A8
    JSR MoveObject              ; C7AB
    RTS                         ; C7AE
LC7AF:
; data region $0BC7AF-$0BC7AF (table): bank 05E $C7AF: byte 0 of the 4-byte parameter block $C7AF-$C7B2 ($20) placed after the code of MoveThenSetDirection00 $C778, which reads it with an absolute address: LDA $C7AF at $C786, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $20
LC7B0:
    .byte $00
LC7B1:
    .byte $00
LC7B2:
    .byte $02
MoveThenSetDirectionA0:
; object state handler: AnimateObjectFrame and move until the timer runs out, then timer $0100, direction $A0, state 3
    JSR AnimateObjectFrame      ; C7B3
    LDY CurObject               ; C7B6
    LDA ObjTimerLo,Y            ; C7B9
    ORA ObjTimerHi,Y            ; C7BC
    BNE LC7DA                   ; C7BF
    LDA LC7EA                   ; C7C1
    STA ObjTimerLo,Y            ; C7C4
    LDA LC7EB                   ; C7C7
    STA ObjTimerHi,Y            ; C7CA
    LDA LC7EC                   ; C7CD
    STA ObjDirection,Y          ; C7D0
    LDA LC7ED                   ; C7D3
    STA ObjState,Y              ; C7D6
    RTS                         ; C7D9
LC7DA:
    JSR DecrementObjectTimer    ; C7DA
    LDA ObjDirection,Y          ; C7DD
    STA MoveDirection           ; C7E0
    JSR SetVelocityFromDirection; C7E3
    JSR MoveObject              ; C7E6
    RTS                         ; C7E9
LC7EA:
; data region $0BC7EA-$0BC7EA (table): bank 05E $C7EA: byte 0 of the 4-byte parameter block $C7EA-$C7ED ($00) placed after the code of MoveThenSetDirectionA0 $C7B3, which reads it with an absolute address: LDA $C7EA at $C7C1, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC7EB:
    .byte $01
LC7EC:
    .byte $A0
LC7ED:
    .byte $03
MoveObjectAlongDirection:
; object state handler: AnimateObjectFrame, DecrementObjectTimer and move along direction $08F0, with no state change
    JSR AnimateObjectFrame      ; C7EE
    LDY CurObject               ; C7F1
    JSR DecrementObjectTimer    ; C7F4
    LDA ObjDirection,Y          ; C7F7
    STA MoveDirection           ; C7FA
    JSR SetVelocityFromDirection; C7FD
    JSR MoveObject              ; C800
    RTS                         ; C803
JmpStartHitFlickerB:
; JMP StartHitFlicker, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP StartHitFlicker         ; C804
JmpEndHitFlickerB:
; JMP EndHitFlicker, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP EndHitFlicker           ; C807
JmpWaitThenState5For10B:
; JMP WaitThenState5For10, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP WaitThenState5For10     ; C80A
JmpWaitThenState5For16B:
; JMP WaitThenState5For16, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP WaitThenState5For16     ; C80D
JmpWaitThenState5For22B:
; JMP WaitThenState5For22, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP WaitThenState5For22     ; C810
JmpStartObjectExplosion:
; JMP StartObjectExplosion (state handler slot in the type tables at $C318)
    JMP StartObjectExplosion    ; C813
JmpExplosionStep1:
; JMP ExplosionStep1 (state handler slot in the type tables at $C318)
    JMP ExplosionStep1          ; C816
JmpExplosionStep2:
; JMP ExplosionStep2 (state handler slot in the type tables at $C318)
    JMP ExplosionStep2          ; C819
JmpExplosionStep3:
; JMP ExplosionStep3 (state handler slot in the type tables at $C318)
    JMP ExplosionStep3          ; C81C
JmpEndObjectExplosion:
; JMP EndObjectExplosion (state handler slot in the type tables at $C318)
    JMP EndObjectExplosion      ; C81F
InitTurningObject:
; object state handler: timer 0, state 1, frame delay 8
    LDY CurObject               ; C822
    LDA LC841                   ; C825
    STA ObjTimerLo,Y            ; C828
    LDA LC842                   ; C82B
    STA ObjTimerHi,Y            ; C82E
    LDA LC843                   ; C831
    STA ObjState,Y              ; C834
    LDA LC844                   ; C837
    STA ObjFrameCounter,Y       ; C83A
    STA FrameDelay              ; C83D
    RTS                         ; C840
LC841:
; data region $0BC841-$0BC841 (table): bank 05E $C841: byte 0 of the 4-byte parameter block $C841-$C844 ($00) placed after the code of InitTurningObject $C822, which reads it with an absolute address: LDA $C841 at $C825, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC842:
    .byte $00
LC843:
    .byte $01
LC844:
    .byte $08
MoveThenStartTurn:
; object state handler: moves until the timer runs out, then timer $09E0, direction $40, $0A08 = $10 turns, state 2
    JSR AnimateObjectFrame      ; C845
    LDY CurObject               ; C848
    LDA ObjTimerLo,Y            ; C84B
    ORA ObjTimerHi,Y            ; C84E
    BNE LC86C                   ; C851
    LDA ObjTimerReload,Y        ; C853
    STA ObjTimerLo,Y            ; C856
    LDA LC87C                   ; C859
    STA ObjDirection,Y          ; C85C
    LDA LC87D                   ; C85F
    STA ObjTurnsLeft,Y          ; C862
    LDA LC87E                   ; C865
    STA ObjState,Y              ; C868
    RTS                         ; C86B
LC86C:
    JSR DecrementObjectTimer    ; C86C
    LDA ObjDirection,Y          ; C86F
    STA MoveDirection           ; C872
    JSR SetVelocityFromDirection; C875
    JSR MoveObject              ; C878
    RTS                         ; C87B
LC87C:
    .byte $40
LC87D:
    .byte $10
LC87E:
    .byte $02
TurnObjectDirectionPlus:
; object state handler: each timer period adds 8 to direction $08F0 ($0A08 times), then direction $40, state 3; moves with the direction from the table at $D509
    LDY CurObject               ; C87F
    LDA ObjTimerLo,Y            ; C882
    ORA ObjTimerHi,Y            ; C885
    BNE LC8C2                   ; C888
    LDA ObjTurnsLeft,Y          ; C88A
    CMP #$00                    ; C88D
    BEQ LC8A9                   ; C88F
    SEC                         ; C891
    SBC #$01                    ; C892
    STA ObjTurnsLeft,Y          ; C894
    LDA ObjTimerReload,Y        ; C897
    STA ObjTimerLo,Y            ; C89A
    LDA ObjDirection,Y          ; C89D
    CLC                         ; C8A0
    ADC #$08                    ; C8A1
    STA ObjDirection,Y          ; C8A3
    JMP LC8C2                   ; C8A6
LC8A9:
    LDA ObjTimerReload,Y        ; C8A9
    STA ObjTimerLo,Y            ; C8AC
    LDA LC8DB                   ; C8AF
    STA ObjDirection,Y          ; C8B2
    LDA LC8DC                   ; C8B5
    STA ObjTurnsLeft,Y          ; C8B8
    LDA LC8DD                   ; C8BB
    STA ObjState,Y              ; C8BE
    RTS                         ; C8C1
LC8C2:
    JSR DecrementObjectTimer    ; C8C2
    LDA ObjDirection,Y          ; C8C5
    JSR GetTurnDirectionPlus    ; C8C8
    LDA TurnDirection           ; C8CB
    STA MoveDirection           ; C8CE
    LDY CurObject               ; C8D1
    JSR SetVelocityFromDirection; C8D4
    JSR MoveObject              ; C8D7
    RTS                         ; C8DA
LC8DB:
; data region $0BC8DB-$0BC8DB (table): bank 05E $C8DB: byte 0 of the 3-byte parameter block $C8DB-$C8DD ($40) placed after the code of the routine at $C8A9, which reads it with an absolute address: LDA $C8DB at $C8AF, followed by STA ObjDirection,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $40
LC8DC:
    .byte $10
LC8DD:
    .byte $03
TurnObjectDirectionMinus:
; object state handler: each timer period subtracts 8 from direction $08F0 ($0A08 times), then state 1; moves with the direction from the table at $D529
    JSR AnimateObjectFrame      ; C8DE
    LDY CurObject               ; C8E1
    LDA ObjTimerLo,Y            ; C8E4
    ORA ObjTimerHi,Y            ; C8E7
    BNE LC912                   ; C8EA
    LDA ObjTurnsLeft,Y          ; C8EC
    CMP #$00                    ; C8EF
    BEQ LC90B                   ; C8F1
    SEC                         ; C8F3
    SBC #$01                    ; C8F4
    STA ObjTurnsLeft,Y          ; C8F6
    LDA ObjTimerReload,Y        ; C8F9
    STA ObjTimerLo,Y            ; C8FC
    LDA ObjDirection,Y          ; C8FF
    SEC                         ; C902
    SBC #$08                    ; C903
    STA ObjDirection,Y          ; C905
    JMP LC912                   ; C908
LC90B:
    LDA LC92B                   ; C90B
    STA ObjState,Y              ; C90E
    RTS                         ; C911
LC912:
    JSR DecrementObjectTimer    ; C912
    LDA ObjDirection,Y          ; C915
    JSR GetTurnDirectionMinus   ; C918
    LDA TurnDirection           ; C91B
    STA MoveDirection           ; C91E
    LDY CurObject               ; C921
    JSR SetVelocityFromDirection; C924
    JSR MoveObject              ; C927
    RTS                         ; C92A
LC92B:
; data region $0BC92B-$0BC92B (table): bank 05E $C92B: the one-byte parameter at $C92B ($01) placed after the code of the routine at $C90B, which reads it with an absolute address: LDA $C92B at $C90B, followed by STA ObjState,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $01
JmpStartHitFlicker:
; JMP StartHitFlicker (state handler slot in the type tables at $C318)
    JMP StartHitFlicker         ; C92C
JmpEndHitFlicker:
; JMP EndHitFlicker (state handler slot in the type tables at $C318)
    JMP EndHitFlicker           ; C92F
JmpWaitThenState5For10:
; JMP WaitThenState5For10 (state handler slot in the type tables at $C318)
    JMP WaitThenState5For10     ; C932
JmpWaitThenState5For16:
; JMP WaitThenState5For16 (state handler slot in the type tables at $C318)
    JMP WaitThenState5For16     ; C935
JmpWaitThenState5For22:
; JMP WaitThenState5For22 (state handler slot in the type tables at $C318)
    JMP WaitThenState5For22     ; C938
JmpStartObjectExplosionB:
; JMP StartObjectExplosion, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP StartObjectExplosion    ; C93B
JmpExplosionStep1B:
; JMP ExplosionStep1, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP ExplosionStep1          ; C93E
JmpExplosionStep2B:
; JMP ExplosionStep2, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP ExplosionStep2          ; C941
JmpExplosionStep3B:
; JMP ExplosionStep3, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP ExplosionStep3          ; C944
JmpEndObjectExplosionB:
; JMP EndObjectExplosion, a second copy of the slot (state handler slot in the type tables at $C318)
    JMP EndObjectExplosion      ; C947
LC94A:
    JMP InitTurningObject       ; C94A
LC94D:
    JMP MoveThenStartTurn       ; C94D
LC950:
    JMP TurnObjectDirectionPlus ; C950
LC953:
    JMP TurnObjectDirectionMinus; C953
LC956:
    .byte $4C,$2C,$C9
LC959:
    .byte $4C,$2F,$C9
LC95C:
    .byte $4C,$32,$C9
LC95F:
    .byte $4C,$35,$C9
LC962:
    .byte $4C,$38,$C9
LC965:
    JMP JmpStartObjectExplosionB; C965
LC968:
    JMP JmpExplosionStep1B      ; C968
LC96B:
    JMP JmpExplosionStep2B      ; C96B
LC96E:
    JMP JmpExplosionStep3B      ; C96E
LC971:
    JMP JmpEndObjectExplosionB  ; C971
LC974:
    JMP StartObjectMoveTimer    ; C974
LC977:
    LDY CurObject               ; C977
    JSR DecrementObjectTimer    ; C97A
    LDA ObjDirection,Y          ; C97D
    STA MoveDirection           ; C980
    JSR SetVelocityFromDirection; C983
    JSR MoveObject              ; C986
    RTS                         ; C989
LC98A:
; data region $0BC98A-$0BC98A (unused): bank 05E $C98A: a lone RTS, the object type 6 handler for states 2 and 3 (words at $C3E4/$C3E6 of the type's state table $C3E0, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2); no type 6 object gets state 2 or 3: every store to ObjState $0918,Y is one of: FreeObjectSlot $D1D9 (0), SpawnEnemy $D347 (the record's state byte), the object makers at $D402-$D4C2, $D9CC and $F080-$F29B (state 0, types $13-$1C), SetObjectExplodeState $D6BB-$D77C (4, 9 or $10 by type), MarkObjectHit $D797 (3, type $1D only) and the state handlers' own parameter bytes; the 51 type 6 records in the four rounds' spawn lists (round tables $D3B2, 32 pages of 16 rows each, banks 043 and 04A) have state 0, 4 or 6, type 6 is hit into state 9, and its handlers lead 0 -> 1 (StartObjectMoveTimer), 1 stays (the code at $C977 stores no state), 4 -> 5 -> 0 (hit flicker), 6 -> 5, 9 -> 10 -> 11 -> 12 -> 13; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $C98A apart from those two words; its CPU-read flag alone is the discarded read after the RTS at $C989
    .byte $60
LC98B:
    JMP StartHitFlicker         ; C98B
LC98E:
    JMP EndHitFlicker           ; C98E
LC991:
    JMP WaitThenState5For10     ; C991
LC994:
; data region $0BC994-$0BC994 (unused): bank 05E $C994: a lone RTS, the object type 6 handler for states 7 and 8 (words at $C3EE/$C3F0 of the type's state table $C3E0, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2); no type 6 object gets state 7 or 8, by the evidence of the line for $0BC98A (the type's twin RTS for states 2 and 3): the 51 type 6 records of the four rounds' spawn lists have state 0, 4 or 6, type 6 is hit into state 9 ($D750), and its handlers lead 0 -> 1, 1 stays, 4 -> 5 -> 0, 6 -> 5, 9 -> 10 -> 11 -> 12 -> 13; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $C994 apart from those two words, and no recording ran it
    .byte $60
LC995:
    JMP StartObjectExplosion    ; C995
LC998:
    JMP ExplosionStep1          ; C998
LC99B:
    JMP ExplosionStep2          ; C99B
LC99E:
    JMP ExplosionStep3          ; C99E
LC9A1:
    JMP EndObjectExplosion      ; C9A1
LC9A4:
    JMP StartObjectMoveTimer    ; C9A4
LC9A7:
    JSR AnimateObjectFrame      ; C9A7
    LDY CurObject               ; C9AA
    LDA ObjTimerLo,Y            ; C9AD
    ORA ObjTimerHi,Y            ; C9B0
    BNE LC9D4                   ; C9B3
    LDA LC9E4                   ; C9B5
    STA ObjTimerLo,Y            ; C9B8
    LDA LC9E5                   ; C9BB
    STA ObjTimerHi,Y            ; C9BE
    LDA LC9E6                   ; C9C1
    STA ObjDirection,Y          ; C9C4
    LDA LC9E7                   ; C9C7
    STA ObjState,Y              ; C9CA
    LDA LC9E8                   ; C9CD
    STA ObjFrame,Y              ; C9D0
    RTS                         ; C9D3
LC9D4:
    JSR DecrementObjectTimer    ; C9D4
    LDA ObjDirection,Y          ; C9D7
    STA MoveDirection           ; C9DA
    JSR SetVelocityFromDirection; C9DD
    JSR MoveObject              ; C9E0
    RTS                         ; C9E3
LC9E4:
; data region $0BC9E4-$0BC9E4 (table): bank 05E $C9E4: byte 0 of the 5-byte parameter block $C9E4-$C9E8 ($00) placed after the code of the routine at $C9A7, which reads it with an absolute address: LDA $C9E4 at $C9B5, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LC9E5:
    .byte $01
LC9E6:
    .byte $00
LC9E7:
    .byte $02
LC9E8:
    .byte $15
LC9E9:
    JMP MoveObjectThenState3    ; C9E9
LC9EC:
; data region $0BC9EC-$0BC9EE (code): JMP $C5EC stub: type 7 state 3 handler (word at $C402)
    JMP ObjectStateNone         ; C9EC
LC9EF:
    JMP StartHitFlicker         ; C9EF
LC9F2:
    JMP EndHitFlicker           ; C9F2
LC9F5:
    JMP WaitThenState5For10     ; C9F5
LC9F8:
    JMP WaitThenState5For16     ; C9F8
LC9FB:
; data region $0BC9FB-$0BC9FD (code): JMP $C65F stub: type 7 state 8 handler (word at $C40C)
    JMP WaitThenState5For22     ; C9FB
LC9FE:
    LDY CurObject               ; C9FE
    LDA ObjTimerReload,Y        ; CA01
    STA ObjTimerLo,Y            ; CA04
    LDA LCA17                   ; CA07
    STA ObjState,Y              ; CA0A
    LDA LCA18                   ; CA0D
    STA ObjFrameCounter,Y       ; CA10
    STA FrameDelay              ; CA13
    RTS                         ; CA16
LCA17:
; data region $0BCA17-$0BCA17 (table): bank 05E $CA17: byte 0 of the 2-byte parameter block $CA17-$CA18 ($0A) placed after the code of the routine at $C9FE, which reads it with an absolute address: LDA $CA17 at $CA07, followed by STA ObjState,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $0A
LCA18:
    .byte $08
LCA19:
    JSR AnimateObjectFrame      ; CA19
    LDY CurObject               ; CA1C
    LDA ObjTimerLo,Y            ; CA1F
    ORA ObjTimerHi,Y            ; CA22
    BNE LCA46                   ; CA25
    LDA LCA56                   ; CA27
    STA ObjTimerLo,Y            ; CA2A
    LDA LCA57                   ; CA2D
    STA ObjTimerHi,Y            ; CA30
    LDA LCA58                   ; CA33
    STA ObjDirection,Y          ; CA36
    LDA LCA59                   ; CA39
    STA ObjState,Y              ; CA3C
    LDA LCA5A                   ; CA3F
    STA ObjFrame,Y              ; CA42
    RTS                         ; CA45
LCA46:
    JSR DecrementObjectTimer    ; CA46
    LDA ObjDirection,Y          ; CA49
    STA MoveDirection           ; CA4C
    JSR SetVelocityFromDirection; CA4F
    JSR MoveObject              ; CA52
    RTS                         ; CA55
LCA56:
; data region $0BCA56-$0BCA56 (table): bank 05E $CA56: byte 0 of the 5-byte parameter block $CA56-$CA5A ($00) placed after the code of the routine at $CA19, which reads it with an absolute address: LDA $CA56 at $CA27, followed by STA ObjTimerLo,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LCA57:
    .byte $01
LCA58:
    .byte $80
LCA59:
    .byte $02
LCA5A:
    .byte $16
LCA5B:
; data region $0BCA5B-$0BCA76 (code): type 7 state 11 handler (word in the table at $C412-$C41C)
    LDY CurObject               ; CA5B
    LDA LCA77                   ; CA5E
    STA ObjTimerLo,Y            ; CA61
    LDA LCA78                   ; CA64
    STA ObjTimerHi,Y            ; CA67
    LDA LCA79                   ; CA6A
    STA ObjState,Y              ; CA6D
    LDA LCA7A                   ; CA70
    STA ObjActive,Y             ; CA73
    RTS                         ; CA76
LCA77:
; data region $0BCA77-$0BCA7A (table): parameter bytes of the type 7 state 11 handler (04 00 0C 03), read by the handler code before it
    .byte $04
LCA78:
    .byte $00
LCA79:
    .byte $0C
LCA7A:
    .byte $03
LCA7B:
    LDY CurObject               ; CA7B
    LDA ObjTimerLo,Y            ; CA7E
    ORA ObjTimerHi,Y            ; CA81
    BNE LCA93                   ; CA84
    LDA LCA97                   ; CA86
    STA ObjState,Y              ; CA89
    LDA LCA98                   ; CA8C
    STA ObjActive,Y             ; CA8F
    RTS                         ; CA92
LCA93:
    JSR DecrementObjectTimer    ; CA93
    RTS                         ; CA96
LCA97:
; data region $0BCA97-$0BCA98 (table): parameter bytes of LCA7B (type 7 state 12), read at $CA86/$CA8C
    .byte $09
LCA98:
    .byte $01
LCA99:
; data region $0BCA99-$0BCAB4 (code): type 7 state 13 handler (word in the table at $C412-$C41C)
    LDY CurObject               ; CA99
    LDA LCAB5                   ; CA9C
    STA ObjTimerLo,Y            ; CA9F
    LDA LCAB6                   ; CAA2
    STA ObjTimerHi,Y            ; CAA5
    LDA LCAB7                   ; CAA8
    STA ObjState,Y              ; CAAB
    LDA LCAB8                   ; CAAE
    STA ObjActive,Y             ; CAB1
    RTS                         ; CAB4
LCAB5:
; data region $0BCAB5-$0BCAB8 (table): parameter bytes of the type 7 state 13 handler
    .byte $0A
LCAB6:
    .byte $00
LCAB7:
    .byte $0C
LCAB8:
    .byte $03
LCAB9:
; data region $0BCAB9-$0BCAD4 (code): type 7 state 14 handler (word in the table at $C412-$C41C)
    LDY CurObject               ; CAB9
    LDA LCAD5                   ; CABC
    STA ObjTimerLo,Y            ; CABF
    LDA LCAD6                   ; CAC2
    STA ObjTimerHi,Y            ; CAC5
    LDA LCAD7                   ; CAC8
    STA ObjState,Y              ; CACB
    LDA LCAD8                   ; CACE
    STA ObjActive,Y             ; CAD1
    RTS                         ; CAD4
LCAD5:
; data region $0BCAD5-$0BCAD8 (table): parameter bytes of the type 7 state 14 handler
    .byte $10
LCAD6:
    .byte $00
LCAD7:
    .byte $0C
LCAD8:
    .byte $03
LCAD9:
; data region $0BCAD9-$0BCAF4 (code): type 7 state 15 handler (word in the table at $C412-$C41C)
    LDY CurObject               ; CAD9
    LDA LCAF5                   ; CADC
    STA ObjTimerLo,Y            ; CADF
    LDA LCAF6                   ; CAE2
    STA ObjTimerHi,Y            ; CAE5
    LDA LCAF7                   ; CAE8
    STA ObjState,Y              ; CAEB
    LDA LCAF8                   ; CAEE
    STA ObjActive,Y             ; CAF1
    RTS                         ; CAF4
LCAF5:
; data region $0BCAF5-$0BCAF8 (table): parameter bytes of the type 7 state 15 handler
    .byte $16
LCAF6:
    .byte $00
LCAF7:
    .byte $0C
LCAF8:
    .byte $03
LCAF9:
    LDA #$11                    ; CAF9
    STA SndRequest              ; CAFB
    LDY CurObject               ; CAFE
    LDA LCB14                   ; CB01
    STA ObjFrame,Y              ; CB04
    LDA LCB15                   ; CB07
    STA ObjTimerLo,Y            ; CB0A
    LDA LCB16                   ; CB0D
    STA ObjState,Y              ; CB10
    RTS                         ; CB13
LCB14:
; data region $0BCB14-$0BCB14 (table): bank 05E $CB14: byte 0 of the 3-byte parameter block $CB14-$CB16 ($24) placed after the code of the routine at $CAF9, which reads it with an absolute address: LDA $CB14 at $CB01, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $24
LCB15:
    .byte $08
LCB16:
    .byte $11
LCB17:
    LDY CurObject               ; CB17
    LDA ObjTimerLo,Y            ; CB1A
    SEC                         ; CB1D
    SBC #$01                    ; CB1E
    BEQ LCB26                   ; CB20
    STA ObjTimerLo,Y            ; CB22
    RTS                         ; CB25
LCB26:
    LDA LCB39                   ; CB26
    STA ObjFrame,Y              ; CB29
    LDA LCB3A                   ; CB2C
    STA ObjTimerLo,Y            ; CB2F
    LDA LCB3B                   ; CB32
    STA ObjState,Y              ; CB35
    RTS                         ; CB38
LCB39:
; data region $0BCB39-$0BCB39 (table): bank 05E $CB39: byte 0 of the 3-byte parameter block $CB39-$CB3B ($25) placed after the code of the routine at $CB26, which reads it with an absolute address: LDA $CB39 at $CB26, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $25
LCB3A:
    .byte $08
LCB3B:
    .byte $12
LCB3C:
    LDY CurObject               ; CB3C
    LDA ObjTimerLo,Y            ; CB3F
    SEC                         ; CB42
    SBC #$01                    ; CB43
    BEQ LCB4B                   ; CB45
    STA ObjTimerLo,Y            ; CB47
    RTS                         ; CB4A
LCB4B:
    LDA LCB5E                   ; CB4B
    STA ObjFrame,Y              ; CB4E
    LDA LCB5F                   ; CB51
    STA ObjTimerLo,Y            ; CB54
    LDA LCB60                   ; CB57
    STA ObjState,Y              ; CB5A
    RTS                         ; CB5D
LCB5E:
; data region $0BCB5E-$0BCB5E (table): bank 05E $CB5E: byte 0 of the 3-byte parameter block $CB5E-$CB60 ($26) placed after the code of the routine at $CB4B, which reads it with an absolute address: LDA $CB5E at $CB4B, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $26
LCB5F:
    .byte $08
LCB60:
    .byte $13
LCB61:
    LDY CurObject               ; CB61
    LDA ObjTimerLo,Y            ; CB64
    SEC                         ; CB67
    SBC #$01                    ; CB68
    BEQ LCB70                   ; CB6A
    STA ObjTimerLo,Y            ; CB6C
    RTS                         ; CB6F
LCB70:
    LDA LCB83                   ; CB70
    STA ObjFrame,Y              ; CB73
    LDA LCB84                   ; CB76
    STA ObjTimerLo,Y            ; CB79
    LDA LCB85                   ; CB7C
    STA ObjState,Y              ; CB7F
    RTS                         ; CB82
LCB83:
; data region $0BCB83-$0BCB83 (table): bank 05E $CB83: byte 0 of the 3-byte parameter block $CB83-$CB85 ($27) placed after the code of the routine at $CB70, which reads it with an absolute address: LDA $CB83 at $CB70, followed by STA ObjFrame,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $27
LCB84:
    .byte $08
LCB85:
    .byte $14
LCB86:
    LDY CurObject               ; CB86
    LDA ObjTimerLo,Y            ; CB89
    SEC                         ; CB8C
    SBC #$01                    ; CB8D
    BEQ LCB95                   ; CB8F
    STA ObjTimerLo,Y            ; CB91
    RTS                         ; CB94
LCB95:
    LDA LCB9F                   ; CB95
    STA ObjActive,Y             ; CB98
    JSR ReplaceWithItem         ; CB9B
    RTS                         ; CB9E
LCB9F:
; data region $0BCB9F-$0BCB9F (table): bank 05E $CB9F: the one-byte parameter at $CB9F ($00) placed after the code of the routine at $CB95, which reads it with an absolute address: LDA $CB9F at $CB95, followed by STA ObjActive,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LCBA0:
    JMP StartObjectMoveTimer    ; CBA0
LCBA3:
    LDY CurObject               ; CBA3
    JSR DecrementObjectTimer    ; CBA6
    LDA ObjDirection,Y          ; CBA9
    STA MoveDirection           ; CBAC
    JSR SetVelocityFromDirection; CBAF
    JSR MoveObject              ; CBB2
    RTS                         ; CBB5
LCBB6:
; data region $0BCBB6-$0BCBB6 (unused): bank 05E $CBB6: a lone RTS, the object type 8 handler for states 2 and 3 (words at $C42A/$C42C of the type's state table $C426, fetched by LDA ($08),Y at $C305/$C30A with Y = ObjState * 2); no type 8 object gets state 2 or 3: every store to ObjState $0918,Y is one of: FreeObjectSlot $D1D9 (0), SpawnEnemy $D347 (the record's state byte), the object makers at $D402-$D4C2, $D9CC and $F080-$F29B (state 0, types $13-$1C), SetObjectExplodeState $D6BB-$D77C (4, 9 or $10 by type), MarkObjectHit $D797 (3, type $1D only) and the state handlers' own parameter bytes; the 21 type 8 records in the four rounds' spawn lists all have state 0, type 8 is hit into state 9, and its handlers lead 0 -> 1 (StartObjectMoveTimer), 1 stays (the code at $CBA3 stores no state), 9 -> 10 -> 11 -> 12 -> 13; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $CBB6 apart from those two words; its CPU-read flag alone is the discarded read after the RTS at $CBB5
    .byte $60
LCBB7:
    .byte $4C,$ED,$C5
LCBBA:
    .byte $4C,$0D,$C6
LCBBD:
    .byte $4C,$2B,$C6
LCBC0:
    .byte $60
LCBC1:
    JMP StartObjectExplosion    ; CBC1
LCBC4:
    JMP ExplosionStep1          ; CBC4
LCBC7:
    JMP ExplosionStep2          ; CBC7
LCBCA:
    JMP ExplosionStep3          ; CBCA
LCBCD:
    JMP EndObjectExplosion      ; CBCD
LCBD0:
    JMP StartObjectMoveTimer    ; CBD0
LCBD3:
    JMP MoveObjectThenTurn      ; CBD3
LCBD6:
    .byte $4C,$C6,$C5
LCBD9:
    .byte $4C,$EC,$C5
LCBDC:
    JMP StartHitFlicker         ; CBDC
LCBDF:
    JMP EndHitFlicker           ; CBDF
LCBE2:
    .byte $4C,$2B,$C6
LCBE5:
    .byte $4C,$45,$C6
LCBE8:
    .byte $4C,$5F,$C6
LCBEB:
    JMP StartObjectExplosion    ; CBEB
LCBEE:
    JMP ExplosionStep1          ; CBEE
LCBF1:
    JMP ExplosionStep2          ; CBF1
LCBF4:
    JMP ExplosionStep3          ; CBF4
LCBF7:
    JMP EndObjectExplosion      ; CBF7
LCBFA:
    JMP StartObjectMoveTimer    ; CBFA
LCBFD:
    JMP MoveObjectThenTurn      ; CBFD
LCC00:
    JMP MoveObjectThenState3    ; CC00
LCC03:
; data region $0BCC03-$0BCC05 (code): JMP $C5EC stub: type $A state 3 handler (word at $C464)
    JMP ObjectStateNone         ; CC03
LCC06:
    JMP StartHitFlicker         ; CC06
LCC09:
    JMP EndHitFlicker           ; CC09
LCC0C:
    .byte $4C,$2B,$C6
LCC0F:
    .byte $4C,$45,$C6
LCC12:
    .byte $4C,$5F,$C6
LCC15:
    JMP StartObjectExplosion    ; CC15
LCC18:
    JMP ExplosionStep1          ; CC18
LCC1B:
    JMP ExplosionStep2          ; CC1B
LCC1E:
    JMP ExplosionStep3          ; CC1E
LCC21:
    JMP EndObjectExplosion      ; CC21
LCC24:
    JMP StartObjectMoveTimer20  ; CC24
LCC27:
    JMP MoveThenSetDirection00  ; CC27
LCC2A:
    JMP MoveThenSetDirectionA0  ; CC2A
LCC2D:
    JMP MoveObjectAlongDirection; CC2D
LCC30:
; data region $0BCC30-$0BCC3E (code): JMP stubs: type $B state 4-8 handlers (words at $C482-$C48A)
    JMP JmpStartHitFlickerB     ; CC30
LCC33:
    JMP JmpEndHitFlickerB       ; CC33
LCC36:
    JMP JmpWaitThenState5For10B ; CC36
LCC39:
    JMP JmpWaitThenState5For16B ; CC39
LCC3C:
    JMP JmpWaitThenState5For22B ; CC3C
LCC3F:
    JMP JmpStartObjectExplosion ; CC3F
LCC42:
    JMP JmpExplosionStep1       ; CC42
LCC45:
    JMP JmpExplosionStep2       ; CC45
LCC48:
    JMP JmpExplosionStep3       ; CC48
LCC4B:
    JMP JmpEndObjectExplosion   ; CC4B
LCC4E:
    JMP InitTurningObject       ; CC4E
LCC51:
    JMP MoveThenStartTurn       ; CC51
LCC54:
    JMP TurnObjectDirectionPlus ; CC54
LCC57:
    JMP TurnObjectDirectionMinus; CC57
LCC5A:
    JMP JmpStartHitFlicker      ; CC5A
LCC5D:
    JMP JmpEndHitFlicker        ; CC5D
LCC60:
    JMP JmpWaitThenState5For10  ; CC60
LCC63:
    JMP JmpWaitThenState5For16  ; CC63
LCC66:
    JMP JmpWaitThenState5For22  ; CC66
LCC69:
    JMP JmpStartObjectExplosionB; CC69
LCC6C:
    JMP JmpExplosionStep1B      ; CC6C
LCC6F:
    JMP JmpExplosionStep2B      ; CC6F
LCC72:
    JMP JmpExplosionStep3B      ; CC72
LCC75:
    JMP JmpEndObjectExplosionB  ; CC75
LCC78:
    JMP InitTurningObject       ; CC78
LCC7B:
    JMP MoveThenStartTurn       ; CC7B
LCC7E:
    JMP TurnObjectDirectionPlus ; CC7E
LCC81:
    JMP TurnObjectDirectionMinus; CC81
LCC84:
    .byte $4C,$2C,$C9
LCC87:
    .byte $4C,$2F,$C9
LCC8A:
    .byte $4C,$32,$C9
LCC8D:
    .byte $4C,$35,$C9
LCC90:
    .byte $4C,$38,$C9
LCC93:
    JMP JmpStartObjectExplosionB; CC93
LCC96:
    JMP JmpExplosionStep1B      ; CC96
LCC99:
    JMP JmpExplosionStep2B      ; CC99
LCC9C:
    JMP JmpExplosionStep3B      ; CC9C
LCC9F:
    JMP JmpEndObjectExplosionB  ; CC9F
LCCA2:
    JMP StartObjectMoveTimer    ; CCA2
LCCA5:
    JMP MoveObjectThenTurn      ; CCA5
LCCA8:
; data region $0BCCA8-$0BCCAD (code): JMP $C5C6 / JMP $C5EC stubs: type $E state 2-3 handlers (state table words)
    JMP MoveObjectThenState3    ; CCA8
LCCAB:
    JMP ObjectStateNone         ; CCAB
LCCAE:
    LDA #$11                    ; CCAE
    STA SndRequest              ; CCB0
    LDY CurObject               ; CCB3
    LDA LCCC9                   ; CCB6
    STA ObjFrame,Y              ; CCB9
    LDA LCCCA                   ; CCBC
    STA ObjTimerLo,Y            ; CCBF
    LDA LCCCB                   ; CCC2
    STA ObjState,Y              ; CCC5
    RTS                         ; CCC8
LCCC9:
; data region $0BCCC9-$0BCCC9 (table): bank 05E $CCC9: byte 0 of the 3-byte parameter block $CCC9-$CCCB ($24) placed after the code of the routine at $CCAE, which reads it with an absolute address: LDA $CCC9 at $CCB6, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $24
LCCCA:
    .byte $08
LCCCB:
    .byte $05
LCCCC:
    LDY CurObject               ; CCCC
    LDA ObjTimerLo,Y            ; CCCF
    SEC                         ; CCD2
    SBC #$01                    ; CCD3
    BEQ LCCDB                   ; CCD5
    STA ObjTimerLo,Y            ; CCD7
    RTS                         ; CCDA
LCCDB:
    LDA LCCEE                   ; CCDB
    STA ObjFrame,Y              ; CCDE
    LDA LCCEF                   ; CCE1
    STA ObjTimerLo,Y            ; CCE4
    LDA LCCF0                   ; CCE7
    STA ObjState,Y              ; CCEA
    RTS                         ; CCED
LCCEE:
; data region $0BCCEE-$0BCCEE (table): bank 05E $CCEE: byte 0 of the 3-byte parameter block $CCEE-$CCF0 ($25) placed after the code of the routine at $CCDB, which reads it with an absolute address: LDA $CCEE at $CCDB, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $25
LCCEF:
    .byte $08
LCCF0:
    .byte $06
LCCF1:
    LDY CurObject               ; CCF1
    LDA ObjTimerLo,Y            ; CCF4
    SEC                         ; CCF7
    SBC #$01                    ; CCF8
    BEQ LCD00                   ; CCFA
    STA ObjTimerLo,Y            ; CCFC
    RTS                         ; CCFF
LCD00:
    LDA LCD13                   ; CD00
    STA ObjFrame,Y              ; CD03
    LDA LCD14                   ; CD06
    STA ObjTimerLo,Y            ; CD09
    LDA LCD15                   ; CD0C
    STA ObjState,Y              ; CD0F
    RTS                         ; CD12
LCD13:
; data region $0BCD13-$0BCD13 (table): bank 05E $CD13: byte 0 of the 3-byte parameter block $CD13-$CD15 ($26) placed after the code of the routine at $CD00, which reads it with an absolute address: LDA $CD13 at $CD00, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $26
LCD14:
    .byte $08
LCD15:
    .byte $07
LCD16:
    LDY CurObject               ; CD16
    LDA ObjTimerLo,Y            ; CD19
    SEC                         ; CD1C
    SBC #$01                    ; CD1D
    BEQ LCD25                   ; CD1F
    STA ObjTimerLo,Y            ; CD21
    RTS                         ; CD24
LCD25:
    LDA LCD38                   ; CD25
    STA ObjFrame,Y              ; CD28
    LDA LCD39                   ; CD2B
    STA ObjTimerLo,Y            ; CD2E
    LDA LCD3A                   ; CD31
    STA ObjState,Y              ; CD34
    RTS                         ; CD37
LCD38:
; data region $0BCD38-$0BCD38 (table): bank 05E $CD38: byte 0 of the 3-byte parameter block $CD38-$CD3A ($27) placed after the code of the routine at $CD25, which reads it with an absolute address: LDA $CD38 at $CD25, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $27
LCD39:
    .byte $08
LCD3A:
    .byte $08
LCD3B:
    LDY CurObject               ; CD3B
    LDA ObjTimerLo,Y            ; CD3E
    SEC                         ; CD41
    SBC #$01                    ; CD42
    BEQ LCD4A                   ; CD44
    STA ObjTimerLo,Y            ; CD46
    RTS                         ; CD49
LCD4A:
    LDA LCD54                   ; CD4A
    STA ObjActive,Y             ; CD4D
    JSR ReplaceWithItem         ; CD50
    RTS                         ; CD53
LCD54:
; data region $0BCD54-$0BCD54 (table): bank 05E $CD54: the one-byte parameter at $CD54 ($00) placed after the code of the routine at $CD4A, which reads it with an absolute address: LDA $CD54 at $CD4A, followed by STA ObjActive,Y (the instruction runs in recordings)
    .byte $00
LCD55:
    JMP StartObjectMoveTimer    ; CD55
LCD58:
    JMP MoveObjectThenTurn      ; CD58
LCD5B:
; data region $0BCD5B-$0BCD60 (code): JMP $C5C6 / JMP $C5EC stubs: type $F state 2-3 handlers
    JMP MoveObjectThenState3    ; CD5B
LCD5E:
    JMP ObjectStateNone         ; CD5E
LCD61:
    JMP LCCAE                   ; CD61
LCD64:
    JMP LCCCC                   ; CD64
LCD67:
    JMP LCCF1                   ; CD67
LCD6A:
    JMP LCD16                   ; CD6A
LCD6D:
    JMP LCD3B                   ; CD6D
LCD70:
    JMP StartObjectMoveTimer    ; CD70
LCD73:
    JMP MoveObjectThenTurn      ; CD73
LCD76:
; data region $0BCD76-$0BCD7B (code): JMP $C5C6 / JMP $C5EC stubs: type $10 state 2-3 handlers
    JMP MoveObjectThenState3    ; CD76
LCD79:
    JMP ObjectStateNone         ; CD79
LCD7C:
    JMP LCCAE                   ; CD7C
LCD7F:
    JMP LCCCC                   ; CD7F
LCD82:
    JMP LCCF1                   ; CD82
LCD85:
    JMP LCD16                   ; CD85
LCD88:
    JMP LCD3B                   ; CD88
LCD8B:
    JMP StartObjectMoveTimer    ; CD8B
LCD8E:
    JMP MoveObjectThenTurn      ; CD8E
LCD91:
; data region $0BCD91-$0BCD96 (code): JMP $C5C6 / JMP $C5EC stubs: type $11 state 2-3 handlers
    JMP MoveObjectThenState3    ; CD91
LCD94:
    JMP ObjectStateNone         ; CD94
LCD97:
    JMP LCCAE                   ; CD97
LCD9A:
    JMP LCCCC                   ; CD9A
LCD9D:
    JMP LCCF1                   ; CD9D
LCDA0:
    JMP LCD16                   ; CDA0
LCDA3:
    JMP LCD3B                   ; CDA3
LCDA6:
    JMP StartObjectMoveTimer    ; CDA6
LCDA9:
    JMP MoveObjectThenTurn      ; CDA9
LCDAC:
; data region $0BCDAC-$0BCDB7 (code): JMP stubs: type $12 state 2-5 handlers (words at $C51A-$C520)
    JMP MoveObjectThenState3    ; CDAC
LCDAF:
    JMP ObjectStateNone         ; CDAF
LCDB2:
    JMP LCCAE                   ; CDB2
LCDB5:
    JMP LCCCC                   ; CDB5
LCDB8:
; data region $0BCDB8-$0BCDC0 (code): bank 05E $CDB8: JMP $CCF1 / JMP $CD16 / JMP $CD3B stubs: type $12 state 6-8 handlers (words at $C522-$C526), the rest of the hit animation that starts at the stubs $CDB2 and $CDB5
    JMP LCCF1                   ; CDB8
LCDBB:
    JMP LCD16                   ; CDBB
LCDBE:
    JMP LCD3B                   ; CDBE
LCDC1:
    JMP StartObjectMoveTimer    ; CDC1
LCDC4:
    JMP MoveObjectThenTurn      ; CDC4
LCDC7:
; data region $0BCDC7-$0BCDCC (code): bank 05E $CDC7: JMP $C5C6 / JMP $C5EC stubs: type $13 state 2-3 handlers (words at $C52C-$C52E)
    JMP MoveObjectThenState3    ; CDC7
LCDCA:
    JMP ObjectStateNone         ; CDCA
LCDCD:
    JMP StartObjectMoveTimer    ; CDCD
LCDD0:
    JMP MoveObjectThenTurn      ; CDD0
LCDD3:
; data region $0BCDD3-$0BCDD8 (code): JMP $C5C6 / JMP $C5EC stubs: type $14 state 2-3 handlers (words at $C534-$C536)
    JMP MoveObjectThenState3    ; CDD3
LCDD6:
    JMP ObjectStateNone         ; CDD6
LCDD9:
    JMP StartObjectMoveTimer    ; CDD9
LCDDC:
    JMP MoveObjectThenTurn      ; CDDC
LCDDF:
; data region $0BCDDF-$0BCDE4 (code): JMP $C5C6 / JMP $C5EC stubs: type $15 state 2-3 handlers (words at $C53C-$C53E)
    JMP MoveObjectThenState3    ; CDDF
LCDE2:
    JMP ObjectStateNone         ; CDE2
LCDE5:
    JMP StartObjectMoveTimer    ; CDE5
LCDE8:
    LDY CurObject               ; CDE8
    LDA ObjTimerLo,Y            ; CDEB
    CMP #$00                    ; CDEE
    BNE LCDFB                   ; CDF0
    JSR FreeObjectSlot          ; CDF2
    LDA #$00                    ; CDF5
    STA BombSlots+1             ; CDF7
    RTS                         ; CDFA
LCDFB:
    LDA ObjTimerLo,Y            ; CDFB
    SEC                         ; CDFE
    SBC #$01                    ; CDFF
    STA ObjTimerLo,Y            ; CE01
    LDA ObjDirection,Y          ; CE04
    STA MoveDirection           ; CE07
    JSR SetVelocityFromDirection; CE0A
    JSR MoveObject              ; CE0D
    RTS                         ; CE10
LCE11:
    JMP LCDE5                   ; CE11
LCE14:
    LDY CurObject               ; CE14
    LDA ObjTimerLo,Y            ; CE17
    CMP #$00                    ; CE1A
    BNE LCE27                   ; CE1C
    JSR FreeObjectSlot          ; CE1E
    LDA #$00                    ; CE21
    STA BombSlots               ; CE23
    RTS                         ; CE26
LCE27:
    LDA ObjTimerLo,Y            ; CE27
    CMP #$01                    ; CE2A
    BEQ LCE31                   ; CE2C
    JMP LCE39                   ; CE2E
LCE31:
    LDA ObjClass,Y              ; CE31
    AND #$EF                    ; CE34
    STA ObjClass,Y              ; CE36
LCE39:
    LDA ObjTimerLo,Y            ; CE39
    SEC                         ; CE3C
    SBC #$01                    ; CE3D
    STA ObjTimerLo,Y            ; CE3F
    LDA ObjDirection,Y          ; CE42
    STA MoveDirection           ; CE45
    JSR SetVelocityFromDirection; CE48
    JSR MoveObject              ; CE4B
    RTS                         ; CE4E
LCE4F:
    JMP StartObjectMoveTimer    ; CE4F
LCE52:
    JMP MoveObjectThenTurn      ; CE52
LCE55:
    JMP StartObjectMoveTimer    ; CE55
LCE58:
    JMP MoveObjectThenTurn      ; CE58
LCE5B:
    JMP StartObjectMoveTimer    ; CE5B
LCE5E:
    JMP MoveObjectThenTurn      ; CE5E
LCE61:
    JMP StartObjectMoveTimer    ; CE61
LCE64:
    JMP MoveObjectThenTurn      ; CE64
LCE67:
    JMP StartObjectMoveTimer    ; CE67
LCE6A:
    JMP MoveObjectThenTurn      ; CE6A
LCE6D:
    JMP StartObjectMoveTimer    ; CE6D
LCE70:
    JSR AnimateObjectFrame      ; CE70
    LDY CurObject               ; CE73
    LDA ObjTimerLo,Y            ; CE76
    ORA ObjTimerHi,Y            ; CE79
    BNE LCE97                   ; CE7C
    LDA LCEAA                   ; CE7E
    STA ObjTimerLo,Y            ; CE81
    LDA LCEAB                   ; CE84
    STA ObjTimerHi,Y            ; CE87
    LDA LCEAC                   ; CE8A
    STA ObjDirection,Y          ; CE8D
    LDA LCEAD                   ; CE90
    STA ObjState,Y              ; CE93
    RTS                         ; CE96
LCE97:
    JSR RestoreFrameAfterFlash  ; CE97
    JSR DecrementObjectTimer    ; CE9A
    LDA ObjDirection,Y          ; CE9D
    STA MoveDirection           ; CEA0
    JSR SetVelocityFromDirection; CEA3
    JSR MoveObject              ; CEA6
    RTS                         ; CEA9
LCEAA:
; data region $0BCEAA-$0BCEAA (table): bank 05E $CEAA: byte 0 of the 4-byte parameter block $CEAA-$CEAD ($40) placed after the code of the routine at $CE70, which reads it with an absolute address: LDA $CEAA at $CE7E, followed by STA ObjTimerLo,Y (the instruction runs in recordings)
    .byte $40
LCEAB:
    .byte $00
LCEAC:
    .byte $80
LCEAD:
    .byte $02
LCEAE:
    JSR AnimateObjectFrame      ; CEAE
    LDY CurObject               ; CEB1
    LDA ObjTimerLo,Y            ; CEB4
    ORA ObjTimerHi,Y            ; CEB7
    BNE LCED5                   ; CEBA
    LDA LCEE8                   ; CEBC
    STA ObjTimerLo,Y            ; CEBF
    LDA LCEE9                   ; CEC2
    STA ObjTimerHi,Y            ; CEC5
    LDA LCEEA                   ; CEC8
    STA ObjDirection,Y          ; CECB
    LDA LCEEB                   ; CECE
    STA ObjState,Y              ; CED1
    RTS                         ; CED4
LCED5:
    JSR RestoreFrameAfterFlash  ; CED5
    JSR DecrementObjectTimer    ; CED8
    LDA ObjDirection,Y          ; CEDB
    STA MoveDirection           ; CEDE
    JSR SetVelocityFromDirection; CEE1
    JSR MoveObject              ; CEE4
    RTS                         ; CEE7
LCEE8:
; data region $0BCEE8-$0BCEE8 (table): bank 05E $CEE8: byte 0 of the 4-byte parameter block $CEE8-$CEEB ($40) placed after the code of the routine at $CEAE, which reads it with an absolute address: LDA $CEE8 at $CEBC, followed by STA ObjTimerLo,Y (the instruction runs in recordings)
    .byte $40
LCEE9:
    .byte $00
LCEEA:
    .byte $00
LCEEB:
    .byte $01
LCEEC:
    LDA #$12                    ; CEEC
    STA SndRequest              ; CEEE
    LDY CurObject               ; CEF1
    LDA LCF0A                   ; CEF4
    STA ObjFrame,Y              ; CEF7
    LDA LCF0B                   ; CEFA
    STA ObjTimerLo,Y            ; CEFD
    LDA LCF0C                   ; CF00
    STA ObjState,Y              ; CF03
    JSR AddThousandPoints       ; CF06
    RTS                         ; CF09
LCF0A:
; data region $0BCF0A-$0BCF0A (table): bank 05E $CF0A: byte 0 of the 3-byte parameter block $CF0A-$CF0C ($2F) placed after the code of the routine at $CEEC, which reads it with an absolute address: LDA $CF0A at $CEF4, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $2F
LCF0B:
    .byte $08
LCF0C:
    .byte $04
LCF0D:
    LDY CurObject               ; CF0D
    LDA ObjTimerLo,Y            ; CF10
    SEC                         ; CF13
    SBC #$01                    ; CF14
    BEQ LCF1C                   ; CF16
    STA ObjTimerLo,Y            ; CF18
    RTS                         ; CF1B
LCF1C:
    LDA LCF2F                   ; CF1C
    STA ObjFrame,Y              ; CF1F
    LDA LCF30                   ; CF22
    STA ObjTimerLo,Y            ; CF25
    LDA LCF31                   ; CF28
    STA ObjState,Y              ; CF2B
    RTS                         ; CF2E
LCF2F:
; data region $0BCF2F-$0BCF2F (table): bank 05E $CF2F: byte 0 of the 3-byte parameter block $CF2F-$CF31 ($30) placed after the code of the routine at $CF1C, which reads it with an absolute address: LDA $CF2F at $CF1C, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $30
LCF30:
    .byte $08
LCF31:
    .byte $05
LCF32:
    LDY CurObject               ; CF32
    LDA ObjTimerLo,Y            ; CF35
    SEC                         ; CF38
    SBC #$01                    ; CF39
    BEQ LCF41                   ; CF3B
    STA ObjTimerLo,Y            ; CF3D
    RTS                         ; CF40
LCF41:
    LDA LCF54                   ; CF41
    STA ObjFrame,Y              ; CF44
    LDA LCF55                   ; CF47
    STA ObjTimerLo,Y            ; CF4A
    LDA LCF56                   ; CF4D
    STA ObjState,Y              ; CF50
    RTS                         ; CF53
LCF54:
; data region $0BCF54-$0BCF54 (table): bank 05E $CF54: byte 0 of the 3-byte parameter block $CF54-$CF56 ($31) placed after the code of the routine at $CF41, which reads it with an absolute address: LDA $CF54 at $CF41, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $31
LCF55:
    .byte $08
LCF56:
    .byte $06
LCF57:
    LDY CurObject               ; CF57
    LDA ObjTimerLo,Y            ; CF5A
    SEC                         ; CF5D
    SBC #$01                    ; CF5E
    BEQ LCF66                   ; CF60
    STA ObjTimerLo,Y            ; CF62
    RTS                         ; CF65
LCF66:
    LDA LCF79                   ; CF66
    STA ObjFrame,Y              ; CF69
    LDA LCF7A                   ; CF6C
    STA ObjTimerLo,Y            ; CF6F
    LDA LCF7B                   ; CF72
    STA ObjState,Y              ; CF75
    RTS                         ; CF78
LCF79:
; data region $0BCF79-$0BCF79 (table): bank 05E $CF79: byte 0 of the 3-byte parameter block $CF79-$CF7B ($32) placed after the code of the routine at $CF66, which reads it with an absolute address: LDA $CF79 at $CF66, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $32
LCF7A:
    .byte $08
LCF7B:
    .byte $07
LCF7C:
    LDY CurObject               ; CF7C
    LDA ObjTimerLo,Y            ; CF7F
    SEC                         ; CF82
    SBC #$01                    ; CF83
    BEQ LCF8B                   ; CF85
    STA ObjTimerLo,Y            ; CF87
    RTS                         ; CF8A
LCF8B:
    LDA LCF9E                   ; CF8B
    STA ObjFrame,Y              ; CF8E
    LDA LCF9F                   ; CF91
    STA ObjTimerLo,Y            ; CF94
    LDA LCFA0                   ; CF97
    STA ObjState,Y              ; CF9A
    RTS                         ; CF9D
LCF9E:
; data region $0BCF9E-$0BCF9E (table): bank 05E $CF9E: byte 0 of the 3-byte parameter block $CF9E-$CFA0 ($33) placed after the code of the routine at $CF8B, which reads it with an absolute address: LDA $CF9E at $CF8B, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $33
LCF9F:
    .byte $08
LCFA0:
    .byte $08
LCFA1:
    LDY CurObject               ; CFA1
    LDA ObjTimerLo,Y            ; CFA4
    SEC                         ; CFA7
    SBC #$01                    ; CFA8
    BEQ LCFB0                   ; CFAA
    STA ObjTimerLo,Y            ; CFAC
    RTS                         ; CFAF
LCFB0:
    LDA LCFC3                   ; CFB0
    STA ObjFrame,Y              ; CFB3
    LDA LCFC4                   ; CFB6
    STA ObjTimerLo,Y            ; CFB9
    LDA LCFC5                   ; CFBC
    STA ObjState,Y              ; CFBF
    RTS                         ; CFC2
LCFC3:
; data region $0BCFC3-$0BCFC3 (table): bank 05E $CFC3: byte 0 of the 3-byte parameter block $CFC3-$CFC5 ($34) placed after the code of the routine at $CFB0, which reads it with an absolute address: LDA $CFC3 at $CFB0, followed by STA ObjFrame,Y (the instruction runs in recordings)
    .byte $34
LCFC4:
    .byte $08
LCFC5:
    .byte $09
LCFC6:
    LDY CurObject               ; CFC6
    LDA ObjTimerLo,Y            ; CFC9
    SEC                         ; CFCC
    SBC #$01                    ; CFCD
    BEQ LCFD5                   ; CFCF
    STA ObjTimerLo,Y            ; CFD1
    RTS                         ; CFD4
LCFD5:
    JSR FreeObjectSlot          ; CFD5
    LDA LCFEB                   ; CFD8
    STA RoundClear              ; CFDB
    LDA LCFEC                   ; CFDE
    STA RoundClearTimer         ; CFE1
    LDA LCFED                   ; CFE4
    STA RoundClearTimer+1       ; CFE7
    RTS                         ; CFEA
LCFEB:
; data region $0BCFEB-$0BCFEB (table): bank 05E $CFEB: byte 0 of the 3-byte parameter block $CFEB-$CFED ($01) placed after the code of the routine at $CFD5, which reads it with an absolute address: LDA $CFEB at $CFD8, followed by STA RoundClear (the instruction runs in recordings)
    .byte $01
LCFEC:
    .byte $00
LCFED:
    .byte $01
LCFEE:
    RTS                         ; CFEE
ClearAllObjectSlots:
; FreeObjectSlot for slots 0-39
    LDY #$00                    ; CFEF
LCFF1:
    CPY #$28                    ; CFF1
    BEQ LCFEE                   ; CFF3
    JSR FreeObjectSlot          ; CFF5
    INY                         ; CFF8
    JMP LCFF1                   ; CFF9
AnimateObjectFrame:
; objects with type bit 7: every $0611 frames (counter $0A30) toggles frame $08C8 between an even and the next odd number
    LDY CurObject               ; CFFC
    LDA ObjType,Y               ; CFFF
    AND #$80                    ; D002
    BNE LD007                   ; D004
    RTS                         ; D006
LD007:
    LDA ObjFrameCounter,Y       ; D007
    SEC                         ; D00A
    SBC #$01                    ; D00B
    STA ObjFrameCounter,Y       ; D00D
    CMP #$00                    ; D010
    BEQ LD015                   ; D012
    RTS                         ; D014
LD015:
    LDA FrameDelay              ; D015
    STA ObjFrameCounter,Y       ; D018
    LDA ObjFrame,Y              ; D01B
    AND #$01                    ; D01E
    BEQ LD02C                   ; D020
    LDA ObjFrame,Y              ; D022
    CLC                         ; D025
    ADC #$01                    ; D026
    STA ObjFrame,Y              ; D028
    RTS                         ; D02B
LD02C:
    LDA ObjFrame,Y              ; D02C
    SEC                         ; D02F
    SBC #$01                    ; D030
    STA ObjFrame,Y              ; D032
    RTS                         ; D035
DecrementObjectTimer:
; 16-bit object timer $0990/$09B8 minus 1
    LDA ObjTimerLo,Y            ; D036
    SEC                         ; D039
    SBC #$01                    ; D03A
    STA ObjTimerLo,Y            ; D03C
    LDA ObjTimerHi,Y            ; D03F
    SBC #$00                    ; D042
    STA ObjTimerHi,Y            ; D044
    RTS                         ; D047
SetVelocityFromDirection:
; direction $060A: 4-byte entry of the table at $8A28 (bank 0) -> X/Y velocity $060B-$060E, times the object's speed $0A58 (ScaleVelocity)
    JSR MapBank0ForVelocity     ; D048
    LDA MoveDirection           ; D04B
    STA $0A                     ; D04E
    LDA #$00                    ; D050
    STA $0B                     ; D052
    JSR MultiplyPointerBy4      ; D054
    LDA #$8A                    ; D057
    STA $0D                     ; D059
    LDA #$28                    ; D05B
    STA $0C                     ; D05D
    LDA $0A                     ; D05F
    CLC                         ; D061
    ADC $0C                     ; D062
    STA $0C                     ; D064
    LDA $0B                     ; D066
    ADC $0D                     ; D068
    STA $0D                     ; D06A
    LDY #$00                    ; D06C
    LDA ($0C),Y                 ; D06E
    STA VelocityY               ; D070
    INY                         ; D073
    LDA ($0C),Y                 ; D074
    STA VelocityY+1             ; D076
    INY                         ; D079
    LDA ($0C),Y                 ; D07A
    STA VelocityX               ; D07C
    INY                         ; D07F
    LDA ($0C),Y                 ; D080
    STA VelocityX+1             ; D082
    LDY CurObject               ; D085
    LDA ObjSpeed,Y              ; D088
    STA MulProduct              ; D08B
    JSR ScaleVelocity           ; D08D
    JSR MapRoundBank            ; D090
    RTS                         ; D093
MapBank0ForVelocity:
; $32 = 0 and SetBank8000, for SetVelocityFromDirection
    LDA #$00                    ; D094
    STA Bank8000Copy            ; D096
    JMP SetBank8000             ; D098
MultiplyPointerBy4:
; $0A/$0B shifted left twice
    ASL $0A                     ; D09B
    ROL $0B                     ; D09D
    ASL $0A                     ; D09F
    ROL $0B                     ; D0A1
    RTS                         ; D0A3
LD0A4:
    RTS                         ; D0A4
ScaleVelocity:
; velocity $060B-$060E times $68 by repeated addition
    LDA VelocityX               ; D0A5
    STA MulProduct+1            ; D0A8
    LDA VelocityX+1             ; D0AA
    STA ScaleVelocityHi         ; D0AD
    LDA VelocityY               ; D0AF
    STA NumberDigits            ; D0B2
    LDA VelocityY+1             ; D0B4
    STA NumberDigits+1          ; D0B7
    LDY MulProduct              ; D0B9
LD0BB:
    CPY #$00                    ; D0BB
    BEQ LD0A4                   ; D0BD
    DEY                         ; D0BF
    LDA VelocityX               ; D0C0
    CLC                         ; D0C3
    ADC MulProduct+1            ; D0C4
    STA VelocityX               ; D0C6
    LDA VelocityX+1             ; D0C9
    ADC ScaleVelocityHi         ; D0CC
    STA VelocityX+1             ; D0CE
    LDA VelocityY               ; D0D1
    CLC                         ; D0D4
    ADC NumberDigits            ; D0D5
    STA VelocityY               ; D0D7
    LDA VelocityY+1             ; D0DA
    ADC NumberDigits+1          ; D0DD
    STA VelocityY+1             ; D0DF
    JMP LD0BB                   ; D0E2
MoveObject:
    LDY CurObject               ; D0E5
    LDA ObjYFrac,Y              ; D0E8
    CLC                         ; D0EB
    ADC VelocityY               ; D0EC
    STA ObjYFrac,Y              ; D0EF
    LDA ObjY,Y                  ; D0F2
    ADC VelocityY+1             ; D0F5
    STA ObjY,Y                  ; D0F8
    LDA ObjXFrac,Y              ; D0FB
    CLC                         ; D0FE
    ADC VelocityX               ; D0FF
    STA ObjXFrac,Y              ; D102
    LDA ObjX,Y                  ; D105
    ADC VelocityX+1             ; D108
    STA ObjX,Y                  ; D10B
    RTS                         ; D10E
LD10F:
    PLA                         ; D10F
    JSR MapRoundBank            ; D110
    RTS                         ; D113
DrawAllObjects:
; bank 0; DrawMetasprite for every slot with $0800 bit 0 set and bit 1 (hidden) clear: frame $08C8 at X $0850, Y $08A0
    JSR ResetBank8000           ; D114
    LDA #$00                    ; D117
LD119:
    PHA                         ; D119
    TAY                         ; D11A
    CMP #$28                    ; D11B
    BEQ LD10F                   ; D11D
    LDA ObjActive,Y             ; D11F
    AND #$01                    ; D122
    BEQ LD13F                   ; D124
    LDA ObjActive,Y             ; D126
    AND #$02                    ; D129
    BNE LD13F                   ; D12B
    LDA ObjX,Y                  ; D12D
    STA MetaspriteX             ; D130
    LDA ObjY,Y                  ; D132
    STA MetaspriteY             ; D135
    LDA ObjFrame,Y              ; D137
    STA MetaspriteNumber        ; D13A
    JSR DrawMetasprite          ; D13C
LD13F:
    PLA                         ; D13F
    CLC                         ; D140
    ADC #$01                    ; D141
    JMP LD119                   ; D143
LD146:
    RTS                         ; D146
CullOffscreenObjects:
; on frames with $0635 bit 0 set: RemoveOffscreenObjects
    LDA FrameParity             ; D147
    AND #$01                    ; D14A
    BEQ LD146                   ; D14C
    JSR RemoveOffscreenObjects  ; D14E
    RTS                         ; D151
LD152:
    PLA                         ; D152
    RTS                         ; D153
RemoveOffscreenObjects:
; objects outside X $08-$F7 or Y $08-$CF: ReleaseShotCount and FreeObjectSlot
    LDA #$00                    ; D154
LD156:
    PHA                         ; D156
    TAY                         ; D157
    CMP #$28                    ; D158
    BEQ LD152                   ; D15A
    LDA ObjActive,Y             ; D15C
    AND #$01                    ; D15F
    BEQ LD179                   ; D161
    LDA ObjX,Y                  ; D163
    CMP #$08                    ; D166
    BCC LD180                   ; D168
    CMP #$F8                    ; D16A
    BCS LD180                   ; D16C
    LDA ObjY,Y                  ; D16E
    CMP #$08                    ; D171
    BCC LD180                   ; D173
    CMP #$D0                    ; D175
    BCS LD180                   ; D177
LD179:
    PLA                         ; D179
    CLC                         ; D17A
    ADC #$01                    ; D17B
    JMP LD156                   ; D17D
LD180:
    JSR ReleaseShotCount        ; D180
    JSR FreeObjectSlot          ; D183
    JMP LD179                   ; D186
ReleaseShotCount:
; for shot types $13/$14/$15 decrements the matching count of player shots $0657/$0658/$0659
    LDA ObjType,Y               ; D189
    AND #$7F                    ; D18C
    CMP #$13                    ; D18E
    BEQ LD19C                   ; D190
    CMP #$14                    ; D192
    BEQ LD1A9                   ; D194
    CMP #$15                    ; D196
    BEQ LD1B6                   ; D198
    RTS                         ; D19A
LD19B:
    RTS                         ; D19B
LD19C:
    LDA ForwardShots            ; D19C
    BEQ LD19B                   ; D19F
    SEC                         ; D1A1
    SBC #$01                    ; D1A2
    STA ForwardShots            ; D1A4
    RTS                         ; D1A7
LD1A8:
    RTS                         ; D1A8
LD1A9:
    LDA LeftShots               ; D1A9
    BEQ LD1A8                   ; D1AC
    SEC                         ; D1AE
    SBC #$01                    ; D1AF
    STA LeftShots               ; D1B1
    RTS                         ; D1B4
LD1B5:
    RTS                         ; D1B5
LD1B6:
    LDA RightShots              ; D1B6
    BEQ LD1B5                   ; D1B9
    SEC                         ; D1BB
    SBC #$01                    ; D1BC
    STA RightShots              ; D1BE
    RTS                         ; D1C1
FreeObjectSlot:
; zeroes the 31 properties of object slot Y ($0800-$0C88, stride 40)
    LDA #$00                    ; D1C2
    STA ObjActive,Y             ; D1C4
    STA ObjXFrac,Y              ; D1C7
    STA ObjX,Y                  ; D1CA
    STA ObjYFrac,Y              ; D1CD
    STA ObjY,Y                  ; D1D0
    STA ObjFrame,Y              ; D1D3
    STA ObjDirection,Y          ; D1D6
    STA ObjState,Y              ; D1D9
    STA ObjType,Y               ; D1DC
    STA ObjCleared968,Y         ; D1DF
    STA ObjTimerLo,Y            ; D1E2
    STA ObjTimerHi,Y            ; D1E5
    STA ObjTimerReload,Y        ; D1E8
    STA ObjTurnsLeft,Y          ; D1EB
    STA ObjFrameCounter,Y       ; D1EE
    STA ObjSpeed,Y              ; D1F1
    STA ObjClass,Y              ; D1F4
    STA ObjSize,Y               ; D1F7
    STA ObjItemKind,Y           ; D1FA
    STA ObjFireInterval,Y       ; D1FD
    STA ObjFireTimer,Y          ; D200
    STA ObjShotLimit,Y          ; D203
    STA ObjShotsFired,Y         ; D206
    STA ObjFireMode,Y           ; D209
    STA ObjHitPointsLo,Y        ; D20C
    STA ObjHitPointsHi,Y        ; D20F
    STA ObjDestroyed,Y          ; D212
    STA ObjFlashTimer,Y         ; D215
    STA ObjBaseFrame,Y          ; D218
    STA ObjShootable,Y          ; D21B
    RTS                         ; D21E
LD21F:
    RTS                         ; D21F
DropBomb:
; B button: unless $065C = $13: sound $13, bank 0, SpawnBombAndSight, MapRoundBank
    LDA DemoIdleFlag            ; D220
    CMP #$01                    ; D223
    BEQ LD231                   ; D225
    LDA DemoMode                ; D227
    CMP #$01                    ; D22A
    BNE LD231                   ; D22C
    JMP ExitDemoToSelect        ; D22E
LD231:
    LDA PlayerFlags             ; D231
    CMP #$13                    ; D234
    BEQ LD21F                   ; D236
    LDA #$13                    ; D238
    STA SndRequest              ; D23A
    JSR MapBank0ForBomb         ; D23D
    JSR SpawnBombAndSight       ; D240
    JSR MapRoundBank            ; D243
    RTS                         ; D246
MapBank0ForBomb:
; $32 = 0 and SetBank8000, for DropBomb
    LDA #$00                    ; D247
    STA Bank8000Copy            ; D249
    JMP SetBank8000             ; D24B
UpdateEnemySpawns:
; UpdateEnemyFire; while $0600 = 0 and scroll Y $52 is on a 16-pixel row: spawn list for round $0601 (tables $D3B2/$D3BA), page $53, row $52/8 -> SpawnEnemyList
    JSR UpdateEnemyFire         ; D24E
    LDA ScrollStarted           ; D251
    CMP #$00                    ; D254
    BEQ LD259                   ; D256
    RTS                         ; D258
LD259:
    LDA Round                   ; D259
    ASL A                       ; D25C
    TAY                         ; D25D
    LDA LD3B2,Y                 ; D25E
    STA $0A                     ; D261
    LDA LD3B2+1,Y               ; D263
    STA $0B                     ; D266
    LDY Round                   ; D268
    LDA LD3BA,Y                 ; D26B
    STA Bank8000Copy            ; D26E
    JSR SetBank8000             ; D270
    LDA ScrollYPos+1            ; D273
    ASL A                       ; D275
    TAY                         ; D276
    LDA ($0A),Y                 ; D277
    STA $0C                     ; D279
    INY                         ; D27B
    LDA ($0A),Y                 ; D27C
    STA $0D                     ; D27E
    LDA ScrollYPos              ; D280
    AND #$0F                    ; D282
    BEQ LD28A                   ; D284
    JSR MapRoundBank            ; D286
    RTS                         ; D289
LD28A:
    LDA ScrollYPos              ; D28A
    LSR A                       ; D28C
    LSR A                       ; D28D
    LSR A                       ; D28E
    TAY                         ; D28F
    LDA ($0C),Y                 ; D290
    STA $0A                     ; D292
    INY                         ; D294
    LDA ($0C),Y                 ; D295
    STA $0B                     ; D297
    JSR SpawnEnemyList          ; D299
    JSR MapRoundBank            ; D29C
    RTS                         ; D29F
LD2A0:
    PLA                         ; D2A0
    RTS                         ; D2A1
SpawnEnemyList:
; 15-byte records at ($0A) until $FF: position, frame, direction, type, timers, size, hit points -> $0602-$0629, then SpawnEnemy
    LDA #$00                    ; D2A2
LD2A4:
    PHA                         ; D2A4
    TAY                         ; D2A5
    LDA ($0A),Y                 ; D2A6
    CMP #$FF                    ; D2A8
    BEQ LD2A0                   ; D2AA
    STA SpawnFrame              ; D2AC
    INY                         ; D2AF
    LDA ($0A),Y                 ; D2B0
    STA SpawnX                  ; D2B2
    INY                         ; D2B5
    LDA ($0A),Y                 ; D2B6
    STA SpawnY                  ; D2B8
    INY                         ; D2BB
    LDA ($0A),Y                 ; D2BC
    STA SpawnDirection          ; D2BE
    INY                         ; D2C1
    LDA ($0A),Y                 ; D2C2
    STA SpawnState              ; D2C4
    INY                         ; D2C7
    LDA ($0A),Y                 ; D2C8
    STA SpawnType               ; D2CA
    INY                         ; D2CD
    LDA ($0A),Y                 ; D2CE
    STA SpawnTimer              ; D2D0
    INY                         ; D2D3
    LDA ($0A),Y                 ; D2D4
    AND #$0F                    ; D2D6
    STA SpawnSpeed              ; D2D8
    INY                         ; D2DB
    LDA ($0A),Y                 ; D2DC
    STA SpawnClass              ; D2DE
    INY                         ; D2E1
    LDA ($0A),Y                 ; D2E2
    CLC                         ; D2E4
    ADC #$02                    ; D2E5
    STA SpawnSize               ; D2E7
    INY                         ; D2EA
    LDA ($0A),Y                 ; D2EB
    STA SpawnItemKind           ; D2ED
    INY                         ; D2F0
    LDA ($0A),Y                 ; D2F1
    STA SpawnFireInterval       ; D2F3
    INY                         ; D2F6
    LDA ($0A),Y                 ; D2F7
    STA SpawnFire               ; D2F9
    INY                         ; D2FC
    LDA ($0A),Y                 ; D2FD
    STA SpawnHitPointsLo        ; D2FF
    INY                         ; D302
    LDA ($0A),Y                 ; D303
    STA SpawnHitPointsHi        ; D305
    JSR SpawnEnemy              ; D308
    PLA                         ; D30B
    CLC                         ; D30C
    ADC #$0F                    ; D30D
    JMP LD2A4                   ; D30F
LD312:
    INY                         ; D312
    JMP LD319                   ; D313
LD316:
    RTS                         ; D316
SpawnEnemy:
; first free slot 0-20: object properties from $0602-$0629; hit points $0BC0/$0BE8, $0C88 = 1 (can be shot)
    LDY #$00                    ; D317
LD319:
    LDA ObjActive,Y             ; D319
    AND #$01                    ; D31C
    BNE LD312                   ; D31E
    CPY #$15                    ; D320
    BCS LD316                   ; D322
    LDA #$01                    ; D324
    STA ObjActive,Y             ; D326
    LDA SpawnX                  ; D329
    STA ObjX,Y                  ; D32C
    LDA SpawnY                  ; D32F
    STA ObjY,Y                  ; D332
    LDA SpawnFrame              ; D335
    STA ObjFrame,Y              ; D338
    STA ObjBaseFrame,Y          ; D33B
    LDA SpawnDirection          ; D33E
    STA ObjDirection,Y          ; D341
    LDA SpawnState              ; D344
    STA ObjState,Y              ; D347
    LDA SpawnType               ; D34A
    STA ObjType,Y               ; D34D
    LDA #$00                    ; D350
    STA ObjCleared968,Y         ; D352
    STA ObjTimerLo,Y            ; D355
    STA ObjTimerHi,Y            ; D358
    LDA SpawnTimer              ; D35B
    STA ObjTimerReload,Y        ; D35E
    LDA SpawnSpeed              ; D361
    STA ObjSpeed,Y              ; D364
    LDA SpawnClass              ; D367
    STA ObjClass,Y              ; D36A
    LDA SpawnSize               ; D36D
    STA ObjSize,Y               ; D370
    LDA SpawnItemKind           ; D373
    STA ObjItemKind,Y           ; D376
    LDA SpawnFireInterval       ; D379
    STA ObjFireInterval,Y       ; D37C
    LDA SpawnFire               ; D37F
    AND #$0F                    ; D382
    STA ObjShotLimit,Y          ; D384
    LDA #$00                    ; D387
    STA ObjFireTimer,Y          ; D389
    STA ObjShotsFired,Y         ; D38C
    LDA SpawnFire               ; D38F
    AND #$F0                    ; D392
    LSR A                       ; D394
    LSR A                       ; D395
    LSR A                       ; D396
    LSR A                       ; D397
    STA ObjFireMode,Y           ; D398
    LDA SpawnHitPointsLo        ; D39B
    STA ObjHitPointsLo,Y        ; D39E
    LDA SpawnHitPointsHi        ; D3A1
    STA ObjHitPointsHi,Y        ; D3A4
    LDA #$00                    ; D3A7
    STA ObjDestroyed,Y          ; D3A9
    LDA #$01                    ; D3AC
    STA ObjShootable,Y          ; D3AE
    RTS                         ; D3B1
LD3B2:
; data region $0BD3B2-$0BD3B2 (table): bank 05E $D3B2: low byte of entry 0 ($8000) of the per-round spawn table pointers $D3B2 (4 words, then the 4 bank bytes at $D3BA), read by LDA $D3B2,Y at $D25E in the spawn code after UpdateEnemyFire with Y = Round * 2; a traced run of Earth'sstarfighter reads it there with Y = 0 (round 0)
    .addr B043_8000             ; D3B2
    .byte $01,$8D,$00,$80,$93,$8C
LD3BA:
    .byte $03,$03,$0A,$0A
LD3BE:
    JSR FreeObjectSlot          ; D3BE
    RTS                         ; D3C1
ReplaceWithItem:
; by the object's item kind $0AD0: 0 FreeObjectSlot, 1-4 turn it into an item object (frames $1C-$1E, class $0A80 = 6)
    LDY CurObject               ; D3C2
    LDA ObjItemKind,Y           ; D3C5
    CMP #$00                    ; D3C8
    BEQ LD3BE                   ; D3CA
    CMP #$01                    ; D3CC
    BEQ LD3DD                   ; D3CE
    CMP #$02                    ; D3D0
    BEQ LD3E1                   ; D3D2
    CMP #$03                    ; D3D4
    BEQ LD3E5                   ; D3D6
    CMP #$04                    ; D3D8
    BEQ LD3E9                   ; D3DA
    RTS                         ; D3DC
LD3DD:
    JSR MakeItemKind1           ; D3DD
    RTS                         ; D3E0
LD3E1:
    JSR MakeItemKind2           ; D3E1
    RTS                         ; D3E4
LD3E5:
    JSR MakeItemKind3           ; D3E5
    RTS                         ; D3E8
LD3E9:
    JSR MakeItemKind4           ; D3E9
    RTS                         ; D3EC
MakeItemKind1:
; object Y becomes an item: type $18, frame $1C, class 6
    LDA LD424                   ; D3ED
    STA ObjActive,Y             ; D3F0
    LDA LD425                   ; D3F3
    STA ObjFrame,Y              ; D3F6
    LDA LD426                   ; D3F9
    STA ObjDirection,Y          ; D3FC
    LDA LD427                   ; D3FF
    STA ObjState,Y              ; D402
    LDA LD428                   ; D405
    STA ObjType,Y               ; D408
    LDA LD429                   ; D40B
    STA ObjTimerReload,Y        ; D40E
    LDA LD42A                   ; D411
    STA ObjSpeed,Y              ; D414
    LDA LD42B                   ; D417
    STA ObjClass,Y              ; D41A
    LDA LD42C                   ; D41D
    STA ObjSize,Y               ; D420
    RTS                         ; D423
LD424:
; data region $0BD424-$0BD424 (table): bank 05E $D424: byte 0 of the 9-byte parameter block $D424-$D42C ($01) placed after the code of MakeItemKind1 $D3ED, which reads it with an absolute address: LDA $D424 at $D3ED, followed by STA ObjActive,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $01
LD425:
    .byte $1C
LD426:
    .byte $C0
LD427:
    .byte $00
LD428:
    .byte $18
LD429:
    .byte $F0
LD42A:
    .byte $01
LD42B:
    .byte $06
LD42C:
    .byte $06
MakeItemKind2:
; object Y becomes an item: type $19, frame $1D, class 6
    LDA LD464                   ; D42D
    STA ObjActive,Y             ; D430
    LDA LD465                   ; D433
    STA ObjFrame,Y              ; D436
    LDA LD466                   ; D439
    STA ObjDirection,Y          ; D43C
    LDA LD467                   ; D43F
    STA ObjState,Y              ; D442
    LDA LD468                   ; D445
    STA ObjType,Y               ; D448
    LDA LD469                   ; D44B
    STA ObjTimerReload,Y        ; D44E
    LDA LD46A                   ; D451
    STA ObjSpeed,Y              ; D454
    LDA LD46B                   ; D457
    STA ObjClass,Y              ; D45A
    LDA LD46C                   ; D45D
    STA ObjSize,Y               ; D460
    RTS                         ; D463
LD464:
; data region $0BD464-$0BD464 (table): bank 05E $D464: byte 0 of the 9-byte parameter block $D464-$D46C ($01) placed after the code of MakeItemKind2 $D42D, which reads it with an absolute address: LDA $D464 at $D42D, followed by STA ObjActive,Y (the instruction runs in recordings)
    .byte $01
LD465:
    .byte $1D
LD466:
    .byte $C0
LD467:
    .byte $00
LD468:
    .byte $19
LD469:
    .byte $F0
LD46A:
    .byte $01
LD46B:
    .byte $06
LD46C:
    .byte $06
MakeItemKind3:
; object Y becomes an item: type $1A, frame $1E, class 6
    LDA LD4A4                   ; D46D
    STA ObjActive,Y             ; D470
    LDA LD4A5                   ; D473
    STA ObjFrame,Y              ; D476
    LDA LD4A6                   ; D479
    STA ObjDirection,Y          ; D47C
    LDA LD4A7                   ; D47F
    STA ObjState,Y              ; D482
    LDA LD4A8                   ; D485
    STA ObjType,Y               ; D488
    LDA LD4A9                   ; D48B
    STA ObjTimerReload,Y        ; D48E
    LDA LD4AA                   ; D491
    STA ObjSpeed,Y              ; D494
    LDA LD4AB                   ; D497
    STA ObjClass,Y              ; D49A
    LDA LD4AC                   ; D49D
    STA ObjSize,Y               ; D4A0
    RTS                         ; D4A3
LD4A4:
; data region $0BD4A4-$0BD4A4 (table): bank 05E $D4A4: byte 0 of the 9-byte parameter block $D4A4-$D4AC ($01) placed after the code of MakeItemKind3 $D46D, which reads it with an absolute address: LDA $D4A4 at $D46D, followed by STA ObjActive,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $01
LD4A5:
    .byte $1E
LD4A6:
    .byte $C0
LD4A7:
    .byte $00
LD4A8:
    .byte $1A
LD4A9:
    .byte $F0
LD4AA:
    .byte $01
LD4AB:
    .byte $06
LD4AC:
    .byte $06
MakeItemKind4:
; object Y becomes an item: type $1B, frame $1F, class 6 (ReplaceWithItem kind 4)
    LDA LD4E4                   ; D4AD
    STA ObjActive,Y             ; D4B0
    LDA LD4E5                   ; D4B3
    STA ObjFrame,Y              ; D4B6
    LDA LD4E6                   ; D4B9
    STA ObjDirection,Y          ; D4BC
    LDA LD4E7                   ; D4BF
    STA ObjState,Y              ; D4C2
    LDA LD4E8                   ; D4C5
    STA ObjType,Y               ; D4C8
    LDA LD4E9                   ; D4CB
    STA ObjTimerReload,Y        ; D4CE
    LDA LD4EA                   ; D4D1
    STA ObjSpeed,Y              ; D4D4
    LDA LD4EB                   ; D4D7
    STA ObjClass,Y              ; D4DA
    LDA LD4EC                   ; D4DD
    STA ObjSize,Y               ; D4E0
    RTS                         ; D4E3
LD4E4:
; data region $0BD4E4-$0BD4E4 (table): bank 05E $D4E4: byte 0 of the 9-byte parameter block $D4E4-$D4EC ($01) placed after the code of MakeItemKind4 $D4AD, which reads it with an absolute address: LDA $D4E4 at $D4AD, followed by STA ObjActive,Y (the instruction runs in recordings)
    .byte $01
LD4E5:
    .byte $1F
LD4E6:
    .byte $C0
LD4E7:
    .byte $00
LD4E8:
    .byte $1B
LD4E9:
    .byte $F0
LD4EA:
    .byte $01
LD4EB:
    .byte $06
LD4EC:
    .byte $06
GetTurnDirectionMinus:
; $0610 = byte of the table at $D529 indexed by direction $08F0,Y / 8 (direction for SetVelocityFromDirection)
    LDA ObjDirection,Y          ; D4ED
    LSR A                       ; D4F0
    LSR A                       ; D4F1
    LSR A                       ; D4F2
    TAY                         ; D4F3
    LDA LD529,Y                 ; D4F4
    STA TurnDirection           ; D4F7
    RTS                         ; D4FA
GetTurnDirectionPlus:
; $0610 = byte of the table at $D509 indexed by direction $08F0,Y / 8
    LDA ObjDirection,Y          ; D4FB
    LSR A                       ; D4FE
    LSR A                       ; D4FF
    LSR A                       ; D500
    TAY                         ; D501
    LDA LD509,Y                 ; D502
    STA TurnDirection           ; D505
    RTS                         ; D508
LD509:
; data region $0BD509-$0BD510 (table): bank 05E $D509-$D510: entries 0-7 ($44-$60 in steps of 4) of the 32-byte turn table $D509-$D528, read by LDA $D509,Y at $D502 in GetTurnDirectionPlus $D4FB (called from $C8C8) with Y = ObjDirection >> 3, 0-31; these eight are the entries for directions $00-$38; entries 8-24 carry real CPU-read flags, no recording turns an object that moves in one of the first eight directions; the CPU-read flag of $D509 alone is the discarded read after the RTS at $D508
    .byte $44,$48,$4C,$50,$54,$58,$5C,$60,$84,$88,$8C,$90,$94,$98,$9C,$A0
    .byte $C4,$C4,$CC,$D0,$D4,$D8,$DC,$E0,$04
; data region $0BD522-$0BD528 (table): turn table $D509 entries $19-$1F, read by LDA $D509,Y at $D502 (Y = ObjDirection/8, 0-31)
    .byte $08,$0C,$10,$14,$18,$1C,$20
LD529:
    .byte $BC,$E0,$E4,$E8,$EC,$F0,$F4,$F8,$FC,$20,$24,$28,$2C,$30,$34,$38
    .byte $3C,$60,$64,$68,$6C,$70,$74,$78,$7C,$A0,$A4,$A8,$AC,$B0,$B4,$B8
LD549:
    LDA ObjBaseFrame,Y          ; D549
    STA ObjFrame,Y              ; D54C
LD54F:
    RTS                         ; D54F
RestoreFrameAfterFlash:
; counts $0C38 down; at zero the frame $08C8 is reset from $0C60
    LDA ObjFlashTimer,Y         ; D550
    CMP #$00                    ; D553
    BEQ LD54F                   ; D555
    SEC                         ; D557
    SBC #$01                    ; D558
    STA ObjFlashTimer,Y         ; D55A
    CMP #$00                    ; D55D
    BEQ LD549                   ; D55F
    RTS                         ; D561
CheckCollisions:
; CheckPlayerContacts, CheckShotHits, CheckBombHits
    JSR CheckPlayerContacts     ; D562
    JSR CheckShotHits           ; D565
    JSR CheckBombHits           ; D568
    RTS                         ; D56B
LD56C:
    RTS                         ; D56C
CheckPlayerContacts:
; on frames with $0635 bit 0 set: FindObjectTouchingPlayer, then HandlePlayerContact
    LDA FrameParity             ; D56D
    AND #$01                    ; D570
    BEQ LD56C                   ; D572
    LDA #$00                    ; D574
    STA OverlapFound            ; D576
    JSR FindObjectTouchingPlayer; D579
    LDA OverlapFound            ; D57C
    CMP #$00                    ; D57F
    BEQ LD56C                   ; D581
    JSR HandlePlayerContact     ; D583
    RTS                         ; D586
LD587:
    RTS                         ; D587
FindObjectTouchingPlayer:
; slots 0-20 that are active, not hit ($0A80 bit 4) and not class 2: CheckPlayerOverlap until $061F = 1; slot in $0609
    LDY #$00                    ; D588
    STY TouchedObject           ; D58A
    LDA PlayerFlags             ; D58D
    CMP #$13                    ; D590
    BEQ LD587                   ; D592
LD594:
    LDY TouchedObject           ; D594
    CPY #$15                    ; D597
    BCS LD587                   ; D599
    LDA ObjActive,Y             ; D59B
    AND #$01                    ; D59E
    BEQ LD5BA                   ; D5A0
    LDA ObjClass,Y              ; D5A2
    AND #$10                    ; D5A5
    BNE LD5BA                   ; D5A7
    LDA ObjClass,Y              ; D5A9
    CMP #$02                    ; D5AC
    BEQ LD5BA                   ; D5AE
    JSR CheckPlayerOverlap      ; D5B0
    LDA OverlapFound            ; D5B3
    CMP #$01                    ; D5B6
    BEQ LD587                   ; D5B8
LD5BA:
    LDY TouchedObject           ; D5BA
    INY                         ; D5BD
    STY TouchedObject           ; D5BE
    JMP LD594                   ; D5C1
CheckPlayerOverlap:
; $061F = 1 when |dY| and |dX| to the player are both below the object's size $0AA8 + $065D
    JSR GetPlayerDistanceY      ; D5C4
    LDY TouchedObject           ; D5C7
    LDA ObjSize,Y               ; D5CA
    CLC                         ; D5CD
    ADC PlayerSize              ; D5CE
    CMP DistanceY               ; D5D1
    BCC LD5E3                   ; D5D4
    PHA                         ; D5D6
    JSR GetPlayerDistanceX      ; D5D7
    PLA                         ; D5DA
    CMP DistanceX               ; D5DB
    BCC LD5E3                   ; D5DE
    JMP LD5E9                   ; D5E0
LD5E3:
    LDA #$00                    ; D5E3
    STA OverlapFound            ; D5E5
    RTS                         ; D5E8
LD5E9:
    LDA #$01                    ; D5E9
    STA OverlapFound            ; D5EB
    RTS                         ; D5EE
HandlePlayerContact:
; by class $0A80: 0 enemy (player explodes, DamageObject, LoseLife), 1 enemy shot (explodes, shot freed, LoseLife), 6 item (sound $15; kind 1 gives points)
    LDY TouchedObject           ; D5EF
    LDA ObjClass,Y              ; D5F2
    CMP #$00                    ; D5F5
    BEQ LD603                   ; D5F7
    CMP #$01                    ; D5F9
    BEQ LD633                   ; D5FB
    CMP #$06                    ; D5FD
    BEQ LD651                   ; D5FF
    RTS                         ; D601
LD602:
    RTS                         ; D602
LD603:
    LDA PlayerFlags             ; D603
    AND #$20                    ; D606
    BNE LD602                   ; D608
    LDA #$01                    ; D60A
    STA PlayerState             ; D60C
    LDA PlayerFlags             ; D60F
    ORA #$10                    ; D612
    STA PlayerFlags             ; D614
    JSR DamageObject            ; D617
    LDA ObjDestroyed,Y          ; D61A
    CMP #$01                    ; D61D
    BEQ LD628                   ; D61F
    JSR FlashDamagedObject      ; D621
    JSR LoseLife                ; D624
    RTS                         ; D627
LD628:
    JSR DestroyObject           ; D628
    JSR AddEnemyScore           ; D62B
    JSR LoseLife                ; D62E
    RTS                         ; D631
LD632:
    RTS                         ; D632
LD633:
    LDA PlayerFlags             ; D633
    AND #$20                    ; D636
    BNE LD632                   ; D638
    LDA #$01                    ; D63A
    STA PlayerState             ; D63C
    LDA PlayerFlags             ; D63F
    ORA #$10                    ; D642
    STA PlayerFlags             ; D644
    LDY TouchedObject           ; D647
    JSR FreeObjectSlot          ; D64A
    JSR LoseLife                ; D64D
    RTS                         ; D650
LD651:
    LDA #$15                    ; D651
    STA SndRequest              ; D653
    LDA ObjItemKind,Y           ; D656
    CMP #$01                    ; D659
    BEQ LD669                   ; D65B
    CMP #$02                    ; D65D
    BEQ LD670                   ; D65F
    CMP #$03                    ; D661
    BEQ LD677                   ; D663
    CMP #$04                    ; D665
    BEQ LD683                   ; D667
LD669:
    JSR FreeObjectSlot          ; D669
    JSR AddEnemyScore           ; D66C
    RTS                         ; D66F
LD670:
    JSR FreeObjectSlot          ; D670
    JSR AddLife                 ; D673
    RTS                         ; D676
LD677:
    JSR FreeObjectSlot          ; D677
    LDA #$01                    ; D67A
    STA PlayerMetasprite        ; D67C
    STA ShotPower               ; D67F
    RTS                         ; D682
LD683:
    JSR FreeObjectSlot          ; D683
    LDA #$02                    ; D686
    STA PlayerMetasprite        ; D688
    STA ShotPower               ; D68B
    RTS                         ; D68E
DamageObject:
; hit points $0BC0/$0BE8 minus 1; $0C10 = 1 when they reach zero
    LDA ObjHitPointsLo,Y        ; D68F
    SEC                         ; D692
    SBC #$01                    ; D693
    STA ObjHitPointsLo,Y        ; D695
    LDA ObjHitPointsHi,Y        ; D698
    SBC #$00                    ; D69B
    STA ObjHitPointsHi,Y        ; D69D
    LDA ObjHitPointsLo,Y        ; D6A0
    ORA ObjHitPointsHi,Y        ; D6A3
    BEQ LD6AE                   ; D6A6
    LDA #$00                    ; D6A8
    STA ObjDestroyed,Y          ; D6AA
    RTS                         ; D6AD
LD6AE:
    LDA #$01                    ; D6AE
    STA ObjDestroyed,Y          ; D6B0
    RTS                         ; D6B3
DestroyObject:
; SetObjectExplodeState, then type $1D gets state 3
    JSR SetObjectExplodeState   ; D6B4
    JSR MarkObjectHit           ; D6B7
    RTS                         ; D6BA
LD6BB:
    LDA #$04                    ; D6BB
    STA ObjState,Y              ; D6BD
    RTS                         ; D6C0
LD6C1:
    LDA #$04                    ; D6C1
    STA ObjState,Y              ; D6C3
    RTS                         ; D6C6
LD6C7:
    LDA #$04                    ; D6C7
    STA ObjState,Y              ; D6C9
    RTS                         ; D6CC
LD6CD:
    LDA #$04                    ; D6CD
    STA ObjState,Y              ; D6CF
    RTS                         ; D6D2
LD6D3:
    LDA #$04                    ; D6D3
    STA ObjState,Y              ; D6D5
    RTS                         ; D6D8
LD6D9:
    LDA #$09                    ; D6D9
    STA ObjState,Y              ; D6DB
    RTS                         ; D6DE
SetObjectExplodeState:
; marks the object hit ($0A80 bit 4) and sets its state $0918 by type (9 for most, $10 for type 7)
    LDY TouchedObject           ; D6DF
    LDA ObjClass,Y              ; D6E2
    ORA #$10                    ; D6E5
    STA ObjClass,Y              ; D6E7
    LDA ObjType,Y               ; D6EA
    AND #$7F                    ; D6ED
    CMP #$01                    ; D6EF
    BEQ LD6D9                   ; D6F1
    CMP #$02                    ; D6F3
    BEQ LD738                   ; D6F5
    CMP #$03                    ; D6F7
    BEQ LD73E                   ; D6F9
    CMP #$04                    ; D6FB
    BEQ LD744                   ; D6FD
    CMP #$05                    ; D6FF
    BEQ LD74A                   ; D701
    CMP #$06                    ; D703
    BEQ LD750                   ; D705
    CMP #$07                    ; D707
    BEQ LD756                   ; D709
    CMP #$08                    ; D70B
    BEQ LD75C                   ; D70D
    CMP #$09                    ; D70F
    BEQ LD762                   ; D711
    CMP #$0A                    ; D713
    BEQ LD768                   ; D715
    CMP #$0B                    ; D717
    BEQ LD76E                   ; D719
    CMP #$0C                    ; D71B
    BEQ LD774                   ; D71D
    CMP #$0D                    ; D71F
    BEQ LD77A                   ; D721
    CMP #$0E                    ; D723
    BEQ LD6BB                   ; D725
    CMP #$0F                    ; D727
    BEQ LD6C1                   ; D729
    CMP #$10                    ; D72B
    BEQ LD6C7                   ; D72D
    CMP #$11                    ; D72F
    BEQ LD6CD                   ; D731
    CMP #$12                    ; D733
    BEQ LD6D3                   ; D735
    RTS                         ; D737
LD738:
    LDA #$09                    ; D738
    STA ObjState,Y              ; D73A
    RTS                         ; D73D
LD73E:
    LDA #$09                    ; D73E
    STA ObjState,Y              ; D740
    RTS                         ; D743
LD744:
    LDA #$09                    ; D744
    STA ObjState,Y              ; D746
    RTS                         ; D749
LD74A:
    LDA #$09                    ; D74A
    STA ObjState,Y              ; D74C
    RTS                         ; D74F
LD750:
    LDA #$09                    ; D750
    STA ObjState,Y              ; D752
    RTS                         ; D755
LD756:
    LDA #$10                    ; D756
    STA ObjState,Y              ; D758
    RTS                         ; D75B
LD75C:
    LDA #$09                    ; D75C
    STA ObjState,Y              ; D75E
    RTS                         ; D761
LD762:
    LDA #$09                    ; D762
    STA ObjState,Y              ; D764
    RTS                         ; D767
LD768:
    LDA #$09                    ; D768
    STA ObjState,Y              ; D76A
    RTS                         ; D76D
LD76E:
    LDA #$09                    ; D76E
    STA ObjState,Y              ; D770
    RTS                         ; D773
LD774:
    LDA #$09                    ; D774
    STA ObjState,Y              ; D776
    RTS                         ; D779
LD77A:
    LDA #$09                    ; D77A
    STA ObjState,Y              ; D77C
    RTS                         ; D77F
MarkObjectHit:
; object $0609: sets the hit bit 4 of $0A80; type $1D also gets state 3
    LDY TouchedObject           ; D780
    LDA ObjClass,Y              ; D783
    ORA #$10                    ; D786
    STA ObjClass,Y              ; D788
    LDA ObjType,Y               ; D78B
    AND #$7F                    ; D78E
    CMP #$1D                    ; D790
    BEQ LD795                   ; D792
    RTS                         ; D794
LD795:
    LDA #$03                    ; D795
    STA ObjState,Y              ; D797
    RTS                         ; D79A
GetPlayerDistanceX:
; |player X $0651 - X $0850 of object $0609| -> $0614
    LDY TouchedObject           ; D79B
    LDA PlayerX                 ; D79E
    CMP ObjX,Y                  ; D7A1
    BCS LD7B1                   ; D7A4
    LDA ObjX,Y                  ; D7A6
    SEC                         ; D7A9
    SBC PlayerX                 ; D7AA
    STA DistanceX               ; D7AD
    RTS                         ; D7B0
LD7B1:
    LDA PlayerX                 ; D7B1
    SEC                         ; D7B4
    SBC ObjX,Y                  ; D7B5
    STA DistanceX               ; D7B8
    RTS                         ; D7BB
GetPlayerDistanceY:
; |player Y $0653 - Y $08A0 of object $0609| -> $0615
    LDY TouchedObject           ; D7BC
    LDA PlayerY                 ; D7BF
    CMP ObjY,Y                  ; D7C2
    BCS LD7D2                   ; D7C5
    LDA ObjY,Y                  ; D7C7
    SEC                         ; D7CA
    SBC PlayerY                 ; D7CB
    STA DistanceY               ; D7CE
    RTS                         ; D7D1
LD7D2:
    LDA PlayerY                 ; D7D2
    SEC                         ; D7D5
    SBC ObjY,Y                  ; D7D6
    STA DistanceY               ; D7D9
    RTS                         ; D7DC
FlashDamagedObject:
; object $0609 of type $1D (hit but not destroyed): flash timer $0C38 = 8, frame $08C8 = base $0C60 + 2 (RestoreFrameAfterFlash puts it back)
    LDY TouchedObject           ; D7DD
    LDA ObjType,Y               ; D7E0
    AND #$7F                    ; D7E3
    CMP #$1D                    ; D7E5
    BEQ LD7EA                   ; D7E7
    RTS                         ; D7E9
LD7EA:
    LDA #$08                    ; D7EA
    STA ObjFlashTimer,Y         ; D7EC
    LDA ObjBaseFrame,Y          ; D7EF
    CLC                         ; D7F2
    ADC #$02                    ; D7F3
    STA ObjFrame,Y              ; D7F5
    RTS                         ; D7F8
LD7F9:
    RTS                         ; D7F9
UpdateEnemyFire:
; slots 0-20 with a fire mode $0B98, active, not hit, class not 1 or 6: UpdateEnemyFireTimer
    LDA #$00                    ; D7FA
    STA FiringEnemy             ; D7FC
LD7FF:
    LDY FiringEnemy             ; D7FF
    CPY #$15                    ; D802
    BCS LD7F9                   ; D804
    LDA ObjFireMode,Y           ; D806
    CMP #$00                    ; D809
    BEQ LD829                   ; D80B
    LDA ObjActive,Y             ; D80D
    AND #$01                    ; D810
    BEQ LD829                   ; D812
    LDA ObjClass,Y              ; D814
    CMP #$01                    ; D817
    BEQ LD829                   ; D819
    CMP #$06                    ; D81B
    BEQ LD829                   ; D81D
    LDA ObjClass,Y              ; D81F
    AND #$10                    ; D822
    BNE LD829                   ; D824
    JSR UpdateEnemyFireTimer    ; D826
LD829:
    LDY FiringEnemy             ; D829
    INY                         ; D82C
    STY FiringEnemy             ; D82D
    JMP LD7FF                   ; D830
LD833:
    RTS                         ; D833
UpdateEnemyFireTimer:
; counts $0B20 up to $0AF8; then (up to $0B48 shots unless $0B98 bit 3) AimAtPlayer and SpawnEnemyShot
    LDA ObjFireMode,Y           ; D834
    AND #$08                    ; D837
    BNE LD843                   ; D839
    LDA ObjShotsFired,Y         ; D83B
    CMP ObjShotLimit,Y          ; D83E
    BEQ LD833                   ; D841
LD843:
    LDA ObjFireTimer,Y          ; D843
    CMP ObjFireInterval,Y       ; D846
    BEQ LD854                   ; D849
    CLC                         ; D84B
    ADC #$01                    ; D84C
    STA ObjFireTimer,Y          ; D84E
    JMP LD833                   ; D851
LD854:
    LDA #$00                    ; D854
    STA ObjFireTimer,Y          ; D856
    LDA ObjShotsFired,Y         ; D859
    CLC                         ; D85C
    ADC #$01                    ; D85D
    STA ObjShotsFired,Y         ; D85F
    JSR MapBank0ForAim          ; D862
    JSR AimAtPlayer             ; D865
    JSR MapRoundBank            ; D868
    JSR SpawnEnemyShot          ; D86B
    RTS                         ; D86E
AimAtPlayer:
; direction from enemy $0622 to the player -> $0626 (Divide32by16 and the table at $8E28, then the quadrant)
    JSR GetAimDistanceX         ; D86F
    JSR GetAimDistanceY         ; D872
    LDA DistanceX               ; D875
    CMP DistanceY               ; D878
    BEQ LD887                   ; D87B
    JSR SetUpAimDivide          ; D87D
    JSR Divide32by16            ; D880
    JSR GetAimAngle             ; D883
    RTS                         ; D886
LD887:
    LDA #$20                    ; D887
    STA AimAngle                ; D889
    RTS                         ; D88C
GetAimDistanceX:
; |player X - X of enemy $0622| -> $0614, side in $0624
    LDY FiringEnemy             ; D88D
    LDA PlayerX                 ; D890
    CMP ObjX,Y                  ; D893
    BCS LD8A8                   ; D896
    LDA ObjX,Y                  ; D898
    SEC                         ; D89B
    SBC PlayerX                 ; D89C
    STA DistanceX               ; D89F
    LDA #$01                    ; D8A2
    STA SpawnFire               ; D8A4
    RTS                         ; D8A7
LD8A8:
    LDA PlayerX                 ; D8A8
    SEC                         ; D8AB
    SBC ObjX,Y                  ; D8AC
    STA DistanceX               ; D8AF
    LDA #$00                    ; D8B2
    STA SpawnFire               ; D8B4
    RTS                         ; D8B7
GetAimDistanceY:
; |player Y - Y of enemy $0622| -> $0615, side bit in $0624
    LDY FiringEnemy             ; D8B8
    LDA PlayerY                 ; D8BB
    CMP ObjY,Y                  ; D8BE
    BCS LD8CE                   ; D8C1
    LDA ObjY,Y                  ; D8C3
    SEC                         ; D8C6
    SBC PlayerY                 ; D8C7
    STA DistanceY               ; D8CA
    RTS                         ; D8CD
LD8CE:
    LDA PlayerY                 ; D8CE
    SEC                         ; D8D1
    SBC ObjY,Y                  ; D8D2
    STA DistanceY               ; D8D5
    LDA SpawnFire               ; D8D8
    EOR #$03                    ; D8DB
    STA SpawnFire               ; D8DD
    RTS                         ; D8E0
SetUpAimDivide:
; the smaller of $0614/$0615 * 256 / the larger, into the Divide32by16 operands; $0625 = which is larger
    LDA DistanceX               ; D8E1
    CMP DistanceY               ; D8E4
    BCS LD909                   ; D8E7
    LDA #$00                    ; D8E9
    STA AimLarger               ; D8EB
    LDA DistanceX               ; D8EE
    STA DivDividend+1           ; D8F1
    LDA #$00                    ; D8F3
    STA DivDividend             ; D8F5
    STA DivDividend+2           ; D8F7
    STA DivDividend+3           ; D8F9
    LDA DistanceY               ; D8FB
    STA DivDivisor              ; D8FE
    LDA #$00                    ; D900
    STA DivDivisor+1            ; D902
    STA DivRemainder            ; D904
    STA DivRemainder+1          ; D906
    RTS                         ; D908
LD909:
    LDA #$01                    ; D909
    STA AimLarger               ; D90B
    LDA DistanceY               ; D90E
    STA DivDividend+1           ; D911
    LDA #$00                    ; D913
    STA DivDividend             ; D915
    STA DivDividend+2           ; D917
    STA DivDividend+3           ; D919
    LDA DistanceX               ; D91B
    STA DivDivisor              ; D91E
    LDA #$00                    ; D920
    STA DivDivisor+1            ; D922
    STA DivRemainder            ; D924
    STA DivRemainder+1          ; D926
    RTS                         ; D928
GetAimAngle:
; quotient $60 -> angle from the table at $8E28, mirrored and offset by the quadrant $0624 -> $0626
    LDY DivDividend             ; D929
    LDA B040_8E28,Y             ; D92B
    STA AimAngle                ; D92E
    LDA SpawnFire               ; D931
    CMP #$01                    ; D934
    BEQ LD94F                   ; D936
    CMP #$03                    ; D938
    BEQ LD94F                   ; D93A
    LDA AimLarger               ; D93C
    CMP #$00                    ; D93F
    BNE LD95F                   ; D941
    LDA #$40                    ; D943
    SEC                         ; D945
    SBC AimAngle                ; D946
    STA AimAngle                ; D949
    JMP LD95F                   ; D94C
LD94F:
    LDA AimLarger               ; D94F
    CMP #$00                    ; D952
    BEQ LD95F                   ; D954
    LDA #$40                    ; D956
    SEC                         ; D958
    SBC AimAngle                ; D959
    STA AimAngle                ; D95C
LD95F:
    LDA SpawnFire               ; D95F
    CMP #$00                    ; D962
    BEQ LD972                   ; D964
    CMP #$01                    ; D966
    BEQ LD973                   ; D968
    CMP #$02                    ; D96A
    BEQ LD97D                   ; D96C
    CMP #$03                    ; D96E
    BEQ LD987                   ; D970
LD972:
    RTS                         ; D972
LD973:
    LDA AimAngle                ; D973
    CLC                         ; D976
    ADC #$40                    ; D977
    STA AimAngle                ; D979
    RTS                         ; D97C
LD97D:
    LDA AimAngle                ; D97D
    CLC                         ; D980
    ADC #$80                    ; D981
    STA AimAngle                ; D983
    RTS                         ; D986
LD987:
    LDA AimAngle                ; D987
    CLC                         ; D98A
    ADC #$C0                    ; D98B
    STA AimAngle                ; D98D
    RTS                         ; D990
MapBank0ForAim:
; $32 = 0 and SetBank8000, for UpdateEnemyFireTimer
    LDA #$00                    ; D991
    STA Bank8000Copy            ; D993
    JMP SetBank8000             ; D995
LD998:
    RTS                         ; D998
SpawnEnemyShot:
; first free slot 0-20: InitEnemyShot
    LDA #$00                    ; D999
    STA EnemyShotSlot           ; D99B
LD99E:
    LDY EnemyShotSlot           ; D99E
    CPY #$15                    ; D9A1
    BCS LD998                   ; D9A3
    LDA ObjActive,Y             ; D9A5
    AND #$01                    ; D9A8
    BNE LD9B0                   ; D9AA
    JSR InitEnemyShot           ; D9AC
    RTS                         ; D9AF
LD9B0:
    LDY EnemyShotSlot           ; D9B0
    INY                         ; D9B3
    STY EnemyShotSlot           ; D9B4
    JMP LD99E                   ; D9B7
InitEnemyShot:
; type $1C, frame $28, class 1, direction $0626, at the X/Y of enemy $0622
    LDY EnemyShotSlot           ; D9BA
    LDA LDA06                   ; D9BD
    STA ObjActive,Y             ; D9C0
    LDA LDA07                   ; D9C3
    STA ObjFrame,Y              ; D9C6
    LDA LDA08                   ; D9C9
    STA ObjState,Y              ; D9CC
    LDA LDA09                   ; D9CF
    STA ObjType,Y               ; D9D2
    LDA LDA0A                   ; D9D5
    STA ObjTimerReload,Y        ; D9D8
    LDA LDA0B                   ; D9DB
    STA ObjSpeed,Y              ; D9DE
    LDA LDA0C                   ; D9E1
    STA ObjClass,Y              ; D9E4
    LDA AimAngle                ; D9E7
    STA ObjDirection,Y          ; D9EA
    LDY FiringEnemy             ; D9ED
    LDA ObjX,Y                  ; D9F0
    LDY EnemyShotSlot           ; D9F3
    STA ObjX,Y                  ; D9F6
    LDY FiringEnemy             ; D9F9
    LDA ObjY,Y                  ; D9FC
    LDY EnemyShotSlot           ; D9FF
    STA ObjY,Y                  ; DA02
    RTS                         ; DA05
LDA06:
; data region $0BDA06-$0BDA06 (table): bank 05E $DA06: byte 0 of the 7-byte parameter block $DA06-$DA0C ($01) placed after the code of InitEnemyShot $D9BA, which reads it with an absolute address: LDA $DA06 at $D9BD, followed by STA ObjActive,Y (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $01
LDA07:
    .byte $28
LDA08:
    .byte $00
LDA09:
    .byte $1C
LDA0A:
    .byte $F0
LDA0B:
    .byte $01
LDA0C:
    .byte $01
; data region $0BDA0D-$0BDA0D (unused): $03 after the table LDA0C: the only reader is LDA $DA0C at $D9E1 (no index), so $DA0D is never read; no operand or word gives $DA0D
    .byte $03
LDA0E:
    RTS                         ; DA0E
CheckShotHits:
; on frames with $0635 bit 0 clear: for player shots in slots 25-39, FindObjectHitByShot then HandleShotHit
    LDA FrameParity             ; DA0F
    AND #$01                    ; DA12
    BNE LDA0E                   ; DA14
    LDA #$00                    ; DA16
    STA OverlapFound            ; DA18
    LDA #$19                    ; DA1B
    STA ShotSlot                ; DA1D
LDA20:
    LDY ShotSlot                ; DA20
    CPY #$28                    ; DA23
    BEQ LDA0E                   ; DA25
    LDA ObjActive,Y             ; DA27
    AND #$01                    ; DA2A
    BEQ LDA3B                   ; DA2C
    JSR FindObjectHitByShot     ; DA2E
    LDA OverlapFound            ; DA31
    CMP #$01                    ; DA34
    BNE LDA3B                   ; DA36
    JSR HandleShotHit           ; DA38
LDA3B:
    LDY ShotSlot                ; DA3B
    INY                         ; DA3E
    STY ShotSlot                ; DA3F
    JMP LDA20                   ; DA42
LDA45:
    RTS                         ; DA45
FindObjectHitByShot:
; slots 0-20 with $0C88 = 1 and not hit: CheckShotOverlap until $061F = 1
    LDY #$00                    ; DA46
    STY TouchedObject           ; DA48
LDA4B:
    LDY TouchedObject           ; DA4B
    CPY #$15                    ; DA4E
    BCS LDA45                   ; DA50
    LDA ObjShootable,Y          ; DA52
    CMP #$01                    ; DA55
    BNE LDA6A                   ; DA57
    LDA ObjClass,Y              ; DA59
    AND #$10                    ; DA5C
    BNE LDA6A                   ; DA5E
    JSR CheckShotOverlap        ; DA60
    LDA OverlapFound            ; DA63
    CMP #$01                    ; DA66
    BEQ LDA45                   ; DA68
LDA6A:
    LDY TouchedObject           ; DA6A
    INY                         ; DA6D
    STY TouchedObject           ; DA6E
    JMP LDA4B                   ; DA71
CheckShotOverlap:
; $061F = 1 when |dY| and |dX| between shot $0620 and object $0609 are below the sum of their sizes $0AA8
    JSR GetShotDistanceY        ; DA74
    LDY TouchedObject           ; DA77
    LDA ObjSize,Y               ; DA7A
    LDY ShotSlot                ; DA7D
    CLC                         ; DA80
    ADC ObjSize,Y               ; DA81
    CMP DistanceY               ; DA84
    BCC LDA96                   ; DA87
    PHA                         ; DA89
    JSR GetShotDistanceX        ; DA8A
    PLA                         ; DA8D
    CMP DistanceX               ; DA8E
    BCC LDA96                   ; DA91
    JMP LDA9C                   ; DA93
LDA96:
    LDA #$00                    ; DA96
    STA OverlapFound            ; DA98
    RTS                         ; DA9B
LDA9C:
    LDA #$01                    ; DA9C
    STA OverlapFound            ; DA9E
    RTS                         ; DAA1
GetShotDistanceX:
; |X of shot $0620 - X of object $0609| -> $0614
    LDY ShotSlot                ; DAA2
    LDA ObjX,Y                  ; DAA5
    LDY TouchedObject           ; DAA8
    CMP ObjX,Y                  ; DAAB
    BCS LDAC1                   ; DAAE
    LDY TouchedObject           ; DAB0
    LDA ObjX,Y                  ; DAB3
    LDY ShotSlot                ; DAB6
    SEC                         ; DAB9
    SBC ObjX,Y                  ; DABA
    STA DistanceX               ; DABD
    RTS                         ; DAC0
LDAC1:
    LDY ShotSlot                ; DAC1
    LDA ObjX,Y                  ; DAC4
    LDY TouchedObject           ; DAC7
    SEC                         ; DACA
    SBC ObjX,Y                  ; DACB
    STA DistanceX               ; DACE
    RTS                         ; DAD1
GetShotDistanceY:
; |Y of shot $0620 - Y of object $0609| -> $0615
    LDY ShotSlot                ; DAD2
    LDA ObjY,Y                  ; DAD5
    LDY TouchedObject           ; DAD8
    CMP ObjY,Y                  ; DADB
    BCS LDAF1                   ; DADE
    LDY TouchedObject           ; DAE0
    LDA ObjY,Y                  ; DAE3
    LDY ShotSlot                ; DAE6
    SEC                         ; DAE9
    SBC ObjY,Y                  ; DAEA
    STA DistanceY               ; DAED
    RTS                         ; DAF0
LDAF1:
    LDY ShotSlot                ; DAF1
    LDA ObjY,Y                  ; DAF4
    LDY TouchedObject           ; DAF7
    SEC                         ; DAFA
    SBC ObjY,Y                  ; DAFB
    STA DistanceY               ; DAFE
    RTS                         ; DB01
HandleShotHit:
; class 0 objects: shot removed (ReleaseShotCount, FreeObjectSlot), DamageObject; when destroyed DestroyObject and AddEnemyScore
    LDY TouchedObject           ; DB02
    LDA ObjClass,Y              ; DB05
    CMP #$00                    ; DB08
    BEQ LDB0D                   ; DB0A
    RTS                         ; DB0C
LDB0D:
    LDY ShotSlot                ; DB0D
    JSR ReleaseShotCount        ; DB10
    JSR FreeObjectSlot          ; DB13
    LDY TouchedObject           ; DB16
    JSR DamageObject            ; DB19
    LDA ObjDestroyed,Y          ; DB1C
    CMP #$01                    ; DB1F
    BEQ LDB27                   ; DB21
    JSR FlashDamagedObject      ; DB23
    RTS                         ; DB26
LDB27:
    JSR DestroyObject           ; DB27
    JSR AddEnemyScore           ; DB2A
    RTS                         ; DB2D
; data region $0BDB2E-$0BDB2E (unused): bank 05E $DB2E: a lone RTS between the RTS at $DB2D that ends the destroy-and-score tail ($DB27 JSR DestroyObject / JSR AddEnemyScore / RTS) and the RTS at $DB2F that the BCS at $DB3F of the next routine branches back to; no JSR/JMP operand, branch, table word or lo/hi immediate pair in banks 040-05F gives $DB2E, so nothing runs it; its CPU-read flag alone is the discarded read after the RTS at $DB2D
    .byte $60
LDB2F:
    RTS                         ; DB2F
CheckBombHits:
; slots 22-23 with class 5: FindGroundObjectHitByBomb
    LDA #$00                    ; DB30
    STA OverlapFound            ; DB32
    LDY #$16                    ; DB35
    STY ShotSlot                ; DB37
LDB3A:
    LDY ShotSlot                ; DB3A
    CPY #$18                    ; DB3D
    BCS LDB2F                   ; DB3F
    LDA ObjActive,Y             ; DB41
    AND #$01                    ; DB44
    BEQ LDB63                   ; DB46
    LDA ObjClass,Y              ; DB48
    AND #$10                    ; DB4B
    BNE LDB63                   ; DB4D
    LDA ObjClass,Y              ; DB4F
    CMP #$05                    ; DB52
    BNE LDB63                   ; DB54
    JSR FindGroundObjectHitByBomb; DB56
    LDA OverlapFound            ; DB59
    CMP #$01                    ; DB5C
    BNE LDB63                   ; DB5E
    JSR HandleBombHit           ; DB60
LDB63:
    LDY ShotSlot                ; DB63
    INY                         ; DB66
    STY ShotSlot                ; DB67
    JMP LDB3A                   ; DB6A
LDB6D:
    RTS                         ; DB6D
FindGroundObjectHitByBomb:
; slots 0-20 of class 2 not yet hit: CheckBombOverlap until $061F = 1
    LDY #$00                    ; DB6E
    STY TouchedObject           ; DB70
LDB73:
    LDY TouchedObject           ; DB73
    CPY #$15                    ; DB76
    BCS LDB6D                   ; DB78
    LDA ObjClass,Y              ; DB7A
    AND #$10                    ; DB7D
    BNE LDB92                   ; DB7F
    LDA ObjClass,Y              ; DB81
    CMP #$02                    ; DB84
    BNE LDB92                   ; DB86
    JSR CheckBombOverlap        ; DB88
    LDA OverlapFound            ; DB8B
    CMP #$01                    ; DB8E
    BEQ LDB6D                   ; DB90
LDB92:
    LDY TouchedObject           ; DB92
    INY                         ; DB95
    STY TouchedObject           ; DB96
    JMP LDB73                   ; DB99
CheckBombOverlap:
; $061F = 1 when |dY| between bomb $0620 and object $0609 is below the bomb's size $0AA8 added to itself
    JSR GetShotDistanceY        ; DB9C
    LDY ShotSlot                ; DB9F
    LDA ObjSize,Y               ; DBA2
    CLC                         ; DBA5
    ADC ObjSize,Y               ; DBA6
    CMP DistanceY               ; DBA9
    BCC LDBBB                   ; DBAC
    PHA                         ; DBAE
    JSR GetShotDistanceX        ; DBAF
    PLA                         ; DBB2
    CMP DistanceX               ; DBB3
    BCC LDBBB                   ; DBB6
    JMP LDBC1                   ; DBB8
LDBBB:
    LDA #$00                    ; DBBB
    STA OverlapFound            ; DBBD
    RTS                         ; DBC0
LDBC1:
    LDA #$01                    ; DBC1
    STA OverlapFound            ; DBC3
    RTS                         ; DBC6
HandleBombHit:
; class 2 object $0609: bomb $0620 freed, $065A/$065B = 0, DamageObject; when destroyed DestroyObject and AddEnemyScore
    LDY TouchedObject           ; DBC7
    LDA ObjClass,Y              ; DBCA
    CMP #$02                    ; DBCD
    BEQ LDBD2                   ; DBCF
    RTS                         ; DBD1
LDBD2:
    LDY ShotSlot                ; DBD2
    JSR FreeObjectSlot          ; DBD5
    LDA #$00                    ; DBD8
    STA BombSlots               ; DBDA
    STA BombSlots+1             ; DBDD
    LDY TouchedObject           ; DBE0
    JSR DamageObject            ; DBE3
    LDA ObjDestroyed,Y          ; DBE6
    CMP #$01                    ; DBE9
    BEQ LDBEE                   ; DBEB
    RTS                         ; DBED
LDBEE:
    JSR DestroyObject           ; DBEE
    JSR AddEnemyScore           ; DBF1
    RTS                         ; DBF4
LDBF5:
    RTS                         ; DBF5
InitStatusBarSprites:
; copies the 4-byte sprite entries at $DC29 into $0700 up to the $FF end mark
    LDY #$00                    ; DBF6
LDBF8:
    LDA LDC29,Y                 ; DBF8
    CMP #$FF                    ; DBFB
    BEQ LDBF5                   ; DBFD
    STA StatusBarSprites,Y      ; DBFF
    INY                         ; DC02
    JMP LDBF8                   ; DC03
DrawStatusBar:
; BuildStatusBarDigits, then DrawStatusBarFrame
    JSR BuildStatusBarDigits    ; DC06
    JSR DrawStatusBarFrame      ; DC09
    RTS                         ; DC0C
DrawStatusBarFrame:
; metasprite $29 at X $10, Y $D0
    JSR ResetBank8000           ; DC0D
    LDA #$10                    ; DC10
    STA MetaspriteX             ; DC12
    LDA #$D0                    ; DC14
    STA MetaspriteY             ; DC16
    LDA #$00                    ; DC18
    STA MetaspriteX+1           ; DC1A
    STA MetaspriteY+1           ; DC1C
    LDA #$29                    ; DC1E
    STA MetaspriteNumber        ; DC20
    JSR DrawMetasprite          ; DC22
    JSR MapRoundBank            ; DC25
    RTS                         ; DC28
LDC29:
; data region $0BDC29-$0BDC29 (sprite): bank 05E $DC29: first byte (Y position $08) of the status bar sprite data $DC29-$DC4E (nine 4-byte Y/tile/attribute/X entries, one more byte $80 and the $FF end mark), read by LDA $DC29,Y at $DBF8 in InitStatusBarSprites $DBF6, which starts with LDY #$00 and copies to $0700 until the $FF; a traced run of Earth'sstarfighter reads it there with Y = 0
    .byte $08,$0F,$18,$00,$08,$0D,$18,$08,$08,$0F,$18,$18,$08,$0F,$18,$20
    .byte $08,$0F,$18,$28,$08,$0F,$18,$30,$08,$0F,$18,$38,$10,$0E,$18,$00
    .byte $10,$0F,$18,$08,$80,$FF
AddEnemyScore:
; 50 points to the current player's score ($0404/$0405 or $0406/$0407) and AddFiftyPoints
    LDA CurrentPlayer           ; DC4F
    CMP #$01                    ; DC52
    BEQ LDC59                   ; DC54
    JMP LDC6E                   ; DC56
LDC59:
    LDA PlayerScores            ; DC59
    CLC                         ; DC5C
    ADC #$32                    ; DC5D
    STA PlayerScores            ; DC5F
    LDA PlayerScores+1          ; DC62
    ADC #$00                    ; DC65
    STA PlayerScores+1          ; DC67
    JSR AddFiftyPoints          ; DC6A
    RTS                         ; DC6D
LDC6E:
    LDA PlayerScores+2          ; DC6E
    CLC                         ; DC71
    ADC #$32                    ; DC72
    STA PlayerScores+2          ; DC74
    LDA PlayerScores+3          ; DC77
    ADC #$00                    ; DC7A
    STA PlayerScores+3          ; DC7C
    JSR AddFiftyPoints          ; DC7F
    RTS                         ; DC82
AddLife:
; current player's lives $0402/$0403 + 1, at most 9 (item kind 2 in HandlePlayerContact)
    LDA CurrentPlayer           ; DC83
    CMP #$01                    ; DC86
    BEQ LDC8D                   ; DC88
    JMP LDC9C                   ; DC8A
LDC8D:
    LDA Lives                   ; DC8D
    CMP #$09                    ; DC90
    BEQ LDC9B                   ; DC92
    CLC                         ; DC94
    ADC #$01                    ; DC95
    STA Lives                   ; DC97
    RTS                         ; DC9A
LDC9B:
    RTS                         ; DC9B
LDC9C:
    LDA Lives+1                 ; DC9C
    CMP #$09                    ; DC9F
    BEQ LDCAA                   ; DCA1
    CLC                         ; DCA3
    ADC #$01                    ; DCA4
    STA Lives+1                 ; DCA6
    RTS                         ; DCA9
LDCAA:
    RTS                         ; DCAA
LoseLife:
; current player's lives $0402/$0403 minus 1; at zero: game over ($062E, timer $0100), or in a two-player game player 1's game-over message ($0632)
    LDA CurrentPlayer           ; DCAB
    CMP #$01                    ; DCAE
    BEQ LDCB5                   ; DCB0
    JMP LDCF5                   ; DCB2
LDCB5:
    LDA Lives                   ; DCB5
    SEC                         ; DCB8
    SBC #$01                    ; DCB9
    STA Lives                   ; DCBB
    CMP #$00                    ; DCBE
    BEQ LDCD5                   ; DCC0
    RTS                         ; DCC2
LDCC3:
    LDA #$01                    ; DCC3
    STA GameOver                ; DCC5
    LDA LDD15                   ; DCC8
    STA GameOverTimer           ; DCCB
    LDA LDD16                   ; DCCE
    STA GameOverTimer+1         ; DCD1
    RTS                         ; DCD4
LDCD5:
    LDA PlayerCount             ; DCD5
    CMP #$01                    ; DCD8
    BEQ LDCC3                   ; DCDA
    LDA #$01                    ; DCDC
    STA PauseLocked             ; DCDE
    LDA #$01                    ; DCE1
    STA Player1Over             ; DCE3
    LDA LDCF3                   ; DCE6
    STA Player1OverTimer        ; DCE9
    LDA LDCF4                   ; DCEC
    STA Player1OverTimer+1      ; DCEF
    RTS                         ; DCF2
LDCF3:
; data region $0BDCF3-$0BDCF3 (table): bank 05E $DCF3: byte 0 of the 2-byte parameter block $DCF3-$DCF4 ($00) placed after the code of the routine at $DCD5, which reads it with an absolute address: LDA $DCF3 at $DCE6, followed by STA Player1OverTimer (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LDCF4:
    .byte $01
LDCF5:
    LDA Lives+1                 ; DCF5
    SEC                         ; DCF8
    SBC #$01                    ; DCF9
    STA Lives+1                 ; DCFB
    CMP #$00                    ; DCFE
    BEQ LDD03                   ; DD00
    RTS                         ; DD02
LDD03:
    LDA #$01                    ; DD03
    STA GameOver                ; DD05
    LDA LDD15                   ; DD08
    STA GameOverTimer           ; DD0B
    LDA LDD16                   ; DD0E
    STA GameOverTimer+1         ; DD11
    RTS                         ; DD14
LDD15:
; data region $0BDD15-$0BDD15 (table): bank 05E $DD15: byte 0 of the 2-byte parameter block $DD15-$DD16 ($00) placed after the code of the routine at $DCC3 and the routine at $DD03, which reads it with an absolute address: LDA $DD15 at $DCC8, followed by STA GameOverTimer (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there); LDA $DD15 at $DD08, followed by STA GameOverTimer (the instruction runs in recordings; a traced run of Earth'sstarfighter reads the byte there)
    .byte $00
LDD16:
    .byte $01
LDD17:
    RTS                         ; DD17
UpdateGameOver:
; while $062E is set: metasprite $35 at $80/$70 for $062F/$0630 frames; then stops the sound and runs scene 3 (top scores)
    LDA GameOver                ; DD18
    BEQ LDD17                   ; DD1B
    LDA GameOverTimer           ; DD1D
    ORA GameOverTimer+1         ; DD20
    BEQ LDD4C                   ; DD23
    LDA GameOverTimer           ; DD25
    SEC                         ; DD28
    SBC #$01                    ; DD29
    STA GameOverTimer           ; DD2B
    LDA GameOverTimer+1         ; DD2E
    SBC #$00                    ; DD31
    STA GameOverTimer+1         ; DD33
    JSR ResetBank8000           ; DD36
    LDA #$80                    ; DD39
    STA MetaspriteX             ; DD3B
    LDA #$70                    ; DD3D
    STA MetaspriteY             ; DD3F
    LDA #$35                    ; DD41
    STA MetaspriteNumber        ; DD43
    JSR DrawMetasprite          ; DD45
    JSR MapRoundBank            ; DD48
    RTS                         ; DD4B
LDD4C:
    LDA #$FE                    ; DD4C
    STA SndRequest              ; DD4E
    JSR UpdateSound             ; DD51
    LDA #$03                    ; DD54
    STA SceneNumber             ; DD56
    JSR ClearPaletteToBlack     ; DD58
    JMP RunScene                ; DD5B
LDD5E:
    RTS                         ; DD5E
UpdateRoundClear:
; while $062B is set: waits $062C/$062D frames, then the next round $0601 from the table at $DE26 and restarts Main
    LDA RoundClear              ; DD5F
    CMP #$00                    ; DD62
    BEQ LDD5E                   ; DD64
    LDA RoundClearTimer         ; DD66
    ORA RoundClearTimer+1       ; DD69
    BEQ LDD80                   ; DD6C
    LDA RoundClearTimer         ; DD6E
    SEC                         ; DD71
    SBC #$01                    ; DD72
    STA RoundClearTimer         ; DD74
    LDA RoundClearTimer+1       ; DD77
    SBC #$00                    ; DD7A
    STA RoundClearTimer+1       ; DD7C
    RTS                         ; DD7F
LDD80:
    LDY Round                   ; DD80
    LDA LDE26,Y                 ; DD83
    STA Round                   ; DD86
    LDA Round                   ; DD89
    CMP #$00                    ; DD8C
    BEQ LDDBA                   ; DD8E
    LDY Round                   ; DD90
    LDA LDE22,Y                 ; DD93
    STA RoundNumber             ; DD96
    LDA #$00                    ; DD98
    STA RoundClear              ; DD9A
    LDA #$FE                    ; DD9D
    STA SndRequest              ; DD9F
    JSR UpdateSound             ; DDA2
    LDA #$00                    ; DDA5
    STA FrameReady              ; DDA7
    LDX #$FF                    ; DDA9
    TXS                         ; DDAB
    LDA #$08                    ; DDAC
    STA PpuCtrlCopy             ; DDAE
    STA PPUCTRL                 ; DDB1
    JSR ClearPaletteToBlack     ; DDB4
    JMP Main                    ; DDB7
LDDBA:
    LDA PlayerCount             ; DDBA
    CMP #$01                    ; DDBD
    BNE LDDC4                   ; DDBF
    JMP LDE0B                   ; DDC1
LDDC4:
    LDA CurrentPlayer           ; DDC4
    CMP #$02                    ; DDC7
    BNE LDDCE                   ; DDC9
    JMP LDE0B                   ; DDCB
LDDCE:
    LDA #$02                    ; DDCE
    STA CurrentPlayer           ; DDD0
    LDA #$00                    ; DDD3
    STA PlayerMetasprite        ; DDD5
    LDA #$03                    ; DDD8
    STA PlayerSpeed             ; DDDA
    LDA #$00                    ; DDDD
    STA ShotPower               ; DDDF
    LDA #$00                    ; DDE2
    STA Round                   ; DDE4
    STA RoundNumber             ; DDE7
    LDA #$00                    ; DDE9
    STA RoundClear              ; DDEB
    LDA #$FE                    ; DDEE
    STA SndRequest              ; DDF0
    JSR UpdateSound             ; DDF3
    LDA #$00                    ; DDF6
    STA FrameReady              ; DDF8
    LDX #$FF                    ; DDFA
    TXS                         ; DDFC
    LDA #$08                    ; DDFD
    STA PpuCtrlCopy             ; DDFF
    STA PPUCTRL                 ; DE02
    JSR ClearPaletteToBlack     ; DE05
    JMP Main                    ; DE08
LDE0B:
    LDA #$00                    ; DE0B
    STA RoundClear              ; DE0D
    LDA #$FE                    ; DE10
    STA SndRequest              ; DE12
    JSR UpdateSound             ; DE15
    LDA #$03                    ; DE18
    STA SceneNumber             ; DE1A
    JSR ClearPaletteToBlack     ; DE1C
    JMP RunScene                ; DE1F
LDE22:
; data region $0BDE22-$0BDE22 (unused): entry 0 of the table LDE22: it is read with Y = Round after the BEQ at $DD8E skips round 0, so only entries 1-3 are read
    .byte $00,$01,$02,$03
LDE26:
    .byte $01,$02,$03,$00
SetBank8000:
    STA VT_PRG_8000             ; DE2A
    RTS                         ; DE2D
MapBank0At8000:
    LDA #$00                    ; DE2E
    STA Bank8000Copy            ; DE30
    STA VT_PRG_8000             ; DE32
    RTS                         ; DE35
MapSceneBank:
    LDA SceneBank               ; DE36
    STA Bank8000Copy            ; DE38
    STA VT_PRG_8000             ; DE3A
    RTS                         ; DE3D
RunScene:
    LDA PpuCtrlCopy             ; DE3E
    AND #$7F                    ; DE41
    STA PPUCTRL                 ; DE43
    LDA #$00                    ; DE46
    STA PPUMASK                 ; DE48
    LDA PPUSTATUS               ; DE4B
    LDA ScrollXPos              ; DE4E
    STA SavedScrollX            ; DE50
    LDA ScrollYPos              ; DE52
    STA SavedScrollY            ; DE54
    LDA SceneValue58            ; DE56
    STA Saved58                 ; DE58
    LDA SceneValue5A            ; DE5A
    STA Saved5A                 ; DE5C
    JSR MapBank0At8000          ; DE5E
    LDA SceneNumber             ; DE61
    TAY                         ; DE63
    LDA B040_8F29,Y             ; DE64
    STA SceneBank               ; DE67
    JSR LoadScenePalette        ; DE69
    JSR DrawSceneScreens        ; DE6C
    JSR LoadSceneChrBanks       ; DE6F
    JSR MapBank0At8000          ; DE72
    LDA SceneNumber             ; DE75
    ASL A                       ; DE77
    TAY                         ; DE78
    LDA #$DE                    ; DE79
    PHA                         ; DE7B
    LDA #$8F                    ; DE7C
    PHA                         ; DE7E
    LDA B040_8F2D,Y             ; DE7F
    STA $00                     ; DE82
    LDA B040_8F2D+1,Y           ; DE84
    STA $01                     ; DE87
    JSR MapSceneBank            ; DE89
    JMP ($0000)                 ; DE8C
    .byte $EA
    JSR UploadPaletteNow        ; DE90
    JSR MapBank0At8000          ; DE93
    LDA SceneNumber             ; DE96
    ASL A                       ; DE98
    TAY                         ; DE99
    LDA #$DE                    ; DE9A
    PHA                         ; DE9C
    LDA #$B0                    ; DE9D
    PHA                         ; DE9F
    LDA B040_8F35,Y             ; DEA0
    STA $00                     ; DEA3
    LDA B040_8F35+1,Y           ; DEA5
    STA $01                     ; DEA8
    JSR MapSceneBank            ; DEAA
    JMP ($0000)                 ; DEAD
    .byte $EA
    JSR ClearPaletteToBlack     ; DEB1
    LDA SavedScrollX            ; DEB4
    STA ScrollXPos              ; DEB6
    LDA SavedScrollY            ; DEB8
    STA ScrollYPos              ; DEBA
    LDA Saved58                 ; DEBC
    STA SceneValue58            ; DEBE
    LDA Saved5A                 ; DEC0
    STA SceneValue5A            ; DEC2
    RTS                         ; DEC4
LoadScenePalette:
    LDA SceneNumber             ; DEC5
    ASL A                       ; DEC7
    TAY                         ; DEC8
    LDA B040_8F4D,Y             ; DEC9
    STA $0A                     ; DECC
    LDA B040_8F4D+1,Y           ; DECE
    STA $0B                     ; DED1
    JSR MapSceneBank            ; DED3
LoadPaletteData:
; palette at ($0A) into the buffer $0300/$0380 (SetBackdropColour, CopyPaletteFirstHalf, CopyPaletteSecondHalf)
    LDA #$00                    ; DED6
    STA $0C                     ; DED8
    LDA #$03                    ; DEDA
    STA $0D                     ; DEDC
    JSR SetBackdropColour       ; DEDE
    JSR CopyPaletteFirstHalf    ; DEE1
    JSR CopyPaletteSecondHalf   ; DEE4
    RTS                         ; DEE7
SetBackdropColour:
; first two bytes of ($0A) -> entries $00 and $10 of the palette buffer (low $0300, high $0380)
    LDY #$00                    ; DEE8
    LDA ($0A),Y                 ; DEEA
    STA ($0C),Y                 ; DEEC
    LDY #$10                    ; DEEE
    STA ($0C),Y                 ; DEF0
    LDY #$01                    ; DEF2
    LDA ($0A),Y                 ; DEF4
    LDY #$80                    ; DEF6
    STA ($0C),Y                 ; DEF8
    LDY #$90                    ; DEFA
    STA ($0C),Y                 ; DEFC
    RTS                         ; DEFE
CopyPaletteFirstHalf:
; palette data bytes $02-$81 -> entries $01-$0F, $20-$2F, $40-$4F, $60-$6F
    LDX #$01                    ; DEFF
    LDA #$02                    ; DF01
    STA $0E                     ; DF03
    LDA #$01                    ; DF05
    STA $0F                     ; DF07
    JSR CopyPaletteRow          ; DF09
    LDX #$00                    ; DF0C
    LDA #$20                    ; DF0E
    STA $0F                     ; DF10
    JSR CopyPaletteRow          ; DF12
    LDX #$00                    ; DF15
    LDA #$40                    ; DF17
    STA $0F                     ; DF19
    JSR CopyPaletteRow          ; DF1B
    LDX #$00                    ; DF1E
    LDA #$60                    ; DF20
    STA $0F                     ; DF22
    JSR CopyPaletteRow          ; DF24
    RTS                         ; DF27
CopyPaletteSecondHalf:
; palette data bytes $82-$101 -> entries $11-$1F, $30-$3F, $50-$5F, $70-$7F
    LDX #$01                    ; DF28
    LDA #$82                    ; DF2A
    STA $0E                     ; DF2C
    LDA #$11                    ; DF2E
    STA $0F                     ; DF30
    JSR CopyPaletteRow          ; DF32
    LDX #$00                    ; DF35
    LDA #$30                    ; DF37
    STA $0F                     ; DF39
    JSR CopyPaletteRow          ; DF3B
    LDX #$00                    ; DF3E
    LDA #$50                    ; DF40
    STA $0F                     ; DF42
    JSR CopyPaletteRow          ; DF44
    LDX #$00                    ; DF47
    LDA #$70                    ; DF49
    STA $0F                     ; DF4B
    JSR CopyPaletteRow          ; DF4D
    RTS                         ; DF50
CopyPaletteRow:
; CopyPaletteEntry for X up to 15
    JSR CopyPaletteEntry        ; DF51
    INX                         ; DF54
    CPX #$10                    ; DF55
    BNE CopyPaletteRow          ; DF57
    RTS                         ; DF59
CopyPaletteEntry:
; two bytes from ($0A)+$0E -> ($0C)+$0F and ($0C)+$0F+$80
    TXA                         ; DF5A
    PHA                         ; DF5B
    LDY $0E                     ; DF5C
    LDA ($0A),Y                 ; DF5E
    LDY $0F                     ; DF60
    STA ($0C),Y                 ; DF62
    INC $0E                     ; DF64
    LDY $0E                     ; DF66
    LDA ($0A),Y                 ; DF68
    TAX                         ; DF6A
    LDA $0F                     ; DF6B
    CLC                         ; DF6D
    ADC #$80                    ; DF6E
    TAY                         ; DF70
    TXA                         ; DF71
    STA ($0C),Y                 ; DF72
    INC $0E                     ; DF74
    INC $0F                     ; DF76
    PLA                         ; DF78
    TAX                         ; DF79
    RTS                         ; DF7A
DrawSceneScreens:
; scene $30: list from the table at $8F3D -> DrawVramBlockList
    JSR MapBank0At8000          ; DF7B
    LDA SceneNumber             ; DF7E
    ASL A                       ; DF80
    TAY                         ; DF81
    LDA B040_8F3D,Y             ; DF82
    STA $06                     ; DF85
    LDA B040_8F3D+1,Y           ; DF87
    STA $07                     ; DF8A
    JSR MapSceneBank            ; DF8C
    JSR DrawVramBlockList       ; DF8F
    RTS                         ; DF92
LoadSceneChrBanks:
; scene $30: list from the table at $8F45 -> LoadChrBankList
    JSR MapBank0At8000          ; DF93
    LDA SceneNumber             ; DF96
    ASL A                       ; DF98
    TAY                         ; DF99
    LDA B040_8F45,Y             ; DF9A
    STA $06                     ; DF9D
    LDA B040_8F45+1,Y           ; DF9F
    STA $07                     ; DFA2
    JSR MapSceneBank            ; DFA4
    JSR LoadChrBankList         ; DFA7
    RTS                         ; DFAA
; data region $0BDFAB-$0BDFAB (unused): bank 05E $DFAB: first byte of the $00 fill that runs from the RTS at $DFAA (end of LoadSceneChrBanks $DF93) to the end of the bank (the other 84 bytes are the region at $0BDFAC); no instruction operand, table word or lo/hi immediate pair in banks 040-05F gives $DFAB; that it is assembler fill is inferred from the unbroken run of $00; its CPU-read flag alone is the discarded read after the RTS at $DFAA
    .byte $00
; data region $0BDFAC-$0BDFFF (other): 84 bytes of $00 fill to the end of bank 05E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
