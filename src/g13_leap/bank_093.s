; Leap -- bank $093, file $126000-$127FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 224, graphics 0, untouched 7968
.segment "BANK_093"

; data region $126000-$126000 (unused): bank 093 $8000: bank number byte $06 (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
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
    .incbin "baserom.bin", $1260E1, $0631   ; never accessed in recorded play
; data region $126712-$126712 (unused): bank 093 $8712: the $FF end mark of an empty object list, pointed at only by the word at +6 of the map record $C491; LoadMap reads +0..+3 and SpawnMapObjects +4/+5 of the record, and no code reads +6
    .incbin "baserom.bin", $126712, $18EE   ; never accessed in recorded play
