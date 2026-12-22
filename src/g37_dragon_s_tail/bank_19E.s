; Dragon's Tail -- bank $19E, file $33C000-$33DFFF, CPU $C000-$DFFF
; code 4668 bytes, CPU data 1371, graphics 0, untouched 2938
.segment "BANK_19E"

; data region $33C000-$33C000 (unused): bank number byte: $0C, the first byte of program bank 19E (like $08 at 19C:$8000 and $0E at 19F:$E000); no instruction operand, word or immediate pair in banks 19C-19F reads $C000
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
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C07F-$33C07F (unused): byte +$12 of frame record $C06D (entry 3 of the frame table at $C001): the last header byte, which no code reads (DrawObject reads +0..+$11 through SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, DrawObjectSprites starts at LDY #$13; no LDY #$12 in banks 19C-19F)
    .byte $15
; data region $33C080-$33C094 (sprite): bank 19E: frame record at $C06D: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$03,$01,$00,$08,$04,$01,$08,$00,$05,$01,$08,$08,$06
    .byte $01,$10,$00,$07,$01
LC095:
; data region $33C095-$33C0A6 (table): bank 19E: frame record at $C095 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr LC105                 ; C097
    .addr LC115                 ; C099
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C0A7-$33C0A7 (unused): byte +$12 of frame record $C095 (entry 4 of the frame table at $C001), which no code reads (see $C07F)
    .byte $15
; data region $33C0A8-$33C0B8 (sprite): bank 19E: frame record at $C095: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$08,$01,$00,$08,$09,$01,$08,$00,$0A,$01,$08,$08,$0B
    .byte $01
LC0B9:
; data region $33C0B9-$33C0CA (table): bank 19E: frame record at $C0B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr LC105                 ; C0BB
    .addr LC115                 ; C0BD
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C0CB-$33C0CB (unused): byte +$12 of frame record $C0B9 (entry 5 of the frame table at $C001), which no code reads (see $C07F)
    .byte $15
; data region $33C0CC-$33C0DC (sprite): bank 19E: frame record at $C0B9: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$0C,$01,$00,$08,$0D,$01,$08,$00,$0E,$01,$08,$08,$0F
    .byte $01
LC0DD:
; data region $33C0DD-$33C0EE (table): bank 19E: frame record at $C0DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00
    .addr LC115                 ; C0E1
    .byte $00,$00,$00,$00,$00,$00,$08,$28,$00,$00,$08,$28
; data region $33C0EF-$33C0EF (unused): byte +$12 of frame record $C0DD (entry 6 of the frame table at $C001), which no code reads (see $C07F)
    .byte $15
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
    .byte $03,$01,$FB,$04,$03,$41,$03,$FC,$04,$01,$03,$04,$05,$01
; data region $33C1B1-$33C1C0 (unused): 16-byte $0E palette block for slot 0 of frames 7-9 (their slot 1 palette $C1C1 = this block + 16): the frames' slot 0 pointer is 0, so SetObjectPalettes skips it and nothing points here
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC1C1:
; data region $33C1C1-$33C1C1 (unused): byte +0 of the sprite palette at $C1C1 (colour 0): SetObjectPalettes copies 15 bytes from pointer+1, so no code reads it
    .byte $0E,$07,$27,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $33C1D1-$33C1F0 (unused): two 16-byte $0E palette blocks for slots 2 and 3 of frames 7-9 (after their slot 1 palette $C1C1), which no header points at (slot 2/3 pointers are 0); ends at frame record $C1F1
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
    .byte $00,$00,$08,$20,$08,$20,$08,$20,$08,$20
; data region $33C257-$33C257 (unused): byte +$12 of frame record $C245 (entry 11 of the frame table at $C001), which no code reads (see $C07F)
    .byte $1C
; data region $33C258-$33C298 (sprite): bank 19E: frame record at $C245: count byte at +$13 and 16 4-byte sprite entries read by the sprite-record drawer
    .byte $10,$F8,$E0,$0C,$02,$F8,$E8,$0D,$02,$F8,$F0,$0E,$02,$F8,$F8,$0F
    .byte $02,$F8,$00,$10,$02,$F8,$08,$11,$02,$F8,$10,$12,$02,$F8,$18,$13
    .byte $02,$00,$E0,$14,$02,$00,$E8,$15,$02,$00,$F0,$16,$02,$00,$F8,$17
    .byte $02,$00,$00,$18,$02,$00,$08,$19,$02,$00,$10,$1A,$02,$00,$18,$1B
    .byte $02
LC299:
; data region $33C299-$33C299 (unused): byte +0 of the sprite palette at $C299 (slot 0 of frame 10): SetObjectPalettes copies 15 bytes from pointer+1, so no code reads it
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $33C2A9-$33C2B8 (unused): 16-byte $0E palette block for slot 1 of frames 10-11 (between slot 0 $C299 and slot 2 $C2B9), which no header points at (slot 1 pointers are 0)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC2B9:
; data region $33C2B9-$33C2B9 (unused): byte +0 of the sprite palette at $C2B9 (slot 2 of frames 10-11): SetObjectPalettes copies 15 bytes from pointer+1, so no code reads it
    .byte $0E,$01,$21,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $33C2C9-$33C2D8 (unused): 16-byte $0E palette block for slot 3 of frames 10-11 (after slot 2 $C2B9), which no header points at (slot 3 pointers are 0); ends at frame record $C2D9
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
    .byte $15,$03,$08,$20,$16,$03,$08,$28,$17,$03
; data region $33C361-$33C384 (unused): $0E palette blocks for slots 0 and 1 and the start of slot 2 of frames 12-13 (their slot 3 palette $C391 = $C361 + 48), which no header points at (slot 0-2 pointers are 0)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC391:
    .byte $0E,$19,$29,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC3A1:
; data region $33C3A1-$33C3B2 (table): bank 19E: frame record at $C3A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$01,$00,$00,$00,$00,$00,$00
    .addr LC3F9                 ; C3A9
    .byte $00,$00,$08,$28,$00,$00,$08,$28
; data region $33C3B3-$33C3B3 (unused): byte +$12 of frame record $C3A1 (entry 14 of the frame table at $C001), which no code reads (see $C07F)
    .byte $05
; data region $33C3B4-$33C3C8 (sprite): bank 19E: frame record at $C3A1: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$00,$03,$00,$08,$01,$03,$00,$10,$02,$03,$00,$18,$03
    .byte $03,$00,$20,$04,$03
; data region $33C3C9-$33C3F8 (unused): three 16-byte $0E palette blocks for slots 0-2 of frame 14 (its slot 3 palette $C3F9 = $C3C9 + 48), which no header points at (slot 0-2 pointers are 0)
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC3F9:
; data region $33C3F9-$33C3F9 (unused): byte +0 of the sprite palette at $C3F9 (slot 3 of frame 14): SetObjectPalettes copies 15 bytes from pointer+1, so no code reads it
    .byte $0E
; data region $33C3FA-$33C408 (palette): bank 19E: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $C3F9 in the headers of record(s) $C3A1
    .byte $0E,$0E,$20,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
LC409:
; data region $33C409-$33C41A (table): bank 19E: frame record at $C409 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C40B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C41B-$33C41B (unused): byte +$12 of frame record $C409 (entry 15 of the frame table at $C001), which no code reads (see $C07F)
    .byte $0D
; data region $33C41C-$33C430 (sprite): bank 19E: frame record at $C409: count byte at +$13 and 5 4-byte sprite entries read by the sprite-record drawer
    .byte $05,$00,$00,$00,$00,$00,$08,$01,$00,$08,$00,$02,$00,$08,$08,$03
    .byte $00,$10,$00,$04,$00
LC431:
; data region $33C431-$33C442 (table): bank 19E: frame record at $C431 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C433
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C443-$33C443 (unused): byte +$12 of frame record $C431 (entry 16 of the frame table at $C001), which no code reads (see $C07F)
    .byte $0D
; data region $33C444-$33C454 (sprite): bank 19E: frame record at $C431: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$05,$00,$00,$08,$06,$00,$08,$00,$07,$00,$08,$08,$08
    .byte $00
LC455:
; data region $33C455-$33C466 (table): bank 19E: frame record at $C455 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $40,$01
    .addr LC479                 ; C457
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$18,$10,$00,$00,$18,$10
; data region $33C467-$33C467 (unused): byte +$12 of frame record $C455 (entry 17 of the frame table at $C001), which no code reads (see $C07F)
    .byte $0D
; data region $33C468-$33C478 (sprite): bank 19E: frame record at $C455: count byte at +$13 and 4 4-byte sprite entries read by the sprite-record drawer
    .byte $04,$00,$00,$09,$00,$00,$08,$0A,$00,$08,$00,$0B,$00,$08,$08,$0C
    .byte $00
LC479:
    .byte $0E
; data region $33C47A-$33C488 (palette): bank 19E: palette data copied to the palette buffer by SetObjectPalettes (15 bytes from pointer+1), pointer(s) $C479 in the headers of record(s) $C409, $C431, $C455
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$19,$29,$20,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
; data region $33C4A8-$33C4B8 (unused): last byte of the slot 2 block and the 16-byte slot 3 block of $0E palette filler for frames 15-17 (slot 0 palette $C479, slots 1-3 at $C489/$C499/$C4A9), which no header points at (slot 1-3 pointers are 0); ends at the code at $C4B9
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E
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
    STA StageStartNametable     ; C4DF
    LDA #$00                    ; C4E1
    STA StageStartScrollY       ; C4E3
    STA StageStartScrollX       ; C4E5
    LDA #$02                    ; C4E7
    STA StageNumber             ; C4E9
    JSR LoadStage               ; C4EB
    JSR DrawStageTitleNumber    ; C4EE
    LDA #$FE                    ; C4F1
    STA SndRequest              ; C4F3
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
    STA SndRequest              ; C505
    JSR ClearObjectsAndSprites  ; C508
    LDA #$01                    ; C50B
    STA StageNumber             ; C50D
    JSR LoadStage               ; C50F
    JSR InitFlameCounter        ; C512
    JSR LoadWallBlocks          ; C515
    JSR DrawFlameCounter        ; C518
    JSR DrawStageNumber         ; C51B
    JSR InitDragon              ; C51E
    LDA #$00                    ; C521
    STA HeadNextX               ; C523
    LDA #$00                    ; C526
    STA HeadNextY               ; C528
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
    STA DrawDragonOn            ; C579
    RTS                         ; C57C
InitDragon:
; 5 segments moving left, tiles $55 (head), $59, $5F (tail) at Y $38, X $C8-$E8; length $05B1 = 5, step delay $05A1 = $10, flame list empty
    LDA #$00                    ; C57D
    STA EVTType                 ; C57F
    STA SegmentDirs             ; C582
    STA SegmentDirs+1           ; C585
    STA SegmentDirs+2           ; C588
    STA SegmentDirs+3           ; C58B
    LDA #$FF                    ; C58E
    STA SegmentDirs+4           ; C590
    LDA #$55                    ; C593
    STA SegmentTiles            ; C595
    LDA #$59                    ; C598
    STA SegmentTiles+1          ; C59A
    STA SegmentTiles+2          ; C59D
    STA SegmentTiles+3          ; C5A0
    LDA #$5F                    ; C5A3
    STA SegmentTiles+4          ; C5A5
    LDA #$FF                    ; C5A8
    STA SegmentTiles+5          ; C5AA
    LDA #$C8                    ; C5AD
    STA SegmentPos              ; C5AF
    LDA #$38                    ; C5B2
    STA SegmentPos+1            ; C5B4
    LDA #$D0                    ; C5B7
    STA SegmentPos+2            ; C5B9
    LDA #$38                    ; C5BC
    STA SegmentPos+3            ; C5BE
    LDA #$D8                    ; C5C1
    STA SegmentPos+4            ; C5C3
    LDA #$38                    ; C5C6
    STA SegmentPos+5            ; C5C8
    LDA #$E0                    ; C5CB
    STA SegmentPos+6            ; C5CD
    LDA #$38                    ; C5D0
    STA SegmentPos+7            ; C5D2
    LDA #$E8                    ; C5D5
    STA SegmentPos+8            ; C5D7
    LDA #$38                    ; C5DA
    STA SegmentPos+9            ; C5DC
    LDA #$FF                    ; C5DF
    STA SegmentPos+10           ; C5E1
    LDA #$05                    ; C5E4
    STA DragonLength            ; C5E6
    LDA #$00                    ; C5E9
    STA StepTimer               ; C5EB
    STA TurnRequested           ; C5EE
    STA DragonStarted           ; C5F1
    LDA #$10                    ; C5F4
    STA StepDelay               ; C5F6
    LDA #$FF                    ; C5F9
    STA FlameList               ; C5FB
    LDA #$00                    ; C5FE
    STA Crashed                 ; C600
    RTS                         ; C603
UpdateDragon:
; unless crashed ($05BA) or not started ($05B3): counts $05A2 up to $05A1, then CalcTailScreenAddr, CheckHeadMove, MoveDragon, CalcSegmentScreenAddrs
    LDA Crashed                 ; C604
    CMP #$01                    ; C607
    BEQ LC64B                   ; C609
    LDA DragonStarted           ; C60B
    CMP #$00                    ; C60E
    BEQ LC64B                   ; C610
    LDA TurnRequested           ; C612
    CMP #$01                    ; C615
    BEQ LC628                   ; C617
    LDA StepTimer               ; C619
    CMP StepDelay               ; C61C
    BCS LC642                   ; C61F
    CLC                         ; C621
    ADC #$01                    ; C622
    STA StepTimer               ; C624
    RTS                         ; C627
LC628:
    JSR CalcTailScreenAddr      ; C628
    LDA #$00                    ; C62B
    STA KeepTailTile            ; C62D
    JSR CheckHeadMove           ; C630
    LDA #$00                    ; C633
    STA StepTimer               ; C635
    STA TurnRequested           ; C638
    JSR MoveDragon              ; C63B
    JSR CalcSegmentScreenAddrs  ; C63E
    RTS                         ; C641
LC642:
    LDA EVTType                 ; C642
    STA NewHeadDir              ; C645
    JMP LC628                   ; C648
LC64B:
    RTS                         ; C64B
CalcSegmentScreenAddrs:
; for each segment: PPU address $2000 + (Y/8)*32 + X/8 into $0B02+2n/$0B03+2n; sets $05B2
    LDA #$01                    ; C64C
    STA DrawDragonOn            ; C64E
    LDY #$00                    ; C651
    LDX #$00                    ; C653
LC655:
    LDA SegmentPos,Y            ; C655
    CMP #$FF                    ; C658
    BNE LC65D                   ; C65A
    RTS                         ; C65C
LC65D:
    LSR A                       ; C65D
    LSR A                       ; C65E
    LSR A                       ; C65F
    STA TileCol                 ; C660
    LDA SegmentPos+1,Y          ; C663
    LSR A                       ; C666
    LSR A                       ; C667
    LSR A                       ; C668
    STA TileRow                 ; C669
    LDA TileRow                 ; C66C
    STA MultiplyCount           ; C66F
    LDA #$20                    ; C672
    STA Multiplicand            ; C674
    JSR MultiplyByAdding        ; C677
    LDA Product                 ; C67A
    CLC                         ; C67D
    ADC TileCol                 ; C67E
    STA Product                 ; C681
    LDA Product+1               ; C684
    ADC #$20                    ; C687
    STA Product+1               ; C689
    LDA Product+1               ; C68C
    STA SegmentPpuAddr+2,Y      ; C68F
    LDA Product                 ; C692
    STA SegmentPpuAddr+3,Y      ; C695
    INY                         ; C698
    INY                         ; C699
    INX                         ; C69A
    JMP LC655                   ; C69B
MultiplyByAdding:
; $0581/$0582 = $0583 * $0585 by repeated addition
    LDA #$00                    ; C69E
    STA Product                 ; C6A0
    STA Product+1               ; C6A3
    LDA MultiplyCount           ; C6A6
    CMP #$00                    ; C6A9
    BEQ LC6C4                   ; C6AB
LC6AD:
    LDA Multiplicand            ; C6AD
    CLC                         ; C6B0
    ADC Product                 ; C6B1
    STA Product                 ; C6B4
    LDA Product+1               ; C6B7
    ADC #$00                    ; C6BA
    STA Product+1               ; C6BC
    DEC MultiplyCount           ; C6BF
    BNE LC6AD                   ; C6C2
LC6C4:
    RTS                         ; C6C4
MoveDragon:
; ShiftSegmentDirections, ShiftSegmentPositions (moves the head 8 pixels), SetSegmentTiles
    LDA NewHeadDir              ; C6C5
    STA SegmentDir              ; C6C8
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
    LDA SegmentDir              ; C6F7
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
    LDA SegmentPos,Y            ; C70E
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
    LDA SegmentPos,X            ; C71E
    STA SegmentPos,Y            ; C721
    DEY                         ; C724
    DEX                         ; C725
    CPX #$FF                    ; C726
    BEQ LC72D                   ; C728
    JMP LC71E                   ; C72A
LC72D:
    LDA EVTType                 ; C72D
    STA SegmentDir              ; C730
    CMP #$00                    ; C733
    BEQ LC743                   ; C735
    CMP #$01                    ; C737
    BEQ LC74D                   ; C739
    CMP #$02                    ; C73B
    BEQ LC757                   ; C73D
    CMP #$03                    ; C73F
    BEQ LC761                   ; C741
LC743:
    LDA SegmentPos              ; C743
    SEC                         ; C746
    SBC #$08                    ; C747
    STA SegmentPos              ; C749
    RTS                         ; C74C
LC74D:
    LDA SegmentPos              ; C74D
    CLC                         ; C750
    ADC #$08                    ; C751
    STA SegmentPos              ; C753
    RTS                         ; C756
LC757:
    LDA SegmentPos+1            ; C757
    SEC                         ; C75A
    SBC #$08                    ; C75B
    STA SegmentPos+1            ; C75D
    RTS                         ; C760
LC761:
    LDA SegmentPos+1            ; C761
    CLC                         ; C764
    ADC #$08                    ; C765
    STA SegmentPos+1            ; C767
    RTS                         ; C76A
SetSegmentTiles:
; picks each segment's tile ($0900+n) from the offsets to its neighbours; head tile $55 + direction, tail $5F + direction
    LDY #$00                    ; C76B
    LDX #$01                    ; C76D
LC76F:
    LDA EVTType,X               ; C76F
    STA SegmentDir              ; C772
    LDA SegmentPos,Y            ; C775
    STA PrevSegX                ; C778
    LDA SegmentPos+1,Y          ; C77B
    STA PrevSegY                ; C77E
    LDA SegmentPos+2,Y          ; C781
    STA CurSegX                 ; C784
    LDA SegmentPos+3,Y          ; C787
    STA CurSegY                 ; C78A
    LDA SegmentPos+4,Y          ; C78D
    STA NextSegX                ; C790
    LDA SegmentPos+5,Y          ; C793
    STA NextSegY                ; C796
    LDA CurSegX                 ; C799
    CMP #$FF                    ; C79C
    BNE LC7A3                   ; C79E
    JMP LC8F4                   ; C7A0
LC7A3:
    LDA PrevSegX                ; C7A3
    SEC                         ; C7A6
    SBC NextSegX                ; C7A7
    STA CellX                   ; C7AA
    LDA PrevSegY                ; C7AD
    SEC                         ; C7B0
    SBC NextSegY                ; C7B1
    STA CellY                   ; C7B4
    LDA CellX                   ; C7B7
    CMP #$F0                    ; C7BA
    BNE LC7C1                   ; C7BC
    JMP LC8CE                   ; C7BE
LC7C1:
    LDA CellX                   ; C7C1
    CMP #$10                    ; C7C4
    BNE LC7CB                   ; C7C6
    JMP LC8D6                   ; C7C8
LC7CB:
    LDA CellY                   ; C7CB
    CMP #$F0                    ; C7CE
    BNE LC7D5                   ; C7D0
    JMP LC8DE                   ; C7D2
LC7D5:
    LDA CellY                   ; C7D5
    CMP #$10                    ; C7D8
    BNE LC7DF                   ; C7DA
    JMP LC8E6                   ; C7DC
LC7DF:
    LDA CellX                   ; C7DF
    CMP #$F8                    ; C7E2
    BNE LC7E9                   ; C7E4
    JMP LC7EC                   ; C7E6
LC7E9:
    JMP LC85D                   ; C7E9
LC7EC:
    LDA CellY                   ; C7EC
    CMP #$08                    ; C7EF
    BEQ LC7F7                   ; C7F1
    CMP #$F8                    ; C7F3
    BEQ LC82A                   ; C7F5
LC7F7:
    LDA SegmentDir              ; C7F7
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
    STA SegmentTiles,X          ; C80C
    JMP LC8EE                   ; C80F
LC812:
    LDA #$5E                    ; C812
    STA SegmentTiles,X          ; C814
    JMP LC8EE                   ; C817
LC81A:
    LDA #$5D                    ; C81A
    STA SegmentTiles,X          ; C81C
    JMP LC8EE                   ; C81F
LC822:
    LDA #$5D                    ; C822
    STA SegmentTiles,X          ; C824
    JMP LC8EE                   ; C827
LC82A:
    LDA SegmentDir              ; C82A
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
    STA SegmentTiles,X          ; C83F
    JMP LC8EE                   ; C842
LC845:
    LDA #$5C                    ; C845
    STA SegmentTiles,X          ; C847
    JMP LC8EE                   ; C84A
LC84D:
    LDA #$5B                    ; C84D
    STA SegmentTiles,X          ; C84F
    JMP LC8EE                   ; C852
LC855:
; data region $33C855-$33C85C (code): bank 19E $C855-$C85D: reached from the not-taken side of BEQ $C837
    LDA #$5B                    ; C855
    STA SegmentTiles,X          ; C857
    JMP LC8EE                   ; C85A
LC85D:
    LDA CellY                   ; C85D
    CMP #$08                    ; C860
    BEQ LC868                   ; C862
    CMP #$F8                    ; C864
    BEQ LC89B                   ; C866
LC868:
    LDA SegmentDir              ; C868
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
    STA SegmentTiles,X          ; C87D
    JMP LC8EE                   ; C880
LC883:
    LDA #$5B                    ; C883
    STA SegmentTiles,X          ; C885
    JMP LC8EE                   ; C888
LC88B:
    LDA #$5C                    ; C88B
    STA SegmentTiles,X          ; C88D
    JMP LC8EE                   ; C890
LC893:
    LDA #$5C                    ; C893
    STA SegmentTiles,X          ; C895
    JMP LC8EE                   ; C898
LC89B:
    LDA SegmentDir              ; C89B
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
    STA SegmentTiles,X          ; C8B0
    JMP LC8EE                   ; C8B3
LC8B6:
    LDA #$5D                    ; C8B6
    STA SegmentTiles,X          ; C8B8
    JMP LC8EE                   ; C8BB
LC8BE:
    LDA #$5E                    ; C8BE
    STA SegmentTiles,X          ; C8C0
    JMP LC8EE                   ; C8C3
LC8C6:
    LDA #$5E                    ; C8C6
    STA SegmentTiles,X          ; C8C8
    JMP LC8EE                   ; C8CB
LC8CE:
    LDA #$59                    ; C8CE
    STA SegmentTiles,X          ; C8D0
    JMP LC8EE                   ; C8D3
LC8D6:
    LDA #$59                    ; C8D6
    STA SegmentTiles,X          ; C8D8
    JMP LC8EE                   ; C8DB
LC8DE:
    LDA #$5A                    ; C8DE
    STA SegmentTiles,X          ; C8E0
    JMP LC8EE                   ; C8E3
LC8E6:
    LDA #$5A                    ; C8E6
    STA SegmentTiles,X          ; C8E8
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
    STA SegmentTiles            ; C8FA
    LDA DirListPrev,X           ; C8FD
    CLC                         ; C900
    ADC #$5F                    ; C901
    STA TailTileSlot,X          ; C903
    LDA #$FF                    ; C906
    STA SegmentTiles,X          ; C908
    RTS                         ; C90B
CalcTailScreenAddr:
; PPU address of the last segment into $0B00/$0B01
    LDY #$00                    ; C90C
LC90E:
    LDA SegmentPos,Y            ; C90E
    CMP #$FF                    ; C911
    BEQ LC91A                   ; C913
    INY                         ; C915
    INY                         ; C916
    JMP LC90E                   ; C917
LC91A:
    LDA TailPosPrev,Y           ; C91A
    LSR A                       ; C91D
    LSR A                       ; C91E
    LSR A                       ; C91F
    STA TileCol                 ; C920
    LDA TailPosPrev+1,Y         ; C923
    LSR A                       ; C926
    LSR A                       ; C927
    LSR A                       ; C928
    STA TileRow                 ; C929
    LDA TileRow                 ; C92C
    STA MultiplyCount           ; C92F
    LDA #$20                    ; C932
    STA Multiplicand            ; C934
    JSR MultiplyByAdding        ; C937
    LDA Product                 ; C93A
    CLC                         ; C93D
    ADC TileCol                 ; C93E
    STA Product                 ; C941
    LDA Product+1               ; C944
    ADC #$20                    ; C947
    STA Product+1               ; C949
    LDA Product+1               ; C94C
    STA SegmentPpuAddr          ; C94F
    LDA Product                 ; C952
    STA SegmentPpuAddr+1        ; C955
    RTS                         ; C958
TurnRight:
; starts the dragon ($05B3); unless it moves left or right, requests direction 1 ($05A3/$05A4)
    LDA #$01                    ; C959
    STA DragonStarted           ; C95B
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
    STA TurnRequested           ; C970
    LDA #$01                    ; C973
    STA NewHeadDir              ; C975
    RTS                         ; C978
TurnLeft:
; starts the dragon; unless it moves right or left, requests direction 0
    LDA #$01                    ; C979
    STA DragonStarted           ; C97B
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
    STA TurnRequested           ; C990
    LDA #$00                    ; C993
    STA NewHeadDir              ; C995
    RTS                         ; C998
TurnUp:
; starts the dragon; unless it moves up or down, requests direction 2
    LDA #$01                    ; C999
    STA DragonStarted           ; C99B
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
    STA TurnRequested           ; C9B0
    LDA #$02                    ; C9B3
    STA NewHeadDir              ; C9B5
    RTS                         ; C9B8
TurnDown:
; starts the dragon; unless it moves down or up, requests direction 3
    LDA #$01                    ; C9B9
    STA DragonStarted           ; C9BB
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
    STA TurnRequested           ; C9D0
    LDA #$03                    ; C9D3
    STA NewHeadDir              ; C9D5
    RTS                         ; C9D8
CheckHeadMove:
; next head position into $059B/$059C: crash at the edges (X $10/$F0, Y $30/$D8), on its own body or a wall block; on a flame: grows, counts it and places a new one
    LDA SegmentPos              ; C9D9
    STA CellX                   ; C9DC
    LDA SegmentPos+1            ; C9DF
    STA CellY                   ; C9E2
    LDA NewHeadDir              ; C9E5
    CMP #$00                    ; C9E8
    BEQ LC9F8                   ; C9EA
    CMP #$01                    ; C9EC
    BEQ LCA0B                   ; C9EE
    CMP #$02                    ; C9F0
    BEQ LCA1E                   ; C9F2
    CMP #$03                    ; C9F4
    BEQ LCA31                   ; C9F6
LC9F8:
    LDA SegmentPos              ; C9F8
    SEC                         ; C9FB
    SBC #$08                    ; C9FC
    STA CellX                   ; C9FE
    CMP #$10                    ; CA01
    BEQ LCA08                   ; CA03
    JMP LCA44                   ; CA05
LCA08:
    JMP StartCrash              ; CA08
LCA0B:
    LDA SegmentPos              ; CA0B
    CLC                         ; CA0E
    ADC #$08                    ; CA0F
    STA CellX                   ; CA11
    CMP #$F0                    ; CA14
    BEQ LCA1B                   ; CA16
    JMP LCA44                   ; CA18
LCA1B:
    JMP StartCrash              ; CA1B
LCA1E:
    LDA SegmentPos+1            ; CA1E
    SEC                         ; CA21
    SBC #$08                    ; CA22
    STA CellY                   ; CA24
    CMP #$30                    ; CA27
    BEQ LCA2E                   ; CA29
    JMP LCA44                   ; CA2B
LCA2E:
    JMP StartCrash              ; CA2E
LCA31:
    LDA SegmentPos+1            ; CA31
    CLC                         ; CA34
    ADC #$08                    ; CA35
    STA CellY                   ; CA37
    CMP #$D8                    ; CA3A
    BEQ LCA41                   ; CA3C
    JMP LCA44                   ; CA3E
LCA41:
    JMP StartCrash              ; CA41
LCA44:
    LDA CellX                   ; CA44
    STA HeadNextX               ; CA47
    LDA CellY                   ; CA4A
    STA HeadNextY               ; CA4D
    LDY #$00                    ; CA50
LCA52:
    LDA SegmentPos,Y            ; CA52
    CMP #$FF                    ; CA55
    BNE LCA5C                   ; CA57
    JMP LCA77                   ; CA59
LCA5C:
    CMP CellX                   ; CA5C
    BNE LCA64                   ; CA5F
    JMP LCA67                   ; CA61
LCA64:
    JMP LCA72                   ; CA64
LCA67:
    LDA SegmentPos+1,Y          ; CA67
    CMP CellY                   ; CA6A
    BNE LCA72                   ; CA6D
    JMP StartCrash              ; CA6F
LCA72:
    INY                         ; CA72
    INY                         ; CA73
    JMP LCA52                   ; CA74
LCA77:
    LDY #$00                    ; CA77
LCA79:
    LDA WallCellX,Y             ; CA79
    CMP #$FF                    ; CA7C
    BNE LCA83                   ; CA7E
    JMP LCA9D                   ; CA80
LCA83:
    CMP CellX                   ; CA83
    BNE LCA8B                   ; CA86
    JMP LCA8E                   ; CA88
LCA8B:
    JMP LCA99                   ; CA8B
LCA8E:
    LDA WallCellY,Y             ; CA8E
    CMP CellY                   ; CA91
    BNE LCA99                   ; CA94
    JMP StartCrash              ; CA96
LCA99:
    INY                         ; CA99
    JMP LCA79                   ; CA9A
LCA9D:
    LDY #$00                    ; CA9D
LCA9F:
    LDA FlameList,Y             ; CA9F
    CMP #$FF                    ; CAA2
    BNE LCAA9                   ; CAA4
    JMP LCAE0                   ; CAA6
LCAA9:
    CMP CellX                   ; CAA9
    BEQ LCAB1                   ; CAAC
    JMP LCADB                   ; CAAE
LCAB1:
    LDA FlameList+1,Y           ; CAB1
    CMP CellY                   ; CAB4
    BEQ LCABC                   ; CAB7
    JMP LCADB                   ; CAB9
LCABC:
    JSR ClearFlameList          ; CABC
    JSR PlaceNextFlame          ; CABF
    JSR GrowDragon              ; CAC2
    LDA #$01                    ; CAC5
    STA SubtractOnes            ; CAC7
    LDA #$00                    ; CACA
    STA SubtractTens            ; CACC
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
    STA Crashed                 ; CAE8
    LDA #$00                    ; CAEB
    STA CrashSegment            ; CAED
    JSR SpawnCrashObject        ; CAF0
    RTS                         ; CAF3
SpawnFlameObject:
; object type 0 at the first flame position ($08F0/$08F1) in slot 0
    LDA #$00                    ; CAF4
    STA SpawnType               ; CAF6
    LDA #$00                    ; CAF9
    STA SpawnAction             ; CAFB
    LDA #$00                    ; CAFE
    STA SpawnAnimSet            ; CB00
    LDA #$00                    ; CB03
    STA SpawnAngle              ; CB05
    LDA FlameList+1             ; CB08
    STA SpawnY                  ; CB0B
    LDA #$00                    ; CB0E
    STA SpawnYHi                ; CB10
    LDA FlameList               ; CB13
    STA SpawnX                  ; CB16
    LDA #$00                    ; CB19
    STA SpawnXHi                ; CB1B
    LDA #$01                    ; CB1E
    STA SpawnHitClass           ; CB20
    LDA #$00                    ; CB23
    STA SpawnFlags              ; CB25
    LDA #$FF                    ; CB28
    STA SpawnHealth             ; CB2A
    LDA #$00                    ; CB2D
    STA SpawnDamage             ; CB2F
    LDA #$0A                    ; CB32
    STA SpawnProBank            ; CB34
    LDA #$0C                    ; CB37
    STA SpawnFrameBank          ; CB39
    LDA #$01                    ; CB3C
    STA SpawnSpriteAttr         ; CB3E
    LDA #$00                    ; CB41
    STA SpawnByte15             ; CB43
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
    STA CellY                   ; CB64
LCB67:
    JSR RandomNext              ; CB67
    LDA RandomSeed              ; CB6A
    AND #$F8                    ; CB6C
    CMP #$F0                    ; CB6E
    BCS LCB67                   ; CB70
    CMP #$20                    ; CB72
    BCC LCB67                   ; CB74
    STA CellX                   ; CB76
    LDA #$00                    ; CB79
    STA PosTaken                ; CB7B
    JSR CheckPosOnFlame         ; CB7E
    LDA PosTaken                ; CB81
    CMP #$01                    ; CB84
    BNE LCB8B                   ; CB86
    JMP PlaceFlame              ; CB88
LCB8B:
    LDA #$00                    ; CB8B
    STA PosTaken                ; CB8D
    JSR CheckPosOnDragon        ; CB90
    LDA PosTaken                ; CB93
    CMP #$01                    ; CB96
    BNE LCB9D                   ; CB98
    JMP PlaceFlame              ; CB9A
LCB9D:
    LDA #$00                    ; CB9D
    STA PosTaken                ; CB9F
    JSR CheckPosOnWall          ; CBA2
    LDA PosTaken                ; CBA5
    CMP #$01                    ; CBA8
    BNE LCBAF                   ; CBAA
    JMP PlaceFlame              ; CBAC
LCBAF:
    LDA CellX                   ; CBAF
    CMP HeadNextX               ; CBB2
    BNE LCBC2                   ; CBB5
    LDA CellY                   ; CBB7
    CMP HeadNextY               ; CBBA
    BNE LCBC2                   ; CBBD
    JMP PlaceFlame              ; CBBF
LCBC2:
    JSR AddFlamePosition        ; CBC2
    RTS                         ; CBC5
CheckPosOnFlame:
; $0587 = 1 if $059B/$059C is in the flame list $08F0
    LDY #$00                    ; CBC6
LCBC8:
    LDA FlameList,Y             ; CBC8
    CMP #$FF                    ; CBCB
    BNE LCBD0                   ; CBCD
    RTS                         ; CBCF
LCBD0:
    CMP CellX                   ; CBD0
    BEQ LCBD8                   ; CBD3
    JMP LCBE3                   ; CBD5
LCBD8:
    LDA FlameList+1,Y           ; CBD8
    CMP CellY                   ; CBDB
    BEQ LCBE8                   ; CBDE
    JMP LCBE3                   ; CBE0
LCBE3:
    INY                         ; CBE3
    INY                         ; CBE4
    JMP LCBC8                   ; CBE5
LCBE8:
    LDA #$01                    ; CBE8
    STA PosTaken                ; CBEA
    RTS                         ; CBED
CheckPosOnDragon:
; $0587 = 1 if $059B/$059C is a segment position ($0A00)
    LDY #$00                    ; CBEE
LCBF0:
    LDA SegmentPos,Y            ; CBF0
    CMP #$FF                    ; CBF3
    BNE LCBF8                   ; CBF5
    RTS                         ; CBF7
LCBF8:
    CMP CellX                   ; CBF8
    BEQ LCC00                   ; CBFB
    JMP LCC08                   ; CBFD
LCC00:
    LDA SegmentPos+1,Y          ; CC00
    CMP CellY                   ; CC03
    BEQ LCC0D                   ; CC06
LCC08:
    INY                         ; CC08
    INY                         ; CC09
    JMP LCBF0                   ; CC0A
LCC0D:
    LDA #$01                    ; CC0D
    STA PosTaken                ; CC0F
    RTS                         ; CC12
AddFlamePosition:
; stores $059B/$059C in the flame list $08F0 and ends it with $FF
    LDY #$00                    ; CC13
LCC15:
    LDA FlameList,Y             ; CC15
    CMP #$FF                    ; CC18
    BEQ LCC21                   ; CC1A
    INY                         ; CC1C
; data region $33CC1D-$33CC20 (code): bank 19E $CC1D-$CC21: reached from the not-taken side of BEQ $CC1A
    INY                         ; CC1D
    JMP LCC15                   ; CC1E
LCC21:
    LDA CellX                   ; CC21
    STA FlameList,Y             ; CC24
    LDA CellY                   ; CC27
    STA FlameList+1,Y           ; CC2A
    LDA #$FF                    ; CC2D
    STA FlameList+2,Y           ; CC2F
    RTS                         ; CC32
ClearFlameList:
; $08F0 = $FF
    LDA #$FF                    ; CC33
    STA FlameList               ; CC35
    RTS                         ; CC38
PlaceNextFlame:
; sound $1B, PlaceFlame
    LDA #$1B                    ; CC39
    STA SndRequest              ; CC3B
    JSR PlaceFlame              ; CC3E
    RTS                         ; CC41
GrowDragon:
; while the length $05B1 is below $13: adds 1, ExtendDirectionList, AppendSegment, $05A0 = 1
    LDA DragonLength            ; CC42
    CMP #$13                    ; CC45
    BEQ LCC55                   ; CC47
    LDA DragonLength            ; CC49
    CLC                         ; CC4C
    ADC #$01                    ; CC4D
    STA DragonLength            ; CC4F
    JSR AddDragonSegment        ; CC52
LCC55:
    RTS                         ; CC55
AddDragonSegment:
; ExtendDirectionList, AppendSegment, then $05A0 = 1 (the NMI keeps the old tail tile); called by GrowDragon
    JSR ExtendDirectionList     ; CC56
    JSR AppendSegment           ; CC59
    LDA #$01                    ; CC5C
    STA KeepTailTile            ; CC5E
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
    LDA DirListPrev,Y           ; CC6F
    STA EVTType,Y               ; CC72
    STA TailDir                 ; CC75
    LDA #$FF                    ; CC78
    STA SegmentDirs,Y           ; CC7A
    RTS                         ; CC7D
AppendSegment:
; adds a segment after the old tail (8 pixels to its right when the new tail direction $05B0 is 0) and ends the list
    LDY #$00                    ; CC7E
LCC80:
    LDA SegmentPos,Y            ; CC80
    CMP #$FF                    ; CC83
    BEQ LCC8C                   ; CC85
    INY                         ; CC87
    INY                         ; CC88
    JMP LCC80                   ; CC89
LCC8C:
    LDA TailDir                 ; CC8C
    CMP #$00                    ; CC8F
    BEQ LCC9F                   ; CC91
    CMP #$01                    ; CC93
    BEQ LCCB4                   ; CC95
    CMP #$02                    ; CC97
    BEQ LCCC9                   ; CC99
    CMP #$03                    ; CC9B
    BEQ LCCDE                   ; CC9D
LCC9F:
    LDA TailPosPrev,Y           ; CC9F
    CLC                         ; CCA2
    ADC #$08                    ; CCA3
    STA SegmentPos,Y            ; CCA5
    LDA TailPosPrev+1,Y         ; CCA8
    STA SegmentPos+1,Y          ; CCAB
    LDA #$FF                    ; CCAE
    STA SegmentPos+2,Y          ; CCB0
    RTS                         ; CCB3
LCCB4:
    LDA TailPosPrev,Y           ; CCB4
    SEC                         ; CCB7
    SBC #$08                    ; CCB8
    STA SegmentPos,Y            ; CCBA
    LDA TailPosPrev+1,Y         ; CCBD
    STA SegmentPos+1,Y          ; CCC0
    LDA #$FF                    ; CCC3
    STA SegmentPos+2,Y          ; CCC5
    RTS                         ; CCC8
LCCC9:
    LDA TailPosPrev,Y           ; CCC9
    STA SegmentPos,Y            ; CCCC
    LDA TailPosPrev+1,Y         ; CCCF
    CLC                         ; CCD2
    ADC #$08                    ; CCD3
    STA SegmentPos+1,Y          ; CCD5
    LDA #$FF                    ; CCD8
    STA SegmentPos+2,Y          ; CCDA
    RTS                         ; CCDD
LCCDE:
    LDA TailPosPrev,Y           ; CCDE
    STA SegmentPos,Y            ; CCE1
    LDA TailPosPrev+1,Y         ; CCE4
    SEC                         ; CCE7
    SBC #$08                    ; CCE8
    STA SegmentPos+1,Y          ; CCEA
    LDA #$FF                    ; CCED
    STA SegmentPos+2,Y          ; CCEF
    RTS                         ; CCF2
LoadWallBlocks:
; copies the wall-block list of stage $05B4 (pointer table $D186) to $0E00/$0F00
    LDA StageIndex              ; CCF3
    ASL A                       ; CCF6
    TAY                         ; CCF7
    LDA LD186,Y                 ; CCF8
    STA WallListPtr             ; CCFB
    LDA LD186+1,Y               ; CCFD
    STA WallListPtr+1           ; CD00
    LDY #$00                    ; CD02
    LDX #$00                    ; CD04
LCD06:
    LDA (WallListPtr),Y         ; CD06
    CMP #$FF                    ; CD08
    BEQ LCD6A                   ; CD0A
    STA WallX                   ; CD0C
    INY                         ; CD0F
    LDA (WallListPtr),Y         ; CD10
    STA WallY                   ; CD12
    INY                         ; CD15
    LDA (WallListPtr),Y         ; CD16
    STA WallBlockType           ; CD18
    INY                         ; CD1B
    LDA WallX                   ; CD1C
    STA WallCellX,X             ; CD1F
    LDA WallY                   ; CD22
    STA WallCellY,X             ; CD25
    INX                         ; CD28
    LDA WallX                   ; CD29
    CLC                         ; CD2C
    ADC #$08                    ; CD2D
    STA WallCellX,X             ; CD2F
    LDA WallY                   ; CD32
    STA WallCellY,X             ; CD35
    INX                         ; CD38
    LDA WallX                   ; CD39
    STA WallCellX,X             ; CD3C
    LDA WallY                   ; CD3F
    CLC                         ; CD42
    ADC #$08                    ; CD43
    STA WallCellY,X             ; CD45
    INX                         ; CD48
    LDA WallX                   ; CD49
    CLC                         ; CD4C
    ADC #$08                    ; CD4D
    STA WallCellX,X             ; CD4F
    LDA WallY                   ; CD52
    CLC                         ; CD55
    ADC #$08                    ; CD56
    STA WallCellY,X             ; CD58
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
    STA WallCellX,X             ; CD6C
    STA WallCellY,X             ; CD6F
    RTS                         ; CD72
QueueWallBlock:
; ends the frame (NMIFlag bit 7 clear, WaitNMI), then a 2x2 stage block (offset $05B7*4 + $80) to the screen address of wall block ($05B5,$05B6) (QueueScreenBlockX2); called by LoadWallBlocks
    LDA NMIFlag                 ; CD73
    AND #$7F                    ; CD75
    STA NMIFlag                 ; CD77
    JSR WaitNMI                 ; CD79
    LDA WallBlockType           ; CD7C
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
    LDA WallX                   ; CD92
    LSR A                       ; CD95
    LSR A                       ; CD96
    LSR A                       ; CD97
    STA TileCol                 ; CD98
    LDA WallY                   ; CD9B
    LSR A                       ; CD9E
    LSR A                       ; CD9F
    LSR A                       ; CDA0
    STA TileRow                 ; CDA1
    LDA TileRow                 ; CDA4
    STA MultiplyCount           ; CDA7
    LDA #$40                    ; CDAA
    STA Multiplicand            ; CDAC
    JSR MultiplyByAdding        ; CDAF
    LDA Product                 ; CDB2
    CLC                         ; CDB5
    ADC TileCol                 ; CDB6
    STA Product                 ; CDB9
    LDA Product+1               ; CDBC
    ADC #$00                    ; CDBF
    STA Product+1               ; CDC1
    LDA Product                 ; CDC4
    CLC                         ; CDC7
    ADC TileCol                 ; CDC8
    STA Product                 ; CDCB
    LDA Product+1               ; CDCE
    ADC #$00                    ; CDD1
    STA Product+1               ; CDD3
    LDA Product                 ; CDD6
    STA $02                     ; CDD9
    LDA Product+1               ; CDDB
    STA $03                     ; CDDE
    JSR QueueScreenBlockX2      ; CDE0
    RTS                         ; CDE3
CheckPosOnWall:
; $0587 = 1 if $059B/$059C is in the wall-block list
    LDY #$00                    ; CDE4
LCDE6:
    LDA WallCellX,Y             ; CDE6
    CMP #$FF                    ; CDE9
    BNE LCDEE                   ; CDEB
    RTS                         ; CDED
LCDEE:
    CMP CellX                   ; CDEE
    BEQ LCDF6                   ; CDF1
    JMP LCE01                   ; CDF3
LCDF6:
    LDA WallCellY,Y             ; CDF6
    CMP CellY                   ; CDF9
    BEQ LCE05                   ; CDFC
    JMP LCE01                   ; CDFE
LCE01:
    INY                         ; CE01
    JMP LCDE6                   ; CE02
LCE05:
    LDA #$01                    ; CE05
    STA PosTaken                ; CE07
    RTS                         ; CE0A
SpawnCrashObject:
; object type 1 at the head position in slots 1-3
    LDA #$01                    ; CE0B
    STA SpawnType               ; CE0D
    LDA #$00                    ; CE10
    STA SpawnAction             ; CE12
    LDA #$00                    ; CE15
    STA SpawnAnimSet            ; CE17
    LDA #$00                    ; CE1A
    STA SpawnAngle              ; CE1C
    LDA SegmentPos+1            ; CE1F
    STA SpawnY                  ; CE22
    LDA #$00                    ; CE25
    STA SpawnYHi                ; CE27
    LDA SegmentPos              ; CE2A
    STA SpawnX                  ; CE2D
    LDA #$00                    ; CE30
    STA SpawnXHi                ; CE32
    LDA #$02                    ; CE35
    STA SpawnHitClass           ; CE37
    LDA #$00                    ; CE3A
    STA SpawnFlags              ; CE3C
    LDA #$FF                    ; CE3F
    STA SpawnHealth             ; CE41
    LDA #$00                    ; CE44
    STA SpawnDamage             ; CE46
    LDA #$0A                    ; CE49
    STA SpawnProBank            ; CE4B
    LDA #$0C                    ; CE4E
    STA SpawnFrameBank          ; CE50
    LDA #$01                    ; CE53
    STA SpawnSpriteAttr         ; CE55
    LDA #$00                    ; CE58
    STA SpawnByte15             ; CE5A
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
    STA PauseObjStep            ; CE73
    LDA #$70                    ; CE76
    STA PauseObjY               ; CE78
    LDA #$D0                    ; CE7B
    STA PauseObjX               ; CE7D
    LDA #$00                    ; CE80
    STA DrawDragonOn            ; CE82
    LDA #$20                    ; CE85
    STA SndRequest              ; CE87
    JSR SpawnPauseObject        ; CE8A
    RTS                         ; CE8D
SpawnPauseObject:
; object type 3 at $05C1/$05C2 in slots 1-3
    LDA #$03                    ; CE8E
    STA SpawnType               ; CE90
    LDA #$00                    ; CE93
    STA SpawnAction             ; CE95
    LDA #$00                    ; CE98
    STA SpawnAnimSet            ; CE9A
    LDA #$00                    ; CE9D
    STA SpawnAngle              ; CE9F
    LDA PauseObjY               ; CEA2
    STA SpawnY                  ; CEA5
    LDA #$00                    ; CEA8
    STA SpawnYHi                ; CEAA
    LDA PauseObjX               ; CEAD
    STA SpawnX                  ; CEB0
    LDA #$00                    ; CEB3
    STA SpawnXHi                ; CEB5
    LDA #$04                    ; CEB8
    STA SpawnHitClass           ; CEBA
    LDA #$00                    ; CEBD
    STA SpawnFlags              ; CEBF
    LDA #$FF                    ; CEC2
    STA SpawnHealth             ; CEC4
    LDA #$00                    ; CEC7
    STA SpawnDamage             ; CEC9
    LDA #$0A                    ; CECC
    STA SpawnProBank            ; CECE
    LDA #$0C                    ; CED1
    STA SpawnFrameBank          ; CED3
    LDA #$22                    ; CED6
    STA SpawnSpriteAttr         ; CED8
    LDA #$00                    ; CEDB
    STA SpawnByte15             ; CEDD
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
    LDA FlamesOnes              ; CEF6
    CMP SubtractOnes            ; CEF9
    BCC LCF0E                   ; CEFC
    LDA FlamesOnes              ; CEFE
    SEC                         ; CF01
    SBC SubtractOnes            ; CF02
    STA FlamesOnes              ; CF05
    LDA #$00                    ; CF08
    STA FlameBorrow             ; CF0A
    RTS                         ; CF0D
LCF0E:
    LDA #$0A                    ; CF0E
    SEC                         ; CF10
    SBC SubtractOnes            ; CF11
    CLC                         ; CF14
    ADC FlamesOnes              ; CF15
    STA FlamesOnes              ; CF18
    LDA #$01                    ; CF1B
    STA FlameBorrow             ; CF1D
    RTS                         ; CF20
SubtractFlameTens:
; tens digit $05C5 -= borrow $05C8 + $05C7
    LDA FlamesTens              ; CF21
    SEC                         ; CF24
    SBC FlameBorrow             ; CF25
    SEC                         ; CF28
    SBC SubtractTens            ; CF29
    STA FlamesTens              ; CF2C
    RTS                         ; CF2F
InitFlameCounter:
; flame counter = 20 ($05C4 = 0, $05C5 = 2)
    LDA #$00                    ; CF30
    STA FlamesOnes              ; CF32
    LDA #$02                    ; CF35
    STA FlamesTens              ; CF37
    RTS                         ; CF3A
DrawFlameCounter:
; queues the two counter digits to PPU $00AE (ones) and $00AC (tens)
    JSR DrawFlameCounterOnes    ; CF3B
    JSR DrawFlameCounterTens    ; CF3E
    RTS                         ; CF41
DrawFlameCounterOnes:
; digit $05C4 as a 1x2 block (tables $CF9E/$CFA8) to PPU $00AE (QueueScreenBlockX2)
    LDY FlamesOnes              ; CF42
    LDA LCF9E,Y                 ; CF45
    STA $04                     ; CF48
    LDY FlamesOnes              ; CF4A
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
    LDY FlamesTens              ; CF66
    LDA LCF9E,Y                 ; CF69
    STA $04                     ; CF6C
    LDY FlamesTens              ; CF6E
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
; data region $33CF8A-$33CF8A (table): bank 19E $CF8A: entry 0 ($00) of the 10-byte digit tile table at $CF8A, read by LDA $CF8A,Y in DrawStageNumber at $CFDA with Y = the tens digit and at $CFFD with Y = the ones digit of the stage number (also at $D0D8/$D0FB): the tens digit is 0 for stages 1-9, so this entry is read on every such stage (entry 1 at $CF8B has a real read flag); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $CF89 sets it too; the bytes after it are read in the recordings
    .byte $00,$02
; data region $33CF8C-$33CF93 (table): entries 2-9 of the 10-byte digit tile table $CF8A, read by DrawStageNumber at $CFDA/$CFFD with Y = the ones and tens digits of StageIndex + 1 (Divide32by16 by 10; StageIndex wraps at $14 in CheckStageClear, so digits 0-9)
    .byte $04,$06,$08,$0A,$0C,$0E,$10,$12
LCF94:
    .byte $09,$09
; data region $33CF96-$33CF9D (table): entries 2-9 of the 10-byte digit tile table $CF94 (high bytes), read by DrawStageNumber at $CFE2/$D005 with the same digit index as $CF8A
    .byte $09,$09,$09,$09,$09,$09,$09,$09
LCF9E:
    .byte $80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92
LCFA8:
    .byte $09,$09,$09,$09,$09,$09,$09,$09,$09,$09
DrawStageNumber:
; stage $05B4 + 1 split by Divide32by16 into two digits at PPU $009E/$00A0
    LDA StageIndex              ; CFB2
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
    STA StageOnes               ; CFCF
    LDA $00                     ; CFD2
    STA StageTens               ; CFD4
    LDY StageTens               ; CFD7
    LDA LCF8A,Y                 ; CFDA
    STA $04                     ; CFDD
    LDY StageTens               ; CFDF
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
    LDY StageOnes               ; CFFA
    LDA LCF8A,Y                 ; CFFD
    STA $04                     ; D000
    LDY StageOnes               ; D002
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
    LDA FlamesOnes              ; D01E
    CMP FlamesTens              ; D021
    BEQ LD027                   ; D024
    RTS                         ; D026
LD027:
    LDA FlamesOnes              ; D027
    CMP #$00                    ; D02A
    BEQ LD02F                   ; D02C
    RTS                         ; D02E
LD02F:
    JSR ClearObjectsAndSprites  ; D02F
    JSR SpawnStageClearObject   ; D032
    LDA #$45                    ; D035
    JSR SetStateMajor           ; D037
    LDA StageIndex              ; D03A
    CLC                         ; D03D
    ADC #$01                    ; D03E
    STA StageIndex              ; D040
    LDA StageIndex              ; D043
    CMP #$14                    ; D046
    BEQ LD04B                   ; D048
    RTS                         ; D04A
LD04B:
    LDA #$00                    ; D04B
    STA StageIndex              ; D04D
    RTS                         ; D050
; data region $33D051-$33D07A (unused): start of a routine at $D051 that nothing calls (it stores constants in $0502-$0511, then $04/$05 = $0502, JSR $EDF8, JSR $ECFE, RTS at $D0AF), between CheckStageClear's last RTS ($D050) and DrawStageTitleNumber ($D0B0); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 19C-19F
    .byte $A9,$04,$8D,$02,$05,$A9,$00,$8D,$03,$05,$A9,$00,$8D,$04,$05,$A9
    .byte $00,$8D,$05,$05,$A9,$70,$8D,$06,$05,$A9,$00,$8D,$07,$05,$A9,$60
    .byte $8D,$08,$05,$A9,$00,$8D,$09,$05,$A9,$06,$8D,$0A,$05,$A9,$00,$8D
    .byte $0B,$05,$A9,$FF,$8D,$0C,$05,$A9,$00,$8D,$0D,$05,$A9,$0A,$8D,$0E
    .byte $05,$A9,$0C,$8D,$0F,$05,$A9,$22,$8D,$10,$05,$A9,$00,$8D,$11,$05
    .byte $A9,$02,$85,$04,$A9,$05,$85,$05,$20,$F8,$ED,$20,$FE,$EC,$60
DrawStageTitleNumber:
; stage $05B4 + 1 as two digits at PPU $0364/$0366 (the "STAGE" screen)
    LDA StageIndex              ; D0B0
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
    STA StageOnes               ; D0CD
    LDA $00                     ; D0D0
    STA StageTens               ; D0D2
    LDY StageTens               ; D0D5
    LDA LCF8A,Y                 ; D0D8
    STA $04                     ; D0DB
    LDY StageTens               ; D0DD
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
    LDY StageOnes               ; D0F8
    LDA LCF8A,Y                 ; D0FB
    STA $04                     ; D0FE
    LDY StageOnes               ; D100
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
    STA SpawnType               ; D11E
    LDA #$00                    ; D121
    STA SpawnAction             ; D123
    LDA #$00                    ; D126
    STA SpawnAnimSet            ; D128
    LDA #$00                    ; D12B
    STA SpawnAngle              ; D12D
    LDA #$00                    ; D130
    STA PassLetter1Step         ; D132
    LDA #$10                    ; D135
    STA PassLetter1Y            ; D137
    STA SpawnY                  ; D13A
    LDA #$00                    ; D13D
    STA SpawnYHi                ; D13F
    LDA #$68                    ; D142
    STA PassLetter1X            ; D144
    STA SpawnX                  ; D147
    LDA #$00                    ; D14A
    STA SpawnXHi                ; D14C
    LDA #$07                    ; D14F
    STA SpawnHitClass           ; D151
    LDA #$00                    ; D154
    STA SpawnFlags              ; D156
    LDA #$FF                    ; D159
    STA SpawnHealth             ; D15B
    LDA #$00                    ; D15E
    STA SpawnDamage             ; D160
    LDA #$0A                    ; D163
    STA SpawnProBank            ; D165
    LDA #$0C                    ; D168
    STA SpawnFrameBank          ; D16A
    LDA #$22                    ; D16D
    STA SpawnSpriteAttr         ; D16F
    LDA #$00                    ; D172
    STA SpawnByte15             ; D174
    LDA #$02                    ; D177
    STA $04                     ; D179
    LDA #$05                    ; D17B
    STA $05                     ; D17D
    JSR EmptyStub               ; D17F
    JSR SpawnObjectSlot0        ; D182
    RTS                         ; D185
LD186:
; data region $33D186-$33D186 (table): first byte of a data block right after an RTS: the base of the table that the instruction at file $33CCF8 reads; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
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
    STA MapSpeedY               ; D8D5
    LDA #$00                    ; D8D7
    STA MapSpeedX               ; D8D9
    LDA #$80                    ; D8DB
    STA MapScrollRequest        ; D8DD
    LDA PadHeld                 ; D8DF
    AND #$01                    ; D8E1
    BEQ LD8E9                   ; D8E3
    LDA #$02                    ; D8E5
    STA MapSpeedX               ; D8E7
LD8E9:
    LDA PadHeld                 ; D8E9
    AND #$02                    ; D8EB
    BEQ LD8F3                   ; D8ED
    LDA #$FE                    ; D8EF
    STA MapSpeedX               ; D8F1
LD8F3:
    LDA PadHeld                 ; D8F3
    AND #$04                    ; D8F5
    BEQ LD8FD                   ; D8F7
    LDA #$02                    ; D8F9
    STA MapSpeedY               ; D8FB
LD8FD:
    LDA PadHeld                 ; D8FD
    AND #$08                    ; D8FF
    BEQ LD907                   ; D901
    LDA #$FE                    ; D903
    STA MapSpeedY               ; D905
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
    STA SndRequest              ; D93E
    RTS                         ; D941
StateMajor1:
    LDA #$20                    ; D942
    JSR SetStateMajor           ; D944
    RTS                         ; D947
StateMajor2:
    LDA #$40                    ; D948
    JSR SetStateMajor           ; D94A
    LDA #$FE                    ; D94D
    STA SndRequest              ; D94F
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
    STA StageStartNametable     ; D964
    LDA #$00                    ; D966
    STA StageStartScrollY       ; D968
    STA StageStartScrollX       ; D96A
    STA StageNumber             ; D96C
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
    STA ClearedByte0512         ; D994
    STA SpawnType               ; D997
    LDA #$00                    ; D99A
    STA SpawnAction             ; D99C
    LDA #$00                    ; D99F
    STA SpawnAnimSet            ; D9A1
    LDA #$00                    ; D9A4
    STA SpawnAngle              ; D9A6
    LDA #$8A                    ; D9A9
    STA SpawnY                  ; D9AB
    LDA #$00                    ; D9AE
    STA SpawnYHi                ; D9B0
    LDA #$30                    ; D9B3
    STA SpawnX                  ; D9B5
    LDA #$00                    ; D9B8
    STA SpawnXHi                ; D9BA
    LDA #$00                    ; D9BD
    STA SpawnHitClass           ; D9BF
    LDA #$00                    ; D9C2
    STA SpawnFlags              ; D9C4
    LDA #$FF                    ; D9C7
    STA SpawnHealth             ; D9C9
    LDA #$00                    ; D9CC
    STA SpawnDamage             ; D9CE
    LDA #$02                    ; D9D1
    STA SpawnProBank            ; D9D3
    LDA #$00                    ; D9D6
    STA SpawnFrameBank          ; D9D8
    LDA #$22                    ; D9DB
    STA SpawnSpriteAttr         ; D9DD
    LDA #$00                    ; D9E0
    STA SpawnByte15             ; D9E2
    LDA #$02                    ; D9E5
    STA $04                     ; D9E7
    LDA #$05                    ; D9E9
    STA $05                     ; D9EB
    JSR EmptyStub               ; D9ED
    JSR SpawnObjectSlots1to3    ; D9F0
    LDA #$04                    ; D9F3
    STA SndRequest              ; D9F5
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
    STA MapScrollRequest        ; DA09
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
    LDA StageNumber             ; DA29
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
    STA StageLayout             ; DA47
    INY                         ; DA49
    LDA ($04),Y                 ; DA4A
    STA StageGfxBits            ; DA4C
    INY                         ; DA4E
    LDA ($04),Y                 ; DA4F
    STA StageRecordByte2        ; DA51
    INY                         ; DA53
    LDA ($04),Y                 ; DA54
    STA StageRecordByte3        ; DA56
    INY                         ; DA58
    LDA ($04),Y                 ; DA59
    STA StageChrBank0           ; DA5B
    INY                         ; DA5D
    LDA ($04),Y                 ; DA5E
    STA StageChrBank1           ; DA60
    INY                         ; DA62
    LDA ($04),Y                 ; DA63
    STA StageChrHiBits          ; DA65
    INY                         ; DA67
    LDA ($04),Y                 ; DA68
    STA StageRecordByte7        ; DA6A
    INY                         ; DA6C
    LDA ($04),Y                 ; DA6D
    STA StageFirstScreen        ; DA6F
    INY                         ; DA71
    LDA ($04),Y                 ; DA72
    STA StageFirstScreen+1      ; DA74
    INY                         ; DA76
    LDA ($04),Y                 ; DA77
    STA StagePalettePtr         ; DA79
    INY                         ; DA7B
    LDA ($04),Y                 ; DA7C
    STA StagePalettePtr+1       ; DA7E
    LDA Reg2010_Shadow          ; DA80
    AND #$6D                    ; DA82
    ORA #$04                    ; DA84
    ORA StageGfxBits            ; DA86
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
    ADC StageChrBank0           ; DA9A
    STA StageChrBank0           ; DA9C
    LDA LaunchChrBase           ; DA9E
    CLC                         ; DAA0
    ADC #$00                    ; DAA1
    ASL A                       ; DAA3
    CLC                         ; DAA4
    ADC StageChrBank1           ; DAA5
    STA StageChrBank1           ; DAA7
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
    ADC StageChrBank0           ; DAB9
    STA StageChrBank0           ; DABB
    LDA LaunchChrBase           ; DABD
    CLC                         ; DABF
    ADC #$00                    ; DAC0
    ASL A                       ; DAC2
    ASL A                       ; DAC3
    ASL A                       ; DAC4
    ASL A                       ; DAC5
    CLC                         ; DAC6
    ADC StageChrBank1           ; DAC7
    STA StageChrBank1           ; DAC9
LDACB:
    LDA StageChrBank0           ; DACB
    STA ChrBank0000             ; DACD
    LDA StageChrBank1           ; DACF
    STA ChrBank0800             ; DAD1
    JSR WriteChrBanks           ; DAD3
    LDA Reg2018_Shadow          ; DAD6
    AND #$F7                    ; DAD8
    ORA StageChrHiBits          ; DADA
    STA Reg2018_Shadow          ; DADC
    STA VT_CHR_VA18             ; DADE
    JSR DrawStageNametables     ; DAE1
    LDA StagePalettePtr         ; DAE4
    STA $04                     ; DAE6
    LDA StagePalettePtr+1       ; DAE8
    STA $05                     ; DAEA
    LDY #$00                    ; DAEC
    LDX #$00                    ; DAEE
LDAF0:
    LDA ($04),Y                 ; DAF0
    STA PaletteBuffer,X         ; DAF2
    INY                         ; DAF5
    LDA ($04),Y                 ; DAF6
    STA PaletteBytes+128,X      ; DAF8
    INY                         ; DAFB
    INX                         ; DAFC
    CPX #$10                    ; DAFD
    BNE LDAF0                   ; DAFF
    LDX #$00                    ; DB01
LDB03:
    LDA ($04),Y                 ; DB03
    STA PaletteBytes+32,X       ; DB05
    INY                         ; DB08
    LDA ($04),Y                 ; DB09
    STA PaletteBytes+160,X      ; DB0B
    INY                         ; DB0E
    INX                         ; DB0F
    CPX #$10                    ; DB10
    BNE LDB03                   ; DB12
    LDX #$00                    ; DB14
LDB16:
    LDA ($04),Y                 ; DB16
    STA PaletteBytes+64,X       ; DB18
    INY                         ; DB1B
    LDA ($04),Y                 ; DB1C
    STA PaletteBytes+192,X      ; DB1E
    INY                         ; DB21
    INX                         ; DB22
    CPX #$10                    ; DB23
    BNE LDB16                   ; DB25
    LDX #$00                    ; DB27
LDB29:
    LDA ($04),Y                 ; DB29
    STA PaletteBytes+96,X       ; DB2B
    INY                         ; DB2E
    LDA ($04),Y                 ; DB2F
    STA PaletteBytes+224,X      ; DB31
    INY                         ; DB34
    INX                         ; DB35
    CPX #$10                    ; DB36
    BNE LDB29                   ; DB38
    LDA PaletteBuffer           ; DB3A
    STA PaletteBytes+8          ; DB3D
    STA PaletteBytes+16         ; DB40
    STA PaletteBytes+24         ; DB43
    LDA StageStartNametable     ; DB46
    AND #$03                    ; DB48
    STA $0F                     ; DB4A
    LDA PPUCTRL_Shadow          ; DB4C
    AND #$FC                    ; DB4E
    ORA $0F                     ; DB50
    STA PPUCTRL_Shadow          ; DB52
    LDA StageStartScrollY       ; DB54
    AND #$0F                    ; DB56
    ASL A                       ; DB58
    ASL A                       ; DB59
    ASL A                       ; DB5A
    ASL A                       ; DB5B
    STA ScrollY                 ; DB5C
    LDA StageStartScrollX       ; DB5E
    AND #$0F                    ; DB60
    ASL A                       ; DB62
    ASL A                       ; DB63
    ASL A                       ; DB64
    ASL A                       ; DB65
    STA ScrollX                 ; DB66
    LDA StageStartScrollY       ; DB68
    AND #$10                    ; DB6A
    LSR A                       ; DB6C
    LSR A                       ; DB6D
    LSR A                       ; DB6E
    STA $0F                     ; DB6F
    LDA StageStartScrollX       ; DB71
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
    LDA StageLayout             ; DBAA
    AND #$03                    ; DBAC
    JSR JumpTableA              ; DBAE
    .word DrawNametablesLayout0 ; DBB1
    .word DrawNametablesLayout1 ; DBB3
; data region $33DBB5-$33DBB8 (table): jump table of 4 words after JSR JumpTableA at $DBAE (bank 19E), entries 2,3 not taken in recorded play; their targets $DBE8, $DC07 decoded as code
    .word DrawNametablesLayout2 ; DBB5
    .word DrawNametablesLayout3 ; DBB7
DrawNametablesLayout0:
    LDA #$00                    ; DBB9
    STA ScreenOffset            ; DBBB
    LDA #$00                    ; DBBD
    STA $00                     ; DBBF
    LDA #$20                    ; DBC1
    STA $01                     ; DBC3
    JSR DrawNametable           ; DBC5
    RTS                         ; DBC8
DrawNametablesLayout1:
    LDA #$00                    ; DBC9
    STA ScreenOffset            ; DBCB
    LDA #$00                    ; DBCD
    STA $00                     ; DBCF
    LDA #$20                    ; DBD1
    STA $01                     ; DBD3
    JSR DrawNametable           ; DBD5
    LDA #$01                    ; DBD8
    STA ScreenOffset            ; DBDA
    LDA #$00                    ; DBDC
    STA $00                     ; DBDE
    LDA #$2C                    ; DBE0
    STA $01                     ; DBE2
    JSR DrawNametable           ; DBE4
    RTS                         ; DBE7
DrawNametablesLayout2:
    LDA #$00                    ; DBE8
    STA ScreenOffset            ; DBEA
    LDA #$00                    ; DBEC
    STA $00                     ; DBEE
    LDA #$20                    ; DBF0
    STA $01                     ; DBF2
    JSR DrawNametable           ; DBF4
    LDA #$01                    ; DBF7
    STA ScreenOffset            ; DBF9
    LDA #$00                    ; DBFB
    STA $00                     ; DBFD
    LDA #$2C                    ; DBFF
    STA $01                     ; DC01
    JSR DrawNametable           ; DC03
    RTS                         ; DC06
DrawNametablesLayout3:
    LDA #$00                    ; DC07
    STA ScreenOffset            ; DC09
    LDA #$00                    ; DC0B
    STA $00                     ; DC0D
    LDA #$20                    ; DC0F
    STA $01                     ; DC11
    JSR DrawNametable           ; DC13
    RTS                         ; DC16
DrawNametable:
    LDA StageFirstScreen        ; DC17
    CLC                         ; DC19
    ADC ScreenOffset            ; DC1A
    STA $06                     ; DC1C
    LDA StageFirstScreen+1      ; DC1E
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
    LDA StageFirstScreen        ; DC46
    CLC                         ; DC48
    ADC ScreenOffset            ; DC49
    AND #$07                    ; DC4B
    STA $07                     ; DC4D
    LDA StageFirstScreen+1      ; DC4F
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
    STA AttrTableCopy,X         ; DCC0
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
    ADC StageFirstScreen        ; DCDB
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
    ADC StageFirstScreen        ; DCF4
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
    ADC StageFirstScreen        ; DD6E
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
    STA ScreenOffset            ; DD82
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
    ADC ScreenOffset            ; DDB6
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
    ADC StageFirstScreen        ; DDCD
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
    ADC ScreenOffset            ; DDE4
    AND #$40                    ; DDE6
    LSR A                       ; DDE8
    LSR A                       ; DDE9
    LSR A                       ; DDEA
    LSR A                       ; DDEB
    LSR A                       ; DDEC
    STA $0F                     ; DDED
    LDA $04                     ; DDEF
    CLC                         ; DDF1
    ADC ScreenOffset            ; DDF2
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
    ADC ScreenOffset            ; DE44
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
    ADC ScreenOffset            ; DE71
    AND #$40                    ; DE73
    LSR A                       ; DE75
    LSR A                       ; DE76
    LSR A                       ; DE77
    LSR A                       ; DE78
    LSR A                       ; DE79
    STA $0E                     ; DE7A
    LDA $02                     ; DE7C
    CLC                         ; DE7E
    ADC ScreenOffset            ; DE7F
    AND #$02                    ; DE81
    LSR A                       ; DE83
    CLC                         ; DE84
    ADC $0E                     ; DE85
    ASL A                       ; DE87
    ASL A                       ; DE88
    CLC                         ; DE89
    ADC $0F                     ; DE8A
    TAY                         ; DE8C
    LDA AttrTableCopy,X         ; DE8D
    AND LDF03,Y                 ; DE90
    ORA LDEF3,Y                 ; DE93
    STA AttrTableCopy,X         ; DE96
    LDA AttrTableCopy,X         ; DE99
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
; data region $33DEEF-$33DEEF (unused): bank 19E $DEEF: entry 0 ($03) of the 4-byte attribute mask table at $DEEF ($03, $0C, $30, $C0: the two-bit field of each quadrant of an attribute byte), read by AND $DEEF,Y at $DDFD in the attribute part of the kernel's screen block routine $DD5D-$DEEE with Y = 0-3 (AND #$40 and five LSR give 0 or 2 in $0F at $DDE6, AND #$02 / LSR / CLC / ADC $0F / TAY add 0 or 1 at $DDF4): Y = 0 is the top-left quadrant; in this game the routine is never run: nothing reaches that routine: no JSR/JMP operand or branch from outside gives an instruction address in $DD5D-$DEEE, and no pointer word or lo/hi immediate pair in banks 198-19F gives its entry $DD5D; no recording reads the table (no read flag on $DEEF-$DEF2); entries 1-3 at $DEF0 are counted as copies of bytes that other games read
    .byte $03,$0C,$30,$C0
LDEF3:
    .byte $00,$01,$02,$03,$00,$04,$08,$0C,$00,$10,$20,$30,$00,$40,$80,$C0
LDF03:
    .byte $FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF,$CF,$CF,$3F,$3F,$3F,$3F
; data region $33DF13-$33DFFF (other): $00 fill to the end of bank 19E after the 16-byte attribute mask table at $DF03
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
