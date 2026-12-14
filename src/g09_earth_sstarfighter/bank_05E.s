; Earth'sstarfighter -- bank $05E, file $0BC000-$0BDFFF, CPU $C000-$DFFF
; code 6873 bytes, CPU data 776, graphics 0, untouched 726
.segment "BANK_05E"

LoadRoundPointers:
; InitRoundVariables, bank 0; by round $80: bank $83 (table $8F55) and the map, metatile, CHR-list and palette pointers $90-$99 (tables $8F59-$8F7A)
    JSR InitRoundVariables      ; C000
    JSR MapBank0At8000Direct    ; C003
    LDX $80                     ; C006
    LDA $8F55,X                 ; C008
    STA $83                     ; C00B
    LDA $80                     ; C00D
    ASL A                       ; C00F
    TAY                         ; C010
    LDA $8F59,Y                 ; C011
    STA $90                     ; C014
    LDA $8F5A,Y                 ; C016
    STA $91                     ; C019
    LDA $8F61,Y                 ; C01B
    STA $92                     ; C01E
    LDA $8F62,Y                 ; C020
    STA $93                     ; C023
    LDA $8F69,Y                 ; C025
    STA $94                     ; C028
    LDA $8F6A,Y                 ; C02A
    STA $95                     ; C02D
    LDA $8F71,Y                 ; C02F
    STA $96                     ; C032
    LDA $8F72,Y                 ; C034
    STA $97                     ; C037
    LDA $8F79,Y                 ; C039
    STA $98                     ; C03C
    LDA $8F7A,Y                 ; C03E
    STA $99                     ; C041
    RTS                         ; C043
InitRoundScreen:
; MapRoundBank, ReadMapSize, LoadRoundPalette, DrawInitialMapScreen, LoadRoundChrBanks; $0500 = 4
    JSR MapRoundBank            ; C044
    JSR ReadMapSize             ; C047
    JSR LoadRoundPalette        ; C04A
    JSR DrawInitialMapScreen    ; C04D
    JSR LoadRoundChrBanks       ; C050
    LDA #$04                    ; C053
    STA $0500                   ; C055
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
    LDA $0635                   ; C071
    EOR #$01                    ; C074
    STA $0635                   ; C076
    JSR UpdateRoundClear        ; C079
    JSR CheckMapScroll          ; C07C
    RTS                         ; C07F
JumpIndirect06:
    JMP ($0006)                 ; C080
ResetBank8000:
    LDA #$00                    ; C083
    STA $32                     ; C085
    JSR SetBank8000             ; C087
    RTS                         ; C08A
NumberToDigits:
    LDA #$10                    ; C08B
    STA $64                     ; C08D
    LDA #$27                    ; C08F
    STA $65                     ; C091
    JSR Divide32by16            ; C093
    LDA $60                     ; C096
    STA $6F                     ; C098
    JSR RemainderToDividend     ; C09A
    LDA #$E8                    ; C09D
    STA $64                     ; C09F
    LDA #$03                    ; C0A1
    STA $65                     ; C0A3
    JSR Divide32by16            ; C0A5
    LDA $60                     ; C0A8
    STA $6E                     ; C0AA
    JSR RemainderToDividend     ; C0AC
    LDA #$64                    ; C0AF
    STA $64                     ; C0B1
    LDA #$00                    ; C0B3
    STA $65                     ; C0B5
    JSR Divide32by16            ; C0B7
    LDA $60                     ; C0BA
    STA $6D                     ; C0BC
    JSR RemainderToDividend     ; C0BE
    LDA #$0A                    ; C0C1
    STA $64                     ; C0C3
    LDA #$00                    ; C0C5
    STA $65                     ; C0C7
    JSR Divide32by16            ; C0C9
    LDA $60                     ; C0CC
    STA $6C                     ; C0CE
    LDA $68                     ; C0D0
    STA $6B                     ; C0D2
    RTS                         ; C0D4
RemainderToDividend:
    LDA #$00                    ; C0D5
    STA $62                     ; C0D7
    STA $63                     ; C0D9
    LDA $68                     ; C0DB
    STA $60                     ; C0DD
    LDA $69                     ; C0DF
    STA $61                     ; C0E1
    RTS                         ; C0E3
StartMapScroll:
; $0600 = 0, scroll speed $0544 = 1, $0542 = 1, direction $0543 = $80 (up)
    LDA #$00                    ; C0E4
    STA $0600                   ; C0E6
    LDA #$01                    ; C0E9
    STA $0544                   ; C0EB
    STA $0542                   ; C0EE
    LDA #$80                    ; C0F1
    STA $0543                   ; C0F3
    RTS                         ; C0F6
CheckMapScroll:
; while scroll Y high byte $53 is not 0 and $0600 = 0: StartMapScroll
    LDA $53                     ; C0F7
    CMP #$00                    ; C0F9
    BNE LC0FE                   ; C0FB
    RTS                         ; C0FD
LC0FE:
    LDA $0600                   ; C0FE
    CMP #$00                    ; C101
    BEQ StartMapScroll          ; C103
    CLC                         ; C105
    ADC #$01                    ; C106
    STA $0600                   ; C108
    RTS                         ; C10B
DrawPlayer:
; metasprite $0655 at player X $0651, Y $0653 (DrawMetasprite in bank 0)
    JSR ResetBank8000           ; C10C
    LDA $0651                   ; C10F
    STA $46                     ; C112
    LDA $0653                   ; C114
    STA $48                     ; C117
    LDA $0655                   ; C119
    STA $40                     ; C11C
    JSR DrawMetasprite          ; C11E
    JSR MapRoundBank            ; C121
    RTS                         ; C124
RunPlayerState:
; jumps through the table at $C138 by player state $065E: explosion frames $24-$27 (sound $11), respawn at $80/$CC or game over, blinking
    LDA $065E                   ; C125
    ASL A                       ; C128
    TAY                         ; C129
    LDA LC138,Y                 ; C12A
    STA $06                     ; C12D
    LDA LC138+1,Y               ; C12F
    STA $07                     ; C132
    JSR JumpIndirect06          ; C134
    RTS                         ; C137
LC138:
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
    STA $0ECD                   ; C14D
    LDA LC163                   ; C150
    STA $0655                   ; C153
    LDA LC164                   ; C156
    STA $065F                   ; C159
    LDA LC165                   ; C15C
    STA $065E                   ; C15F
    RTS                         ; C162
LC163:
    .byte $24
LC164:
    .byte $08
LC165:
    .byte $02
LC166:
    LDA $065F                   ; C166
    SEC                         ; C169
    SBC #$01                    ; C16A
    BEQ LC172                   ; C16C
    STA $065F                   ; C16E
    RTS                         ; C171
LC172:
    LDA LC185                   ; C172
    STA $0655                   ; C175
    LDA LC186                   ; C178
    STA $065F                   ; C17B
    LDA LC187                   ; C17E
    STA $065E                   ; C181
    RTS                         ; C184
LC185:
    .byte $25
LC186:
    .byte $08
LC187:
    .byte $03
LC188:
    LDA $065F                   ; C188
    SEC                         ; C18B
    SBC #$01                    ; C18C
    BEQ LC194                   ; C18E
    STA $065F                   ; C190
    RTS                         ; C193
LC194:
    LDA LC1A7                   ; C194
    STA $0655                   ; C197
    LDA LC1A8                   ; C19A
    STA $065F                   ; C19D
    LDA LC1A9                   ; C1A0
    STA $065E                   ; C1A3
    RTS                         ; C1A6
LC1A7:
    .byte $26
LC1A8:
    .byte $08
LC1A9:
    .byte $04
LC1AA:
    LDA $065F                   ; C1AA
    SEC                         ; C1AD
    SBC #$01                    ; C1AE
    BEQ LC1B6                   ; C1B0
    STA $065F                   ; C1B2
    RTS                         ; C1B5
LC1B6:
    LDA LC1C9                   ; C1B6
    STA $0655                   ; C1B9
    LDA LC1CA                   ; C1BC
    STA $065F                   ; C1BF
    LDA LC1CB                   ; C1C2
    STA $065E                   ; C1C5
    RTS                         ; C1C8
LC1C9:
    .byte $27
LC1CA:
    .byte $08
LC1CB:
    .byte $05
LC1CC:
    LDA $065F                   ; C1CC
    SEC                         ; C1CF
    SBC #$01                    ; C1D0
    BEQ LC1D8                   ; C1D2
    STA $065F                   ; C1D4
    RTS                         ; C1D7
LC1D8:
    LDA LC1E5                   ; C1D8
    STA $065F                   ; C1DB
    LDA LC1E6                   ; C1DE
    STA $065E                   ; C1E1
    RTS                         ; C1E4
LC1E5:
    .byte $08
LC1E6:
    .byte $06
LC1E7:
    LDA $065F                   ; C1E7
    SEC                         ; C1EA
    SBC #$01                    ; C1EB
    BEQ LC1F3                   ; C1ED
    STA $065F                   ; C1EF
    RTS                         ; C1F2
LC1F3:
    LDA $062E                   ; C1F3
    CMP #$01                    ; C1F6
    BEQ LC229                   ; C1F8
    LDA $0632                   ; C1FA
    CMP #$01                    ; C1FD
    BEQ LC229                   ; C1FF
    LDA LC22F                   ; C201
    STA $065E                   ; C204
    LDA LC230                   ; C207
    STA $0655                   ; C20A
    LDA LC231                   ; C20D
    STA $065C                   ; C210
    LDA LC232                   ; C213
    STA $0651                   ; C216
    LDA LC233                   ; C219
    STA $0653                   ; C21C
    LDA LC234                   ; C21F
    STA $0661                   ; C222
    JSR StartPlayerBlink        ; C225
    RTS                         ; C228
LC229:
    LDA #$36                    ; C229
    STA $0655                   ; C22B
    RTS                         ; C22E
LC22F:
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
    STA $065F                   ; C238
    LDA LC24B                   ; C23B
    STA $065E                   ; C23E
    LDA $065C                   ; C241
    ORA #$20                    ; C244
    STA $065C                   ; C246
    RTS                         ; C249
LC24A:
    .byte $40
LC24B:
    .byte $08
LC24C:
    LDA $065F                   ; C24C
    SEC                         ; C24F
    SBC #$01                    ; C250
    BEQ LC26C                   ; C252
    STA $065F                   ; C254
    LDA $0655                   ; C257
    CMP #$03                    ; C25A
    BCC LC265                   ; C25C
    SEC                         ; C25E
    SBC #$45                    ; C25F
    STA $0655                   ; C261
    RTS                         ; C264
LC265:
    CLC                         ; C265
    ADC #$45                    ; C266
    STA $0655                   ; C268
    RTS                         ; C26B
LC26C:
    LDA LC28B                   ; C26C
    STA $065E                   ; C26F
    LDA $065C                   ; C272
    AND #$DF                    ; C275
    STA $065C                   ; C277
    LDA $0655                   ; C27A
    CMP #$03                    ; C27D
    BCC LC287                   ; C27F
    SEC                         ; C281
    SBC #$45                    ; C282
    STA $0655                   ; C284
LC287:
    STA $0655                   ; C287
    RTS                         ; C28A
LC28B:
    .byte $00
LC28C:
    RTS                         ; C28C
FirePlayerShot:
; A button: unless $065C = $13: sound $13, bank 0, then by shot type $0661 (0: SpawnForwardShots; 1/2 never seen) and MapRoundBank
    LDA $0637                   ; C28D
    CMP #$01                    ; C290
    BEQ LC29E                   ; C292
    LDA $0636                   ; C294
    CMP #$01                    ; C297
    BNE LC29E                   ; C299
    JMP ExitDemoToSelect        ; C29B
LC29E:
    LDA $065C                   ; C29E
    CMP #$13                    ; C2A1
    BEQ LC28C                   ; C2A3
    LDA #$13                    ; C2A5
    STA $0ECD                   ; C2A7
    JSR MapBank0ForShot         ; C2AA
    LDA $0661                   ; C2AD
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
    STA $32                     ; C2D3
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
    LDA $0800,Y                 ; C2E2
    AND #$01                    ; C2E5
    BEQ LC311                   ; C2E7
    STY $0608                   ; C2E9
    LDA $0940,Y                 ; C2EC
    AND #$7F                    ; C2EF
    ASL A                       ; C2F1
    TAY                         ; C2F2
    LDA LC318,Y                 ; C2F3
    STA $08                     ; C2F6
    LDA LC318+1,Y               ; C2F8
    STA $09                     ; C2FB
    LDY $0608                   ; C2FD
    LDA $0918,Y                 ; C300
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
    .addr LC5EC                 ; C35A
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
    .addr LC804                 ; C394
    .addr LC807                 ; C396
    .addr LC80A                 ; C398
    .addr LC80D                 ; C39A
    .addr LC810                 ; C39C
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
    .addr LC98A                 ; C3E4
    .addr LC98A                 ; C3E6
    .addr LC98B                 ; C3E8
    .addr LC98E                 ; C3EA
    .addr LC991                 ; C3EC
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
    .addr LCDC7                 ; C52C
    .addr LCDCA                 ; C52E
LC530:
    .addr LCDCD                 ; C530
    .addr LCDD0                 ; C532
    .addr LCDD3                 ; C534
    .addr LCDD6                 ; C536
LC538:
    .addr LCDD9                 ; C538
    .addr LCDDC                 ; C53A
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
    LDY $0608                   ; C570
    LDA $09E0,Y                 ; C573
    STA $0990,Y                 ; C576
    LDA LC589                   ; C579
    STA $0918,Y                 ; C57C
    LDA LC58A                   ; C57F
    STA $0A30,Y                 ; C582
    STA $0611                   ; C585
    RTS                         ; C588
LC589:
    .byte $01
LC58A:
    .byte $08
MoveObjectThenTurn:
; object state handler: AnimateObjectFrame and move along direction $08F0 until the timer runs out, then timer $0100, direction $30, state 2
    JSR AnimateObjectFrame      ; C58B
    LDY $0608                   ; C58E
    LDA $0990,Y                 ; C591
    ORA $09B8,Y                 ; C594
    BNE LC5B2                   ; C597
    LDA LC5C2                   ; C599
    STA $0990,Y                 ; C59C
    LDA LC5C3                   ; C59F
    STA $09B8,Y                 ; C5A2
    LDA LC5C4                   ; C5A5
    STA $08F0,Y                 ; C5A8
    LDA LC5C5                   ; C5AB
    STA $0918,Y                 ; C5AE
    RTS                         ; C5B1
LC5B2:
    JSR DecrementObjectTimer    ; C5B2
    LDA $08F0,Y                 ; C5B5
    STA $060A                   ; C5B8
    JSR SetVelocityFromDirection; C5BB
    JSR MoveObject              ; C5BE
    RTS                         ; C5C1
LC5C2:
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
    LDY $0608                   ; C5C9
    LDA $0990,Y                 ; C5CC
    ORA $09B8,Y                 ; C5CF
    BNE LC5DB                   ; C5D2
    LDA LC5EB                   ; C5D4
    STA $0918,Y                 ; C5D7
    RTS                         ; C5DA
LC5DB:
    JSR DecrementObjectTimer    ; C5DB
    LDA $08F0,Y                 ; C5DE
    STA $060A                   ; C5E1
    JSR SetVelocityFromDirection; C5E4
    JSR MoveObject              ; C5E7
    RTS                         ; C5EA
LC5EB:
    .byte $03
LC5EC:
    .byte $60
StartHitFlicker:
; object state handler: hides the object ($0800 = 3) for 4 frames, then state 5
    LDY $0608                   ; C5ED
    LDA LC609                   ; C5F0
    STA $0990,Y                 ; C5F3
    LDA LC60A                   ; C5F6
    STA $09B8,Y                 ; C5F9
    LDA LC60B                   ; C5FC
    STA $0918,Y                 ; C5FF
    LDA LC60C                   ; C602
    STA $0800,Y                 ; C605
    RTS                         ; C608
LC609:
    .byte $04
LC60A:
    .byte $00
LC60B:
    .byte $05
LC60C:
    .byte $03
EndHitFlicker:
; object state handler: when the timer runs out shows the object again ($0800 = 1), state 0
    LDY $0608                   ; C60D
    LDA $0990,Y                 ; C610
    ORA $09B8,Y                 ; C613
    BNE LC625                   ; C616
    LDA LC629                   ; C618
    STA $0918,Y                 ; C61B
    LDA LC62A                   ; C61E
    STA $0800,Y                 ; C621
    RTS                         ; C624
LC625:
    JSR DecrementObjectTimer    ; C625
    RTS                         ; C628
LC629:
    .byte $00
LC62A:
    .byte $01
WaitThenState5For10:
; object state handler: timer 10, state 5
    LDY $0608                   ; C62B
    LDA LC641                   ; C62E
    STA $0990,Y                 ; C631
    LDA LC642                   ; C634
    STA $09B8,Y                 ; C637
    LDA LC643                   ; C63A
    STA $0918,Y                 ; C63D
    RTS                         ; C640
LC641:
    .byte $0A
LC642:
    .byte $00
LC643:
    .byte $05,$03
WaitThenState5For16:
; object state handler: timer 16, state 5
    LDY $0608                   ; C645
    LDA LC65B                   ; C648
    STA $0990,Y                 ; C64B
    LDA LC65C                   ; C64E
    STA $09B8,Y                 ; C651
    LDA LC65D                   ; C654
    STA $0918,Y                 ; C657
    RTS                         ; C65A
LC65B:
    .byte $10
LC65C:
    .byte $00
LC65D:
    .byte $05,$03
WaitThenState5For22:
; object state handler: timer 22, state 5
    LDY $0608                   ; C65F
    LDA LC675                   ; C662
    STA $0990,Y                 ; C665
    LDA LC676                   ; C668
    STA $09B8,Y                 ; C66B
    LDA LC677                   ; C66E
    STA $0918,Y                 ; C671
    RTS                         ; C674
LC675:
    .byte $16
LC676:
    .byte $00
LC677:
    .byte $05,$03
StartObjectExplosion:
; object state handler: sound $11, frame $24, timer 8, state 10
    LDA #$11                    ; C679
    STA $0ECD                   ; C67B
    LDY $0608                   ; C67E
    LDA LC694                   ; C681
    STA $08C8,Y                 ; C684
    LDA LC695                   ; C687
    STA $0990,Y                 ; C68A
    LDA LC696                   ; C68D
    STA $0918,Y                 ; C690
    RTS                         ; C693
LC694:
    .byte $24
LC695:
    .byte $08
LC696:
    .byte $0A
ExplosionStep1:
; object state handler: when the timer runs out frame $25, state 11
    LDY $0608                   ; C697
    LDA $0990,Y                 ; C69A
    SEC                         ; C69D
    SBC #$01                    ; C69E
    BEQ LC6A6                   ; C6A0
    STA $0990,Y                 ; C6A2
    RTS                         ; C6A5
LC6A6:
    LDA LC6B9                   ; C6A6
    STA $08C8,Y                 ; C6A9
    LDA LC6BA                   ; C6AC
    STA $0990,Y                 ; C6AF
    LDA LC6BB                   ; C6B2
    STA $0918,Y                 ; C6B5
    RTS                         ; C6B8
LC6B9:
    .byte $25
LC6BA:
    .byte $08
LC6BB:
    .byte $0B
ExplosionStep2:
; object state handler: when the timer runs out frame $26, state 12
    LDY $0608                   ; C6BC
    LDA $0990,Y                 ; C6BF
    SEC                         ; C6C2
    SBC #$01                    ; C6C3
    BEQ LC6CB                   ; C6C5
    STA $0990,Y                 ; C6C7
    RTS                         ; C6CA
LC6CB:
    LDA LC6DE                   ; C6CB
    STA $08C8,Y                 ; C6CE
    LDA LC6DF                   ; C6D1
    STA $0990,Y                 ; C6D4
    LDA LC6E0                   ; C6D7
    STA $0918,Y                 ; C6DA
    RTS                         ; C6DD
LC6DE:
    .byte $26
LC6DF:
    .byte $08
LC6E0:
    .byte $0C
ExplosionStep3:
; object state handler: when the timer runs out frame $27, state 13
    LDY $0608                   ; C6E1
    LDA $0990,Y                 ; C6E4
    SEC                         ; C6E7
    SBC #$01                    ; C6E8
    BEQ LC6F0                   ; C6EA
    STA $0990,Y                 ; C6EC
    RTS                         ; C6EF
LC6F0:
    LDA LC703                   ; C6F0
    STA $08C8,Y                 ; C6F3
    LDA LC704                   ; C6F6
    STA $0990,Y                 ; C6F9
    LDA LC705                   ; C6FC
    STA $0918,Y                 ; C6FF
    RTS                         ; C702
LC703:
    .byte $27
LC704:
    .byte $08
LC705:
    .byte $0D
EndObjectExplosion:
; object state handler: when the timer runs out frees the slot ($0800 = 0) and ReplaceWithItem
    LDY $0608                   ; C706
    LDA $0990,Y                 ; C709
    SEC                         ; C70C
    SBC #$01                    ; C70D
    BEQ LC715                   ; C70F
    STA $0990,Y                 ; C711
    RTS                         ; C714
LC715:
    LDA LC71F                   ; C715
    STA $0800,Y                 ; C718
    JSR ReplaceWithItem         ; C71B
    RTS                         ; C71E
LC71F:
    .byte $00
LC720:
    JMP StartObjectMoveTimer    ; C720
LC723:
    LDY $0608                   ; C723
    JSR DecrementObjectTimer    ; C726
    LDA $08F0,Y                 ; C729
    STA $060A                   ; C72C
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
    LDY $0608                   ; C755
    LDA LC774                   ; C758
    STA $0990,Y                 ; C75B
    LDA LC775                   ; C75E
    STA $09B8,Y                 ; C761
    LDA LC776                   ; C764
    STA $0918,Y                 ; C767
    LDA LC777                   ; C76A
    STA $0A30,Y                 ; C76D
    STA $0611                   ; C770
    RTS                         ; C773
LC774:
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
    LDY $0608                   ; C77B
    LDA $0990,Y                 ; C77E
    ORA $09B8,Y                 ; C781
    BNE LC79F                   ; C784
    LDA LC7AF                   ; C786
    STA $0990,Y                 ; C789
    LDA LC7B0                   ; C78C
    STA $09B8,Y                 ; C78F
    LDA LC7B1                   ; C792
    STA $08F0,Y                 ; C795
    LDA LC7B2                   ; C798
    STA $0918,Y                 ; C79B
    RTS                         ; C79E
LC79F:
    JSR DecrementObjectTimer    ; C79F
    LDA $08F0,Y                 ; C7A2
    STA $060A                   ; C7A5
    JSR SetVelocityFromDirection; C7A8
    JSR MoveObject              ; C7AB
    RTS                         ; C7AE
LC7AF:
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
    LDY $0608                   ; C7B6
    LDA $0990,Y                 ; C7B9
    ORA $09B8,Y                 ; C7BC
    BNE LC7DA                   ; C7BF
    LDA LC7EA                   ; C7C1
    STA $0990,Y                 ; C7C4
    LDA LC7EB                   ; C7C7
    STA $09B8,Y                 ; C7CA
    LDA LC7EC                   ; C7CD
    STA $08F0,Y                 ; C7D0
    LDA LC7ED                   ; C7D3
    STA $0918,Y                 ; C7D6
    RTS                         ; C7D9
LC7DA:
    JSR DecrementObjectTimer    ; C7DA
    LDA $08F0,Y                 ; C7DD
    STA $060A                   ; C7E0
    JSR SetVelocityFromDirection; C7E3
    JSR MoveObject              ; C7E6
    RTS                         ; C7E9
LC7EA:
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
    LDY $0608                   ; C7F1
    JSR DecrementObjectTimer    ; C7F4
    LDA $08F0,Y                 ; C7F7
    STA $060A                   ; C7FA
    JSR SetVelocityFromDirection; C7FD
    JSR MoveObject              ; C800
    RTS                         ; C803
LC804:
    JMP StartHitFlicker         ; C804
LC807:
    JMP EndHitFlicker           ; C807
LC80A:
    JMP WaitThenState5For10     ; C80A
LC80D:
    JMP WaitThenState5For16     ; C80D
LC810:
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
    LDY $0608                   ; C822
    LDA LC841                   ; C825
    STA $0990,Y                 ; C828
    LDA LC842                   ; C82B
    STA $09B8,Y                 ; C82E
    LDA LC843                   ; C831
    STA $0918,Y                 ; C834
    LDA LC844                   ; C837
    STA $0A30,Y                 ; C83A
    STA $0611                   ; C83D
    RTS                         ; C840
LC841:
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
    LDY $0608                   ; C848
    LDA $0990,Y                 ; C84B
    ORA $09B8,Y                 ; C84E
    BNE LC86C                   ; C851
    LDA $09E0,Y                 ; C853
    STA $0990,Y                 ; C856
    LDA LC87C                   ; C859
    STA $08F0,Y                 ; C85C
    LDA LC87D                   ; C85F
    STA $0A08,Y                 ; C862
    LDA LC87E                   ; C865
    STA $0918,Y                 ; C868
    RTS                         ; C86B
LC86C:
    JSR DecrementObjectTimer    ; C86C
    LDA $08F0,Y                 ; C86F
    STA $060A                   ; C872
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
    LDY $0608                   ; C87F
    LDA $0990,Y                 ; C882
    ORA $09B8,Y                 ; C885
    BNE LC8C2                   ; C888
    LDA $0A08,Y                 ; C88A
    CMP #$00                    ; C88D
    BEQ LC8A9                   ; C88F
    SEC                         ; C891
    SBC #$01                    ; C892
    STA $0A08,Y                 ; C894
    LDA $09E0,Y                 ; C897
    STA $0990,Y                 ; C89A
    LDA $08F0,Y                 ; C89D
    CLC                         ; C8A0
    ADC #$08                    ; C8A1
    STA $08F0,Y                 ; C8A3
    JMP LC8C2                   ; C8A6
LC8A9:
    LDA $09E0,Y                 ; C8A9
    STA $0990,Y                 ; C8AC
    LDA LC8DB                   ; C8AF
    STA $08F0,Y                 ; C8B2
    LDA LC8DC                   ; C8B5
    STA $0A08,Y                 ; C8B8
    LDA LC8DD                   ; C8BB
    STA $0918,Y                 ; C8BE
    RTS                         ; C8C1
LC8C2:
    JSR DecrementObjectTimer    ; C8C2
    LDA $08F0,Y                 ; C8C5
    JSR GetTurnDirectionPlus    ; C8C8
    LDA $0610                   ; C8CB
    STA $060A                   ; C8CE
    LDY $0608                   ; C8D1
    JSR SetVelocityFromDirection; C8D4
    JSR MoveObject              ; C8D7
    RTS                         ; C8DA
LC8DB:
    .byte $40
LC8DC:
    .byte $10
LC8DD:
    .byte $03
TurnObjectDirectionMinus:
; object state handler: each timer period subtracts 8 from direction $08F0 ($0A08 times), then state 1; moves with the direction from the table at $D529
    JSR AnimateObjectFrame      ; C8DE
    LDY $0608                   ; C8E1
    LDA $0990,Y                 ; C8E4
    ORA $09B8,Y                 ; C8E7
    BNE LC912                   ; C8EA
    LDA $0A08,Y                 ; C8EC
    CMP #$00                    ; C8EF
    BEQ LC90B                   ; C8F1
    SEC                         ; C8F3
    SBC #$01                    ; C8F4
    STA $0A08,Y                 ; C8F6
    LDA $09E0,Y                 ; C8F9
    STA $0990,Y                 ; C8FC
    LDA $08F0,Y                 ; C8FF
    SEC                         ; C902
    SBC #$08                    ; C903
    STA $08F0,Y                 ; C905
    JMP LC912                   ; C908
LC90B:
    LDA LC92B                   ; C90B
    STA $0918,Y                 ; C90E
    RTS                         ; C911
LC912:
    JSR DecrementObjectTimer    ; C912
    LDA $08F0,Y                 ; C915
    JSR GetTurnDirectionMinus   ; C918
    LDA $0610                   ; C91B
    STA $060A                   ; C91E
    LDY $0608                   ; C921
    JSR SetVelocityFromDirection; C924
    JSR MoveObject              ; C927
    RTS                         ; C92A
LC92B:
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
    LDY $0608                   ; C977
    JSR DecrementObjectTimer    ; C97A
    LDA $08F0,Y                 ; C97D
    STA $060A                   ; C980
    JSR SetVelocityFromDirection; C983
    JSR MoveObject              ; C986
    RTS                         ; C989
LC98A:
    .byte $60
LC98B:
    JMP StartHitFlicker         ; C98B
LC98E:
    JMP EndHitFlicker           ; C98E
LC991:
    JMP WaitThenState5For10     ; C991
LC994:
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
    LDY $0608                   ; C9AA
    LDA $0990,Y                 ; C9AD
    ORA $09B8,Y                 ; C9B0
    BNE LC9D4                   ; C9B3
    LDA LC9E4                   ; C9B5
    STA $0990,Y                 ; C9B8
    LDA LC9E5                   ; C9BB
    STA $09B8,Y                 ; C9BE
    LDA LC9E6                   ; C9C1
    STA $08F0,Y                 ; C9C4
    LDA LC9E7                   ; C9C7
    STA $0918,Y                 ; C9CA
    LDA LC9E8                   ; C9CD
    STA $08C8,Y                 ; C9D0
    RTS                         ; C9D3
LC9D4:
    JSR DecrementObjectTimer    ; C9D4
    LDA $08F0,Y                 ; C9D7
    STA $060A                   ; C9DA
    JSR SetVelocityFromDirection; C9DD
    JSR MoveObject              ; C9E0
    RTS                         ; C9E3
LC9E4:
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
    .byte $4C,$EC,$C5
LC9EF:
    JMP StartHitFlicker         ; C9EF
LC9F2:
    JMP EndHitFlicker           ; C9F2
LC9F5:
    JMP WaitThenState5For10     ; C9F5
LC9F8:
    JMP WaitThenState5For16     ; C9F8
LC9FB:
    .byte $4C,$5F,$C6
LC9FE:
    LDY $0608                   ; C9FE
    LDA $09E0,Y                 ; CA01
    STA $0990,Y                 ; CA04
    LDA LCA17                   ; CA07
    STA $0918,Y                 ; CA0A
    LDA LCA18                   ; CA0D
    STA $0A30,Y                 ; CA10
    STA $0611                   ; CA13
    RTS                         ; CA16
LCA17:
    .byte $0A
LCA18:
    .byte $08
LCA19:
    JSR AnimateObjectFrame      ; CA19
    LDY $0608                   ; CA1C
    LDA $0990,Y                 ; CA1F
    ORA $09B8,Y                 ; CA22
    BNE LCA46                   ; CA25
    LDA LCA56                   ; CA27
    STA $0990,Y                 ; CA2A
    LDA LCA57                   ; CA2D
    STA $09B8,Y                 ; CA30
    LDA LCA58                   ; CA33
    STA $08F0,Y                 ; CA36
    LDA LCA59                   ; CA39
    STA $0918,Y                 ; CA3C
    LDA LCA5A                   ; CA3F
    STA $08C8,Y                 ; CA42
    RTS                         ; CA45
LCA46:
    JSR DecrementObjectTimer    ; CA46
    LDA $08F0,Y                 ; CA49
    STA $060A                   ; CA4C
    JSR SetVelocityFromDirection; CA4F
    JSR MoveObject              ; CA52
    RTS                         ; CA55
LCA56:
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
    .byte $AC,$08,$06,$AD,$77,$CA,$99,$90,$09,$AD,$78,$CA,$99,$B8,$09,$AD
    .byte $79,$CA,$99,$18,$09,$AD,$7A,$CA,$99,$00,$08,$60,$04,$00,$0C,$03
LCA7B:
    LDY $0608                   ; CA7B
    LDA $0990,Y                 ; CA7E
    ORA $09B8,Y                 ; CA81
    BNE LCA93                   ; CA84
    LDA LCA97                   ; CA86
    STA $0918,Y                 ; CA89
    LDA LCA98                   ; CA8C
    STA $0800,Y                 ; CA8F
    RTS                         ; CA92
LCA93:
    JSR DecrementObjectTimer    ; CA93
    RTS                         ; CA96
LCA97:
    .byte $09
LCA98:
    .byte $01
LCA99:
    .byte $AC,$08,$06,$AD,$B5,$CA,$99,$90,$09,$AD,$B6,$CA,$99,$B8,$09,$AD
    .byte $B7,$CA,$99,$18,$09,$AD,$B8,$CA,$99,$00,$08,$60,$0A,$00,$0C,$03
LCAB9:
    .byte $AC,$08,$06,$AD,$D5,$CA,$99,$90,$09,$AD,$D6,$CA,$99,$B8,$09,$AD
    .byte $D7,$CA,$99,$18,$09,$AD,$D8,$CA,$99,$00,$08,$60,$10,$00,$0C,$03
LCAD9:
    .byte $AC,$08,$06,$AD,$F5,$CA,$99,$90,$09,$AD,$F6,$CA,$99,$B8,$09,$AD
    .byte $F7,$CA,$99,$18,$09,$AD,$F8,$CA,$99,$00,$08,$60,$16,$00,$0C,$03
LCAF9:
    LDA #$11                    ; CAF9
    STA $0ECD                   ; CAFB
    LDY $0608                   ; CAFE
    LDA LCB14                   ; CB01
    STA $08C8,Y                 ; CB04
    LDA LCB15                   ; CB07
    STA $0990,Y                 ; CB0A
    LDA LCB16                   ; CB0D
    STA $0918,Y                 ; CB10
    RTS                         ; CB13
LCB14:
    .byte $24
LCB15:
    .byte $08
LCB16:
    .byte $11
LCB17:
    LDY $0608                   ; CB17
    LDA $0990,Y                 ; CB1A
    SEC                         ; CB1D
    SBC #$01                    ; CB1E
    BEQ LCB26                   ; CB20
    STA $0990,Y                 ; CB22
    RTS                         ; CB25
LCB26:
    LDA LCB39                   ; CB26
    STA $08C8,Y                 ; CB29
    LDA LCB3A                   ; CB2C
    STA $0990,Y                 ; CB2F
    LDA LCB3B                   ; CB32
    STA $0918,Y                 ; CB35
    RTS                         ; CB38
LCB39:
    .byte $25
LCB3A:
    .byte $08
LCB3B:
    .byte $12
LCB3C:
    LDY $0608                   ; CB3C
    LDA $0990,Y                 ; CB3F
    SEC                         ; CB42
    SBC #$01                    ; CB43
    BEQ LCB4B                   ; CB45
    STA $0990,Y                 ; CB47
    RTS                         ; CB4A
LCB4B:
    LDA LCB5E                   ; CB4B
    STA $08C8,Y                 ; CB4E
    LDA LCB5F                   ; CB51
    STA $0990,Y                 ; CB54
    LDA LCB60                   ; CB57
    STA $0918,Y                 ; CB5A
    RTS                         ; CB5D
LCB5E:
    .byte $26
LCB5F:
    .byte $08
LCB60:
    .byte $13
LCB61:
    LDY $0608                   ; CB61
    LDA $0990,Y                 ; CB64
    SEC                         ; CB67
    SBC #$01                    ; CB68
    BEQ LCB70                   ; CB6A
    STA $0990,Y                 ; CB6C
    RTS                         ; CB6F
LCB70:
    LDA LCB83                   ; CB70
    STA $08C8,Y                 ; CB73
    LDA LCB84                   ; CB76
    STA $0990,Y                 ; CB79
    LDA LCB85                   ; CB7C
    STA $0918,Y                 ; CB7F
    RTS                         ; CB82
LCB83:
    .byte $27
LCB84:
    .byte $08
LCB85:
    .byte $14
LCB86:
    LDY $0608                   ; CB86
    LDA $0990,Y                 ; CB89
    SEC                         ; CB8C
    SBC #$01                    ; CB8D
    BEQ LCB95                   ; CB8F
    STA $0990,Y                 ; CB91
    RTS                         ; CB94
LCB95:
    LDA LCB9F                   ; CB95
    STA $0800,Y                 ; CB98
    JSR ReplaceWithItem         ; CB9B
    RTS                         ; CB9E
LCB9F:
    .byte $00
LCBA0:
    JMP StartObjectMoveTimer    ; CBA0
LCBA3:
    LDY $0608                   ; CBA3
    JSR DecrementObjectTimer    ; CBA6
    LDA $08F0,Y                 ; CBA9
    STA $060A                   ; CBAC
    JSR SetVelocityFromDirection; CBAF
    JSR MoveObject              ; CBB2
    RTS                         ; CBB5
LCBB6:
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
    .byte $4C,$EC,$C5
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
    .byte $4C,$04,$C8
LCC33:
    .byte $4C,$07,$C8
LCC36:
    .byte $4C,$0A,$C8
LCC39:
    .byte $4C,$0D,$C8
LCC3C:
    .byte $4C,$10,$C8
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
    .byte $4C,$C6,$C5
LCCAB:
    .byte $4C,$EC,$C5
LCCAE:
    LDA #$11                    ; CCAE
    STA $0ECD                   ; CCB0
    LDY $0608                   ; CCB3
    LDA LCCC9                   ; CCB6
    STA $08C8,Y                 ; CCB9
    LDA LCCCA                   ; CCBC
    STA $0990,Y                 ; CCBF
    LDA LCCCB                   ; CCC2
    STA $0918,Y                 ; CCC5
    RTS                         ; CCC8
LCCC9:
    .byte $24
LCCCA:
    .byte $08
LCCCB:
    .byte $05
LCCCC:
    LDY $0608                   ; CCCC
    LDA $0990,Y                 ; CCCF
    SEC                         ; CCD2
    SBC #$01                    ; CCD3
    BEQ LCCDB                   ; CCD5
    STA $0990,Y                 ; CCD7
    RTS                         ; CCDA
LCCDB:
    LDA LCCEE                   ; CCDB
    STA $08C8,Y                 ; CCDE
    LDA LCCEF                   ; CCE1
    STA $0990,Y                 ; CCE4
    LDA LCCF0                   ; CCE7
    STA $0918,Y                 ; CCEA
    RTS                         ; CCED
LCCEE:
    .byte $25
LCCEF:
    .byte $08
LCCF0:
    .byte $06
LCCF1:
    LDY $0608                   ; CCF1
    LDA $0990,Y                 ; CCF4
    SEC                         ; CCF7
    SBC #$01                    ; CCF8
    BEQ LCD00                   ; CCFA
    STA $0990,Y                 ; CCFC
    RTS                         ; CCFF
LCD00:
    LDA LCD13                   ; CD00
    STA $08C8,Y                 ; CD03
    LDA LCD14                   ; CD06
    STA $0990,Y                 ; CD09
    LDA LCD15                   ; CD0C
    STA $0918,Y                 ; CD0F
    RTS                         ; CD12
LCD13:
    .byte $26
LCD14:
    .byte $08
LCD15:
    .byte $07
LCD16:
    LDY $0608                   ; CD16
    LDA $0990,Y                 ; CD19
    SEC                         ; CD1C
    SBC #$01                    ; CD1D
    BEQ LCD25                   ; CD1F
    STA $0990,Y                 ; CD21
    RTS                         ; CD24
LCD25:
    LDA LCD38                   ; CD25
    STA $08C8,Y                 ; CD28
    LDA LCD39                   ; CD2B
    STA $0990,Y                 ; CD2E
    LDA LCD3A                   ; CD31
    STA $0918,Y                 ; CD34
    RTS                         ; CD37
LCD38:
    .byte $27
LCD39:
    .byte $08
LCD3A:
    .byte $08
LCD3B:
    LDY $0608                   ; CD3B
    LDA $0990,Y                 ; CD3E
    SEC                         ; CD41
    SBC #$01                    ; CD42
    BEQ LCD4A                   ; CD44
    STA $0990,Y                 ; CD46
    RTS                         ; CD49
LCD4A:
    LDA LCD54                   ; CD4A
    STA $0800,Y                 ; CD4D
    JSR ReplaceWithItem         ; CD50
    RTS                         ; CD53
LCD54:
    .byte $00
LCD55:
    JMP StartObjectMoveTimer    ; CD55
LCD58:
    JMP MoveObjectThenTurn      ; CD58
LCD5B:
    .byte $4C,$C6,$C5
LCD5E:
    .byte $4C,$EC,$C5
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
    .byte $4C,$C6,$C5
LCD79:
    .byte $4C,$EC,$C5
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
    .byte $4C,$C6,$C5
LCD94:
    .byte $4C,$EC,$C5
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
    .byte $4C,$C6,$C5
LCDAF:
    .byte $4C,$EC,$C5
LCDB2:
    .byte $4C,$AE,$CC
LCDB5:
    .byte $4C,$CC,$CC
LCDB8:
    .byte $4C,$F1,$CC
LCDBB:
    .byte $4C,$16,$CD
LCDBE:
    .byte $4C,$3B,$CD
LCDC1:
    JMP StartObjectMoveTimer    ; CDC1
LCDC4:
    JMP MoveObjectThenTurn      ; CDC4
LCDC7:
    .byte $4C,$C6,$C5
LCDCA:
    .byte $4C,$EC,$C5
LCDCD:
    JMP StartObjectMoveTimer    ; CDCD
LCDD0:
    JMP MoveObjectThenTurn      ; CDD0
LCDD3:
    .byte $4C,$C6,$C5
LCDD6:
    .byte $4C,$EC,$C5
LCDD9:
    JMP StartObjectMoveTimer    ; CDD9
LCDDC:
    JMP MoveObjectThenTurn      ; CDDC
LCDDF:
    .byte $4C,$C6,$C5
LCDE2:
    .byte $4C,$EC,$C5
LCDE5:
    JMP StartObjectMoveTimer    ; CDE5
LCDE8:
    LDY $0608                   ; CDE8
    LDA $0990,Y                 ; CDEB
    CMP #$00                    ; CDEE
    BNE LCDFB                   ; CDF0
    JSR FreeObjectSlot          ; CDF2
    LDA #$00                    ; CDF5
    STA $065B                   ; CDF7
    RTS                         ; CDFA
LCDFB:
    LDA $0990,Y                 ; CDFB
    SEC                         ; CDFE
    SBC #$01                    ; CDFF
    STA $0990,Y                 ; CE01
    LDA $08F0,Y                 ; CE04
    STA $060A                   ; CE07
    JSR SetVelocityFromDirection; CE0A
    JSR MoveObject              ; CE0D
    RTS                         ; CE10
LCE11:
    JMP LCDE5                   ; CE11
LCE14:
    LDY $0608                   ; CE14
    LDA $0990,Y                 ; CE17
    CMP #$00                    ; CE1A
    BNE LCE27                   ; CE1C
    JSR FreeObjectSlot          ; CE1E
    LDA #$00                    ; CE21
    STA $065A                   ; CE23
    RTS                         ; CE26
LCE27:
    LDA $0990,Y                 ; CE27
    CMP #$01                    ; CE2A
    BEQ LCE31                   ; CE2C
    JMP LCE39                   ; CE2E
LCE31:
    LDA $0A80,Y                 ; CE31
    AND #$EF                    ; CE34
    STA $0A80,Y                 ; CE36
LCE39:
    LDA $0990,Y                 ; CE39
    SEC                         ; CE3C
    SBC #$01                    ; CE3D
    STA $0990,Y                 ; CE3F
    LDA $08F0,Y                 ; CE42
    STA $060A                   ; CE45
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
    LDY $0608                   ; CE73
    LDA $0990,Y                 ; CE76
    ORA $09B8,Y                 ; CE79
    BNE LCE97                   ; CE7C
    LDA LCEAA                   ; CE7E
    STA $0990,Y                 ; CE81
    LDA LCEAB                   ; CE84
    STA $09B8,Y                 ; CE87
    LDA LCEAC                   ; CE8A
    STA $08F0,Y                 ; CE8D
    LDA LCEAD                   ; CE90
    STA $0918,Y                 ; CE93
    RTS                         ; CE96
LCE97:
    JSR RestoreFrameAfterFlash  ; CE97
    JSR DecrementObjectTimer    ; CE9A
    LDA $08F0,Y                 ; CE9D
    STA $060A                   ; CEA0
    JSR SetVelocityFromDirection; CEA3
    JSR MoveObject              ; CEA6
    RTS                         ; CEA9
LCEAA:
    .byte $40
LCEAB:
    .byte $00
LCEAC:
    .byte $80
LCEAD:
    .byte $02
LCEAE:
    JSR AnimateObjectFrame      ; CEAE
    LDY $0608                   ; CEB1
    LDA $0990,Y                 ; CEB4
    ORA $09B8,Y                 ; CEB7
    BNE LCED5                   ; CEBA
    LDA LCEE8                   ; CEBC
    STA $0990,Y                 ; CEBF
    LDA LCEE9                   ; CEC2
    STA $09B8,Y                 ; CEC5
    LDA LCEEA                   ; CEC8
    STA $08F0,Y                 ; CECB
    LDA LCEEB                   ; CECE
    STA $0918,Y                 ; CED1
    RTS                         ; CED4
LCED5:
    JSR RestoreFrameAfterFlash  ; CED5
    JSR DecrementObjectTimer    ; CED8
    LDA $08F0,Y                 ; CEDB
    STA $060A                   ; CEDE
    JSR SetVelocityFromDirection; CEE1
    JSR MoveObject              ; CEE4
    RTS                         ; CEE7
LCEE8:
    .byte $40
LCEE9:
    .byte $00
LCEEA:
    .byte $00
LCEEB:
    .byte $01
LCEEC:
    LDA #$12                    ; CEEC
    STA $0ECD                   ; CEEE
    LDY $0608                   ; CEF1
    LDA LCF0A                   ; CEF4
    STA $08C8,Y                 ; CEF7
    LDA LCF0B                   ; CEFA
    STA $0990,Y                 ; CEFD
    LDA LCF0C                   ; CF00
    STA $0918,Y                 ; CF03
    JSR AddThousandPoints       ; CF06
    RTS                         ; CF09
LCF0A:
    .byte $2F
LCF0B:
    .byte $08
LCF0C:
    .byte $04
LCF0D:
    LDY $0608                   ; CF0D
    LDA $0990,Y                 ; CF10
    SEC                         ; CF13
    SBC #$01                    ; CF14
    BEQ LCF1C                   ; CF16
    STA $0990,Y                 ; CF18
    RTS                         ; CF1B
LCF1C:
    LDA LCF2F                   ; CF1C
    STA $08C8,Y                 ; CF1F
    LDA LCF30                   ; CF22
    STA $0990,Y                 ; CF25
    LDA LCF31                   ; CF28
    STA $0918,Y                 ; CF2B
    RTS                         ; CF2E
LCF2F:
    .byte $30
LCF30:
    .byte $08
LCF31:
    .byte $05
LCF32:
    LDY $0608                   ; CF32
    LDA $0990,Y                 ; CF35
    SEC                         ; CF38
    SBC #$01                    ; CF39
    BEQ LCF41                   ; CF3B
    STA $0990,Y                 ; CF3D
    RTS                         ; CF40
LCF41:
    LDA LCF54                   ; CF41
    STA $08C8,Y                 ; CF44
    LDA LCF55                   ; CF47
    STA $0990,Y                 ; CF4A
    LDA LCF56                   ; CF4D
    STA $0918,Y                 ; CF50
    RTS                         ; CF53
LCF54:
    .byte $31
LCF55:
    .byte $08
LCF56:
    .byte $06
LCF57:
    LDY $0608                   ; CF57
    LDA $0990,Y                 ; CF5A
    SEC                         ; CF5D
    SBC #$01                    ; CF5E
    BEQ LCF66                   ; CF60
    STA $0990,Y                 ; CF62
    RTS                         ; CF65
LCF66:
    LDA LCF79                   ; CF66
    STA $08C8,Y                 ; CF69
    LDA LCF7A                   ; CF6C
    STA $0990,Y                 ; CF6F
    LDA LCF7B                   ; CF72
    STA $0918,Y                 ; CF75
    RTS                         ; CF78
LCF79:
    .byte $32
LCF7A:
    .byte $08
LCF7B:
    .byte $07
LCF7C:
    LDY $0608                   ; CF7C
    LDA $0990,Y                 ; CF7F
    SEC                         ; CF82
    SBC #$01                    ; CF83
    BEQ LCF8B                   ; CF85
    STA $0990,Y                 ; CF87
    RTS                         ; CF8A
LCF8B:
    LDA LCF9E                   ; CF8B
    STA $08C8,Y                 ; CF8E
    LDA LCF9F                   ; CF91
    STA $0990,Y                 ; CF94
    LDA LCFA0                   ; CF97
    STA $0918,Y                 ; CF9A
    RTS                         ; CF9D
LCF9E:
    .byte $33
LCF9F:
    .byte $08
LCFA0:
    .byte $08
LCFA1:
    LDY $0608                   ; CFA1
    LDA $0990,Y                 ; CFA4
    SEC                         ; CFA7
    SBC #$01                    ; CFA8
    BEQ LCFB0                   ; CFAA
    STA $0990,Y                 ; CFAC
    RTS                         ; CFAF
LCFB0:
    LDA LCFC3                   ; CFB0
    STA $08C8,Y                 ; CFB3
    LDA LCFC4                   ; CFB6
    STA $0990,Y                 ; CFB9
    LDA LCFC5                   ; CFBC
    STA $0918,Y                 ; CFBF
    RTS                         ; CFC2
LCFC3:
    .byte $34
LCFC4:
    .byte $08
LCFC5:
    .byte $09
LCFC6:
    LDY $0608                   ; CFC6
    LDA $0990,Y                 ; CFC9
    SEC                         ; CFCC
    SBC #$01                    ; CFCD
    BEQ LCFD5                   ; CFCF
    STA $0990,Y                 ; CFD1
    RTS                         ; CFD4
LCFD5:
    JSR FreeObjectSlot          ; CFD5
    LDA LCFEB                   ; CFD8
    STA $062B                   ; CFDB
    LDA LCFEC                   ; CFDE
    STA $062C                   ; CFE1
    LDA LCFED                   ; CFE4
    STA $062D                   ; CFE7
    RTS                         ; CFEA
LCFEB:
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
    LDY $0608                   ; CFFC
    LDA $0940,Y                 ; CFFF
    AND #$80                    ; D002
    BNE LD007                   ; D004
    RTS                         ; D006
LD007:
    LDA $0A30,Y                 ; D007
    SEC                         ; D00A
    SBC #$01                    ; D00B
    STA $0A30,Y                 ; D00D
    CMP #$00                    ; D010
    BEQ LD015                   ; D012
    RTS                         ; D014
LD015:
    LDA $0611                   ; D015
    STA $0A30,Y                 ; D018
    LDA $08C8,Y                 ; D01B
    AND #$01                    ; D01E
    BEQ LD02C                   ; D020
    LDA $08C8,Y                 ; D022
    CLC                         ; D025
    ADC #$01                    ; D026
    STA $08C8,Y                 ; D028
    RTS                         ; D02B
LD02C:
    LDA $08C8,Y                 ; D02C
    SEC                         ; D02F
    SBC #$01                    ; D030
    STA $08C8,Y                 ; D032
    RTS                         ; D035
DecrementObjectTimer:
; 16-bit object timer $0990/$09B8 minus 1
    LDA $0990,Y                 ; D036
    SEC                         ; D039
    SBC #$01                    ; D03A
    STA $0990,Y                 ; D03C
    LDA $09B8,Y                 ; D03F
    SBC #$00                    ; D042
    STA $09B8,Y                 ; D044
    RTS                         ; D047
SetVelocityFromDirection:
; direction $060A: 4-byte entry of the table at $8A28 (bank 0) -> X/Y velocity $060B-$060E, times the object's speed $0A58 (ScaleVelocity)
    JSR MapBank0ForVelocity     ; D048
    LDA $060A                   ; D04B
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
    STA $060D                   ; D070
    INY                         ; D073
    LDA ($0C),Y                 ; D074
    STA $060E                   ; D076
    INY                         ; D079
    LDA ($0C),Y                 ; D07A
    STA $060B                   ; D07C
    INY                         ; D07F
    LDA ($0C),Y                 ; D080
    STA $060C                   ; D082
    LDY $0608                   ; D085
    LDA $0A58,Y                 ; D088
    STA $68                     ; D08B
    JSR ScaleVelocity           ; D08D
    JSR MapRoundBank            ; D090
    RTS                         ; D093
MapBank0ForVelocity:
; $32 = 0 and SetBank8000, for SetVelocityFromDirection
    LDA #$00                    ; D094
    STA $32                     ; D096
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
    LDA $060B                   ; D0A5
    STA $69                     ; D0A8
    LDA $060C                   ; D0AA
    STA $6A                     ; D0AD
    LDA $060D                   ; D0AF
    STA $6B                     ; D0B2
    LDA $060E                   ; D0B4
    STA $6C                     ; D0B7
    LDY $68                     ; D0B9
LD0BB:
    CPY #$00                    ; D0BB
    BEQ LD0A4                   ; D0BD
    DEY                         ; D0BF
    LDA $060B                   ; D0C0
    CLC                         ; D0C3
    ADC $69                     ; D0C4
    STA $060B                   ; D0C6
    LDA $060C                   ; D0C9
    ADC $6A                     ; D0CC
    STA $060C                   ; D0CE
    LDA $060D                   ; D0D1
    CLC                         ; D0D4
    ADC $6B                     ; D0D5
    STA $060D                   ; D0D7
    LDA $060E                   ; D0DA
    ADC $6C                     ; D0DD
    STA $060E                   ; D0DF
    JMP LD0BB                   ; D0E2
MoveObject:
    LDY $0608                   ; D0E5
    LDA $0878,Y                 ; D0E8
    CLC                         ; D0EB
    ADC $060D                   ; D0EC
    STA $0878,Y                 ; D0EF
    LDA $08A0,Y                 ; D0F2
    ADC $060E                   ; D0F5
    STA $08A0,Y                 ; D0F8
    LDA $0828,Y                 ; D0FB
    CLC                         ; D0FE
    ADC $060B                   ; D0FF
    STA $0828,Y                 ; D102
    LDA $0850,Y                 ; D105
    ADC $060C                   ; D108
    STA $0850,Y                 ; D10B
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
    LDA $0800,Y                 ; D11F
    AND #$01                    ; D122
    BEQ LD13F                   ; D124
    LDA $0800,Y                 ; D126
    AND #$02                    ; D129
    BNE LD13F                   ; D12B
    LDA $0850,Y                 ; D12D
    STA $46                     ; D130
    LDA $08A0,Y                 ; D132
    STA $48                     ; D135
    LDA $08C8,Y                 ; D137
    STA $40                     ; D13A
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
    LDA $0635                   ; D147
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
    LDA $0800,Y                 ; D15C
    AND #$01                    ; D15F
    BEQ LD179                   ; D161
    LDA $0850,Y                 ; D163
    CMP #$08                    ; D166
    BCC LD180                   ; D168
    CMP #$F8                    ; D16A
    BCS LD180                   ; D16C
    LDA $08A0,Y                 ; D16E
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
    LDA $0940,Y                 ; D189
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
    LDA $0657                   ; D19C
    BEQ LD19B                   ; D19F
    SEC                         ; D1A1
    SBC #$01                    ; D1A2
    STA $0657                   ; D1A4
    RTS                         ; D1A7
LD1A8:
    RTS                         ; D1A8
LD1A9:
    LDA $0658                   ; D1A9
    BEQ LD1A8                   ; D1AC
    SEC                         ; D1AE
    SBC #$01                    ; D1AF
    STA $0658                   ; D1B1
    RTS                         ; D1B4
LD1B5:
    RTS                         ; D1B5
LD1B6:
    LDA $0659                   ; D1B6
    BEQ LD1B5                   ; D1B9
    SEC                         ; D1BB
    SBC #$01                    ; D1BC
    STA $0659                   ; D1BE
    RTS                         ; D1C1
FreeObjectSlot:
; zeroes the 31 properties of object slot Y ($0800-$0C88, stride 40)
    LDA #$00                    ; D1C2
    STA $0800,Y                 ; D1C4
    STA $0828,Y                 ; D1C7
    STA $0850,Y                 ; D1CA
    STA $0878,Y                 ; D1CD
    STA $08A0,Y                 ; D1D0
    STA $08C8,Y                 ; D1D3
    STA $08F0,Y                 ; D1D6
    STA $0918,Y                 ; D1D9
    STA $0940,Y                 ; D1DC
    STA $0968,Y                 ; D1DF
    STA $0990,Y                 ; D1E2
    STA $09B8,Y                 ; D1E5
    STA $09E0,Y                 ; D1E8
    STA $0A08,Y                 ; D1EB
    STA $0A30,Y                 ; D1EE
    STA $0A58,Y                 ; D1F1
    STA $0A80,Y                 ; D1F4
    STA $0AA8,Y                 ; D1F7
    STA $0AD0,Y                 ; D1FA
    STA $0AF8,Y                 ; D1FD
    STA $0B20,Y                 ; D200
    STA $0B48,Y                 ; D203
    STA $0B70,Y                 ; D206
    STA $0B98,Y                 ; D209
    STA $0BC0,Y                 ; D20C
    STA $0BE8,Y                 ; D20F
    STA $0C10,Y                 ; D212
    STA $0C38,Y                 ; D215
    STA $0C60,Y                 ; D218
    STA $0C88,Y                 ; D21B
    RTS                         ; D21E
LD21F:
    RTS                         ; D21F
DropBomb:
; B button: unless $065C = $13: sound $13, bank 0, SpawnBombAndSight, MapRoundBank
    LDA $0637                   ; D220
    CMP #$01                    ; D223
    BEQ LD231                   ; D225
    LDA $0636                   ; D227
    CMP #$01                    ; D22A
    BNE LD231                   ; D22C
    JMP ExitDemoToSelect        ; D22E
LD231:
    LDA $065C                   ; D231
    CMP #$13                    ; D234
    BEQ LD21F                   ; D236
    LDA #$13                    ; D238
    STA $0ECD                   ; D23A
    JSR MapBank0ForBomb         ; D23D
    JSR SpawnBombAndSight       ; D240
    JSR MapRoundBank            ; D243
    RTS                         ; D246
MapBank0ForBomb:
; $32 = 0 and SetBank8000, for DropBomb
    LDA #$00                    ; D247
    STA $32                     ; D249
    JMP SetBank8000             ; D24B
UpdateEnemySpawns:
; UpdateEnemyFire; while $0600 = 0 and scroll Y $52 is on a 16-pixel row: spawn list for round $0601 (tables $D3B2/$D3BA), page $53, row $52/8 -> SpawnEnemyList
    JSR UpdateEnemyFire         ; D24E
    LDA $0600                   ; D251
    CMP #$00                    ; D254
    BEQ LD259                   ; D256
    RTS                         ; D258
LD259:
    LDA $0601                   ; D259
    ASL A                       ; D25C
    TAY                         ; D25D
    LDA LD3B2,Y                 ; D25E
    STA $0A                     ; D261
    LDA LD3B2+1,Y               ; D263
    STA $0B                     ; D266
    LDY $0601                   ; D268
    LDA LD3BA,Y                 ; D26B
    STA $32                     ; D26E
    JSR SetBank8000             ; D270
    LDA $53                     ; D273
    ASL A                       ; D275
    TAY                         ; D276
    LDA ($0A),Y                 ; D277
    STA $0C                     ; D279
    INY                         ; D27B
    LDA ($0A),Y                 ; D27C
    STA $0D                     ; D27E
    LDA $52                     ; D280
    AND #$0F                    ; D282
    BEQ LD28A                   ; D284
    JSR MapRoundBank            ; D286
    RTS                         ; D289
LD28A:
    LDA $52                     ; D28A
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
    STA $0604                   ; D2AC
    INY                         ; D2AF
    LDA ($0A),Y                 ; D2B0
    STA $0602                   ; D2B2
    INY                         ; D2B5
    LDA ($0A),Y                 ; D2B6
    STA $0603                   ; D2B8
    INY                         ; D2BB
    LDA ($0A),Y                 ; D2BC
    STA $0605                   ; D2BE
    INY                         ; D2C1
    LDA ($0A),Y                 ; D2C2
    STA $0606                   ; D2C4
    INY                         ; D2C7
    LDA ($0A),Y                 ; D2C8
    STA $0607                   ; D2CA
    INY                         ; D2CD
    LDA ($0A),Y                 ; D2CE
    STA $060F                   ; D2D0
    INY                         ; D2D3
    LDA ($0A),Y                 ; D2D4
    AND #$0F                    ; D2D6
    STA $0612                   ; D2D8
    INY                         ; D2DB
    LDA ($0A),Y                 ; D2DC
    STA $0613                   ; D2DE
    INY                         ; D2E1
    LDA ($0A),Y                 ; D2E2
    CLC                         ; D2E4
    ADC #$02                    ; D2E5
    STA $061C                   ; D2E7
    INY                         ; D2EA
    LDA ($0A),Y                 ; D2EB
    STA $0621                   ; D2ED
    INY                         ; D2F0
    LDA ($0A),Y                 ; D2F1
    STA $0623                   ; D2F3
    INY                         ; D2F6
    LDA ($0A),Y                 ; D2F7
    STA $0624                   ; D2F9
    INY                         ; D2FC
    LDA ($0A),Y                 ; D2FD
    STA $0628                   ; D2FF
    INY                         ; D302
    LDA ($0A),Y                 ; D303
    STA $0629                   ; D305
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
    LDA $0800,Y                 ; D319
    AND #$01                    ; D31C
    BNE LD312                   ; D31E
    CPY #$15                    ; D320
    BCS LD316                   ; D322
    LDA #$01                    ; D324
    STA $0800,Y                 ; D326
    LDA $0602                   ; D329
    STA $0850,Y                 ; D32C
    LDA $0603                   ; D32F
    STA $08A0,Y                 ; D332
    LDA $0604                   ; D335
    STA $08C8,Y                 ; D338
    STA $0C60,Y                 ; D33B
    LDA $0605                   ; D33E
    STA $08F0,Y                 ; D341
    LDA $0606                   ; D344
    STA $0918,Y                 ; D347
    LDA $0607                   ; D34A
    STA $0940,Y                 ; D34D
    LDA #$00                    ; D350
    STA $0968,Y                 ; D352
    STA $0990,Y                 ; D355
    STA $09B8,Y                 ; D358
    LDA $060F                   ; D35B
    STA $09E0,Y                 ; D35E
    LDA $0612                   ; D361
    STA $0A58,Y                 ; D364
    LDA $0613                   ; D367
    STA $0A80,Y                 ; D36A
    LDA $061C                   ; D36D
    STA $0AA8,Y                 ; D370
    LDA $0621                   ; D373
    STA $0AD0,Y                 ; D376
    LDA $0623                   ; D379
    STA $0AF8,Y                 ; D37C
    LDA $0624                   ; D37F
    AND #$0F                    ; D382
    STA $0B48,Y                 ; D384
    LDA #$00                    ; D387
    STA $0B20,Y                 ; D389
    STA $0B70,Y                 ; D38C
    LDA $0624                   ; D38F
    AND #$F0                    ; D392
    LSR A                       ; D394
    LSR A                       ; D395
    LSR A                       ; D396
    LSR A                       ; D397
    STA $0B98,Y                 ; D398
    LDA $0628                   ; D39B
    STA $0BC0,Y                 ; D39E
    LDA $0629                   ; D3A1
    STA $0BE8,Y                 ; D3A4
    LDA #$00                    ; D3A7
    STA $0C10,Y                 ; D3A9
    LDA #$01                    ; D3AC
    STA $0C88,Y                 ; D3AE
    RTS                         ; D3B1
LD3B2:
    .addr $8000                 ; D3B2
    .addr $8D01                 ; D3B4
    .addr $8000                 ; D3B6
    .addr $8C93                 ; D3B8
LD3BA:
    .byte $03,$03,$0A,$0A
LD3BE:
    JSR FreeObjectSlot          ; D3BE
    RTS                         ; D3C1
ReplaceWithItem:
; by the object's item kind $0AD0: 0 FreeObjectSlot, 1-3 (4 never seen) turn it into an item object (frames $1C-$1E, class $0A80 = 6)
    LDY $0608                   ; D3C2
    LDA $0AD0,Y                 ; D3C5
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
    STA $0800,Y                 ; D3F0
    LDA LD425                   ; D3F3
    STA $08C8,Y                 ; D3F6
    LDA LD426                   ; D3F9
    STA $08F0,Y                 ; D3FC
    LDA LD427                   ; D3FF
    STA $0918,Y                 ; D402
    LDA LD428                   ; D405
    STA $0940,Y                 ; D408
    LDA LD429                   ; D40B
    STA $09E0,Y                 ; D40E
    LDA LD42A                   ; D411
    STA $0A58,Y                 ; D414
    LDA LD42B                   ; D417
    STA $0A80,Y                 ; D41A
    LDA LD42C                   ; D41D
    STA $0AA8,Y                 ; D420
    RTS                         ; D423
LD424:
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
    STA $0800,Y                 ; D430
    LDA LD465                   ; D433
    STA $08C8,Y                 ; D436
    LDA LD466                   ; D439
    STA $08F0,Y                 ; D43C
    LDA LD467                   ; D43F
    STA $0918,Y                 ; D442
    LDA LD468                   ; D445
    STA $0940,Y                 ; D448
    LDA LD469                   ; D44B
    STA $09E0,Y                 ; D44E
    LDA LD46A                   ; D451
    STA $0A58,Y                 ; D454
    LDA LD46B                   ; D457
    STA $0A80,Y                 ; D45A
    LDA LD46C                   ; D45D
    STA $0AA8,Y                 ; D460
    RTS                         ; D463
LD464:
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
    STA $0800,Y                 ; D470
    LDA LD4A5                   ; D473
    STA $08C8,Y                 ; D476
    LDA LD4A6                   ; D479
    STA $08F0,Y                 ; D47C
    LDA LD4A7                   ; D47F
    STA $0918,Y                 ; D482
    LDA LD4A8                   ; D485
    STA $0940,Y                 ; D488
    LDA LD4A9                   ; D48B
    STA $09E0,Y                 ; D48E
    LDA LD4AA                   ; D491
    STA $0A58,Y                 ; D494
    LDA LD4AB                   ; D497
    STA $0A80,Y                 ; D49A
    LDA LD4AC                   ; D49D
    STA $0AA8,Y                 ; D4A0
    RTS                         ; D4A3
LD4A4:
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
    STA $0800,Y                 ; D4B0
    LDA LD4E5                   ; D4B3
    STA $08C8,Y                 ; D4B6
    LDA LD4E6                   ; D4B9
    STA $08F0,Y                 ; D4BC
    LDA LD4E7                   ; D4BF
    STA $0918,Y                 ; D4C2
    LDA LD4E8                   ; D4C5
    STA $0940,Y                 ; D4C8
    LDA LD4E9                   ; D4CB
    STA $09E0,Y                 ; D4CE
    LDA LD4EA                   ; D4D1
    STA $0A58,Y                 ; D4D4
    LDA LD4EB                   ; D4D7
    STA $0A80,Y                 ; D4DA
    LDA LD4EC                   ; D4DD
    STA $0AA8,Y                 ; D4E0
    RTS                         ; D4E3
LD4E4:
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
    LDA $08F0,Y                 ; D4ED
    LSR A                       ; D4F0
    LSR A                       ; D4F1
    LSR A                       ; D4F2
    TAY                         ; D4F3
    LDA LD529,Y                 ; D4F4
    STA $0610                   ; D4F7
    RTS                         ; D4FA
GetTurnDirectionPlus:
; $0610 = byte of the table at $D509 indexed by direction $08F0,Y / 8
    LDA $08F0,Y                 ; D4FB
    LSR A                       ; D4FE
    LSR A                       ; D4FF
    LSR A                       ; D500
    TAY                         ; D501
    LDA LD509,Y                 ; D502
    STA $0610                   ; D505
    RTS                         ; D508
LD509:
    .byte $44,$48,$4C,$50,$54,$58,$5C,$60,$84,$88,$8C,$90,$94,$98,$9C,$A0
    .byte $C4,$C4,$CC,$D0,$D4,$D8,$DC,$E0,$04,$08,$0C,$10,$14,$18,$1C,$20
LD529:
    .byte $BC,$E0,$E4,$E8,$EC,$F0,$F4,$F8,$FC,$20,$24,$28,$2C,$30,$34,$38
    .byte $3C,$60,$64,$68,$6C,$70,$74,$78,$7C,$A0,$A4,$A8,$AC,$B0,$B4,$B8
LD549:
    LDA $0C60,Y                 ; D549
    STA $08C8,Y                 ; D54C
LD54F:
    RTS                         ; D54F
RestoreFrameAfterFlash:
; counts $0C38 down; at zero the frame $08C8 is reset from $0C60
    LDA $0C38,Y                 ; D550
    CMP #$00                    ; D553
    BEQ LD54F                   ; D555
    SEC                         ; D557
    SBC #$01                    ; D558
    STA $0C38,Y                 ; D55A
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
    LDA $0635                   ; D56D
    AND #$01                    ; D570
    BEQ LD56C                   ; D572
    LDA #$00                    ; D574
    STA $061F                   ; D576
    JSR FindObjectTouchingPlayer; D579
    LDA $061F                   ; D57C
    CMP #$00                    ; D57F
    BEQ LD56C                   ; D581
    JSR HandlePlayerContact     ; D583
    RTS                         ; D586
LD587:
    RTS                         ; D587
FindObjectTouchingPlayer:
; slots 0-20 that are active, not hit ($0A80 bit 4) and not class 2: CheckPlayerOverlap until $061F = 1; slot in $0609
    LDY #$00                    ; D588
    STY $0609                   ; D58A
    LDA $065C                   ; D58D
    CMP #$13                    ; D590
    BEQ LD587                   ; D592
LD594:
    LDY $0609                   ; D594
    CPY #$15                    ; D597
    BCS LD587                   ; D599
    LDA $0800,Y                 ; D59B
    AND #$01                    ; D59E
    BEQ LD5BA                   ; D5A0
    LDA $0A80,Y                 ; D5A2
    AND #$10                    ; D5A5
    BNE LD5BA                   ; D5A7
    LDA $0A80,Y                 ; D5A9
    CMP #$02                    ; D5AC
    BEQ LD5BA                   ; D5AE
    JSR CheckPlayerOverlap      ; D5B0
    LDA $061F                   ; D5B3
    CMP #$01                    ; D5B6
    BEQ LD587                   ; D5B8
LD5BA:
    LDY $0609                   ; D5BA
    INY                         ; D5BD
    STY $0609                   ; D5BE
    JMP LD594                   ; D5C1
CheckPlayerOverlap:
; $061F = 1 when |dY| and |dX| to the player are both below the object's size $0AA8 + $065D
    JSR GetPlayerDistanceY      ; D5C4
    LDY $0609                   ; D5C7
    LDA $0AA8,Y                 ; D5CA
    CLC                         ; D5CD
    ADC $065D                   ; D5CE
    CMP $0615                   ; D5D1
    BCC LD5E3                   ; D5D4
    PHA                         ; D5D6
    JSR GetPlayerDistanceX      ; D5D7
    PLA                         ; D5DA
    CMP $0614                   ; D5DB
    BCC LD5E3                   ; D5DE
    JMP LD5E9                   ; D5E0
LD5E3:
    LDA #$00                    ; D5E3
    STA $061F                   ; D5E5
    RTS                         ; D5E8
LD5E9:
    LDA #$01                    ; D5E9
    STA $061F                   ; D5EB
    RTS                         ; D5EE
HandlePlayerContact:
; by class $0A80: 0 enemy (player explodes, DamageObject, LoseLife), 1 enemy shot (explodes, shot freed, LoseLife), 6 item (sound $15; kind 1 gives points, kinds 2-4 never seen)
    LDY $0609                   ; D5EF
    LDA $0A80,Y                 ; D5F2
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
    LDA $065C                   ; D603
    AND #$20                    ; D606
    BNE LD602                   ; D608
    LDA #$01                    ; D60A
    STA $065E                   ; D60C
    LDA $065C                   ; D60F
    ORA #$10                    ; D612
    STA $065C                   ; D614
    JSR DamageObject            ; D617
    LDA $0C10,Y                 ; D61A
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
    LDA $065C                   ; D633
    AND #$20                    ; D636
    BNE LD632                   ; D638
    LDA #$01                    ; D63A
    STA $065E                   ; D63C
    LDA $065C                   ; D63F
    ORA #$10                    ; D642
    STA $065C                   ; D644
    LDY $0609                   ; D647
    JSR FreeObjectSlot          ; D64A
    JSR LoseLife                ; D64D
    RTS                         ; D650
LD651:
    LDA #$15                    ; D651
    STA $0ECD                   ; D653
    LDA $0AD0,Y                 ; D656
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
    STA $0655                   ; D67C
    STA $0661                   ; D67F
    RTS                         ; D682
LD683:
    JSR FreeObjectSlot          ; D683
    LDA #$02                    ; D686
    STA $0655                   ; D688
    STA $0661                   ; D68B
    RTS                         ; D68E
DamageObject:
; hit points $0BC0/$0BE8 minus 1; $0C10 = 1 when they reach zero
    LDA $0BC0,Y                 ; D68F
    SEC                         ; D692
    SBC #$01                    ; D693
    STA $0BC0,Y                 ; D695
    LDA $0BE8,Y                 ; D698
    SBC #$00                    ; D69B
    STA $0BE8,Y                 ; D69D
    LDA $0BC0,Y                 ; D6A0
    ORA $0BE8,Y                 ; D6A3
    BEQ LD6AE                   ; D6A6
    LDA #$00                    ; D6A8
    STA $0C10,Y                 ; D6AA
    RTS                         ; D6AD
LD6AE:
    LDA #$01                    ; D6AE
    STA $0C10,Y                 ; D6B0
    RTS                         ; D6B3
DestroyObject:
; SetObjectExplodeState, then type $1D gets state 3
    JSR SetObjectExplodeState   ; D6B4
    JSR MarkObjectHit           ; D6B7
    RTS                         ; D6BA
LD6BB:
    LDA #$04                    ; D6BB
    STA $0918,Y                 ; D6BD
    RTS                         ; D6C0
LD6C1:
    LDA #$04                    ; D6C1
    STA $0918,Y                 ; D6C3
    RTS                         ; D6C6
LD6C7:
    LDA #$04                    ; D6C7
    STA $0918,Y                 ; D6C9
    RTS                         ; D6CC
LD6CD:
    LDA #$04                    ; D6CD
    STA $0918,Y                 ; D6CF
    RTS                         ; D6D2
LD6D3:
    LDA #$04                    ; D6D3
    STA $0918,Y                 ; D6D5
    RTS                         ; D6D8
LD6D9:
    LDA #$09                    ; D6D9
    STA $0918,Y                 ; D6DB
    RTS                         ; D6DE
SetObjectExplodeState:
; marks the object hit ($0A80 bit 4) and sets its state $0918 by type (9 for most, $10 for type 7)
    LDY $0609                   ; D6DF
    LDA $0A80,Y                 ; D6E2
    ORA #$10                    ; D6E5
    STA $0A80,Y                 ; D6E7
    LDA $0940,Y                 ; D6EA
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
    STA $0918,Y                 ; D73A
    RTS                         ; D73D
LD73E:
    LDA #$09                    ; D73E
    STA $0918,Y                 ; D740
    RTS                         ; D743
LD744:
    LDA #$09                    ; D744
    STA $0918,Y                 ; D746
    RTS                         ; D749
LD74A:
    LDA #$09                    ; D74A
    STA $0918,Y                 ; D74C
    RTS                         ; D74F
LD750:
    LDA #$09                    ; D750
    STA $0918,Y                 ; D752
    RTS                         ; D755
LD756:
    LDA #$10                    ; D756
    STA $0918,Y                 ; D758
    RTS                         ; D75B
LD75C:
    LDA #$09                    ; D75C
    STA $0918,Y                 ; D75E
    RTS                         ; D761
LD762:
    LDA #$09                    ; D762
    STA $0918,Y                 ; D764
    RTS                         ; D767
LD768:
    LDA #$09                    ; D768
    STA $0918,Y                 ; D76A
    RTS                         ; D76D
LD76E:
    LDA #$09                    ; D76E
    STA $0918,Y                 ; D770
    RTS                         ; D773
LD774:
    LDA #$09                    ; D774
    STA $0918,Y                 ; D776
    RTS                         ; D779
LD77A:
    LDA #$09                    ; D77A
    STA $0918,Y                 ; D77C
    RTS                         ; D77F
MarkObjectHit:
; object $0609: sets the hit bit 4 of $0A80; type $1D also gets state 3
    LDY $0609                   ; D780
    LDA $0A80,Y                 ; D783
    ORA #$10                    ; D786
    STA $0A80,Y                 ; D788
    LDA $0940,Y                 ; D78B
    AND #$7F                    ; D78E
    CMP #$1D                    ; D790
    BEQ LD795                   ; D792
    RTS                         ; D794
LD795:
    LDA #$03                    ; D795
    STA $0918,Y                 ; D797
    RTS                         ; D79A
GetPlayerDistanceX:
; |player X $0651 - X $0850 of object $0609| -> $0614
    LDY $0609                   ; D79B
    LDA $0651                   ; D79E
    CMP $0850,Y                 ; D7A1
    BCS LD7B1                   ; D7A4
    LDA $0850,Y                 ; D7A6
    SEC                         ; D7A9
    SBC $0651                   ; D7AA
    STA $0614                   ; D7AD
    RTS                         ; D7B0
LD7B1:
    LDA $0651                   ; D7B1
    SEC                         ; D7B4
    SBC $0850,Y                 ; D7B5
    STA $0614                   ; D7B8
    RTS                         ; D7BB
GetPlayerDistanceY:
; |player Y $0653 - Y $08A0 of object $0609| -> $0615
    LDY $0609                   ; D7BC
    LDA $0653                   ; D7BF
    CMP $08A0,Y                 ; D7C2
    BCS LD7D2                   ; D7C5
    LDA $08A0,Y                 ; D7C7
    SEC                         ; D7CA
    SBC $0653                   ; D7CB
    STA $0615                   ; D7CE
    RTS                         ; D7D1
LD7D2:
    LDA $0653                   ; D7D2
    SEC                         ; D7D5
    SBC $08A0,Y                 ; D7D6
    STA $0615                   ; D7D9
    RTS                         ; D7DC
FlashDamagedObject:
; object $0609 of type $1D (hit but not destroyed): flash timer $0C38 = 8, frame $08C8 = base $0C60 + 2 (RestoreFrameAfterFlash puts it back)
    LDY $0609                   ; D7DD
    LDA $0940,Y                 ; D7E0
    AND #$7F                    ; D7E3
    CMP #$1D                    ; D7E5
    BEQ LD7EA                   ; D7E7
    RTS                         ; D7E9
LD7EA:
    LDA #$08                    ; D7EA
    STA $0C38,Y                 ; D7EC
    LDA $0C60,Y                 ; D7EF
    CLC                         ; D7F2
    ADC #$02                    ; D7F3
    STA $08C8,Y                 ; D7F5
    RTS                         ; D7F8
LD7F9:
    RTS                         ; D7F9
UpdateEnemyFire:
; slots 0-20 with a fire mode $0B98, active, not hit, class not 1 or 6: UpdateEnemyFireTimer
    LDA #$00                    ; D7FA
    STA $0622                   ; D7FC
LD7FF:
    LDY $0622                   ; D7FF
    CPY #$15                    ; D802
    BCS LD7F9                   ; D804
    LDA $0B98,Y                 ; D806
    CMP #$00                    ; D809
    BEQ LD829                   ; D80B
    LDA $0800,Y                 ; D80D
    AND #$01                    ; D810
    BEQ LD829                   ; D812
    LDA $0A80,Y                 ; D814
    CMP #$01                    ; D817
    BEQ LD829                   ; D819
    CMP #$06                    ; D81B
    BEQ LD829                   ; D81D
    LDA $0A80,Y                 ; D81F
    AND #$10                    ; D822
    BNE LD829                   ; D824
    JSR UpdateEnemyFireTimer    ; D826
LD829:
    LDY $0622                   ; D829
    INY                         ; D82C
    STY $0622                   ; D82D
    JMP LD7FF                   ; D830
LD833:
    RTS                         ; D833
UpdateEnemyFireTimer:
; counts $0B20 up to $0AF8; then (up to $0B48 shots unless $0B98 bit 3) AimAtPlayer and SpawnEnemyShot
    LDA $0B98,Y                 ; D834
    AND #$08                    ; D837
    BNE LD843                   ; D839
    LDA $0B70,Y                 ; D83B
    CMP $0B48,Y                 ; D83E
    BEQ LD833                   ; D841
LD843:
    LDA $0B20,Y                 ; D843
    CMP $0AF8,Y                 ; D846
    BEQ LD854                   ; D849
    CLC                         ; D84B
    ADC #$01                    ; D84C
    STA $0B20,Y                 ; D84E
    JMP LD833                   ; D851
LD854:
    LDA #$00                    ; D854
    STA $0B20,Y                 ; D856
    LDA $0B70,Y                 ; D859
    CLC                         ; D85C
    ADC #$01                    ; D85D
    STA $0B70,Y                 ; D85F
    JSR MapBank0ForAim          ; D862
    JSR AimAtPlayer             ; D865
    JSR MapRoundBank            ; D868
    JSR SpawnEnemyShot          ; D86B
    RTS                         ; D86E
AimAtPlayer:
; direction from enemy $0622 to the player -> $0626 (Divide32by16 and the table at $8E28, then the quadrant)
    JSR GetAimDistanceX         ; D86F
    JSR GetAimDistanceY         ; D872
    LDA $0614                   ; D875
    CMP $0615                   ; D878
    BEQ LD887                   ; D87B
    JSR SetUpAimDivide          ; D87D
    JSR Divide32by16            ; D880
    JSR GetAimAngle             ; D883
    RTS                         ; D886
LD887:
    LDA #$20                    ; D887
    STA $0626                   ; D889
    RTS                         ; D88C
GetAimDistanceX:
; |player X - X of enemy $0622| -> $0614, side in $0624
    LDY $0622                   ; D88D
    LDA $0651                   ; D890
    CMP $0850,Y                 ; D893
    BCS LD8A8                   ; D896
    LDA $0850,Y                 ; D898
    SEC                         ; D89B
    SBC $0651                   ; D89C
    STA $0614                   ; D89F
    LDA #$01                    ; D8A2
    STA $0624                   ; D8A4
    RTS                         ; D8A7
LD8A8:
    LDA $0651                   ; D8A8
    SEC                         ; D8AB
    SBC $0850,Y                 ; D8AC
    STA $0614                   ; D8AF
    LDA #$00                    ; D8B2
    STA $0624                   ; D8B4
    RTS                         ; D8B7
GetAimDistanceY:
; |player Y - Y of enemy $0622| -> $0615, side bit in $0624
    LDY $0622                   ; D8B8
    LDA $0653                   ; D8BB
    CMP $08A0,Y                 ; D8BE
    BCS LD8CE                   ; D8C1
    LDA $08A0,Y                 ; D8C3
    SEC                         ; D8C6
    SBC $0653                   ; D8C7
    STA $0615                   ; D8CA
    RTS                         ; D8CD
LD8CE:
    LDA $0653                   ; D8CE
    SEC                         ; D8D1
    SBC $08A0,Y                 ; D8D2
    STA $0615                   ; D8D5
    LDA $0624                   ; D8D8
    EOR #$03                    ; D8DB
    STA $0624                   ; D8DD
    RTS                         ; D8E0
SetUpAimDivide:
; the smaller of $0614/$0615 * 256 / the larger, into the Divide32by16 operands; $0625 = which is larger
    LDA $0614                   ; D8E1
    CMP $0615                   ; D8E4
    BCS LD909                   ; D8E7
    LDA #$00                    ; D8E9
    STA $0625                   ; D8EB
    LDA $0614                   ; D8EE
    STA $61                     ; D8F1
    LDA #$00                    ; D8F3
    STA $60                     ; D8F5
    STA $62                     ; D8F7
    STA $63                     ; D8F9
    LDA $0615                   ; D8FB
    STA $64                     ; D8FE
    LDA #$00                    ; D900
    STA $65                     ; D902
    STA $66                     ; D904
    STA $67                     ; D906
    RTS                         ; D908
LD909:
    LDA #$01                    ; D909
    STA $0625                   ; D90B
    LDA $0615                   ; D90E
    STA $61                     ; D911
    LDA #$00                    ; D913
    STA $60                     ; D915
    STA $62                     ; D917
    STA $63                     ; D919
    LDA $0614                   ; D91B
    STA $64                     ; D91E
    LDA #$00                    ; D920
    STA $65                     ; D922
    STA $66                     ; D924
    STA $67                     ; D926
    RTS                         ; D928
GetAimAngle:
; quotient $60 -> angle from the table at $8E28, mirrored and offset by the quadrant $0624 -> $0626
    LDY $60                     ; D929
    LDA $8E28,Y                 ; D92B
    STA $0626                   ; D92E
    LDA $0624                   ; D931
    CMP #$01                    ; D934
    BEQ LD94F                   ; D936
    CMP #$03                    ; D938
    BEQ LD94F                   ; D93A
    LDA $0625                   ; D93C
    CMP #$00                    ; D93F
    BNE LD95F                   ; D941
    LDA #$40                    ; D943
    SEC                         ; D945
    SBC $0626                   ; D946
    STA $0626                   ; D949
    JMP LD95F                   ; D94C
LD94F:
    LDA $0625                   ; D94F
    CMP #$00                    ; D952
    BEQ LD95F                   ; D954
    LDA #$40                    ; D956
    SEC                         ; D958
    SBC $0626                   ; D959
    STA $0626                   ; D95C
LD95F:
    LDA $0624                   ; D95F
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
    LDA $0626                   ; D973
    CLC                         ; D976
    ADC #$40                    ; D977
    STA $0626                   ; D979
    RTS                         ; D97C
LD97D:
    LDA $0626                   ; D97D
    CLC                         ; D980
    ADC #$80                    ; D981
    STA $0626                   ; D983
    RTS                         ; D986
LD987:
    LDA $0626                   ; D987
    CLC                         ; D98A
    ADC #$C0                    ; D98B
    STA $0626                   ; D98D
    RTS                         ; D990
MapBank0ForAim:
; $32 = 0 and SetBank8000, for UpdateEnemyFireTimer
    LDA #$00                    ; D991
    STA $32                     ; D993
    JMP SetBank8000             ; D995
LD998:
    RTS                         ; D998
SpawnEnemyShot:
; first free slot 0-20: InitEnemyShot
    LDA #$00                    ; D999
    STA $0627                   ; D99B
LD99E:
    LDY $0627                   ; D99E
    CPY #$15                    ; D9A1
    BCS LD998                   ; D9A3
    LDA $0800,Y                 ; D9A5
    AND #$01                    ; D9A8
    BNE LD9B0                   ; D9AA
    JSR InitEnemyShot           ; D9AC
    RTS                         ; D9AF
LD9B0:
    LDY $0627                   ; D9B0
    INY                         ; D9B3
    STY $0627                   ; D9B4
    JMP LD99E                   ; D9B7
InitEnemyShot:
; type $1C, frame $28, class 1, direction $0626, at the X/Y of enemy $0622
    LDY $0627                   ; D9BA
    LDA LDA06                   ; D9BD
    STA $0800,Y                 ; D9C0
    LDA LDA07                   ; D9C3
    STA $08C8,Y                 ; D9C6
    LDA LDA08                   ; D9C9
    STA $0918,Y                 ; D9CC
    LDA LDA09                   ; D9CF
    STA $0940,Y                 ; D9D2
    LDA LDA0A                   ; D9D5
    STA $09E0,Y                 ; D9D8
    LDA LDA0B                   ; D9DB
    STA $0A58,Y                 ; D9DE
    LDA LDA0C                   ; D9E1
    STA $0A80,Y                 ; D9E4
    LDA $0626                   ; D9E7
    STA $08F0,Y                 ; D9EA
    LDY $0622                   ; D9ED
    LDA $0850,Y                 ; D9F0
    LDY $0627                   ; D9F3
    STA $0850,Y                 ; D9F6
    LDY $0622                   ; D9F9
    LDA $08A0,Y                 ; D9FC
    LDY $0627                   ; D9FF
    STA $08A0,Y                 ; DA02
    RTS                         ; DA05
LDA06:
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
    .byte $01,$03
LDA0E:
    RTS                         ; DA0E
CheckShotHits:
; on frames with $0635 bit 0 clear: for player shots in slots 25-39, FindObjectHitByShot then HandleShotHit
    LDA $0635                   ; DA0F
    AND #$01                    ; DA12
    BNE LDA0E                   ; DA14
    LDA #$00                    ; DA16
    STA $061F                   ; DA18
    LDA #$19                    ; DA1B
    STA $0620                   ; DA1D
LDA20:
    LDY $0620                   ; DA20
    CPY #$28                    ; DA23
    BEQ LDA0E                   ; DA25
    LDA $0800,Y                 ; DA27
    AND #$01                    ; DA2A
    BEQ LDA3B                   ; DA2C
    JSR FindObjectHitByShot     ; DA2E
    LDA $061F                   ; DA31
    CMP #$01                    ; DA34
    BNE LDA3B                   ; DA36
    JSR HandleShotHit           ; DA38
LDA3B:
    LDY $0620                   ; DA3B
    INY                         ; DA3E
    STY $0620                   ; DA3F
    JMP LDA20                   ; DA42
LDA45:
    RTS                         ; DA45
FindObjectHitByShot:
; slots 0-20 with $0C88 = 1 and not hit: CheckShotOverlap until $061F = 1
    LDY #$00                    ; DA46
    STY $0609                   ; DA48
LDA4B:
    LDY $0609                   ; DA4B
    CPY #$15                    ; DA4E
    BCS LDA45                   ; DA50
    LDA $0C88,Y                 ; DA52
    CMP #$01                    ; DA55
    BNE LDA6A                   ; DA57
    LDA $0A80,Y                 ; DA59
    AND #$10                    ; DA5C
    BNE LDA6A                   ; DA5E
    JSR CheckShotOverlap        ; DA60
    LDA $061F                   ; DA63
    CMP #$01                    ; DA66
    BEQ LDA45                   ; DA68
LDA6A:
    LDY $0609                   ; DA6A
    INY                         ; DA6D
    STY $0609                   ; DA6E
    JMP LDA4B                   ; DA71
CheckShotOverlap:
; $061F = 1 when |dY| and |dX| between shot $0620 and object $0609 are below the sum of their sizes $0AA8
    JSR GetShotDistanceY        ; DA74
    LDY $0609                   ; DA77
    LDA $0AA8,Y                 ; DA7A
    LDY $0620                   ; DA7D
    CLC                         ; DA80
    ADC $0AA8,Y                 ; DA81
    CMP $0615                   ; DA84
    BCC LDA96                   ; DA87
    PHA                         ; DA89
    JSR GetShotDistanceX        ; DA8A
    PLA                         ; DA8D
    CMP $0614                   ; DA8E
    BCC LDA96                   ; DA91
    JMP LDA9C                   ; DA93
LDA96:
    LDA #$00                    ; DA96
    STA $061F                   ; DA98
    RTS                         ; DA9B
LDA9C:
    LDA #$01                    ; DA9C
    STA $061F                   ; DA9E
    RTS                         ; DAA1
GetShotDistanceX:
; |X of shot $0620 - X of object $0609| -> $0614
    LDY $0620                   ; DAA2
    LDA $0850,Y                 ; DAA5
    LDY $0609                   ; DAA8
    CMP $0850,Y                 ; DAAB
    BCS LDAC1                   ; DAAE
    LDY $0609                   ; DAB0
    LDA $0850,Y                 ; DAB3
    LDY $0620                   ; DAB6
    SEC                         ; DAB9
    SBC $0850,Y                 ; DABA
    STA $0614                   ; DABD
    RTS                         ; DAC0
LDAC1:
    LDY $0620                   ; DAC1
    LDA $0850,Y                 ; DAC4
    LDY $0609                   ; DAC7
    SEC                         ; DACA
    SBC $0850,Y                 ; DACB
    STA $0614                   ; DACE
    RTS                         ; DAD1
GetShotDistanceY:
; |Y of shot $0620 - Y of object $0609| -> $0615
    LDY $0620                   ; DAD2
    LDA $08A0,Y                 ; DAD5
    LDY $0609                   ; DAD8
    CMP $08A0,Y                 ; DADB
    BCS LDAF1                   ; DADE
    LDY $0609                   ; DAE0
    LDA $08A0,Y                 ; DAE3
    LDY $0620                   ; DAE6
    SEC                         ; DAE9
    SBC $08A0,Y                 ; DAEA
    STA $0615                   ; DAED
    RTS                         ; DAF0
LDAF1:
    LDY $0620                   ; DAF1
    LDA $08A0,Y                 ; DAF4
    LDY $0609                   ; DAF7
    SEC                         ; DAFA
    SBC $08A0,Y                 ; DAFB
    STA $0615                   ; DAFE
    RTS                         ; DB01
HandleShotHit:
; class 0 objects: shot removed (ReleaseShotCount, FreeObjectSlot), DamageObject; when destroyed DestroyObject and AddEnemyScore
    LDY $0609                   ; DB02
    LDA $0A80,Y                 ; DB05
    CMP #$00                    ; DB08
    BEQ LDB0D                   ; DB0A
    RTS                         ; DB0C
LDB0D:
    LDY $0620                   ; DB0D
    JSR ReleaseShotCount        ; DB10
    JSR FreeObjectSlot          ; DB13
    LDY $0609                   ; DB16
    JSR DamageObject            ; DB19
    LDA $0C10,Y                 ; DB1C
    CMP #$01                    ; DB1F
    BEQ LDB27                   ; DB21
    JSR FlashDamagedObject      ; DB23
    RTS                         ; DB26
LDB27:
    JSR DestroyObject           ; DB27
    JSR AddEnemyScore           ; DB2A
    RTS                         ; DB2D
    .byte $60
LDB2F:
    RTS                         ; DB2F
CheckBombHits:
; slots 22-23 with class 5: FindGroundObjectHitByBomb
    LDA #$00                    ; DB30
    STA $061F                   ; DB32
    LDY #$16                    ; DB35
    STY $0620                   ; DB37
LDB3A:
    LDY $0620                   ; DB3A
    CPY #$18                    ; DB3D
    BCS LDB2F                   ; DB3F
    LDA $0800,Y                 ; DB41
    AND #$01                    ; DB44
    BEQ LDB63                   ; DB46
    LDA $0A80,Y                 ; DB48
    AND #$10                    ; DB4B
    BNE LDB63                   ; DB4D
    LDA $0A80,Y                 ; DB4F
    CMP #$05                    ; DB52
    BNE LDB63                   ; DB54
    JSR FindGroundObjectHitByBomb; DB56
    LDA $061F                   ; DB59
    CMP #$01                    ; DB5C
    BNE LDB63                   ; DB5E
    JSR HandleBombHit           ; DB60
LDB63:
    LDY $0620                   ; DB63
    INY                         ; DB66
    STY $0620                   ; DB67
    JMP LDB3A                   ; DB6A
LDB6D:
    RTS                         ; DB6D
FindGroundObjectHitByBomb:
; slots 0-20 of class 2 not yet hit: CheckBombOverlap until $061F = 1
    LDY #$00                    ; DB6E
    STY $0609                   ; DB70
LDB73:
    LDY $0609                   ; DB73
    CPY #$15                    ; DB76
    BCS LDB6D                   ; DB78
    LDA $0A80,Y                 ; DB7A
    AND #$10                    ; DB7D
    BNE LDB92                   ; DB7F
    LDA $0A80,Y                 ; DB81
    CMP #$02                    ; DB84
    BNE LDB92                   ; DB86
    JSR CheckBombOverlap        ; DB88
    LDA $061F                   ; DB8B
    CMP #$01                    ; DB8E
    BEQ LDB6D                   ; DB90
LDB92:
    LDY $0609                   ; DB92
    INY                         ; DB95
    STY $0609                   ; DB96
    JMP LDB73                   ; DB99
CheckBombOverlap:
; $061F = 1 when |dY| between bomb $0620 and object $0609 is below the bomb's size $0AA8 added to itself (the X test is never seen running)
    JSR GetShotDistanceY        ; DB9C
    LDY $0620                   ; DB9F
    LDA $0AA8,Y                 ; DBA2
    CLC                         ; DBA5
    ADC $0AA8,Y                 ; DBA6
    CMP $0615                   ; DBA9
    BCC LDBBB                   ; DBAC
    PHA                         ; DBAE
    JSR GetShotDistanceX        ; DBAF
    PLA                         ; DBB2
    CMP $0614                   ; DBB3
    BCC LDBBB                   ; DBB6
    JMP LDBC1                   ; DBB8
LDBBB:
    LDA #$00                    ; DBBB
    STA $061F                   ; DBBD
    RTS                         ; DBC0
LDBC1:
    LDA #$01                    ; DBC1
    STA $061F                   ; DBC3
    RTS                         ; DBC6
HandleBombHit:
; class 2 object $0609: bomb $0620 freed, $065A/$065B = 0, DamageObject; when destroyed DestroyObject and AddEnemyScore
    LDY $0609                   ; DBC7
    LDA $0A80,Y                 ; DBCA
    CMP #$02                    ; DBCD
    BEQ LDBD2                   ; DBCF
    RTS                         ; DBD1
LDBD2:
    LDY $0620                   ; DBD2
    JSR FreeObjectSlot          ; DBD5
    LDA #$00                    ; DBD8
    STA $065A                   ; DBDA
    STA $065B                   ; DBDD
    LDY $0609                   ; DBE0
    JSR DamageObject            ; DBE3
    LDA $0C10,Y                 ; DBE6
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
    STA $0700,Y                 ; DBFF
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
    STA $46                     ; DC12
    LDA #$D0                    ; DC14
    STA $48                     ; DC16
    LDA #$00                    ; DC18
    STA $47                     ; DC1A
    STA $49                     ; DC1C
    LDA #$29                    ; DC1E
    STA $40                     ; DC20
    JSR DrawMetasprite          ; DC22
    JSR MapRoundBank            ; DC25
    RTS                         ; DC28
LDC29:
    .byte $08,$0F,$18,$00,$08,$0D,$18,$08,$08,$0F,$18,$18,$08,$0F,$18,$20
    .byte $08,$0F,$18,$28,$08,$0F,$18,$30,$08,$0F,$18,$38,$10,$0E,$18,$00
    .byte $10,$0F,$18,$08,$80,$FF
AddEnemyScore:
; 50 points to the current player's score ($0404/$0405 or $0406/$0407) and AddFiftyPoints
    LDA $0401                   ; DC4F
    CMP #$01                    ; DC52
    BEQ LDC59                   ; DC54
    JMP LDC6E                   ; DC56
LDC59:
    LDA $0404                   ; DC59
    CLC                         ; DC5C
    ADC #$32                    ; DC5D
    STA $0404                   ; DC5F
    LDA $0405                   ; DC62
    ADC #$00                    ; DC65
    STA $0405                   ; DC67
    JSR AddFiftyPoints          ; DC6A
    RTS                         ; DC6D
LDC6E:
    LDA $0406                   ; DC6E
    CLC                         ; DC71
    ADC #$32                    ; DC72
    STA $0406                   ; DC74
    LDA $0407                   ; DC77
    ADC #$00                    ; DC7A
    STA $0407                   ; DC7C
    JSR AddFiftyPoints          ; DC7F
    RTS                         ; DC82
AddLife:
; current player's lives $0402/$0403 + 1, at most 9 (item kind 2 in HandlePlayerContact)
    LDA $0401                   ; DC83
    CMP #$01                    ; DC86
    BEQ LDC8D                   ; DC88
    JMP LDC9C                   ; DC8A
LDC8D:
    LDA $0402                   ; DC8D
    CMP #$09                    ; DC90
    BEQ LDC9B                   ; DC92
    CLC                         ; DC94
    ADC #$01                    ; DC95
    STA $0402                   ; DC97
    RTS                         ; DC9A
LDC9B:
    RTS                         ; DC9B
LDC9C:
    LDA $0403                   ; DC9C
    CMP #$09                    ; DC9F
    BEQ LDCAA                   ; DCA1
    CLC                         ; DCA3
    ADC #$01                    ; DCA4
    STA $0403                   ; DCA6
    RTS                         ; DCA9
LDCAA:
    RTS                         ; DCAA
LoseLife:
; current player's lives $0402/$0403 minus 1; at zero: game over ($062E, timer $0100), or in a two-player game player 1's game-over message ($0632)
    LDA $0401                   ; DCAB
    CMP #$01                    ; DCAE
    BEQ LDCB5                   ; DCB0
    JMP LDCF5                   ; DCB2
LDCB5:
    LDA $0402                   ; DCB5
    SEC                         ; DCB8
    SBC #$01                    ; DCB9
    STA $0402                   ; DCBB
    CMP #$00                    ; DCBE
    BEQ LDCD5                   ; DCC0
    RTS                         ; DCC2
LDCC3:
    LDA #$01                    ; DCC3
    STA $062E                   ; DCC5
    LDA LDD15                   ; DCC8
    STA $062F                   ; DCCB
    LDA LDD16                   ; DCCE
    STA $0630                   ; DCD1
    RTS                         ; DCD4
LDCD5:
    LDA $0400                   ; DCD5
    CMP #$01                    ; DCD8
    BEQ LDCC3                   ; DCDA
    LDA #$01                    ; DCDC
    STA $0646                   ; DCDE
    LDA #$01                    ; DCE1
    STA $0632                   ; DCE3
    LDA LDCF3                   ; DCE6
    STA $0633                   ; DCE9
    LDA LDCF4                   ; DCEC
    STA $0634                   ; DCEF
    RTS                         ; DCF2
LDCF3:
    .byte $00
LDCF4:
    .byte $01
LDCF5:
    LDA $0403                   ; DCF5
    SEC                         ; DCF8
    SBC #$01                    ; DCF9
    STA $0403                   ; DCFB
    CMP #$00                    ; DCFE
    BEQ LDD03                   ; DD00
    RTS                         ; DD02
LDD03:
    LDA #$01                    ; DD03
    STA $062E                   ; DD05
    LDA LDD15                   ; DD08
    STA $062F                   ; DD0B
    LDA LDD16                   ; DD0E
    STA $0630                   ; DD11
    RTS                         ; DD14
LDD15:
    .byte $00
LDD16:
    .byte $01
LDD17:
    RTS                         ; DD17
UpdateGameOver:
; while $062E is set: metasprite $35 at $80/$70 for $062F/$0630 frames; then stops the sound and runs scene 3 (top scores)
    LDA $062E                   ; DD18
    BEQ LDD17                   ; DD1B
    LDA $062F                   ; DD1D
    ORA $0630                   ; DD20
    BEQ LDD4C                   ; DD23
    LDA $062F                   ; DD25
    SEC                         ; DD28
    SBC #$01                    ; DD29
    STA $062F                   ; DD2B
    LDA $0630                   ; DD2E
    SBC #$00                    ; DD31
    STA $0630                   ; DD33
    JSR ResetBank8000           ; DD36
    LDA #$80                    ; DD39
    STA $46                     ; DD3B
    LDA #$70                    ; DD3D
    STA $48                     ; DD3F
    LDA #$35                    ; DD41
    STA $40                     ; DD43
    JSR DrawMetasprite          ; DD45
    JSR MapRoundBank            ; DD48
    RTS                         ; DD4B
LDD4C:
    LDA #$FE                    ; DD4C
    STA $0ECD                   ; DD4E
    JSR UpdateSound             ; DD51
    LDA #$03                    ; DD54
    STA $30                     ; DD56
    JSR ClearPaletteToBlack     ; DD58
    JMP RunScene                ; DD5B
LDD5E:
    RTS                         ; DD5E
UpdateRoundClear:
; while $062B is set: waits $062C/$062D frames, then the next round $0601 from the table at $DE26 and restarts Main (code never seen running)
    LDA $062B                   ; DD5F
    CMP #$00                    ; DD62
    BEQ LDD5E                   ; DD64
    LDA $062C                   ; DD66
    ORA $062D                   ; DD69
    BEQ LDD80                   ; DD6C
    LDA $062C                   ; DD6E
    SEC                         ; DD71
    SBC #$01                    ; DD72
    STA $062C                   ; DD74
    LDA $062D                   ; DD77
    SBC #$00                    ; DD7A
    STA $062D                   ; DD7C
    RTS                         ; DD7F
LDD80:
    LDY $0601                   ; DD80
    LDA LDE26,Y                 ; DD83
    STA $0601                   ; DD86
    LDA $0601                   ; DD89
    CMP #$00                    ; DD8C
    BEQ LDDBA                   ; DD8E
    LDY $0601                   ; DD90
    LDA LDE22,Y                 ; DD93
    STA $80                     ; DD96
    LDA #$00                    ; DD98
    STA $062B                   ; DD9A
    LDA #$FE                    ; DD9D
    STA $0ECD                   ; DD9F
    JSR UpdateSound             ; DDA2
    LDA #$00                    ; DDA5
    STA $33                     ; DDA7
    LDX #$FF                    ; DDA9
    TXS                         ; DDAB
    LDA #$08                    ; DDAC
    STA $0510                   ; DDAE
    STA PPUCTRL                 ; DDB1
    JSR ClearPaletteToBlack     ; DDB4
    JMP Main                    ; DDB7
LDDBA:
    LDA $0400                   ; DDBA
    CMP #$01                    ; DDBD
    BNE LDDC4                   ; DDBF
    JMP LDE0B                   ; DDC1
LDDC4:
    LDA $0401                   ; DDC4
    CMP #$02                    ; DDC7
    BNE LDDCE                   ; DDC9
    JMP LDE0B                   ; DDCB
LDDCE:
    LDA #$02                    ; DDCE
    STA $0401                   ; DDD0
    LDA #$00                    ; DDD3
    STA $0655                   ; DDD5
    LDA #$03                    ; DDD8
    STA $0656                   ; DDDA
    LDA #$00                    ; DDDD
    STA $0661                   ; DDDF
    LDA #$00                    ; DDE2
    STA $0601                   ; DDE4
    STA $80                     ; DDE7
    LDA #$00                    ; DDE9
    STA $062B                   ; DDEB
    LDA #$FE                    ; DDEE
    STA $0ECD                   ; DDF0
    JSR UpdateSound             ; DDF3
    LDA #$00                    ; DDF6
    STA $33                     ; DDF8
    LDX #$FF                    ; DDFA
    TXS                         ; DDFC
    LDA #$08                    ; DDFD
    STA $0510                   ; DDFF
    STA PPUCTRL                 ; DE02
    JSR ClearPaletteToBlack     ; DE05
    JMP Main                    ; DE08
LDE0B:
    LDA #$00                    ; DE0B
    STA $062B                   ; DE0D
    LDA #$FE                    ; DE10
    STA $0ECD                   ; DE12
    JSR UpdateSound             ; DE15
    LDA #$03                    ; DE18
    STA $30                     ; DE1A
    JSR ClearPaletteToBlack     ; DE1C
    JMP RunScene                ; DE1F
LDE22:
    .byte $00,$01,$02,$03
LDE26:
    .byte $01,$02,$03,$00
SetBank8000:
    STA VT_PRG_8000             ; DE2A
    RTS                         ; DE2D
MapBank0At8000:
    LDA #$00                    ; DE2E
    STA $32                     ; DE30
    STA VT_PRG_8000             ; DE32
    RTS                         ; DE35
MapSceneBank:
    LDA $31                     ; DE36
    STA $32                     ; DE38
    STA VT_PRG_8000             ; DE3A
    RTS                         ; DE3D
RunScene:
    LDA $0510                   ; DE3E
    AND #$7F                    ; DE41
    STA PPUCTRL                 ; DE43
    LDA #$00                    ; DE46
    STA PPUMASK                 ; DE48
    LDA PPUSTATUS               ; DE4B
    LDA $50                     ; DE4E
    STA $54                     ; DE50
    LDA $52                     ; DE52
    STA $55                     ; DE54
    LDA $58                     ; DE56
    STA $5C                     ; DE58
    LDA $5A                     ; DE5A
    STA $5D                     ; DE5C
    JSR MapBank0At8000          ; DE5E
    LDA $30                     ; DE61
    TAY                         ; DE63
    LDA $8F29,Y                 ; DE64
    STA $31                     ; DE67
    JSR LoadScenePalette        ; DE69
    JSR DrawSceneScreens        ; DE6C
    JSR LoadSceneChrBanks       ; DE6F
    JSR MapBank0At8000          ; DE72
    LDA $30                     ; DE75
    ASL A                       ; DE77
    TAY                         ; DE78
    LDA #$DE                    ; DE79
    PHA                         ; DE7B
    LDA #$8F                    ; DE7C
    PHA                         ; DE7E
    LDA $8F2D,Y                 ; DE7F
    STA $00                     ; DE82
    LDA $8F2E,Y                 ; DE84
    STA $01                     ; DE87
    JSR MapSceneBank            ; DE89
    JMP ($0000)                 ; DE8C
    .byte $EA
    JSR UploadPaletteNow        ; DE90
    JSR MapBank0At8000          ; DE93
    LDA $30                     ; DE96
    ASL A                       ; DE98
    TAY                         ; DE99
    LDA #$DE                    ; DE9A
    PHA                         ; DE9C
    LDA #$B0                    ; DE9D
    PHA                         ; DE9F
    LDA $8F35,Y                 ; DEA0
    STA $00                     ; DEA3
    LDA $8F36,Y                 ; DEA5
    STA $01                     ; DEA8
    JSR MapSceneBank            ; DEAA
    JMP ($0000)                 ; DEAD
    .byte $EA
    JSR ClearPaletteToBlack     ; DEB1
    LDA $54                     ; DEB4
    STA $50                     ; DEB6
    LDA $55                     ; DEB8
    STA $52                     ; DEBA
    LDA $5C                     ; DEBC
    STA $58                     ; DEBE
    LDA $5D                     ; DEC0
    STA $5A                     ; DEC2
    RTS                         ; DEC4
LoadScenePalette:
    LDA $30                     ; DEC5
    ASL A                       ; DEC7
    TAY                         ; DEC8
    LDA $8F4D,Y                 ; DEC9
    STA $0A                     ; DECC
    LDA $8F4E,Y                 ; DECE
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
    LDA $30                     ; DF7E
    ASL A                       ; DF80
    TAY                         ; DF81
    LDA $8F3D,Y                 ; DF82
    STA $06                     ; DF85
    LDA $8F3E,Y                 ; DF87
    STA $07                     ; DF8A
    JSR MapSceneBank            ; DF8C
    JSR DrawVramBlockList       ; DF8F
    RTS                         ; DF92
LoadSceneChrBanks:
; scene $30: list from the table at $8F45 -> LoadChrBankList
    JSR MapBank0At8000          ; DF93
    LDA $30                     ; DF96
    ASL A                       ; DF98
    TAY                         ; DF99
    LDA $8F45,Y                 ; DF9A
    STA $06                     ; DF9D
    LDA $8F46,Y                 ; DF9F
    STA $07                     ; DFA2
    JSR MapSceneBank            ; DFA4
    JSR LoadChrBankList         ; DFA7
    RTS                         ; DFAA
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
