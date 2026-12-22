; Matching Diamonds -- bank $0CC, file $198000-$199FFF, CPU $8000-$9FFF
; code 3430 bytes, CPU data 1678, graphics 0, untouched 4511
.segment "BANK_0CC"

; data region $198000-$198000 (unused): bank 0CC $8000: bank ID byte, the bank's number in the game's numbering ($0C; the code maps this bank with LDA #$0C / STA Addr8000Bank, e.g. at $C25E); nothing reads it
    .byte $0C
B0CC_8001:
; data region $198001-$198064 (table): bank 0CC: sprite record pointer table read by DrawSpriteByIndex ($8001 + index * 2) with this bank at $8000, 50 words up to the first record at $8065 (some entries read in recorded play)
    .addr B0CC_8065             ; 8001
    .addr B0CC_8089             ; 8003
    .addr B0CC_80AD             ; 8005
    .addr B0CC_80D1             ; 8007
    .addr B0CC_80F5             ; 8009
    .addr B0CC_8119             ; 800B
    .addr B0CC_813D             ; 800D
    .addr B0CC_8161             ; 800F
    .addr B0CC_8185             ; 8011
    .addr B0CC_81A9             ; 8013
    .addr B0CC_81CD             ; 8015
    .addr B0CC_81F1             ; 8017
    .addr B0CC_8209             ; 8019
    .addr B0CC_8221             ; 801B
    .addr B0CC_8239             ; 801D
    .addr B0CC_8251             ; 801F
    .addr B0CC_8269             ; 8021
    .addr B0CC_8281             ; 8023
    .addr B0CC_8299             ; 8025
    .addr B0CC_82B1             ; 8027
    .addr B0CC_82C9             ; 8029
    .addr B0CC_82E1             ; 802B
    .addr B0CC_8305             ; 802D
    .addr B0CC_8329             ; 802F
    .addr B0CC_834D             ; 8031
    .addr B0CC_8371             ; 8033
    .addr B0CC_8395             ; 8035
    .addr B0CC_83B9             ; 8037
    .addr B0CC_83DD             ; 8039
    .addr B0CC_8401             ; 803B
    .addr B0CC_8425             ; 803D
    .addr B0CC_8449             ; 803F
    .addr B0CC_8481             ; 8041
    .addr B0CC_84B9             ; 8043
    .addr B0CC_84F1             ; 8045
    .addr B0CC_850D             ; 8047
    .addr B0CC_8529             ; 8049
    .addr B0CC_8545             ; 804B
    .addr B0CC_8569             ; 804D
    .addr B0CC_8585             ; 804F
    .addr B0CC_85A1             ; 8051
    .addr B0CC_85BD             ; 8053
    .addr B0CC_85D9             ; 8055
    .addr B0CC_85F5             ; 8057
    .addr B0CC_8611             ; 8059
    .addr B0CC_862D             ; 805B
    .addr B0CC_8649             ; 805D
    .addr B0CC_8665             ; 805F
    .addr B0CC_8681             ; 8061
    .addr B0CC_86B5             ; 8063
B0CC_8065:
; data region $198065-$198076 (table): bank 0CC: sprite record at $8065 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8067
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198077-$198077 (unused): bank 0CC $8077: byte +$12 ($A0) of the frame record at $8065 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198078-$198088 (sprite): bank 0CC: sprite record at $8065 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03
    .byte $00
B0CC_8089:
; data region $198089-$19809A (table): bank 0CC: sprite record at $8089 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 808B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $19809B-$19809B (unused): bank 0CC $809B: byte +$12 ($A0) of the frame record at $8089 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00
    .byte $07,$00
B0CC_80AD:
; data region $1980AD-$1980BE (table): bank 0CC: sprite record at $80AD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 80AF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1980BF-$1980BF (unused): bank 0CC $80BF: byte +$12 ($A0) of the frame record at $80AD (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$08,$00,$F8,$00,$09,$00,$00,$F8,$0A,$00,$00,$00
    .byte $0B,$00
B0CC_80D1:
; data region $1980D1-$1980E2 (table): bank 0CC: sprite record at $80D1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 80D3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1980E3-$1980E3 (unused): bank 0CC $80E3: byte +$12 ($A0) of the frame record at $80D1 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$0C,$00,$F8,$00,$0D,$00,$00,$F8,$0E,$00,$00,$00
    .byte $0F,$00
B0CC_80F5:
; data region $1980F5-$198103 (table): bank 0CC: sprite record at $80F5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 80F7
    .byte $00,$00,$00,$00,$00,$00,$08,$08
B0CC_8101:
    .byte $08
B0CC_8102:
    .byte $08,$08,$08,$08,$08,$A0,$04
; data region $198109-$198118 (sprite): bank 0CC: sprite record at $80F5 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $F8,$F8,$10,$00,$F8,$00,$11,$00,$00,$F8,$12,$00,$00,$00,$13,$00
B0CC_8119:
; data region $198119-$19812A (table): bank 0CC: sprite record at $8119 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 811B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $19812B-$19812B (unused): bank 0CC $812B: byte +$12 ($A0) of the frame record at $8119 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$14,$00,$F8,$00,$15,$00,$00,$F8,$16,$00,$00,$00
    .byte $17,$00
B0CC_813D:
; data region $19813D-$19814E (table): bank 0CC: sprite record at $813D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 813F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $19814F-$19814F (unused): bank 0CC $814F: byte +$12 ($A0) of the frame record at $813D (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$F8,$1A,$00,$00,$00
    .byte $1B,$00
B0CC_8161:
; data region $198161-$198172 (table): bank 0CC: sprite record at $8161 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8163
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198173-$198173 (unused): bank 0CC $8173: byte +$12 ($A0) of the frame record at $8161 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F8,$F8,$1C,$00,$F8,$00,$1D,$00,$00,$F8,$1E,$00,$00,$00
    .byte $1F,$00
B0CC_8185:
; data region $198185-$198196 (table): bank 0CC: sprite record at $8185 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8187
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198197-$198197 (unused): bank 0CC $8197: byte +$12 ($A0) of the frame record at $8185 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198198-$1981A8 (sprite): bank 0CC: sprite record at $8185 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$20,$00,$F8,$00,$21,$00,$00,$F8,$22,$00,$00,$00,$23
    .byte $00
B0CC_81A9:
; data region $1981A9-$1981BA (table): bank 0CC: sprite record at $81A9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 81AB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1981BB-$1981BB (unused): bank 0CC $81BB: byte +$12 ($A0) of the frame record at $81A9 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1981BC-$1981CC (sprite): bank 0CC: sprite record at $81A9 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$24,$00,$F8,$00,$25,$00,$00,$F8,$26,$00,$00,$00,$27
    .byte $00
B0CC_81CD:
; data region $1981CD-$1981DE (table): bank 0CC: sprite record at $81CD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 81CF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1981DF-$1981DF (unused): bank 0CC $81DF: byte +$12 ($A0) of the frame record at $81CD (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1981E0-$1981F0 (sprite): bank 0CC: sprite record at $81CD (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$28,$00,$F8,$00,$29,$00,$00,$F8,$2A,$00,$00,$00,$2B
    .byte $00
B0CC_81F1:
; data region $1981F1-$198202 (table): bank 0CC: sprite record at $81F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 81F3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$A0,$01
    .byte $F8,$FC,$2C,$00
B0CC_8209:
; data region $198209-$19821A (table): bank 0CC: sprite record at $8209 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 820B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19821B-$19821B (unused): bank 0CC $821B: byte +$12 ($A0) of the frame record at $8209 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$2D,$00
B0CC_8221:
; data region $198221-$198232 (table): bank 0CC: sprite record at $8221 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8223
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198233-$198233 (unused): bank 0CC $8233: byte +$12 ($A0) of the frame record at $8221 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$2E,$00
B0CC_8239:
; data region $198239-$19824A (table): bank 0CC: sprite record at $8239 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 823B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19824B-$19824B (unused): bank 0CC $824B: byte +$12 ($A0) of the frame record at $8239 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$2F,$00
B0CC_8251:
; data region $198251-$198262 (table): bank 0CC: sprite record at $8251 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8253
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198263-$198263 (unused): bank 0CC $8263: byte +$12 ($A0) of the frame record at $8251 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$30,$00
B0CC_8269:
; data region $198269-$19827A (table): bank 0CC: sprite record at $8269 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 826B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19827B-$19827B (unused): bank 0CC $827B: byte +$12 ($A0) of the frame record at $8269 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$31,$00
B0CC_8281:
; data region $198281-$198292 (table): bank 0CC: sprite record at $8281 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8283
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198293-$198293 (unused): bank 0CC $8293: byte +$12 ($A0) of the frame record at $8281 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$32,$00
B0CC_8299:
; data region $198299-$1982AA (table): bank 0CC: sprite record at $8299 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 829B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1982AB-$1982AB (unused): bank 0CC $82AB: byte +$12 ($A0) of the frame record at $8299 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$33,$00
B0CC_82B1:
; data region $1982B1-$1982C2 (table): bank 0CC: sprite record at $82B1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 82B3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1982C3-$1982C3 (unused): bank 0CC $82C3: byte +$12 ($A0) of the frame record at $82B1 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$34,$00
B0CC_82C9:
; data region $1982C9-$1982DA (table): bank 0CC: sprite record at $82C9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 82CB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1982DB-$1982DB (unused): bank 0CC $82DB: byte +$12 ($A0) of the frame record at $82C9 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$01,$F8,$FC,$35,$00
B0CC_82E1:
; data region $1982E1-$1982F2 (table): bank 0CC: sprite record at $82E1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 82E3
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1982F3-$1982F3 (unused): bank 0CC $82F3: byte +$12 ($A0) of the frame record at $82E1 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1982F4-$198304 (sprite): bank 0CC: sprite record at $82E1 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$36,$00,$F8,$00,$37,$00,$00,$F8,$38,$00,$00,$00,$39
    .byte $00
B0CC_8305:
; data region $198305-$198316 (table): bank 0CC: sprite record at $8305 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8307
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198317-$198317 (unused): bank 0CC $8317: byte +$12 ($A0) of the frame record at $8305 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198318-$198328 (sprite): bank 0CC: sprite record at $8305 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$3A,$00,$F8,$00,$3B,$00,$00,$F8,$3C,$00,$00,$00,$3D
    .byte $00
B0CC_8329:
; data region $198329-$19833A (table): bank 0CC: sprite record at $8329 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 832B
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $19833B-$19833B (unused): bank 0CC $833B: byte +$12 ($A0) of the frame record at $8329 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $19833C-$19834C (sprite): bank 0CC: sprite record at $8329 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$3E,$00,$F8,$00,$3F,$00,$00,$F8,$40,$00,$00,$00,$41
    .byte $00
B0CC_834D:
; data region $19834D-$19835E (table): bank 0CC: sprite record at $834D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 834F
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $19835F-$19835F (unused): bank 0CC $835F: byte +$12 ($A0) of the frame record at $834D (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198360-$198370 (sprite): bank 0CC: sprite record at $834D (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$42,$00,$F8,$00,$43,$00,$00,$F8,$44,$00,$00,$00,$45
    .byte $00
B0CC_8371:
; data region $198371-$198382 (table): bank 0CC: sprite record at $8371 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8373
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198383-$198383 (unused): bank 0CC $8383: byte +$12 ($A0) of the frame record at $8371 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198384-$198394 (sprite): bank 0CC: sprite record at $8371 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$46,$00,$F8,$00,$3B,$00,$00,$F8,$47,$00,$00,$00,$48
    .byte $00
B0CC_8395:
; data region $198395-$1983A6 (table): bank 0CC: sprite record at $8395 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8397
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1983A7-$1983A7 (unused): bank 0CC $83A7: byte +$12 ($A0) of the frame record at $8395 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1983A8-$1983B8 (sprite): bank 0CC: sprite record at $8395 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$49,$00,$F8,$00,$4A,$00,$00,$F8,$4B,$00,$00,$00,$4C
    .byte $00
B0CC_83B9:
; data region $1983B9-$1983CA (table): bank 0CC: sprite record at $83B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 83BB
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1983CB-$1983CB (unused): bank 0CC $83CB: byte +$12 ($A0) of the frame record at $83B9 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1983CC-$1983DC (sprite): bank 0CC: sprite record at $83B9 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$4D,$00,$F8,$00,$4E,$00,$00,$F8,$4F,$00,$00,$00,$50
    .byte $00
B0CC_83DD:
; data region $1983DD-$1983EE (table): bank 0CC: sprite record at $83DD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 83DF
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $1983EF-$1983EF (unused): bank 0CC $83EF: byte +$12 ($A0) of the frame record at $83DD (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1983F0-$198400 (sprite): bank 0CC: sprite record at $83DD (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$51,$00,$F8,$00,$52,$00,$00,$F8,$53,$00,$00,$00,$54
    .byte $00
B0CC_8401:
; data region $198401-$198412 (table): bank 0CC: sprite record at $8401 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8403
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198413-$198413 (unused): bank 0CC $8413: byte +$12 ($A0) of the frame record at $8401 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198414-$198424 (sprite): bank 0CC: sprite record at $8401 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$55,$00,$F8,$00,$43,$00,$00,$F8,$56,$00,$00,$00,$45
    .byte $00
B0CC_8425:
; data region $198425-$198436 (table): bank 0CC: sprite record at $8425 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8427
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $198437-$198437 (unused): bank 0CC $8437: byte +$12 ($A0) of the frame record at $8425 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198438-$198448 (sprite): bank 0CC: sprite record at $8425 (pointer table at $8001): count byte at +$13 and 4 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $04,$F8,$F8,$55,$00,$F8,$00,$57,$00,$00,$F8,$58,$00,$00,$00,$59
    .byte $00
B0CC_8449:
; data region $198449-$19845A (table): bank 0CC: sprite record at $8449 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 844B
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $19845B-$19845B (unused): bank 0CC $845B: byte +$12 ($A0) of the frame record at $8449 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$09,$F4,$F4,$5A,$00,$F4,$FC,$5B,$00,$F4,$04,$5C,$00,$FC,$F4
    .byte $5D,$00,$FC,$FC,$5E,$00,$FC,$04,$5F,$00,$04,$F4,$60,$00,$04,$FC
    .byte $61,$00,$04,$04,$62,$00
B0CC_8481:
; data region $198481-$198492 (table): bank 0CC: sprite record at $8481 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8483
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $198493-$198493 (unused): bank 0CC $8493: byte +$12 ($A0) of the frame record at $8481 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$09,$F4,$F4,$63,$00,$F4,$FC,$64,$00,$F4,$04,$65,$00,$FC,$F4
    .byte $66,$00,$FC,$FC,$67,$00,$FC,$04,$68,$00,$04,$F4,$69,$00,$04,$FC
    .byte $6A,$00,$04,$04,$6B,$00
B0CC_84B9:
; data region $1984B9-$1984CA (table): bank 0CC: sprite record at $84B9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 84BB
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $1984CB-$1984CB (unused): bank 0CC $84CB: byte +$12 ($A0) of the frame record at $84B9 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$09,$F4,$F4,$6C,$00,$F4,$FC,$6D,$00,$F4,$04,$6E,$00,$FC,$F4
    .byte $6F,$00,$FC,$FC,$70,$00,$FC,$04,$71,$00,$04,$F4,$72,$00,$04,$FC
    .byte $73,$00,$04,$04,$74,$00
B0CC_84F1:
; data region $1984F1-$198502 (table): bank 0CC: sprite record at $84F1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 84F3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198503-$198503 (unused): bank 0CC $8503: byte +$12 ($A0) of the frame record at $84F1 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$02,$F8,$FC,$75,$00,$00,$FC,$76,$00
B0CC_850D:
; data region $19850D-$19851E (table): bank 0CC: sprite record at $850D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 850F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19851F-$19851F (unused): bank 0CC $851F: byte +$12 ($A0) of the frame record at $850D (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$02,$F8,$FC,$77,$00,$00,$FC,$78,$00
B0CC_8529:
; data region $198529-$19853A (table): bank 0CC: sprite record at $8529 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 852B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19853B-$19853B (unused): bank 0CC $853B: byte +$12 ($A0) of the frame record at $8529 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$02,$F8,$FC,$79,$00,$00,$FC,$7A,$00
B0CC_8545:
; data region $198545-$198556 (table): bank 0CC: sprite record at $8545 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8547
    .byte $00,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $198557-$198557 (unused): bank 0CC $8557: byte +$12 ($A0) of the frame record at $8545 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$04,$F4,$F4,$7B,$00,$F4,$04,$7B,$40,$04,$F4,$7B,$80,$04,$04
    .byte $7B,$C0
B0CC_8569:
; data region $198569-$19857A (table): bank 0CC: sprite record at $8569 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 856B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19857B-$19857B (unused): bank 0CC $857B: byte +$12 ($A0) of the frame record at $8569 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$02,$F8,$FC,$7C,$00,$00,$FC,$7D,$00
B0CC_8585:
; data region $198585-$198596 (table): bank 0CC: sprite record at $8585 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8587
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198597-$198597 (unused): bank 0CC $8597: byte +$12 ($A0) of the frame record at $8585 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0,$02,$F8,$FC,$7E,$00,$00,$FC,$7F,$00
B0CC_85A1:
; data region $1985A1-$1985B2 (table): bank 0CC: sprite record at $85A1 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 85A3
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1985B3-$1985B3 (unused): bank 0CC $85B3: byte +$12 ($A0) of the frame record at $85A1 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1985B4-$1985BC (sprite): bank 0CC: sprite record at $85A1 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$80,$00,$00,$FC,$81,$00
B0CC_85BD:
; data region $1985BD-$1985CE (table): bank 0CC: sprite record at $85BD header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 85BF
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1985CF-$1985CF (unused): bank 0CC $85CF: byte +$12 ($A0) of the frame record at $85BD (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1985D0-$1985D8 (sprite): bank 0CC: sprite record at $85BD (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$82,$00,$00,$FC,$83,$00
B0CC_85D9:
; data region $1985D9-$1985EA (table): bank 0CC: sprite record at $85D9 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 85DB
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $1985EB-$1985EB (unused): bank 0CC $85EB: byte +$12 ($A0) of the frame record at $85D9 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1985EC-$1985F4 (sprite): bank 0CC: sprite record at $85D9 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$84,$00,$00,$FC,$85,$00
B0CC_85F5:
; data region $1985F5-$1985FF (table): bank 0CC: sprite record at $85F5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 85F7
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$A0,$02
    .byte $F8,$FC,$86,$00,$00,$FC,$87,$00
B0CC_8611:
    .byte $00,$00
    .addr B0CC_86E9             ; 8613
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$A0,$02
    .byte $F8,$FC,$88,$00
; data region $198629-$19862C (sprite): bank 0CC: sprite record at $8611 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $00,$FC,$89,$00
B0CC_862D:
; data region $19862D-$19863E (table): bank 0CC: sprite record at $862D header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 862F
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19863F-$19863F (unused): bank 0CC $863F: byte +$12 ($A0) of the frame record at $862D (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198640-$198648 (sprite): bank 0CC: sprite record at $862D (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$8A,$00,$00,$FC,$8B,$00
B0CC_8649:
; data region $198649-$19865A (table): bank 0CC: sprite record at $8649 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 864B
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $19865B-$19865B (unused): bank 0CC $865B: byte +$12 ($A0) of the frame record at $8649 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $19865C-$198664 (sprite): bank 0CC: sprite record at $8649 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$8C,$00,$00,$FC,$8D,$00
B0CC_8665:
; data region $198665-$198676 (table): bank 0CC: sprite record at $8665 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8667
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $198677-$198677 (unused): bank 0CC $8677: byte +$12 ($A0) of the frame record at $8665 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198678-$198680 (sprite): bank 0CC: sprite record at $8665 (pointer table at $8001): count byte at +$13 and 2 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $02,$F8,$FC,$8E,$00,$00,$FC,$8F,$00
B0CC_8681:
; data region $198681-$198692 (table): bank 0CC: sprite record at $8681 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 8683
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $198693-$198693 (unused): bank 0CC $8693: byte +$12 ($A0) of the frame record at $8681 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $198694-$1986B4 (sprite): bank 0CC: sprite record at $8681 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$F8,$F0,$90,$00,$F8,$F8,$91,$00,$F8,$00,$92,$00,$F8,$08,$93
    .byte $00,$00,$F0,$94,$00,$00,$F8,$95,$00,$00,$00,$96,$00,$00,$08,$97
    .byte $00
B0CC_86B5:
; data region $1986B5-$1986C6 (table): bank 0CC: sprite record at $86B5 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 four palette pointers, zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B0CC_86E9             ; 86B7
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10
; data region $1986C7-$1986C7 (unused): bank 0CC $86C7: byte +$12 ($A0) of the frame record at $86B5 (pointer table $8001), the one header byte no routine reads: SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox read +0..+$11 and DrawSpriteRecord starts at +$13 (LDY #$13 at $F975)
    .byte $A0
; data region $1986C8-$1986E8 (sprite): bank 0CC: sprite record at $86B5 (pointer table at $8001): count byte at +$13 and 8 4-byte sprite entries, read by the sprite-record drawer (count at +$13, then 4-byte entries)
    .byte $08,$F8,$F0,$98,$00,$F8,$F8,$99,$00,$F8,$00,$9A,$00,$F8,$08,$9B
    .byte $00,$00,$F0,$9C,$00,$00,$F8,$9D,$00,$00,$00,$9E,$00,$00,$08,$9F
    .byte $00
B0CC_86E9:
    .byte $16,$2A,$0A,$24,$27,$14,$20,$38,$0E,$18,$11,$28,$10,$22,$06,$2D
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
StopAllSound:
; clears the six channel priorities $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 8729
    STX SndPtr                  ; 872B
    TAX                         ; 872D
B0CC_872E:
    STA SndChanSound,X          ; 872E
    INX                         ; 8731
    CPX #$06                    ; 8732
    BCC B0CC_872E               ; 8734
    STA SndFrameDivider         ; 8736
    LDX SndPtr                  ; 8739
SilenceApu:
; triangle linear 0, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 873B
    STA SND_CHN                 ; 873D
    LDA #$00                    ; 8740
    STA TRI_LINEAR              ; 8742
    LDA #$0F                    ; 8745
    STA SND_CHN                 ; 8747
    LDA #$30                    ; 874A
    STA SQ1_VOL                 ; 874C
    JSR ApuWriteDelay           ; 874F
    STA SQ2_VOL                 ; 8752
    JSR ApuWriteDelay           ; 8755
    STA NOISE_VOL               ; 8758
    JSR ApuWriteDelay           ; 875B
    LDA #$7F                    ; 875E
    JSR ApuWriteDelay           ; 8760
    STA SQ1_SWEEP               ; 8763
    JSR ApuWriteDelay           ; 8766
    STA SQ2_SWEEP               ; 8769
    RTS                         ; 876C
StartSound:
; A = sound: for each channel in its header whose priority $0507,X is not higher, sets the stream pointer $0525/$052B and resets the channel
    STA SndCurSound             ; 876D
    CMP #$37                    ; 8770
    BCC B0CC_8777               ; 8772
    JMP PlayDmcSample           ; 8774
B0CC_8777:
    CMP #$28                    ; 8777
    BCC B0CC_877E               ; 8779
    JSR StopAllSound            ; 877B
B0CC_877E:
    JMP StartSoundTracks        ; 877E
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX SndScratch              ; 8781
    STY SndScratch+1            ; 8783
    LDA SndCurSound             ; 8785
    ASL A                       ; 8788
    TAY                         ; 8789
    LDA B0CC_97F4,Y             ; 878A
    STA SndHeaderPtr            ; 878D
    INY                         ; 878F
    LDA B0CC_97F4,Y             ; 8790
    STA SndHeaderPtr+1          ; 8793
    LDY #$00                    ; 8795
    LDA (SndHeaderPtr),Y        ; 8797
    STA SndTrackCount           ; 8799
B0CC_879B:
    INY                         ; 879B
    LDA (SndHeaderPtr),Y        ; 879C
    TAX                         ; 879E
    LDA SndCurSound             ; 879F
    CMP SndChanSound,X          ; 87A2
    BCS B0CC_87AC               ; 87A5
    INY                         ; 87A7
    INY                         ; 87A8
    JMP B0CC_8812               ; 87A9
B0CC_87AC:
    INY                         ; 87AC
    LDA (SndHeaderPtr),Y        ; 87AD
    STA SndStreamLo,X           ; 87AF
    STA SndTrackPtr             ; 87B2
    INY                         ; 87B4
    LDA (SndHeaderPtr),Y        ; 87B5
    STA SndStreamHi,X           ; 87B7
    STA SndTrackPtr+1           ; 87BA
    LDA #$00                    ; 87BC
    STA SndLoopCount,X          ; 87BE
    LDA #$01                    ; 87C1
    STA SndNoteTimer,X          ; 87C3
    CPX #$03                    ; 87C6
    BEQ B0CC_87F6               ; 87C8
    LDA #$F8                    ; 87CA
    STA SndPeriodHiLast,X       ; 87CC
    CPX #$05                    ; 87CF
    BEQ B0CC_87F6               ; 87D1
    LDA #$00                    ; 87D3
    STA SndChanMode,X           ; 87D5
    STA SndVolumeLimit,X        ; 87D8
    STA SndPeriodOffset,X       ; 87DB
    CPX #$04                    ; 87DE
    BEQ B0CC_87F6               ; 87E0
    STA SndTranspose,X          ; 87E2
    CPX #$02                    ; 87E5
    BEQ B0CC_87F6               ; 87E7
    STA SndAltDuty,X            ; 87E9
    LDA #$01                    ; 87EC
    STA SndPitchEnvDelay,X      ; 87EE
    LDA #$80                    ; 87F1
    STA SndEchoMode,X           ; 87F3
B0CC_87F6:
    STY SndPtr                  ; 87F6
    LDY #$00                    ; 87F8
    LDA (SndTrackPtr),Y         ; 87FA
    INY                         ; 87FC
    CMP #$10                    ; 87FD
    BCC B0CC_8806               ; 87FF
    CPX #$04                    ; 8801
    BEQ B0CC_8806               ; 8803
    DEY                         ; 8805
B0CC_8806:
    TYA                         ; 8806
    STA SndChanFlags,X          ; 8807
    LDY SndPtr                  ; 880A
    LDA SndCurSound             ; 880C
    STA SndChanSound,X          ; 880F
B0CC_8812:
    DEC SndTrackCount           ; 8812
    BMI B0CC_8819               ; 8814
    JMP B0CC_879B               ; 8816
B0CC_8819:
    LDX SndScratch              ; 8819
    LDY SndScratch+1            ; 881B
    RTS                         ; 881D
; data region $19881E-$19881E (unused): bank 0CC $881E: first byte (STA opcode) of the sound driver's mute routine at $881E (STA $055D / CMP #$00 / BEQ $8828 / JMP $873B / LDA $050B / BNE $8839 / LDA $0507 / BEQ $8839 / LDX #$00 / LDY #$00 / JSR $8844 / RTS; the rest is noted at $881F); its only caller is the JSR $881E at $8888 in the sound driver's frame-divider entry $886A (LDA $056A / BEQ / INC ... RTS, then at $8880 the mute check), which nothing calls: no JSR/JMP operand, branch from outside, pointer word or lo/hi immediate pair in banks 0C0-0CF gives $886A or $8880 (the live driver enters at $888B, the instruction after that JSR), and none gives an address inside the routine (not counted: the immediate operands at 0CF:$FBE8, 0CF:$FBE2: values the reset code stores to registers and their shadows (LDA #$1E / STA $2001, LDA #$80 / STA $3E, LDA #$88 / STA $18), not an address); the read flag in the log is only the discarded read after the RTS at $881D
    .byte $8D
; data region $19881F-$198839 (unused): bank 0CC $881F-$8839: rest of the sound-driver routine at $881E (ApplySoundMute in Paddle Ball's copy: store the mute request $055D, silence or rewrite channel 0, RTS at $8839); its only caller is the unused routine at $8880 (JSR $881E at $8888)
    .byte $5D,$05,$C9,$00,$F0,$03,$4C,$3B,$87,$AD,$0B,$05,$D0,$0C,$AD,$07
    .byte $05,$F0,$07,$A2,$00,$A0,$00,$20,$44,$88,$60
B0CC_883A:
    LDA #$30                    ; 883A
    STA SQ1_VOL,X               ; 883C
    JSR ApuWriteDelay           ; 883F
    BNE B0CC_8856               ; 8842
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA SndChanFlags,X          ; 8844
    AND #$41                    ; 8847
    ORA SndMuteFlag             ; 8849
    BNE B0CC_883A               ; 884C
    LDA SndChanVolume,X         ; 884E
    JSR RewriteChannelVolume    ; 8851
    LDX #$00                    ; 8854
B0CC_8856:
    LDA SndPeriodLoLast,X       ; 8856
    STA SQ1_LO,Y                ; 8859
    JSR ApuWriteDelay           ; 885C
    LDA SndPeriodHiLast,X       ; 885F
    ORA #$08                    ; 8862
    STA SQ1_HI,Y                ; 8864
    JMP ApuWriteDelay           ; 8867
; data region $19886A-$19888A (unused): bank 0CC $886A-$888A: two sound-driver routines nothing calls: $886A counts $0570 up to $056A and wraps it (RTS at $887F); $8880 calls $881E when $0500 != $0569 (JSR at $8888) and falls into UpdateSoundChannels; the same code as Go Bang's $87F4/$8806, never run
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$1E
    .byte $88
UpdateSoundChannels:
; for the 6 channels with a priority set, UpdateSoundChannel
    LDX #$00                    ; 888B
    LDY #$00                    ; 888D
B0CC_888F:
    STX SndCurChannel           ; 888F
    STY SndCurRegOffset         ; 8892
    LDA SndChanSound,X          ; 8895
    BEQ B0CC_889D               ; 8898
    JSR UpdateSoundChannel      ; 889A
B0CC_889D:
    INX                         ; 889D
    CPX #$06                    ; 889E
    BEQ B0CC_88A9               ; 88A0
    LDA B0CC_94EF,X             ; 88A2
    TAY                         ; 88A5
    JMP B0CC_888F               ; 88A6
B0CC_88A9:
    RTS                         ; 88A9
UpdateSoundChannel:
; counts down note length $0501,X; at 0 reads the channel stream ($0525/$052B), else runs the envelope
    JSR SelectSoundStubY        ; 88AA
    LDA SndMuteFlag             ; 88AD
    BEQ B0CC_88B9               ; 88B0
    LDA SndChanSound,X          ; 88B2
    CMP #$27                    ; 88B5
    BNE B0CC_88A9               ; 88B7
B0CC_88B9:
    DEC SndNoteTimer,X          ; 88B9
    BNE B0CC_88D0               ; 88BC
    LDY #$00                    ; 88BE
    LDA SndStreamLo,X           ; 88C0
    STA SndStreamPtr            ; 88C3
    LDA SndStreamHi,X           ; 88C5
    STA SndStreamPtr+1          ; 88C8
    LDA SndChanFlags,X          ; 88CA
    JMP RunSoundStream          ; 88CD
B0CC_88D0:
    CPX #$02                    ; 88D0
    BEQ B0CC_8945               ; 88D2
    BCS B0CC_88A9               ; 88D4
    LDA SndChanFlags,X          ; 88D6
    AND #$41                    ; 88D9
    BNE B0CC_88A9               ; 88DB
    LDA SndEchoMode,X           ; 88DD
    BMI B0CC_8906               ; 88E0
    LDA SndChanTempo,X          ; 88E2
    STA SndPtr                  ; 88E5
    LDA SndEchoMode,X           ; 88E7
    AND #$10                    ; 88EA
    BEQ B0CC_88F3               ; 88EC
    LDA SndPtr                  ; 88EE
    ASL A                       ; 88F0
    STA SndPtr                  ; 88F1
B0CC_88F3:
    LDA SndNoteTimer,X          ; 88F3
B0CC_88F6:
    SEC                         ; 88F6
    SBC SndPtr                  ; 88F7
    BEQ B0CC_8935               ; 88F9
    BCS B0CC_88F6               ; 88FB
B0CC_88FD:
    LDA SndChanFlags,X          ; 88FD
    AND #$06                    ; 8900
    CMP #$06                    ; 8902
    BEQ B0CC_8915               ; 8904
B0CC_8906:
    LDA SndChanMode,X           ; 8906
    AND #$10                    ; 8909
    BEQ B0CC_8915               ; 890B
    DEC SndPitchEnvDelay,X      ; 890D
    BNE B0CC_8915               ; 8910
    INC SndPitchEnvDelay,X      ; 8912
B0CC_8915:
    DEC SndVolEnvDelay,X        ; 8915
    BNE B0CC_8934               ; 8918
    INC SndVolEnvDelay,X        ; 891A
    JSR CheckNoteRelease        ; 891D
    LDA SndChanFlags,X          ; 8920
    AND #$06                    ; 8923
    TAY                         ; 8925
    LDA B0CC_94F5,Y             ; 8926
    STA SndPtr                  ; 8929
    INY                         ; 892B
    LDA B0CC_94F5,Y             ; 892C
    STA SndPtr+1                ; 892F
    JMP (SndPtr)                ; 8931
B0CC_8934:
    RTS                         ; 8934
B0CC_8935:
    LDA SndNotePeriodLo,X       ; 8935
    STA SndPeriod               ; 8938
    LDA SndNotePeriodHi,X       ; 893A
    STA SndPeriod+1             ; 893D
    JSR StorePeriodHistory      ; 893F
    JMP B0CC_88FD               ; 8942
B0CC_8945:
    INC SndTriangleTick         ; 8945
    LDA SndTriangleTick         ; 8948
    AND #$40                    ; 894B
    BNE B0CC_8970               ; 894D
    LDA SndTriangleTick         ; 894F
    AND #$0F                    ; 8952
    BNE B0CC_8970               ; 8954
    LDA SndNoteLevel,X          ; 8956
    BEQ B0CC_8970               ; 8959
    CMP #$80                    ; 895B
    BCS B0CC_8970               ; 895D
    LDA SndTriLinear            ; 895F
    SEC                         ; 8962
    SBC #$40                    ; 8963
    BCC B0CC_8970               ; 8965
    STA SndTriLinear            ; 8967
    STA TRI_LINEAR              ; 896A
    JSR ApuWriteDelay           ; 896D
B0CC_8970:
    RTS                         ; 8970
StepVolumeEnvelope:
; sound driver: next entry of the channel's volume envelope (high nibble duration, low nibble level minus fade, $FB-$FF loop/end codes), falls into SetChannelVolume
    LDA SndVolEnvelope,X        ; 8971
    ASL A                       ; 8974
    TAY                         ; 8975
    LDA B0CC_956D,Y             ; 8976
    STA SndPtr                  ; 8979
    INY                         ; 897B
    LDA B0CC_956D,Y             ; 897C
    STA SndPtr+1                ; 897F
B0CC_8981:
    LDA SndVolEnvStep,X         ; 8981
    TAY                         ; 8984
    LDA (SndPtr),Y              ; 8985
    CMP #$FB                    ; 8987
    BCS B0CC_89E6               ; 8989
    CMP #$10                    ; 898B
    BCC B0CC_8996               ; 898D
    LSR A                       ; 898F
    LSR A                       ; 8990
    LSR A                       ; 8991
    LSR A                       ; 8992
    STA SndVolEnvDelay,X        ; 8993
B0CC_8996:
    INC SndVolEnvStep,X         ; 8996
    LDA (SndPtr),Y              ; 8999
    AND #$0F                    ; 899B
    BEQ SetChannelVolume        ; 899D
    SEC                         ; 899F
    SBC SndVolumeDrop,X         ; 89A0
    BCC B0CC_89A9               ; 89A3
    BEQ B0CC_89A9               ; 89A5
    BNE SetChannelVolume        ; 89A7
B0CC_89A9:
    LDA #$01                    ; 89A9
SetChannelVolume:
; sound driver: A -> the channel's volume byte, then RewriteChannelVolume
    STA SndChanVolume,X         ; 89AB
RewriteChannelVolume:
; sound driver: volume minus attenuation (at least 1), OR duty, to the channel's APU volume register (GetChannelRegOffset, ApuWriteDelay)
    ORA SndChanVolume,X         ; 89AE
    BEQ B0CC_89BB               ; 89B1
    SEC                         ; 89B3
    SBC SndVolumeLimit,X        ; 89B4
    BCC B0CC_89D8               ; 89B7
    BEQ B0CC_89D8               ; 89B9
B0CC_89BB:
    STA SndPtr                  ; 89BB
    LDA SndChanMode,X           ; 89BD
    AND #$20                    ; 89C0
    BNE B0CC_89DC               ; 89C2
    LDA SndPtr                  ; 89C4
    ORA SndChanDuty,X           ; 89C6
B0CC_89C9:
    JSR GetChannelRegOffset     ; 89C9
    BCS B0CC_89D4               ; 89CC
    STA SQ1_VOL,X               ; 89CE
    JSR ApuWriteDelay           ; 89D1
B0CC_89D4:
    LDX SndCurChannel           ; 89D4
    RTS                         ; 89D7
B0CC_89D8:
    LDA #$01                    ; 89D8
    BNE B0CC_89BB               ; 89DA
B0CC_89DC:
    LDA SndAltDuty,X            ; 89DC
    AND #$F0                    ; 89DF
    ORA SndPtr                  ; 89E1
    JMP B0CC_89C9               ; 89E3
B0CC_89E6:
    CMP #$FE                    ; 89E6
    BEQ B0CC_89F8               ; 89E8
    BCS B0CC_8A6B               ; 89EA
    INC SndVolEnvStep,X         ; 89EC
    LDA SndVolEnvStep,X         ; 89EF
    STA SndVolEnvLoopStep,X     ; 89F2
    JMP B0CC_8981               ; 89F5
B0CC_89F8:
    INY                         ; 89F8
    INC SndVolEnvLoopCount,X    ; 89F9
    LDA (SndPtr),Y              ; 89FC
    CMP SndVolEnvLoopCount,X    ; 89FE
    BNE B0CC_8A14               ; 8A01
    LDA #$00                    ; 8A03
    STA SndVolEnvLoopCount,X    ; 8A05
    STA SndVolEnvLoopStep,X     ; 8A08
    INC SndVolEnvStep,X         ; 8A0B
    INC SndVolEnvStep,X         ; 8A0E
    JMP B0CC_8981               ; 8A11
B0CC_8A14:
    LDA SndVolEnvLoopStep,X     ; 8A14
    STA SndVolEnvStep,X         ; 8A17
    JMP B0CC_8981               ; 8A1A
B0CC_8A1D:
; data region $198A1D-$198A30 (code): bank 0CC $8A1D-$8A30: envelope-step routine for volume mode 1, entry 1 ($94F7) of the jump table $94F5 that UpdateSoundChannel reads at $8926/$892C with Y = SndChanFlags AND 6 and jumps through with JMP (SndPtr) at $8931; decodes to its RTS at $8A30
    DEC SndVolEnvStep,X         ; 8A1D
    BMI B0CC_8A6B               ; 8A20
    DEC SndChanVolume,X         ; 8A22
    BMI B0CC_8A2D               ; 8A25
    LDA SndChanVolume,X         ; 8A27
    JMP SetChannelVolume        ; 8A2A
B0CC_8A2D:
    INC SndChanVolume,X         ; 8A2D
    RTS                         ; 8A30
B0CC_8A31:
    LDA SndChanFlags,X          ; 8A31
    AND #$02                    ; 8A34
    BNE B0CC_8A82               ; 8A36
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA SndChanFlags,X          ; 8A38
    AND #$06                    ; 8A3B
    CMP #$06                    ; 8A3D
    BEQ B0CC_8A75               ; 8A3F
    LDA SndNoteTimer,X          ; 8A41
    CMP SndReleaseTime,X        ; 8A44
    BCS B0CC_8A75               ; 8A47
    LDA SndChanFlags,X          ; 8A49
    ORA #$06                    ; 8A4C
    STA SndChanFlags,X          ; 8A4E
    LDA SndAltDuty,X            ; 8A51
    AND #$0C                    ; 8A54
    BNE B0CC_8A76               ; 8A56
    JMP SetAltDutyFlagFromBit1  ; 8A58
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA SndAltDuty,X            ; 8A5B
    AND #$02                    ; 8A5E
    BEQ B0CC_8A6A               ; 8A60
    LDA SndChanMode,X           ; 8A62
    ORA #$20                    ; 8A65
    STA SndChanMode,X           ; 8A67
B0CC_8A6A:
    RTS                         ; 8A6A
B0CC_8A6B:
    LDA SndChanFlags,X          ; 8A6B
    ORA #$04                    ; 8A6E
    AND #$FD                    ; 8A70
    STA SndChanFlags,X          ; 8A72
B0CC_8A75:
    RTS                         ; 8A75
B0CC_8A76:
    LSR A                       ; 8A76
    LSR A                       ; 8A77
    STA SndPtr                  ; 8A78
    JSR SetAltDutyFlagFromBit1  ; 8A7A
    LDA SndPtr                  ; 8A7D
    JMP SetChannelVolume        ; 8A7F
B0CC_8A82:
    LDA SndEchoMode,X           ; 8A82
    BMI B0CC_8AB1               ; 8A85
    STY SndPtr                  ; 8A87
    LDA SndEchoMode,X           ; 8A89
    AND #$0F                    ; 8A8C
    STA SndScratch              ; 8A8E
    LDA SndPeriodHistIndex,X    ; 8A90
    SEC                         ; 8A93
    SBC #$01                    ; 8A94
    AND #$03                    ; 8A96
    SEC                         ; 8A98
    SBC SndScratch              ; 8A99
    AND #$03                    ; 8A9B
    CPX #$01                    ; 8A9D
    BNE B0CC_8AA3               ; 8A9F
    ORA #$04                    ; 8AA1
B0CC_8AA3:
    TAY                         ; 8AA3
    LDA SndPeriodHistLo,Y       ; 8AA4
    STA SndPeriod               ; 8AA7
    LDA SndPeriodHistHi,Y       ; 8AA9
    STA SndPeriod+1             ; 8AAC
    JSR ForceWriteChannelPeriod ; 8AAE
B0CC_8AB1:
    LDA SndAltDuty,X            ; 8AB1
    AND #$0C                    ; 8AB4
    BNE B0CC_8A75               ; 8AB6
    LDA SndVolEnvelope,X        ; 8AB8
    BMI B0CC_8AE2               ; 8ABB
    LDA SndVolEnvStep,X         ; 8ABD
    BMI B0CC_8AE2               ; 8AC0
    DEC SndFadeTimer,X          ; 8AC2
    BEQ B0CC_8ACA               ; 8AC5
    JMP StepVolumeEnvelope      ; 8AC7
B0CC_8ACA:
    INC SndVolumeDrop,X         ; 8ACA
    LDA SndVolumeDrop,X         ; 8ACD
    CMP #$10                    ; 8AD0
    BCC B0CC_8AD9               ; 8AD2
    LDA #$0F                    ; 8AD4
    STA SndVolumeDrop,X         ; 8AD6
B0CC_8AD9:
    LDA SndFadeRate,X           ; 8AD9
    STA SndFadeTimer,X          ; 8ADC
    JMP StepVolumeEnvelope      ; 8ADF
B0CC_8AE2:
    DEC SndFadeTimer,X          ; 8AE2
    BNE B0CC_8A75               ; 8AE5
    LDA SndFadeRate,X           ; 8AE7
    STA SndFadeTimer,X          ; 8AEA
    DEC SndChanVolume,X         ; 8AED
    BMI B0CC_8AFB               ; 8AF0
    LDA #$01                    ; 8AF2
    CMP SndChanVolume,X         ; 8AF4
    BEQ B0CC_8AFB               ; 8AF7
    BCS B0CC_8B01               ; 8AF9
B0CC_8AFB:
    LDA SndChanVolume,X         ; 8AFB
    JMP RewriteChannelVolume    ; 8AFE
B0CC_8B01:
    INC SndChanVolume,X         ; 8B01
    RTS                         ; 8B04
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
; data region $198B05-$198BCD (code): bank 0CC $8B05-$8BCE: reached from the not-taken side of BEQ $8EE8
    LDA SndPitchEnvelope,X      ; 8B05
    ASL A                       ; 8B08
    TAY                         ; 8B09
    LDA B0CC_956D,Y             ; 8B0A
    STA SndPtr                  ; 8B0D
    INY                         ; 8B0F
    LDA B0CC_956D,Y             ; 8B10
    STA SndPtr+1                ; 8B13
    LDA SndPitchEnvStep,X       ; 8B15
    TAY                         ; 8B18
    LDA (SndPtr),Y              ; 8B19
    CMP #$FB                    ; 8B1B
    BCS B0CC_8B91               ; 8B1D
    CMP #$10                    ; 8B1F
    BCC B0CC_8B2A               ; 8B21
    LSR A                       ; 8B23
    LSR A                       ; 8B24
    LSR A                       ; 8B25
    LSR A                       ; 8B26
    STA SndPitchEnvDelay,X      ; 8B27
B0CC_8B2A:
    INC SndPitchEnvStep,X       ; 8B2A
    LDA (SndPtr),Y              ; 8B2D
    AND #$0F                    ; 8B2F
    STA SndPtr                  ; 8B31
    CMP #$08                    ; 8B33
    BCS B0CC_8B3E               ; 8B35
    JSR ScalePitchStep          ; 8B37
    JSR AddPitchStep            ; 8B3A
    RTS                         ; 8B3D
B0CC_8B3E:
    LDA #$10                    ; 8B3E
    SEC                         ; 8B40
    SBC SndPtr                  ; 8B41
    STA SndPtr                  ; 8B43
    JSR ScalePitchStep          ; 8B45
    JSR SubtractPitchStep       ; 8B48
    RTS                         ; 8B4B
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA SndPitchEnvScale,X      ; 8B4C
    TAX                         ; 8B4F
    LDA SndPtr                  ; 8B50
B0CC_8B52:
    DEX                         ; 8B52
    BEQ B0CC_8B5B               ; 8B53
    CLC                         ; 8B55
    ADC SndPtr                  ; 8B56
    JMP B0CC_8B52               ; 8B58
B0CC_8B5B:
    LDX SndCurChannel           ; 8B5B
    STA SndPtr                  ; 8B5E
    RTS                         ; 8B60
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8B61
    ADC SndNotePeriodLo,X       ; 8B62
    STA SndPeriod               ; 8B65
    BCC B0CC_8B71               ; 8B67
    LDA SndNotePeriodHi,X       ; 8B69
    STA SndPeriod+1             ; 8B6C
    INC SndPeriod+1             ; 8B6E
    RTS                         ; 8B70
B0CC_8B71:
    LDA SndNotePeriodHi,X       ; 8B71
    STA SndPeriod+1             ; 8B74
    RTS                         ; 8B76
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA SndNotePeriodLo,X       ; 8B77
    SEC                         ; 8B7A
    SBC SndPtr                  ; 8B7B
    BCS B0CC_8B89               ; 8B7D
    STA SndPeriod               ; 8B7F
    LDA SndNotePeriodHi,X       ; 8B81
    STA SndPeriod+1             ; 8B84
    DEC SndPeriod+1             ; 8B86
    RTS                         ; 8B88
B0CC_8B89:
    STA SndPeriod               ; 8B89
    LDA SndNotePeriodHi,X       ; 8B8B
    STA SndPeriod+1             ; 8B8E
    RTS                         ; 8B90
B0CC_8B91:
    CMP #$FE                    ; 8B91
    BEQ B0CC_8BA3               ; 8B93
    BCS B0CC_8BC8               ; 8B95
    INC SndPitchEnvStep,X       ; 8B97
    LDA SndPitchEnvStep,X       ; 8B9A
    STA SndPitchEnvLoopStep,X   ; 8B9D
    JMP StepPitchEnvelope       ; 8BA0
B0CC_8BA3:
    INY                         ; 8BA3
    INC SndPitchEnvLoopCount,X  ; 8BA4
    LDA (SndPtr),Y              ; 8BA7
    CMP SndPitchEnvLoopCount,X  ; 8BA9
    BNE B0CC_8BBF               ; 8BAC
    LDA #$00                    ; 8BAE
    STA SndPitchEnvLoopCount,X  ; 8BB0
    STA SndPitchEnvLoopStep,X   ; 8BB3
    INC SndPitchEnvStep,X       ; 8BB6
    INC SndPitchEnvStep,X       ; 8BB9
    JMP StepPitchEnvelope       ; 8BBC
B0CC_8BBF:
    LDA SndPitchEnvLoopStep,X   ; 8BBF
    STA SndPitchEnvStep,X       ; 8BC2
    JMP StepPitchEnvelope       ; 8BC5
B0CC_8BC8:
    LDA #$FF                    ; 8BC8
    STA SndPitchEnvDelay,X      ; 8BCA
    RTS                         ; 8BCD
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8BCE
    BCC ParseCommandsFormat0    ; 8BCF
    JMP ParseCommandsFormat1    ; 8BD1
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA SndCurChannel           ; 8BD4
    CMP #$03                    ; 8BD7
    BEQ B0CC_8C01               ; 8BD9
    LDA (SndStreamPtr),Y        ; 8BDB
    AND #$F0                    ; 8BDD
    CMP #$C0                    ; 8BDF
    BCS B0CC_8BE6               ; 8BE1
    JMP StartNote               ; 8BE3
B0CC_8BE6:
    AND #$30                    ; 8BE6
    LSR A                       ; 8BE8
    LSR A                       ; 8BE9
    LSR A                       ; 8BEA
    TAX                         ; 8BEB
    LDA B0CC_9509,X             ; 8BEC
    STA SndPtr                  ; 8BEF
    INX                         ; 8BF1
    LDA B0CC_9509,X             ; 8BF2
    STA SndPtr+1                ; 8BF5
    LDX SndCurChannel           ; 8BF7
    LDA (SndStreamPtr),Y        ; 8BFA
    AND #$0F                    ; 8BFC
    JMP (SndPtr)                ; 8BFE
B0CC_8C01:
    LDA (SndStreamPtr),Y        ; 8C01
    AND #$F0                    ; 8C03
    CMP #$F0                    ; 8C05
    BNE B0CC_8C17               ; 8C07
    LDA (SndStreamPtr),Y        ; 8C09
    AND #$0F                    ; 8C0B
    CMP #$0B                    ; 8C0D
    BCS B0CC_8C14               ; 8C0F
    JMP SetNoteLengthFromStream ; 8C11
B0CC_8C14:
    JMP RunStreamControl        ; 8C14
B0CC_8C17:
    CMP #$E0                    ; 8C17
    BEQ B0CC_8C5D               ; 8C19
    CMP #$D0                    ; 8C1B
    BEQ B0CC_8C22               ; 8C1D
    JMP SetNoteLengthFromStream ; 8C1F
B0CC_8C22:
    LDA (SndStreamPtr),Y        ; 8C22
    AND #$0F                    ; 8C24
    STA SndChanTempo,X          ; 8C26
    LDA SndChanFlags,X          ; 8C29
    AND #$7F                    ; 8C2C
    STA SndChanFlags,X          ; 8C2E
    INY                         ; 8C31
    JMP B0CC_8C01               ; 8C32
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8C35
    LSR A                       ; 8C37
    LSR A                       ; 8C38
    LSR A                       ; 8C39
    LSR A                       ; 8C3A
    CMP #$0F                    ; 8C3B
    BNE B0CC_8C45               ; 8C3D
    LDA #$0F                    ; 8C3F
    STA SND_CHN                 ; 8C41
    RTS                         ; 8C44
B0CC_8C45:
    CMP #$0C                    ; 8C45
    BNE B0CC_8C4A               ; 8C47
    RTS                         ; 8C49
B0CC_8C4A:
    TAX                         ; 8C4A
    LDA SndChanFlags+3          ; 8C4B
    BMI B0CC_8C88               ; 8C4E
    LDA B0CC_94E3,X             ; 8C50
    LDX SndCurChannel           ; 8C53
; data region $198C56-$198C5C (code): bank 0CC $8C56-$8C5D: reached from the fall-through of LDX $8C53
    CMP #$37                    ; 8C56
    BCS PlayDmcSample           ; 8C58
    JMP PlayDrumSound           ; 8C5A
B0CC_8C5D:
    LDA SndChanFlags,X          ; 8C5D
    ORA #$80                    ; 8C60
    STA SndChanFlags,X          ; 8C62
    LDA (SndStreamPtr),Y        ; 8C65
    AND #$0F                    ; 8C67
    CMP #$04                    ; 8C69
    BNE B0CC_8C76               ; 8C6B
    LDA #$03                    ; 8C6D
    STA SndDrumKitOffset        ; 8C6F
B0CC_8C72:
    INY                         ; 8C72
    JMP B0CC_8C01               ; 8C73
B0CC_8C76:
    CMP #$03                    ; 8C76
    BNE B0CC_8C7F               ; 8C78
    LDA #$0F                    ; 8C7A
    STA SndDrumKitOffset        ; 8C7C
B0CC_8C7F:
    BNE B0CC_8C72               ; 8C7F
    LDA #$1B                    ; 8C81
    STA SndDrumKitOffset        ; 8C83
    BNE B0CC_8C72               ; 8C86
B0CC_8C88:
    TXA                         ; 8C88
    CLC                         ; 8C89
    ADC SndDrumKitOffset        ; 8C8A
    BNE B0CC_8C98               ; 8C8D
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8C8F
    SBC #$35                    ; 8C90
    STA SndCurSound             ; 8C92
    LDA SndCurSound             ; 8C95
B0CC_8C98:
    ASL A                       ; 8C98
    ASL A                       ; 8C99
    TAX                         ; 8C9A
    LDA #$0F                    ; 8C9B
    STA SND_CHN                 ; 8C9D
    LDA B0CC_9737,X             ; 8CA0
    STA DMC_FREQ                ; 8CA3
    LDA B0CC_9738,X             ; 8CA6
    STA DMC_RAW                 ; 8CA9
    LDA B0CC_9739,X             ; 8CAC
    STA DMC_START               ; 8CAF
    LDA B0CC_973A,X             ; 8CB2
    STA DMC_LEN                 ; 8CB5
    LDA #$1F                    ; 8CB8
    STA SND_CHN                 ; 8CBA
    LDX #$03                    ; 8CBD
    RTS                         ; 8CBF
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA (SndStreamPtr),Y        ; 8CC0
    CMP #$E6                    ; 8CC2
    BCS B0CC_8CC9               ; 8CC4
    JMP B0CC_8CDE               ; 8CC6
B0CC_8CC9:
    CMP #$F0                    ; 8CC9
    BCC B0CC_8CDA               ; 8CCB
    AND #$0F                    ; 8CCD
    CMP #$0B                    ; 8CCF
    BCC B0CC_8CD6               ; 8CD1
    JMP RunStreamControl        ; 8CD3
B0CC_8CD6:
    LDA (SndStreamPtr),Y        ; 8CD6
    BNE B0CC_8CDE               ; 8CD8
B0CC_8CDA:
    CPX #$05                    ; 8CDA
    BEQ B0CC_8CDE               ; 8CDC
B0CC_8CDE:
    AND #$F0                    ; 8CDE
    CMP #$00                    ; 8CE0
    BNE B0CC_8D57               ; 8CE2
    LDA (SndStreamPtr),Y        ; 8CE4
    AND #$0F                    ; 8CE6
    BNE B0CC_8CED               ; 8CE8
    JMP B0CC_8D57               ; 8CEA
B0CC_8CED:
    STA SndChanTempo,X          ; 8CED
    LDA SndChanFlags,X          ; 8CF0
    AND #$F9                    ; 8CF3
    STA SndChanFlags,X          ; 8CF5
    INY                         ; 8CF8
    LDA (SndStreamPtr),Y        ; 8CF9
    CPX #$02                    ; 8CFB
    BEQ B0CC_8D45               ; 8CFD
    CPX #$05                    ; 8CFF
    BNE B0CC_8D0B               ; 8D01
    LDA #$30                    ; 8D03
    STA SndChanDuty,X           ; 8D05
    JMP B0CC_8D4F               ; 8D08
B0CC_8D0B:
    STA SndChanDuty,X           ; 8D0B
    INY                         ; 8D0E
    LDA (SndStreamPtr),Y        ; 8D0F
    CMP #$88                    ; 8D11
    BEQ B0CC_8D38               ; 8D13
    LDA SndChanFlags,X          ; 8D15
    ORA #$80                    ; 8D18
    STA SndChanFlags,X          ; 8D1A
    LDA (SndStreamPtr),Y        ; 8D1D
B0CC_8D1F:
    CPX #$04                    ; 8D1F
    BNE B0CC_8D26               ; 8D21
    STA SndSweepCh4             ; 8D23
B0CC_8D26:
    JSR GetChannelRegOffset     ; 8D26
    BCS B0CC_8D31               ; 8D29
    STA SQ1_SWEEP,X             ; 8D2B
    JSR ApuWriteDelay           ; 8D2E
B0CC_8D31:
    LDX SndCurChannel           ; 8D31
    INY                         ; 8D34
B0CC_8D35:
    JMP ParseCommandsFormat1    ; 8D35
B0CC_8D38:
    LDA SndChanFlags,X          ; 8D38
    AND #$7F                    ; 8D3B
    STA SndChanFlags,X          ; 8D3D
    LDA #$7F                    ; 8D40
    JMP B0CC_8D1F               ; 8D42
B0CC_8D45:
    STA TRI_LINEAR              ; 8D45
    JSR ApuWriteDelay           ; 8D48
    INY                         ; 8D4B
    JMP ParseCommandsFormat1    ; 8D4C
B0CC_8D4F:
; data region $198D4F-$198D56 (code): bank 0CC $8D4F-$8D57: reached from the not-taken side of BNE $8D01
    CMP #$00                    ; 8D4F
    BNE B0CC_8D35               ; 8D51
    INY                         ; 8D53
    JMP ParseCommandsFormat1    ; 8D54
B0CC_8D57:
    CPX #$05                    ; 8D57
    BNE B0CC_8D62               ; 8D59
    LDA (SndStreamPtr),Y        ; 8D5B
    CMP #$10                    ; 8D5D
    BNE B0CC_8D62               ; 8D5F
    INY                         ; 8D61
B0CC_8D62:
    LDA SndChanTempo,X          ; 8D62
    STA SndNoteTimer,X          ; 8D65
    LDA (SndStreamPtr),Y        ; 8D68
    CPX #$02                    ; 8D6A
    BEQ B0CC_8D91               ; 8D6C
    LSR A                       ; 8D6E
    LSR A                       ; 8D6F
    LSR A                       ; 8D70
    LSR A                       ; 8D71
    STA SndNoteLevel,X          ; 8D72
    CPX #$05                    ; 8D75
    BEQ B0CC_8D83               ; 8D77
    LDA SndChanDuty,X           ; 8D79
    AND #$10                    ; 8D7C
    BEQ B0CC_8DAD               ; 8D7E
    LDA SndNoteLevel,X          ; 8D80
B0CC_8D83:
    ORA SndChanDuty,X           ; 8D83
B0CC_8D86:
    JSR GetChannelRegOffset     ; 8D86
    BCS B0CC_8D91               ; 8D89
    STA SQ1_VOL,X               ; 8D8B
    JSR ApuWriteDelay           ; 8D8E
B0CC_8D91:
    LDX SndCurChannel           ; 8D91
    LDA (SndStreamPtr),Y        ; 8D94
    AND #$0F                    ; 8D96
    CPX #$05                    ; 8D98
    BEQ B0CC_8DA5               ; 8D9A
    STA SndPeriod+1             ; 8D9C
    LDA (SndStreamPtr),Y        ; 8D9E
    BEQ B0CC_8DA5               ; 8DA0
    INY                         ; 8DA2
    LDA (SndStreamPtr),Y        ; 8DA3
B0CC_8DA5:
    STA SndPeriod               ; 8DA5
    JSR WriteChannelPeriod      ; 8DA7
    JMP SaveChannelStreamPos    ; 8DAA
B0CC_8DAD:
    LDA SndChanDuty,X           ; 8DAD
    JMP B0CC_8D86               ; 8DB0
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA (SndStreamPtr),Y        ; 8DB3
    AND #$0F                    ; 8DB5
    TAX                         ; 8DB7
    INX                         ; 8DB8
    LDA #$00                    ; 8DB9
    STA SndTriangleTick         ; 8DBB
    LDA SndNoteLevel+2          ; 8DBE
    STA SndPtr                  ; 8DC1
    BEQ B0CC_8DDC               ; 8DC3
    CMP #$80                    ; 8DC5
    BCS B0CC_8DF3               ; 8DC7
    INC SndPtr                  ; 8DC9
    LDA SndPtr                  ; 8DCB
B0CC_8DCD:
    DEX                         ; 8DCD
    BEQ B0CC_8DD8               ; 8DCE
    CLC                         ; 8DD0
    ADC SndPtr                  ; 8DD1
    BCS B0CC_8DDC               ; 8DD3
    JMP B0CC_8DCD               ; 8DD5
B0CC_8DD8:
    CMP #$80                    ; 8DD8
    BCC B0CC_8DDE               ; 8DDA
B0CC_8DDC:
    LDA #$90                    ; 8DDC
B0CC_8DDE:
    STA TRI_LINEAR              ; 8DDE
    JSR ApuWriteDelay           ; 8DE1
    STA SndTriLinear            ; 8DE4
    LDX SndCurChannel           ; 8DE7
    LDA SndChanMode,X           ; 8DEA
    BPL B0CC_8DF0               ; 8DED
    RTS                         ; 8DEF
B0CC_8DF0:
    JMP SetNotePeriod           ; 8DF0
B0CC_8DF3:
    SEC                         ; 8DF3
    SBC #$80                    ; 8DF4
    JMP B0CC_8DDE               ; 8DF6
B0CC_8DF9:
    LDA #$01                    ; 8DF9
    STA SndVolEnvDelay,X        ; 8DFB
    LDA SndNoteLevel,X          ; 8DFE
    JSR SetChannelVolume        ; 8E01
    LDA SndVolEnvelope,X        ; 8E04
    AND #$0F                    ; 8E07
    STA SndVolEnvStep,X         ; 8E09
    LDA SndChanFlags,X          ; 8E0C
    AND #$BB                    ; 8E0F
    ORA #$02                    ; 8E11
    STA SndChanFlags,X          ; 8E13
    LDA SndChanMode,X           ; 8E16
    AND #$DF                    ; 8E19
    STA SndChanMode,X           ; 8E1B
    JMP SetNotePeriod           ; 8E1E
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA SndChanMode,X           ; 8E21
    AND #$DF                    ; 8E24
    STA SndChanMode,X           ; 8E26
    LDA SndAltDuty,X            ; 8E29
    LSR A                       ; 8E2C
    BCC B0CC_8E37               ; 8E2D
    LDA SndChanMode,X           ; 8E2F
    ORA #$20                    ; 8E32
    STA SndChanMode,X           ; 8E34
B0CC_8E37:
    RTS                         ; 8E37
B0CC_8E38:
    AND #$7F                    ; 8E38
    STA SndScratch              ; 8E3A
    TXA                         ; 8E3C
    SEC                         ; 8E3D
    SBC SndScratch              ; 8E3E
    BCS B0CC_8EAA               ; 8E40
    SEC                         ; 8E42
    SBC #$E8                    ; 8E43
    TAX                         ; 8E45
    LDA B0CC_9511,X             ; 8E46
    STA SndPeriod               ; 8E49
    INX                         ; 8E4B
    LDA B0CC_9511,X             ; 8E4C
    STA SndPeriod+1             ; 8E4F
    JMP B0CC_8EB6               ; 8E51
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromStream ; 8E54
    CPX #$02                    ; 8E57
    BNE B0CC_8E5E               ; 8E59
    JMP StartTriangleNote       ; 8E5B
B0CC_8E5E:
    JSR SetAltDutyFlagFromBit0  ; 8E5E
    LDA SndVolEnvelope,X        ; 8E61
    BMI B0CC_8DF9               ; 8E64
    LDA #$00                    ; 8E66
    STA SndVolumeDrop,X         ; 8E68
    STA SndVolEnvStep,X         ; 8E6B
    STA SndVolEnvLoopStep,X     ; 8E6E
    STA SndVolEnvLoopCount,X    ; 8E71
    STA SndVolEnvDelay,X        ; 8E74
    INC SndVolEnvDelay,X        ; 8E77
    STY SndScratch              ; 8E7A
    JSR StepVolumeEnvelope      ; 8E7C
    LDY SndScratch              ; 8E7F
    LDA SndChanFlags,X          ; 8E81
    AND #$B9                    ; 8E84
    STA SndChanFlags,X          ; 8E86
    LDA SndChanMode,X           ; 8E89
    AND #$DF                    ; 8E8C
    STA SndChanMode,X           ; 8E8E
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
    LDA (SndStreamPtr),Y        ; 8E91
    AND #$F0                    ; 8E93
    LSR A                       ; 8E95
    LSR A                       ; 8E96
    LSR A                       ; 8E97
    TAX                         ; 8E98
    TYA                         ; 8E99
    PHA                         ; 8E9A
    LDY SndCurChannel           ; 8E9B
    LDA SndTranspose,Y          ; 8E9E
    BEQ B0CC_8EAB               ; 8EA1
    BMI B0CC_8E38               ; 8EA3
    TXA                         ; 8EA5
    CLC                         ; 8EA6
    ADC SndTranspose,Y          ; 8EA7
B0CC_8EAA:
    TAX                         ; 8EAA
B0CC_8EAB:
    LDA B0CC_9529,X             ; 8EAB
    STA SndPeriod               ; 8EAE
    INX                         ; 8EB0
    LDA B0CC_9529,X             ; 8EB1
    STA SndPeriod+1             ; 8EB4
B0CC_8EB6:
    PLA                         ; 8EB6
    TAY                         ; 8EB7
    LDX SndCurChannel           ; 8EB8
    LDA SndOctave,X             ; 8EBB
    TAX                         ; 8EBE
B0CC_8EBF:
    CPX #$05                    ; 8EBF
    BEQ B0CC_8ECA               ; 8EC1
    LSR SndPeriod+1             ; 8EC3
    ROR SndPeriod               ; 8EC5
    INX                         ; 8EC7
    BNE B0CC_8EBF               ; 8EC8
B0CC_8ECA:
    LDX SndCurChannel           ; 8ECA
    LDA SndPeriod               ; 8ECD
    STA SndNotePeriodLo,X       ; 8ECF
    LDA SndPeriod+1             ; 8ED2
    STA SndNotePeriodHi,X       ; 8ED4
    CPX #$02                    ; 8ED7
    BEQ B0CC_8EF6               ; 8ED9
    LDA SndEchoMode,X           ; 8EDB
    BMI B0CC_8EE3               ; 8EDE
    JSR StorePeriodHistory      ; 8EE0
B0CC_8EE3:
    LDA SndChanMode,X           ; 8EE3
    AND #$10                    ; 8EE6
    BEQ B0CC_8EF6               ; 8EE8
    LDA SndPitchEnvDelaySet,X   ; 8EEA
    BNE B0CC_8EF6               ; 8EED
    TYA                         ; 8EEF
    PHA                         ; 8EF0
    JSR StepPitchEnvelope       ; 8EF1
    PLA                         ; 8EF4
    TAY                         ; 8EF5
B0CC_8EF6:
    JSR WriteChannelPeriod      ; 8EF6
    JMP SaveChannelStreamPos    ; 8EF9
WriteChannelPeriod:
; sound driver: ApplyPeriodOffset, then the period to the channel's APU timer registers (the high byte only when it changed)
    CPX #$05                    ; 8EFC
    BEQ ForceWriteChannelPeriod ; 8EFE
    JSR ApplyPeriodOffset       ; 8F00
    CPX #$02                    ; 8F03
    BEQ ForceWriteChannelPeriod ; 8F05
    LDA SndChanMode,X           ; 8F07
    AND #$10                    ; 8F0A
    BEQ B0CC_8F16               ; 8F0C
    LDA SndPitchEnvDelay,X      ; 8F0E
    CMP #$FF                    ; 8F11
    BNE B0CC_8F16               ; 8F13
    RTS                         ; 8F15
B0CC_8F16:
    LDA SndPeriod+1             ; 8F16
    CMP SndPeriodHiLast,X       ; 8F18
    BNE B0CC_8F2F               ; 8F1B
    LDA SndChanFlags,X          ; 8F1D
    AND #$81                    ; 8F20
    CMP #$81                    ; 8F22
    BEQ ForceWriteChannelPeriod ; 8F24
    LDA SndChanDuty,X           ; 8F26
    AND #$10                    ; 8F29
    BNE B0CC_8F3F               ; 8F2B
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA SndPeriod+1             ; 8F2D
B0CC_8F2F:
    STA SndPeriodHiLast,X       ; 8F2F
    ORA #$08                    ; 8F32
    JSR GetChannelRegOffset     ; 8F34
    BCS B0CC_8F3F               ; 8F37
    STA SQ1_HI,X                ; 8F39
    JSR ApuWriteDelay           ; 8F3C
B0CC_8F3F:
    LDA SndPeriod               ; 8F3F
    LDX SndCurChannel           ; 8F41
    CPX #$02                    ; 8F44
    BCS B0CC_8F4B               ; 8F46
    STA SndPeriodLoLast,X       ; 8F48
B0CC_8F4B:
    JSR GetChannelRegOffset     ; 8F4B
    BCS B0CC_8F56               ; 8F4E
    STA SQ1_LO,X                ; 8F50
    JSR ApuWriteDelay           ; 8F53
B0CC_8F56:
    LDX SndCurChannel           ; 8F56
    RTS                         ; 8F59
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY SndPtr                  ; 8F5A
    LDA SndPeriodHistIndex,X    ; 8F5C
    CPX #$01                    ; 8F5F
    BNE B0CC_8F65               ; 8F61
    ORA #$04                    ; 8F63
B0CC_8F65:
    TAY                         ; 8F65
    LDA SndPeriod+1             ; 8F66
    STA SndPeriodHistHi,Y       ; 8F68
    LDA SndPeriod               ; 8F6B
    STA SndPeriodHistLo,Y       ; 8F6D
    LDA SndEchoMode,X           ; 8F70
    AND #$40                    ; 8F73
    BEQ B0CC_8F92               ; 8F75
    LDA SndEchoMode,X           ; 8F77
    AND #$BF                    ; 8F7A
    STA SndEchoMode,X           ; 8F7C
    LDA #$03                    ; 8F7F
    STA SndScratch              ; 8F81
B0CC_8F83:
    INY                         ; 8F83
    LDA SndPeriod+1             ; 8F84
    STA SndPeriodHistHi,Y       ; 8F86
    LDA SndPeriod               ; 8F89
    STA SndPeriodHistLo,Y       ; 8F8B
    DEC SndScratch              ; 8F8E
    BNE B0CC_8F83               ; 8F90
B0CC_8F92:
    LDY SndPtr                  ; 8F92
    INC SndPeriodHistIndex,X    ; 8F94
    LDA SndPeriodHistIndex,X    ; 8F97
    AND #$03                    ; 8F9A
    STA SndPeriodHistIndex,X    ; 8F9C
    RTS                         ; 8F9F
ApplyPeriodOffset:
; sound driver: adds (offset bit 7 set) or subtracts the channel's fine-tune offset to/from the period temp
    LDA SndPeriodOffset,X       ; 8FA0
    STA SndPtr                  ; 8FA3
    BEQ B0CC_8FB8               ; 8FA5
    BPL B0CC_8FB9               ; 8FA7
    AND #$7F                    ; 8FA9
    STA SndPtr                  ; 8FAB
    LDA SndPeriod               ; 8FAD
    CLC                         ; 8FAF
    ADC SndPtr                  ; 8FB0
    STA SndPeriod               ; 8FB2
    BCC B0CC_8FB8               ; 8FB4
    INC SndPeriod+1             ; 8FB6
B0CC_8FB8:
    RTS                         ; 8FB8
B0CC_8FB9:
    LDA SndPeriod               ; 8FB9
    SEC                         ; 8FBB
    SBC SndPtr                  ; 8FBC
    STA SndPeriod               ; 8FBE
    BCS B0CC_8FC4               ; 8FC0
    DEC SndPeriod+1             ; 8FC2
B0CC_8FC4:
    RTS                         ; 8FC4
B0CC_8FC5:
    JSR SaveChannelStreamPos    ; 8FC5
    DEY                         ; 8FC8
    JMP PlayDrumNote            ; 8FC9
SetNoteLengthFromStream:
; low nibble of the stream byte times $050D,X -> note length $0501,X
    LDA (SndStreamPtr),Y        ; 8FCC
    AND #$0F                    ; 8FCE
SetNoteLength:
; sound driver: note timer = base length times A (A = 0: once); resets the pitch envelope; squares also get the release point (ScaleNoteLength)
    STA SndPtr                  ; 8FD0
    BEQ B0CC_8FE1               ; 8FD2
    LDA SndChanTempo,X          ; 8FD4
B0CC_8FD7:
    CLC                         ; 8FD7
    ADC SndChanTempo,X          ; 8FD8
    DEC SndPtr                  ; 8FDB
    BNE B0CC_8FD7               ; 8FDD
    BEQ B0CC_8FE4               ; 8FDF
B0CC_8FE1:
    LDA SndChanTempo,X          ; 8FE1
B0CC_8FE4:
    STA SndNoteTimer,X          ; 8FE4
    CPX #$02                    ; 8FE7
    BCS B0CC_9006               ; 8FE9
    LDA SndChanMode,X           ; 8FEB
    AND #$10                    ; 8FEE
    BEQ B0CC_9006               ; 8FF0
    LDA SndPitchEnvDelaySet,X   ; 8FF2
    STA SndPitchEnvDelay,X      ; 8FF5
    INC SndPitchEnvDelay,X      ; 8FF8
    LDA #$00                    ; 8FFB
    STA SndPitchEnvStep,X       ; 8FFD
    STA SndPitchEnvLoopCount,X  ; 9000
    STA SndPitchEnvLoopStep,X   ; 9003
B0CC_9006:
    CPX #$02                    ; 9006
    BEQ B0CC_901C               ; 9008
    CPX #$03                    ; 900A
    BEQ B0CC_8FC5               ; 900C
    LDA SndReleaseFraction,X    ; 900E
    JSR ScaleNoteLength         ; 9011
    STA SndReleaseTime,X        ; 9014
    LDA #$01                    ; 9017
    STA SndFadeTimer,X          ; 9019
B0CC_901C:
    RTS                         ; 901C
ScaleNoteLength:
; sound driver: (note timer * (A & $0F)) / 16 -> A
    AND #$0F                    ; 901D
    STA SndPtr                  ; 901F
    LDA #$00                    ; 9021
    STA SndScratch              ; 9023
    STA SndScratch+1            ; 9025
B0CC_9027:
    DEC SndPtr                  ; 9027
    BMI B0CC_9039               ; 9029
    CLC                         ; 902B
    LDA SndNoteTimer,X          ; 902C
    ADC SndScratch              ; 902F
    STA SndScratch              ; 9031
    BCC B0CC_9027               ; 9033
    INC SndScratch+1            ; 9035
    BNE B0CC_9027               ; 9037
B0CC_9039:
    ASL A                       ; 9039
    ROL SndScratch+1            ; 903A
    ASL A                       ; 903C
    ROL SndScratch+1            ; 903D
    ASL A                       ; 903F
    ROL SndScratch+1            ; 9040
    ASL A                       ; 9042
    ROL SndScratch+1            ; 9043
    LDA SndScratch+1            ; 9045
    RTS                         ; 9047
GetChannelRegOffset:
; X = channel -> APU register offset from a table; carry set for channel 0 while $050B is busy
    PHA                         ; 9048
    CPX #$00                    ; 9049
    BEQ B0CC_9054               ; 904B
B0CC_904D:
    CLC                         ; 904D
B0CC_904E:
    LDA B0CC_94EF,X             ; 904E
    TAX                         ; 9051
    PLA                         ; 9052
    RTS                         ; 9053
B0CC_9054:
    LDA SndChanSound+4          ; 9054
    BEQ B0CC_904D               ; 9057
    SEC                         ; 9059
    BNE B0CC_904E               ; 905A
B0CC_905C:
    JSR SetNoteLength           ; 905C
    LDA #$00                    ; 905F
    CPX #$02                    ; 9061
    BNE B0CC_906B               ; 9063
    JSR SilenceTriangle         ; 9065
    JMP B0CC_9078               ; 9068
B0CC_906B:
    LDA #$30                    ; 906B
    JSR GetChannelRegOffset     ; 906D
    BCS B0CC_9078               ; 9070
    STA SQ1_VOL,X               ; 9072
    JSR ApuWriteDelay           ; 9075
B0CC_9078:
    LDX SndCurChannel           ; 9078
    LDA SndChanFlags,X          ; 907B
    ORA #$40                    ; 907E
    STA SndChanFlags,X          ; 9080
    JMP SaveChannelStreamPos    ; 9083
B0CC_9086:
    STA SndChanTempo,X          ; 9086
    INY                         ; 9089
    LDA (SndStreamPtr),Y        ; 908A
    CPX #$02                    ; 908C
    BEQ B0CC_90E5               ; 908E
    AND #$F0                    ; 9090
    STA SndChanDuty,X           ; 9092
    LDA (SndStreamPtr),Y        ; 9095
    AND #$0F                    ; 9097
    STA SndNoteLevel,X          ; 9099
    INY                         ; 909C
    LDA (SndStreamPtr),Y        ; 909D
    AND #$40                    ; 909F
    BNE B0CC_90A8               ; 90A1
    LDA (SndStreamPtr),Y        ; 90A3
    JMP B0CC_90B4               ; 90A5
B0CC_90A8:
    LDA SndChanMode,X           ; 90A8
    ORA #$80                    ; 90AB
    STA SndChanMode,X           ; 90AD
    LDA (SndStreamPtr),Y        ; 90B0
    AND #$BF                    ; 90B2
B0CC_90B4:
    STA SndVolEnvelope,X        ; 90B4
    BPL B0CC_90BD               ; 90B7
    LDA #$00                    ; 90B9
    BEQ B0CC_90C0               ; 90BB
B0CC_90BD:
    LDA SndNoteLevel,X          ; 90BD
B0CC_90C0:
    STA SndVolumeLimit,X        ; 90C0
    INY                         ; 90C3
B0CC_90C4:
    LDA (SndStreamPtr),Y        ; 90C4
    AND #$0F                    ; 90C6
    STA SndReleaseFraction,X    ; 90C8
    LDA (SndStreamPtr),Y        ; 90CB
    LSR A                       ; 90CD
    LSR A                       ; 90CE
    LSR A                       ; 90CF
    LSR A                       ; 90D0
    STA SndFadeRate,X           ; 90D1
    LDA SndFadeRate,X           ; 90D4
    BNE B0CC_90DE               ; 90D7
    LDA #$01                    ; 90D9
    STA SndFadeRate,X           ; 90DB
B0CC_90DE:
    STA SndFadeTimer,X          ; 90DE
    INY                         ; 90E1
    JMP ParseCommandsFormat0    ; 90E2
B0CC_90E5:
    STA SndNoteLevel+2          ; 90E5
    INY                         ; 90E8
    JMP ParseCommandsFormat0    ; 90E9
B0CC_90EC:
    STA SndPtr                  ; 90EC
    LDA SndChanMode,X           ; 90EE
    AND #$7F                    ; 90F1
    STA SndChanMode,X           ; 90F3
    LDA SndPtr                  ; 90F6
    CMP #$06                    ; 90F8
    BCS B0CC_9103               ; 90FA
    STA SndOctave,X             ; 90FC
    INY                         ; 90FF
    JMP ParseCommandsFormat0    ; 9100
B0CC_9103:
    AND #$0F                    ; 9103
    SEC                         ; 9105
    SBC #$06                    ; 9106
    ASL A                       ; 9108
    TAX                         ; 9109
    LDA B0CC_911B,X             ; 910A
    STA SndPtr                  ; 910D
    INX                         ; 910F
    LDA B0CC_911B,X             ; 9110
    STA SndPtr+1                ; 9113
    LDX SndCurChannel           ; 9115
    JMP (SndPtr)                ; 9118
B0CC_911B:
; data region $19911B-$19912E (table): bank 0CC: sound driver command handler table at $911B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9103 subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B0CC_912F             ; 911B
    .addr B0CC_9146             ; 911D
    .addr B0CC_9158             ; 911F
    .addr B0CC_915C             ; 9121
    .addr B0CC_918E             ; 9123
    .addr B0CC_91A1             ; 9125
    .addr B0CC_91F1             ; 9127
    .addr B0CC_9221             ; 9129
    .addr B0CC_922E             ; 912B
    .addr B0CC_9221             ; 912D
B0CC_912F:
; data region $19912F-$19915B (code): bank 0CC $912F-$915C: entries 0, 1, 2 of sound driver command handler table at $911B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9103 subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 912F
    LDA (SndStreamPtr),Y        ; 9130
    STA SndChanTempo,X          ; 9132
    LDA SndChanMode,X           ; 9135
    BPL B0CC_9142               ; 9138
    LDA SndChanTempo,X          ; 913A
    AND #$0F                    ; 913D
    STA SndChanTempo,X          ; 913F
B0CC_9142:
    INY                         ; 9142
    JMP ParseCommandsFormat0    ; 9143
B0CC_9146:
    INY                         ; 9146
    LDA (SndStreamPtr),Y        ; 9147
    STA SndVolEnvelope,X        ; 9149
    LDA SndChanMode,X           ; 914C
    AND #$7F                    ; 914F
    STA SndChanMode,X           ; 9151
    INY                         ; 9154
    JMP ParseCommandsFormat0    ; 9155
B0CC_9158:
    INY                         ; 9158
    JMP B0CC_90C4               ; 9159
B0CC_915C:
    INY                         ; 915C
    LDA (SndStreamPtr),Y        ; 915D
    BEQ B0CC_9176               ; 915F
    AND #$0F                    ; 9161
    BEQ B0CC_9186               ; 9163
    LDA (SndStreamPtr),Y        ; 9165
    STA SndAltDuty,X            ; 9167
    LDA SndChanMode,X           ; 916A
    ORA #$20                    ; 916D
    STA SndChanMode,X           ; 916F
B0CC_9172:
    INY                         ; 9172
    JMP ParseCommandsFormat0    ; 9173
B0CC_9176:
    LDA SndChanMode,X           ; 9176
    AND #$DF                    ; 9179
    STA SndChanMode,X           ; 917B
    LDA #$00                    ; 917E
    STA SndAltDuty,X            ; 9180
    JMP B0CC_9172               ; 9183
B0CC_9186:
    LDA (SndStreamPtr),Y        ; 9186
    STA SndChanDuty,X           ; 9188
    JMP B0CC_9172               ; 918B
B0CC_918E:
    INY                         ; 918E
    LDA (SndStreamPtr),Y        ; 918F
    BMI B0CC_919B               ; 9191
    ASL A                       ; 9193
B0CC_9194:
    STA SndTranspose,X          ; 9194
    INY                         ; 9197
    JMP ParseCommandsFormat0    ; 9198
B0CC_919B:
    ASL A                       ; 919B
    ORA #$80                    ; 919C
    JMP B0CC_9194               ; 919E
B0CC_91A1:
; data region $1991A1-$19923C (code): bank 0CC $91A1-$923D: entries 5, 6, 8 of sound driver command handler table at $911B: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $9103 subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 91A1
    LDA (SndStreamPtr),Y        ; 91A2
    BEQ B0CC_91E5               ; 91A4
    SEC                         ; 91A6
    SBC #$50                    ; 91A7
    STA SndPitchEnvelope,X      ; 91A9
    LDA SndChanMode,X           ; 91AC
    ORA #$10                    ; 91AF
    STA SndChanMode,X           ; 91B1
    INY                         ; 91B4
    LDA (SndStreamPtr),Y        ; 91B5
    AND #$F0                    ; 91B7
    LSR A                       ; 91B9
    LSR A                       ; 91BA
    LSR A                       ; 91BB
    LSR A                       ; 91BC
    CMP #$00                    ; 91BD
    BEQ B0CC_91D7               ; 91BF
    STA SndPtr                  ; 91C1
    DEC SndPtr                  ; 91C3
    BEQ B0CC_91D4               ; 91C5
    LDA SndChanTempo,X          ; 91C7
    CLC                         ; 91CA
B0CC_91CB:
    ADC SndChanTempo,X          ; 91CB
    DEC SndPtr                  ; 91CE
    BNE B0CC_91CB               ; 91D0
    BEQ B0CC_91D7               ; 91D2
B0CC_91D4:
    LDA SndChanTempo,X          ; 91D4
B0CC_91D7:
    STA SndPitchEnvDelaySet,X   ; 91D7
    LDA (SndStreamPtr),Y        ; 91DA
    AND #$0F                    ; 91DC
    STA SndPitchEnvScale,X      ; 91DE
    INY                         ; 91E1
    JMP ParseCommandsFormat0    ; 91E2
B0CC_91E5:
    LDA SndChanMode,X           ; 91E5
    AND #$EF                    ; 91E8
    STA SndChanMode,X           ; 91EA
    INY                         ; 91ED
    JMP ParseCommandsFormat0    ; 91EE
B0CC_91F1:
    INY                         ; 91F1
    LDA SndChanMode,X           ; 91F2
    BPL B0CC_91FF               ; 91F5
    LDA (SndStreamPtr),Y        ; 91F7
    AND #$0F                    ; 91F9
    BEQ B0CC_921A               ; 91FB
    BNE B0CC_9203               ; 91FD
B0CC_91FF:
    LDA (SndStreamPtr),Y        ; 91FF
    BEQ B0CC_921A               ; 9201
B0CC_9203:
    CMP #$04                    ; 9203
    BCC B0CC_920C               ; 9205
    SEC                         ; 9207
    SBC #$03                    ; 9208
    ORA #$10                    ; 920A
B0CC_920C:
    ORA #$40                    ; 920C
    STA SndEchoMode,X           ; 920E
    LDA #$00                    ; 9211
    STA SndPeriodHistIndex,X    ; 9213
B0CC_9216:
    INY                         ; 9216
    JMP ParseCommandsFormat0    ; 9217
B0CC_921A:
    LDA #$80                    ; 921A
    STA SndEchoMode,X           ; 921C
    BNE B0CC_9216               ; 921F
B0CC_9221:
    INY                         ; 9221
    LDA (SndStreamPtr),Y        ; 9222
    STA SndPeriodOffset,X       ; 9224
    LDA SndChanFlags,X          ; 9227
    INY                         ; 922A
    JMP ParseCommandsFormat0    ; 922B
B0CC_922E:
    INY                         ; 922E
    LDA (SndStreamPtr),Y        ; 922F
    STA SndFrameDivider         ; 9231
    LDA #$00                    ; 9234
    STA SndFrameDivCount        ; 9236
    INY                         ; 9239
    JMP ParseCommandsFormat0    ; 923A
B0CC_923D:
    LDA SndLoopStartLo,X        ; 923D
    STA SndStreamLo,X           ; 9240
    LDA SndLoopStartHi,X        ; 9243
    STA SndStreamHi,X           ; 9246
    JMP B0CC_927F               ; 9249
B0CC_924C:
    INY                         ; 924C
    LDA (SndStreamPtr),Y        ; 924D
    CMP #$FF                    ; 924F
    BNE B0CC_9275               ; 9251
    INY                         ; 9253
    LDA (SndStreamPtr),Y        ; 9254
    STA SndStreamLo,X           ; 9256
    STA SndPtr                  ; 9259
    INY                         ; 925B
    LDA (SndStreamPtr),Y        ; 925C
    STA SndStreamHi,X           ; 925E
    STA SndStreamPtr+1          ; 9261
    LDA SndPtr                  ; 9263
    STA SndStreamPtr            ; 9265
    LDY #$00                    ; 9267
B0CC_9269:
    LDA SndChanFlags,X          ; 9269
    LSR A                       ; 926C
    BCS B0CC_9272               ; 926D
    JMP ParseCommandsFormat0    ; 926F
B0CC_9272:
    JMP ParseCommandsFormat1    ; 9272
B0CC_9275:
    INC SndLoopCount,X          ; 9275
    CMP SndLoopCount,X          ; 9278
    BEQ B0CC_928D               ; 927B
    BCS B0CC_923D               ; 927D
B0CC_927F:
    LDY #$00                    ; 927F
    LDA SndStreamLo,X           ; 9281
    STA SndStreamPtr            ; 9284
    LDA SndStreamHi,X           ; 9286
    STA SndStreamPtr+1          ; 9289
    BNE B0CC_9269               ; 928B
B0CC_928D:
    LDA #$00                    ; 928D
    STA SndLoopCount,X          ; 928F
    LDA SndChanFlags,X          ; 9292
    AND #$F7                    ; 9295
    STA SndChanFlags,X          ; 9297
    INY                         ; 929A
    TYA                         ; 929B
    CLC                         ; 929C
    ADC SndStreamPtr            ; 929D
    STA SndStreamPtr            ; 929F
    LDA #$00                    ; 92A1
    TAY                         ; 92A3
    ADC SndStreamPtr+1          ; 92A4
    STA SndStreamPtr+1          ; 92A6
    LDA SndChanFlags,X          ; 92A8
    LSR A                       ; 92AB
    BCS B0CC_92B1               ; 92AC
    JMP ParseCommandsFormat0    ; 92AE
B0CC_92B1:
    LDA SndChanFlags,X          ; 92B1
    AND #$FB                    ; 92B4
    STA SndChanFlags,X          ; 92B6
    JMP ParseCommandsFormat1    ; 92B9
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump ($FF + address), $xF end (EndChannelTrack); lower ones set the attenuation
    CMP #$0E                    ; 92BC
    BEQ B0CC_924C               ; 92BE
    BCC B0CC_92C5               ; 92C0
    JMP EndChannelTrack         ; 92C2
B0CC_92C5:
    CMP #$0D                    ; 92C5
    BEQ B0CC_9302               ; 92C7
    CMP #$0C                    ; 92C9
    BEQ B0CC_92F6               ; 92CB
    CMP #$0B                    ; 92CD
    BEQ B0CC_92DC               ; 92CF
    LDA (SndStreamPtr),Y        ; 92D1
    AND #$0F                    ; 92D3
    STA SndVolumeLimit,X        ; 92D5
    INY                         ; 92D8
    JMP ParseCommandsFormat0    ; 92D9
B0CC_92DC:
    INY                         ; 92DC
    TYA                         ; 92DD
    CLC                         ; 92DE
    ADC SndStreamPtr            ; 92DF
    STA SndLoopStartLo,X        ; 92E1
    LDA #$00                    ; 92E4
    ADC SndStreamPtr+1          ; 92E6
    STA SndLoopStartHi,X        ; 92E8
    LDA SndChanFlags,X          ; 92EB
    ORA #$08                    ; 92EE
    STA SndChanFlags,X          ; 92F0
    JMP RunSoundStream          ; 92F3
B0CC_92F6:
    INY                         ; 92F6
    LDA SndChanFlags,X          ; 92F7
    AND #$DF                    ; 92FA
    STA SndChanFlags,X          ; 92FC
    JMP RunSoundStream          ; 92FF
B0CC_9302:
    LDA SndChanFlags,X          ; 9302
    AND #$20                    ; 9305
    BEQ B0CC_930C               ; 9307
    JMP B0CC_932A               ; 9309
B0CC_930C:
    JSR ReadChannelStreamPtr    ; 930C
    INY                         ; 930F
    TYA                         ; 9310
    CLC                         ; 9311
    ADC SndStreamPtr            ; 9312
    STA SndReturnLo,X           ; 9314
    LDA #$00                    ; 9317
    TAY                         ; 9319
    ADC SndStreamPtr+1          ; 931A
    STA SndReturnHi,X           ; 931C
    LDA SndChanFlags,X          ; 931F
    ORA #$20                    ; 9322
    STA SndChanFlags,X          ; 9324
    JMP B0CC_927F               ; 9327
B0CC_932A:
    LDA SndReturnLo,X           ; 932A
    STA SndStreamPtr            ; 932D
    LDA SndReturnHi,X           ; 932F
    STA SndStreamPtr+1          ; 9332
    LDA SndChanFlags,X          ; 9334
    AND #$DF                    ; 9337
    STA SndChanFlags,X          ; 9339
    LDY #$00                    ; 933C
    JMP RunSoundStream          ; 933E
EndChannelTrack:
; sound driver: clears the channel's sound number and jumps to its end routine from a per-channel table
    LDA SndChanSound,X          ; 9341
    STA SndScratch              ; 9344
    LDA #$00                    ; 9346
    STA SndChanSound,X          ; 9348
    TXA                         ; 934B
    ASL A                       ; 934C
    TAX                         ; 934D
    LDA B0CC_94FD,X             ; 934E
    STA SndPtr                  ; 9351
    INX                         ; 9353
    LDA B0CC_94FD,X             ; 9354
    STA SndPtr+1                ; 9357
    LDX SndCurChannel           ; 9359
    JMP (SndPtr)                ; 935C
B0CC_935F:
    LDA #$30                    ; 935F
    JSR GetChannelRegOffset     ; 9361
    BCS B0CC_936C               ; 9364
    STA SQ1_VOL,X               ; 9366
    JSR ApuWriteDelay           ; 9369
B0CC_936C:
    LDX SndCurChannel           ; 936C
    RTS                         ; 936F
SilenceTriangle:
; $4015 = $0B, triangle linear 0, $4015 = $0F
    LDA #$0B                    ; 9370
    STA SND_CHN                 ; 9372
    LDA #$00                    ; 9375
    STA TRI_LINEAR              ; 9377
    LDA #$0F                    ; 937A
    STA SND_CHN                 ; 937C
    RTS                         ; 937F
B0CC_9380:
    LDX SndCurRegOffset         ; 9380
    LDA #$30                    ; 9383
    STA SQ1_VOL,X               ; 9385
    JSR ApuWriteDelay           ; 9388
    LDA #$7F                    ; 938B
    STA SQ1_SWEEP,X             ; 938D
    JSR ApuWriteDelay           ; 9390
    LDA SndChanFlags+4          ; 9393
    AND #$F9                    ; 9396
    STA SndChanFlags+4          ; 9398
    STX SndStoppedReg           ; 939B
    LDA SndChanSound,X          ; 939E
    BEQ B0CC_93A9               ; 93A1
    LDY SndCurRegOffset         ; 93A3
    JSR RestoreMusicChannel     ; 93A6
B0CC_93A9:
    LDX SndCurChannel           ; 93A9
    RTS                         ; 93AC
B0CC_93AD:
; data region $1993AD-$1993AD (code): bank 0CC $93AD: first byte (LDA opcode) of the noise channel's end routine (LDA #$30 / STA $400C / JSR $93D3 / RTS): entry 3 (word $93AD at $9503) of the per-channel end-routine table $94FD, which the end-of-sound code reads at $934E/$9354 with X = channel * 2 (TXA / ASL A / TAX at $934B) and enters with JMP ($00F2) at $935C when the sound on channel 3 (noise) ends; the read flag in the log is only the discarded read after the RTS at $93AC; the rest is noted at $93AE
    LDA #$30                    ; 93AD
    STA NOISE_VOL               ; 93AF
    JSR ApuWriteDelay           ; 93B2
    RTS                         ; 93B5
SaveChannelStreamPos:
; ($F0)+Y+1 -> stream pointer $0525/$052B,X
    INY                         ; 93B6
    TYA                         ; 93B7
    CLC                         ; 93B8
    ADC SndStreamPtr            ; 93B9
    STA SndStreamLo,X           ; 93BB
    LDA #$00                    ; 93BE
    ADC SndStreamPtr+1          ; 93C0
    STA SndStreamHi,X           ; 93C2
    RTS                         ; 93C5
ReadChannelStreamPtr:
; next two stream bytes -> stream pointer $0525/$052B,X
    INY                         ; 93C6
    LDA (SndStreamPtr),Y        ; 93C7
    STA SndStreamLo,X           ; 93C9
    INY                         ; 93CC
    LDA (SndStreamPtr),Y        ; 93CD
    STA SndStreamHi,X           ; 93CF
    RTS                         ; 93D2
ApuWriteDelay:
; ten NOPs and RTS, called after every APU register write
    NOP                         ; 93D3
    NOP                         ; 93D4
    NOP                         ; 93D5
    NOP                         ; 93D6
    NOP                         ; 93D7
    NOP                         ; 93D8
    NOP                         ; 93D9
    NOP                         ; 93DA
    NOP                         ; 93DB
    NOP                         ; 93DC
    RTS                         ; 93DD
UpdateSound:
; sound request $05CD: $FF none, $FE stop all channels, else StartRequestedSound; then UpdateSoundChannels
    JSR UpdatePowerControls     ; 93DE
    LDA SndRequest              ; 93E1
    CMP #$FF                    ; 93E4
    BEQ B0CC_93F4               ; 93E6
    CMP #$FE                    ; 93E8
    BEQ B0CC_93F8               ; 93EA
    JSR StartRequestedSound     ; 93EC
    LDA #$FF                    ; 93EF
    STA SndRequest              ; 93F1
B0CC_93F4:
    JSR UpdateSoundChannels     ; 93F4
    RTS                         ; 93F7
B0CC_93F8:
    LDA #$00                    ; 93F8
    STA SndChanSound            ; 93FA
    STA SndChanSound+1          ; 93FD
    STA SndChanSound+2          ; 9400
; data region $199403-$199404 (code): bank 0CC $9403-$9404: STA $050A on the stop-all path (request $FE: BEQ $93F8 at $93EA), the fall-through of STA SndChanSound+2 at $9400
    STA SndChanSound+3          ; 9403
    .byte $8D,$0B,$05
; data region $199409-$199417 (code): bank 0CC $9409-$9417: rest of the stop-all path (request $FE, BEQ $93F8 at $93EA): STA $050C / JSR $873B / JSR UpdateSoundChannels / LDA #$FF / STA SndRequest / RTS; the driver run with request $FE executes it
    STA SndChanSound+5          ; 9409
    JSR SilenceApu              ; 940C
    JSR UpdateSoundChannels     ; 940F
    LDA #$FF                    ; 9412
    STA SndRequest              ; 9414
    RTS                         ; 9417
StartRequestedSound:
; StartSound with the table entry for request $05CD
    LDY SndRequest              ; 9418
    LDA B0CC_97C4,Y             ; 941B
    JSR StartSound              ; 941E
    RTS                         ; 9421
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $199422-$199422 (code): bank 0CC $9422: first byte (STA opcode) of the drum-sound routine at $9422 (STA $05CB / LDA #$3D / JSR $9434 / LDA $05CB / JSR $876D / TAY / LDA #$07 / RTS), the target of JMP $9422 at $8C5A in the noise-channel note routine: taken for a drum-table value below $37 (CMP #$37 / BCS at $8C56), i.e. table entries 0-4 ($01-$05); the read flag in the log is only the discarded read after the RTS at $9421; the rest is noted at $9423
    STA SndPeriodHistHi+2       ; 9422
    LDA #$3D                    ; 9425
    JSR SelectSoundStubY        ; 9427
    LDA SndPeriodHistHi+2       ; 942A
    JSR StartSound              ; 942D
    TAY                         ; 9430
    LDA #$07                    ; 9431
    RTS                         ; 9433
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 9434
    CMP #$32                    ; 9436
    BEQ B0CC_9440               ; 9438
    CMP #$36                    ; 943A
    BEQ B0CC_9440               ; 943C
    LDY #$3D                    ; 943E
B0CC_9440:
    LDA #$07                    ; 9440
    RTS                         ; 9442
UpdatePowerControls:
; sound driver: CheckPowerSwitch, then the idle power-off counter
    JSR CheckPowerSwitch        ; 9443
    JSR UpdateIdleTimer         ; 9446
    RTS                         ; 9449
CheckPowerSwitch:
; sound driver: on a change of $412C bit 7, a short press jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 944A
    EOR VT_412C                 ; 944D
    AND #$80                    ; 9450
    BEQ B0CC_9488               ; 9452
    LDA VT_412C                 ; 9454
    AND #$80                    ; 9457
    STA PowerSwitchState        ; 9459
    LDA PowerSwitchState        ; 945C
    AND #$80                    ; 945F
    BNE B0CC_9482               ; 9461
    LDA PowerPressTime          ; 9463
    CMP PowerShortPress         ; 9466
    BCS B0CC_946E               ; 9469
    JMP ReturnToMenu            ; 946B
B0CC_946E:
    LDA #$04                    ; 946E
    STA VT_411C                 ; 9470
    LDA #$00                    ; 9473
    STA WarmBootSignature       ; 9475
    STA WarmBootSignature+1     ; 9478
    STA WarmBootSignature+2     ; 947B
    STA WarmBootSignature+3     ; 947E
    RTS                         ; 9481
B0CC_9482:
    LDA #$00                    ; 9482
    STA PowerPressTime          ; 9484
    RTS                         ; 9487
B0CC_9488:
    LDA PowerSwitchState        ; 9488
    BEQ B0CC_9497               ; 948B
    LDA PowerPressTime          ; 948D
    CMP #$FF                    ; 9490
    BEQ B0CC_9497               ; 9492
    INC PowerPressTime          ; 9494
B0CC_9497:
    RTS                         ; 9497
UpdateIdleTimer:
; unless $412C bit 7 is set, clears $0FF2/$0FF3 when a button is held, else counts it up and compares with $0FF7
    LDA VT_412C                 ; 9498
    AND #$80                    ; 949B
    BNE B0CC_94E2               ; 949D
    LDA PadHeld                 ; 949F
    BEQ B0CC_94AC               ; 94A1
    LDA #$00                    ; 94A3
    STA IdleTimer               ; 94A5
    STA IdleTimer+1             ; 94A8
    RTS                         ; 94AB
B0CC_94AC:
    LDA IdleTimer               ; 94AC
    CLC                         ; 94AF
    ADC #$01                    ; 94B0
    STA IdleTimer               ; 94B2
    LDA IdleTimer+1             ; 94B5
    ADC #$00                    ; 94B8
    STA IdleTimer+1             ; 94BA
    LDA IdleTimer+1             ; 94BD
    CMP IdleLimit+1             ; 94C0
    BCC B0CC_94E2               ; 94C3
    BNE B0CC_94CF               ; 94C5
    LDA IdleTimer               ; 94C7
    CMP IdleLimit               ; 94CA
    BCC B0CC_94E2               ; 94CD
B0CC_94CF:
    LDA #$04                    ; 94CF
    STA VT_411C                 ; 94D1
    LDA #$00                    ; 94D4
    STA WarmBootSignature       ; 94D6
    STA WarmBootSignature+1     ; 94D9
    STA WarmBootSignature+2     ; 94DC
    STA WarmBootSignature+3     ; 94DF
B0CC_94E2:
    RTS                         ; 94E2
B0CC_94E3:
; data region $1994E3-$1994E3 (table): bank 0CC $94E3: entry 0 ($01, drum sound 1) of the noise-note to drum-sound table at $94E3, read by LDA $94E3,X at $8C50 in the noise-channel note routine $8C35 with X = the high nibble of the stream byte (four LSR at $8C37, TAX at $8C4A; nibble $F returns at $8C44 and $C at $8C49, so X = 0-$B, $D or $E): a noise note with high nibble 0 reads this entry, and JMP $9422 at $8C5A starts that sound; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $94E2 sets it too; entries 1-11 are noted at $94E4
    .byte $01
; data region $1994E4-$1994EE (table): bank 0CC: byte table read at $8C51 with X = command >> 4 (values $F and $C branch away before), entries 0-11 here (13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B0CC_94EF:
    .byte $00,$04,$08,$0C,$00,$0C
B0CC_94F5:
    .addr StepVolumeEnvelope    ; 94F5
    .addr B0CC_8A1D             ; 94F7
    .addr B0CC_8A31             ; 94F9
    .addr B0CC_8A82             ; 94FB
B0CC_94FD:
; data region $1994FD-$199504 (table): bank 0CC: per-channel end-routine table $94FD, entries 0-3 (channels 0-3: $935F, $935F, SilenceTriangle, $93AD), read by EndChannelTrack at $934E/$9354 with X = channel * 2 when a stream ends; the music streams loop, so recordings only reached entries 4 and 5
    .addr B0CC_935F             ; 94FD
    .addr B0CC_935F             ; 94FF
    .addr SilenceTriangle       ; 9501
    .addr B0CC_93AD             ; 9503
    .addr B0CC_9380             ; 9505
    .addr B0CC_935F             ; 9507
B0CC_9509:
    .addr B0CC_905C             ; 9509
    .addr B0CC_9086             ; 950B
    .addr B0CC_90EC             ; 950D
    .addr RunStreamControl      ; 950F
B0CC_9511:
; data region $199511-$199558 (table): bank 0CC: note period words, 36 decreasing values ($9511-$9558); read at $8E46 (base $9511, notes transposed down) and $8EAB (base $9529: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B0CC_9529:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B0CC_9559:
; data region $199559-$19956C (sound): bank 0CC $9559-$956C: song headers of sounds 1-5 (channel count - 1 = 0, channel 5, stream pointer $97A7/$97A7/$97AD/$97BA/$97BA), pointed to by entries 1-5 of the sound pointer table $97F4; no request-table entry ($97C4) names sounds 1-5, and the driver run on each reads exactly its header
    .byte $00,$05
    .addr B0CC_97A7             ; 955B
B0CC_955D:
    .byte $00,$05
    .addr B0CC_97A7             ; 955F
B0CC_9561:
    .byte $00,$05
    .addr B0CC_97AD             ; 9563
B0CC_9565:
    .byte $00,$05
    .addr B0CC_97BA             ; 9567
B0CC_9569:
    .byte $00,$05
    .addr B0CC_97BA             ; 956B
B0CC_956D:
; data region $19956D-$1995CE (table): bank 0CC: envelope pointer table read by StepVolumeEnvelope at $8971 (envelope number * 2), 49 words, ending where the first record ($95CF) starts
    .addr B0CC_95CF             ; 956D
    .addr B0CC_95D5             ; 956F
    .addr B0CC_95DB             ; 9571
    .addr B0CC_95E1             ; 9573
    .addr B0CC_95E7             ; 9575
    .addr B0CC_95EE             ; 9577
    .addr B0CC_95F4             ; 9579
    .addr B0CC_95FA             ; 957B
    .addr B0CC_9600             ; 957D
    .addr B0CC_9607             ; 957F
    .addr B0CC_960B             ; 9581
    .addr B0CC_9611             ; 9583
    .addr B0CC_9617             ; 9585
    .addr B0CC_9621             ; 9587
    .addr B0CC_9627             ; 9589
    .addr B0CC_962D             ; 958B
    .addr B0CC_9632             ; 958D
    .addr B0CC_9639             ; 958F
    .addr B0CC_9640             ; 9591
    .addr B0CC_9646             ; 9593
    .addr B0CC_964B             ; 9595
    .addr B0CC_9651             ; 9597
    .addr B0CC_9658             ; 9599
    .addr B0CC_965E             ; 959B
    .addr B0CC_9665             ; 959D
    .addr B0CC_966B             ; 959F
    .addr B0CC_9674             ; 95A1
    .addr B0CC_9679             ; 95A3
    .addr B0CC_9680             ; 95A5
    .addr B0CC_9686             ; 95A7
    .addr B0CC_968D             ; 95A9
    .addr B0CC_9693             ; 95AB
    .addr B0CC_9699             ; 95AD
    .addr B0CC_96A2             ; 95AF
    .addr B0CC_96AA             ; 95B1
    .addr B0CC_96B0             ; 95B3
    .addr B0CC_96B5             ; 95B5
    .addr B0CC_96BB             ; 95B7
    .addr B0CC_96C2             ; 95B9
    .addr B0CC_96C9             ; 95BB
    .addr B0CC_96CF             ; 95BD
    .addr B0CC_96D6             ; 95BF
    .addr B0CC_96E5             ; 95C1
    .addr B0CC_96F4             ; 95C3
    .addr B0CC_9703             ; 95C5
    .addr B0CC_9712             ; 95C7
    .addr B0CC_9717             ; 95C9
    .addr B0CC_9718             ; 95CB
    .addr B0CC_9728             ; 95CD
B0CC_95CF:
; data region $1995CF-$199736 (sound): bank 0CC: envelope records pointed to by the envelope pointer table at $956D (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B0CC_95D5:
    .byte $16,$25,$34,$30,$11,$FF
B0CC_95DB:
    .byte $15,$16,$15,$14,$13,$FF
B0CC_95E1:
    .byte $14,$25,$34,$43,$52,$FF
B0CC_95E7:
    .byte $18,$17,$16,$15,$14,$13,$FF
B0CC_95EE:
    .byte $14,$25,$36,$35,$34,$FF
B0CC_95F4:
    .byte $17,$28,$37,$30,$12,$FF
B0CC_95FA:
    .byte $17,$16,$15,$14,$13,$FF
B0CC_9600:
    .byte $14,$15,$16,$15,$14,$13,$FF
B0CC_9607:
    .byte $16,$25,$34,$FF
B0CC_960B:
    .byte $16,$15,$34,$43,$52,$FF
B0CC_9611:
    .byte $14,$14,$34,$43,$52,$FF
B0CC_9617:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B0CC_9621:
    .byte $16,$15,$34,$43,$52,$FF
B0CC_9627:
    .byte $1A,$24,$23,$12,$11,$FF
B0CC_962D:
    .byte $19,$25,$34,$43,$FF
B0CC_9632:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B0CC_9639:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B0CC_9640:
    .byte $16,$15,$24,$33,$43,$FF
B0CC_9646:
    .byte $17,$15,$14,$43,$FF
B0CC_964B:
    .byte $1B,$16,$25,$34,$43,$FF
B0CC_9651:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B0CC_9658:
    .byte $19,$16,$25,$34,$43,$FF
B0CC_965E:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0CC_9665:
    .byte $16,$16,$15,$14,$13,$FF
B0CC_966B:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B0CC_9674:
    .byte $18,$35,$24,$13,$FF
B0CC_9679:
    .byte $17,$16,$35,$34,$33,$12,$FF
B0CC_9680:
    .byte $15,$16,$15,$14,$13,$FF
B0CC_9686:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B0CC_968D:
    .byte $1A,$18,$17,$16,$15,$FF
B0CC_9693:
    .byte $18,$16,$25,$34,$43,$FF
B0CC_9699:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B0CC_96A2:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B0CC_96AA:
    .byte $16,$15,$24,$33,$42,$FF
B0CC_96B0:
    .byte $14,$25,$34,$43,$FF
B0CC_96B5:
    .byte $15,$27,$16,$15,$14,$FF
B0CC_96BB:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B0CC_96C2:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B0CC_96C9:
    .byte $14,$16,$15,$14,$13,$FF
B0CC_96CF:
    .byte $14,$14,$35,$44,$53,$42,$FF
B0CC_96D6:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0CC_96E5:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0CC_96F4:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0CC_9703:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B0CC_9712:
    .byte $FB,$10,$17,$FE,$FF
B0CC_9717:
    .byte $FF
B0CC_9718:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B0CC_9728:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B0CC_9737:
; data region $199737-$199743 (table): bank 0CC: DMC sample table $9737 (4 bytes per sample: DMC_FREQ, DMC_RAW, DMC_START, DMC_LEN) read by $8CA0-$8CB2 with X = index * 4 (PlayDmcSample: sound - $35; drums: channel + SndDrumKitOffset), entries 0-2 and the first byte of 3
    .byte $0F
B0CC_9738:
    .byte $00
B0CC_9739:
    .byte $05
B0CC_973A:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F
; data region $199748-$1997A6 (table): bank 0CC: DMC sample table $9737 entries 4-27 (read by $8CA0-$8CB2 with X = index * 4; drum notes index it with the note nibble plus SndDrumKitOffset $03, $0F or $1B, set at $8C6D-$8C83); the table ends where the stream at $97A7 (song header $9559) starts
    .byte $00,$00,$14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D
    .byte $00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D
    .byte $00,$2F,$2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D
    .byte $00,$50,$2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B0CC_97A7:
; data region $1997A7-$1997C3 (sound): bank 0CC $97A7-$97C3: channel-5 streams of sounds 1-5 at $97A7, $97AD and $97BA (headers $9559-$956C), each ending $FF; the driver run on sounds 1, 3 and 4 reads exactly these bytes; no request leads to these sounds
    .byte $01,$45,$24,$21,$11,$FF
B0CC_97AD:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B0CC_97BA:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B0CC_97C4:
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D
; data region $1997DC-$1997F3 (table): bank 0CC: request table $97C4, entries 24-47 (sounds $0E-$25), read by StartRequestedSound with Y = request number (LDY SndRequest / LDA $97C4,Y at $9418/$941B); the game's own requests are $01, $15 and $16 (STA SndRequest at $C281, $CD76, $A184, $A265), so these entries are never indexed; the table ends at the sound pointer table $97F4
    .byte $0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D
    .byte $1E,$1F,$20,$21,$22,$23,$24,$25
B0CC_97F4:
; data region $1997F4-$1997FF (table): bank 0CC: sound pointer table $97F4, entries 0-5 ($0000 for sound 0, then the headers $9559-$9569), read by StartSoundTracks with the sound number * 2; no request names sounds 0-5
    .byte $00,$00
    .addr B0CC_9559             ; 97F6
    .addr B0CC_955D             ; 97F8
    .addr B0CC_9561             ; 97FA
    .addr B0CC_9565             ; 97FC
    .addr B0CC_9569             ; 97FE
    .addr B0CC_9A64             ; 9800
    .addr B0CC_9A6E             ; 9802
    .addr B0CC_9A7C             ; 9804
    .addr B0CC_9A92             ; 9806
    .addr B0CC_9AB1             ; 9808
    .addr B0CC_9AC9             ; 980A
    .addr B0CC_9AE1             ; 980C
    .addr B0CC_9AEB             ; 980E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
    .addr B0CC_9848             ; 9844
    .addr B0CC_996B             ; 9846
B0CC_9848:
    .byte $02,$00
    .addr B0CC_9852             ; 984A
    .byte $01
    .addr B0CC_98B8             ; 984D
    .byte $02
    .addr B0CC_9921             ; 9850
B0CC_9852:
    .byte $E9,$30,$EA,$02,$D6,$B1,$17,$72,$E3,$70,$50,$40,$20,$01,$01,$E4
    .byte $B1,$B1,$A1,$C1,$E3,$70,$50,$40,$20,$01,$01,$E4,$B1,$B1,$A1,$C1
    .byte $E3,$90,$70,$50,$40,$21,$21,$90,$70,$50,$40,$21,$C1,$70,$50,$40
    .byte $20,$0B,$E4,$90,$B0,$E3,$00,$20,$40,$20,$00,$E4,$B0,$90,$B0,$E3
    .byte $00,$20,$40,$20,$00,$E4,$B0,$E3,$20,$40,$50,$70,$90,$70,$50,$40
    .byte $20,$40,$50,$70,$90,$70,$50,$40,$21,$01,$E4,$B1,$91,$73,$E3,$23
    .byte $0F,$FE,$FF
    .addr B0CC_9852             ; 98B5
; data region $1998B7-$1998B7 (unused): bank 0CC $98B7: $FD after the loop command ($FE $FF $9852) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_98B8:
    .byte $EA,$02,$D6,$B1,$17,$72,$E4,$71,$71,$E3,$00,$20,$41,$E4,$71,$71
    .byte $50,$40,$21,$71,$71,$E3,$00,$20,$41,$E4,$71,$71,$E3,$50,$40,$21
    .byte $21,$51,$20,$50,$90,$50,$51,$21,$E4,$71,$E3,$21,$21,$71,$01,$41
    .byte $71,$E2,$01,$E3,$71,$41,$E4,$91,$E3,$41,$91,$41,$E4,$91,$E3,$41
    .byte $91,$41,$E4,$91,$E3,$21,$51,$21,$E4,$91,$E3,$21,$51,$21,$E4,$71
    .byte $E3,$01,$41,$01,$E4,$71,$B1,$E3,$21,$E4,$B1,$E3,$01,$71,$41,$71
    .byte $01,$71,$41,$71,$FE,$FF
    .addr B0CC_98B8             ; 991E
; data region $199920-$199920 (unused): bank 0CC $9920: $FD after the loop command ($FE $FF $98B8) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_9921:
    .byte $EA,$02,$D6,$02,$E3,$01,$C1,$C1,$01,$01,$C1,$C1,$21,$01,$C1,$01
    .byte $C1,$01,$C1,$21,$C1,$21,$C1,$51,$C1,$21,$C1,$C1,$21,$21,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$C1,$41,$41,$C1,$C1,$91,$21,$C1,$C1
    .byte $21,$21,$C1,$51,$C1,$01,$C1,$41,$C1,$21,$C1,$C1,$71,$01,$C1,$71
    .byte $C1,$01,$C1,$71,$71,$FE,$FF
    .addr B0CC_9921             ; 9968
; data region $19996A-$19996A (unused): bank 0CC $996A: $FD after the loop command ($FE $FF $9921) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_996B:
    .byte $02,$00
    .addr B0CC_9975             ; 996D
    .byte $01
    .addr B0CC_99B7             ; 9970
    .byte $02
    .addr B0CC_9A18             ; 9973
B0CC_9975:
    .byte $E9,$30,$EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$41,$03,$E4,$91
    .byte $E3,$41,$01,$E4,$91,$E3,$21,$51,$23,$E4,$91,$E3,$51,$21,$41,$71
    .byte $B1,$73,$41,$B1,$71,$93,$93,$93,$93,$B1,$91,$71,$B1,$B7,$91,$41
    .byte $01,$91,$97,$51,$21,$91,$51,$41,$21,$E4,$B1,$71,$9F,$FE,$FF
    .addr B0CC_9975             ; 99B4
; data region $1999B6-$1999B6 (unused): bank 0CC $99B6: $FD after the loop command ($FE $FF $9975) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_99B7:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B0CC_99B7             ; 9A15
; data region $199A17-$199A17 (unused): bank 0CC $9A17: $FD after the loop command ($FE $FF $99B7) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_9A18:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
    .addr B0CC_9A18             ; 9A61
; data region $199A63-$199A63 (unused): bank 0CC $9A63: $FD after the loop command ($FE $FF $9A18) of a sound stream; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B0CC_9A64:
    .byte $00,$04
    .addr B0CC_9A68             ; 9A66
B0CC_9A68:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B0CC_9A6E:
    .byte $00,$04
    .addr B0CC_9A72             ; 9A70
B0CC_9A72:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B0CC_9A7C:
    .byte $00,$04
    .addr B0CC_9A80             ; 9A7E
B0CC_9A80:
    .byte $02,$A2,$98,$11,$20,$03,$07,$72,$05,$3F,$FF,$52,$27,$A0,$80,$72
    .byte $5D,$FF
B0CC_9A92:
    .byte $00,$04
    .addr B0CC_9A96             ; 9A94
B0CC_9A96:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B0CC_9AB1:
    .byte $00,$04
    .addr B0CC_9AB5             ; 9AB3
B0CC_9AB5:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B0CC_9AC9:
    .byte $00,$04
    .addr B0CC_9ACD             ; 9ACB
B0CC_9ACD:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B0CC_9AE1:
    .byte $00,$04
    .addr B0CC_9AE5             ; 9AE3
B0CC_9AE5:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B0CC_9AEB:
    .byte $00,$05
    .addr B0CC_9AEF             ; 9AED
B0CC_9AEF:
    .byte $01,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$06,$FF
; data region $199B07-$199B07 (unused): bank 0CC $9B07: $FD after the $FF that ends the sound stream before it; the driver stops at the $FF and never reads it
    .incbin "baserom.bin", $199B07, $04F9   ; never accessed in recorded play
