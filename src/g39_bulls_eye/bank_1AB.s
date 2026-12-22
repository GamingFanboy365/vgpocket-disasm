; Bulls-eye -- bank $1AB, file $356000-$357FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 1455, graphics 0, untouched 4868
.segment "BANK_1AB"

    .byte $06
B1AB_8001:
    .addr B1AB_8025             ; 8001
    .addr B1AB_8051             ; 8003
    .addr B1AB_807D             ; 8005
    .addr B1AB_80A5             ; 8007
    .addr B1AB_80C1             ; 8009
    .addr B1AB_80D9             ; 800B
; data region $35600D-$356022 (table): sprite frame pointer table at $8001 of this bank, 18 words up to the first frame record, read by DrawSpriteRecord $F4B7 callers with the frame number
    .addr B1AB_80F1             ; 800D
    .addr B1AB_8165             ; 800F
    .addr B1AB_8199             ; 8011
    .addr B1AB_81CD             ; 8013
    .addr B1AB_8251             ; 8015
    .addr B1AB_8285             ; 8017
    .addr B1AB_82B9             ; 8019
    .addr B1AB_82ED             ; 801B
    .addr B1AB_8321             ; 801D
    .addr B1AB_8355             ; 801F
    .addr B1AB_83C9             ; 8021
    .addr B1AB_8405             ; 8023
B1AB_8025:
    .byte $00,$00,$00,$00
    .addr B1AB_8135             ; 8029
    .addr B1AB_8145             ; 802B
    .byte $00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$17,$06,$F8,$F4,$00,$02
    .byte $F8,$FC,$01,$02,$F8,$04,$02,$01,$00,$F4,$03,$02,$00,$FC,$04,$02
    .byte $00,$04,$05,$02
B1AB_8051:
    .byte $00,$00,$00,$00
    .addr B1AB_8135             ; 8055
    .addr B1AB_8145             ; 8057
    .byte $00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$17,$06,$F8,$F4,$06,$02
    .byte $F8,$FC,$01,$02,$F8,$04,$02,$01,$00,$F4,$07,$02,$00,$FC,$08,$02
    .byte $00,$04,$05,$02
B1AB_807D:
    .byte $00,$00
    .addr B1AB_8125             ; 807F
    .byte $00,$00,$00,$00,$00,$00,$14,$04,$14,$04,$14,$04,$14,$04,$17,$05
    .byte $EC,$FC,$09,$00,$F4,$FC,$0A,$00,$FC,$FC,$0B,$00,$04,$FC,$0A,$80
    .byte $0C,$FC,$09,$80
B1AB_80A5:
    .byte $00,$00,$00,$00
    .addr B1AB_8135             ; 80A9
    .byte $00,$00,$00,$00,$04,$0E,$04,$02,$04,$0E,$04,$02,$17,$02,$FC,$F2
    .byte $0C,$01,$FC,$FA,$0D,$01
B1AB_80C1:
    .byte $00,$00,$00,$00,$00,$00
    .addr B1AB_8145             ; 80C7
    .byte $00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$17,$01,$FC,$FC,$0E,$02
B1AB_80D9:
    .byte $00,$00,$00,$00
    .addr B1AB_8135             ; 80DD
    .byte $00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$17,$01,$FC,$FC
    .byte $0F,$01
B1AB_80F1:
    .byte $00,$00,$00,$00
    .addr B1AB_8135             ; 80F5
    .byte $00,$00,$00,$00,$08,$10,$08,$10,$08,$10
B1AB_8101:
    .byte $08
B1AB_8102:
    .byte $10,$17
; data region $356104-$356124 (sprite): frame 6 (pointer $80F1): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F4B7 (LDY #$13)
    .byte $08,$F8,$F0,$10,$01,$F8,$F8,$11,$01,$F8,$00,$12,$01,$F8,$08,$13
    .byte $01,$00,$F0,$14,$01,$00,$F8,$15,$01,$00,$00,$16,$01,$00,$08,$14
    .byte $41
B1AB_8125:
; data region $356125-$356125 (unused): byte +0 of the sprite palette at $8125 (slot 0 of frame 2): SetObjectPalettes copies 15 bytes from pointer+1 (LDY #$00 / INY before the first LDA ($00),Y at $F42A), so no code reads it
    .byte $1C,$20,$28,$12,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8135:
; data region $356135-$356135 (unused): byte +0 of the sprite palette at $8135 (slot 1 of frames 0, 1, 3, 5, 6), which SetObjectPalettes skips (it copies from pointer+1)
    .byte $1C,$20,$16,$37,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8145:
; data region $356145-$356145 (unused): byte +0 of the sprite palette at $8145 (slot 2 of frames 0, 1, 4), which SetObjectPalettes skips (it copies from pointer+1)
    .byte $1C,$37,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
; data region $356155-$356164 (unused): 16-byte palette block for slot 3 of frames 0-6 (after slot 0 $8125, slot 1 $8135, slot 2 $8145; the same bytes as $8145), which no header points at (their slot 3 pointers are 0); no word or immediate pair for $8155 in banks 1A9-1AF; ends at frame record $8165
    .byte $1C,$37,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8165:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_8241             ; 816D
    .byte $08,$10,$08,$10,$08,$10,$08,$10,$1C,$08,$F8,$F0,$00,$03,$F8,$F8
    .byte $01,$03,$F8,$00,$02,$03,$F8,$08,$03,$03,$00,$F0,$04,$03,$00,$F8
    .byte $05,$03,$00,$00,$06,$03,$00,$08,$07,$03
B1AB_8199:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_8241             ; 81A1
    .byte $08,$10,$08,$10,$08,$10,$08,$10,$1C,$08,$F8,$F0,$08,$03,$F8,$F8
    .byte $09,$03,$F8,$00,$0A,$03,$F8,$08,$0B,$03,$00,$F0,$0C,$03,$00,$F8
    .byte $0D,$03,$00,$00,$0E,$03,$00,$08,$0F,$03
B1AB_81CD:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_8241             ; 81D5
    .byte $08,$18,$08,$18,$08,$18,$08,$18,$1C
; data region $3561E0-$3561FF (sprite): frame 9 (pointer $81CD): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $F4B7 (LDY #$13)
    .byte $0C,$F8,$E8,$10,$03,$F8,$F0,$11,$03,$F8,$F8,$12,$03,$F8,$00,$13
    .byte $03,$F8,$08,$14,$03,$F8,$10,$15,$03,$00,$E8,$16,$03,$00,$F0,$17
    .byte $03,$00,$F8,$18,$03,$00,$00,$19,$03,$00,$08,$1A,$03,$00,$10,$1B
    .byte $03,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
    .byte $1C
; data region $356221-$356241 (unused): two 16-byte $1C palette blocks for slots 1 and 2 of frames 7-9 (before their slot 3 palette $8241; slot 0 $8211), which no header points at (slot 0-2 pointers are 0), and byte +0 of $8241, which SetObjectPalettes skips (it copies from pointer+1)
    .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
    .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8241:
    .byte $1C,$20,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8251:
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 8255
    .addr B1AB_83A9             ; 8257
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C
; data region $356264-$356284 (sprite): frame 10 (pointer $8251): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F4B7 (LDY #$13)
    .byte $08,$F0,$F8,$00,$02,$F0,$00,$01,$02,$F8,$F8,$02,$01,$F8,$00,$03
    .byte $01,$00,$F8,$04,$01,$00,$00,$05,$01,$08,$F8,$06,$01,$08,$00,$07
    .byte $01
B1AB_8285:
; data region $356285-$356297 (unused): header (+0..+$12) of frame record $8285 (frame 11, the second entry of type 6's list $0A,$0B,$0A,$0B,$0A,$0B at $A27E): DrawObject reads a header only when ObjHitClass bit 7 is set, which EVTActFun ($E872) does for an object with ObjSpriteAttr bit 3 (type 6 spawns with $4A at $A9BB) only while ObjFrame is $FF, i.e. on the first frame after the conversion ($E821); each of type 6's three actions runs once from frame 0 and ends with ClearObject, so frame 11's header (the same bytes as frame 10's) is read only if the first header load is held back 16 frames by other objects (one load per frame, NMIFlag bit 3), which no recording had
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 8289
    .addr B1AB_83A9             ; 828B
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C
; data region $356298-$3562B8 (sprite): frame 11 (pointer $8285): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F4B7 (LDY #$13)
    .byte $08,$F0,$F8,$08,$02,$F0,$00,$09,$02,$F8,$F8,$0A,$01,$F8,$00,$0B
    .byte $01,$00,$F8,$04,$01,$00,$00,$05,$01,$08,$F8,$06,$01,$08,$00,$07
    .byte $01
B1AB_82B9:
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 82BD
    .addr B1AB_83A9             ; 82BF
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$08,$F0,$F8,$0C,$02
    .byte $F0,$00,$01,$02,$F8,$F8,$0D,$01,$F8,$00,$0E,$01,$00,$F8,$04,$01
    .byte $00,$00,$05,$01,$08,$F8,$06,$01,$08,$00,$07,$01
B1AB_82ED:
; data region $3562ED-$3562FF (unused): header (+0..+$12) of frame record $82ED (frame 13, the second entry of type 6's list $0C,$0D,... at $A29A): never the first frame of a list, so DrawObject does not read its header (see $8285)
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 82F1
    .addr B1AB_83A9             ; 82F3
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$08,$F0,$F8,$0F,$02
    .byte $F0,$00,$01,$02,$F8,$F8,$10,$01,$F8,$00,$0E,$01,$00,$F8,$04,$01
    .byte $00,$00,$05,$01,$08,$F8,$06,$01,$08,$00,$07,$01
B1AB_8321:
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 8325
    .addr B1AB_83A9             ; 8327
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$08,$F0,$F8,$11,$02
    .byte $F0,$00,$12,$02,$F8,$F8,$13,$01,$F8,$00,$14,$02,$00,$F8,$15,$01
    .byte $00,$00,$16,$01,$08,$F8,$17,$01,$08,$00,$18,$01
B1AB_8355:
    .byte $80,$00,$00,$00
    .addr B1AB_8399             ; 8359
    .addr B1AB_83A9             ; 835B
    .byte $00,$00,$10,$08,$10,$08,$10,$08,$10,$08,$1C,$08,$F0,$F8,$11,$02
    .byte $F0,$00,$12,$02,$F8,$F8,$13,$01,$F8,$00,$19,$02,$00,$F8,$15,$01
    .byte $00,$00,$1A,$01,$08,$F8,$17,$01,$08,$00,$1B,$01
; data region $356389-$35638C (unused): first four bytes of the 16-byte palette block at $8389 for slot 0 of frames 10-15 (before their slot 1 palette $8399; the rest of the block is identified as a copy), which no header points at (slot 0 pointers are 0)
    .byte $1C,$20,$0E,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8399:
    .byte $1C,$20,$16,$37,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_83A9:
; data region $3563A9-$3563A9 (unused): byte +0 of the sprite palette at $83A9 (slot 2 of frames 10-15), which SetObjectPalettes skips (it copies from pointer+1)
    .byte $1C,$37,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
; data region $3563B9-$3563C8 (unused): 16-byte palette block for slot 3 of frames 10-15 (after slot 2 $83A9), which no header points at (slot 3 pointers are 0); ends at frame record $83C9
    .byte $1C,$20,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_83C9:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_8471             ; 83D1
    .byte $08,$14,$08,$14,$08,$14,$08,$14,$14
; data region $3563DC-$356404 (sprite): frame 16 (pointer $83C9): sprite count at +$13 and 10 four-byte sprite entries, read by DrawSpriteRecord $F4B7 (LDY #$13)
    .byte $0A,$F8,$EC,$00,$03,$F8,$F4,$01,$03,$F8,$FC,$02,$03,$F8,$04,$03
    .byte $03,$F8,$0C,$04,$03,$00,$EC,$05,$03,$00,$F4,$06,$03,$00,$FC,$07
    .byte $03,$00,$04,$08,$03,$00,$0C,$09,$03
B1AB_8405:
    .byte $C0,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_8471             ; 840D
    .byte $08,$14,$08,$14,$08,$14,$08,$14,$14,$0A,$F8,$EC,$0A,$03,$F8,$F4
    .byte $0B,$03,$F8,$FC,$0C,$03,$F8,$04,$0D,$03,$F8,$0C,$0E,$03,$00,$EC
    .byte $0F,$03,$00,$F4,$10,$03,$00,$FC,$11,$03,$00,$04,$12,$03,$00,$0C
    .byte $13,$03
; data region $356441-$356471 (unused): three 16-byte $1C palette blocks for slots 0-2 of frames 16-17 (before their slot 3 palette $8471), which no header points at (slot 0-2 pointers are 0; no word or immediate pair for $8441/$8451/$8461 in banks 1A9-1AF), and byte +0 of $8471, which SetObjectPalettes skips
    .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
    .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
    .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8471:
    .byte $1C,$20,$16,$0E,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C
B1AB_8481:
; data region $356481-$35648C (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $8481,X at $8D17)
    .byte $01,$02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1AB_848D:
    .byte $00,$04,$08,$0C,$00,$0C
B1AB_8493:
    .addr StepVolumeEnvelope    ; 8493
; data region $356495-$356496 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $89EA)
    .addr B1AB_8AE4             ; 8495
    .addr B1AB_8AF8             ; 8497
    .addr B1AB_8B49             ; 8499
B1AB_849B:
; data region $35649B-$3564A6 (table): sound jump table, one word per channel 0-5 (code at $9412)
    .addr B1AB_9426             ; 849B
    .addr B1AB_9426             ; 849D
    .addr SilenceTriangle       ; 849F
    .addr B1AB_9474             ; 84A1
    .addr B1AB_9447             ; 84A3
    .addr B1AB_9426             ; 84A5
B1AB_84A7:
    .addr B1AB_9123             ; 84A7
    .addr B1AB_914D             ; 84A9
    .addr B1AB_91B3             ; 84AB
    .addr RunStreamControl      ; 84AD
B1AB_84AF:
; data region $3564AF-$3564F6 (table): note period table, 36 words: read at $8F72 (base $84C7, note*2 + transpose) and at $8F0D (negative transpose, base $84AF)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1AB_84C7:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1AB_84F7:
; data region $3564F7-$3564FA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$05
    .addr B1AB_8745             ; 84F9
B1AB_84FB:
; data region $3564FB-$3564FE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$05
    .addr B1AB_8745             ; 84FD
B1AB_84FF:
; data region $3564FF-$3564FF (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$05
    .addr B1AB_874B             ; 8501
B1AB_8503:
; data region $356503-$356506 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$05
    .addr B1AB_8758             ; 8505
B1AB_8507:
; data region $356507-$35650A (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$05
    .addr B1AB_8758             ; 8509
B1AB_850B:
; data region $35650B-$3566D4 (table): envelope pointer table ($850B, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $8A38 and the pitch envelope code at $8BCC; each record ends with $FF or $FE count
    .addr B1AB_856D             ; 850B
    .addr B1AB_8573             ; 850D
    .addr B1AB_8579             ; 850F
    .addr B1AB_857F             ; 8511
    .addr B1AB_8585             ; 8513
    .addr B1AB_858C             ; 8515
    .addr B1AB_8592             ; 8517
    .addr B1AB_8598             ; 8519
    .addr B1AB_859E             ; 851B
    .addr B1AB_85A5             ; 851D
    .addr B1AB_85A9             ; 851F
    .addr B1AB_85AF             ; 8521
    .addr B1AB_85B5             ; 8523
    .addr B1AB_85BF             ; 8525
    .addr B1AB_85C5             ; 8527
    .addr B1AB_85CB             ; 8529
    .addr B1AB_85D0             ; 852B
    .addr B1AB_85D7             ; 852D
    .addr B1AB_85DE             ; 852F
    .addr B1AB_85E4             ; 8531
    .addr B1AB_85E9             ; 8533
    .addr B1AB_85EF             ; 8535
    .addr B1AB_85F6             ; 8537
    .addr B1AB_85FC             ; 8539
    .addr B1AB_8603             ; 853B
    .addr B1AB_8609             ; 853D
    .addr B1AB_8612             ; 853F
    .addr B1AB_8617             ; 8541
    .addr B1AB_861E             ; 8543
    .addr B1AB_8624             ; 8545
    .addr B1AB_862B             ; 8547
    .addr B1AB_8631             ; 8549
    .addr B1AB_8637             ; 854B
    .addr B1AB_8640             ; 854D
    .addr B1AB_8648             ; 854F
    .addr B1AB_864E             ; 8551
    .addr B1AB_8653             ; 8553
    .addr B1AB_8659             ; 8555
    .addr B1AB_8660             ; 8557
    .addr B1AB_8667             ; 8559
    .addr B1AB_866D             ; 855B
    .addr B1AB_8674             ; 855D
    .addr B1AB_8683             ; 855F
    .addr B1AB_8692             ; 8561
    .addr B1AB_86A1             ; 8563
    .addr B1AB_86B0             ; 8565
    .addr B1AB_86B5             ; 8567
    .addr B1AB_86B6             ; 8569
    .addr B1AB_86C6             ; 856B
B1AB_856D:
    .byte $14,$25,$34,$30,$11,$FF
B1AB_8573:
    .byte $16,$25,$34,$30,$11,$FF
B1AB_8579:
    .byte $15,$16,$15,$14,$13,$FF
B1AB_857F:
    .byte $14,$25,$34,$43,$52,$FF
B1AB_8585:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1AB_858C:
    .byte $14,$25,$36,$35,$34,$FF
B1AB_8592:
    .byte $17,$28,$37,$30,$12,$FF
B1AB_8598:
    .byte $17,$16,$15,$14,$13,$FF
B1AB_859E:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1AB_85A5:
    .byte $16,$25,$34,$FF
B1AB_85A9:
    .byte $16,$15,$34,$43,$52,$FF
B1AB_85AF:
    .byte $14,$14,$34,$43,$52,$FF
B1AB_85B5:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1AB_85BF:
    .byte $16,$15,$34,$43,$52,$FF
B1AB_85C5:
    .byte $1A,$24,$23,$12,$11,$FF
B1AB_85CB:
    .byte $19,$25,$34,$43,$FF
B1AB_85D0:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1AB_85D7:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1AB_85DE:
    .byte $16,$15,$24,$33,$43,$FF
B1AB_85E4:
    .byte $17,$15,$14,$43,$FF
B1AB_85E9:
    .byte $1B,$16,$25,$34,$43,$FF
B1AB_85EF:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1AB_85F6:
    .byte $19,$16,$25,$34,$43,$FF
B1AB_85FC:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1AB_8603:
    .byte $16,$16,$15,$14,$13,$FF
B1AB_8609:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1AB_8612:
    .byte $18,$35,$24,$13,$FF
B1AB_8617:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1AB_861E:
    .byte $15,$16,$15,$14,$13,$FF
B1AB_8624:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1AB_862B:
    .byte $1A,$18,$17,$16,$15,$FF
B1AB_8631:
    .byte $18,$16,$25,$34,$43,$FF
B1AB_8637:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1AB_8640:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1AB_8648:
    .byte $16,$15,$24,$33,$42,$FF
B1AB_864E:
    .byte $14,$25,$34,$43,$FF
B1AB_8653:
    .byte $15,$27,$16,$15,$14,$FF
B1AB_8659:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1AB_8660:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1AB_8667:
    .byte $14,$16,$15,$14,$13,$FF
B1AB_866D:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1AB_8674:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1AB_8683:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1AB_8692:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1AB_86A1:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1AB_86B0:
    .byte $FB,$10,$17,$FE,$FF
B1AB_86B5:
    .byte $FF
B1AB_86B6:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1AB_86C6:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1AB_86D5:
; data region $3566D5-$356744 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8D67 with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B1AB_86D6:
    .byte $00
B1AB_86D7:
    .byte $05
B1AB_86D8:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1AB_8745:
; data region $356745-$356761 (sound): sound headers and stream data at $8745 read by the driver (StartSound $8834, pointer table $8792) for sound $01 $02 $03 $04 $05 (drum sound, played by the noise channel through the drum table; no request leads to it): traced by starting each sound of the pointer table in the 6502 of tools/musiclist.py (up to 4000 frames)
    .byte $01,$45,$24,$21,$11,$FF
B1AB_874B:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1AB_8758:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1AB_8762:
    .byte $28
; data region $356763-$356791 (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $8762,Y at $94E2; 48 entries up to the sound pointer table
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1AB_8792:
; data region $356792-$3567EF (table): sound pointer table, 55 words up to the first sound header (StartSound takes sounds below $37; LDA $8792,Y at $8851)
    .byte $00,$00
    .addr B1AB_84F7             ; 8794
    .addr B1AB_84FB             ; 8796
    .addr B1AB_84FF             ; 8798
    .addr B1AB_8503             ; 879A
    .addr B1AB_8507             ; 879C
    .addr B1AB_95AA             ; 879E
    .addr B1AB_95C2             ; 87A0
    .addr B1AB_9603             ; 87A2
    .addr B1AB_960D             ; 87A4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1AB_9617             ; 87E2
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
StopAllSounds:
; clears the channel sound numbers $0C19-$0C1E and $0C7C, then SilenceAPU
    LDA #$00                    ; 87F0
    STX SndPtr                  ; 87F2
    TAX                         ; 87F4
B1AB_87F5:
    STA SndChanSound,X          ; 87F5
    INX                         ; 87F8
    CPX #$06                    ; 87F9
    BCC B1AB_87F5               ; 87FB
    STA SndFrameDivider         ; 87FD
    LDX SndPtr                  ; 8800
SilenceAPU:
; SND_CHN, triangle off, volume $30 on squares and noise, sweep $7F
    LDA #$0B                    ; 8802
    STA SND_CHN                 ; 8804
    LDA #$00                    ; 8807
    STA TRI_LINEAR              ; 8809
    LDA #$0F                    ; 880C
    STA SND_CHN                 ; 880E
    LDA #$30                    ; 8811
    STA SQ1_VOL                 ; 8813
    JSR SoundRegisterDelay      ; 8816
    STA SQ2_VOL                 ; 8819
    JSR SoundRegisterDelay      ; 881C
    STA NOISE_VOL               ; 881F
    JSR SoundRegisterDelay      ; 8822
    LDA #$7F                    ; 8825
    JSR SoundRegisterDelay      ; 8827
    STA SQ1_SWEEP               ; 882A
    JSR SoundRegisterDelay      ; 882D
    STA SQ2_SWEEP               ; 8830
    RTS                         ; 8833
StartSound:
; sound number A ($0C70; $28 and up first StopAllSounds): for each channel of its header table whose current number is not higher, set the stream pointer $0C37/$0C3D and reset the channel state
    STA SndCurSound             ; 8834
    CMP #$37                    ; 8837
    BCC B1AB_883E               ; 8839
    JMP PlayDmcSample           ; 883B
B1AB_883E:
    CMP #$28                    ; 883E
    BCC B1AB_8845               ; 8840
    JSR StopAllSounds           ; 8842
B1AB_8845:
    JMP StartSoundTracks        ; 8845
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel (same code as StartSoundTracks in other games)
    STX SndScratch              ; 8848
    STY SndScratch+1            ; 884A
    LDA SndCurSound             ; 884C
    ASL A                       ; 884F
    TAY                         ; 8850
    LDA B1AB_8792,Y             ; 8851
    STA SndHeaderPtr            ; 8854
    INY                         ; 8856
    LDA B1AB_8792,Y             ; 8857
    STA SndHeaderPtr+1          ; 885A
    LDY #$00                    ; 885C
    LDA (SndHeaderPtr),Y        ; 885E
    STA SndTrackCount           ; 8860
B1AB_8862:
    INY                         ; 8862
    LDA (SndHeaderPtr),Y        ; 8863
    TAX                         ; 8865
    LDA SndCurSound             ; 8866
    CMP SndChanSound,X          ; 8869
    BCS B1AB_8873               ; 886C
    INY                         ; 886E
    INY                         ; 886F
    JMP B1AB_88D9               ; 8870
B1AB_8873:
    INY                         ; 8873
    LDA (SndHeaderPtr),Y        ; 8874
    STA SndStreamLo,X           ; 8876
    STA SndTrackPtr             ; 8879
    INY                         ; 887B
    LDA (SndHeaderPtr),Y        ; 887C
    STA SndStreamHi,X           ; 887E
    STA SndTrackPtr+1           ; 8881
    LDA #$00                    ; 8883
    STA SndLoopCount,X          ; 8885
    LDA #$01                    ; 8888
    STA SndNoteTimer,X          ; 888A
    CPX #$03                    ; 888D
    BEQ B1AB_88BD               ; 888F
    LDA #$F8                    ; 8891
    STA SndPeriodHiLast,X       ; 8893
    CPX #$05                    ; 8896
    BEQ B1AB_88BD               ; 8898
    LDA #$00                    ; 889A
    STA SndChanMode,X           ; 889C
    STA SndVolumeLimit,X        ; 889F
    STA SndPeriodOffset,X       ; 88A2
    CPX #$04                    ; 88A5
    BEQ B1AB_88BD               ; 88A7
    STA SndTranspose,X          ; 88A9
    CPX #$02                    ; 88AC
    BEQ B1AB_88BD               ; 88AE
    STA SndAltDuty,X            ; 88B0
    LDA #$01                    ; 88B3
    STA SndPitchEnvDelay,X      ; 88B5
    LDA #$80                    ; 88B8
    STA SndEchoMode,X           ; 88BA
B1AB_88BD:
    STY SndPtr                  ; 88BD
    LDY #$00                    ; 88BF
    LDA (SndTrackPtr),Y         ; 88C1
    INY                         ; 88C3
    CMP #$10                    ; 88C4
    BCC B1AB_88CD               ; 88C6
    CPX #$04                    ; 88C8
    BEQ B1AB_88CD               ; 88CA
    DEY                         ; 88CC
B1AB_88CD:
    TYA                         ; 88CD
    STA SndChanFlags,X          ; 88CE
    LDY SndPtr                  ; 88D1
    LDA SndCurSound             ; 88D3
    STA SndChanSound,X          ; 88D6
B1AB_88D9:
    DEC SndTrackCount           ; 88D9
    BMI B1AB_88E0               ; 88DB
    JMP B1AB_8862               ; 88DD
B1AB_88E0:
    LDX SndScratch              ; 88E0
    LDY SndScratch+1            ; 88E2
    RTS                         ; 88E4
; data region $3568E5-$3568E5 (unused): bank 1AB $88E5: the opcode of STA $0C6F that begins ApplySoundMute at $88E5, which the next line identifies; its only caller is JSR $88E5 at $894F in the routine at $8931, which nothing calls (no operand, word or immediate pair in banks 1A8-1AF gives $8931; the word $88E5 occurs only as that JSR operand). Its only read flag is the dummy read after the RTS at $88E4
    .byte $8D
; data region $3568E6-$356900 (unused): rest of ApplySoundMute $88E5 (STA $0C6F, JMP $8802 for a nonzero A, else JSR $890B when channel 4 is silent and channel 0 plays; RTS), called only by the JSR at $894F in the routine at $8931, which nothing calls (same as Globs' $80F6/$8142 and Bounce's $8868/$88B4)
    .byte $6F,$0C,$C9,$00,$F0,$03,$4C,$02,$88,$AD,$1D,$0C,$D0,$0C,$AD,$19
    .byte $0C,$F0,$07,$A2,$00,$A0,$00,$20,$0B,$89,$60
B1AB_8901:
    LDA #$30                    ; 8901
    STA SQ1_VOL,X               ; 8903
    JSR SoundRegisterDelay      ; 8906
    BNE B1AB_891D               ; 8909
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA SndChanFlags,X          ; 890B
    AND #$41                    ; 890E
    ORA SndMuteFlag             ; 8910
    BNE B1AB_8901               ; 8913
    LDA SndChanVolume,X         ; 8915
    JSR ApplyChannelVolume      ; 8918
    LDX #$00                    ; 891B
B1AB_891D:
    LDA SndPeriodLoLast,X       ; 891D
    STA SQ1_LO,Y                ; 8920
    JSR SoundRegisterDelay      ; 8923
    LDA SndPeriodHiLast,X       ; 8926
    ORA #$08                    ; 8929
    STA SQ1_HI,Y                ; 892B
    JMP SoundRegisterDelay      ; 892E
; data region $356931-$356951 (unused): sound driver routine at $8931 that nothing calls: a frame divider on $0C7C/$0C82, then JSR $88E5 when $0C12 differs from $0C7B, falling into UpdateSoundChannels ($8952); decodes cleanly; no JSR/JMP operand, word or immediate pair for it in banks 1A9-1AF (same as Bounce's $88B4)
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$E5
    .byte $88
UpdateSoundChannels:
; for the six channels: UpdateSoundChannel where $0C19,X is not zero
    LDX #$00                    ; 8952
    LDY #$00                    ; 8954
B1AB_8956:
    STX SndCurChannel           ; 8956
    STY SndCurRegOffset         ; 8959
    LDA SndChanSound,X          ; 895C
    BEQ B1AB_8964               ; 895F
    JSR UpdateSoundChannel      ; 8961
B1AB_8964:
    INX                         ; 8964
    CPX #$06                    ; 8965
    BEQ B1AB_8970               ; 8967
    LDA B1AB_848D,X             ; 8969
    TAY                         ; 896C
    JMP B1AB_8956               ; 896D
B1AB_8970:
    RTS                         ; 8970
UpdateSoundChannel:
; counts down the note time $0C13; at zero runs the stream (RunSoundStream), else steps the envelope
    JSR SelectSoundStubY        ; 8971
    LDA SndMuteFlag             ; 8974
    BEQ B1AB_8980               ; 8977
    LDA SndChanSound,X          ; 8979
    CMP #$27                    ; 897C
    BNE B1AB_8970               ; 897E
B1AB_8980:
    DEC SndNoteTimer,X          ; 8980
    BNE B1AB_8997               ; 8983
    LDY #$00                    ; 8985
    LDA SndStreamLo,X           ; 8987
    STA SndStreamPtr            ; 898A
    LDA SndStreamHi,X           ; 898C
    STA SndStreamPtr+1          ; 898F
    LDA SndChanFlags,X          ; 8991
    JMP RunSoundStream          ; 8994
B1AB_8997:
    CPX #$02                    ; 8997
    BEQ B1AB_8A0C               ; 8999
    BCS B1AB_8970               ; 899B
    LDA SndChanFlags,X          ; 899D
    AND #$41                    ; 89A0
    BNE B1AB_8970               ; 89A2
    LDA SndEchoMode,X           ; 89A4
    BMI B1AB_89CD               ; 89A7
    LDA SndChanTempo,X          ; 89A9
    STA SndPtr                  ; 89AC
    LDA SndEchoMode,X           ; 89AE
    AND #$10                    ; 89B1
    BEQ B1AB_89BA               ; 89B3
    LDA SndPtr                  ; 89B5
    ASL A                       ; 89B7
    STA SndPtr                  ; 89B8
B1AB_89BA:
    LDA SndNoteTimer,X          ; 89BA
B1AB_89BD:
    SEC                         ; 89BD
    SBC SndPtr                  ; 89BE
    BEQ B1AB_89FC               ; 89C0
    BCS B1AB_89BD               ; 89C2
B1AB_89C4:
    LDA SndChanFlags,X          ; 89C4
    AND #$06                    ; 89C7
    CMP #$06                    ; 89C9
    BEQ B1AB_89DC               ; 89CB
B1AB_89CD:
    LDA SndChanMode,X           ; 89CD
    AND #$10                    ; 89D0
    BEQ B1AB_89DC               ; 89D2
    DEC SndPitchEnvDelay,X      ; 89D4
    BNE B1AB_89DC               ; 89D7
    INC SndPitchEnvDelay,X      ; 89D9
B1AB_89DC:
    DEC SndVolEnvDelay,X        ; 89DC
    BNE B1AB_89FB               ; 89DF
    INC SndVolEnvDelay,X        ; 89E1
    JSR CheckNoteRelease        ; 89E4
    LDA SndChanFlags,X          ; 89E7
    AND #$06                    ; 89EA
    TAY                         ; 89EC
    LDA B1AB_8493,Y             ; 89ED
    STA SndPtr                  ; 89F0
    INY                         ; 89F2
    LDA B1AB_8493,Y             ; 89F3
    STA SndPtr+1                ; 89F6
    JMP (SndPtr)                ; 89F8
B1AB_89FB:
    RTS                         ; 89FB
B1AB_89FC:
    LDA SndNotePeriodLo,X       ; 89FC
    STA SndPeriod               ; 89FF
    LDA SndNotePeriodHi,X       ; 8A01
    STA SndPeriod+1             ; 8A04
    JSR StorePeriodHistory      ; 8A06
    JMP B1AB_89C4               ; 8A09
B1AB_8A0C:
    INC SndTriangleTick         ; 8A0C
    LDA SndTriangleTick         ; 8A0F
    AND #$40                    ; 8A12
    BNE B1AB_8A37               ; 8A14
    LDA SndTriangleTick         ; 8A16
    AND #$0F                    ; 8A19
    BNE B1AB_8A37               ; 8A1B
    LDA SndNoteLevel,X          ; 8A1D
    BEQ B1AB_8A37               ; 8A20
    CMP #$80                    ; 8A22
    BCS B1AB_8A37               ; 8A24
    LDA SndTriLinear            ; 8A26
    SEC                         ; 8A29
    SBC #$40                    ; 8A2A
    BCC B1AB_8A37               ; 8A2C
    STA SndTriLinear            ; 8A2E
; data region $356A31-$356A31 (code): code reachable from executed code but not decoded: STA fall-through at $8A2E, reached by BEQ at $8999
    STA TRI_LINEAR              ; 8A31
    JSR SoundRegisterDelay      ; 8A34
B1AB_8A37:
    RTS                         ; 8A37
StepVolumeEnvelope:
; reads envelope $0CA9 at position $0CAD from a table (loop commands $FB-$FF), sets the channel volume
    LDA SndVolEnvelope,X        ; 8A38
    ASL A                       ; 8A3B
    TAY                         ; 8A3C
    LDA B1AB_850B,Y             ; 8A3D
    STA SndPtr                  ; 8A40
    INY                         ; 8A42
    LDA B1AB_850B,Y             ; 8A43
    STA SndPtr+1                ; 8A46
B1AB_8A48:
    LDA SndVolEnvStep,X         ; 8A48
    TAY                         ; 8A4B
    LDA (SndPtr),Y              ; 8A4C
    CMP #$FB                    ; 8A4E
    BCS B1AB_8AAD               ; 8A50
    CMP #$10                    ; 8A52
    BCC B1AB_8A5D               ; 8A54
    LSR A                       ; 8A56
    LSR A                       ; 8A57
    LSR A                       ; 8A58
    LSR A                       ; 8A59
    STA SndVolEnvDelay,X        ; 8A5A
B1AB_8A5D:
    INC SndVolEnvStep,X         ; 8A5D
    LDA (SndPtr),Y              ; 8A60
    AND #$0F                    ; 8A62
    BEQ SetChannelVolume        ; 8A64
    SEC                         ; 8A66
    SBC SndVolumeDrop,X         ; 8A67
    BCC B1AB_8A70               ; 8A6A
    BEQ B1AB_8A70               ; 8A6C
    BNE SetChannelVolume        ; 8A6E
B1AB_8A70:
    LDA #$01                    ; 8A70
SetChannelVolume:
; $0C6D = A, then ApplyChannelVolume
    STA SndChanVolume,X         ; 8A72
ApplyChannelVolume:
; volume minus the channel attenuation $0C7F, ORed with the duty $0C79, written to the channel's volume register
    ORA SndChanVolume,X         ; 8A75
    BEQ B1AB_8A82               ; 8A78
    SEC                         ; 8A7A
    SBC SndVolumeLimit,X        ; 8A7B
    BCC B1AB_8A9F               ; 8A7E
    BEQ B1AB_8A9F               ; 8A80
B1AB_8A82:
    STA SndPtr                  ; 8A82
    LDA SndChanMode,X           ; 8A84
    AND #$20                    ; 8A87
    BNE B1AB_8AA3               ; 8A89
    LDA SndPtr                  ; 8A8B
    ORA SndChanDuty,X           ; 8A8D
B1AB_8A90:
    JSR GetChannelRegister      ; 8A90
    BCS B1AB_8A9B               ; 8A93
    STA SQ1_VOL,X               ; 8A95
    JSR SoundRegisterDelay      ; 8A98
B1AB_8A9B:
    LDX SndCurChannel           ; 8A9B
    RTS                         ; 8A9E
B1AB_8A9F:
    LDA #$01                    ; 8A9F
    BNE B1AB_8A82               ; 8AA1
B1AB_8AA3:
    LDA SndAltDuty,X            ; 8AA3
    AND #$F0                    ; 8AA6
    ORA SndPtr                  ; 8AA8
    JMP B1AB_8A90               ; 8AAA
B1AB_8AAD:
    CMP #$FE                    ; 8AAD
    BEQ B1AB_8ABF               ; 8AAF
    BCS B1AB_8B32               ; 8AB1
    INC SndVolEnvStep,X         ; 8AB3
    LDA SndVolEnvStep,X         ; 8AB6
    STA SndVolEnvLoopStep,X     ; 8AB9
    JMP B1AB_8A48               ; 8ABC
B1AB_8ABF:
    INY                         ; 8ABF
    INC SndVolEnvLoopCount,X    ; 8AC0
    LDA (SndPtr),Y              ; 8AC3
    CMP SndVolEnvLoopCount,X    ; 8AC5
    BNE B1AB_8ADB               ; 8AC8
    LDA #$00                    ; 8ACA
    STA SndVolEnvLoopCount,X    ; 8ACC
    STA SndVolEnvLoopStep,X     ; 8ACF
    INC SndVolEnvStep,X         ; 8AD2
    INC SndVolEnvStep,X         ; 8AD5
    JMP B1AB_8A48               ; 8AD8
B1AB_8ADB:
    LDA SndVolEnvLoopStep,X     ; 8ADB
    STA SndVolEnvStep,X         ; 8ADE
    JMP B1AB_8A48               ; 8AE1
B1AB_8AE4:
; data region $356AE4-$356AF7 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $89EA
    DEC SndVolEnvStep,X         ; 8AE4
    BMI B1AB_8B32               ; 8AE7
    DEC SndChanVolume,X         ; 8AE9
    BMI B1AB_8AF4               ; 8AEC
    LDA SndChanVolume,X         ; 8AEE
    JMP SetChannelVolume        ; 8AF1
B1AB_8AF4:
    INC SndChanVolume,X         ; 8AF4
    RTS                         ; 8AF7
B1AB_8AF8:
    LDA SndChanFlags,X          ; 8AF8
    AND #$02                    ; 8AFB
    BNE B1AB_8B49               ; 8AFD
CheckNoteRelease:
; when the note time left $0C13 drops below $0CB3, sets the release bits (bits 1-2 of $0C25)
    LDA SndChanFlags,X          ; 8AFF
    AND #$06                    ; 8B02
    CMP #$06                    ; 8B04
    BEQ B1AB_8B3C               ; 8B06
    LDA SndNoteTimer,X          ; 8B08
    CMP SndReleaseTime,X        ; 8B0B
    BCS B1AB_8B3C               ; 8B0E
    LDA SndChanFlags,X          ; 8B10
    ORA #$06                    ; 8B13
    STA SndChanFlags,X          ; 8B15
    LDA SndAltDuty,X            ; 8B18
    AND #$0C                    ; 8B1B
    BNE B1AB_8B3D               ; 8B1D
    JMP SetAltDutyFlagFromBit1  ; 8B1F
SetAltDutyFlagFromBit1:
; sound driver: sets $0C84,X bit 5 when bit 1 of $0CCB,X is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA SndAltDuty,X            ; 8B22
    AND #$02                    ; 8B25
    BEQ B1AB_8B31               ; 8B27
    LDA SndChanMode,X           ; 8B29
    ORA #$20                    ; 8B2C
    STA SndChanMode,X           ; 8B2E
B1AB_8B31:
    RTS                         ; 8B31
B1AB_8B32:
    LDA SndChanFlags,X          ; 8B32
    ORA #$04                    ; 8B35
    AND #$FD                    ; 8B37
    STA SndChanFlags,X          ; 8B39
B1AB_8B3C:
    RTS                         ; 8B3C
B1AB_8B3D:
    LSR A                       ; 8B3D
    LSR A                       ; 8B3E
    STA SndPtr                  ; 8B3F
    JSR SetAltDutyFlagFromBit1  ; 8B41
    LDA SndPtr                  ; 8B44
    JMP SetChannelVolume        ; 8B46
B1AB_8B49:
    LDA SndEchoMode,X           ; 8B49
    BMI B1AB_8B78               ; 8B4C
    STY SndPtr                  ; 8B4E
    LDA SndEchoMode,X           ; 8B50
    AND #$0F                    ; 8B53
    STA SndScratch              ; 8B55
    LDA SndPeriodHistIndex,X    ; 8B57
    SEC                         ; 8B5A
    SBC #$01                    ; 8B5B
    AND #$03                    ; 8B5D
    SEC                         ; 8B5F
    SBC SndScratch              ; 8B60
    AND #$03                    ; 8B62
    CPX #$01                    ; 8B64
    BNE B1AB_8B6A               ; 8B66
    ORA #$04                    ; 8B68
B1AB_8B6A:
    TAY                         ; 8B6A
    LDA SndPeriodHistLo,Y       ; 8B6B
    STA SndPeriod               ; 8B6E
    LDA SndPeriodHistHi,Y       ; 8B70
    STA SndPeriod+1             ; 8B73
    JSR WritePeriodRegisters    ; 8B75
B1AB_8B78:
    LDA SndAltDuty,X            ; 8B78
    AND #$0C                    ; 8B7B
    BNE B1AB_8B3C               ; 8B7D
    LDA SndVolEnvelope,X        ; 8B7F
    BMI B1AB_8BA9               ; 8B82
    LDA SndVolEnvStep,X         ; 8B84
    BMI B1AB_8BA9               ; 8B87
    DEC SndFadeTimer,X          ; 8B89
    BEQ B1AB_8B91               ; 8B8C
    JMP StepVolumeEnvelope      ; 8B8E
B1AB_8B91:
    INC SndVolumeDrop,X         ; 8B91
    LDA SndVolumeDrop,X         ; 8B94
    CMP #$10                    ; 8B97
    BCC B1AB_8BA0               ; 8B99
    LDA #$0F                    ; 8B9B
    STA SndVolumeDrop,X         ; 8B9D
B1AB_8BA0:
    LDA SndFadeRate,X           ; 8BA0
    STA SndFadeTimer,X          ; 8BA3
    JMP StepVolumeEnvelope      ; 8BA6
B1AB_8BA9:
    DEC SndFadeTimer,X          ; 8BA9
    BNE B1AB_8B3C               ; 8BAC
    LDA SndFadeRate,X           ; 8BAE
    STA SndFadeTimer,X          ; 8BB1
    DEC SndChanVolume,X         ; 8BB4
    BMI B1AB_8BC2               ; 8BB7
    LDA #$01                    ; 8BB9
    CMP SndChanVolume,X         ; 8BBB
    BEQ B1AB_8BC2               ; 8BBE
    BCS B1AB_8BC8               ; 8BC0
B1AB_8BC2:
    LDA SndChanVolume,X         ; 8BC2
    JMP ApplyChannelVolume      ; 8BC5
B1AB_8BC8:
    INC SndChanVolume,X         ; 8BC8
    RTS                         ; 8BCB
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA SndPitchEnvelope,X      ; 8BCC
    ASL A                       ; 8BCF
    TAY                         ; 8BD0
    LDA B1AB_850B,Y             ; 8BD1
    STA SndPtr                  ; 8BD4
    INY                         ; 8BD6
    LDA B1AB_850B,Y             ; 8BD7
    STA SndPtr+1                ; 8BDA
    LDA SndPitchEnvStep,X       ; 8BDC
    TAY                         ; 8BDF
    LDA (SndPtr),Y              ; 8BE0
    CMP #$FB                    ; 8BE2
    BCS B1AB_8C58               ; 8BE4
    CMP #$10                    ; 8BE6
    BCC B1AB_8BF1               ; 8BE8
    LSR A                       ; 8BEA
    LSR A                       ; 8BEB
    LSR A                       ; 8BEC
    LSR A                       ; 8BED
    STA SndPitchEnvDelay,X      ; 8BEE
B1AB_8BF1:
    INC SndPitchEnvStep,X       ; 8BF1
    LDA (SndPtr),Y              ; 8BF4
    AND #$0F                    ; 8BF6
    STA SndPtr                  ; 8BF8
    CMP #$08                    ; 8BFA
    BCS B1AB_8C05               ; 8BFC
    JSR ScalePitchStep          ; 8BFE
    JSR AddPitchStep            ; 8C01
    RTS                         ; 8C04
B1AB_8C05:
    LDA #$10                    ; 8C05
    SEC                         ; 8C07
    SBC SndPtr                  ; 8C08
    STA SndPtr                  ; 8C0A
    JSR ScalePitchStep          ; 8C0C
    JSR SubtractPitchStep       ; 8C0F
    RTS                         ; 8C12
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA SndPitchEnvScale,X      ; 8C13
    TAX                         ; 8C16
    LDA SndPtr                  ; 8C17
B1AB_8C19:
    DEX                         ; 8C19
    BEQ B1AB_8C22               ; 8C1A
    CLC                         ; 8C1C
    ADC SndPtr                  ; 8C1D
    JMP B1AB_8C19               ; 8C1F
B1AB_8C22:
    LDX SndCurChannel           ; 8C22
    STA SndPtr                  ; 8C25
    RTS                         ; 8C27
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8C28
    ADC SndNotePeriodLo,X       ; 8C29
    STA SndPeriod               ; 8C2C
    BCC B1AB_8C38               ; 8C2E
    LDA SndNotePeriodHi,X       ; 8C30
    STA SndPeriod+1             ; 8C33
    INC SndPeriod+1             ; 8C35
    RTS                         ; 8C37
B1AB_8C38:
    LDA SndNotePeriodHi,X       ; 8C38
    STA SndPeriod+1             ; 8C3B
    RTS                         ; 8C3D
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA SndNotePeriodLo,X       ; 8C3E
    SEC                         ; 8C41
    SBC SndPtr                  ; 8C42
    BCS B1AB_8C50               ; 8C44
    STA SndPeriod               ; 8C46
    LDA SndNotePeriodHi,X       ; 8C48
    STA SndPeriod+1             ; 8C4B
    DEC SndPeriod+1             ; 8C4D
    RTS                         ; 8C4F
B1AB_8C50:
    STA SndPeriod               ; 8C50
    LDA SndNotePeriodHi,X       ; 8C52
    STA SndPeriod+1             ; 8C55
    RTS                         ; 8C57
B1AB_8C58:
    CMP #$FE                    ; 8C58
    BEQ B1AB_8C6A               ; 8C5A
    BCS B1AB_8C8F               ; 8C5C
    INC SndPitchEnvStep,X       ; 8C5E
    LDA SndPitchEnvStep,X       ; 8C61
    STA SndPitchEnvLoopStep,X   ; 8C64
    JMP UpdatePitchEnvelope     ; 8C67
B1AB_8C6A:
    INY                         ; 8C6A
    INC SndPitchEnvLoopCount,X  ; 8C6B
    LDA (SndPtr),Y              ; 8C6E
    CMP SndPitchEnvLoopCount,X  ; 8C70
    BNE B1AB_8C86               ; 8C73
    LDA #$00                    ; 8C75
    STA SndPitchEnvLoopCount,X  ; 8C77
    STA SndPitchEnvLoopStep,X   ; 8C7A
    INC SndPitchEnvStep,X       ; 8C7D
    INC SndPitchEnvStep,X       ; 8C80
    JMP UpdatePitchEnvelope     ; 8C83
B1AB_8C86:
    LDA SndPitchEnvLoopStep,X   ; 8C86
    STA SndPitchEnvStep,X       ; 8C89
    JMP UpdatePitchEnvelope     ; 8C8C
B1AB_8C8F:
    LDA #$FF                    ; 8C8F
    STA SndPitchEnvDelay,X      ; 8C91
    RTS                         ; 8C94
RunSoundStream:
; bit 0 of $0C25 picks one of the two command parsers for the stream at ($92)
    LSR A                       ; 8C95
    BCC ParseCommandsFormat0    ; 8C96
    JMP ParseCommandsFormat1    ; 8C98
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA SndCurChannel           ; 8C9B
    CMP #$03                    ; 8C9E
    BEQ B1AB_8CC8               ; 8CA0
    LDA (SndStreamPtr),Y        ; 8CA2
    AND #$F0                    ; 8CA4
    CMP #$C0                    ; 8CA6
    BCS B1AB_8CAD               ; 8CA8
    JMP StartNote               ; 8CAA
B1AB_8CAD:
    AND #$30                    ; 8CAD
    LSR A                       ; 8CAF
    LSR A                       ; 8CB0
    LSR A                       ; 8CB1
    TAX                         ; 8CB2
    LDA B1AB_84A7,X             ; 8CB3
    STA SndPtr                  ; 8CB6
    INX                         ; 8CB8
    LDA B1AB_84A7,X             ; 8CB9
    STA SndPtr+1                ; 8CBC
    LDX SndCurChannel           ; 8CBE
    LDA (SndStreamPtr),Y        ; 8CC1
    AND #$0F                    ; 8CC3
    JMP (SndPtr)                ; 8CC5
B1AB_8CC8:
    LDA (SndStreamPtr),Y        ; 8CC8
    AND #$F0                    ; 8CCA
    CMP #$F0                    ; 8CCC
    BNE B1AB_8CDE               ; 8CCE
    LDA (SndStreamPtr),Y        ; 8CD0
    AND #$0F                    ; 8CD2
    CMP #$0B                    ; 8CD4
    BCS B1AB_8CDB               ; 8CD6
    JMP SetNoteDuration         ; 8CD8
B1AB_8CDB:
    JMP RunStreamControl        ; 8CDB
B1AB_8CDE:
    CMP #$E0                    ; 8CDE
    BEQ B1AB_8D24               ; 8CE0
    CMP #$D0                    ; 8CE2
    BEQ B1AB_8CE9               ; 8CE4
    JMP SetNoteDuration         ; 8CE6
B1AB_8CE9:
    LDA (SndStreamPtr),Y        ; 8CE9
    AND #$0F                    ; 8CEB
    STA SndChanTempo,X          ; 8CED
    LDA SndChanFlags,X          ; 8CF0
    AND #$7F                    ; 8CF3
    STA SndChanFlags,X          ; 8CF5
    INY                         ; 8CF8
    JMP B1AB_8CC8               ; 8CF9
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8CFC
    LSR A                       ; 8CFE
    LSR A                       ; 8CFF
    LSR A                       ; 8D00
    LSR A                       ; 8D01
    CMP #$0F                    ; 8D02
    BNE B1AB_8D0C               ; 8D04
    LDA #$0F                    ; 8D06
    STA SND_CHN                 ; 8D08
    RTS                         ; 8D0B
B1AB_8D0C:
    CMP #$0C                    ; 8D0C
    BNE B1AB_8D11               ; 8D0E
    RTS                         ; 8D10
B1AB_8D11:
    TAX                         ; 8D11
    LDA SndChanFlags+3          ; 8D12
    BMI B1AB_8D4F               ; 8D15
    LDA B1AB_8481,X             ; 8D17
    LDX SndCurChannel           ; 8D1A
; data region $356D1D-$356D1D (code): code reachable from executed code but not decoded: LDX fall-through at $8D1A, reached by BEQ at $90D3
    CMP #$37                    ; 8D1D
; data region $356D1F-$356D23 (code): code reachable from executed code but not decoded: CMP fall-through at $8D1D, reached by BEQ at $90D3
    BCS PlayDmcSample           ; 8D1F
    JMP PlayDrumSound           ; 8D21
B1AB_8D24:
    LDA SndChanFlags,X          ; 8D24
    ORA #$80                    ; 8D27
    STA SndChanFlags,X          ; 8D29
    LDA (SndStreamPtr),Y        ; 8D2C
    AND #$0F                    ; 8D2E
    CMP #$04                    ; 8D30
    BNE B1AB_8D3D               ; 8D32
    LDA #$03                    ; 8D34
    STA SndDrumKitOffset        ; 8D36
B1AB_8D39:
    INY                         ; 8D39
    JMP B1AB_8CC8               ; 8D3A
B1AB_8D3D:
    CMP #$03                    ; 8D3D
    BNE B1AB_8D46               ; 8D3F
    LDA #$0F                    ; 8D41
    STA SndDrumKitOffset        ; 8D43
B1AB_8D46:
    BNE B1AB_8D39               ; 8D46
    LDA #$1B                    ; 8D48
    STA SndDrumKitOffset        ; 8D4A
    BNE B1AB_8D39               ; 8D4D
B1AB_8D4F:
    TXA                         ; 8D4F
    CLC                         ; 8D50
    ADC SndDrumKitOffset        ; 8D51
    BNE B1AB_8D5F               ; 8D54
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8D56
    SBC #$35                    ; 8D57
    STA SndCurSound             ; 8D59
    LDA SndCurSound             ; 8D5C
B1AB_8D5F:
    ASL A                       ; 8D5F
    ASL A                       ; 8D60
    TAX                         ; 8D61
    LDA #$0F                    ; 8D62
    STA SND_CHN                 ; 8D64
    LDA B1AB_86D5,X             ; 8D67
    STA DMC_FREQ                ; 8D6A
    LDA B1AB_86D6,X             ; 8D6D
    STA DMC_RAW                 ; 8D70
    LDA B1AB_86D7,X             ; 8D73
    STA DMC_START               ; 8D76
    LDA B1AB_86D8,X             ; 8D79
    STA DMC_LEN                 ; 8D7C
    LDA #$1F                    ; 8D7F
    STA SND_CHN                 ; 8D81
    LDX #$03                    ; 8D84
    RTS                         ; 8D86
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA (SndStreamPtr),Y        ; 8D87
    CMP #$E6                    ; 8D89
    BCS B1AB_8D90               ; 8D8B
    JMP B1AB_8DA5               ; 8D8D
B1AB_8D90:
    CMP #$F0                    ; 8D90
    BCC B1AB_8DA1               ; 8D92
    AND #$0F                    ; 8D94
    CMP #$0B                    ; 8D96
    BCC B1AB_8D9D               ; 8D98
    JMP RunStreamControl        ; 8D9A
B1AB_8D9D:
    LDA (SndStreamPtr),Y        ; 8D9D
    BNE B1AB_8DA5               ; 8D9F
B1AB_8DA1:
    CPX #$05                    ; 8DA1
    BEQ B1AB_8DA5               ; 8DA3
B1AB_8DA5:
    AND #$F0                    ; 8DA5
    CMP #$00                    ; 8DA7
    BNE B1AB_8E1E               ; 8DA9
    LDA (SndStreamPtr),Y        ; 8DAB
    AND #$0F                    ; 8DAD
    BNE B1AB_8DB4               ; 8DAF
    JMP B1AB_8E1E               ; 8DB1
B1AB_8DB4:
    STA SndChanTempo,X          ; 8DB4
    LDA SndChanFlags,X          ; 8DB7
    AND #$F9                    ; 8DBA
    STA SndChanFlags,X          ; 8DBC
    INY                         ; 8DBF
    LDA (SndStreamPtr),Y        ; 8DC0
    CPX #$02                    ; 8DC2
    BEQ B1AB_8E0C               ; 8DC4
    CPX #$05                    ; 8DC6
    BNE B1AB_8DD2               ; 8DC8
    LDA #$30                    ; 8DCA
    STA SndChanDuty,X           ; 8DCC
    JMP B1AB_8E16               ; 8DCF
B1AB_8DD2:
    STA SndChanDuty,X           ; 8DD2
    INY                         ; 8DD5
    LDA (SndStreamPtr),Y        ; 8DD6
    CMP #$88                    ; 8DD8
    BEQ B1AB_8DFF               ; 8DDA
    LDA SndChanFlags,X          ; 8DDC
    ORA #$80                    ; 8DDF
    STA SndChanFlags,X          ; 8DE1
    LDA (SndStreamPtr),Y        ; 8DE4
B1AB_8DE6:
    CPX #$04                    ; 8DE6
    BNE B1AB_8DED               ; 8DE8
    STA SndSweepCh4             ; 8DEA
B1AB_8DED:
    JSR GetChannelRegister      ; 8DED
    BCS B1AB_8DF8               ; 8DF0
    STA SQ1_SWEEP,X             ; 8DF2
    JSR SoundRegisterDelay      ; 8DF5
B1AB_8DF8:
    LDX SndCurChannel           ; 8DF8
    INY                         ; 8DFB
B1AB_8DFC:
    JMP ParseCommandsFormat1    ; 8DFC
B1AB_8DFF:
    LDA SndChanFlags,X          ; 8DFF
    AND #$7F                    ; 8E02
    STA SndChanFlags,X          ; 8E04
    LDA #$7F                    ; 8E07
    JMP B1AB_8DE6               ; 8E09
B1AB_8E0C:
    STA TRI_LINEAR              ; 8E0C
    JSR SoundRegisterDelay      ; 8E0F
    INY                         ; 8E12
    JMP ParseCommandsFormat1    ; 8E13
B1AB_8E16:
    CMP #$00                    ; 8E16
    BNE B1AB_8DFC               ; 8E18
    INY                         ; 8E1A
    JMP ParseCommandsFormat1    ; 8E1B
B1AB_8E1E:
    CPX #$05                    ; 8E1E
    BNE B1AB_8E29               ; 8E20
    LDA (SndStreamPtr),Y        ; 8E22
    CMP #$10                    ; 8E24
    BNE B1AB_8E29               ; 8E26
    INY                         ; 8E28
B1AB_8E29:
    LDA SndChanTempo,X          ; 8E29
    STA SndNoteTimer,X          ; 8E2C
    LDA (SndStreamPtr),Y        ; 8E2F
    CPX #$02                    ; 8E31
    BEQ B1AB_8E58               ; 8E33
    LSR A                       ; 8E35
    LSR A                       ; 8E36
    LSR A                       ; 8E37
    LSR A                       ; 8E38
    STA SndNoteLevel,X          ; 8E39
    CPX #$05                    ; 8E3C
    BEQ B1AB_8E4A               ; 8E3E
    LDA SndChanDuty,X           ; 8E40
    AND #$10                    ; 8E43
    BEQ B1AB_8E74               ; 8E45
    LDA SndNoteLevel,X          ; 8E47
B1AB_8E4A:
    ORA SndChanDuty,X           ; 8E4A
B1AB_8E4D:
    JSR GetChannelRegister      ; 8E4D
    BCS B1AB_8E58               ; 8E50
    STA SQ1_VOL,X               ; 8E52
    JSR SoundRegisterDelay      ; 8E55
B1AB_8E58:
    LDX SndCurChannel           ; 8E58
    LDA (SndStreamPtr),Y        ; 8E5B
    AND #$0F                    ; 8E5D
    CPX #$05                    ; 8E5F
    BEQ B1AB_8E6C               ; 8E61
    STA SndPeriod+1             ; 8E63
    LDA (SndStreamPtr),Y        ; 8E65
    BEQ B1AB_8E6C               ; 8E67
    INY                         ; 8E69
    LDA (SndStreamPtr),Y        ; 8E6A
B1AB_8E6C:
    STA SndPeriod               ; 8E6C
    JSR WriteChannelPeriod      ; 8E6E
    JMP SaveStreamPointer       ; 8E71
B1AB_8E74:
    LDA SndChanDuty,X           ; 8E74
    JMP B1AB_8E4D               ; 8E77
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA (SndStreamPtr),Y        ; 8E7A
    AND #$0F                    ; 8E7C
    TAX                         ; 8E7E
    INX                         ; 8E7F
    LDA #$00                    ; 8E80
    STA SndTriangleTick         ; 8E82
    LDA SndNoteLevel+2          ; 8E85
    STA SndPtr                  ; 8E88
    BEQ B1AB_8EA3               ; 8E8A
    CMP #$80                    ; 8E8C
    BCS B1AB_8EBA               ; 8E8E
    INC SndPtr                  ; 8E90
    LDA SndPtr                  ; 8E92
B1AB_8E94:
    DEX                         ; 8E94
    BEQ B1AB_8E9F               ; 8E95
    CLC                         ; 8E97
    ADC SndPtr                  ; 8E98
    BCS B1AB_8EA3               ; 8E9A
    JMP B1AB_8E94               ; 8E9C
B1AB_8E9F:
    CMP #$80                    ; 8E9F
    BCC B1AB_8EA5               ; 8EA1
B1AB_8EA3:
    LDA #$90                    ; 8EA3
B1AB_8EA5:
    STA TRI_LINEAR              ; 8EA5
    JSR SoundRegisterDelay      ; 8EA8
    STA SndTriLinear            ; 8EAB
    LDX SndCurChannel           ; 8EAE
    LDA SndChanMode,X           ; 8EB1
    BPL B1AB_8EB7               ; 8EB4
    RTS                         ; 8EB6
B1AB_8EB7:
    JMP SetNotePeriod           ; 8EB7
B1AB_8EBA:
    SEC                         ; 8EBA
    SBC #$80                    ; 8EBB
    JMP B1AB_8EA5               ; 8EBD
B1AB_8EC0:
    LDA #$01                    ; 8EC0
    STA SndVolEnvDelay,X        ; 8EC2
    LDA SndNoteLevel,X          ; 8EC5
    JSR SetChannelVolume        ; 8EC8
    LDA SndVolEnvelope,X        ; 8ECB
    AND #$0F                    ; 8ECE
    STA SndVolEnvStep,X         ; 8ED0
    LDA SndChanFlags,X          ; 8ED3
    AND #$BB                    ; 8ED6
    ORA #$02                    ; 8ED8
    STA SndChanFlags,X          ; 8EDA
    LDA SndChanMode,X           ; 8EDD
    AND #$DF                    ; 8EE0
    STA SndChanMode,X           ; 8EE2
    JMP SetNotePeriod           ; 8EE5
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA SndChanMode,X           ; 8EE8
    AND #$DF                    ; 8EEB
    STA SndChanMode,X           ; 8EED
    LDA SndAltDuty,X            ; 8EF0
    LSR A                       ; 8EF3
    BCC B1AB_8EFE               ; 8EF4
    LDA SndChanMode,X           ; 8EF6
    ORA #$20                    ; 8EF9
    STA SndChanMode,X           ; 8EFB
B1AB_8EFE:
    RTS                         ; 8EFE
B1AB_8EFF:
    AND #$7F                    ; 8EFF
    STA SndScratch              ; 8F01
    TXA                         ; 8F03
    SEC                         ; 8F04
; data region $356F05-$356F05 (code): code reachable from executed code but not decoded: SEC fall-through at $8F04, reached by BMI at $8F6A
    SBC SndScratch              ; 8F05
; data region $356F07-$356F1A (code): code reachable from executed code but not decoded: SBC fall-through at $8F05, reached by BMI at $8F6A
    BCS B1AB_8F71               ; 8F07
    SEC                         ; 8F09
    SBC #$E8                    ; 8F0A
    TAX                         ; 8F0C
    LDA B1AB_84AF,X             ; 8F0D
    STA SndPeriod               ; 8F10
    INX                         ; 8F12
    LDA B1AB_84AF,X             ; 8F13
    STA SndPeriod+1             ; 8F16
    JMP B1AB_8F7D               ; 8F18
StartNote:
; note command: duration (SetNoteDuration), envelope restart, period from the note table shifted by the octave $0C9D, written by WriteChannelPeriod
    JSR SetNoteDuration         ; 8F1B
    CPX #$02                    ; 8F1E
    BNE B1AB_8F25               ; 8F20
    JMP StartTriangleNote       ; 8F22
B1AB_8F25:
    JSR SetAltDutyFlagFromBit0  ; 8F25
    LDA SndVolEnvelope,X        ; 8F28
    BMI B1AB_8EC0               ; 8F2B
    LDA #$00                    ; 8F2D
    STA SndVolumeDrop,X         ; 8F2F
    STA SndVolEnvStep,X         ; 8F32
    STA SndVolEnvLoopStep,X     ; 8F35
    STA SndVolEnvLoopCount,X    ; 8F38
    STA SndVolEnvDelay,X        ; 8F3B
    INC SndVolEnvDelay,X        ; 8F3E
    STY SndScratch              ; 8F41
    JSR StepVolumeEnvelope      ; 8F43
    LDY SndScratch              ; 8F46
    LDA SndChanFlags,X          ; 8F48
    AND #$B9                    ; 8F4B
    STA SndChanFlags,X          ; 8F4D
    LDA SndChanMode,X           ; 8F50
    AND #$DF                    ; 8F53
    STA SndChanMode,X           ; 8F55
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA (SndStreamPtr),Y        ; 8F58
    AND #$F0                    ; 8F5A
    LSR A                       ; 8F5C
    LSR A                       ; 8F5D
    LSR A                       ; 8F5E
    TAX                         ; 8F5F
    TYA                         ; 8F60
    PHA                         ; 8F61
    LDY SndCurChannel           ; 8F62
    LDA SndTranspose,Y          ; 8F65
    BEQ B1AB_8F72               ; 8F68
    BMI B1AB_8EFF               ; 8F6A
    TXA                         ; 8F6C
    CLC                         ; 8F6D
    ADC SndTranspose,Y          ; 8F6E
B1AB_8F71:
    TAX                         ; 8F71
B1AB_8F72:
    LDA B1AB_84C7,X             ; 8F72
    STA SndPeriod               ; 8F75
    INX                         ; 8F77
    LDA B1AB_84C7,X             ; 8F78
    STA SndPeriod+1             ; 8F7B
B1AB_8F7D:
    PLA                         ; 8F7D
    TAY                         ; 8F7E
    LDX SndCurChannel           ; 8F7F
    LDA SndOctave,X             ; 8F82
    TAX                         ; 8F85
B1AB_8F86:
    CPX #$05                    ; 8F86
    BEQ B1AB_8F91               ; 8F88
    LSR SndPeriod+1             ; 8F8A
    ROR SndPeriod               ; 8F8C
    INX                         ; 8F8E
    BNE B1AB_8F86               ; 8F8F
B1AB_8F91:
    LDX SndCurChannel           ; 8F91
    LDA SndPeriod               ; 8F94
    STA SndNotePeriodLo,X       ; 8F96
    LDA SndPeriod+1             ; 8F99
    STA SndNotePeriodHi,X       ; 8F9B
    CPX #$02                    ; 8F9E
    BEQ B1AB_8FBD               ; 8FA0
    LDA SndEchoMode,X           ; 8FA2
    BMI B1AB_8FAA               ; 8FA5
    JSR StorePeriodHistory      ; 8FA7
B1AB_8FAA:
    LDA SndChanMode,X           ; 8FAA
    AND #$10                    ; 8FAD
    BEQ B1AB_8FBD               ; 8FAF
    LDA SndPitchEnvDelaySet,X   ; 8FB1
    BNE B1AB_8FBD               ; 8FB4
    TYA                         ; 8FB6
    PHA                         ; 8FB7
    JSR UpdatePitchEnvelope     ; 8FB8
    PLA                         ; 8FBB
    TAY                         ; 8FBC
B1AB_8FBD:
    JSR WriteChannelPeriod      ; 8FBD
    JMP SaveStreamPointer       ; 8FC0
WriteChannelPeriod:
; period $9E/$9F to the channel's period registers (high byte only when it changed)
    CPX #$05                    ; 8FC3
    BEQ WritePeriodRegisters    ; 8FC5
    JSR ApplyPitchOffset        ; 8FC7
    CPX #$02                    ; 8FCA
    BEQ WritePeriodRegisters    ; 8FCC
    LDA SndChanMode,X           ; 8FCE
    AND #$10                    ; 8FD1
    BEQ B1AB_8FDD               ; 8FD3
    LDA SndPitchEnvDelay,X      ; 8FD5
    CMP #$FF                    ; 8FD8
    BNE B1AB_8FDD               ; 8FDA
    RTS                         ; 8FDC
B1AB_8FDD:
    LDA SndPeriod+1             ; 8FDD
    CMP SndPeriodHiLast,X       ; 8FDF
    BNE B1AB_8FF6               ; 8FE2
    LDA SndChanFlags,X          ; 8FE4
    AND #$81                    ; 8FE7
    CMP #$81                    ; 8FE9
    BEQ WritePeriodRegisters    ; 8FEB
    LDA SndChanDuty,X           ; 8FED
    AND #$10                    ; 8FF0
    BNE B1AB_9006               ; 8FF2
WritePeriodRegisters:
; sound driver: period $9F (with $08, kept in $0C67,X) and $9E (kept in $0CBB,X for the squares) to the channel's APU timer registers, without the checks of WriteChannelPeriod (second entry of it)
    LDA SndPeriod+1             ; 8FF4
B1AB_8FF6:
    STA SndPeriodHiLast,X       ; 8FF6
    ORA #$08                    ; 8FF9
    JSR GetChannelRegister      ; 8FFB
    BCS B1AB_9006               ; 8FFE
    STA SQ1_HI,X                ; 9000
    JSR SoundRegisterDelay      ; 9003
B1AB_9006:
    LDA SndPeriod               ; 9006
    LDX SndCurChannel           ; 9008
    CPX #$02                    ; 900B
    BCS B1AB_9012               ; 900D
    STA SndPeriodLoLast,X       ; 900F
B1AB_9012:
    JSR GetChannelRegister      ; 9012
    BCS B1AB_901D               ; 9015
    STA SQ1_LO,X                ; 9017
    JSR SoundRegisterDelay      ; 901A
B1AB_901D:
    LDX SndCurChannel           ; 901D
    RTS                         ; 9020
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY SndPtr                  ; 9021
    LDA SndPeriodHistIndex,X    ; 9023
    CPX #$01                    ; 9026
    BNE B1AB_902C               ; 9028
    ORA #$04                    ; 902A
B1AB_902C:
    TAY                         ; 902C
    LDA SndPeriod+1             ; 902D
    STA SndPeriodHistHi,Y       ; 902F
    LDA SndPeriod               ; 9032
    STA SndPeriodHistLo,Y       ; 9034
    LDA SndEchoMode,X           ; 9037
    AND #$40                    ; 903A
    BEQ B1AB_9059               ; 903C
    LDA SndEchoMode,X           ; 903E
    AND #$BF                    ; 9041
    STA SndEchoMode,X           ; 9043
    LDA #$03                    ; 9046
    STA SndScratch              ; 9048
B1AB_904A:
    INY                         ; 904A
    LDA SndPeriod+1             ; 904B
    STA SndPeriodHistHi,Y       ; 904D
    LDA SndPeriod               ; 9050
    STA SndPeriodHistLo,Y       ; 9052
    DEC SndScratch              ; 9055
    BNE B1AB_904A               ; 9057
B1AB_9059:
    LDY SndPtr                  ; 9059
    INC SndPeriodHistIndex,X    ; 905B
    LDA SndPeriodHistIndex,X    ; 905E
    AND #$03                    ; 9061
    STA SndPeriodHistIndex,X    ; 9063
    RTS                         ; 9066
ApplyPitchOffset:
; adds the channel's pitch offset $0C98 (bit 7 picks the direction) to the period $9E/$9F
    LDA SndPeriodOffset,X       ; 9067
    STA SndPtr                  ; 906A
    BEQ B1AB_907F               ; 906C
    BPL B1AB_9080               ; 906E
    AND #$7F                    ; 9070
    STA SndPtr                  ; 9072
    LDA SndPeriod               ; 9074
    CLC                         ; 9076
    ADC SndPtr                  ; 9077
    STA SndPeriod               ; 9079
    BCC B1AB_907F               ; 907B
    INC SndPeriod+1             ; 907D
B1AB_907F:
    RTS                         ; 907F
B1AB_9080:
    LDA SndPeriod               ; 9080
    SEC                         ; 9082
    SBC SndPtr                  ; 9083
    STA SndPeriod               ; 9085
    BCS B1AB_908B               ; 9087
    DEC SndPeriod+1             ; 9089
B1AB_908B:
    RTS                         ; 908B
B1AB_908C:
    JSR SaveStreamPointer       ; 908C
    DEY                         ; 908F
    JMP PlayDrumNote            ; 9090
SetNoteDuration:
; note time $0C13 = $0C1F times the command's low nibble; sets the release time $0CB3
    LDA (SndStreamPtr),Y        ; 9093
    AND #$0F                    ; 9095
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA SndPtr                  ; 9097
    BEQ B1AB_90A8               ; 9099
    LDA SndChanTempo,X          ; 909B
B1AB_909E:
    CLC                         ; 909E
    ADC SndChanTempo,X          ; 909F
    DEC SndPtr                  ; 90A2
    BNE B1AB_909E               ; 90A4
    BEQ B1AB_90AB               ; 90A6
B1AB_90A8:
    LDA SndChanTempo,X          ; 90A8
B1AB_90AB:
    STA SndNoteTimer,X          ; 90AB
    CPX #$02                    ; 90AE
    BCS B1AB_90CD               ; 90B0
    LDA SndChanMode,X           ; 90B2
    AND #$10                    ; 90B5
    BEQ B1AB_90CD               ; 90B7
    LDA SndPitchEnvDelaySet,X   ; 90B9
    STA SndPitchEnvDelay,X      ; 90BC
    INC SndPitchEnvDelay,X      ; 90BF
    LDA #$00                    ; 90C2
    STA SndPitchEnvStep,X       ; 90C4
    STA SndPitchEnvLoopCount,X  ; 90C7
    STA SndPitchEnvLoopStep,X   ; 90CA
B1AB_90CD:
    CPX #$02                    ; 90CD
    BEQ B1AB_90E3               ; 90CF
    CPX #$03                    ; 90D1
    BEQ B1AB_908C               ; 90D3
    LDA SndReleaseFraction,X    ; 90D5
    JSR ScaleNoteTime           ; 90D8
    STA SndReleaseTime,X        ; 90DB
    LDA #$01                    ; 90DE
    STA SndFadeTimer,X          ; 90E0
B1AB_90E3:
    RTS                         ; 90E3
ScaleNoteTime:
; ($0C13 times the low nibble of A) divided by 16
    AND #$0F                    ; 90E4
    STA SndPtr                  ; 90E6
    LDA #$00                    ; 90E8
    STA SndScratch              ; 90EA
    STA SndScratch+1            ; 90EC
B1AB_90EE:
    DEC SndPtr                  ; 90EE
    BMI B1AB_9100               ; 90F0
    CLC                         ; 90F2
    LDA SndNoteTimer,X          ; 90F3
    ADC SndScratch              ; 90F6
    STA SndScratch              ; 90F8
    BCC B1AB_90EE               ; 90FA
    INC SndScratch+1            ; 90FC
    BNE B1AB_90EE               ; 90FE
B1AB_9100:
    ASL A                       ; 9100
    ROL SndScratch+1            ; 9101
    ASL A                       ; 9103
    ROL SndScratch+1            ; 9104
    ASL A                       ; 9106
    ROL SndScratch+1            ; 9107
    ASL A                       ; 9109
    ROL SndScratch+1            ; 910A
    LDA SndScratch+1            ; 910C
    RTS                         ; 910E
GetChannelRegister:
; X = APU register offset of channel X (from a table); carry set when channel 0 is overridden by channel 4 ($0C1D)
    PHA                         ; 910F
    CPX #$00                    ; 9110
    BEQ B1AB_911B               ; 9112
B1AB_9114:
    CLC                         ; 9114
B1AB_9115:
    LDA B1AB_848D,X             ; 9115
    TAX                         ; 9118
    PLA                         ; 9119
    RTS                         ; 911A
B1AB_911B:
    LDA SndChanSound+4          ; 911B
    BEQ B1AB_9114               ; 911E
    SEC                         ; 9120
    BNE B1AB_9115               ; 9121
B1AB_9123:
    JSR SetNoteLength           ; 9123
    LDA #$00                    ; 9126
    CPX #$02                    ; 9128
    BNE B1AB_9132               ; 912A
    JSR SilenceTriangle         ; 912C
    JMP B1AB_913F               ; 912F
B1AB_9132:
    LDA #$30                    ; 9132
    JSR GetChannelRegister      ; 9134
    BCS B1AB_913F               ; 9137
    STA SQ1_VOL,X               ; 9139
    JSR SoundRegisterDelay      ; 913C
B1AB_913F:
    LDX SndCurChannel           ; 913F
    LDA SndChanFlags,X          ; 9142
    ORA #$40                    ; 9145
    STA SndChanFlags,X          ; 9147
    JMP SaveStreamPointer       ; 914A
B1AB_914D:
    STA SndChanTempo,X          ; 914D
    INY                         ; 9150
    LDA (SndStreamPtr),Y        ; 9151
    CPX #$02                    ; 9153
    BEQ B1AB_91AC               ; 9155
    AND #$F0                    ; 9157
    STA SndChanDuty,X           ; 9159
    LDA (SndStreamPtr),Y        ; 915C
    AND #$0F                    ; 915E
    STA SndNoteLevel,X          ; 9160
    INY                         ; 9163
    LDA (SndStreamPtr),Y        ; 9164
    AND #$40                    ; 9166
    BNE B1AB_916F               ; 9168
    LDA (SndStreamPtr),Y        ; 916A
    JMP B1AB_917B               ; 916C
B1AB_916F:
    LDA SndChanMode,X           ; 916F
    ORA #$80                    ; 9172
    STA SndChanMode,X           ; 9174
    LDA (SndStreamPtr),Y        ; 9177
    AND #$BF                    ; 9179
B1AB_917B:
    STA SndVolEnvelope,X        ; 917B
    BPL B1AB_9184               ; 917E
    LDA #$00                    ; 9180
    BEQ B1AB_9187               ; 9182
B1AB_9184:
    LDA SndNoteLevel,X          ; 9184
B1AB_9187:
    STA SndVolumeLimit,X        ; 9187
    INY                         ; 918A
B1AB_918B:
    LDA (SndStreamPtr),Y        ; 918B
    AND #$0F                    ; 918D
    STA SndReleaseFraction,X    ; 918F
    LDA (SndStreamPtr),Y        ; 9192
    LSR A                       ; 9194
    LSR A                       ; 9195
    LSR A                       ; 9196
    LSR A                       ; 9197
    STA SndFadeRate,X           ; 9198
    LDA SndFadeRate,X           ; 919B
    BNE B1AB_91A5               ; 919E
    LDA #$01                    ; 91A0
    STA SndFadeRate,X           ; 91A2
B1AB_91A5:
    STA SndFadeTimer,X          ; 91A5
    INY                         ; 91A8
    JMP ParseCommandsFormat0    ; 91A9
B1AB_91AC:
    STA SndNoteLevel+2          ; 91AC
    INY                         ; 91AF
    JMP ParseCommandsFormat0    ; 91B0
B1AB_91B3:
    STA SndPtr                  ; 91B3
    LDA SndChanMode,X           ; 91B5
    AND #$7F                    ; 91B8
    STA SndChanMode,X           ; 91BA
    LDA SndPtr                  ; 91BD
    CMP #$06                    ; 91BF
    BCS B1AB_91CA               ; 91C1
    STA SndOctave,X             ; 91C3
    INY                         ; 91C6
    JMP ParseCommandsFormat0    ; 91C7
B1AB_91CA:
    AND #$0F                    ; 91CA
    SEC                         ; 91CC
    SBC #$06                    ; 91CD
    ASL A                       ; 91CF
    TAX                         ; 91D0
    LDA B1AB_91E2,X             ; 91D1
    STA SndPtr                  ; 91D4
    INX                         ; 91D6
    LDA B1AB_91E2,X             ; 91D7
    STA SndPtr+1                ; 91DA
    LDX SndCurChannel           ; 91DC
    JMP (SndPtr)                ; 91DF
B1AB_91E2:
; data region $3571E2-$3571F5 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $91CA)
    .addr B1AB_91F6             ; 91E2
    .addr B1AB_920D             ; 91E4
    .addr B1AB_921F             ; 91E6
    .addr B1AB_9223             ; 91E8
    .addr B1AB_9255             ; 91EA
    .addr B1AB_9268             ; 91EC
    .addr B1AB_92B8             ; 91EE
    .addr B1AB_92E8             ; 91F0
    .addr B1AB_92F5             ; 91F2
    .addr B1AB_92E8             ; 91F4
B1AB_91F6:
; data region $3571F6-$357222 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $91CA
    INY                         ; 91F6
    LDA (SndStreamPtr),Y        ; 91F7
    STA SndChanTempo,X          ; 91F9
    LDA SndChanMode,X           ; 91FC
    BPL B1AB_9209               ; 91FF
    LDA SndChanTempo,X          ; 9201
    AND #$0F                    ; 9204
    STA SndChanTempo,X          ; 9206
B1AB_9209:
    INY                         ; 9209
    JMP ParseCommandsFormat0    ; 920A
B1AB_920D:
    INY                         ; 920D
    LDA (SndStreamPtr),Y        ; 920E
    STA SndVolEnvelope,X        ; 9210
    LDA SndChanMode,X           ; 9213
    AND #$7F                    ; 9216
    STA SndChanMode,X           ; 9218
    INY                         ; 921B
    JMP ParseCommandsFormat0    ; 921C
B1AB_921F:
    INY                         ; 921F
    JMP B1AB_918B               ; 9220
B1AB_9223:
    INY                         ; 9223
    LDA (SndStreamPtr),Y        ; 9224
    BEQ B1AB_923D               ; 9226
    AND #$0F                    ; 9228
    BEQ B1AB_924D               ; 922A
    LDA (SndStreamPtr),Y        ; 922C
    STA SndAltDuty,X            ; 922E
    LDA SndChanMode,X           ; 9231
    ORA #$20                    ; 9234
    STA SndChanMode,X           ; 9236
B1AB_9239:
    INY                         ; 9239
    JMP ParseCommandsFormat0    ; 923A
B1AB_923D:
    LDA SndChanMode,X           ; 923D
    AND #$DF                    ; 9240
    STA SndChanMode,X           ; 9242
    LDA #$00                    ; 9245
    STA SndAltDuty,X            ; 9247
    JMP B1AB_9239               ; 924A
B1AB_924D:
    LDA (SndStreamPtr),Y        ; 924D
    STA SndChanDuty,X           ; 924F
    JMP B1AB_9239               ; 9252
B1AB_9255:
    INY                         ; 9255
    LDA (SndStreamPtr),Y        ; 9256
    BMI B1AB_9262               ; 9258
    ASL A                       ; 925A
B1AB_925B:
    STA SndTranspose,X          ; 925B
    INY                         ; 925E
    JMP ParseCommandsFormat0    ; 925F
B1AB_9262:
    ASL A                       ; 9262
    ORA #$80                    ; 9263
    JMP B1AB_925B               ; 9265
B1AB_9268:
; data region $357268-$357303 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $91CA
    INY                         ; 9268
    LDA (SndStreamPtr),Y        ; 9269
    BEQ B1AB_92AC               ; 926B
    SEC                         ; 926D
    SBC #$50                    ; 926E
    STA SndPitchEnvelope,X      ; 9270
    LDA SndChanMode,X           ; 9273
    ORA #$10                    ; 9276
    STA SndChanMode,X           ; 9278
    INY                         ; 927B
    LDA (SndStreamPtr),Y        ; 927C
    AND #$F0                    ; 927E
    LSR A                       ; 9280
    LSR A                       ; 9281
    LSR A                       ; 9282
    LSR A                       ; 9283
    CMP #$00                    ; 9284
    BEQ B1AB_929E               ; 9286
    STA SndPtr                  ; 9288
    DEC SndPtr                  ; 928A
    BEQ B1AB_929B               ; 928C
    LDA SndChanTempo,X          ; 928E
    CLC                         ; 9291
B1AB_9292:
    ADC SndChanTempo,X          ; 9292
    DEC SndPtr                  ; 9295
    BNE B1AB_9292               ; 9297
    BEQ B1AB_929E               ; 9299
B1AB_929B:
    LDA SndChanTempo,X          ; 929B
B1AB_929E:
    STA SndPitchEnvDelaySet,X   ; 929E
    LDA (SndStreamPtr),Y        ; 92A1
    AND #$0F                    ; 92A3
    STA SndPitchEnvScale,X      ; 92A5
    INY                         ; 92A8
    JMP ParseCommandsFormat0    ; 92A9
B1AB_92AC:
    LDA SndChanMode,X           ; 92AC
    AND #$EF                    ; 92AF
    STA SndChanMode,X           ; 92B1
    INY                         ; 92B4
    JMP ParseCommandsFormat0    ; 92B5
B1AB_92B8:
    INY                         ; 92B8
    LDA SndChanMode,X           ; 92B9
    BPL B1AB_92C6               ; 92BC
    LDA (SndStreamPtr),Y        ; 92BE
    AND #$0F                    ; 92C0
    BEQ B1AB_92E1               ; 92C2
    BNE B1AB_92CA               ; 92C4
B1AB_92C6:
    LDA (SndStreamPtr),Y        ; 92C6
    BEQ B1AB_92E1               ; 92C8
B1AB_92CA:
    CMP #$04                    ; 92CA
    BCC B1AB_92D3               ; 92CC
    SEC                         ; 92CE
    SBC #$03                    ; 92CF
    ORA #$10                    ; 92D1
B1AB_92D3:
    ORA #$40                    ; 92D3
    STA SndEchoMode,X           ; 92D5
    LDA #$00                    ; 92D8
    STA SndPeriodHistIndex,X    ; 92DA
B1AB_92DD:
    INY                         ; 92DD
    JMP ParseCommandsFormat0    ; 92DE
B1AB_92E1:
    LDA #$80                    ; 92E1
    STA SndEchoMode,X           ; 92E3
    BNE B1AB_92DD               ; 92E6
B1AB_92E8:
    INY                         ; 92E8
    LDA (SndStreamPtr),Y        ; 92E9
    STA SndPeriodOffset,X       ; 92EB
    LDA SndChanFlags,X          ; 92EE
    INY                         ; 92F1
    JMP ParseCommandsFormat0    ; 92F2
B1AB_92F5:
    INY                         ; 92F5
    LDA (SndStreamPtr),Y        ; 92F6
    STA SndFrameDivider         ; 92F8
    LDA #$00                    ; 92FB
    STA SndFrameDivCount        ; 92FD
    INY                         ; 9300
    JMP ParseCommandsFormat0    ; 9301
B1AB_9304:
    LDA SndLoopStartLo,X        ; 9304
    STA SndStreamLo,X           ; 9307
    LDA SndLoopStartHi,X        ; 930A
    STA SndStreamHi,X           ; 930D
    JMP B1AB_9346               ; 9310
B1AB_9313:
    INY                         ; 9313
    LDA (SndStreamPtr),Y        ; 9314
    CMP #$FF                    ; 9316
    BNE B1AB_933C               ; 9318
    INY                         ; 931A
    LDA (SndStreamPtr),Y        ; 931B
    STA SndStreamLo,X           ; 931D
    STA SndPtr                  ; 9320
    INY                         ; 9322
    LDA (SndStreamPtr),Y        ; 9323
    STA SndStreamHi,X           ; 9325
    STA SndStreamPtr+1          ; 9328
    LDA SndPtr                  ; 932A
    STA SndStreamPtr            ; 932C
    LDY #$00                    ; 932E
B1AB_9330:
    LDA SndChanFlags,X          ; 9330
    LSR A                       ; 9333
    BCS B1AB_9339               ; 9334
    JMP ParseCommandsFormat0    ; 9336
B1AB_9339:
    JMP ParseCommandsFormat1    ; 9339
B1AB_933C:
    INC SndLoopCount,X          ; 933C
    CMP SndLoopCount,X          ; 933F
    BEQ B1AB_9354               ; 9342
    BCS B1AB_9304               ; 9344
B1AB_9346:
    LDY #$00                    ; 9346
    LDA SndStreamLo,X           ; 9348
    STA SndStreamPtr            ; 934B
    LDA SndStreamHi,X           ; 934D
    STA SndStreamPtr+1          ; 9350
    BNE B1AB_9330               ; 9352
B1AB_9354:
    LDA #$00                    ; 9354
    STA SndLoopCount,X          ; 9356
    LDA SndChanFlags,X          ; 9359
    AND #$F7                    ; 935C
    STA SndChanFlags,X          ; 935E
    INY                         ; 9361
    TYA                         ; 9362
    CLC                         ; 9363
    ADC SndStreamPtr            ; 9364
    STA SndStreamPtr            ; 9366
    LDA #$00                    ; 9368
    TAY                         ; 936A
    ADC SndStreamPtr+1          ; 936B
    STA SndStreamPtr+1          ; 936D
    LDA SndChanFlags,X          ; 936F
    LSR A                       ; 9372
    BCS B1AB_9378               ; 9373
    JMP ParseCommandsFormat0    ; 9375
B1AB_9378:
    LDA SndChanFlags,X          ; 9378
    AND #$FB                    ; 937B
    STA SndChanFlags,X          ; 937D
    JMP ParseCommandsFormat1    ; 9380
RunStreamControl:
; stream commands $FB-$FF: loop start/count, call, return, end
    CMP #$0E                    ; 9383
    BEQ B1AB_9313               ; 9385
    BCC B1AB_938C               ; 9387
    JMP EndSoundChannel         ; 9389
B1AB_938C:
    CMP #$0D                    ; 938C
    BEQ B1AB_93C9               ; 938E
    CMP #$0C                    ; 9390
    BEQ B1AB_93BD               ; 9392
    CMP #$0B                    ; 9394
    BEQ B1AB_93A3               ; 9396
    LDA (SndStreamPtr),Y        ; 9398
    AND #$0F                    ; 939A
    STA SndVolumeLimit,X        ; 939C
    INY                         ; 939F
    JMP ParseCommandsFormat0    ; 93A0
B1AB_93A3:
    INY                         ; 93A3
    TYA                         ; 93A4
    CLC                         ; 93A5
    ADC SndStreamPtr            ; 93A6
    STA SndLoopStartLo,X        ; 93A8
    LDA #$00                    ; 93AB
    ADC SndStreamPtr+1          ; 93AD
    STA SndLoopStartHi,X        ; 93AF
    LDA SndChanFlags,X          ; 93B2
    ORA #$08                    ; 93B5
    STA SndChanFlags,X          ; 93B7
    JMP RunSoundStream          ; 93BA
B1AB_93BD:
    INY                         ; 93BD
    LDA SndChanFlags,X          ; 93BE
    AND #$DF                    ; 93C1
    STA SndChanFlags,X          ; 93C3
    JMP RunSoundStream          ; 93C6
B1AB_93C9:
    LDA SndChanFlags,X          ; 93C9
    AND #$20                    ; 93CC
    BEQ B1AB_93D3               ; 93CE
    JMP B1AB_93F1               ; 93D0
B1AB_93D3:
    JSR ReadStreamPointer       ; 93D3
    INY                         ; 93D6
    TYA                         ; 93D7
    CLC                         ; 93D8
    ADC SndStreamPtr            ; 93D9
    STA SndReturnLo,X           ; 93DB
    LDA #$00                    ; 93DE
    TAY                         ; 93E0
    ADC SndStreamPtr+1          ; 93E1
    STA SndReturnHi,X           ; 93E3
    LDA SndChanFlags,X          ; 93E6
    ORA #$20                    ; 93E9
    STA SndChanFlags,X          ; 93EB
    JMP B1AB_9346               ; 93EE
B1AB_93F1:
    LDA SndReturnLo,X           ; 93F1
    STA SndStreamPtr            ; 93F4
    LDA SndReturnHi,X           ; 93F6
    STA SndStreamPtr+1          ; 93F9
    LDA SndChanFlags,X          ; 93FB
    AND #$DF                    ; 93FE
    STA SndChanFlags,X          ; 9400
    LDY #$00                    ; 9403
    JMP RunSoundStream          ; 9405
EndSoundChannel:
; clears $0C19,X and jumps through the channel's end handler table
    LDA SndChanSound,X          ; 9408
    STA SndScratch              ; 940B
    LDA #$00                    ; 940D
    STA SndChanSound,X          ; 940F
    TXA                         ; 9412
    ASL A                       ; 9413
    TAX                         ; 9414
    LDA B1AB_849B,X             ; 9415
    STA SndPtr                  ; 9418
    INX                         ; 941A
    LDA B1AB_849B,X             ; 941B
    STA SndPtr+1                ; 941E
    LDX SndCurChannel           ; 9420
    JMP (SndPtr)                ; 9423
B1AB_9426:
; data region $357426-$357436 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9412
    LDA #$30                    ; 9426
    JSR GetChannelRegister      ; 9428
    BCS B1AB_9433               ; 942B
    STA SQ1_VOL,X               ; 942D
    JSR SoundRegisterDelay      ; 9430
B1AB_9433:
    LDX SndCurChannel           ; 9433
    RTS                         ; 9436
SilenceTriangle:
; sound driver: $4015 = $0B, triangle linear counter 0, $4015 = $0F (same code as SilenceTriangle in other games)
    LDA #$0B                    ; 9437
    STA SND_CHN                 ; 9439
    LDA #$00                    ; 943C
    STA TRI_LINEAR              ; 943E
    LDA #$0F                    ; 9441
    STA SND_CHN                 ; 9443
    RTS                         ; 9446
B1AB_9447:
    LDX SndCurRegOffset         ; 9447
    LDA #$30                    ; 944A
    STA SQ1_VOL,X               ; 944C
    JSR SoundRegisterDelay      ; 944F
    LDA #$7F                    ; 9452
    STA SQ1_SWEEP,X             ; 9454
    JSR SoundRegisterDelay      ; 9457
    LDA SndChanFlags+4          ; 945A
    AND #$F9                    ; 945D
    STA SndChanFlags+4          ; 945F
    STX SndStoppedReg           ; 9462
    LDA SndChanSound,X          ; 9465
    BEQ B1AB_9470               ; 9468
    LDY SndCurRegOffset         ; 946A
    JSR RestoreMusicChannel     ; 946D
B1AB_9470:
    LDX SndCurChannel           ; 9470
    RTS                         ; 9473
B1AB_9474:
; data region $357474-$357474 (code): bank 1AB $9474: the opcode of LDA #$30 at $9474 (LDA #$30 / STA $400C / JSR $949A / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $849B (.word $9474 at $84A1), read by the code at $9412 with X = channel * 2. Its only read flag is the dummy read after the RTS at $9473
    LDA #$30                    ; 9474
    STA NOISE_VOL               ; 9476
    JSR SoundRegisterDelay      ; 9479
    RTS                         ; 947C
SaveStreamPointer:
; stores ($92)+Y+1 as the channel's stream pointer $0C37/$0C3D
    INY                         ; 947D
    TYA                         ; 947E
    CLC                         ; 947F
    ADC SndStreamPtr            ; 9480
    STA SndStreamLo,X           ; 9482
    LDA #$00                    ; 9485
    ADC SndStreamPtr+1          ; 9487
    STA SndStreamHi,X           ; 9489
    RTS                         ; 948C
ReadStreamPointer:
; next two stream bytes to the channel's stream pointer $0C37/$0C3D
    INY                         ; 948D
    LDA (SndStreamPtr),Y        ; 948E
    STA SndStreamLo,X           ; 9490
    INY                         ; 9493
    LDA (SndStreamPtr),Y        ; 9494
    STA SndStreamHi,X           ; 9496
    RTS                         ; 9499
SoundRegisterDelay:
; ten NOPs; called after every APU register write
    NOP                         ; 949A
    NOP                         ; 949B
    NOP                         ; 949C
    NOP                         ; 949D
    NOP                         ; 949E
    NOP                         ; 949F
    NOP                         ; 94A0
    NOP                         ; 94A1
    NOP                         ; 94A2
    NOP                         ; 94A3
    RTS                         ; 94A4
UpdateSound:
; called by the NMI: power/idle checks, then sound request $0CDF ($FF none, $FE stop all, else StartSoundRequest), UpdateSoundChannels
    JSR CheckPowerAndIdle       ; 94A5
    LDA SndRequest              ; 94A8
    CMP #$FF                    ; 94AB
    BEQ B1AB_94BB               ; 94AD
    CMP #$FE                    ; 94AF
    BEQ B1AB_94BF               ; 94B1
    JSR StartSoundRequest       ; 94B3
    LDA #$FF                    ; 94B6
    STA SndRequest              ; 94B8
B1AB_94BB:
    JSR UpdateSoundChannels     ; 94BB
    RTS                         ; 94BE
B1AB_94BF:
    LDA #$00                    ; 94BF
    STA SndChanSound            ; 94C1
    STA SndChanSound+1          ; 94C4
    STA SndChanSound+2          ; 94C7
    STA SndChanSound+3          ; 94CA
    STA SndChanSound+4          ; 94CD
    STA SndChanSound+5          ; 94D0
    JSR SilenceAPU              ; 94D3
    JSR UpdateSoundChannels     ; 94D6
    LDA #$FF                    ; 94D9
    STA SndRequest              ; 94DB
    RTS                         ; 94DE
StartSoundRequest:
; sound request $0CDF through a table to StartSound
    LDY SndRequest              ; 94DF
    LDA B1AB_8762,Y             ; 94E2
    JSR StartSound              ; 94E5
    RTS                         ; 94E8
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3574E9-$3574E9 (code): bank 1AB $94E9: the opcode of STA $0CDD at $94E9 (STA $0CDD / LDA #$3D / JSR $94FB / LDA $0CDD / JSR $8834 / TAY / LDA #$07 / RTS, the rest is the next line): the target of JMP $94E9 at $8D21 in the drum-note code, taken for a drum sound number below $37. Its only read flag is the dummy read after the RTS at $94E8
    STA SndPeriodHistHi+2       ; 94E9
    LDA #$3D                    ; 94EC
    JSR SelectSoundStubY        ; 94EE
    LDA SndPeriodHistHi+2       ; 94F1
    JSR StartSound              ; 94F4
    TAY                         ; 94F7
    LDA #$07                    ; 94F8
    RTS                         ; 94FA
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 94FB
    CMP #$32                    ; 94FD
    BEQ B1AB_9507               ; 94FF
    CMP #$36                    ; 9501
    BEQ B1AB_9507               ; 9503
    LDY #$3D                    ; 9505
B1AB_9507:
    LDA #$07                    ; 9507
    RTS                         ; 9509
CheckPowerAndIdle:
; CheckPowerButton then CheckIdlePowerOff
    JSR CheckPowerButton        ; 950A
    JSR CheckIdlePowerOff       ; 950D
    RTS                         ; 9510
CheckPowerButton:
; on a change of $412C bit 7: a short press jumps to ReturnToMenu, a hold of $0FF4 frames writes $411C (power off) and clears the signature $0FFC-$0FFF
    LDA PowerSwitchState        ; 9511
    EOR VT_412C                 ; 9514
    AND #$80                    ; 9517
    BEQ B1AB_954F               ; 9519
    LDA VT_412C                 ; 951B
    AND #$80                    ; 951E
    STA PowerSwitchState        ; 9520
    LDA PowerSwitchState        ; 9523
    AND #$80                    ; 9526
    BNE B1AB_9549               ; 9528
    LDA PowerPressTime          ; 952A
    CMP PowerShortPress         ; 952D
    BCS B1AB_9535               ; 9530
    JMP ReturnToMenu            ; 9532
B1AB_9535:
    LDA #$04                    ; 9535
    STA VT_411C                 ; 9537
    LDA #$00                    ; 953A
    STA WarmBootSignature       ; 953C
    STA WarmBootSignature+1     ; 953F
    STA WarmBootSignature+2     ; 9542
    STA WarmBootSignature+3     ; 9545
    RTS                         ; 9548
B1AB_9549:
    LDA #$00                    ; 9549
    STA PowerPressTime          ; 954B
    RTS                         ; 954E
B1AB_954F:
    LDA PowerSwitchState        ; 954F
    BEQ B1AB_955E               ; 9552
    LDA PowerPressTime          ; 9554
    CMP #$FF                    ; 9557
    BEQ B1AB_955E               ; 9559
    INC PowerPressTime          ; 955B
B1AB_955E:
    RTS                         ; 955E
CheckIdlePowerOff:
; idle counter $0FF2/$0FF3 reset by any held button; past $0FF6/$0FF7 writes $411C (power off) and clears the signature
    LDA VT_412C                 ; 955F
    AND #$80                    ; 9562
    BNE B1AB_95A9               ; 9564
    LDA PadHeld                 ; 9566
    BEQ B1AB_9573               ; 9568
    LDA #$00                    ; 956A
    STA IdleTimer               ; 956C
    STA IdleTimer+1             ; 956F
    RTS                         ; 9572
B1AB_9573:
    LDA IdleTimer               ; 9573
    CLC                         ; 9576
    ADC #$01                    ; 9577
    STA IdleTimer               ; 9579
    LDA IdleTimer+1             ; 957C
    ADC #$00                    ; 957F
    STA IdleTimer+1             ; 9581
    LDA IdleTimer+1             ; 9584
    CMP IdleLimit+1             ; 9587
    BCC B1AB_95A9               ; 958A
    BNE B1AB_9596               ; 958C
    LDA IdleTimer               ; 958E
    CMP IdleLimit               ; 9591
    BCC B1AB_95A9               ; 9594
B1AB_9596:
    LDA #$04                    ; 9596
    STA VT_411C                 ; 9598
    LDA #$00                    ; 959B
    STA WarmBootSignature       ; 959D
    STA WarmBootSignature+1     ; 95A0
    STA WarmBootSignature+2     ; 95A3
    STA WarmBootSignature+3     ; 95A6
B1AB_95A9:
    RTS                         ; 95A9
B1AB_95AA:
; data region $3575AA-$3575AA (sound): bank 1AB $95AA: byte 0 ($00, the track count) of the header of sound 6, which entry 6 ($879E, read in recordings) of the sound pointer table $8792 points to: StartSoundTracks reads it by LDA ($9A),Y with Y = 0 at $885E (LDY #$00 at $885C) before the track entries from $95AB, which the recordings read through the same pointer after INY, so the header's first byte was read too. Its own read flag is also the dummy read after the RTS at $95A9
    .byte $00,$04
    .addr B1AB_95AE             ; 95AC
B1AB_95AE:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1AB_95C2:
    .byte $00,$04
    .addr B1AB_95C6             ; 95C4
B1AB_95C6:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1AB_9603:
; data region $357603-$357606 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $8792 and read by StartSound $8834
    .byte $00,$04
    .addr B1AB_9607             ; 9605
B1AB_9607:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1AB_960D:
    .byte $00,$04
    .addr B1AB_9611             ; 960F
B1AB_9611:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1AB_9617:
    .byte $01,$00
    .addr B1AB_961E             ; 9619
    .byte $01
    .addr B1AB_96A5             ; 961C
B1AB_961E:
    .byte $E9,$30,$EA,$05,$D6,$B1,$17,$72,$E2,$40,$20,$01,$20,$00,$E3,$B1
    .byte $E2,$00,$E3,$B0,$91,$E2,$01,$C1,$E3,$B0,$90,$81,$80,$50,$41,$40
    .byte $20,$00,$E4,$B0,$E3,$01,$C1,$C1,$23,$C1,$90,$20,$50,$20,$90,$20
    .byte $50,$20,$C1,$43,$41,$40,$80,$B0,$80,$40,$80,$B0,$80,$9F,$41,$41
    .byte $41,$41,$41,$51,$41,$21,$21,$21,$21,$21,$21,$41,$21,$01,$E4,$41
    .byte $E3,$41,$E2,$41,$E3,$41,$E4,$41,$E3,$41,$E2,$41,$E3,$41,$91,$41
    .byte $01,$E4,$91,$41,$01,$93,$E3,$41,$41,$41,$41,$41,$51,$41,$21,$21
    .byte $21,$21,$21,$21,$41,$21,$01,$E4,$B1,$B1,$B1,$B1,$B1,$E3,$41,$81
    .byte $B1,$9F,$FE,$FF
    .addr B1AB_961E             ; 96A2
; data region $3576A4-$3576A4 (unused): $FD byte after the closing $FE $FF $961E jump of a song stream: the driver jumps before reaching it (the same $FD follows the stream ending at $9735)
    .byte $FD
B1AB_96A5:
    .byte $EA,$05,$D6,$B1,$17,$72,$E3,$00,$20,$41,$E4,$B0,$E3,$00,$20,$C0
    .byte $E4,$90,$B0,$E3,$00,$C0,$E4,$40,$C0,$40,$C0,$41,$B1,$41,$B1,$70
    .byte $50,$40,$20,$01,$C1,$E3,$21,$91,$51,$91,$E4,$91,$21,$51,$91,$41
    .byte $81,$41,$81,$41,$81,$41,$81,$91,$E3,$01,$21,$41,$21,$C1,$01,$E4
    .byte $91,$91,$91,$91,$91,$91,$E3,$01,$E4,$B1,$91,$51,$91,$91,$91,$91
    .byte $E3,$01,$E4,$B1,$91,$E3,$45,$41,$41,$81,$C3,$E4,$91,$C1,$C1,$91
    .byte $C1,$91,$C1,$91,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41,$01,$41,$E4
    .byte $91,$E3,$51,$21,$51,$E4,$91,$E3,$51,$21,$51,$E4,$41,$B1,$81,$B1
    .byte $41,$B1,$81,$B1,$91,$E3,$01,$41,$91,$01,$41,$91,$E2,$01,$FE,$FF
    .addr B1AB_96A5             ; 9735
; data region $357737-$357737 (unused): $FD byte after the closing $FE $FF $96A5 jump of the last song stream, before the $00 fill to the end of the bank: the driver jumps before reaching it
    .incbin "baserom.bin", $357737, $08C9   ; never accessed in recorded play
