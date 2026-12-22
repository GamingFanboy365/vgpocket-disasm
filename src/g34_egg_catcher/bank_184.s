; Egg Catcher -- bank $184, file $308000-$309FFF, CPU $8000-$9FFF
; code 3428 bytes, CPU data 1975, graphics 0, untouched 4306
.segment "BANK_184"

    .byte $08
B184_8001:
    .addr B184_8043             ; 8001
    .addr B184_808F             ; 8003
    .addr B184_80D7             ; 8005
    .addr B184_811F             ; 8007
    .addr B184_81AB             ; 8009
    .addr B184_81C7             ; 800B
    .addr B184_81E3             ; 800D
    .addr B184_81FF             ; 800F
    .addr B184_821B             ; 8011
    .addr B184_8237             ; 8013
    .addr B184_8253             ; 8015
    .addr B184_826F             ; 8017
    .addr B184_828B             ; 8019
    .addr B184_82A7             ; 801B
    .addr B184_82C3             ; 801D
    .addr B184_82EF             ; 801F
    .addr B184_8313             ; 8021
    .addr B184_8337             ; 8023
    .addr B184_835B             ; 8025
    .addr B184_83CF             ; 8027
    .addr B184_83F3             ; 8029
    .addr B184_8417             ; 802B
    .addr B184_844F             ; 802D
    .addr B184_8487             ; 802F
; data region $308031-$30803A (table): sprite frame pointer table at $8001 of this bank, 33 words up to the first frame record, read by DrawSpriteRecord $F4AD callers with the frame number
    .addr B184_84BF             ; 8031
    .addr B184_84F7             ; 8033
    .addr B184_852B             ; 8035
    .addr B184_859F             ; 8037
    .addr B184_85F3             ; 8039
    .addr B184_8627             ; 803B
    .addr B184_8653             ; 803D
    .addr B184_8687             ; 803F
    .addr B184_86BB             ; 8041
B184_8043:
    .byte $00,$00
    .addr B184_816B             ; 8045
    .byte $00,$00,$00,$00
    .addr B184_819B             ; 804B
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$1B,$0E,$F0,$00,$00,$00,$F0,$08
    .byte $01,$00,$F8,$F0,$02,$03,$F8,$F8,$03,$03,$F8,$00,$04,$03,$F8,$08
    .byte $05,$03,$00,$F0,$06,$03,$00,$F8,$07,$03,$00,$00,$08,$03,$00,$08
    .byte $09,$03,$08,$F0,$0A,$03,$08,$F8,$0B,$03,$08,$00,$0C,$00,$08,$08
    .byte $0D,$00
B184_808F:
; data region $30808F-$3080A0 (sprite): frame 1 (pointer $808F) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 1 is in the frame list of the object action record $B1C5 (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $00,$00
    .addr B184_816B             ; 8091
    .byte $00,$00,$00,$00
    .addr B184_819B             ; 8097
    .byte $10,$10,$10,$10,$10,$10,$10,$10
; data region $3080A1-$3080A1 (unused): frame 1 (pointer $808F) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $1B,$0D,$F0,$F0,$0E,$03,$F0,$F8,$0F,$03,$F0,$00,$10,$00,$F8,$F0
    .byte $11,$03,$F8,$F8,$12,$03,$F8,$00,$13,$03,$F8,$08,$14,$03,$00,$F0
    .byte $15,$03,$00,$F8,$16,$03,$00,$00,$17,$03,$00,$08,$18,$03,$08,$F0
    .byte $19,$03,$08,$08,$1A,$00
B184_80D7:
    .byte $00,$00
    .addr B184_816B             ; 80D9
    .byte $00,$00,$00,$00
    .addr B184_819B             ; 80DF
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$1B,$0D,$F0,$F8,$10,$40,$F0,$00
    .byte $0F,$43,$F0,$08,$0E,$43,$F8,$F0,$14,$43,$F8,$F8,$13,$43,$F8,$00
B184_8101:
    .byte $12
B184_8102:
    .byte $43,$F8,$08,$11,$43,$00,$F0,$18,$43,$00,$F8,$17,$43,$00,$00,$16
    .byte $43,$00,$08,$15,$43,$08,$F0,$1A,$40,$08,$08,$19,$43
B184_811F:
; data region $30811F-$308130 (sprite): frame 3 (pointer $811F) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 3 is in the frame list of the object action record $B216 (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $00,$00
    .addr B184_816B             ; 8121
    .byte $00,$00,$00,$00
    .addr B184_819B             ; 8127
    .byte $10,$10,$10,$10,$10,$10,$10,$10
; data region $308131-$308131 (unused): frame 3 (pointer $811F) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $1B,$0E,$F0,$F0,$01,$40,$F0,$F8,$00,$40,$F8,$F0,$05,$43,$F8,$F8
    .byte $04,$43,$F8,$00,$03,$43,$F8,$08,$02,$43,$00,$F0,$09,$43,$00,$F8
    .byte $08,$43,$00,$00,$07,$43,$00,$08,$06,$43,$08,$F0,$0D,$40,$08,$F8
    .byte $0C,$40,$08,$00,$0B,$43,$08,$08,$0A,$43
B184_816B:
; data region $30816B-$30816B (unused): byte 0 of the 16-byte sprite palette block $816B (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
; data region $30817B-$30819B (unused): two 16-byte sprite palette blocks $817B and $818B (all $0E entries after the $11 first byte, the format of the blocks $816B/$819B around them) and byte 0 of the block $819B (skipped by SetObjectPalettes); no frame header palette slot points at $817B or $818B, and no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
B184_819B:
    .byte $11,$0E,$24,$38,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
B184_81AB:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 81B1
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A,$02,$F8,$FC,$00,$02
    .byte $00,$FC,$01,$02
B184_81C7:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 81CD
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A,$02,$F8,$FC,$02,$02
    .byte $00,$FC,$03,$02
B184_81E3:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 81E9
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A,$02,$F8,$FC,$04,$02
    .byte $00,$FC,$05,$02
B184_81FF:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 8205
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A,$02,$F8,$FC,$06,$02
    .byte $00,$FC,$07,$02
B184_821B:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 8221
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A
; data region $30822E-$308236 (sprite): frame 8 (pointer $821B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $02,$F8,$FC,$08,$02,$00,$FC,$09,$02
B184_8237:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 823D
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A,$02,$F8,$FC,$0A,$02
    .byte $00,$FC,$0B,$02
B184_8253:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 8259
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A
; data region $308266-$30826E (sprite): frame 10 (pointer $8253): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $02,$F8,$FC,$0C,$02,$00,$FC,$0D,$02
B184_826F:
; data region $30826F-$308280 (sprite): frame 11 (pointer $826F) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 11 is in the frame list of the object action record $B452 (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 8275
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04
; data region $308281-$308281 (unused): frame 11 (pointer $826F) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $2A
; data region $308282-$30828A (sprite): frame 11 (pointer $826F): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $02,$F8,$FC,$0E,$02,$00,$FC,$0F,$02
B184_828B:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 8291
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A
; data region $30829E-$3082A6 (sprite): frame 12 (pointer $828B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $02,$F8,$FC,$10,$02,$00,$FC,$11,$02
B184_82A7:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 82AD
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$2A
; data region $3082BA-$3082C2 (sprite): frame 13 (pointer $82A7): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $02,$F8,$FC,$12,$02,$00,$FC,$13,$02
B184_82C3:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 82C9
    .byte $00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$2A,$06,$F8,$F4,$14,$02
    .byte $F8,$FC,$14,$42,$F8,$04,$15,$02,$00,$F4,$16,$02,$00,$FC,$16,$42
    .byte $00,$04,$17,$02
B184_82EF:
    .byte $40,$00,$00,$00,$00,$00
    .addr B184_83AF             ; 82F5
    .byte $00,$00,$06,$06,$07,$06,$08,$08,$08,$08,$2A,$04,$F8,$F8,$18,$02
    .byte $F8,$00,$18,$42,$00,$F8,$19,$02,$00,$00,$19,$42
B184_8313:
    .byte $40,$00
    .addr B184_838F             ; 8315
    .byte $00,$00
    .addr B184_83AF             ; 8319
    .byte $00,$00,$06,$06,$07,$06,$08,$08,$08,$08,$2A,$04,$F8,$F8,$1A,$02
    .byte $F8,$00,$1B,$02,$00,$F8,$1C,$02,$00,$00,$1D,$00
B184_8337:
; data region $308337-$308348 (sprite): frame 17 (pointer $8337) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 17 is in the frame list of the object action record $B335 (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $40,$00
    .addr B184_838F             ; 8339
    .byte $00,$00
    .addr B184_83AF             ; 833D
    .byte $00,$00,$06,$06,$07,$06,$08,$08,$08,$08
; data region $308349-$308349 (unused): frame 17 (pointer $8337) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $2A,$04,$F8,$F8,$1E,$02,$F8,$00,$1F,$02,$00,$F8,$20,$00,$00,$00
    .byte $21,$02
B184_835B:
    .byte $40,$00
    .addr B184_838F             ; 835D
    .byte $00,$00
    .addr B184_83AF             ; 8361
    .byte $00,$00,$05,$0F,$07,$09,$08,$10,$08,$10,$2A,$08,$F8,$F0,$22,$02
    .byte $F8,$F8,$23,$02,$F8,$00,$24,$02,$F8,$08,$25,$02,$00,$F0,$26,$00
    .byte $00,$F8,$27,$00,$00,$00,$28,$00,$00,$08,$29,$02
B184_838F:
; data region $30838F-$30838F (unused): byte 0 of the 16-byte sprite palette block $838F (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
; data region $30839F-$3083AF (unused): 16-byte sprite palette block $839F (same format as the blocks $838F/$83AF around it) that no frame header points at (no operand, data word or immediate lo/hi pair for it in banks 180-187), and byte 0 of the block $83AF (skipped by SetObjectPalettes)
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
B184_83AF:
    .byte $11,$0E,$27,$20,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
; data region $3083BF-$3083CE (unused): 16-byte sprite palette block $83BF just before frame 19 (black and white entries in the format of the blocks before it) that no frame header points at; no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $11,$0E,$0E,$0E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
B184_83CF:
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 83D3
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$39,$04,$F8,$F8
    .byte $00,$01,$F8,$00,$01,$01,$00,$F8,$02,$01,$00,$00,$03,$01
B184_83F3:
; data region $3083F3-$308404 (sprite): frame 20 (pointer $83F3) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 20 is in the frame list of the object action record $B39C (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 83F7
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $308405-$308405 (unused): frame 20 (pointer $83F3) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $39,$04,$F8,$F8,$04,$01,$F8,$00,$05,$01,$00,$F8,$06,$01,$00,$00
    .byte $07,$01
B184_8417:
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 841B
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$39,$09,$F4,$F4
    .byte $08,$01,$F4,$FC,$09,$01,$F4,$04,$0A,$01,$FC,$F4,$0B,$01,$FC,$FC
    .byte $0C,$01,$FC,$04,$0D,$01,$04,$F4,$0E,$01,$04,$FC,$0F,$01,$04,$04
    .byte $10,$01
B184_844F:
; data region $30844F-$308460 (sprite): frame 22 (pointer $844F) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 22 is in the frame list of the object action record $B39C (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 8453
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $308461-$308461 (unused): frame 22 (pointer $844F) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $39,$09,$F4,$F4,$11,$01,$F4,$FC,$12,$01,$F4,$04,$13,$01,$FC,$F4
    .byte $14,$01,$FC,$FC,$15,$01,$FC,$04,$16,$01,$04,$F4,$17,$01,$04,$FC
    .byte $18,$01,$04,$04,$19,$01
B184_8487:
; data region $308487-$308498 (sprite): frame 23 (pointer $8487) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 23 is in the frame list of the object action record $B39C (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 848B
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $308499-$308499 (unused): frame 23 (pointer $8487) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $39,$09,$F4,$F4,$1A,$01,$F4,$FC,$1B,$01,$F4,$04,$1C,$01,$FC,$F4
    .byte $1D,$01,$FC,$FC,$1E,$01,$FC,$04,$1F,$01,$04,$F4,$20,$01,$04,$FC
    .byte $21,$01,$04,$04,$22,$01
B184_84BF:
; data region $3084BF-$3084D1 (unused): frame 24 (pointer $84BF) header +0..+$12 in the kernel frame-record format (CHR address, four palette pointers, hitbox, +$12): no object action record of the type table $B000 (bank 185) lists frame 24, so DrawObject never reads it; the game draws this frame only with DrawSpriteByIndex $F5CB, whose DrawSpriteRecord starts at +$13
    .byte $80,$00,$00,$00
    .addr B184_856F             ; 84C3
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$39
; data region $3084D2-$3084F6 (sprite): frame 24 (pointer $84BF): sprite count at +$13 and 9 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $09,$F4,$F4,$23,$01,$F4,$FC,$24,$01,$F4,$04,$13,$01,$FC,$F4,$25
    .byte $01,$FC,$FC,$26,$01,$FC,$04,$16,$01,$04,$F4,$27,$01,$04,$FC,$28
    .byte $01,$04,$04,$19,$01
B184_84F7:
; data region $3084F7-$3084FF (sprite): frame 25 (pointer $84F7) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 25 is in the frame list of the object action record $B39C (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $80,$00
    .addr B184_855F             ; 84F9
    .addr B184_856F             ; 84FB
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$39,$08,$F4,$F4
    .byte $29,$01,$F4,$FC,$2A,$01,$F4,$04,$2B,$01,$FC,$F4,$2C,$01,$FC,$04
    .byte $2D,$01,$04,$F4,$2E,$01,$04,$FC,$2F,$01,$04,$04,$30,$01
B184_852B:
; data region $30852B-$30853C (sprite): frame 26 (pointer $852B) header +0..+$11: CHR address, four palette pointers and hitbox, read by DrawObject $F320 (SetObjectChrBanks LDY #0, SetObjectPalettes LDY #2.., SetObjectHitbox LDY #$0A..) when an object changes to this frame; frame 26 is in the frame list of the object action record $B39C (type table $B000, bank 185); same values as the neighbouring frames whose headers the recordings saw read
    .byte $80,$00
    .addr B184_855F             ; 852D
    .addr B184_856F             ; 852F
    .byte $00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
; data region $30853D-$30853D (unused): frame 26 (pointer $852B) header byte +$12: no code reads +$12 (DrawObject reads +0..+$11, DrawSpriteRecord starts with LDY #$13); same value as +$12 of the frames around it
    .byte $39,$08,$F4,$F4,$31,$01,$F4,$FC,$32,$01,$F4,$04,$33,$01,$FC,$F4
    .byte $34,$01,$FC,$04,$35,$01,$04,$F4,$36,$01,$04,$FC,$37,$01,$04,$04
    .byte $38,$01
B184_855F:
; data region $30855F-$30856E (palette): 16-byte sprite palette block $855F (byte 0 included only to keep the block whole: SetObjectPalettes reads bytes 1-15), palette slot 1 of frames 25 and 26, copied by SetObjectPalettes when an object of action record $B39C shows those frames
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
B184_856F:
; data region $30856F-$30856F (unused): byte 0 of the 16-byte sprite palette block $856F (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$16,$27,$38,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
; data region $30857F-$30859E (unused): two 16-byte sprite palette blocks $857F and $858F (format of the block $856F before them) just before frame 27; no frame header palette slot points at them, and no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E,$11,$0E,$0E,$0E
    .byte $11,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
B184_859F:
    .byte $C0,$00,$00,$00
    .addr B184_8707             ; 85A3
    .byte $00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$38,$10,$F8,$E0
    .byte $00,$01,$F8,$E8,$01,$01,$F8,$F0,$02,$01,$F8,$F8,$03,$01,$F8,$00
    .byte $04,$01,$F8,$08,$05,$01,$F8,$10,$06,$01,$F8,$18,$07,$01,$00,$E0
    .byte $08,$01,$00,$E8,$09,$01,$00,$F0,$0A,$01,$00,$F8,$0B,$01,$00,$00
    .byte $0C,$01,$00,$08,$0D,$01,$00,$10,$0E,$01,$00,$18,$0F,$01
B184_85F3:
    .byte $C0,$00,$00,$00,$00,$00
    .addr B184_8717             ; 85F9
    .byte $00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$38,$08
; data region $308607-$308626 (sprite): frame 28 (pointer $85F3): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F4AD (LDY #$13)
    .byte $F8,$F0,$10,$02,$F8,$F8,$11,$02,$F8,$00,$12,$02,$F8,$08,$13,$02
    .byte $00,$F0,$14,$02,$00,$F8,$15,$02,$00,$00,$16,$02,$00,$08,$17,$02
B184_8627:
    .byte $C0,$00,$00,$00,$00,$00
    .addr B184_8717             ; 862D
    .byte $00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$38,$06,$F8,$F4,$18,$02
    .byte $F8,$FC,$19,$02,$F8,$04,$1A,$02,$00,$F4,$1B,$02,$00,$FC,$1C,$02
    .byte $00,$04,$1D,$02
B184_8653:
    .byte $C0,$00
    .addr B184_86F7             ; 8655
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$38,$08
    .byte $F8,$F0,$1E,$00,$F8,$F8,$1F,$00,$F8,$00,$20,$00,$F8,$08,$21,$00
    .byte $00,$F0,$22,$00,$00,$F8,$23,$00,$00,$00,$24,$00,$00,$08,$25,$00
B184_8687:
    .byte $C0,$00
    .addr B184_86F7             ; 8689
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$38,$08
    .byte $F8,$F0,$26,$00,$F8,$F8,$27,$00,$F8,$00,$28,$00,$F8,$08,$29,$00
    .byte $00,$F0,$2A,$00,$00,$F8,$2B,$00,$00,$00,$2C,$00,$00,$08,$2D,$00
B184_86BB:
    .byte $C0,$00
    .addr B184_86F7             ; 86BD
    .byte $00,$00
    .addr B184_8717             ; 86C1
    .byte $00,$00,$08,$24,$08,$24,$08,$24,$08,$24,$38,$0A,$F8,$FC,$2E,$02
    .byte $F8,$04,$2F,$02,$F8,$0C,$30,$02,$F8,$14,$31,$02,$F8,$1C,$32,$02
    .byte $00,$FC,$33,$02,$00,$04,$34,$02,$00,$0C,$35,$02,$00,$14,$36,$02
    .byte $00,$1C,$37,$00
B184_86F7:
; data region $3086F7-$3086F7 (unused): byte 0 of the 16-byte sprite palette block $86F7 (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$0E,$16,$27,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11
B184_8707:
; data region $308707-$308707 (unused): byte 0 of the 16-byte sprite palette block $8707 (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$0E,$27,$38,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11
B184_8717:
; data region $308717-$308717 (unused): byte 0 of the 16-byte sprite palette block $8717 (pointed at by frame headers): SetObjectPalettes $F3F5 starts with LDY #0, INY and copies bytes 1-15 only, so byte 0 is never read
    .byte $11,$0E,$27,$20,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11
; data region $308727-$308736 (unused): 16-byte sprite palette block $8727 after the last referenced block $8717 and before the noise-note table $8737; no frame header palette slot points at it, and no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $11,$0E,$0E,$0E,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11
B184_8737:
; data region $308737-$308742 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $8737,X at $8FCD)
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B184_8743:
    .byte $00,$04,$08,$0C,$00,$0C
B184_8749:
    .addr StepVolumeEnvelope    ; 8749
; data region $30874B-$30874C (table): sound jump table, 4 words indexed by channel flags & $06 (code at $8CA0)
    .addr B184_8D9A             ; 874B
    .addr B184_8DAE             ; 874D
    .addr B184_8DFF             ; 874F
B184_8751:
; data region $308751-$308758 (table): sound jump table, one word per channel 0-5 (code at $96C8)
    .addr B184_96DC             ; 8751
    .addr B184_96DC             ; 8753
    .addr SilenceTriangle       ; 8755
    .addr B184_972A             ; 8757
    .addr B184_96FD             ; 8759
    .addr B184_96DC             ; 875B
B184_875D:
    .addr B184_93D9             ; 875D
    .addr B184_9403             ; 875F
    .addr B184_9469             ; 8761
    .addr RunStreamControl      ; 8763
B184_8765:
; data region $308765-$3087AC (table): note period table, 36 words: read at $9228 (base $877D, note*2 + transpose) and at $91C3 (negative transpose, base $8765)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B184_877D:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B184_87AD:
; data region $3087AD-$3087B0 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8A48 and read by StartSound $8AEA
    .byte $00,$05
    .addr B184_89FB             ; 87AF
B184_87B1:
; data region $3087B1-$3087B4 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8A48 and read by StartSound $8AEA
    .byte $00,$05
    .addr B184_89FB             ; 87B3
B184_87B5:
; data region $3087B5-$3087B8 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8A48 and read by StartSound $8AEA
    .byte $00,$05
    .addr B184_8A01             ; 87B7
B184_87B9:
; data region $3087B9-$3087BC (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8A48 and read by StartSound $8AEA
    .byte $00,$05
    .addr B184_8A0E             ; 87BB
B184_87BD:
; data region $3087BD-$3087C0 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8A48 and read by StartSound $8AEA
    .byte $00,$05
    .addr B184_8A0E             ; 87BF
B184_87C1:
; data region $3087C1-$30898A (table): envelope pointer table ($87C1, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8CEE and the pitch envelope code at $8E82; each record ends with $FF or $FE count
    .addr B184_8823             ; 87C1
    .addr B184_8829             ; 87C3
    .addr B184_882F             ; 87C5
    .addr B184_8835             ; 87C7
    .addr B184_883B             ; 87C9
    .addr B184_8842             ; 87CB
    .addr B184_8848             ; 87CD
    .addr B184_884E             ; 87CF
    .addr B184_8854             ; 87D1
    .addr B184_885B             ; 87D3
    .addr B184_885F             ; 87D5
    .addr B184_8865             ; 87D7
    .addr B184_886B             ; 87D9
    .addr B184_8875             ; 87DB
    .addr B184_887B             ; 87DD
    .addr B184_8881             ; 87DF
    .addr B184_8886             ; 87E1
    .addr B184_888D             ; 87E3
    .addr B184_8894             ; 87E5
    .addr B184_889A             ; 87E7
    .addr B184_889F             ; 87E9
    .addr B184_88A5             ; 87EB
    .addr B184_88AC             ; 87ED
    .addr B184_88B2             ; 87EF
    .addr B184_88B9             ; 87F1
    .addr B184_88BF             ; 87F3
    .addr B184_88C8             ; 87F5
    .addr B184_88CD             ; 87F7
    .addr B184_88D4             ; 87F9
    .addr B184_88DA             ; 87FB
    .addr B184_88E1             ; 87FD
    .addr B184_88E7             ; 87FF
    .addr B184_88ED             ; 8801
    .addr B184_88F6             ; 8803
    .addr B184_88FE             ; 8805
    .addr B184_8904             ; 8807
    .addr B184_8909             ; 8809
    .addr B184_890F             ; 880B
    .addr B184_8916             ; 880D
    .addr B184_891D             ; 880F
    .addr B184_8923             ; 8811
    .addr B184_892A             ; 8813
    .addr B184_8939             ; 8815
    .addr B184_8948             ; 8817
    .addr B184_8957             ; 8819
    .addr B184_8966             ; 881B
    .addr B184_896B             ; 881D
    .addr B184_896C             ; 881F
    .addr B184_897C             ; 8821
B184_8823:
    .byte $14,$25,$34,$30,$11,$FF
B184_8829:
    .byte $16,$25,$34,$30,$11,$FF
B184_882F:
    .byte $15,$16,$15,$14,$13,$FF
B184_8835:
    .byte $14,$25,$34,$43,$52,$FF
B184_883B:
    .byte $18,$17,$16,$15,$14,$13,$FF
B184_8842:
    .byte $14,$25,$36,$35,$34,$FF
B184_8848:
    .byte $17,$28,$37,$30,$12,$FF
B184_884E:
    .byte $17,$16,$15,$14,$13,$FF
B184_8854:
    .byte $14,$15,$16,$15,$14,$13,$FF
B184_885B:
    .byte $16,$25,$34,$FF
B184_885F:
    .byte $16,$15,$34,$43,$52,$FF
B184_8865:
    .byte $14,$14,$34,$43,$52,$FF
B184_886B:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B184_8875:
    .byte $16,$15,$34,$43,$52,$FF
B184_887B:
    .byte $1A,$24,$23,$12,$11,$FF
B184_8881:
    .byte $19,$25,$34,$43,$FF
B184_8886:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B184_888D:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B184_8894:
    .byte $16,$15,$24,$33,$43,$FF
B184_889A:
    .byte $17,$15,$14,$43,$FF
B184_889F:
    .byte $1B,$16,$25,$34,$43,$FF
B184_88A5:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B184_88AC:
    .byte $19,$16,$25,$34,$43,$FF
B184_88B2:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B184_88B9:
    .byte $16,$16,$15,$14,$13,$FF
B184_88BF:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B184_88C8:
    .byte $18,$35,$24,$13,$FF
B184_88CD:
    .byte $17,$16,$35,$34,$33,$12,$FF
B184_88D4:
    .byte $15,$16,$15,$14,$13,$FF
B184_88DA:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B184_88E1:
    .byte $1A,$18,$17,$16,$15,$FF
B184_88E7:
    .byte $18,$16,$25,$34,$43,$FF
B184_88ED:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B184_88F6:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B184_88FE:
    .byte $16,$15,$24,$33,$42,$FF
B184_8904:
    .byte $14,$25,$34,$43,$FF
B184_8909:
    .byte $15,$27,$16,$15,$14,$FF
B184_890F:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B184_8916:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B184_891D:
    .byte $14,$16,$15,$14,$13,$FF
B184_8923:
    .byte $14,$14,$35,$44,$53,$42,$FF
B184_892A:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B184_8939:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B184_8948:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B184_8957:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B184_8966:
    .byte $FB,$10,$17,$FE,$FF
B184_896B:
    .byte $FF
B184_896C:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B184_897C:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B184_898B:
; data region $30898B-$3089FA (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $901D with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B184_898C:
    .byte $00
B184_898D:
    .byte $05
B184_898E:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B184_89FB:
; data region $3089FB-$308A17 (sound): channel streams of the drum sounds 1-5: the one-channel sound headers $87AD-$87BD (sound pointer table $8A48 entries 1-5, read by StartSound $8AEA) point at $89FB, $89FB, $8A01, $8A0E, $8A0E; three streams of note bytes each ended by $FF, read by the stream parser RunSoundStream $8F4B when PlayDrumNote $8FB2 starts one (noise-note table $8737)
    .byte $01,$45,$24,$21,$11,$FF
B184_8A01:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B184_8A0E:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B184_8A18:
    .byte $28
; data region $308A19-$308A47 (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $8A18,Y at $9798; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B184_8A48:
; data region $308A48-$308AA5 (table): sound pointer table, 55 words up to the first sound header (StartSound takes sounds below $37; LDA $8A48,Y at $8B07)
    .byte $00,$00
    .addr B184_87AD             ; 8A4A
    .addr B184_87B1             ; 8A4C
    .addr B184_87B5             ; 8A4E
    .addr B184_87B9             ; 8A50
    .addr B184_87BD             ; 8A52
    .addr B184_9860             ; 8A54
    .addr B184_9879             ; 8A56
    .addr B184_98BA             ; 8A58
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B184_98D9             ; 8A98
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
StopAllSounds:
; clears the channel sound numbers $0C19-$0C1E and $0C7C, then SilenceAPU
    LDA #$00                    ; 8AA6
    STX SndPtr                  ; 8AA8
    TAX                         ; 8AAA
B184_8AAB:
    STA SndChanSound,X          ; 8AAB
    INX                         ; 8AAE
    CPX #$06                    ; 8AAF
    BCC B184_8AAB               ; 8AB1
    STA SndFrameDivider         ; 8AB3
    LDX SndPtr                  ; 8AB6
SilenceAPU:
; SND_CHN, triangle off, volume $30 on squares and noise, sweep $7F
    LDA #$0B                    ; 8AB8
    STA SND_CHN                 ; 8ABA
    LDA #$00                    ; 8ABD
    STA TRI_LINEAR              ; 8ABF
    LDA #$0F                    ; 8AC2
    STA SND_CHN                 ; 8AC4
    LDA #$30                    ; 8AC7
    STA SQ1_VOL                 ; 8AC9
    JSR SoundRegisterDelay      ; 8ACC
    STA SQ2_VOL                 ; 8ACF
    JSR SoundRegisterDelay      ; 8AD2
    STA NOISE_VOL               ; 8AD5
    JSR SoundRegisterDelay      ; 8AD8
    LDA #$7F                    ; 8ADB
    JSR SoundRegisterDelay      ; 8ADD
    STA SQ1_SWEEP               ; 8AE0
    JSR SoundRegisterDelay      ; 8AE3
    STA SQ2_SWEEP               ; 8AE6
    RTS                         ; 8AE9
StartSound:
; sound number A ($0C70; $28 and up first StopAllSounds): for each channel of its header table whose current number is not higher, set the stream pointer $0C37/$0C3D and reset the channel state
    STA SndCurSound             ; 8AEA
    CMP #$37                    ; 8AED
    BCC B184_8AF4               ; 8AEF
    JMP PlayDmcSample           ; 8AF1
B184_8AF4:
    CMP #$28                    ; 8AF4
    BCC B184_8AFB               ; 8AF6
    JSR StopAllSounds           ; 8AF8
B184_8AFB:
    JMP StartSoundTracks        ; 8AFB
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 8AFE
    STY SndScratch+1            ; 8B00
    LDA SndCurSound             ; 8B02
    ASL A                       ; 8B05
    TAY                         ; 8B06
    LDA B184_8A48,Y             ; 8B07
    STA SndHeaderPtr            ; 8B0A
    INY                         ; 8B0C
    LDA B184_8A48,Y             ; 8B0D
    STA SndHeaderPtr+1          ; 8B10
    LDY #$00                    ; 8B12
    LDA (SndHeaderPtr),Y        ; 8B14
    STA SndTrackCount           ; 8B16
B184_8B18:
    INY                         ; 8B18
    LDA (SndHeaderPtr),Y        ; 8B19
    TAX                         ; 8B1B
    LDA SndCurSound             ; 8B1C
    CMP SndChanSound,X          ; 8B1F
    BCS B184_8B29               ; 8B22
    INY                         ; 8B24
    INY                         ; 8B25
    JMP B184_8B8F               ; 8B26
B184_8B29:
    INY                         ; 8B29
    LDA (SndHeaderPtr),Y        ; 8B2A
    STA SndStreamLo,X           ; 8B2C
    STA SndTrackPtr             ; 8B2F
    INY                         ; 8B31
    LDA (SndHeaderPtr),Y        ; 8B32
    STA SndStreamHi,X           ; 8B34
    STA SndTrackPtr+1           ; 8B37
    LDA #$00                    ; 8B39
    STA SndLoopCount,X          ; 8B3B
    LDA #$01                    ; 8B3E
    STA SndNoteTimer,X          ; 8B40
    CPX #$03                    ; 8B43
    BEQ B184_8B73               ; 8B45
    LDA #$F8                    ; 8B47
    STA SndPeriodHiLast,X       ; 8B49
    CPX #$05                    ; 8B4C
    BEQ B184_8B73               ; 8B4E
    LDA #$00                    ; 8B50
    STA SndChanMode,X           ; 8B52
    STA SndVolumeLimit,X        ; 8B55
    STA SndPeriodOffset,X       ; 8B58
    CPX #$04                    ; 8B5B
    BEQ B184_8B73               ; 8B5D
    STA SndTranspose,X          ; 8B5F
    CPX #$02                    ; 8B62
    BEQ B184_8B73               ; 8B64
    STA SndAltDuty,X            ; 8B66
    LDA #$01                    ; 8B69
    STA SndPitchEnvDelay,X      ; 8B6B
    LDA #$80                    ; 8B6E
    STA SndEchoMode,X           ; 8B70
B184_8B73:
    STY SndPtr                  ; 8B73
    LDY #$00                    ; 8B75
    LDA (SndTrackPtr),Y         ; 8B77
    INY                         ; 8B79
    CMP #$10                    ; 8B7A
    BCC B184_8B83               ; 8B7C
    CPX #$04                    ; 8B7E
    BEQ B184_8B83               ; 8B80
    DEY                         ; 8B82
B184_8B83:
    TYA                         ; 8B83
    STA SndChanFlags,X          ; 8B84
    LDY SndPtr                  ; 8B87
    LDA SndCurSound             ; 8B89
    STA SndChanSound,X          ; 8B8C
B184_8B8F:
    DEC SndTrackCount           ; 8B8F
    BMI B184_8B96               ; 8B91
    JMP B184_8B18               ; 8B93
B184_8B96:
    LDX SndScratch              ; 8B96
    LDY SndScratch+1            ; 8B98
    RTS                         ; 8B9A
; data region $308B9B-$308B9B (unused): bank 184 $8B9B: the opcode of STA $0C6F that begins the sound-driver mute routine at $8B9B (ApplySoundMute in Fungi), which the next line identifies; its only caller is JSR $8B9B at $8C05 inside the unused entry $8BE7 (no operand, word or immediate pair in banks 180-187 gives $8BE7; the word $8B9B occurs only as that JSR operand). Its only read flag is the dummy read after the RTS at $8B9A
    .byte $8D
; data region $308B9C-$308BB6 (unused): rest of the sound driver mute routine at $8B9B (its first byte is identified): STA $0C6F, CMP #0, BEQ, JMP SilenceAPU $8AB8, else unless $0C1D is set and if $0C19 is, JSR RestoreMusicChannel $8BC1 for channel 0, RTS; the same code as ApplySoundMute in Fungi ($02C:$80F6); its only caller is the JSR at $8C05 inside the unused entry $8BE7 (no operand, data word or immediate lo/hi pair for it in banks 180-187)
    .byte $6F,$0C,$C9,$00,$F0,$03,$4C,$B8,$8A,$AD,$1D,$0C,$D0,$0C,$AD,$19
    .byte $0C,$F0,$07,$A2,$00,$A0,$00,$20,$C1,$8B,$60
B184_8BB7:
    LDA #$30                    ; 8BB7
    STA SQ1_VOL,X               ; 8BB9
    JSR SoundRegisterDelay      ; 8BBC
    BNE B184_8BD3               ; 8BBF
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 8BC1
    AND #$41                    ; 8BC4
    ORA SndMuteFlag             ; 8BC6
    BNE B184_8BB7               ; 8BC9
    LDA SndChanVolume,X         ; 8BCB
    JSR ApplyChannelVolume      ; 8BCE
    LDX #$00                    ; 8BD1
B184_8BD3:
    LDA SndPeriodLoLast,X       ; 8BD3
    STA SQ1_LO,Y                ; 8BD6
    JSR SoundRegisterDelay      ; 8BD9
    LDA SndPeriodHiLast,X       ; 8BDC
    ORA #$08                    ; 8BDF
    STA SQ1_HI,Y                ; 8BE1
    JMP SoundRegisterDelay      ; 8BE4
; data region $308BE7-$308C07 (unused): sound driver entry that nothing calls: frame divider ($0C7C, counter $0C82: RTS on every $0C7C-th frame), then the mute routine $8B9B when $0C12 differs from $0C7B, then runs into UpdateSoundChannels $8C08; the same code as the library code at $02C:$8142 in Fungi; UpdateSound calls UpdateSoundChannels directly and no operand, data word or immediate lo/hi pair for it in banks 180-187
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$9B
    .byte $8B
UpdateSoundChannels:
; for the six channels: UpdateSoundChannel where $0C19,X is not zero
    LDX #$00                    ; 8C08
    LDY #$00                    ; 8C0A
B184_8C0C:
    STX SndCurChannel           ; 8C0C
    STY SndCurRegOffset         ; 8C0F
    LDA SndChanSound,X          ; 8C12
    BEQ B184_8C1A               ; 8C15
    JSR UpdateSoundChannel      ; 8C17
B184_8C1A:
    INX                         ; 8C1A
    CPX #$06                    ; 8C1B
    BEQ B184_8C26               ; 8C1D
    LDA B184_8743,X             ; 8C1F
    TAY                         ; 8C22
    JMP B184_8C0C               ; 8C23
B184_8C26:
    RTS                         ; 8C26
UpdateSoundChannel:
; counts down the note time $0C13; at zero runs the stream (RunSoundStream), else steps the envelope
    JSR SelectSoundStubY        ; 8C27
    LDA SndMuteFlag             ; 8C2A
    BEQ B184_8C36               ; 8C2D
    LDA SndChanSound,X          ; 8C2F
    CMP #$27                    ; 8C32
    BNE B184_8C26               ; 8C34
B184_8C36:
    DEC SndNoteTimer,X          ; 8C36
    BNE B184_8C4D               ; 8C39
    LDY #$00                    ; 8C3B
    LDA SndStreamLo,X           ; 8C3D
    STA SndStreamPtr            ; 8C40
    LDA SndStreamHi,X           ; 8C42
    STA SndStreamPtr+1          ; 8C45
    LDA SndChanFlags,X          ; 8C47
    JMP RunSoundStream          ; 8C4A
B184_8C4D:
    CPX #$02                    ; 8C4D
    BEQ B184_8CC2               ; 8C4F
    BCS B184_8C26               ; 8C51
    LDA SndChanFlags,X          ; 8C53
    AND #$41                    ; 8C56
    BNE B184_8C26               ; 8C58
    LDA SndEchoMode,X           ; 8C5A
    BMI B184_8C83               ; 8C5D
    LDA SndChanTempo,X          ; 8C5F
    STA SndPtr                  ; 8C62
    LDA SndEchoMode,X           ; 8C64
    AND #$10                    ; 8C67
    BEQ B184_8C70               ; 8C69
    LDA SndPtr                  ; 8C6B
    ASL A                       ; 8C6D
    STA SndPtr                  ; 8C6E
B184_8C70:
    LDA SndNoteTimer,X          ; 8C70
B184_8C73:
    SEC                         ; 8C73
    SBC SndPtr                  ; 8C74
    BEQ B184_8CB2               ; 8C76
    BCS B184_8C73               ; 8C78
B184_8C7A:
    LDA SndChanFlags,X          ; 8C7A
    AND #$06                    ; 8C7D
    CMP #$06                    ; 8C7F
    BEQ B184_8C92               ; 8C81
B184_8C83:
    LDA SndChanMode,X           ; 8C83
    AND #$10                    ; 8C86
    BEQ B184_8C92               ; 8C88
    DEC SndPitchEnvDelay,X      ; 8C8A
    BNE B184_8C92               ; 8C8D
    INC SndPitchEnvDelay,X      ; 8C8F
B184_8C92:
    DEC SndVolEnvDelay,X        ; 8C92
    BNE B184_8CB1               ; 8C95
    INC SndVolEnvDelay,X        ; 8C97
    JSR CheckNoteRelease        ; 8C9A
    LDA SndChanFlags,X          ; 8C9D
    AND #$06                    ; 8CA0
    TAY                         ; 8CA2
    LDA B184_8749,Y             ; 8CA3
    STA SndPtr                  ; 8CA6
    INY                         ; 8CA8
    LDA B184_8749,Y             ; 8CA9
    STA SndPtr+1                ; 8CAC
    JMP (SndPtr)                ; 8CAE
B184_8CB1:
    RTS                         ; 8CB1
B184_8CB2:
    LDA SndNotePeriodLo,X       ; 8CB2
    STA SndPeriod               ; 8CB5
    LDA SndNotePeriodHi,X       ; 8CB7
    STA SndPeriod+1             ; 8CBA
    JSR StorePeriodHistory      ; 8CBC
    JMP B184_8C7A               ; 8CBF
B184_8CC2:
    INC SndTriangleTick         ; 8CC2
    LDA SndTriangleTick         ; 8CC5
    AND #$40                    ; 8CC8
    BNE B184_8CED               ; 8CCA
    LDA SndTriangleTick         ; 8CCC
    AND #$0F                    ; 8CCF
    BNE B184_8CED               ; 8CD1
    LDA SndNoteLevel,X          ; 8CD3
    BEQ B184_8CED               ; 8CD6
    CMP #$80                    ; 8CD8
    BCS B184_8CED               ; 8CDA
    LDA SndTriLinear            ; 8CDC
    SEC                         ; 8CDF
    SBC #$40                    ; 8CE0
    BCC B184_8CED               ; 8CE2
    STA SndTriLinear            ; 8CE4
    STA TRI_LINEAR              ; 8CE7
    JSR SoundRegisterDelay      ; 8CEA
B184_8CED:
    RTS                         ; 8CED
StepVolumeEnvelope:
; reads envelope $0CA9 at position $0CAD from a table (loop commands $FB-$FF), sets the channel volume
    LDA SndVolEnvelope,X        ; 8CEE
    ASL A                       ; 8CF1
    TAY                         ; 8CF2
    LDA B184_87C1,Y             ; 8CF3
    STA SndPtr                  ; 8CF6
    INY                         ; 8CF8
    LDA B184_87C1,Y             ; 8CF9
    STA SndPtr+1                ; 8CFC
B184_8CFE:
    LDA SndVolEnvStep,X         ; 8CFE
    TAY                         ; 8D01
    LDA (SndPtr),Y              ; 8D02
    CMP #$FB                    ; 8D04
    BCS B184_8D63               ; 8D06
    CMP #$10                    ; 8D08
    BCC B184_8D13               ; 8D0A
    LSR A                       ; 8D0C
    LSR A                       ; 8D0D
    LSR A                       ; 8D0E
    LSR A                       ; 8D0F
    STA SndVolEnvDelay,X        ; 8D10
B184_8D13:
    INC SndVolEnvStep,X         ; 8D13
    LDA (SndPtr),Y              ; 8D16
    AND #$0F                    ; 8D18
    BEQ SetChannelVolume        ; 8D1A
    SEC                         ; 8D1C
    SBC SndVolumeDrop,X         ; 8D1D
    BCC B184_8D26               ; 8D20
    BEQ B184_8D26               ; 8D22
    BNE SetChannelVolume        ; 8D24
B184_8D26:
    LDA #$01                    ; 8D26
SetChannelVolume:
; $0C6D = A, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8D28
ApplyChannelVolume:
; volume minus the channel attenuation $0C7F, ORed with the duty $0C79, written to the channel's volume register
    ORA SndChanVolume,X         ; 8D2B
    BEQ B184_8D38               ; 8D2E
    SEC                         ; 8D30
    SBC SndVolumeLimit,X        ; 8D31
    BCC B184_8D55               ; 8D34
    BEQ B184_8D55               ; 8D36
B184_8D38:
    STA SndPtr                  ; 8D38
    LDA SndChanMode,X           ; 8D3A
    AND #$20                    ; 8D3D
    BNE B184_8D59               ; 8D3F
    LDA SndPtr                  ; 8D41
    ORA SndChanDuty,X           ; 8D43
B184_8D46:
    JSR GetChannelRegister      ; 8D46
    BCS B184_8D51               ; 8D49
    STA SQ1_VOL,X               ; 8D4B
    JSR SoundRegisterDelay      ; 8D4E
B184_8D51:
    LDX SndCurChannel           ; 8D51
    RTS                         ; 8D54
B184_8D55:
    LDA #$01                    ; 8D55
    BNE B184_8D38               ; 8D57
B184_8D59:
    LDA SndAltDuty,X            ; 8D59
    AND #$F0                    ; 8D5C
    ORA SndPtr                  ; 8D5E
    JMP B184_8D46               ; 8D60
B184_8D63:
    CMP #$FE                    ; 8D63
    BEQ B184_8D75               ; 8D65
    BCS B184_8DE8               ; 8D67
    INC SndVolEnvStep,X         ; 8D69
    LDA SndVolEnvStep,X         ; 8D6C
    STA SndVolEnvLoopStep,X     ; 8D6F
    JMP B184_8CFE               ; 8D72
B184_8D75:
    INY                         ; 8D75
    INC SndVolEnvLoopCount,X    ; 8D76
    LDA (SndPtr),Y              ; 8D79
    CMP SndVolEnvLoopCount,X    ; 8D7B
    BNE B184_8D91               ; 8D7E
    LDA #$00                    ; 8D80
    STA SndVolEnvLoopCount,X    ; 8D82
    STA SndVolEnvLoopStep,X     ; 8D85
    INC SndVolEnvStep,X         ; 8D88
    INC SndVolEnvStep,X         ; 8D8B
    JMP B184_8CFE               ; 8D8E
B184_8D91:
    LDA SndVolEnvLoopStep,X     ; 8D91
    STA SndVolEnvStep,X         ; 8D94
    JMP B184_8CFE               ; 8D97
B184_8D9A:
; data region $308D9A-$308DAD (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8CA0
    DEC SndVolEnvStep,X         ; 8D9A
    BMI B184_8DE8               ; 8D9D
    DEC SndChanVolume,X         ; 8D9F
    BMI B184_8DAA               ; 8DA2
    LDA SndChanVolume,X         ; 8DA4
    JMP SetChannelVolume        ; 8DA7
B184_8DAA:
    INC SndChanVolume,X         ; 8DAA
    RTS                         ; 8DAD
B184_8DAE:
    LDA SndChanFlags,X          ; 8DAE
    AND #$02                    ; 8DB1
    BNE B184_8DFF               ; 8DB3
CheckNoteRelease:
; when the note time left $0C13 drops below $0CB3, sets the release bits (bits 1-2 of $0C25)
    LDA SndChanFlags,X          ; 8DB5
    AND #$06                    ; 8DB8
    CMP #$06                    ; 8DBA
    BEQ B184_8DF2               ; 8DBC
    LDA SndNoteTimer,X          ; 8DBE
    CMP SndReleaseTime,X        ; 8DC1
    BCS B184_8DF2               ; 8DC4
    LDA SndChanFlags,X          ; 8DC6
    ORA #$06                    ; 8DC9
    STA SndChanFlags,X          ; 8DCB
    LDA SndAltDuty,X            ; 8DCE
    AND #$0C                    ; 8DD1
    BNE B184_8DF3               ; 8DD3
    JMP SetAltDutyFlagFromBit1  ; 8DD5
SetAltDutyFlagFromBit1:
; sound driver: sets $0C84,X bit 5 when bit 1 of $0CCB,X is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8DD8
    AND #$02                    ; 8DDB
    BEQ B184_8DE7               ; 8DDD
    LDA SndChanMode,X           ; 8DDF
    ORA #$20                    ; 8DE2
    STA SndChanMode,X           ; 8DE4
B184_8DE7:
    RTS                         ; 8DE7
B184_8DE8:
    LDA SndChanFlags,X          ; 8DE8
    ORA #$04                    ; 8DEB
    AND #$FD                    ; 8DED
    STA SndChanFlags,X          ; 8DEF
B184_8DF2:
    RTS                         ; 8DF2
B184_8DF3:
    LSR A                       ; 8DF3
    LSR A                       ; 8DF4
    STA SndPtr                  ; 8DF5
    JSR SetAltDutyFlagFromBit1  ; 8DF7
    LDA SndPtr                  ; 8DFA
    JMP SetChannelVolume        ; 8DFC
B184_8DFF:
    LDA SndEchoMode,X           ; 8DFF
    BMI B184_8E2E               ; 8E02
    STY SndPtr                  ; 8E04
    LDA SndEchoMode,X           ; 8E06
    AND #$0F                    ; 8E09
    STA SndScratch              ; 8E0B
    LDA SndPeriodHistIndex,X    ; 8E0D
    SEC                         ; 8E10
    SBC #$01                    ; 8E11
    AND #$03                    ; 8E13
    SEC                         ; 8E15
    SBC SndScratch              ; 8E16
    AND #$03                    ; 8E18
    CPX #$01                    ; 8E1A
    BNE B184_8E20               ; 8E1C
    ORA #$04                    ; 8E1E
B184_8E20:
    TAY                         ; 8E20
    LDA SndPeriodHistLo,Y       ; 8E21
    STA SndPeriod               ; 8E24
    LDA SndPeriodHistHi,Y       ; 8E26
    STA SndPeriod+1             ; 8E29
    JSR WritePeriodRegisters    ; 8E2B
B184_8E2E:
    LDA SndAltDuty,X            ; 8E2E
    AND #$0C                    ; 8E31
    BNE B184_8DF2               ; 8E33
    LDA SndVolEnvelope,X        ; 8E35
    BMI B184_8E5F               ; 8E38
    LDA SndVolEnvStep,X         ; 8E3A
    BMI B184_8E5F               ; 8E3D
    DEC SndFadeTimer,X          ; 8E3F
    BEQ B184_8E47               ; 8E42
    JMP StepVolumeEnvelope      ; 8E44
B184_8E47:
    INC SndVolumeDrop,X         ; 8E47
    LDA SndVolumeDrop,X         ; 8E4A
    CMP #$10                    ; 8E4D
    BCC B184_8E56               ; 8E4F
    LDA #$0F                    ; 8E51
    STA SndVolumeDrop,X         ; 8E53
B184_8E56:
    LDA SndFadeRate,X           ; 8E56
    STA SndFadeTimer,X          ; 8E59
    JMP StepVolumeEnvelope      ; 8E5C
B184_8E5F:
    DEC SndFadeTimer,X          ; 8E5F
    BNE B184_8DF2               ; 8E62
    LDA SndFadeRate,X           ; 8E64
    STA SndFadeTimer,X          ; 8E67
    DEC SndChanVolume,X         ; 8E6A
    BMI B184_8E78               ; 8E6D
    LDA #$01                    ; 8E6F
    CMP SndChanVolume,X         ; 8E71
    BEQ B184_8E78               ; 8E74
    BCS B184_8E7E               ; 8E76
B184_8E78:
    LDA SndChanVolume,X         ; 8E78
    JMP ApplyChannelVolume      ; 8E7B
B184_8E7E:
    INC SndChanVolume,X         ; 8E7E
    RTS                         ; 8E81
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 8E82
    ASL A                       ; 8E85
    TAY                         ; 8E86
    LDA B184_87C1,Y             ; 8E87
    STA SndPtr                  ; 8E8A
    INY                         ; 8E8C
    LDA B184_87C1,Y             ; 8E8D
    STA SndPtr+1                ; 8E90
    LDA SndPitchEnvStep,X       ; 8E92
    TAY                         ; 8E95
    LDA (SndPtr),Y              ; 8E96
    CMP #$FB                    ; 8E98
    BCS B184_8F0E               ; 8E9A
    CMP #$10                    ; 8E9C
    BCC B184_8EA7               ; 8E9E
    LSR A                       ; 8EA0
    LSR A                       ; 8EA1
    LSR A                       ; 8EA2
    LSR A                       ; 8EA3
    STA SndPitchEnvDelay,X      ; 8EA4
B184_8EA7:
    INC SndPitchEnvStep,X       ; 8EA7
    LDA (SndPtr),Y              ; 8EAA
    AND #$0F                    ; 8EAC
    STA SndPtr                  ; 8EAE
    CMP #$08                    ; 8EB0
    BCS B184_8EBB               ; 8EB2
    JSR ScalePitchStep          ; 8EB4
    JSR AddPitchStep            ; 8EB7
    RTS                         ; 8EBA
B184_8EBB:
    LDA #$10                    ; 8EBB
    SEC                         ; 8EBD
    SBC SndPtr                  ; 8EBE
    STA SndPtr                  ; 8EC0
    JSR ScalePitchStep          ; 8EC2
    JSR SubtractPitchStep       ; 8EC5
    RTS                         ; 8EC8
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8EC9
    TAX                         ; 8ECC
    LDA SndPtr                  ; 8ECD
B184_8ECF:
    DEX                         ; 8ECF
    BEQ B184_8ED8               ; 8ED0
    CLC                         ; 8ED2
    ADC SndPtr                  ; 8ED3
    JMP B184_8ECF               ; 8ED5
B184_8ED8:
    LDX SndCurChannel           ; 8ED8
    STA SndPtr                  ; 8EDB
    RTS                         ; 8EDD
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8EDE
    ADC SndNotePeriodLo,X       ; 8EDF
    STA SndPeriod               ; 8EE2
    BCC B184_8EEE               ; 8EE4
    LDA SndNotePeriodHi,X       ; 8EE6
    STA SndPeriod+1             ; 8EE9
    INC SndPeriod+1             ; 8EEB
    RTS                         ; 8EED
B184_8EEE:
    LDA SndNotePeriodHi,X       ; 8EEE
    STA SndPeriod+1             ; 8EF1
    RTS                         ; 8EF3
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8EF4
    SEC                         ; 8EF7
    SBC SndPtr                  ; 8EF8
    BCS B184_8F06               ; 8EFA
    STA SndPeriod               ; 8EFC
    LDA SndNotePeriodHi,X       ; 8EFE
    STA SndPeriod+1             ; 8F01
    DEC SndPeriod+1             ; 8F03
    RTS                         ; 8F05
B184_8F06:
    STA SndPeriod               ; 8F06
    LDA SndNotePeriodHi,X       ; 8F08
    STA SndPeriod+1             ; 8F0B
    RTS                         ; 8F0D
B184_8F0E:
    CMP #$FE                    ; 8F0E
    BEQ B184_8F20               ; 8F10
    BCS B184_8F45               ; 8F12
    INC SndPitchEnvStep,X       ; 8F14
    LDA SndPitchEnvStep,X       ; 8F17
    STA SndPitchEnvLoopStep,X   ; 8F1A
    JMP UpdatePitchEnvelope     ; 8F1D
B184_8F20:
    INY                         ; 8F20
    INC SndPitchEnvLoopCount,X  ; 8F21
    LDA (SndPtr),Y              ; 8F24
    CMP SndPitchEnvLoopCount,X  ; 8F26
    BNE B184_8F3C               ; 8F29
    LDA #$00                    ; 8F2B
    STA SndPitchEnvLoopCount,X  ; 8F2D
    STA SndPitchEnvLoopStep,X   ; 8F30
    INC SndPitchEnvStep,X       ; 8F33
    INC SndPitchEnvStep,X       ; 8F36
    JMP UpdatePitchEnvelope     ; 8F39
B184_8F3C:
    LDA SndPitchEnvLoopStep,X   ; 8F3C
    STA SndPitchEnvStep,X       ; 8F3F
    JMP UpdatePitchEnvelope     ; 8F42
B184_8F45:
    LDA #$FF                    ; 8F45
    STA SndPitchEnvDelay,X      ; 8F47
    RTS                         ; 8F4A
RunSoundStream:
; bit 0 of $0C25 picks one of the two command parsers for the stream at ($92)
    LSR A                       ; 8F4B
    BCC ParseCommandsFormat0    ; 8F4C
    JMP ParseCommandsFormat1    ; 8F4E
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 8F51
    CMP #$03                    ; 8F54
    BEQ B184_8F7E               ; 8F56
    LDA (SndStreamPtr),Y        ; 8F58
    AND #$F0                    ; 8F5A
    CMP #$C0                    ; 8F5C
    BCS B184_8F63               ; 8F5E
    JMP StartNote               ; 8F60
B184_8F63:
    AND #$30                    ; 8F63
    LSR A                       ; 8F65
    LSR A                       ; 8F66
    LSR A                       ; 8F67
    TAX                         ; 8F68
    LDA B184_875D,X             ; 8F69
    STA SndPtr                  ; 8F6C
    INX                         ; 8F6E
    LDA B184_875D,X             ; 8F6F
    STA SndPtr+1                ; 8F72
    LDX SndCurChannel           ; 8F74
    LDA (SndStreamPtr),Y        ; 8F77
    AND #$0F                    ; 8F79
    JMP (SndPtr)                ; 8F7B
B184_8F7E:
    LDA (SndStreamPtr),Y        ; 8F7E
    AND #$F0                    ; 8F80
    CMP #$F0                    ; 8F82
    BNE B184_8F94               ; 8F84
    LDA (SndStreamPtr),Y        ; 8F86
    AND #$0F                    ; 8F88
    CMP #$0B                    ; 8F8A
    BCS B184_8F91               ; 8F8C
    JMP SetNoteDuration         ; 8F8E
B184_8F91:
    JMP RunStreamControl        ; 8F91
B184_8F94:
    CMP #$E0                    ; 8F94
    BEQ B184_8FDA               ; 8F96
    CMP #$D0                    ; 8F98
    BEQ B184_8F9F               ; 8F9A
    JMP SetNoteDuration         ; 8F9C
B184_8F9F:
    LDA (SndStreamPtr),Y        ; 8F9F
    AND #$0F                    ; 8FA1
    STA SndChanTempo,X          ; 8FA3
    LDA SndChanFlags,X          ; 8FA6
    AND #$7F                    ; 8FA9
    STA SndChanFlags,X          ; 8FAB
    INY                         ; 8FAE
    JMP B184_8F7E               ; 8FAF
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8FB2
    LSR A                       ; 8FB4
    LSR A                       ; 8FB5
    LSR A                       ; 8FB6
    LSR A                       ; 8FB7
    CMP #$0F                    ; 8FB8
    BNE B184_8FC2               ; 8FBA
    LDA #$0F                    ; 8FBC
    STA SND_CHN                 ; 8FBE
    RTS                         ; 8FC1
B184_8FC2:
    CMP #$0C                    ; 8FC2
    BNE B184_8FC7               ; 8FC4
    RTS                         ; 8FC6
B184_8FC7:
    TAX                         ; 8FC7
    LDA SndChanFlags+3          ; 8FC8
    BMI B184_9005               ; 8FCB
    LDA B184_8737,X             ; 8FCD
    LDX SndCurChannel           ; 8FD0
    CMP #$37                    ; 8FD3
    BCS PlayDmcSample           ; 8FD5
    JMP PlayDrumSound           ; 8FD7
B184_8FDA:
    LDA SndChanFlags,X          ; 8FDA
    ORA #$80                    ; 8FDD
    STA SndChanFlags,X          ; 8FDF
    LDA (SndStreamPtr),Y        ; 8FE2
    AND #$0F                    ; 8FE4
    CMP #$04                    ; 8FE6
    BNE B184_8FF3               ; 8FE8
    LDA #$03                    ; 8FEA
    STA SndDrumKitOffset        ; 8FEC
B184_8FEF:
    INY                         ; 8FEF
    JMP B184_8F7E               ; 8FF0
B184_8FF3:
    CMP #$03                    ; 8FF3
    BNE B184_8FFC               ; 8FF5
    LDA #$0F                    ; 8FF7
    STA SndDrumKitOffset        ; 8FF9
B184_8FFC:
    BNE B184_8FEF               ; 8FFC
    LDA #$1B                    ; 8FFE
    .byte $8D,$96,$0C,$D0,$EA
B184_9005:
    TXA                         ; 9005
    CLC                         ; 9006
    ADC SndDrumKitOffset        ; 9007
    BNE B184_9015               ; 900A
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 900C
    SBC #$35                    ; 900D
    STA SndCurSound             ; 900F
    LDA SndCurSound             ; 9012
B184_9015:
    ASL A                       ; 9015
    ASL A                       ; 9016
    TAX                         ; 9017
    LDA #$0F                    ; 9018
    STA SND_CHN                 ; 901A
    LDA B184_898B,X             ; 901D
    STA DMC_FREQ                ; 9020
    LDA B184_898C,X             ; 9023
    STA DMC_RAW                 ; 9026
    LDA B184_898D,X             ; 9029
    STA DMC_START               ; 902C
    LDA B184_898E,X             ; 902F
    STA DMC_LEN                 ; 9032
    LDA #$1F                    ; 9035
    STA SND_CHN                 ; 9037
    LDX #$03                    ; 903A
    RTS                         ; 903C
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 903D
    CMP #$E6                    ; 903F
    BCS B184_9046               ; 9041
    JMP B184_905B               ; 9043
B184_9046:
    CMP #$F0                    ; 9046
    BCC B184_9057               ; 9048
    AND #$0F                    ; 904A
    CMP #$0B                    ; 904C
    BCC B184_9053               ; 904E
    JMP RunStreamControl        ; 9050
B184_9053:
    LDA (SndStreamPtr),Y        ; 9053
    BNE B184_905B               ; 9055
B184_9057:
    CPX #$05                    ; 9057
    BEQ B184_905B               ; 9059
B184_905B:
    AND #$F0                    ; 905B
    CMP #$00                    ; 905D
    BNE B184_90D4               ; 905F
    LDA (SndStreamPtr),Y        ; 9061
    AND #$0F                    ; 9063
    BNE B184_906A               ; 9065
    JMP B184_90D4               ; 9067
B184_906A:
    STA SndChanTempo,X          ; 906A
    LDA SndChanFlags,X          ; 906D
    AND #$F9                    ; 9070
    STA SndChanFlags,X          ; 9072
    INY                         ; 9075
    LDA (SndStreamPtr),Y        ; 9076
    CPX #$02                    ; 9078
    BEQ B184_90C2               ; 907A
    CPX #$05                    ; 907C
    BNE B184_9088               ; 907E
    LDA #$30                    ; 9080
    STA SndChanDuty,X           ; 9082
    JMP B184_90CC               ; 9085
B184_9088:
    STA SndChanDuty,X           ; 9088
    INY                         ; 908B
    LDA (SndStreamPtr),Y        ; 908C
    CMP #$88                    ; 908E
    BEQ B184_90B5               ; 9090
    LDA SndChanFlags,X          ; 9092
    ORA #$80                    ; 9095
    STA SndChanFlags,X          ; 9097
    LDA (SndStreamPtr),Y        ; 909A
B184_909C:
    CPX #$04                    ; 909C
    BNE B184_90A3               ; 909E
    STA SndSweepCh4             ; 90A0
B184_90A3:
    JSR GetChannelRegister      ; 90A3
    BCS B184_90AE               ; 90A6
    STA SQ1_SWEEP,X             ; 90A8
    JSR SoundRegisterDelay      ; 90AB
B184_90AE:
    LDX SndCurChannel           ; 90AE
    INY                         ; 90B1
B184_90B2:
    JMP ParseCommandsFormat1    ; 90B2
B184_90B5:
    LDA SndChanFlags,X          ; 90B5
    AND #$7F                    ; 90B8
    STA SndChanFlags,X          ; 90BA
    LDA #$7F                    ; 90BD
    JMP B184_909C               ; 90BF
B184_90C2:
    STA TRI_LINEAR              ; 90C2
    JSR SoundRegisterDelay      ; 90C5
    INY                         ; 90C8
    JMP ParseCommandsFormat1    ; 90C9
B184_90CC:
    CMP #$00                    ; 90CC
    BNE B184_90B2               ; 90CE
    INY                         ; 90D0
    JMP ParseCommandsFormat1    ; 90D1
B184_90D4:
    CPX #$05                    ; 90D4
    BNE B184_90DF               ; 90D6
    LDA (SndStreamPtr),Y        ; 90D8
    CMP #$10                    ; 90DA
    BNE B184_90DF               ; 90DC
    INY                         ; 90DE
B184_90DF:
    LDA SndChanTempo,X          ; 90DF
    STA SndNoteTimer,X          ; 90E2
    LDA (SndStreamPtr),Y        ; 90E5
    CPX #$02                    ; 90E7
    BEQ B184_910E               ; 90E9
    LSR A                       ; 90EB
    LSR A                       ; 90EC
    LSR A                       ; 90ED
    LSR A                       ; 90EE
    STA SndNoteLevel,X          ; 90EF
    CPX #$05                    ; 90F2
    BEQ B184_9100               ; 90F4
    LDA SndChanDuty,X           ; 90F6
    AND #$10                    ; 90F9
    BEQ B184_912A               ; 90FB
    LDA SndNoteLevel,X          ; 90FD
B184_9100:
    ORA SndChanDuty,X           ; 9100
B184_9103:
    JSR GetChannelRegister      ; 9103
    BCS B184_910E               ; 9106
    STA SQ1_VOL,X               ; 9108
    JSR SoundRegisterDelay      ; 910B
B184_910E:
    LDX SndCurChannel           ; 910E
    LDA (SndStreamPtr),Y        ; 9111
    AND #$0F                    ; 9113
    CPX #$05                    ; 9115
    BEQ B184_9122               ; 9117
    STA SndPeriod+1             ; 9119
    LDA (SndStreamPtr),Y        ; 911B
    BEQ B184_9122               ; 911D
    INY                         ; 911F
    LDA (SndStreamPtr),Y        ; 9120
B184_9122:
    STA SndPeriod               ; 9122
    JSR WriteChannelPeriod      ; 9124
    JMP SaveStreamPointer       ; 9127
B184_912A:
    LDA SndChanDuty,X           ; 912A
    JMP B184_9103               ; 912D
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 9130
    AND #$0F                    ; 9132
    TAX                         ; 9134
    INX                         ; 9135
    LDA #$00                    ; 9136
    STA SndTriangleTick         ; 9138
    LDA SndNoteLevel+2          ; 913B
    STA SndPtr                  ; 913E
    BEQ B184_9159               ; 9140
    CMP #$80                    ; 9142
    BCS B184_9170               ; 9144
    INC SndPtr                  ; 9146
    LDA SndPtr                  ; 9148
B184_914A:
    DEX                         ; 914A
    BEQ B184_9155               ; 914B
    CLC                         ; 914D
    ADC SndPtr                  ; 914E
    BCS B184_9159               ; 9150
    JMP B184_914A               ; 9152
B184_9155:
    CMP #$80                    ; 9155
    BCC B184_915B               ; 9157
B184_9159:
    LDA #$90                    ; 9159
B184_915B:
    STA TRI_LINEAR              ; 915B
    JSR SoundRegisterDelay      ; 915E
    STA SndTriLinear            ; 9161
    LDX SndCurChannel           ; 9164
    LDA SndChanMode,X           ; 9167
    BPL B184_916D               ; 916A
    RTS                         ; 916C
B184_916D:
    JMP SetNotePeriod           ; 916D
B184_9170:
    SEC                         ; 9170
    SBC #$80                    ; 9171
    JMP B184_915B               ; 9173
B184_9176:
    LDA #$01                    ; 9176
    STA SndVolEnvDelay,X        ; 9178
    LDA SndNoteLevel,X          ; 917B
    JSR SetChannelVolume        ; 917E
    LDA SndVolEnvelope,X        ; 9181
    AND #$0F                    ; 9184
    STA SndVolEnvStep,X         ; 9186
    LDA SndChanFlags,X          ; 9189
    AND #$BB                    ; 918C
    ORA #$02                    ; 918E
    STA SndChanFlags,X          ; 9190
    LDA SndChanMode,X           ; 9193
    AND #$DF                    ; 9196
    STA SndChanMode,X           ; 9198
    JMP SetNotePeriod           ; 919B
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 919E
    AND #$DF                    ; 91A1
    STA SndChanMode,X           ; 91A3
    LDA SndAltDuty,X            ; 91A6
    LSR A                       ; 91A9
    BCC B184_91B4               ; 91AA
    LDA SndChanMode,X           ; 91AC
    ORA #$20                    ; 91AF
    STA SndChanMode,X           ; 91B1
B184_91B4:
    RTS                         ; 91B4
B184_91B5:
    AND #$7F                    ; 91B5
    STA SndScratch              ; 91B7
    TXA                         ; 91B9
    SEC                         ; 91BA
    SBC SndScratch              ; 91BB
    BCS B184_9227               ; 91BD
    SEC                         ; 91BF
    SBC #$E8                    ; 91C0
    TAX                         ; 91C2
    LDA B184_8765,X             ; 91C3
    STA SndPeriod               ; 91C6
    INX                         ; 91C8
    LDA B184_8765,X             ; 91C9
    STA SndPeriod+1             ; 91CC
    JMP B184_9233               ; 91CE
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave $0C9D, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 91D1
    CPX #$02                    ; 91D4
    BNE B184_91DB               ; 91D6
    JMP StartTriangleNote       ; 91D8
B184_91DB:
    JSR SetAltDutyFlagFromBit0  ; 91DB
    LDA SndVolEnvelope,X        ; 91DE
    BMI B184_9176               ; 91E1
    LDA #$00                    ; 91E3
    STA SndVolumeDrop,X         ; 91E5
    STA SndVolEnvStep,X         ; 91E8
    STA SndVolEnvLoopStep,X     ; 91EB
    STA SndVolEnvLoopCount,X    ; 91EE
    STA SndVolEnvDelay,X        ; 91F1
    INC SndVolEnvDelay,X        ; 91F4
    STY SndScratch              ; 91F7
    JSR StepVolumeEnvelope      ; 91F9
    LDY SndScratch              ; 91FC
    LDA SndChanFlags,X          ; 91FE
    AND #$B9                    ; 9201
    STA SndChanFlags,X          ; 9203
    LDA SndChanMode,X           ; 9206
    AND #$DF                    ; 9209
    STA SndChanMode,X           ; 920B
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 920E
    AND #$F0                    ; 9210
    LSR A                       ; 9212
    LSR A                       ; 9213
    LSR A                       ; 9214
    TAX                         ; 9215
    TYA                         ; 9216
    PHA                         ; 9217
    LDY SndCurChannel           ; 9218
    LDA SndTranspose,Y          ; 921B
    BEQ B184_9228               ; 921E
    BMI B184_91B5               ; 9220
    TXA                         ; 9222
    CLC                         ; 9223
    ADC SndTranspose,Y          ; 9224
B184_9227:
    TAX                         ; 9227
B184_9228:
    LDA B184_877D,X             ; 9228
    STA SndPeriod               ; 922B
    INX                         ; 922D
    LDA B184_877D,X             ; 922E
    STA SndPeriod+1             ; 9231
B184_9233:
    PLA                         ; 9233
    TAY                         ; 9234
    LDX SndCurChannel           ; 9235
    LDA SndOctave,X             ; 9238
    TAX                         ; 923B
B184_923C:
    CPX #$05                    ; 923C
    BEQ B184_9247               ; 923E
    LSR SndPeriod+1             ; 9240
    ROR SndPeriod               ; 9242
    INX                         ; 9244
    BNE B184_923C               ; 9245
B184_9247:
    LDX SndCurChannel           ; 9247
    LDA SndPeriod               ; 924A
    STA SndNotePeriodLo,X       ; 924C
    LDA SndPeriod+1             ; 924F
    STA SndNotePeriodHi,X       ; 9251
    CPX #$02                    ; 9254
    BEQ B184_9273               ; 9256
    LDA SndEchoMode,X           ; 9258
    BMI B184_9260               ; 925B
    JSR StorePeriodHistory      ; 925D
B184_9260:
    LDA SndChanMode,X           ; 9260
    AND #$10                    ; 9263
    BEQ B184_9273               ; 9265
    LDA SndPitchEnvDelaySet,X   ; 9267
    BNE B184_9273               ; 926A
    TYA                         ; 926C
    PHA                         ; 926D
    JSR UpdatePitchEnvelope     ; 926E
    PLA                         ; 9271
    TAY                         ; 9272
B184_9273:
    JSR WriteChannelPeriod      ; 9273
    JMP SaveStreamPointer       ; 9276
WriteChannelPeriod:
; period $9E/$9F to the channel's period registers (high byte only when it changed)
    CPX #$05                    ; 9279
    BEQ WritePeriodRegisters    ; 927B
    JSR ApplyPitchOffset        ; 927D
    CPX #$02                    ; 9280
    BEQ WritePeriodRegisters    ; 9282
    LDA SndChanMode,X           ; 9284
    AND #$10                    ; 9287
    BEQ B184_9293               ; 9289
    LDA SndPitchEnvDelay,X      ; 928B
    CMP #$FF                    ; 928E
    BNE B184_9293               ; 9290
    RTS                         ; 9292
B184_9293:
    LDA SndPeriod+1             ; 9293
    CMP SndPeriodHiLast,X       ; 9295
    BNE B184_92AC               ; 9298
    LDA SndChanFlags,X          ; 929A
    AND #$81                    ; 929D
    CMP #$81                    ; 929F
    BEQ WritePeriodRegisters    ; 92A1
    LDA SndChanDuty,X           ; 92A3
    AND #$10                    ; 92A6
    BNE B184_92BC               ; 92A8
WritePeriodRegisters:
; sound driver: period $9F (with $08, kept in $0C67,X) and $9E (kept in $0CBB,X for the squares) to the channel's APU timer registers, without the checks of WriteChannelPeriod (second entry of it)
    LDA SndPeriod+1             ; 92AA
B184_92AC:
    STA SndPeriodHiLast,X       ; 92AC
    ORA #$08                    ; 92AF
    JSR GetChannelRegister      ; 92B1
    BCS B184_92BC               ; 92B4
    STA SQ1_HI,X                ; 92B6
    JSR SoundRegisterDelay      ; 92B9
B184_92BC:
    LDA SndPeriod               ; 92BC
    LDX SndCurChannel           ; 92BE
    CPX #$02                    ; 92C1
    BCS B184_92C8               ; 92C3
    STA SndPeriodLoLast,X       ; 92C5
B184_92C8:
    JSR GetChannelRegister      ; 92C8
    BCS B184_92D3               ; 92CB
    STA SQ1_LO,X                ; 92CD
    JSR SoundRegisterDelay      ; 92D0
B184_92D3:
    LDX SndCurChannel           ; 92D3
    RTS                         ; 92D6
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 92D7
    LDA SndPeriodHistIndex,X    ; 92D9
    CPX #$01                    ; 92DC
    BNE B184_92E2               ; 92DE
    ORA #$04                    ; 92E0
B184_92E2:
    TAY                         ; 92E2
    LDA SndPeriod+1             ; 92E3
    STA SndPeriodHistHi,Y       ; 92E5
    LDA SndPeriod               ; 92E8
    STA SndPeriodHistLo,Y       ; 92EA
    LDA SndEchoMode,X           ; 92ED
    AND #$40                    ; 92F0
    BEQ B184_930F               ; 92F2
    LDA SndEchoMode,X           ; 92F4
    AND #$BF                    ; 92F7
    STA SndEchoMode,X           ; 92F9
    LDA #$03                    ; 92FC
    STA SndScratch              ; 92FE
B184_9300:
    INY                         ; 9300
    LDA SndPeriod+1             ; 9301
    STA SndPeriodHistHi,Y       ; 9303
    LDA SndPeriod               ; 9306
    STA SndPeriodHistLo,Y       ; 9308
    DEC SndScratch              ; 930B
    BNE B184_9300               ; 930D
B184_930F:
    LDY SndPtr                  ; 930F
    INC SndPeriodHistIndex,X    ; 9311
    LDA SndPeriodHistIndex,X    ; 9314
    AND #$03                    ; 9317
    STA SndPeriodHistIndex,X    ; 9319
    RTS                         ; 931C
ApplyPitchOffset:
; adds the channel's pitch offset $0C98 (bit 7 picks the direction) to the period $9E/$9F
    LDA SndPeriodOffset,X       ; 931D
    STA SndPtr                  ; 9320
    BEQ B184_9335               ; 9322
    BPL B184_9336               ; 9324
    AND #$7F                    ; 9326
    STA SndPtr                  ; 9328
    LDA SndPeriod               ; 932A
    CLC                         ; 932C
    ADC SndPtr                  ; 932D
    STA SndPeriod               ; 932F
    BCC B184_9335               ; 9331
    INC SndPeriod+1             ; 9333
B184_9335:
    RTS                         ; 9335
B184_9336:
    LDA SndPeriod               ; 9336
    SEC                         ; 9338
    SBC SndPtr                  ; 9339
    STA SndPeriod               ; 933B
    BCS B184_9341               ; 933D
    DEC SndPeriod+1             ; 933F
B184_9341:
    RTS                         ; 9341
B184_9342:
    JSR SaveStreamPointer       ; 9342
    DEY                         ; 9345
    JMP PlayDrumNote            ; 9346
SetNoteDuration:
; note time $0C13 = $0C1F times the command's low nibble; sets the release time $0CB3
    LDA (SndStreamPtr),Y        ; 9349
    AND #$0F                    ; 934B
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 934D
    BEQ B184_935E               ; 934F
    LDA SndChanTempo,X          ; 9351
B184_9354:
    CLC                         ; 9354
    ADC SndChanTempo,X          ; 9355
    DEC SndPtr                  ; 9358
    BNE B184_9354               ; 935A
    BEQ B184_9361               ; 935C
B184_935E:
    LDA SndChanTempo,X          ; 935E
B184_9361:
    STA SndNoteTimer,X          ; 9361
    CPX #$02                    ; 9364
    BCS B184_9383               ; 9366
    LDA SndChanMode,X           ; 9368
    AND #$10                    ; 936B
    BEQ B184_9383               ; 936D
    LDA SndPitchEnvDelaySet,X   ; 936F
    STA SndPitchEnvDelay,X      ; 9372
    INC SndPitchEnvDelay,X      ; 9375
    LDA #$00                    ; 9378
    STA SndPitchEnvStep,X       ; 937A
    STA SndPitchEnvLoopCount,X  ; 937D
    STA SndPitchEnvLoopStep,X   ; 9380
B184_9383:
    CPX #$02                    ; 9383
    BEQ B184_9399               ; 9385
    CPX #$03                    ; 9387
    BEQ B184_9342               ; 9389
    LDA SndReleaseFraction,X    ; 938B
    JSR ScaleNoteTime           ; 938E
    STA SndReleaseTime,X        ; 9391
    LDA #$01                    ; 9394
    STA SndFadeTimer,X          ; 9396
B184_9399:
    RTS                         ; 9399
ScaleNoteTime:
; ($0C13 times the low nibble of A) divided by 16
    AND #$0F                    ; 939A
    STA SndPtr                  ; 939C
    LDA #$00                    ; 939E
    STA SndScratch              ; 93A0
    STA SndScratch+1            ; 93A2
B184_93A4:
    DEC SndPtr                  ; 93A4
    BMI B184_93B6               ; 93A6
    CLC                         ; 93A8
    LDA SndNoteTimer,X          ; 93A9
    ADC SndScratch              ; 93AC
    STA SndScratch              ; 93AE
    BCC B184_93A4               ; 93B0
    INC SndScratch+1            ; 93B2
    BNE B184_93A4               ; 93B4
B184_93B6:
    ASL A                       ; 93B6
    ROL SndScratch+1            ; 93B7
    ASL A                       ; 93B9
    ROL SndScratch+1            ; 93BA
    ASL A                       ; 93BC
    ROL SndScratch+1            ; 93BD
    ASL A                       ; 93BF
    ROL SndScratch+1            ; 93C0
    LDA SndScratch+1            ; 93C2
    RTS                         ; 93C4
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4 ($0C1D)
    PHA                         ; 93C5
    CPX #$00                    ; 93C6
    BEQ B184_93D1               ; 93C8
B184_93CA:
    CLC                         ; 93CA
B184_93CB:
    LDA B184_8743,X             ; 93CB
    TAX                         ; 93CE
    PLA                         ; 93CF
    RTS                         ; 93D0
B184_93D1:
    LDA SndChanSound+4          ; 93D1
    BEQ B184_93CA               ; 93D4
    SEC                         ; 93D6
    BNE B184_93CB               ; 93D7
B184_93D9:
    JSR SetNoteLength           ; 93D9
    LDA #$00                    ; 93DC
    CPX #$02                    ; 93DE
    BNE B184_93E8               ; 93E0
    JSR SilenceTriangle         ; 93E2
    JMP B184_93F5               ; 93E5
B184_93E8:
    LDA #$30                    ; 93E8
    JSR GetChannelRegister      ; 93EA
    BCS B184_93F5               ; 93ED
    STA SQ1_VOL,X               ; 93EF
    JSR SoundRegisterDelay      ; 93F2
B184_93F5:
    LDX SndCurChannel           ; 93F5
    LDA SndChanFlags,X          ; 93F8
    ORA #$40                    ; 93FB
    STA SndChanFlags,X          ; 93FD
    JMP SaveStreamPointer       ; 9400
B184_9403:
    STA SndChanTempo,X          ; 9403
    INY                         ; 9406
    LDA (SndStreamPtr),Y        ; 9407
    CPX #$02                    ; 9409
    BEQ B184_9462               ; 940B
    AND #$F0                    ; 940D
    STA SndChanDuty,X           ; 940F
    LDA (SndStreamPtr),Y        ; 9412
    AND #$0F                    ; 9414
    STA SndNoteLevel,X          ; 9416
    INY                         ; 9419
    LDA (SndStreamPtr),Y        ; 941A
    AND #$40                    ; 941C
    BNE B184_9425               ; 941E
    LDA (SndStreamPtr),Y        ; 9420
    JMP B184_9431               ; 9422
B184_9425:
    LDA SndChanMode,X           ; 9425
    ORA #$80                    ; 9428
    STA SndChanMode,X           ; 942A
    LDA (SndStreamPtr),Y        ; 942D
    AND #$BF                    ; 942F
B184_9431:
    STA SndVolEnvelope,X        ; 9431
    BPL B184_943A               ; 9434
    LDA #$00                    ; 9436
    BEQ B184_943D               ; 9438
B184_943A:
    LDA SndNoteLevel,X          ; 943A
B184_943D:
    STA SndVolumeLimit,X        ; 943D
    INY                         ; 9440
B184_9441:
    LDA (SndStreamPtr),Y        ; 9441
    AND #$0F                    ; 9443
    STA SndReleaseFraction,X    ; 9445
    LDA (SndStreamPtr),Y        ; 9448
    LSR A                       ; 944A
    LSR A                       ; 944B
    LSR A                       ; 944C
    LSR A                       ; 944D
    STA SndFadeRate,X           ; 944E
    LDA SndFadeRate,X           ; 9451
    BNE B184_945B               ; 9454
    LDA #$01                    ; 9456
    STA SndFadeRate,X           ; 9458
B184_945B:
    STA SndFadeTimer,X          ; 945B
    INY                         ; 945E
    JMP ParseCommandsFormat0    ; 945F
B184_9462:
    STA SndNoteLevel+2          ; 9462
    INY                         ; 9465
    JMP ParseCommandsFormat0    ; 9466
B184_9469:
    STA SndPtr                  ; 9469
    LDA SndChanMode,X           ; 946B
    AND #$7F                    ; 946E
    STA SndChanMode,X           ; 9470
    LDA SndPtr                  ; 9473
    CMP #$06                    ; 9475
    BCS B184_9480               ; 9477
    STA SndOctave,X             ; 9479
    INY                         ; 947C
    JMP ParseCommandsFormat0    ; 947D
B184_9480:
    AND #$0F                    ; 9480
    SEC                         ; 9482
    SBC #$06                    ; 9483
    ASL A                       ; 9485
    TAX                         ; 9486
    LDA B184_9498,X             ; 9487
    STA SndPtr                  ; 948A
    INX                         ; 948C
    LDA B184_9498,X             ; 948D
    STA SndPtr+1                ; 9490
    LDX SndCurChannel           ; 9492
    JMP (SndPtr)                ; 9495
B184_9498:
; data region $309498-$3094AB (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $9480)
    .addr B184_94AC             ; 9498
    .addr B184_94C3             ; 949A
    .addr B184_94D5             ; 949C
    .addr B184_94D9             ; 949E
    .addr B184_950B             ; 94A0
    .addr B184_951E             ; 94A2
    .addr B184_956E             ; 94A4
    .addr B184_959E             ; 94A6
    .addr B184_95AB             ; 94A8
    .addr B184_959E             ; 94AA
B184_94AC:
; data region $3094AC-$3094D8 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9480
    INY                         ; 94AC
    LDA (SndStreamPtr),Y        ; 94AD
    STA SndChanTempo,X          ; 94AF
    LDA SndChanMode,X           ; 94B2
    BPL B184_94BF               ; 94B5
    LDA SndChanTempo,X          ; 94B7
    AND #$0F                    ; 94BA
    STA SndChanTempo,X          ; 94BC
B184_94BF:
    INY                         ; 94BF
    JMP ParseCommandsFormat0    ; 94C0
B184_94C3:
    INY                         ; 94C3
    LDA (SndStreamPtr),Y        ; 94C4
    STA SndVolEnvelope,X        ; 94C6
    LDA SndChanMode,X           ; 94C9
    AND #$7F                    ; 94CC
    STA SndChanMode,X           ; 94CE
    INY                         ; 94D1
    JMP ParseCommandsFormat0    ; 94D2
B184_94D5:
    INY                         ; 94D5
    JMP B184_9441               ; 94D6
B184_94D9:
    INY                         ; 94D9
    LDA (SndStreamPtr),Y        ; 94DA
    BEQ B184_94F3               ; 94DC
    AND #$0F                    ; 94DE
    BEQ B184_9503               ; 94E0
    LDA (SndStreamPtr),Y        ; 94E2
    STA SndAltDuty,X            ; 94E4
    LDA SndChanMode,X           ; 94E7
    ORA #$20                    ; 94EA
    STA SndChanMode,X           ; 94EC
B184_94EF:
    INY                         ; 94EF
    JMP ParseCommandsFormat0    ; 94F0
B184_94F3:
    LDA SndChanMode,X           ; 94F3
    AND #$DF                    ; 94F6
    STA SndChanMode,X           ; 94F8
    LDA #$00                    ; 94FB
    STA SndAltDuty,X            ; 94FD
    JMP B184_94EF               ; 9500
B184_9503:
    LDA (SndStreamPtr),Y        ; 9503
    STA SndChanDuty,X           ; 9505
    JMP B184_94EF               ; 9508
B184_950B:
    INY                         ; 950B
    LDA (SndStreamPtr),Y        ; 950C
    BMI B184_9518               ; 950E
    ASL A                       ; 9510
B184_9511:
    STA SndTranspose,X          ; 9511
    INY                         ; 9514
    JMP ParseCommandsFormat0    ; 9515
B184_9518:
    ASL A                       ; 9518
    ORA #$80                    ; 9519
    JMP B184_9511               ; 951B
B184_951E:
; data region $30951E-$3095B9 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9480
    INY                         ; 951E
    LDA (SndStreamPtr),Y        ; 951F
    BEQ B184_9562               ; 9521
    SEC                         ; 9523
    SBC #$50                    ; 9524
    STA SndPitchEnvelope,X      ; 9526
    LDA SndChanMode,X           ; 9529
    ORA #$10                    ; 952C
    STA SndChanMode,X           ; 952E
    INY                         ; 9531
    LDA (SndStreamPtr),Y        ; 9532
    AND #$F0                    ; 9534
    LSR A                       ; 9536
    LSR A                       ; 9537
    LSR A                       ; 9538
    LSR A                       ; 9539
    CMP #$00                    ; 953A
    BEQ B184_9554               ; 953C
    STA SndPtr                  ; 953E
    DEC SndPtr                  ; 9540
    BEQ B184_9551               ; 9542
    LDA SndChanTempo,X          ; 9544
    CLC                         ; 9547
B184_9548:
    ADC SndChanTempo,X          ; 9548
    DEC SndPtr                  ; 954B
    BNE B184_9548               ; 954D
    BEQ B184_9554               ; 954F
B184_9551:
    LDA SndChanTempo,X          ; 9551
B184_9554:
    STA SndPitchEnvDelaySet,X   ; 9554
    LDA (SndStreamPtr),Y        ; 9557
    AND #$0F                    ; 9559
    STA SndPitchEnvScale,X      ; 955B
    INY                         ; 955E
    JMP ParseCommandsFormat0    ; 955F
B184_9562:
    LDA SndChanMode,X           ; 9562
    AND #$EF                    ; 9565
    STA SndChanMode,X           ; 9567
    INY                         ; 956A
    JMP ParseCommandsFormat0    ; 956B
B184_956E:
    INY                         ; 956E
    LDA SndChanMode,X           ; 956F
    BPL B184_957C               ; 9572
    LDA (SndStreamPtr),Y        ; 9574
    AND #$0F                    ; 9576
    BEQ B184_9597               ; 9578
    BNE B184_9580               ; 957A
B184_957C:
    LDA (SndStreamPtr),Y        ; 957C
    BEQ B184_9597               ; 957E
B184_9580:
    CMP #$04                    ; 9580
    BCC B184_9589               ; 9582
    SEC                         ; 9584
    SBC #$03                    ; 9585
    ORA #$10                    ; 9587
B184_9589:
    ORA #$40                    ; 9589
    STA SndEchoMode,X           ; 958B
    LDA #$00                    ; 958E
    STA SndPeriodHistIndex,X    ; 9590
B184_9593:
    INY                         ; 9593
    JMP ParseCommandsFormat0    ; 9594
B184_9597:
    LDA #$80                    ; 9597
    STA SndEchoMode,X           ; 9599
    BNE B184_9593               ; 959C
B184_959E:
    INY                         ; 959E
    LDA (SndStreamPtr),Y        ; 959F
    STA SndPeriodOffset,X       ; 95A1
    LDA SndChanFlags,X          ; 95A4
    INY                         ; 95A7
    JMP ParseCommandsFormat0    ; 95A8
B184_95AB:
    INY                         ; 95AB
    LDA (SndStreamPtr),Y        ; 95AC
    STA SndFrameDivider         ; 95AE
    LDA #$00                    ; 95B1
    STA $0C82                   ; 95B3
    INY                         ; 95B6
    JMP ParseCommandsFormat0    ; 95B7
B184_95BA:
    LDA SndLoopStartLo,X        ; 95BA
    STA SndStreamLo,X           ; 95BD
    LDA SndLoopStartHi,X        ; 95C0
    STA SndStreamHi,X           ; 95C3
    JMP B184_95FC               ; 95C6
B184_95C9:
    INY                         ; 95C9
    LDA (SndStreamPtr),Y        ; 95CA
    CMP #$FF                    ; 95CC
    BNE B184_95F2               ; 95CE
    INY                         ; 95D0
    LDA (SndStreamPtr),Y        ; 95D1
    STA SndStreamLo,X           ; 95D3
    STA SndPtr                  ; 95D6
    INY                         ; 95D8
    LDA (SndStreamPtr),Y        ; 95D9
    STA SndStreamHi,X           ; 95DB
    STA SndStreamPtr+1          ; 95DE
    LDA SndPtr                  ; 95E0
    STA SndStreamPtr            ; 95E2
    LDY #$00                    ; 95E4
B184_95E6:
    LDA SndChanFlags,X          ; 95E6
    LSR A                       ; 95E9
    BCS B184_95EF               ; 95EA
    JMP ParseCommandsFormat0    ; 95EC
B184_95EF:
    JMP ParseCommandsFormat1    ; 95EF
B184_95F2:
    INC SndLoopCount,X          ; 95F2
    CMP SndLoopCount,X          ; 95F5
    BEQ B184_960A               ; 95F8
    BCS B184_95BA               ; 95FA
B184_95FC:
    LDY #$00                    ; 95FC
    LDA SndStreamLo,X           ; 95FE
    STA SndStreamPtr            ; 9601
    LDA SndStreamHi,X           ; 9603
    STA SndStreamPtr+1          ; 9606
    BNE B184_95E6               ; 9608
B184_960A:
    LDA #$00                    ; 960A
    STA SndLoopCount,X          ; 960C
    LDA SndChanFlags,X          ; 960F
    AND #$F7                    ; 9612
    STA SndChanFlags,X          ; 9614
    INY                         ; 9617
    TYA                         ; 9618
    CLC                         ; 9619
    ADC SndStreamPtr            ; 961A
    STA SndStreamPtr            ; 961C
    LDA #$00                    ; 961E
    TAY                         ; 9620
    ADC SndStreamPtr+1          ; 9621
    STA SndStreamPtr+1          ; 9623
    LDA SndChanFlags,X          ; 9625
    LSR A                       ; 9628
    BCS B184_962E               ; 9629
    JMP ParseCommandsFormat0    ; 962B
B184_962E:
    LDA SndChanFlags,X          ; 962E
    AND #$FB                    ; 9631
    STA SndChanFlags,X          ; 9633
    JMP ParseCommandsFormat1    ; 9636
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 9639
    BEQ B184_95C9               ; 963B
    BCC B184_9642               ; 963D
    JMP EndSoundChannel         ; 963F
B184_9642:
    CMP #$0D                    ; 9642
    BEQ B184_967F               ; 9644
    CMP #$0C                    ; 9646
    BEQ B184_9673               ; 9648
    CMP #$0B                    ; 964A
    BEQ B184_9659               ; 964C
    LDA (SndStreamPtr),Y        ; 964E
    AND #$0F                    ; 9650
    STA SndVolumeLimit,X        ; 9652
    INY                         ; 9655
    JMP ParseCommandsFormat0    ; 9656
B184_9659:
    INY                         ; 9659
    TYA                         ; 965A
    CLC                         ; 965B
    ADC SndStreamPtr            ; 965C
    STA SndLoopStartLo,X        ; 965E
    LDA #$00                    ; 9661
    ADC SndStreamPtr+1          ; 9663
    STA SndLoopStartHi,X        ; 9665
    LDA SndChanFlags,X          ; 9668
    ORA #$08                    ; 966B
    STA SndChanFlags,X          ; 966D
    JMP RunSoundStream          ; 9670
B184_9673:
    INY                         ; 9673
    LDA SndChanFlags,X          ; 9674
    AND #$DF                    ; 9677
    STA SndChanFlags,X          ; 9679
    JMP RunSoundStream          ; 967C
B184_967F:
    LDA SndChanFlags,X          ; 967F
    AND #$20                    ; 9682
    BEQ B184_9689               ; 9684
    JMP B184_96A7               ; 9686
B184_9689:
    JSR ReadStreamPointer       ; 9689
    INY                         ; 968C
    TYA                         ; 968D
    CLC                         ; 968E
    ADC SndStreamPtr            ; 968F
    STA SndReturnLo,X           ; 9691
    LDA #$00                    ; 9694
    TAY                         ; 9696
    ADC SndStreamPtr+1          ; 9697
    STA SndReturnHi,X           ; 9699
    LDA SndChanFlags,X          ; 969C
    ORA #$20                    ; 969F
    STA SndChanFlags,X          ; 96A1
    JMP B184_95FC               ; 96A4
B184_96A7:
    LDA SndReturnLo,X           ; 96A7
    STA SndStreamPtr            ; 96AA
    LDA SndReturnHi,X           ; 96AC
    STA SndStreamPtr+1          ; 96AF
    LDA SndChanFlags,X          ; 96B1
    AND #$DF                    ; 96B4
    STA SndChanFlags,X          ; 96B6
    LDY #$00                    ; 96B9
    JMP RunSoundStream          ; 96BB
EndSoundChannel:
; clears $0C19,X and jumps through the channel's end handler table
    LDA SndChanSound,X          ; 96BE
    STA SndScratch              ; 96C1
    LDA #$00                    ; 96C3
    STA SndChanSound,X          ; 96C5
    TXA                         ; 96C8
    ASL A                       ; 96C9
    TAX                         ; 96CA
    LDA B184_8751,X             ; 96CB
    STA SndPtr                  ; 96CE
    INX                         ; 96D0
    LDA B184_8751,X             ; 96D1
    STA SndPtr+1                ; 96D4
    LDX SndCurChannel           ; 96D6
    JMP (SndPtr)                ; 96D9
B184_96DC:
    LDA #$30                    ; 96DC
    JSR GetChannelRegister      ; 96DE
    BCS B184_96E9               ; 96E1
    STA SQ1_VOL,X               ; 96E3
    JSR SoundRegisterDelay      ; 96E6
B184_96E9:
    LDX SndCurChannel           ; 96E9
    RTS                         ; 96EC
SilenceTriangle:
; sound driver: $4015 = $0B, triangle linear counter 0, $4015 = $0F (same code as SilenceTriangle in other games)
    LDA #$0B                    ; 96ED
    STA SND_CHN                 ; 96EF
    LDA #$00                    ; 96F2
    STA TRI_LINEAR              ; 96F4
    LDA #$0F                    ; 96F7
    STA SND_CHN                 ; 96F9
    RTS                         ; 96FC
B184_96FD:
    LDX SndCurRegOffset         ; 96FD
    LDA #$30                    ; 9700
    STA SQ1_VOL,X               ; 9702
    JSR SoundRegisterDelay      ; 9705
    LDA #$7F                    ; 9708
    STA SQ1_SWEEP,X             ; 970A
    JSR SoundRegisterDelay      ; 970D
    LDA SndChanFlags+4          ; 9710
    AND #$F9                    ; 9713
    STA SndChanFlags+4          ; 9715
    STX SndStoppedReg           ; 9718
    LDA SndChanSound,X          ; 971B
    BEQ B184_9726               ; 971E
    LDY SndCurRegOffset         ; 9720
    JSR RestoreMusicChannel     ; 9723
B184_9726:
    LDX SndCurChannel           ; 9726
    RTS                         ; 9729
B184_972A:
; data region $30972A-$30972A (code): bank 184 $972A: the opcode of LDA #$30 at $972A (LDA #$30 / STA $400C / JSR $9750 / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $8751 (.word $972A at $8757), read by LDA $8751,X at $96CB/$96D1 with X = channel * 2. Its only read flag is the dummy read after the RTS at $9729
    LDA #$30                    ; 972A
    STA NOISE_VOL               ; 972C
    JSR SoundRegisterDelay      ; 972F
    RTS                         ; 9732
SaveStreamPointer:
; stores ($92)+Y+1 as the channel's stream pointer $0C37/$0C3D
    INY                         ; 9733
    TYA                         ; 9734
    CLC                         ; 9735
    ADC SndStreamPtr            ; 9736
    STA SndStreamLo,X           ; 9738
    LDA #$00                    ; 973B
    ADC SndStreamPtr+1          ; 973D
    STA SndStreamHi,X           ; 973F
    RTS                         ; 9742
ReadStreamPointer:
; next two stream bytes to the channel's stream pointer $0C37/$0C3D
    INY                         ; 9743
    LDA (SndStreamPtr),Y        ; 9744
    STA SndStreamLo,X           ; 9746
    INY                         ; 9749
    LDA (SndStreamPtr),Y        ; 974A
    STA SndStreamHi,X           ; 974C
    RTS                         ; 974F
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 9750
    NOP                         ; 9751
    NOP                         ; 9752
    NOP                         ; 9753
    NOP                         ; 9754
    NOP                         ; 9755
    NOP                         ; 9756
    NOP                         ; 9757
    NOP                         ; 9758
    NOP                         ; 9759
    RTS                         ; 975A
UpdateSound:
; called by the NMI: power/idle checks, then sound request $0CDF ($FF none, $FE stop all, else StartSoundRequest), UpdateSoundChannels
    JSR UpdatePowerControl      ; 975B
    LDA SndRequest              ; 975E
    CMP #$FF                    ; 9761
    BEQ B184_9771               ; 9763
    CMP #$FE                    ; 9765
    BEQ B184_9775               ; 9767
    JSR StartSoundRequest       ; 9769
    LDA #$FF                    ; 976C
    STA SndRequest              ; 976E
B184_9771:
    JSR UpdateSoundChannels     ; 9771
    RTS                         ; 9774
B184_9775:
    LDA #$00                    ; 9775
    STA SndChanSound            ; 9777
    STA SndChanSound+1          ; 977A
    STA SndChanSound+2          ; 977D
    STA SndChanSound+3          ; 9780
    STA SndChanSound+4          ; 9783
    STA SndChanSound+5          ; 9786
    JSR SilenceAPU              ; 9789
    JSR UpdateSoundChannels     ; 978C
    LDA #$FF                    ; 978F
    STA SndRequest              ; 9791
    RTS                         ; 9794
StartSoundRequest:
; sound request $0CDF through a table to StartSound
    LDY SndRequest              ; 9795
    LDA B184_8A18,Y             ; 9798
    JSR StartSound              ; 979B
    RTS                         ; 979E
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA SndPeriodHistHi+2       ; 979F
    LDA #$3D                    ; 97A2
    JSR SelectSoundStubY        ; 97A4
    LDA SndPeriodHistHi+2       ; 97A7
    JSR StartSound              ; 97AA
    TAY                         ; 97AD
    LDA #$07                    ; 97AE
    RTS                         ; 97B0
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 97B1
    CMP #$32                    ; 97B3
    BEQ B184_97BD               ; 97B5
    CMP #$36                    ; 97B7
    BEQ B184_97BD               ; 97B9
    LDY #$3D                    ; 97BB
B184_97BD:
    LDA #$07                    ; 97BD
    RTS                         ; 97BF
UpdatePowerControl:
; CheckPowerButton, then CheckIdlePowerOff (called by the sound driver)
    JSR CheckPowerButton        ; 97C0
    JSR CheckIdlePowerOff       ; 97C3
    RTS                         ; 97C6
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA PowerSwitchState        ; 97C7
    EOR VT_412C                 ; 97CA
    AND #$80                    ; 97CD
    BEQ B184_9805               ; 97CF
    LDA VT_412C                 ; 97D1
    AND #$80                    ; 97D4
    STA PowerSwitchState        ; 97D6
    LDA PowerSwitchState        ; 97D9
    AND #$80                    ; 97DC
    BNE B184_97FF               ; 97DE
    LDA PowerPressTime          ; 97E0
    CMP PowerShortPress         ; 97E3
    BCS B184_97EB               ; 97E6
    JMP ReturnToMenu            ; 97E8
B184_97EB:
    LDA #$04                    ; 97EB
    STA VT_411C                 ; 97ED
    LDA #$00                    ; 97F0
    STA WarmBootSignature       ; 97F2
    STA WarmBootSignature+1     ; 97F5
    STA WarmBootSignature+2     ; 97F8
    STA WarmBootSignature+3     ; 97FB
    RTS                         ; 97FE
B184_97FF:
    LDA #$00                    ; 97FF
    STA PowerPressTime          ; 9801
    RTS                         ; 9804
B184_9805:
    LDA PowerSwitchState        ; 9805
    BEQ B184_9814               ; 9808
    LDA PowerPressTime          ; 980A
    CMP #$FF                    ; 980D
    BEQ B184_9814               ; 980F
    INC PowerPressTime          ; 9811
B184_9814:
    RTS                         ; 9814
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 9815
    AND #$80                    ; 9818
    BNE B184_985F               ; 981A
    LDA PadHeld                 ; 981C
    BEQ B184_9829               ; 981E
    LDA #$00                    ; 9820
    STA IdleTimer               ; 9822
    STA IdleTimer+1             ; 9825
    RTS                         ; 9828
B184_9829:
    LDA IdleTimer               ; 9829
    CLC                         ; 982C
    ADC #$01                    ; 982D
    STA IdleTimer               ; 982F
    LDA IdleTimer+1             ; 9832
    ADC #$00                    ; 9835
    STA IdleTimer+1             ; 9837
    LDA IdleTimer+1             ; 983A
    CMP IdleLimit+1             ; 983D
    BCC B184_985F               ; 9840
    BNE B184_984C               ; 9842
    LDA IdleTimer               ; 9844
    CMP IdleLimit               ; 9847
    BCC B184_985F               ; 984A
B184_984C:
    LDA #$04                    ; 984C
    STA VT_411C                 ; 984E
    LDA #$00                    ; 9851
    STA WarmBootSignature       ; 9853
    STA WarmBootSignature+1     ; 9856
    STA WarmBootSignature+2     ; 9859
    STA WarmBootSignature+3     ; 985C
B184_985F:
    RTS                         ; 985F
B184_9860:
; data region $309860-$309860 (sound): bank 184 $9860: byte 0 ($01, the track count) of the header of sound 6, which entry 6 ($8A54, read in recordings) of the sound pointer table $8A48 points to: StartSoundTracks reads it by LDA ($9A),Y with Y = 0 at $8B14 (LDY #$00 at $8B12) before the track entries from $9861, which the recordings read through the same pointer with INY, so the header's first byte was read too. Its own read flag is also the dummy read after the RTS at $985F
    .byte $01,$04
    .addr B184_9867             ; 9862
    .byte $05
    .addr B184_9873             ; 9865
B184_9867:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B184_9873:
    .byte $01,$AC,$00,$03,$32,$FF
B184_9879:
    .byte $00,$04
    .addr B184_987D             ; 987B
B184_987D:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B184_98BA:
    .byte $00,$05
    .addr B184_98BE             ; 98BC
B184_98BE:
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF
B184_98D9:
    .byte $01,$00
    .addr B184_98E0             ; 98DB
    .byte $01
    .addr B184_9967             ; 98DE
B184_98E0:
    .byte $E9,$30,$EA,$05,$D6,$B1,$17,$72,$E2,$40,$20,$01,$20,$00,$E3,$B1
    .byte $E2,$00,$E3,$B0,$91,$E2,$01,$C1,$E3,$B0,$90,$81,$80,$50,$41,$40
    .byte $20,$00,$E4,$B0,$E3,$01,$C1,$C1,$23,$C1,$90,$20,$50,$20,$90,$20
    .byte $50,$20,$C1,$43,$41,$40,$80,$B0,$80,$40,$80,$B0,$80,$9F,$41,$41
    .byte $41,$41,$41,$51,$41,$21,$21,$21,$21,$21,$21,$41,$21,$01,$E4,$41
    .byte $E3,$41,$E2,$41,$E3,$41,$E4,$41,$E3,$41,$E2,$41,$E3,$41,$91,$41
    .byte $01,$E4,$91,$41,$01,$93,$E3,$41,$41,$41,$41,$41,$51,$41,$21,$21
    .byte $21,$21,$21,$21,$41,$21,$01,$E4,$B1,$B1,$B1,$B1,$B1,$E3,$41,$81
    .byte $B1,$9F,$FE,$FF
    .addr B184_98E0             ; 9964
; data region $309966-$309966 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $98E0 (jump) that ends the stream before it: RunStreamControl $9639 sends $FE to $95C9, which reloads the stream pointer on FE FF, so the parser never reaches this byte
    .byte $FD
B184_9967:
    .byte $EA,$05,$D6,$B1,$17,$72,$E3,$00,$20,$41,$E4,$B0,$E3,$00,$20,$C0
    .byte $E4,$90,$B0,$E3,$00,$C0,$E4,$40,$C0,$40,$C0,$41,$B1,$41,$B1,$70
    .byte $50,$40,$20,$01,$C1,$E3,$21,$91,$51,$91,$E4,$91,$21,$51,$91,$41
    .byte $81,$41,$81,$41,$81,$41,$81,$91,$E3,$01,$21,$41,$21,$C1,$01,$E4
    .byte $91,$91,$91,$91,$91,$91,$E3,$01,$E4,$B1,$91,$51,$91,$91,$91,$91
    .byte $E3,$01,$E4,$B1,$91,$E3,$45,$41,$41,$81,$C3,$E4,$91,$C1,$C1,$91
    .byte $C1,$91,$C1,$91,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4
    .byte $91,$E3,$51,$21,$51,$E4,$91,$E3,$51,$21,$51,$E4,$41,$B1,$81,$B1
    .byte $41,$B1,$81,$B1,$91,$E3,$01,$41,$91,$01,$41,$91,$E2,$01,$FE,$FF
    .addr B184_9967             ; 99F7
; data region $3099F9-$3099F9 (unused): $FD byte (the driver's call/return command) after the stream command FE FF $9967 (jump) that ends the stream before it: RunStreamControl $9639 sends $FE to $95C9, which reloads the stream pointer on FE FF, so the parser never reaches this byte
    .incbin "baserom.bin", $3099F9, $0607   ; never accessed in recorded play
