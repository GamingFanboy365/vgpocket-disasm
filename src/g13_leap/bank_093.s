; Leap -- bank $093, file $126000-$127FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 224, graphics 0, untouched 7968
.segment "BANK_093"

    .byte $06,$06,$00,$00,$00,$80,$00,$40,$00,$07,$00,$FF,$00,$0E,$0C,$42
    .byte $00,$04,$00,$00,$00,$C0,$00,$30,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$02,$00,$00,$00,$30,$01,$30,$00,$03,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$70,$01,$20,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$05,$00,$00,$00,$A0,$01,$A0,$00,$06,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$10,$02,$60,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$40,$02,$E0,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$06,$00,$00,$00,$80,$02,$A0,$00,$07,$00,$FF,$00,$0E,$0C,$42
    .byte $00,$05,$00,$00,$00,$C0,$02,$90,$00,$06,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$00,$03,$C0,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$40,$03,$60,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$05,$00,$00,$00,$80,$03,$90,$00,$06,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$04,$00,$00,$00,$C0,$03,$30,$00,$05,$00,$FF,$00,$0E,$0C,$2A
    .byte $00,$06,$00,$00,$00,$00,$04,$C0,$00,$07,$00,$FF,$00,$0E,$0C,$42
    .byte $00
; data region $1260E1-$126711 (map): Leap map 0 object list (bank 093 at $8001, pointer at map record $C491+4): 16-byte records read in turn by SpawnMapObjects (09E:D5F1) with index $0C00, up to the record whose first byte is $FF at $8711 (113 records); recordings read records 0-13
    .incbin "baserom.bin", $1260E1, $1F1F   ; never accessed in recorded play
