; Dragon's Tail -- bank $19E, file $33C000-$33DFFF, CPU $C000-$DFFF
; code 4645 bytes, CPU data 1069, graphics 0, untouched 3757
.segment "BANK_19E"

    .byte $0C
LC001:
    .addr LC025                 ; C001
    .addr LC03D                 ; C003
    .addr LC055                 ; C005
; data region $33C007-$33C024 (table): bank 19E: object frame record pointer table read by DrawObject ($C001 + index * 2), 18 words up to the first record at $C025
    .addr LC06D                 ; C007
    .addr LC095                 ; C009
    .addr LC0B9                 ; C00B
    .addr LC0DD                 ; C00D
    .addr LC145                 ; C00F
    .addr LC169                 ; C011
    .addr LC18D                 ; C013
    .addr LC1F1                 ; C015
    .addr LC245                 ; C017
    .addr LC2D9                 ; C019
    .addr LC31D                 ; C01B
    .addr LC3A1                 ; C01D
    .addr LC409                 ; C01F
    .addr LC431                 ; C021
    .addr LC455                 ; C023
LC025:
    .byte $00,$00
    .addr LC105                 ; C027
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08,$15,$01
    .byte $00,$00,$00,$00
LC03D:
    .byte $00,$00
    .addr LC105                 ; C03F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08,$15,$01
    .byte $00,$00,$01,$00
LC055:
    .byte $00,$00
    .addr LC105                 ; C057
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$08,$08,$00,$00,$08,$08,$15,$01
    .byte $00,$00,$02,$00
LC06D:
; data region $33C06D-$33C07E (table): bank 19E: frame record at $C06D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr LC105                 ; C06F
    .addr LC115                 ; C071
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$15
; data region $33C080-$33C094 (sprite): bank 19E: frame record at $C06D: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$03,$01,$00,$08,$04,$01,$08,$00,$05,$01,$08,$08,$06
    .byte $01,$10,$00,$07,$01
LC095:
; data region $33C095-$33C0A6 (table): bank 19E: frame record at $C095 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr LC105                 ; C097
    .addr LC115                 ; C099
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$15
; data region $33C0A8-$33C0B8 (sprite): bank 19E: frame record at $C095: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$08,$01,$00,$08,$09,$01,$08,$00,$0A,$01,$08,$08,$0B
    .byte $01
LC0B9:
; data region $33C0B9-$33C0CA (table): bank 19E: frame record at $C0B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr LC105                 ; C0BB
    .addr LC115                 ; C0BD
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$15
; data region $33C0CC-$33C0DC (sprite): bank 19E: frame record at $C0B9: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$0C,$01,$00,$08,$0D,$01,$08,$00,$0E,$01,$08,$08,$0F
    .byte $01
LC0DD:
; data region $33C0DD-$33C0EE (table): bank 19E: frame record at $C0DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00
    .addr LC115                 ; C0E1
    .byte $00,$00,$00,$00,$00,$00,$08,$28,$00,$00,$08,$28,$15
; data region $33C0F0-$33C103 (sprite): bank 19E: frame record at $C0DD: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$10,$01,$00,$08,$11,$01,$00,$10,$12,$01,$00,$18,$13
    .byte $01
LC101:
    .byte $00
LC102:
    .byte $20,$14,$01
LC105:
    .byte $0E,$16,$17,$27,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC115:
    .byte $0E,$19,$29,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC145:
    .byte $40,$00,$00,$00
    .addr LC1C1                 ; C149
    .byte $00,$00,$00,$00,$05,$04,$0B,$0C,$05,$04,$0B,$0C,$06,$04,$FB,$FC
    .byte $00,$01,$FB,$04,$00,$41,$03,$FC,$00,$81,$03,$04,$00,$C1
LC169:
    .byte $40,$00,$00,$00
    .addr LC1C1                 ; C16D
    .byte $00,$00,$00,$00,$05,$04,$0B,$0C,$05,$04,$0B,$0C,$06,$04,$FB,$FC
    .byte $01,$01,$FB,$04,$01,$41,$03,$FC,$01,$81,$03,$04,$02,$01
LC18D:
    .byte $40,$00,$00,$00
    .addr LC1C1                 ; C191
    .byte $00,$00,$00,$00,$05,$04,$0B,$0C,$05,$04,$0B,$0C,$06,$04,$FB,$FC
    .byte $03,$01,$FB,$04,$03,$41,$03,$FC,$04,$01,$03,$04,$05,$01,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC1C1:
    .byte $0E,$07,$27,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC1F1:
    .byte $80,$00
    .addr LC299                 ; C1F3
    .byte $00,$00
    .addr LC2B9                 ; C1F7
    .byte $00,$00,$00,$00,$10,$48,$00,$00,$10,$48,$1C,$10,$00,$00,$00,$02
    .byte $00,$08,$01,$02,$00,$10,$02,$02,$00,$18,$03,$02,$00,$28,$01,$02
    .byte $00,$30,$04,$02,$00,$38,$03,$02,$00,$40,$05,$02,$08,$00,$06,$02
    .byte $08,$08,$07,$02,$08,$10,$08,$02,$08,$18,$09,$02,$08,$28,$06,$02
    .byte $08,$30,$0A,$02,$08,$38,$09,$02,$08,$40,$0B,$02
LC245:
; data region $33C245-$33C256 (table): bank 19E: frame record at $C245 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $80,$00,$00,$00,$00,$00
    .addr LC2B9                 ; C24B
    .byte $00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$1C
; data region $33C258-$33C298 (sprite): bank 19E: frame record at $C245: count byte at +$13 and 16 4-byte sprite entries read by the sprite-record drawer
    .byte $10,$F8,$E0,$0C,$02,$F8,$E8,$0D,$02,$F8,$F0,$0E,$02,$F8,$F8,$0F
    .byte $02,$F8,$00,$10,$02,$F8,$08,$11,$02,$F8,$10,$12,$02,$F8,$18,$13
    .byte $02,$00,$E0,$14,$02,$00,$E8,$15,$02,$00,$F0,$16,$02,$00,$F8,$17
    .byte $02,$00,$00,$18,$02,$00,$08,$19,$02,$00,$10,$1A,$02,$00,$18,$1B
    .byte $02
LC299:
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC2B9:
    .byte $0E,$01,$21,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC2D9:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr LC391                 ; C2E1
    .byte $00,$00,$10,$30,$00,$00,$10,$30,$18,$0C,$00,$00,$00,$03,$00,$08
    .byte $01,$03,$00,$10,$02,$03,$00,$18,$03,$03,$00,$20,$04,$03,$00,$28
    .byte $05,$03,$08,$00,$06,$03,$08,$08,$07,$03,$08,$10,$08,$03,$08,$18
    .byte $09,$03,$08,$20,$0A,$03,$08,$28,$0B,$03
LC31D:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr LC391                 ; C325
    .byte $00,$00,$10,$30,$00,$00,$10,$30,$18,$0C,$00,$00,$0C,$03,$00,$08
    .byte $0D,$03,$00,$10,$0E,$03,$00,$18,$0F,$03,$00,$20,$10,$03,$00,$28
    .byte $11,$03,$08,$00,$12,$03,$08,$08,$13,$03,$08,$10,$14,$03,$08,$18
    .byte $15,$03,$08,$20,$16,$03,$08,$28,$17,$03,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC391:
    .byte $0E,$19,$29,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC3A1:
; data region $33C3A1-$33C3B2 (table): bank 19E: frame record at $C3A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$00,$00,$00,$00,$00,$00
    .addr LC3F9                 ; C3A9
    .byte $00,$00,$08,$28,$00,$00,$08,$28,$05
; data region $33C3B4-$33C3C8 (sprite): bank 19E: frame record at $C3A1: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$00,$03,$00,$08,$01,$03,$00,$10,$02,$03,$00,$18,$03
    .byte $03,$00,$20,$04,$03,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E
LC3F9:
    .byte $0E
; data region $33C3FA-$33C408 (palette): bank 19E: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $C3F9 in the headers of record(s) $C3A1
    .byte $0E,$0E,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC409:
; data region $33C409-$33C41A (table): bank 19E: frame record at $C409 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C40B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$0D
; data region $33C41C-$33C430 (sprite): bank 19E: frame record at $C409: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$00,$00,$00,$08,$01,$00,$08,$00,$02,$00,$08,$08,$03
    .byte $00,$10,$00,$04,$00
LC431:
; data region $33C431-$33C442 (table): bank 19E: frame record at $C431 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C433
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$0D
; data region $33C444-$33C454 (sprite): bank 19E: frame record at $C431: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$05,$00,$00,$08,$06,$00,$08,$00,$07,$00,$08,$08,$08
    .byte $00
LC455:
; data region $33C455-$33C466 (table): bank 19E: frame record at $C455 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C457
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10,$0D
; data region $33C468-$33C478 (sprite): bank 19E: frame record at $C455: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$09,$00,$00,$08,$0A,$00,$08,$00,$0B,$00,$08,$08,$0C
    .byte $00
LC479:
    .byte $0E
; data region $33C47A-$33C488 (palette): bank 19E: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $C479 in the headers of record(s) $C409, $C431, $C455
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$19,$29,$20,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
RunPlayStates:
; StateMajor $4x: dispatches on its low nibble (title, wait for A, play, pause, crash, stage clear)
    LDA StateMajor              ; C4B9
    AND #$0F                    ; C4BB
    JSR JumpTableA              ; C4BD
    .word State40               ; C4C0
    .word State41               ; C4C2
    .word State42               ; C4C4
    .word State43               ; C4C6
    .word State44               ; C4C8
; data region $33C4CA-$33C4CB (table): jump table of 6 words after JSR JumpTableA at $C4BD (bank 19E), entries 5 not taken in recorded play; their targets $C577 decoded as code
    .word State45               ; C4CA
State40:
    LDA #$88                    ; C4CC
    STA PPUCTRL_Shadow          ; C4CE
    LDA PPUMASK_Shadow          ; C4D0
    ORA #$1E                    ; C4D2
    STA PPUMASK_Shadow          ; C4D4
    LDA #$40                    ; C4D6
    STA Reg2010_Shadow          ; C4D8
    JSR ClearObjectsAndSprites  ; C4DA
    LDA #$00                    ; C4DD
    STA $55                     ; C4DF
    LDA #$00                    ; C4E1
    STA $58                     ; C4E3
    STA $59                     ; C4E5
    LDA #$02                    ; C4E7
    STA $52                     ; C4E9
    JSR LoadStage               ; C4EB
    JSR DrawStageTitleNumber    ; C4EE
    LDA #$FE                    ; C4F1
    STA $07CD                   ; C4F3
    LDA #$41                    ; C4F6
    JSR SetStateMajor           ; C4F8
    RTS                         ; C4FB
State41:
    LDA PadPressed              ; C4FC
    AND #$80                    ; C4FE
    BNE LC503                   ; C500
    RTS                         ; C502
LC503:
    LDA #$00                    ; C503
    STA $07CD                   ; C505
    JSR ClearObjectsAndSprites  ; C508
    LDA #$01                    ; C50B
    STA $52                     ; C50D
    JSR LoadStage               ; C50F
    JSR InitFlameCounter        ; C512
    JSR LoadWallBlocks          ; C515
    JSR DrawFlameCounter        ; C518
    JSR DrawStageNumber         ; C51B
    JSR InitDragon              ; C51E
    LDA #$00                    ; C521
    STA $05B8                   ; C523
    LDA #$00                    ; C526
    STA $05B9                   ; C528
    JSR PlaceFlame              ; C52B
    JSR SpawnFlameObject        ; C52E
    JSR CalcSegmentScreenAddrs  ; C531
    LDA #$42                    ; C534
    JSR SetStateMajor           ; C536
    RTS                         ; C539
State42:
    LDA PadPressed              ; C53A
    AND #$01                    ; C53C
    BEQ LC546                   ; C53E
    JSR TurnRight               ; C540
    JMP LC567                   ; C543
LC546:
    LDA PadPressed              ; C546
    AND #$02                    ; C548
    BEQ LC552                   ; C54A
    JSR TurnLeft                ; C54C
    JMP LC567                   ; C54F
LC552:
    LDA PadPressed              ; C552
    AND #$04                    ; C554
    BEQ LC55E                   ; C556
    JSR TurnDown                ; C558
    JMP LC567                   ; C55B
LC55E:
    LDA PadPressed              ; C55E
    AND #$08                    ; C560
    BEQ LC567                   ; C562
    JSR TurnUp                  ; C564
LC567:
    LDA PadPressed              ; C567
    AND #$10                    ; C569
    BEQ LC571                   ; C56B
    JSR EnterPause              ; C56D
    RTS                         ; C570
LC571:
    JSR UpdateDragon            ; C571
    RTS                         ; C574
State43:
    RTS                         ; C575
State44:
    RTS                         ; C576
State45:
    LDA #$00                    ; C577
    STA $05B2                   ; C579
    RTS                         ; C57C
InitDragon:
; 5 segments moving left, tiles $55 (head), $59, $5F (tail) at Y $38, X $C8-$E8; length $05B1 = 5, step delay $05A1 = $10, flame list empty
    LDA #$00                    ; C57D
    STA EVTType                 ; C57F
    STA $0801                   ; C582
    STA $0802                   ; C585
    STA $0803                   ; C588
    STA $0804                   ; C58B
    LDA #$FF                    ; C58E
    STA $0805                   ; C590
    LDA #$55                    ; C593
    STA $0900                   ; C595
    LDA #$59                    ; C598
    STA $0901                   ; C59A
    STA $0902                   ; C59D
    STA $0903                   ; C5A0
    LDA #$5F                    ; C5A3
    STA $0904                   ; C5A5
    LDA #$FF                    ; C5A8
    STA $0905                   ; C5AA
    LDA #$C8                    ; C5AD
    STA $0A00                   ; C5AF
    LDA #$38                    ; C5B2
    STA $0A01                   ; C5B4
    LDA #$D0                    ; C5B7
    STA $0A02                   ; C5B9
    LDA #$38                    ; C5BC
    STA $0A03                   ; C5BE
    LDA #$D8                    ; C5C1
    STA $0A04                   ; C5C3
    LDA #$38                    ; C5C6
    STA $0A05                   ; C5C8
    LDA #$E0                    ; C5CB
    STA $0A06                   ; C5CD
    LDA #$38                    ; C5D0
    STA $0A07                   ; C5D2
    LDA #$E8                    ; C5D5
    STA $0A08                   ; C5D7
    LDA #$38                    ; C5DA
    STA $0A09                   ; C5DC
    LDA #$FF                    ; C5DF
    STA $0A0A                   ; C5E1
    LDA #$05                    ; C5E4
    STA $05B1                   ; C5E6
    LDA #$00                    ; C5E9
    STA $05A2                   ; C5EB
    STA $05A3                   ; C5EE
    STA $05B3                   ; C5F1
    LDA #$10                    ; C5F4
    STA $05A1                   ; C5F6
    LDA #$FF                    ; C5F9
    STA $08F0                   ; C5FB
    LDA #$00                    ; C5FE
    STA $05BA                   ; C600
    RTS                         ; C603
UpdateDragon:
; unless crashed ($05BA) or not started ($05B3): counts $05A2 up to $05A1, then CalcTailScreenAddr, CheckHeadMove, MoveDragon, CalcSegmentScreenAddrs
    LDA $05BA                   ; C604
    CMP #$01                    ; C607
    BEQ LC64B                   ; C609
    LDA $05B3                   ; C60B
    CMP #$00                    ; C60E
    BEQ LC64B                   ; C610
    LDA $05A3                   ; C612
    CMP #$01                    ; C615
    BEQ LC628                   ; C617
    LDA $05A2                   ; C619
    CMP $05A1                   ; C61C
    BCS LC642                   ; C61F
    CLC                         ; C621
    ADC #$01                    ; C622
    STA $05A2                   ; C624
    RTS                         ; C627
LC628:
    JSR CalcTailScreenAddr      ; C628
    LDA #$00                    ; C62B
    STA $05A0                   ; C62D
    JSR CheckHeadMove           ; C630
    LDA #$00                    ; C633
    STA $05A2                   ; C635
    STA $05A3                   ; C638
    JSR MoveDragon              ; C63B
    JSR CalcSegmentScreenAddrs  ; C63E
    RTS                         ; C641
LC642:
    LDA EVTType                 ; C642
    STA $05A4                   ; C645
    JMP LC628                   ; C648
LC64B:
    RTS                         ; C64B
CalcSegmentScreenAddrs:
; for each segment: PPU address $2000 + (Y/8)*32 + X/8 into $0B02+2n/$0B03+2n; sets $05B2
    LDA #$01                    ; C64C
    STA $05B2                   ; C64E
    LDY #$00                    ; C651
    LDX #$00                    ; C653
LC655:
    LDA $0A00,Y                 ; C655
    CMP #$FF                    ; C658
    BNE LC65D                   ; C65A
    RTS                         ; C65C
LC65D:
    LSR A                       ; C65D
    LSR A                       ; C65E
    LSR A                       ; C65F
    STA $0590                   ; C660
    LDA $0A01,Y                 ; C663
    LSR A                       ; C666
    LSR A                       ; C667
    LSR A                       ; C668
    STA $0591                   ; C669
    LDA $0591                   ; C66C
    STA $0585                   ; C66F
    LDA #$20                    ; C672
    STA $0583                   ; C674
    JSR MultiplyByAdding        ; C677
    LDA $0581                   ; C67A
    CLC                         ; C67D
    ADC $0590                   ; C67E
    STA $0581                   ; C681
    LDA $0582                   ; C684
    ADC #$20                    ; C687
    STA $0582                   ; C689
    LDA $0582                   ; C68C
    STA $0B02,Y                 ; C68F
    LDA $0581                   ; C692
    STA $0B03,Y                 ; C695
    INY                         ; C698
    INY                         ; C699
    INX                         ; C69A
    JMP LC655                   ; C69B
MultiplyByAdding:
; $0581/$0582 = $0583 * $0585 by repeated addition
    LDA #$00                    ; C69E
    STA $0581                   ; C6A0
    STA $0582                   ; C6A3
    LDA $0585                   ; C6A6
    CMP #$00                    ; C6A9
    BEQ LC6C4                   ; C6AB
LC6AD:
    LDA $0583                   ; C6AD
    CLC                         ; C6B0
    ADC $0581                   ; C6B1
    STA $0581                   ; C6B4
    LDA $0582                   ; C6B7
    ADC #$00                    ; C6BA
    STA $0582                   ; C6BC
    DEC $0585                   ; C6BF
    BNE LC6AD                   ; C6C2
LC6C4:
    RTS                         ; C6C4
MoveDragon:
; ShiftSegmentDirections, ShiftSegmentPositions (moves the head 8 pixels), SetSegmentTiles
    LDA $05A4                   ; C6C5
    STA $0592                   ; C6C8
    JSR ShiftSegmentDirections  ; C6CB
    JSR ShiftSegmentPositions   ; C6CE
    JSR SetSegmentTiles         ; C6D1
    RTS                         ; C6D4
ShiftSegmentDirections:
; moves the direction list down one place and puts the new direction $05A4 at the head
    LDY #$00                    ; C6D5
LC6D7:
    LDA EVTType,Y               ; C6D7
    CMP #$FF                    ; C6DA
    BEQ LC6E2                   ; C6DC
    INY                         ; C6DE
    JMP LC6D7                   ; C6DF
LC6E2:
    TYA                         ; C6E2
    PHA                         ; C6E3
    DEY                         ; C6E4
    TYA                         ; C6E5
    TAX                         ; C6E6
    DEY                         ; C6E7
LC6E8:
    LDA EVTType,Y               ; C6E8
    STA EVTType,X               ; C6EB
    DEX                         ; C6EE
    DEY                         ; C6EF
    CPY #$FF                    ; C6F0
    BEQ LC6F7                   ; C6F2
    JMP LC6E8                   ; C6F4
LC6F7:
    LDA $0592                   ; C6F7
    STA EVTType                 ; C6FA
    PLA                         ; C6FD
    TAY                         ; C6FE
    DEY                         ; C6FF
    TYA                         ; C700
    TAX                         ; C701
    DEY                         ; C702
    LDA EVTType,Y               ; C703
    STA EVTType,X               ; C706
    RTS                         ; C709
ShiftSegmentPositions:
; moves the X/Y list down one pair and steps the head 8 pixels in its direction
    LDY #$02                    ; C70A
    LDX #$00                    ; C70C
LC70E:
    LDA $0A00,Y                 ; C70E
    CMP #$FF                    ; C711
    BEQ LC71C                   ; C713
    INY                         ; C715
    INY                         ; C716
    INX                         ; C717
    INX                         ; C718
    JMP LC70E                   ; C719
LC71C:
    DEY                         ; C71C
    DEX                         ; C71D
LC71E:
    LDA $0A00,X                 ; C71E
    STA $0A00,Y                 ; C721
    DEY                         ; C724
    DEX                         ; C725
    CPX #$FF                    ; C726
    BEQ LC72D                   ; C728
    JMP LC71E                   ; C72A
LC72D:
    LDA EVTType                 ; C72D
    STA $0592                   ; C730
    CMP #$00                    ; C733
    BEQ LC743                   ; C735
    CMP #$01                    ; C737
    BEQ LC74D                   ; C739
    CMP #$02                    ; C73B
    BEQ LC757                   ; C73D
    CMP #$03                    ; C73F
    BEQ LC761                   ; C741
LC743:
    LDA $0A00                   ; C743
    SEC                         ; C746
    SBC #$08                    ; C747
    STA $0A00                   ; C749
    RTS                         ; C74C
LC74D:
    LDA $0A00                   ; C74D
    CLC                         ; C750
    ADC #$08                    ; C751
    STA $0A00                   ; C753
    RTS                         ; C756
LC757:
    LDA $0A01                   ; C757
    SEC                         ; C75A
    SBC #$08                    ; C75B
    STA $0A01                   ; C75D
    RTS                         ; C760
LC761:
    LDA $0A01                   ; C761
    CLC                         ; C764
    ADC #$08                    ; C765
    STA $0A01                   ; C767
    RTS                         ; C76A
SetSegmentTiles:
; picks each segment's tile ($0900+n) from the offsets to its neighbours; head tile $55 + direction, tail $5F + direction
    LDY #$00                    ; C76B
    LDX #$01                    ; C76D
LC76F:
    LDA EVTType,X               ; C76F
    STA $0592                   ; C772
    LDA $0A00,Y                 ; C775
    STA $0597                   ; C778
    LDA $0A01,Y                 ; C77B
    STA $0598                   ; C77E
    LDA $0A02,Y                 ; C781
    STA $059D                   ; C784
    LDA $0A03,Y                 ; C787
    STA $059E                   ; C78A
    LDA $0A04,Y                 ; C78D
    STA $0599                   ; C790
    LDA $0A05,Y                 ; C793
    STA $059A                   ; C796
    LDA $059D                   ; C799
    CMP #$FF                    ; C79C
    BNE LC7A3                   ; C79E
    JMP LC8F4                   ; C7A0
LC7A3:
    LDA $0597                   ; C7A3
    SEC                         ; C7A6
    SBC $0599                   ; C7A7
    STA $059B                   ; C7AA
    LDA $0598                   ; C7AD
    SEC                         ; C7B0
    SBC $059A                   ; C7B1
    STA $059C                   ; C7B4
    LDA $059B                   ; C7B7
    CMP #$F0                    ; C7BA
    BNE LC7C1                   ; C7BC
    JMP LC8CE                   ; C7BE
LC7C1:
    LDA $059B                   ; C7C1
    CMP #$10                    ; C7C4
    BNE LC7CB                   ; C7C6
    JMP LC8D6                   ; C7C8
LC7CB:
    LDA $059C                   ; C7CB
    CMP #$F0                    ; C7CE
    BNE LC7D5                   ; C7D0
    JMP LC8DE                   ; C7D2
LC7D5:
    LDA $059C                   ; C7D5
    CMP #$10                    ; C7D8
    BNE LC7DF                   ; C7DA
    JMP LC8E6                   ; C7DC
LC7DF:
    LDA $059B                   ; C7DF
    CMP #$F8                    ; C7E2
    BNE LC7E9                   ; C7E4
    JMP LC7EC                   ; C7E6
LC7E9:
    JMP LC85D                   ; C7E9
LC7EC:
    LDA $059C                   ; C7EC
    CMP #$08                    ; C7EF
    BEQ LC7F7                   ; C7F1
    CMP #$F8                    ; C7F3
    BEQ LC82A                   ; C7F5
LC7F7:
    LDA $0592                   ; C7F7
    CMP #$00                    ; C7FA
    BEQ LC80A                   ; C7FC
    CMP #$01                    ; C7FE
    BEQ LC812                   ; C800
    CMP #$02                    ; C802
    BEQ LC81A                   ; C804
    CMP #$03                    ; C806
    BEQ LC822                   ; C808
LC80A:
    LDA #$5E                    ; C80A
    STA $0900,X                 ; C80C
    JMP LC8EE                   ; C80F
LC812:
    LDA #$5E                    ; C812
    STA $0900,X                 ; C814
    JMP LC8EE                   ; C817
LC81A:
    LDA #$5D                    ; C81A
    STA $0900,X                 ; C81C
    JMP LC8EE                   ; C81F
LC822:
    LDA #$5D                    ; C822
    STA $0900,X                 ; C824
    JMP LC8EE                   ; C827
LC82A:
    LDA $0592                   ; C82A
    CMP #$00                    ; C82D
    BEQ LC83D                   ; C82F
    CMP #$01                    ; C831
    BEQ LC845                   ; C833
    CMP #$02                    ; C835
    BEQ LC84D                   ; C837
    CMP #$03                    ; C839
    BEQ LC855                   ; C83B
LC83D:
    LDA #$5C                    ; C83D
    STA $0900,X                 ; C83F
    JMP LC8EE                   ; C842
LC845:
    LDA #$5C                    ; C845
    STA $0900,X                 ; C847
    JMP LC8EE                   ; C84A
LC84D:
    LDA #$5B                    ; C84D
    STA $0900,X                 ; C84F
    JMP LC8EE                   ; C852
LC855:
; data region $33C855-$33C85C (code): bank 19E $C855-$C85D: reached from the not-taken side of BEQ $C837
    LDA #$5B                    ; C855
    STA $0900,X                 ; C857
    JMP LC8EE                   ; C85A
LC85D:
    LDA $059C                   ; C85D
    CMP #$08                    ; C860
    BEQ LC868                   ; C862
    CMP #$F8                    ; C864
    BEQ LC89B                   ; C866
LC868:
    LDA $0592                   ; C868
    CMP #$00                    ; C86B
    BEQ LC87B                   ; C86D
    CMP #$01                    ; C86F
    BEQ LC883                   ; C871
    CMP #$02                    ; C873
    BEQ LC88B                   ; C875
    CMP #$03                    ; C877
    BEQ LC893                   ; C879
LC87B:
    LDA #$5B                    ; C87B
    STA $0900,X                 ; C87D
    JMP LC8EE                   ; C880
LC883:
    LDA #$5B                    ; C883
    STA $0900,X                 ; C885
    JMP LC8EE                   ; C888
LC88B:
    LDA #$5C                    ; C88B
    STA $0900,X                 ; C88D
    JMP LC8EE                   ; C890
LC893:
    LDA #$5C                    ; C893
    STA $0900,X                 ; C895
    JMP LC8EE                   ; C898
LC89B:
    LDA $0592                   ; C89B
    CMP #$00                    ; C89E
    BEQ LC8AE                   ; C8A0
    CMP #$01                    ; C8A2
    BEQ LC8B6                   ; C8A4
    CMP #$02                    ; C8A6
    BEQ LC8BE                   ; C8A8
    CMP #$03                    ; C8AA
    BEQ LC8C6                   ; C8AC
LC8AE:
    LDA #$5D                    ; C8AE
    STA $0900,X                 ; C8B0
    JMP LC8EE                   ; C8B3
LC8B6:
    LDA #$5D                    ; C8B6
    STA $0900,X                 ; C8B8
    JMP LC8EE                   ; C8BB
LC8BE:
    LDA #$5E                    ; C8BE
    STA $0900,X                 ; C8C0
    JMP LC8EE                   ; C8C3
LC8C6:
    LDA #$5E                    ; C8C6
    STA $0900,X                 ; C8C8
    JMP LC8EE                   ; C8CB
LC8CE:
    LDA #$59                    ; C8CE
    STA $0900,X                 ; C8D0
    JMP LC8EE                   ; C8D3
LC8D6:
    LDA #$59                    ; C8D6
    STA $0900,X                 ; C8D8
    JMP LC8EE                   ; C8DB
LC8DE:
    LDA #$5A                    ; C8DE
    STA $0900,X                 ; C8E0
    JMP LC8EE                   ; C8E3
LC8E6:
    LDA #$5A                    ; C8E6
    STA $0900,X                 ; C8E8
    JMP LC8EE                   ; C8EB
LC8EE:
    INX                         ; C8EE
    INY                         ; C8EF
    INY                         ; C8F0
    JMP LC76F                   ; C8F1
LC8F4:
    LDA EVTType                 ; C8F4
    CLC                         ; C8F7
    ADC #$55                    ; C8F8
    STA $0900                   ; C8FA
    LDA $07FF,X                 ; C8FD
    CLC                         ; C900
    ADC #$5F                    ; C901
    STA $08FF,X                 ; C903
    LDA #$FF                    ; C906
    STA $0900,X                 ; C908
    RTS                         ; C90B
CalcTailScreenAddr:
; PPU address of the last segment into $0B00/$0B01
    LDY #$00                    ; C90C
LC90E:
    LDA $0A00,Y                 ; C90E
    CMP #$FF                    ; C911
    BEQ LC91A                   ; C913
    INY                         ; C915
    INY                         ; C916
    JMP LC90E                   ; C917
LC91A:
    LDA $09FE,Y                 ; C91A
    LSR A                       ; C91D
    LSR A                       ; C91E
    LSR A                       ; C91F
    STA $0590                   ; C920
    LDA $09FF,Y                 ; C923
    LSR A                       ; C926
    LSR A                       ; C927
    LSR A                       ; C928
    STA $0591                   ; C929
    LDA $0591                   ; C92C
    STA $0585                   ; C92F
    LDA #$20                    ; C932
    STA $0583                   ; C934
    JSR MultiplyByAdding        ; C937
    LDA $0581                   ; C93A
    CLC                         ; C93D
    ADC $0590                   ; C93E
    STA $0581                   ; C941
    LDA $0582                   ; C944
    ADC #$20                    ; C947
    STA $0582                   ; C949
    LDA $0582                   ; C94C
    STA $0B00                   ; C94F
    LDA $0581                   ; C952
    STA $0B01                   ; C955
    RTS                         ; C958
TurnRight:
; starts the dragon ($05B3); unless it moves left or right, requests direction 1 ($05A3/$05A4)
    LDA #$01                    ; C959
    STA $05B3                   ; C95B
    LDA EVTType                 ; C95E
    CMP #$01                    ; C961
    BNE LC966                   ; C963
    RTS                         ; C965
LC966:
    LDA EVTType                 ; C966
    CMP #$00                    ; C969
    BNE LC96E                   ; C96B
    RTS                         ; C96D
LC96E:
    LDA #$01                    ; C96E
    STA $05A3                   ; C970
    LDA #$01                    ; C973
    STA $05A4                   ; C975
    RTS                         ; C978
TurnLeft:
; starts the dragon; unless it moves right or left, requests direction 0
    LDA #$01                    ; C979
    STA $05B3                   ; C97B
    LDA EVTType                 ; C97E
    CMP #$00                    ; C981
    BNE LC986                   ; C983
    RTS                         ; C985
LC986:
    LDA EVTType                 ; C986
    CMP #$01                    ; C989
    BNE LC98E                   ; C98B
    RTS                         ; C98D
LC98E:
    LDA #$01                    ; C98E
    STA $05A3                   ; C990
    LDA #$00                    ; C993
    STA $05A4                   ; C995
    RTS                         ; C998
TurnUp:
; starts the dragon; unless it moves up or down, requests direction 2
    LDA #$01                    ; C999
    STA $05B3                   ; C99B
    LDA EVTType                 ; C99E
    CMP #$02                    ; C9A1
    BNE LC9A6                   ; C9A3
    RTS                         ; C9A5
LC9A6:
    LDA EVTType                 ; C9A6
    CMP #$03                    ; C9A9
    BNE LC9AE                   ; C9AB
    RTS                         ; C9AD
LC9AE:
    LDA #$01                    ; C9AE
    STA $05A3                   ; C9B0
    LDA #$02                    ; C9B3
    STA $05A4                   ; C9B5
    RTS                         ; C9B8
TurnDown:
; starts the dragon; unless it moves down or up, requests direction 3
    LDA #$01                    ; C9B9
    STA $05B3                   ; C9BB
    LDA EVTType                 ; C9BE
    CMP #$03                    ; C9C1
    BNE LC9C6                   ; C9C3
    RTS                         ; C9C5
LC9C6:
    LDA EVTType                 ; C9C6
    CMP #$02                    ; C9C9
    BNE LC9CE                   ; C9CB
    RTS                         ; C9CD
LC9CE:
    LDA #$01                    ; C9CE
    STA $05A3                   ; C9D0
    LDA #$03                    ; C9D3
    STA $05A4                   ; C9D5
    RTS                         ; C9D8
CheckHeadMove:
; next head position into $059B/$059C: crash at the edges (X $10/$F0, Y $30/$D8), on its own body or a wall block; on a flame: grows, counts it and places a new one
    LDA $0A00                   ; C9D9
    STA $059B                   ; C9DC
    LDA $0A01                   ; C9DF
    STA $059C                   ; C9E2
    LDA $05A4                   ; C9E5
    CMP #$00                    ; C9E8
    BEQ LC9F8                   ; C9EA
    CMP #$01                    ; C9EC
    BEQ LCA0B                   ; C9EE
    CMP #$02                    ; C9F0
    BEQ LCA1E                   ; C9F2
    CMP #$03                    ; C9F4
    BEQ LCA31                   ; C9F6
LC9F8:
    LDA $0A00                   ; C9F8
    SEC                         ; C9FB
    SBC #$08                    ; C9FC
    STA $059B                   ; C9FE
    CMP #$10                    ; CA01
    BEQ LCA08                   ; CA03
    JMP LCA44                   ; CA05
LCA08:
    JMP StartCrash              ; CA08
LCA0B:
    LDA $0A00                   ; CA0B
    CLC                         ; CA0E
    ADC #$08                    ; CA0F
    STA $059B                   ; CA11
    CMP #$F0                    ; CA14
    BEQ LCA1B                   ; CA16
    JMP LCA44                   ; CA18
LCA1B:
    JMP StartCrash              ; CA1B
LCA1E:
    LDA $0A01                   ; CA1E
    SEC                         ; CA21
    SBC #$08                    ; CA22
    STA $059C                   ; CA24
    CMP #$30                    ; CA27
    BEQ LCA2E                   ; CA29
    JMP LCA44                   ; CA2B
LCA2E:
    JMP StartCrash              ; CA2E
LCA31:
    LDA $0A01                   ; CA31
    CLC                         ; CA34
    ADC #$08                    ; CA35
    STA $059C                   ; CA37
    CMP #$D8                    ; CA3A
    BEQ LCA41                   ; CA3C
    JMP LCA44                   ; CA3E
LCA41:
    JMP StartCrash              ; CA41
LCA44:
    LDA $059B                   ; CA44
    STA $05B8                   ; CA47
    LDA $059C                   ; CA4A
    STA $05B9                   ; CA4D
    LDY #$00                    ; CA50
LCA52:
    LDA $0A00,Y                 ; CA52
    CMP #$FF                    ; CA55
    BNE LCA5C                   ; CA57
    JMP LCA77                   ; CA59
LCA5C:
    CMP $059B                   ; CA5C
    BNE LCA64                   ; CA5F
    JMP LCA67                   ; CA61
LCA64:
    JMP LCA72                   ; CA64
LCA67:
    LDA $0A01,Y                 ; CA67
    CMP $059C                   ; CA6A
    BNE LCA72                   ; CA6D
    JMP StartCrash              ; CA6F
LCA72:
    INY                         ; CA72
    INY                         ; CA73
    JMP LCA52                   ; CA74
LCA77:
    LDY #$00                    ; CA77
LCA79:
    LDA $0E00,Y                 ; CA79
    CMP #$FF                    ; CA7C
    BNE LCA83                   ; CA7E
    JMP LCA9D                   ; CA80
LCA83:
    CMP $059B                   ; CA83
    BNE LCA8B                   ; CA86
    JMP LCA8E                   ; CA88
LCA8B:
    JMP LCA99                   ; CA8B
LCA8E:
    LDA $0F00,Y                 ; CA8E
    CMP $059C                   ; CA91
    BNE LCA99                   ; CA94
    JMP StartCrash              ; CA96
LCA99:
    INY                         ; CA99
    JMP LCA79                   ; CA9A
LCA9D:
    LDY #$00                    ; CA9D
LCA9F:
    LDA $08F0,Y                 ; CA9F
    CMP #$FF                    ; CAA2
    BNE LCAA9                   ; CAA4
    JMP LCAE0                   ; CAA6
LCAA9:
    CMP $059B                   ; CAA9
    BEQ LCAB1                   ; CAAC
    JMP LCADB                   ; CAAE
LCAB1:
    LDA $08F1,Y                 ; CAB1
    CMP $059C                   ; CAB4
    BEQ LCABC                   ; CAB7
    JMP LCADB                   ; CAB9
LCABC:
    JSR ClearFlameList          ; CABC
    JSR PlaceNextFlame          ; CABF
    JSR GrowDragon              ; CAC2
    LDA #$01                    ; CAC5
    STA $05C6                   ; CAC7
    LDA #$00                    ; CACA
    STA $05C7                   ; CACC
    JSR CountFlame              ; CACF
    JSR DrawFlameCounter        ; CAD2
    JSR CheckStageClear         ; CAD5
    JMP LCAE0                   ; CAD8
LCADB:
    INY                         ; CADB
    INY                         ; CADC
    JMP LCA9F                   ; CADD
LCAE0:
    RTS                         ; CAE0
StartCrash:
; state $44, $05BA = 1, segment counter $05BB = 0, SpawnCrashObject
    LDA #$44                    ; CAE1
    JSR SetStateMajor           ; CAE3
    LDA #$01                    ; CAE6
    STA $05BA                   ; CAE8
    LDA #$00                    ; CAEB
    STA $05BB                   ; CAED
    JSR SpawnCrashObject        ; CAF0
    RTS                         ; CAF3
SpawnFlameObject:
; object type 0 at the first flame position ($08F0/$08F1) in slot 0
    LDA #$00                    ; CAF4
    STA $0502                   ; CAF6
    LDA #$00                    ; CAF9
    STA $0503                   ; CAFB
    LDA #$00                    ; CAFE
    STA $0504                   ; CB00
    LDA #$00                    ; CB03
    STA $0505                   ; CB05
    LDA $08F1                   ; CB08
    STA $0506                   ; CB0B
    LDA #$00                    ; CB0E
    STA $0507                   ; CB10
    LDA $08F0                   ; CB13
    STA $0508                   ; CB16
    LDA #$00                    ; CB19
    STA $0509                   ; CB1B
    LDA #$01                    ; CB1E
    STA $050A                   ; CB20
    LDA #$00                    ; CB23
    STA $050B                   ; CB25
    LDA #$FF                    ; CB28
    STA $050C                   ; CB2A
    LDA #$00                    ; CB2D
    STA $050D                   ; CB2F
    LDA #$0A                    ; CB32
    STA $050E                   ; CB34
    LDA #$0C                    ; CB37
    STA $050F                   ; CB39
    LDA #$01                    ; CB3C
    STA $0510                   ; CB3E
    LDA #$00                    ; CB41
    STA $0511                   ; CB43
    LDA #$02                    ; CB46
    STA $04                     ; CB48
    LDA #$05                    ; CB4A
    STA $05                     ; CB4C
    JSR EmptyStub               ; CB4E
    JSR SpawnObjectSlot0        ; CB51
    RTS                         ; CB54
PlaceFlame:
; random position (X $20-$E8, Y $38-$D0, multiples of 8) not on a flame, the dragon, a wall block or the head's next cell; AddFlamePosition
    JSR RandomNext              ; CB55
    LDA RandomSeed              ; CB58
    AND #$F8                    ; CB5A
    CMP #$D8                    ; CB5C
    BCS PlaceFlame              ; CB5E
    CMP #$38                    ; CB60
    BCC PlaceFlame              ; CB62
    STA $059C                   ; CB64
LCB67:
    JSR RandomNext              ; CB67
    LDA RandomSeed              ; CB6A
    AND #$F8                    ; CB6C
    CMP #$F0                    ; CB6E
    BCS LCB67                   ; CB70
    CMP #$20                    ; CB72
    BCC LCB67                   ; CB74
    STA $059B                   ; CB76
    LDA #$00                    ; CB79
    STA $0587                   ; CB7B
    JSR CheckPosOnFlame         ; CB7E
    LDA $0587                   ; CB81
    CMP #$01                    ; CB84
    BNE LCB8B                   ; CB86
    JMP PlaceFlame              ; CB88
LCB8B:
    LDA #$00                    ; CB8B
    STA $0587                   ; CB8D
    JSR CheckPosOnDragon        ; CB90
    LDA $0587                   ; CB93
    CMP #$01                    ; CB96
    BNE LCB9D                   ; CB98
    JMP PlaceFlame              ; CB9A
LCB9D:
    LDA #$00                    ; CB9D
    STA $0587                   ; CB9F
    JSR CheckPosOnWall          ; CBA2
    LDA $0587                   ; CBA5
    CMP #$01                    ; CBA8
    BNE LCBAF                   ; CBAA
    JMP PlaceFlame              ; CBAC
LCBAF:
    LDA $059B                   ; CBAF
    CMP $05B8                   ; CBB2
    BNE LCBC2                   ; CBB5
    LDA $059C                   ; CBB7
    CMP $05B9                   ; CBBA
    BNE LCBC2                   ; CBBD
    JMP PlaceFlame              ; CBBF
LCBC2:
    JSR AddFlamePosition        ; CBC2
    RTS                         ; CBC5
CheckPosOnFlame:
; $0587 = 1 if $059B/$059C is in the flame list $08F0
    LDY #$00                    ; CBC6
LCBC8:
    LDA $08F0,Y                 ; CBC8
    CMP #$FF                    ; CBCB
    BNE LCBD0                   ; CBCD
    RTS                         ; CBCF
LCBD0:
    CMP $059B                   ; CBD0
    BEQ LCBD8                   ; CBD3
    JMP LCBE3                   ; CBD5
LCBD8:
    LDA $08F1,Y                 ; CBD8
    CMP $059C                   ; CBDB
    BEQ LCBE8                   ; CBDE
    JMP LCBE3                   ; CBE0
LCBE3:
    INY                         ; CBE3
    INY                         ; CBE4
    JMP LCBC8                   ; CBE5
LCBE8:
    LDA #$01                    ; CBE8
    STA $0587                   ; CBEA
    RTS                         ; CBED
CheckPosOnDragon:
; $0587 = 1 if $059B/$059C is a segment position ($0A00)
    LDY #$00                    ; CBEE
LCBF0:
    LDA $0A00,Y                 ; CBF0
    CMP #$FF                    ; CBF3
    BNE LCBF8                   ; CBF5
    RTS                         ; CBF7
LCBF8:
    CMP $059B                   ; CBF8
    BEQ LCC00                   ; CBFB
    JMP LCC08                   ; CBFD
LCC00:
    LDA $0A01,Y                 ; CC00
    CMP $059C                   ; CC03
    BEQ LCC0D                   ; CC06
LCC08:
    INY                         ; CC08
    INY                         ; CC09
    JMP LCBF0                   ; CC0A
LCC0D:
    LDA #$01                    ; CC0D
    STA $0587                   ; CC0F
    RTS                         ; CC12
AddFlamePosition:
; stores $059B/$059C in the flame list $08F0 and ends it with $FF
    LDY #$00                    ; CC13
LCC15:
    LDA $08F0,Y                 ; CC15
    CMP #$FF                    ; CC18
    BEQ LCC21                   ; CC1A
    INY                         ; CC1C
; data region $33CC1D-$33CC20 (code): bank 19E $CC1D-$CC21: reached from the not-taken side of BEQ $CC1A
    INY                         ; CC1D
    JMP LCC15                   ; CC1E
LCC21:
    LDA $059B                   ; CC21
    STA $08F0,Y                 ; CC24
    LDA $059C                   ; CC27
    STA $08F1,Y                 ; CC2A
    LDA #$FF                    ; CC2D
    STA $08F2,Y                 ; CC2F
    RTS                         ; CC32
ClearFlameList:
; $08F0 = $FF
    LDA #$FF                    ; CC33
    STA $08F0                   ; CC35
    RTS                         ; CC38
PlaceNextFlame:
; sound $1B, PlaceFlame
    LDA #$1B                    ; CC39
    STA $07CD                   ; CC3B
    JSR PlaceFlame              ; CC3E
    RTS                         ; CC41
GrowDragon:
; while the length $05B1 is below $13: adds 1, ExtendDirectionList, AppendSegment, $05A0 = 1
    LDA $05B1                   ; CC42
    CMP #$13                    ; CC45
    BEQ LCC55                   ; CC47
    LDA $05B1                   ; CC49
    CLC                         ; CC4C
    ADC #$01                    ; CC4D
    STA $05B1                   ; CC4F
    JSR AddDragonSegment        ; CC52
LCC55:
    RTS                         ; CC55
AddDragonSegment:
; ExtendDirectionList, AppendSegment, then $05A0 = 1 (the NMI keeps the old tail tile); called by GrowDragon
    JSR ExtendDirectionList     ; CC56
    JSR AppendSegment           ; CC59
    LDA #$01                    ; CC5C
    STA $05A0                   ; CC5E
    RTS                         ; CC61
ExtendDirectionList:
; repeats the last direction at the end of the list
    LDY #$00                    ; CC62
LCC64:
    LDA EVTType,Y               ; CC64
    CMP #$FF                    ; CC67
    BEQ LCC6F                   ; CC69
    INY                         ; CC6B
    JMP LCC64                   ; CC6C
LCC6F:
    LDA $07FF,Y                 ; CC6F
    STA EVTType,Y               ; CC72
    STA $05B0                   ; CC75
    LDA #$FF                    ; CC78
    STA $0801,Y                 ; CC7A
    RTS                         ; CC7D
AppendSegment:
; adds a segment after the old tail (8 pixels to its right when the new tail direction $05B0 is 0) and ends the list
    LDY #$00                    ; CC7E
LCC80:
    LDA $0A00,Y                 ; CC80
    CMP #$FF                    ; CC83
    BEQ LCC8C                   ; CC85
    INY                         ; CC87
    INY                         ; CC88
    JMP LCC80                   ; CC89
LCC8C:
    LDA $05B0                   ; CC8C
    CMP #$00                    ; CC8F
    BEQ LCC9F                   ; CC91
    CMP #$01                    ; CC93
    BEQ LCCB4                   ; CC95
    CMP #$02                    ; CC97
    BEQ LCCC9                   ; CC99
    CMP #$03                    ; CC9B
    BEQ LCCDE                   ; CC9D
LCC9F:
    LDA $09FE,Y                 ; CC9F
    CLC                         ; CCA2
    ADC #$08                    ; CCA3
    STA $0A00,Y                 ; CCA5
    LDA $09FF,Y                 ; CCA8
    STA $0A01,Y                 ; CCAB
    LDA #$FF                    ; CCAE
    STA $0A02,Y                 ; CCB0
    RTS                         ; CCB3
LCCB4:
    LDA $09FE,Y                 ; CCB4
    SEC                         ; CCB7
    SBC #$08                    ; CCB8
    STA $0A00,Y                 ; CCBA
    LDA $09FF,Y                 ; CCBD
    STA $0A01,Y                 ; CCC0
    LDA #$FF                    ; CCC3
    STA $0A02,Y                 ; CCC5
    RTS                         ; CCC8
LCCC9:
    LDA $09FE,Y                 ; CCC9
    STA $0A00,Y                 ; CCCC
    LDA $09FF,Y                 ; CCCF
    CLC                         ; CCD2
    ADC #$08                    ; CCD3
    STA $0A01,Y                 ; CCD5
    LDA #$FF                    ; CCD8
    STA $0A02,Y                 ; CCDA
    RTS                         ; CCDD
LCCDE:
    LDA $09FE,Y                 ; CCDE
    STA $0A00,Y                 ; CCE1
    LDA $09FF,Y                 ; CCE4
    SEC                         ; CCE7
    SBC #$08                    ; CCE8
    STA $0A01,Y                 ; CCEA
    LDA #$FF                    ; CCED
    STA $0A02,Y                 ; CCEF
    RTS                         ; CCF2
LoadWallBlocks:
; copies the wall-block list of stage $05B4 (pointer table $D186) to $0E00/$0F00
    LDA $05B4                   ; CCF3
    ASL A                       ; CCF6
    TAY                         ; CCF7
    LDA LD186,Y                 ; CCF8
    STA $14                     ; CCFB
    LDA LD186+1,Y               ; CCFD
    STA $15                     ; CD00
    LDY #$00                    ; CD02
    LDX #$00                    ; CD04
LCD06:
    LDA ($14),Y                 ; CD06
    CMP #$FF                    ; CD08
    BEQ LCD6A                   ; CD0A
    STA $05B5                   ; CD0C
    INY                         ; CD0F
    LDA ($14),Y                 ; CD10
    STA $05B6                   ; CD12
    INY                         ; CD15
    LDA ($14),Y                 ; CD16
    STA $05B7                   ; CD18
    INY                         ; CD1B
    LDA $05B5                   ; CD1C
    STA $0E00,X                 ; CD1F
    LDA $05B6                   ; CD22
    STA $0F00,X                 ; CD25
    INX                         ; CD28
    LDA $05B5                   ; CD29
    CLC                         ; CD2C
    ADC #$08                    ; CD2D
    STA $0E00,X                 ; CD2F
    LDA $05B6                   ; CD32
    STA $0F00,X                 ; CD35
    INX                         ; CD38
    LDA $05B5                   ; CD39
    STA $0E00,X                 ; CD3C
    LDA $05B6                   ; CD3F
    CLC                         ; CD42
    ADC #$08                    ; CD43
    STA $0F00,X                 ; CD45
    INX                         ; CD48
    LDA $05B5                   ; CD49
    CLC                         ; CD4C
    ADC #$08                    ; CD4D
    STA $0E00,X                 ; CD4F
    LDA $05B6                   ; CD52
    CLC                         ; CD55
    ADC #$08                    ; CD56
    STA $0F00,X                 ; CD58
    INX                         ; CD5B
    TXA                         ; CD5C
    PHA                         ; CD5D
    TYA                         ; CD5E
    PHA                         ; CD5F
    JSR QueueWallBlock          ; CD60
    PLA                         ; CD63
    TAY                         ; CD64
    PLA                         ; CD65
    TAX                         ; CD66
    JMP LCD06                   ; CD67
LCD6A:
    LDA #$FF                    ; CD6A
    STA $0E00,X                 ; CD6C
    STA $0F00,X                 ; CD6F
    RTS                         ; CD72
QueueWallBlock:
; ends the frame (NMIFlag bit 7 clear, WaitNMI), then a 2x2 stage block (offset $05B7*4 + $80) to the screen address of wall block ($05B5,$05B6) (QueueScreenBlockX2); called by LoadWallBlocks
    LDA NMIFlag                 ; CD73
    AND #$7F                    ; CD75
    STA NMIFlag                 ; CD77
    JSR WaitNMI                 ; CD79
    LDA $05B7                   ; CD7C
    ASL A                       ; CD7F
    ASL A                       ; CD80
    CLC                         ; CD81
    ADC #$80                    ; CD82
    STA $04                     ; CD84
    LDA #$08                    ; CD86
    STA $05                     ; CD88
    LDA #$02                    ; CD8A
    STA $06                     ; CD8C
    LDA #$02                    ; CD8E
    STA $07                     ; CD90
    LDA $05B5                   ; CD92
    LSR A                       ; CD95
    LSR A                       ; CD96
    LSR A                       ; CD97
    STA $0590                   ; CD98
    LDA $05B6                   ; CD9B
    LSR A                       ; CD9E
    LSR A                       ; CD9F
    LSR A                       ; CDA0
    STA $0591                   ; CDA1
    LDA $0591                   ; CDA4
    STA $0585                   ; CDA7
    LDA #$40                    ; CDAA
    STA $0583                   ; CDAC
    JSR MultiplyByAdding        ; CDAF
    LDA $0581                   ; CDB2
    CLC                         ; CDB5
    ADC $0590                   ; CDB6
    STA $0581                   ; CDB9
    LDA $0582                   ; CDBC
    ADC #$00                    ; CDBF
    STA $0582                   ; CDC1
    LDA $0581                   ; CDC4
    CLC                         ; CDC7
    ADC $0590                   ; CDC8
    STA $0581                   ; CDCB
    LDA $0582                   ; CDCE
    ADC #$00                    ; CDD1
    STA $0582                   ; CDD3
    LDA $0581                   ; CDD6
    STA $02                     ; CDD9
    LDA $0582                   ; CDDB
    STA $03                     ; CDDE
    JSR QueueScreenBlockX2      ; CDE0
    RTS                         ; CDE3
CheckPosOnWall:
; $0587 = 1 if $059B/$059C is in the wall-block list
    LDY #$00                    ; CDE4
LCDE6:
    LDA $0E00,Y                 ; CDE6
    CMP #$FF                    ; CDE9
    BNE LCDEE                   ; CDEB
    RTS                         ; CDED
LCDEE:
    CMP $059B                   ; CDEE
    BEQ LCDF6                   ; CDF1
    JMP LCE01                   ; CDF3
LCDF6:
    LDA $0F00,Y                 ; CDF6
    CMP $059C                   ; CDF9
    BEQ LCE05                   ; CDFC
    JMP LCE01                   ; CDFE
LCE01:
    INY                         ; CE01
    JMP LCDE6                   ; CE02
LCE05:
    LDA #$01                    ; CE05
    STA $0587                   ; CE07
    RTS                         ; CE0A
SpawnCrashObject:
; object type 1 at the head position in slots 1-3
    LDA #$01                    ; CE0B
    STA $0502                   ; CE0D
    LDA #$00                    ; CE10
    STA $0503                   ; CE12
    LDA #$00                    ; CE15
    STA $0504                   ; CE17
    LDA #$00                    ; CE1A
    STA $0505                   ; CE1C
    LDA $0A01                   ; CE1F
    STA $0506                   ; CE22
    LDA #$00                    ; CE25
    STA $0507                   ; CE27
    LDA $0A00                   ; CE2A
    STA $0508                   ; CE2D
    LDA #$00                    ; CE30
    STA $0509                   ; CE32
    LDA #$02                    ; CE35
    STA $050A                   ; CE37
    LDA #$00                    ; CE3A
    STA $050B                   ; CE3C
    LDA #$FF                    ; CE3F
    STA $050C                   ; CE41
    LDA #$00                    ; CE44
    STA $050D                   ; CE46
    LDA #$0A                    ; CE49
    STA $050E                   ; CE4B
    LDA #$0C                    ; CE4E
    STA $050F                   ; CE50
    LDA #$01                    ; CE53
    STA $0510                   ; CE55
    LDA #$00                    ; CE58
    STA $0511                   ; CE5A
    LDA #$02                    ; CE5D
    STA $04                     ; CE5F
    LDA #$05                    ; CE61
    STA $05                     ; CE63
    JSR EmptyStub               ; CE65
    JSR SpawnObjectSlots1to3    ; CE68
    RTS                         ; CE6B
EnterPause:
; state $43, sound $20, clears $05B2, SpawnPauseObject at ($D0,$70)
    LDA #$43                    ; CE6C
    JSR SetStateMajor           ; CE6E
    LDA #$00                    ; CE71
    STA $05C3                   ; CE73
    LDA #$70                    ; CE76
    STA $05C2                   ; CE78
    LDA #$D0                    ; CE7B
    STA $05C1                   ; CE7D
    LDA #$00                    ; CE80
    STA $05B2                   ; CE82
    LDA #$20                    ; CE85
    STA $07CD                   ; CE87
    JSR SpawnPauseObject        ; CE8A
    RTS                         ; CE8D
SpawnPauseObject:
; object type 3 at $05C1/$05C2 in slots 1-3
    LDA #$03                    ; CE8E
    STA $0502                   ; CE90
    LDA #$00                    ; CE93
    STA $0503                   ; CE95
    LDA #$00                    ; CE98
    STA $0504                   ; CE9A
    LDA #$00                    ; CE9D
    STA $0505                   ; CE9F
    LDA $05C2                   ; CEA2
    STA $0506                   ; CEA5
    LDA #$00                    ; CEA8
    STA $0507                   ; CEAA
    LDA $05C1                   ; CEAD
    STA $0508                   ; CEB0
    LDA #$00                    ; CEB3
    STA $0509                   ; CEB5
    LDA #$04                    ; CEB8
    STA $050A                   ; CEBA
    LDA #$00                    ; CEBD
    STA $050B                   ; CEBF
    LDA #$FF                    ; CEC2
    STA $050C                   ; CEC4
    LDA #$00                    ; CEC7
    STA $050D                   ; CEC9
    LDA #$0A                    ; CECC
    STA $050E                   ; CECE
    LDA #$0C                    ; CED1
    STA $050F                   ; CED3
    LDA #$22                    ; CED6
    STA $0510                   ; CED8
    LDA #$00                    ; CEDB
    STA $0511                   ; CEDD
    LDA #$02                    ; CEE0
    STA $04                     ; CEE2
    LDA #$05                    ; CEE4
    STA $05                     ; CEE6
    JSR EmptyStub               ; CEE8
    JSR SpawnObjectSlots1to3    ; CEEB
    RTS                         ; CEEE
CountFlame:
; subtracts $05C6/$05C7 from the two-digit flame counter $05C4 (ones) / $05C5 (tens)
    JSR SubtractFlameOnes       ; CEEF
    JSR SubtractFlameTens       ; CEF2
    RTS                         ; CEF5
SubtractFlameOnes:
; ones digit $05C4 -= $05C6, adding 10 and setting the borrow $05C8 when it would go below 0
    LDA $05C4                   ; CEF6
    CMP $05C6                   ; CEF9
    BCC LCF0E                   ; CEFC
    LDA $05C4                   ; CEFE
    SEC                         ; CF01
    SBC $05C6                   ; CF02
    STA $05C4                   ; CF05
    LDA #$00                    ; CF08
    STA $05C8                   ; CF0A
    RTS                         ; CF0D
LCF0E:
    LDA #$0A                    ; CF0E
    SEC                         ; CF10
    SBC $05C6                   ; CF11
    CLC                         ; CF14
    ADC $05C4                   ; CF15
    STA $05C4                   ; CF18
    LDA #$01                    ; CF1B
    STA $05C8                   ; CF1D
    RTS                         ; CF20
SubtractFlameTens:
; tens digit $05C5 -= borrow $05C8 + $05C7
    LDA $05C5                   ; CF21
    SEC                         ; CF24
    SBC $05C8                   ; CF25
    SEC                         ; CF28
    SBC $05C7                   ; CF29
    STA $05C5                   ; CF2C
    RTS                         ; CF2F
InitFlameCounter:
; flame counter = 20 ($05C4 = 0, $05C5 = 2)
    LDA #$00                    ; CF30
    STA $05C4                   ; CF32
    LDA #$02                    ; CF35
    STA $05C5                   ; CF37
    RTS                         ; CF3A
DrawFlameCounter:
; queues the two counter digits to PPU $00AE (ones) and $00AC (tens)
    JSR DrawFlameCounterOnes    ; CF3B
    JSR DrawFlameCounterTens    ; CF3E
    RTS                         ; CF41
DrawFlameCounterOnes:
; digit $05C4 as a 1x2 block (tables $CF9E/$CFA8) to PPU $00AE (QueueScreenBlockX2)
    LDY $05C4                   ; CF42
    LDA LCF9E,Y                 ; CF45
    STA $04                     ; CF48
    LDY $05C4                   ; CF4A
    LDA LCFA8,Y                 ; CF4D
    STA $05                     ; CF50
    LDA #$01                    ; CF52
    STA $06                     ; CF54
    LDA #$02                    ; CF56
    STA $07                     ; CF58
    LDA #$AE                    ; CF5A
    STA $02                     ; CF5C
    LDA #$00                    ; CF5E
    STA $03                     ; CF60
    JSR QueueScreenBlockX2      ; CF62
    RTS                         ; CF65
DrawFlameCounterTens:
; digit $05C5 as a 1x2 block (tables $CF9E/$CFA8) to PPU $00AC (QueueScreenBlockX2)
    LDY $05C5                   ; CF66
    LDA LCF9E,Y                 ; CF69
    STA $04                     ; CF6C
    LDY $05C5                   ; CF6E
    LDA LCFA8,Y                 ; CF71
    STA $05                     ; CF74
    LDA #$01                    ; CF76
    STA $06                     ; CF78
    LDA #$02                    ; CF7A
    STA $07                     ; CF7C
    LDA #$AC                    ; CF7E
    STA $02                     ; CF80
    LDA #$00                    ; CF82
    STA $03                     ; CF84
    JSR QueueScreenBlockX2      ; CF86
    RTS                         ; CF89
LCF8A:
    .byte $00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12
LCF94:
    .byte $09,$09,$09,$09,$09,$09,$09,$09,$09,$09
LCF9E:
    .byte $80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92
LCFA8:
    .byte $09,$09,$09,$09,$09,$09,$09,$09,$09,$09
DrawStageNumber:
; stage $05B4 + 1 split by Divide32by16 into two digits at PPU $009E/$00A0
    LDA $05B4                   ; CFB2
    CLC                         ; CFB5
    ADC #$01                    ; CFB6
    STA $00                     ; CFB8
    LDA #$00                    ; CFBA
    STA $01                     ; CFBC
    STA $02                     ; CFBE
    STA $03                     ; CFC0
    LDA #$0A                    ; CFC2
    STA $04                     ; CFC4
    LDA #$00                    ; CFC6
    STA $05                     ; CFC8
    JSR Divide32by16            ; CFCA
    LDA $06                     ; CFCD
    STA $05D6                   ; CFCF
    LDA $00                     ; CFD2
    STA $05D5                   ; CFD4
    LDY $05D5                   ; CFD7
    LDA LCF8A,Y                 ; CFDA
    STA $04                     ; CFDD
    LDY $05D5                   ; CFDF
    LDA LCF94,Y                 ; CFE2
    STA $05                     ; CFE5
    LDA #$01                    ; CFE7
    STA $06                     ; CFE9
    LDA #$02                    ; CFEB
    STA $07                     ; CFED
    LDA #$9E                    ; CFEF
    STA $02                     ; CFF1
    LDA #$00                    ; CFF3
    STA $03                     ; CFF5
    JSR QueueScreenBlockX2      ; CFF7
    LDY $05D6                   ; CFFA
    LDA LCF8A,Y                 ; CFFD
    STA $04                     ; D000
    LDY $05D6                   ; D002
    LDA LCF94,Y                 ; D005
    STA $05                     ; D008
    LDA #$01                    ; D00A
    STA $06                     ; D00C
    LDA #$02                    ; D00E
    STA $07                     ; D010
    LDA #$A0                    ; D012
    STA $02                     ; D014
    LDA #$00                    ; D016
    STA $03                     ; D018
    JSR QueueScreenBlockX2      ; D01A
    RTS                         ; D01D
CheckStageClear:
; when the flame counter is 00: clears the objects, SpawnStageClearObject, state $45, next stage (after 20 back to 0)
    LDA $05C4                   ; D01E
    CMP $05C5                   ; D021
    BEQ LD027                   ; D024
    RTS                         ; D026
LD027:
    LDA $05C4                   ; D027
    CMP #$00                    ; D02A
    BEQ LD02F                   ; D02C
    RTS                         ; D02E
LD02F:
    JSR ClearObjectsAndSprites  ; D02F
    JSR SpawnStageClearObject   ; D032
    LDA #$45                    ; D035
    JSR SetStateMajor           ; D037
    LDA $05B4                   ; D03A
    CLC                         ; D03D
    ADC #$01                    ; D03E
    STA $05B4                   ; D040
    LDA $05B4                   ; D043
    CMP #$14                    ; D046
    BEQ LD04B                   ; D048
    RTS                         ; D04A
LD04B:
    LDA #$00                    ; D04B
    STA $05B4                   ; D04D
    RTS                         ; D050
    .byte $A9,$04,$8D,$02,$05,$A9,$00,$8D,$03,$05,$A9,$00,$8D,$04,$05,$A9
    .byte $00,$8D,$05,$05,$A9,$70,$8D,$06,$05,$A9,$00,$8D,$07,$05,$A9,$60
    .byte $8D,$08,$05,$A9,$00,$8D,$09,$05,$A9,$06,$8D,$0A,$05,$A9,$00,$8D
    .byte $0B,$05,$A9,$FF,$8D,$0C,$05,$A9,$00,$8D,$0D,$05,$A9,$0A,$8D,$0E
    .byte $05,$A9,$0C,$8D,$0F,$05,$A9,$22,$8D,$10,$05,$A9,$00,$8D,$11,$05
    .byte $A9,$02,$85,$04,$A9,$05,$85,$05,$20,$F8,$ED,$20,$FE,$EC,$60
DrawStageTitleNumber:
; stage $05B4 + 1 as two digits at PPU $0364/$0366 (the "STAGE" screen)
    LDA $05B4                   ; D0B0
    CLC                         ; D0B3
    ADC #$01                    ; D0B4
    STA $00                     ; D0B6
    LDA #$00                    ; D0B8
    STA $01                     ; D0BA
    STA $02                     ; D0BC
    STA $03                     ; D0BE
    LDA #$0A                    ; D0C0
    STA $04                     ; D0C2
    LDA #$00                    ; D0C4
    STA $05                     ; D0C6
    JSR Divide32by16            ; D0C8
    LDA $06                     ; D0CB
    STA $05D6                   ; D0CD
    LDA $00                     ; D0D0
    STA $05D5                   ; D0D2
    LDY $05D5                   ; D0D5
    LDA LCF8A,Y                 ; D0D8
    STA $04                     ; D0DB
    LDY $05D5                   ; D0DD
    LDA LCF94,Y                 ; D0E0
    STA $05                     ; D0E3
    LDA #$01                    ; D0E5
    STA $06                     ; D0E7
    LDA #$02                    ; D0E9
    STA $07                     ; D0EB
    LDA #$64                    ; D0ED
    STA $02                     ; D0EF
    LDA #$03                    ; D0F1
    STA $03                     ; D0F3
    JSR QueueScreenBlockX2      ; D0F5
    LDY $05D6                   ; D0F8
    LDA LCF8A,Y                 ; D0FB
    STA $04                     ; D0FE
    LDY $05D6                   ; D100
    LDA LCF94,Y                 ; D103
    STA $05                     ; D106
    LDA #$01                    ; D108
    STA $06                     ; D10A
    LDA #$02                    ; D10C
    STA $07                     ; D10E
    LDA #$66                    ; D110
    STA $02                     ; D112
    LDA #$03                    ; D114
    STA $03                     ; D116
    JSR QueueScreenBlockX2      ; D118
    RTS                         ; D11B
SpawnStageClearObject:
; object type 5 at ($68,$10) in slots 1-3
    LDA #$05                    ; D11C
    STA $0502                   ; D11E
    LDA #$00                    ; D121
    STA $0503                   ; D123
    LDA #$00                    ; D126
    STA $0504                   ; D128
    LDA #$00                    ; D12B
    STA $0505                   ; D12D
    LDA #$00                    ; D130
    STA $05CB                   ; D132
    LDA #$10                    ; D135
    STA $05CA                   ; D137
    STA $0506                   ; D13A
    LDA #$00                    ; D13D
    STA $0507                   ; D13F
    LDA #$68                    ; D142
    STA $05C9                   ; D144
    STA $0508                   ; D147
    LDA #$00                    ; D14A
    STA $0509                   ; D14C
    LDA #$07                    ; D14F
    STA $050A                   ; D151
    LDA #$00                    ; D154
    STA $050B                   ; D156
    LDA #$FF                    ; D159
    STA $050C                   ; D15B
    LDA #$00                    ; D15E
    STA $050D                   ; D160
    LDA #$0A                    ; D163
    STA $050E                   ; D165
    LDA #$0C                    ; D168
    STA $050F                   ; D16A
    LDA #$22                    ; D16D
    STA $0510                   ; D16F
    LDA #$00                    ; D172
    STA $0511                   ; D174
    LDA #$02                    ; D177
    STA $04                     ; D179
    LDA #$05                    ; D17B
    STA $05                     ; D17D
    JSR EmptyStub               ; D17F
    JSR SpawnObjectSlot0        ; D182
    RTS                         ; D185
LD186:
    .addr LD1AE                 ; D186
; data region $33D188-$33D1AD (table): bank 19E: wall-block list pointer table $D186 read by LoadWallBlocks ($CCF8) with stage $05B4 * 2; stages 0-19 (CheckStageClear $D046: CMP #$14 wraps to 0)
    .addr LD1AF                 ; D188
    .addr LD1B6                 ; D18A
    .addr LD1C3                 ; D18C
    .addr LD1D6                 ; D18E
    .addr LD1FB                 ; D190
    .addr LD220                 ; D192
    .addr LD251                 ; D194
    .addr LD27F                 ; D196
    .addr LD2BF                 ; D198
    .addr LD308                 ; D19A
    .addr LD351                 ; D19C
    .addr LD39A                 ; D19E
    .addr LD41F                 ; D1A0
    .addr LD47A                 ; D1A2
    .addr LD4C9                 ; D1A4
    .addr LD53C                 ; D1A6
    .addr LD5C7                 ; D1A8
    .addr LD658                 ; D1AA
    .addr LD6B0                 ; D1AC
LD1AE:
    .byte $FF
LD1AF:
; data region $33D1AF-$33D1B5 (table): bank 19E: wall-block list of stage 1 at $D1AF (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $B0,$58,$00,$40,$A8,$00,$FF
LD1B6:
; data region $33D1B6-$33D1C2 (table): bank 19E: wall-block list of stage 2 at $D1B6 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $70,$58,$00,$80,$58,$00,$40,$A8,$00,$B0,$A8,$00,$FF
LD1C3:
; data region $33D1C3-$33D1D5 (table): bank 19E: wall-block list of stage 3 at $D1C3 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $38,$58,$01,$A8,$58,$01,$68,$78,$01,$78,$88,$01,$38,$A8,$01,$A8
    .byte $A8,$01,$FF
LD1D6:
; data region $33D1D6-$33D1FA (table): bank 19E: wall-block list of stage 4 at $D1D6 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $40,$78,$02,$50,$78,$02,$60,$78,$02,$40,$88,$02,$50,$88,$02,$60
    .byte $88,$02,$90,$78,$02,$A0,$78,$02,$B0,$78,$02,$90,$88,$02,$A0,$88
    .byte $02,$B0,$88,$02,$FF
LD1FB:
; data region $33D1FB-$33D21F (table): bank 19E: wall-block list of stage 5 at $D1FB (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $68,$50,$02,$78,$50,$02,$68,$60,$02,$78,$60,$02,$68,$70,$02,$78
    .byte $70,$02,$68,$90,$02,$78,$90,$02,$68,$A0,$02,$78,$A0,$02,$68,$B0
    .byte $02,$78,$B0,$02,$FF
LD220:
; data region $33D220-$33D250 (table): bank 19E: wall-block list of stage 6 at $D220 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $70,$48,$03,$80,$48,$03,$70,$58,$03,$80,$58,$03,$70,$68,$03,$80
    .byte $68,$03,$70,$78,$03,$80,$78,$03,$70,$88,$03,$80,$88,$03,$70,$98
    .byte $03,$80,$98,$03,$70,$A8,$03,$80,$A8,$03,$70,$B8,$03,$80,$B8,$03
    .byte $FF
LD251:
; data region $33D251-$33D27E (table): bank 19E: wall-block list of stage 7 at $D251 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $28,$78,$03,$38,$78,$03,$48,$78,$03,$58,$78,$03,$68,$78,$03,$88
    .byte $78,$03,$98,$78,$03,$A8,$78,$03,$B8,$78,$03,$C8,$78,$03,$58,$A0
    .byte $03,$68,$A0,$03,$78,$A0,$03,$88,$A0,$03,$98,$A0,$03,$FF
LD27F:
; data region $33D27F-$33D2BE (table): bank 19E: wall-block list of stage 8 at $D27F (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$02,$30,$58,$02,$30,$68,$02,$30,$78,$02,$30,$88,$02,$30
    .byte $98,$02,$30,$A8,$02,$30,$B8,$02,$C0,$48,$02,$C0,$58,$02,$C0,$68
    .byte $02,$C0,$78,$02,$C0,$88,$02,$C0,$98,$02,$C0,$A8,$02,$C0,$B8,$02
    .byte $70,$58,$03,$80,$68,$03,$70,$88,$03,$80,$98,$03,$70,$B8,$03,$FF
LD2BF:
; data region $33D2BF-$33D307 (table): bank 19E: wall-block list of stage 9 at $D2BF (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$58,$03,$40,$58,$03,$50,$58,$03,$60,$58,$03,$70,$58,$03,$80
    .byte $58,$03,$90,$58,$03,$A0,$58,$03,$B0,$58,$03,$C0,$58,$03,$30,$68
    .byte $03,$30,$78,$03,$30,$88,$03,$30,$98,$03,$30,$A8,$03,$C0,$68,$03
    .byte $C0,$78,$03,$C0,$88,$03,$C0,$98,$03,$C0,$A8,$03,$60,$B8,$03,$70
    .byte $B8,$03,$80,$B8,$03,$90,$B8,$03,$FF
LD308:
; data region $33D308-$33D350 (table): bank 19E: wall-block list of stage 10 at $D308 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $60,$48,$04,$70,$48,$04,$80,$48,$04,$90,$48,$04,$60,$68,$04,$70
    .byte $68,$04,$80,$68,$04,$90,$68,$04,$60,$88,$04,$70,$88,$04,$80,$88
    .byte $04,$90,$88,$04,$60,$A8,$04,$70,$A8,$04,$80,$A8,$04,$90,$A8,$04
    .byte $60,$C8,$04,$70,$C8,$04,$80,$C8,$04,$90,$C8,$04,$20,$70,$04,$20
    .byte $80,$04,$D0,$70,$04,$D0,$80,$04,$FF
LD351:
; data region $33D351-$33D399 (table): bank 19E: wall-block list of stage 11 at $D351 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $20,$38,$03,$30,$38,$03,$20,$48,$03,$30,$48,$03,$20,$78,$03,$30
    .byte $78,$03,$20,$88,$03,$30,$88,$03,$60,$48,$03,$70,$48,$03,$60,$58
    .byte $03,$70,$58,$03,$60,$88,$03,$70,$88,$03,$60,$98,$03,$70,$98,$03
    .byte $B0,$58,$03,$C0,$58,$03,$B0,$68,$03,$C0,$68,$03,$B0,$98,$03,$C0
    .byte $98,$03,$B0,$A8,$03,$C0,$A8,$03,$FF
LD39A:
; data region $33D39A-$33D41E (table): bank 19E: wall-block list of stage 12 at $D39A (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$03,$40,$48,$03,$50,$48,$03,$60,$48,$03,$70,$48,$03,$80
    .byte $48,$03,$90,$48,$03,$A0,$48,$03,$B0,$48,$03,$C0,$48,$03,$D0,$48
    .byte $03,$30,$68,$03,$40,$68,$03,$50,$68,$03,$60,$68,$03,$70,$68,$03
    .byte $80,$68,$03,$90,$68,$03,$A0,$68,$03,$B0,$68,$03,$C0,$68,$03,$D0
    .byte $68,$03,$30,$98,$03,$40,$98,$03,$50,$98,$03,$60,$98,$03,$70,$98
    .byte $03,$80,$98,$03,$90,$98,$03,$A0,$98,$03,$B0,$98,$03,$C0,$98,$03
    .byte $D0,$98,$03,$30,$B8,$03,$40,$B8,$03,$50,$B8,$03,$60,$B8,$03,$70
    .byte $B8,$03,$80,$B8,$03,$90,$B8,$03,$A0,$B8,$03,$B0,$B8,$03,$C0,$B8
    .byte $03,$D0,$B8,$03,$FF
LD41F:
; data region $33D41F-$33D479 (table): bank 19E: wall-block list of stage 13 at $D41F (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $40,$38,$05,$40,$48,$05,$40,$58,$05,$40,$68,$05,$40,$98,$05,$40
    .byte $A8,$05,$40,$B8,$05,$40,$C8,$05,$70,$58,$05,$70,$68,$05,$70,$78
    .byte $05,$70,$88,$05,$70,$98,$05,$70,$A8,$05,$90,$38,$05,$90,$48,$05
    .byte $90,$58,$05,$90,$68,$05,$90,$98,$05,$90,$A8,$05,$90,$B8,$05,$90
    .byte $C8,$05,$B0,$68,$05,$B0,$78,$05,$B0,$88,$05,$B0,$98,$05,$D0,$78
    .byte $05,$E0,$78,$05,$D0,$88,$05,$E0,$88,$05,$FF
LD47A:
; data region $33D47A-$33D4C8 (table): bank 19E: wall-block list of stage 14 at $D47A (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$01,$40,$58,$01,$30,$78,$01,$40,$88,$01,$30,$A8,$01,$40
    .byte $B8,$01,$60,$38,$04,$60,$48,$04,$60,$58,$04,$60,$68,$04,$60,$98
    .byte $04,$60,$A8,$04,$60,$B8,$04,$60,$C8,$04,$90,$78,$04,$A0,$78,$04
    .byte $B0,$78,$04,$C0,$78,$04,$D0,$78,$04,$E0,$78,$04,$90,$88,$04,$A0
    .byte $88,$04,$B0,$88,$04,$C0,$88,$04,$D0,$88,$04,$E0,$88,$04,$FF
LD4C9:
; data region $33D4C9-$33D53B (table): bank 19E: wall-block list of stage 15 at $D4C9 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $70,$48,$03,$80,$48,$03,$30,$58,$03,$40,$58,$03,$50,$58,$03,$60
    .byte $58,$03,$70,$58,$03,$80,$58,$03,$90,$58,$03,$A0,$58,$03,$B0,$58
    .byte $03,$C0,$58,$03,$30,$68,$03,$30,$78,$03,$30,$88,$03,$30,$98,$03
    .byte $30,$A8,$03,$40,$A8,$03,$60,$A8,$03,$70,$68,$03,$70,$78,$03,$70
    .byte $88,$03,$70,$98,$03,$70,$A8,$03,$70,$B8,$03,$80,$68,$03,$80,$78
    .byte $03,$80,$88,$03,$80,$98,$03,$80,$A8,$03,$80,$B8,$03,$90,$A8,$03
    .byte $B0,$A8,$03,$C0,$68,$03,$C0,$78,$03,$C0,$88,$03,$C0,$98,$03,$C0
    .byte $A8,$03,$FF
LD53C:
; data region $33D53C-$33D5C6 (table): bank 19E: wall-block list of stage 16 at $D53C (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$04,$30,$68,$04,$30,$88,$04,$30,$A8,$04,$30,$C8,$04,$50
    .byte $38,$04,$50,$58,$04,$50,$78,$04,$50,$98,$04,$50,$B8,$04,$70,$48
    .byte $04,$70,$58,$04,$70,$68,$04,$70,$78,$04,$70,$88,$04,$70,$98,$04
    .byte $70,$A8,$04,$70,$B8,$04,$80,$78,$04,$80,$88,$04,$90,$48,$04,$90
    .byte $58,$04,$90,$68,$04,$90,$78,$04,$90,$88,$04,$90,$98,$04,$90,$A8
    .byte $04,$90,$B8,$04,$B0,$48,$04,$B0,$58,$04,$B0,$68,$04,$B0,$78,$04
    .byte $B0,$88,$04,$B0,$98,$04,$B0,$A8,$04,$B0,$B8,$04,$C0,$78,$04,$C0
    .byte $88,$04,$D0,$48,$04,$D0,$58,$04,$D0,$68,$04,$D0,$78,$04,$D0,$88
    .byte $04,$D0,$98,$04,$D0,$A8,$04,$D0,$B8,$04,$FF
LD5C7:
; data region $33D5C7-$33D657 (table): bank 19E: wall-block list of stage 17 at $D5C7 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$05,$40,$48,$05,$50,$48,$05,$60,$48,$05,$70,$48,$05,$80
    .byte $48,$05,$90,$48,$05,$A0,$48,$05,$B0,$48,$05,$C0,$48,$05,$D0,$48
    .byte $05,$E0,$48,$05,$20,$68,$05,$30,$68,$05,$40,$68,$05,$50,$68,$05
    .byte $60,$68,$05,$70,$68,$05,$80,$68,$05,$90,$68,$05,$A0,$68,$05,$B0
    .byte $68,$05,$C0,$68,$05,$D0,$68,$05,$30,$88,$05,$40,$88,$05,$50,$88
    .byte $05,$60,$88,$05,$70,$88,$05,$80,$88,$05,$90,$88,$05,$A0,$88,$05
    .byte $B0,$88,$05,$C0,$88,$05,$D0,$88,$05,$E0,$88,$05,$20,$A8,$05,$30
    .byte $A8,$05,$40,$A8,$05,$50,$A8,$05,$60,$A8,$05,$70,$A8,$05,$80,$A8
    .byte $05,$90,$A8,$05,$A0,$A8,$05,$B0,$A8,$05,$C0,$A8,$05,$D0,$A8,$05
    .byte $FF
LD658:
; data region $33D658-$33D6AF (table): bank 19E: wall-block list of stage 18 at $D658 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $40,$48,$03,$40,$58,$03,$40,$68,$03,$40,$78,$03,$40,$88,$03,$40
    .byte $98,$03,$40,$A8,$03,$40,$B8,$03,$40,$C8,$03,$60,$38,$03,$70,$38
    .byte $03,$60,$48,$03,$70,$48,$03,$60,$A8,$03,$70,$A8,$03,$60,$B8,$03
    .byte $70,$B8,$03,$80,$88,$03,$90,$88,$03,$80,$98,$03,$90,$98,$03,$A0
    .byte $68,$03,$B0,$68,$03,$A0,$78,$03,$B0,$78,$03,$C0,$48,$03,$D0,$48
    .byte $03,$C0,$58,$03,$D0,$58,$03,$FF
LD6B0:
; data region $33D6B0-$33D6FF (table): bank 19E: wall-block list of stage 19 at $D6B0 (pointer table $D186): 3-byte entries read by LoadWallBlocks until $FF
    .byte $30,$48,$03,$30,$58,$03,$50,$48,$03,$50,$58,$03,$70,$48,$03,$70
    .byte $58,$03,$90,$48,$03,$90,$58,$03,$B0,$48,$03,$B0,$58,$03,$30,$68
    .byte $03,$40,$68,$03,$50,$68,$03,$60,$68,$03,$70,$68,$03,$80,$68,$03
    .byte $90,$68,$03,$A0,$68,$03,$B0,$68,$03,$C0,$68,$03,$30,$98,$03,$40
    .byte $98,$03,$50,$98,$03,$60,$98,$03,$70,$98,$03,$80,$98,$03,$90,$98
    .byte $03,$A0,$98,$03,$B0,$98,$03,$C0,$98,$03,$30,$A8,$03,$30,$B8,$03
    .byte $50,$A8,$03,$50,$B8,$03,$70,$A8,$03,$70,$B8,$03,$90,$A8,$03,$90
    .byte $B8,$03,$B0,$A8,$03,$B0,$B8,$03,$FF
LD729:
    .addr LD72F                 ; D729
    .addr LD7BB                 ; D72B
    .addr LD847                 ; D72D
LD72F:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$00,$00
    .addr LD73B                 ; D739
LD73B:
    .byte $20,$00,$38,$00,$28,$00,$08,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $23,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LD7BB:
    .byte $01,$02,$20,$0F,$08,$0A,$00,$00,$01,$00
    .addr LD7C7                 ; D7C5
LD7C7:
    .byte $0E,$00,$17,$00,$28,$00,$19,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $29,$00,$38,$00,$20,$00,$35,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $36,$00,$06,$00,$05,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $25,$00
LD829:
    .byte $27
LD82A:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LD847:
    .byte $01,$02,$20,$0F,$0C,$0E,$00,$00,$03,$00
    .addr LD853                 ; D851
LD853:
    .byte $0E,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    LDA #$00                    ; D8D3
    STA $7E                     ; D8D5
    LDA #$00                    ; D8D7
    STA $7F                     ; D8D9
    LDA #$80                    ; D8DB
    STA $87                     ; D8DD
    LDA PadHeld                 ; D8DF
    AND #$01                    ; D8E1
    BEQ LD8E9                   ; D8E3
    LDA #$02                    ; D8E5
    STA $7F                     ; D8E7
LD8E9:
    LDA PadHeld                 ; D8E9
    AND #$02                    ; D8EB
    BEQ LD8F3                   ; D8ED
    LDA #$FE                    ; D8EF
    STA $7F                     ; D8F1
LD8F3:
    LDA PadHeld                 ; D8F3
    AND #$04                    ; D8F5
    BEQ LD8FD                   ; D8F7
    LDA #$02                    ; D8F9
    STA $7E                     ; D8FB
LD8FD:
    LDA PadHeld                 ; D8FD
    AND #$08                    ; D8FF
    BEQ LD907                   ; D901
    LDA #$FE                    ; D903
    STA $7E                     ; D905
LD907:
    RTS                         ; D907
RunStateMachine:
    LDA PadHeld                 ; D908
    BEQ LD90F                   ; D90A
    JSR RandomNext              ; D90C
LD90F:
    LDA StateMajor              ; D90F
    LSR A                       ; D911
    LSR A                       ; D912
    LSR A                       ; D913
    LSR A                       ; D914
    JSR JumpTableA              ; D915
    .word StateMajor0           ; D918
    .word StateMajor1           ; D91A
    .word StateMajor2           ; D91C
; data region $33D91E-$33D925 (table): jump table of 7 words after JSR JumpTableA at $D915 (bank 19E), entries 3,5,6 not taken in recorded play; their targets $D953, $DA05, $DA06 decoded as code
    .word StateMajor3           ; D91E
    .word StateMajor4           ; D920
    .word StateMajor5           ; D922
    .word StateMajor6           ; D924
StateMajor0:
    LDA #$A0                    ; D926
    STA PPUCTRL_Shadow          ; D928
    LDA PPUMASK_Shadow          ; D92A
    ORA #$1E                    ; D92C
    STA PPUMASK_Shadow          ; D92E
    LDA #$40                    ; D930
    STA Reg2010_Shadow          ; D932
    JSR ClearObjectsAndSprites  ; D934
    LDA #$10                    ; D937
    JSR SetStateMajor           ; D939
    LDA #$FE                    ; D93C
    STA $07CD                   ; D93E
    RTS                         ; D941
StateMajor1:
    LDA #$20                    ; D942
    JSR SetStateMajor           ; D944
    RTS                         ; D947
StateMajor2:
    LDA #$40                    ; D948
    JSR SetStateMajor           ; D94A
    LDA #$FE                    ; D94D
    STA $07CD                   ; D94F
    RTS                         ; D952
StateMajor3:
    LDA StateMajor              ; D953
    AND #$0F                    ; D955
    JSR JumpTableA              ; D957
; data region $33D95A-$33D95D (table): jump table of 2 words after JSR JumpTableA at $D957 (bank 19E), entries 0,1 not taken in recorded play; their targets $D95E, $D9F9 decoded as code
    .word State30               ; D95A
    .word State31               ; D95C
State30:
    LDA #$A0                    ; D95E
    STA PPUCTRL_Shadow          ; D960
    LDA #$00                    ; D962
    STA $55                     ; D964
    LDA #$00                    ; D966
    STA $58                     ; D968
    STA $59                     ; D96A
    STA $52                     ; D96C
    JSR LoadStage               ; D96E
    LDA #$00                    ; D971
    STA $00                     ; D973
    LDA #$38                    ; D975
    STA $02                     ; D977
    LDA #$05                    ; D979
    STA $03                     ; D97B
    LDA #$00                    ; D97D
    SEC                         ; D97F
    SBC #$38                    ; D980
    STA $06                     ; D982
    LDA #$20                    ; D984
    SBC #$05                    ; D986
    STA $07                     ; D988
    JSR FillMemory              ; D98A
    LDA #$31                    ; D98D
    JSR SetStateMajor           ; D98F
    LDA #$00                    ; D992
    STA $0512                   ; D994
    STA $0502                   ; D997
    LDA #$00                    ; D99A
    STA $0503                   ; D99C
    LDA #$00                    ; D99F
    STA $0504                   ; D9A1
    LDA #$00                    ; D9A4
    STA $0505                   ; D9A6
    LDA #$8A                    ; D9A9
    STA $0506                   ; D9AB
    LDA #$00                    ; D9AE
    STA $0507                   ; D9B0
    LDA #$30                    ; D9B3
    STA $0508                   ; D9B5
    LDA #$00                    ; D9B8
    STA $0509                   ; D9BA
    LDA #$00                    ; D9BD
    STA $050A                   ; D9BF
    LDA #$00                    ; D9C2
    STA $050B                   ; D9C4
    LDA #$FF                    ; D9C7
    STA $050C                   ; D9C9
    LDA #$00                    ; D9CC
    STA $050D                   ; D9CE
    LDA #$02                    ; D9D1
    STA $050E                   ; D9D3
    LDA #$00                    ; D9D6
    STA $050F                   ; D9D8
    LDA #$22                    ; D9DB
    STA $0510                   ; D9DD
    LDA #$00                    ; D9E0
    STA $0511                   ; D9E2
    LDA #$02                    ; D9E5
    STA $04                     ; D9E7
    LDA #$05                    ; D9E9
    STA $05                     ; D9EB
    JSR EmptyStub               ; D9ED
    JSR SpawnObjectSlots1to3    ; D9F0
    LDA #$04                    ; D9F3
    STA $07CD                   ; D9F5
    RTS                         ; D9F8
State31:
    RTS                         ; D9F9
StateMajor4:
    LDA #$0A                    ; D9FA
    STA AddrA000Bank            ; D9FC
    JSR MapRomA000              ; D9FE
    JSR RunPlayStates           ; DA01
    RTS                         ; DA04
StateMajor5:
    RTS                         ; DA05
StateMajor6:
    RTS                         ; DA06
LoadStage:
    LDA #$00                    ; DA07
    STA $87                     ; DA09
    LDA PPUCTRL_Shadow          ; DA0B
    AND #$7F                    ; DA0D
    STA PPUCTRL                 ; DA0F
    LDA PPUMASK_Shadow          ; DA12
    AND #$F7                    ; DA14
    AND #$EF                    ; DA16
    STA PPUMASK                 ; DA18
    JSR ClearPaletteBuffer      ; DA1B
    JSR WaitVBlankStart         ; DA1E
    JSR UploadPalette           ; DA21
    LDA Reg4106_Shadow          ; DA24
    STA VT_4106                 ; DA26
    LDA $52                     ; DA29
    ASL A                       ; DA2B
    TAY                         ; DA2C
    LDA LD729,Y                 ; DA2D
    STA $04                     ; DA30
    LDA LD729+1,Y               ; DA32
    STA $05                     ; DA35
    BCC LDA43                   ; DA37
    LDA LD829,Y                 ; DA39
    STA $04                     ; DA3C
    LDA LD82A,Y                 ; DA3E
    STA $05                     ; DA41
LDA43:
    LDY #$00                    ; DA43
    LDA ($04),Y                 ; DA45
    STA $4A                     ; DA47
    INY                         ; DA49
    LDA ($04),Y                 ; DA4A
    STA $4B                     ; DA4C
    INY                         ; DA4E
    LDA ($04),Y                 ; DA4F
    STA $57                     ; DA51
    INY                         ; DA53
    LDA ($04),Y                 ; DA54
    STA $56                     ; DA56
    INY                         ; DA58
    LDA ($04),Y                 ; DA59
    STA $4C                     ; DA5B
    INY                         ; DA5D
    LDA ($04),Y                 ; DA5E
    STA $4D                     ; DA60
    INY                         ; DA62
    LDA ($04),Y                 ; DA63
    STA $53                     ; DA65
    INY                         ; DA67
    LDA ($04),Y                 ; DA68
    STA $54                     ; DA6A
    INY                         ; DA6C
    LDA ($04),Y                 ; DA6D
    STA $4E                     ; DA6F
    INY                         ; DA71
    LDA ($04),Y                 ; DA72
    STA $4F                     ; DA74
    INY                         ; DA76
    LDA ($04),Y                 ; DA77
    STA $50                     ; DA79
    INY                         ; DA7B
    LDA ($04),Y                 ; DA7C
    STA $51                     ; DA7E
    LDA Reg2010_Shadow          ; DA80
    AND #$6D                    ; DA82
    ORA #$04                    ; DA84
    ORA $4B                     ; DA86
    STA Reg2010_Shadow          ; DA88
    STA VT_GFXCTRL1             ; DA8A
    LDA Reg2010_Shadow          ; DA8D
    AND #$10                    ; DA8F
    BEQ LDAA9                   ; DA91
    LDA LaunchChrBase           ; DA93
    CLC                         ; DA95
    ADC #$00                    ; DA96
    ASL A                       ; DA98
    CLC                         ; DA99
    ADC $4C                     ; DA9A
    STA $4C                     ; DA9C
    LDA LaunchChrBase           ; DA9E
    CLC                         ; DAA0
    ADC #$00                    ; DAA1
    ASL A                       ; DAA3
    CLC                         ; DAA4
    ADC $4D                     ; DAA5
    STA $4D                     ; DAA7
LDAA9:
    LDA Reg2010_Shadow          ; DAA9
    AND #$10                    ; DAAB
    BNE LDACB                   ; DAAD
    LDA LaunchChrBase           ; DAAF
    CLC                         ; DAB1
    ADC #$00                    ; DAB2
    ASL A                       ; DAB4
    ASL A                       ; DAB5
    ASL A                       ; DAB6
    ASL A                       ; DAB7
    CLC                         ; DAB8
    ADC $4C                     ; DAB9
    STA $4C                     ; DABB
    LDA LaunchChrBase           ; DABD
    CLC                         ; DABF
    ADC #$00                    ; DAC0
    ASL A                       ; DAC2
    ASL A                       ; DAC3
    ASL A                       ; DAC4
    ASL A                       ; DAC5
    CLC                         ; DAC6
    ADC $4D                     ; DAC7
    STA $4D                     ; DAC9
LDACB:
    LDA $4C                     ; DACB
    STA ChrBank0000             ; DACD
    LDA $4D                     ; DACF
    STA ChrBank0800             ; DAD1
    JSR WriteChrBanks           ; DAD3
    LDA Reg2018_Shadow          ; DAD6
    AND #$F7                    ; DAD8
    ORA $53                     ; DADA
    STA Reg2018_Shadow          ; DADC
    STA VT_CHR_VA18             ; DADE
    JSR DrawStageNametables     ; DAE1
    LDA $50                     ; DAE4
    STA $04                     ; DAE6
    LDA $51                     ; DAE8
    STA $05                     ; DAEA
    LDY #$00                    ; DAEC
    LDX #$00                    ; DAEE
LDAF0:
    LDA ($04),Y                 ; DAF0
    STA PaletteBuffer,X         ; DAF2
    INY                         ; DAF5
    LDA ($04),Y                 ; DAF6
    STA $0480,X                 ; DAF8
    INY                         ; DAFB
    INX                         ; DAFC
    CPX #$10                    ; DAFD
    BNE LDAF0                   ; DAFF
    LDX #$00                    ; DB01
LDB03:
    LDA ($04),Y                 ; DB03
    STA $0420,X                 ; DB05
    INY                         ; DB08
    LDA ($04),Y                 ; DB09
    STA $04A0,X                 ; DB0B
    INY                         ; DB0E
    INX                         ; DB0F
    CPX #$10                    ; DB10
    BNE LDB03                   ; DB12
    LDX #$00                    ; DB14
LDB16:
    LDA ($04),Y                 ; DB16
    STA $0440,X                 ; DB18
    INY                         ; DB1B
    LDA ($04),Y                 ; DB1C
    STA $04C0,X                 ; DB1E
    INY                         ; DB21
    INX                         ; DB22
    CPX #$10                    ; DB23
    BNE LDB16                   ; DB25
    LDX #$00                    ; DB27
LDB29:
    LDA ($04),Y                 ; DB29
    STA $0460,X                 ; DB2B
    INY                         ; DB2E
    LDA ($04),Y                 ; DB2F
    STA $04E0,X                 ; DB31
    INY                         ; DB34
    INX                         ; DB35
    CPX #$10                    ; DB36
    BNE LDB29                   ; DB38
    LDA PaletteBuffer           ; DB3A
    STA $0408                   ; DB3D
    STA $0410                   ; DB40
    STA $0418                   ; DB43
    LDA $55                     ; DB46
    AND #$03                    ; DB48
    STA $0F                     ; DB4A
    LDA PPUCTRL_Shadow          ; DB4C
    AND #$FC                    ; DB4E
    ORA $0F                     ; DB50
    STA PPUCTRL_Shadow          ; DB52
    LDA $58                     ; DB54
    AND #$0F                    ; DB56
    ASL A                       ; DB58
    ASL A                       ; DB59
    ASL A                       ; DB5A
    ASL A                       ; DB5B
    STA ScrollY                 ; DB5C
    LDA $59                     ; DB5E
    AND #$0F                    ; DB60
    ASL A                       ; DB62
    ASL A                       ; DB63
    ASL A                       ; DB64
    ASL A                       ; DB65
    STA ScrollX                 ; DB66
    LDA $58                     ; DB68
    AND #$10                    ; DB6A
    LSR A                       ; DB6C
    LSR A                       ; DB6D
    LSR A                       ; DB6E
    STA $0F                     ; DB6F
    LDA $59                     ; DB71
    AND #$10                    ; DB73
    LSR A                       ; DB75
    LSR A                       ; DB76
    LSR A                       ; DB77
    LSR A                       ; DB78
    ORA $0F                     ; DB79
    CLC                         ; DB7B
    ADC #$00                    ; DB7C
    AND #$03                    ; DB7E
    STA $0F                     ; DB80
    LDA PPUCTRL_Shadow          ; DB82
    AND #$FC                    ; DB84
    ORA $0F                     ; DB86
    STA PPUCTRL_Shadow          ; DB88
    JSR WaitVBlankStart         ; DB8A
    JSR UploadPalette           ; DB8D
    LDA ScrollX                 ; DB90
    STA PPUSCROLL               ; DB92
    LDA ScrollY                 ; DB95
    STA PPUSCROLL               ; DB97
    LDA Reg2010_Shadow          ; DB9A
    STA VT_GFXCTRL1             ; DB9C
    LDA PPUCTRL_Shadow          ; DB9F
    STA PPUCTRL                 ; DBA1
    LDA PPUMASK_Shadow          ; DBA4
    STA PPUMASK                 ; DBA6
    RTS                         ; DBA9
DrawStageNametables:
    LDA $4A                     ; DBAA
    AND #$03                    ; DBAC
    JSR JumpTableA              ; DBAE
    .word DrawNametablesLayout0 ; DBB1
    .word DrawNametablesLayout1 ; DBB3
; data region $33DBB5-$33DBB8 (table): jump table of 4 words after JSR JumpTableA at $DBAE (bank 19E), entries 2,3 not taken in recorded play; their targets $DBE8, $DC07 decoded as code
    .word DrawNametablesLayout2 ; DBB5
    .word DrawNametablesLayout3 ; DBB7
DrawNametablesLayout0:
    LDA #$00                    ; DBB9
    STA $17                     ; DBBB
    LDA #$00                    ; DBBD
    STA $00                     ; DBBF
    LDA #$20                    ; DBC1
    STA $01                     ; DBC3
    JSR DrawNametable           ; DBC5
    RTS                         ; DBC8
DrawNametablesLayout1:
    LDA #$00                    ; DBC9
    STA $17                     ; DBCB
    LDA #$00                    ; DBCD
    STA $00                     ; DBCF
    LDA #$20                    ; DBD1
    STA $01                     ; DBD3
    JSR DrawNametable           ; DBD5
    LDA #$01                    ; DBD8
    STA $17                     ; DBDA
    LDA #$00                    ; DBDC
    STA $00                     ; DBDE
    LDA #$2C                    ; DBE0
    STA $01                     ; DBE2
    JSR DrawNametable           ; DBE4
    RTS                         ; DBE7
DrawNametablesLayout2:
    LDA #$00                    ; DBE8
    STA $17                     ; DBEA
    LDA #$00                    ; DBEC
    STA $00                     ; DBEE
    .byte $A9
; data region $33DBF1-$33DC06 (code): bank 19E $DBF1-$DC07: reached from the fall-through of STA $DBEE
    .byte $20,$85,$01,$20,$17,$DC,$A9,$01,$85,$17,$A9,$00,$85,$00,$A9,$2C
    .byte $85,$01,$20,$17,$DC,$60
DrawNametablesLayout3:
    LDA #$00                    ; DC07
    STA $17                     ; DC09
    LDA #$00                    ; DC0B
    STA $00                     ; DC0D
    LDA #$20                    ; DC0F
    STA $01                     ; DC11
    JSR DrawNametable           ; DC13
    RTS                         ; DC16
DrawNametable:
    LDA $4E                     ; DC17
    CLC                         ; DC19
    ADC $17                     ; DC1A
    STA $06                     ; DC1C
    LDA $4F                     ; DC1E
    ADC #$00                    ; DC20
    STA $07                     ; DC22
    LSR $06                     ; DC24
    ROR $07                     ; DC26
    LSR $06                     ; DC28
    ROR $07                     ; DC2A
    LSR $06                     ; DC2C
    ROR $07                     ; DC2E
    LDA #$05                    ; DC30
    CLC                         ; DC32
    ADC $06                     ; DC33
    STA $02                     ; DC35
    LDA #$00                    ; DC37
    CLC                         ; DC39
    ADC $07                     ; DC3A
    STA $03                     ; DC3C
    LDA $02                     ; DC3E
    ASL A                       ; DC40
    STA Addr8000Bank            ; DC41
    JSR MapRom8000              ; DC43
    LDA $4E                     ; DC46
    CLC                         ; DC48
    ADC $17                     ; DC49
    AND #$07                    ; DC4B
    STA $07                     ; DC4D
    LDA $4F                     ; DC4F
    ADC #$00                    ; DC51
    STA $06                     ; DC53
    ASL $07                     ; DC55
    ASL $07                     ; DC57
    LDA $07                     ; DC59
    CLC                         ; DC5B
    ADC #$80                    ; DC5C
    STA $05                     ; DC5E
    LDA $06                     ; DC60
    STA $04                     ; DC62
    LDA $01                     ; DC64
    STA PPUADDR                 ; DC66
    LDA $00                     ; DC69
    STA PPUADDR                 ; DC6B
    LDA #$00                    ; DC6E
    STA $06                     ; DC70
    LDA #$04                    ; DC72
    STA $07                     ; DC74
    LDY #$00                    ; DC76
LDC78:
    LDA ($04),Y                 ; DC78
    STA PPUDATA                 ; DC7A
    LDA $04                     ; DC7D
    CLC                         ; DC7F
    ADC #$01                    ; DC80
    STA $04                     ; DC82
    LDA $05                     ; DC84
    ADC #$00                    ; DC86
    STA $05                     ; DC88
    LDA $06                     ; DC8A
    SEC                         ; DC8C
    SBC #$01                    ; DC8D
    STA $06                     ; DC8F
    LDA $07                     ; DC91
    SBC #$00                    ; DC93
    STA $07                     ; DC95
    LDA $06                     ; DC97
    ORA $07                     ; DC99
    BNE LDC78                   ; DC9B
    LDA $04                     ; DC9D
    SEC                         ; DC9F
    SBC #$40                    ; DCA0
    STA $04                     ; DCA2
    LDA $05                     ; DCA4
    SBC #$00                    ; DCA6
    STA $05                     ; DCA8
    LDA $01                     ; DCAA
    AND #$04                    ; DCAC
    STA $00                     ; DCAE
    LDA $01                     ; DCB0
    AND #$08                    ; DCB2
    LSR A                       ; DCB4
    ORA $00                     ; DCB5
    ASL A                       ; DCB7
    ASL A                       ; DCB8
    ASL A                       ; DCB9
    ASL A                       ; DCBA
    TAX                         ; DCBB
    LDY #$00                    ; DCBC
LDCBE:
    LDA ($04),Y                 ; DCBE
    STA $0140,X                 ; DCC0
    INX                         ; DCC3
    INY                         ; DCC4
    CPY #$40                    ; DCC5
    BNE LDCBE                   ; DCC7
    RTS                         ; DCC9
QueueScreenBlockX2:
    TYA                         ; DCCA
    PHA                         ; DCCB
    TXA                         ; DCCC
    PHA                         ; DCCD
    LSR $05                     ; DCCE
    ROR $04                     ; DCD0
    LSR $03                     ; DCD2
    ROR $02                     ; DCD4
    LDA $05                     ; DCD6
    LSR A                       ; DCD8
    LSR A                       ; DCD9
    CLC                         ; DCDA
    ADC $4E                     ; DCDB
    LSR A                       ; DCDD
    LSR A                       ; DCDE
    LSR A                       ; DCDF
    CLC                         ; DCE0
    ADC #$05                    ; DCE1
    ASL A                       ; DCE3
    STA Addr8000Bank            ; DCE4
    JSR MapRom8000              ; DCE6
    LDA $05                     ; DCE9
    AND #$03                    ; DCEB
    STA $01                     ; DCED
    LDA $05                     ; DCEF
    LSR A                       ; DCF1
    LSR A                       ; DCF2
    CLC                         ; DCF3
    ADC $4E                     ; DCF4
    AND #$07                    ; DCF6
    ASL A                       ; DCF8
    ASL A                       ; DCF9
    CLC                         ; DCFA
    ADC $01                     ; DCFB
    CLC                         ; DCFD
    ADC #$80                    ; DCFE
    STA $05                     ; DD00
    LDA $03                     ; DD02
    CLC                         ; DD04
    AND #$0F                    ; DD05
    ADC #$20                    ; DD07
    STA $03                     ; DD09
    LDX #$00                    ; DD0B
LDD0D:
    LDY #$00                    ; DD0D
    TXA                         ; DD0F
    PHA                         ; DD10
    LDX VramQueueWrite          ; DD11
    LDA $03                     ; DD13
    STA VramQueue,X             ; DD15
    INX                         ; DD18
    LDA $02                     ; DD19
    STA VramQueue,X             ; DD1B
    INX                         ; DD1E
    LDA $06                     ; DD1F
    SEC                         ; DD21
    SBC #$01                    ; DD22
    ORA #$40                    ; DD24
    STA VramQueue,X             ; DD26
    INX                         ; DD29
LDD2A:
    LDA ($04),Y                 ; DD2A
    STA VramQueue,X             ; DD2C
    INX                         ; DD2F
    INY                         ; DD30
    CPY $06                     ; DD31
    BNE LDD2A                   ; DD33
    STX VramQueueWrite          ; DD35
    PLA                         ; DD37
    TAX                         ; DD38
    LDA $04                     ; DD39
    CLC                         ; DD3B
    ADC #$20                    ; DD3C
    STA $04                     ; DD3E
    LDA $05                     ; DD40
    ADC #$00                    ; DD42
    STA $05                     ; DD44
    LDA $02                     ; DD46
    CLC                         ; DD48
    ADC #$20                    ; DD49
    STA $02                     ; DD4B
    LDA $03                     ; DD4D
    ADC #$00                    ; DD4F
    STA $03                     ; DD51
    INX                         ; DD53
    CPX $07                     ; DD54
    BNE LDD0D                   ; DD56
    PLA                         ; DD58
    TAX                         ; DD59
    PLA                         ; DD5A
    TAY                         ; DD5B
    RTS                         ; DD5C
QueueScreenBlockX2_2:
    TYA                         ; DD5D
    PHA                         ; DD5E
    TXA                         ; DD5F
    PHA                         ; DD60
    LSR $05                     ; DD61
    ROR $04                     ; DD63
    LSR $03                     ; DD65
    ROR $02                     ; DD67
    LDA $05                     ; DD69
    LSR A                       ; DD6B
    LSR A                       ; DD6C
    CLC                         ; DD6D
    ADC $4E                     ; DD6E
    LSR A                       ; DD70
    LSR A                       ; DD71
    LSR A                       ; DD72
    CLC                         ; DD73
    ADC #$05                    ; DD74
    ASL A                       ; DD76
    STA Addr8000Bank            ; DD77
    JSR MapRom8000              ; DD79
    LDX #$00                    ; DD7C
CopyScreenAttributeRow:
    LDY #$00                    ; DD7E
CopyScreenAttribute:
    TYA                         ; DD80
    PHA                         ; DD81
    STA $17                     ; DD82
    CLC                         ; DD84
    ADC $04                     ; DD85
    STA $00                     ; DD87
    LDA $05                     ; DD89
    ADC #$00                    ; DD8B
    AND #$03                    ; DD8D
    STA $01                     ; DD8F
    LSR $01                     ; DD91
    ROR $00                     ; DD93
    LSR $01                     ; DD95
    ROR $00                     ; DD97
    LSR $01                     ; DD99
    ROR $00                     ; DD9B
    LSR $01                     ; DD9D
    ROR $00                     ; DD9F
    LSR $01                     ; DDA1
    ROR $00                     ; DDA3
    LSR $01                     ; DDA5
    ROR $00                     ; DDA7
    LSR $01                     ; DDA9
    ROR $00                     ; DDAB
    ASL $00                     ; DDAD
    ASL $00                     ; DDAF
    ASL $00                     ; DDB1
    LDA $04                     ; DDB3
    CLC                         ; DDB5
    ADC $17                     ; DDB6
    AND #$1F                    ; DDB8
    LSR A                       ; DDBA
    LSR A                       ; DDBB
    CLC                         ; DDBC
    ADC $00                     ; DDBD
    CLC                         ; DDBF
    ADC #$C0                    ; DDC0
    STA $00                     ; DDC2
    LDA #$03                    ; DDC4
    STA $01                     ; DDC6
    LDA $05                     ; DDC8
    LSR A                       ; DDCA
    LSR A                       ; DDCB
    CLC                         ; DDCC
    ADC $4E                     ; DDCD
    AND #$07                    ; DDCF
    ASL A                       ; DDD1
    ASL A                       ; DDD2
    CLC                         ; DDD3
    ADC $01                     ; DDD4
    CLC                         ; DDD6
    ADC #$80                    ; DDD7
    STA $01                     ; DDD9
    LDY #$00                    ; DDDB
    LDA ($00),Y                 ; DDDD
    STA $0E                     ; DDDF
    LDA $04                     ; DDE1
    CLC                         ; DDE3
    ADC $17                     ; DDE4
    AND #$40                    ; DDE6
    LSR A                       ; DDE8
    LSR A                       ; DDE9
    LSR A                       ; DDEA
    LSR A                       ; DDEB
    LSR A                       ; DDEC
    STA $0F                     ; DDED
    LDA $04                     ; DDEF
    CLC                         ; DDF1
    ADC $17                     ; DDF2
    AND #$02                    ; DDF4
    LSR A                       ; DDF6
    CLC                         ; DDF7
    ADC $0F                     ; DDF8
    TAY                         ; DDFA
    LDA $0E                     ; DDFB
    AND LDEEF,Y                 ; DDFD
CopyScreenAttributeShift:
    CPY #$00                    ; DE00
    BEQ LDE0A                   ; DE02
    LSR A                       ; DE04
    LSR A                       ; DE05
    DEY                         ; DE06
    JMP CopyScreenAttributeShift; DE07
LDE0A:
    STA $0F                     ; DE0A
    PLA                         ; DE0C
    TAY                         ; DE0D
    CLC                         ; DE0E
    ADC $02                     ; DE0F
    STA $00                     ; DE11
    LDA $03                     ; DE13
    ADC #$00                    ; DE15
    AND #$03                    ; DE17
    STA $01                     ; DE19
    TXA                         ; DE1B
    PHA                         ; DE1C
    TYA                         ; DE1D
    PHA                         ; DE1E
    LSR $01                     ; DE1F
    ROR $00                     ; DE21
    LSR $01                     ; DE23
    ROR $00                     ; DE25
    LSR $01                     ; DE27
    ROR $00                     ; DE29
    LSR $01                     ; DE2B
    ROR $00                     ; DE2D
    LSR $01                     ; DE2F
    ROR $00                     ; DE31
    LSR $01                     ; DE33
    ROR $00                     ; DE35
    LSR $01                     ; DE37
    ROR $00                     ; DE39
    ASL $00                     ; DE3B
    ASL $00                     ; DE3D
    ASL $00                     ; DE3F
    LDA $02                     ; DE41
    CLC                         ; DE43
    ADC $17                     ; DE44
    AND #$1F                    ; DE46
    LSR A                       ; DE48
    LSR A                       ; DE49
    CLC                         ; DE4A
    ADC $00                     ; DE4B
    STA $00                     ; DE4D
    LDA $03                     ; DE4F
    AND #$04                    ; DE51
    ASL A                       ; DE53
    ASL A                       ; DE54
    ASL A                       ; DE55
    ASL A                       ; DE56
    CLC                         ; DE57
    ADC $00                     ; DE58
    TAX                         ; DE5A
    LDA $03                     ; DE5B
    AND #$FC                    ; DE5D
    CLC                         ; DE5F
    ADC #$03                    ; DE60
    CLC                         ; DE62
    ADC #$20                    ; DE63
    STA $01                     ; DE65
    LDA $00                     ; DE67
    CLC                         ; DE69
    ADC #$C0                    ; DE6A
    STA $00                     ; DE6C
    LDA $02                     ; DE6E
    CLC                         ; DE70
    ADC $17                     ; DE71
    AND #$40                    ; DE73
    LSR A                       ; DE75
    LSR A                       ; DE76
    LSR A                       ; DE77
    LSR A                       ; DE78
    LSR A                       ; DE79
    STA $0E                     ; DE7A
    LDA $02                     ; DE7C
    CLC                         ; DE7E
    ADC $17                     ; DE7F
    AND #$02                    ; DE81
    LSR A                       ; DE83
    CLC                         ; DE84
    ADC $0E                     ; DE85
    ASL A                       ; DE87
    ASL A                       ; DE88
    CLC                         ; DE89
    ADC $0F                     ; DE8A
    TAY                         ; DE8C
    LDA $0140,X                 ; DE8D
    AND LDF03,Y                 ; DE90
    ORA LDEF3,Y                 ; DE93
    STA $0140,X                 ; DE96
    LDA $0140,X                 ; DE99
    STA $0E                     ; DE9C
    LDX VramQueueWrite          ; DE9E
    LDA $01                     ; DEA0
    STA VramQueue,X             ; DEA2
    INX                         ; DEA5
    LDA $00                     ; DEA6
    STA VramQueue,X             ; DEA8
    INX                         ; DEAB
    LDA #$40                    ; DEAC
    STA VramQueue,X             ; DEAE
    INX                         ; DEB1
    LDA $0E                     ; DEB2
    STA VramQueue,X             ; DEB4
    INX                         ; DEB7
    STX VramQueueWrite          ; DEB8
    PLA                         ; DEBA
    TAY                         ; DEBB
    PLA                         ; DEBC
    TAX                         ; DEBD
    INY                         ; DEBE
    INY                         ; DEBF
    CPY $06                     ; DEC0
    BEQ LDEC7                   ; DEC2
    JMP CopyScreenAttribute     ; DEC4
LDEC7:
    LDA $04                     ; DEC7
    CLC                         ; DEC9
    ADC #$40                    ; DECA
    STA $04                     ; DECC
    LDA $05                     ; DECE
    ADC #$00                    ; DED0
    STA $05                     ; DED2
    LDA $02                     ; DED4
    CLC                         ; DED6
    ADC #$40                    ; DED7
    STA $02                     ; DED9
    LDA $03                     ; DEDB
    ADC #$00                    ; DEDD
    STA $03                     ; DEDF
    INX                         ; DEE1
    INX                         ; DEE2
    CPX $07                     ; DEE3
    BEQ LDEEA                   ; DEE5
    JMP CopyScreenAttributeRow  ; DEE7
LDEEA:
    PLA                         ; DEEA
    TAX                         ; DEEB
    PLA                         ; DEEC
    TAY                         ; DEED
    RTS                         ; DEEE
LDEEF:
    .byte $03,$0C,$30,$C0
LDEF3:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LDF03:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
