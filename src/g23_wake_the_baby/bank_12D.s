; Wake the Baby -- bank $12D, file $25A000-$25BFFF, CPU $A000-$BFFF
; code 656 bytes, CPU data 3175, graphics 0, untouched 4429
.segment "BANK_12D"

; data region $25A000-$25A000 (unused): bank number byte: the first byte of each of the module's last banks holds that bank's index in the module ($12C: 4, $12D: 5, $12E: 6, $12F: 7; Bird Craze and Fungi do the same); nothing reads it here; the occupancy-map pointer table follows at $A001
    .byte $05
B12D_A001:
    .addr B12D_A02B             ; A001
; data region $25A003-$25A02A (table): bank 12D: occupancy-map pointer table at $A001, 21 words for levels 0-$14, read by LoadLevel ($C32A/$C335, bank 12E) with level $0802 * 2; PlayLevels ($C1FE) plays levels while $0802 < $15
    .addr B12D_A06B             ; A003
    .addr B12D_A0AB             ; A005
    .addr B12D_A0EB             ; A007
    .addr B12D_A12B             ; A009
    .addr B12D_A16B             ; A00B
    .addr B12D_A1AB             ; A00D
    .addr B12D_A1EB             ; A00F
    .addr B12D_A22B             ; A011
    .addr B12D_A26B             ; A013
    .addr B12D_A2AB             ; A015
    .addr B12D_A2EB             ; A017
    .addr B12D_A32B             ; A019
    .addr B12D_A36B             ; A01B
    .addr B12D_A3AB             ; A01D
    .addr B12D_A3EB             ; A01F
    .addr B12D_A42B             ; A021
    .addr B12D_A46B             ; A023
    .addr B12D_A4AB             ; A025
    .addr B12D_A4EB             ; A027
    .addr B12D_A52B             ; A029
B12D_A02B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$04,$02,$02,$04,$04,$06
    .byte $06,$00,$04,$00,$04,$04,$04,$06,$06,$01,$01,$00,$04,$00,$04,$00
    .byte $06,$02,$02,$00,$04,$00,$04,$06,$06,$00,$00,$00,$04,$00,$00,$06
    .byte $06,$00,$00,$00,$00,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A06B:
    .byte $06
; data region $25A06C-$25A56A (map): bank 12D: level occupancy maps at $A02B + level * $40 (pointer table $A001), LoadLevel copies 65 bytes ($00-$40) of each to $0860 for levels 0-$14 ($A02B-$A56B)
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$04,$00,$00,$03,$03,$03,$06,$06
    .byte $04,$02,$02,$05,$02,$02,$06,$06,$01,$01,$04,$05,$00,$04,$00,$06
    .byte $02,$02,$04,$05,$00,$04,$06,$06,$03,$03,$03,$00,$04,$00,$06,$06
    .byte $00,$03,$03,$03,$04,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A0AB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$04,$00,$05,$00,$02,$02,$06
    .byte $06,$04,$00,$05,$00,$00,$05,$06,$06,$01,$01,$05,$00,$00,$05,$00
    .byte $06,$00,$00,$03,$03,$03,$05,$06,$06,$00,$00,$00,$00,$04,$00,$06
    .byte $06,$00,$03,$03,$03,$04,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A0EB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$00,$05,$04,$02,$02,$06
    .byte $06,$00,$00,$05,$04,$00,$05,$06,$06,$01,$01,$05,$00,$04,$05,$00
    .byte $06,$00,$03,$03,$03,$04,$05,$06,$06,$04,$02,$02,$04,$00,$00,$06
    .byte $06,$04,$02,$02,$04,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A12B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$04,$00,$03,$03,$03,$00,$06
    .byte $06,$04,$02,$02,$04,$00,$05,$06,$06,$01,$01,$04,$04,$00,$05,$00
    .byte $06,$00,$00,$04,$00,$00,$05,$06,$06,$00,$00,$04,$02,$02,$00,$06
    .byte $06,$00,$00,$04,$03,$03,$03,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A16B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$00,$05,$00,$00,$06
    .byte $06,$05,$00,$00,$05,$00,$00,$06,$06,$05,$01,$01,$05,$00,$00,$00
    .byte $06,$05,$00,$04,$03,$03,$03,$06,$06,$00,$00,$04,$00,$00,$04,$06
    .byte $06,$00,$03,$03,$03,$00,$04,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A1AB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$04,$05,$00,$00,$06
    .byte $06,$02,$02,$04,$05,$00,$00,$06,$06,$00,$01,$01,$05,$00,$00,$00
    .byte $06,$05,$00,$03,$03,$03,$00,$06,$06,$05,$00,$00,$00,$02,$02,$06
    .byte $06,$05,$00,$03,$03,$03,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A1EB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$02,$02,$00,$05,$06
    .byte $06,$00,$00,$00,$00,$04,$05,$06,$06,$01,$01,$04,$00,$04,$05,$00
    .byte $06,$05,$04,$04,$02,$02,$00,$06,$06,$05,$04,$00,$04,$02,$02,$06
    .byte $06,$05,$02,$02,$04,$02,$02,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A22B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$00,$04,$02,$02,$00,$06
    .byte $06,$00,$00,$04,$00,$04,$00,$06,$06,$00,$04,$01,$01,$04,$00,$00
    .byte $06,$00,$04,$00,$00,$02,$02,$06,$06,$03,$03,$03,$00,$04,$00,$06
    .byte $06,$00,$00,$00,$00,$04,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A26B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$03,$03,$03,$04,$00,$00,$06
    .byte $06,$00,$00,$05,$04,$02,$02,$06,$06,$01,$01,$05,$00,$00,$05,$00
    .byte $06,$04,$00,$05,$02,$02,$05,$06,$06,$04,$04,$03,$03,$03,$05,$06
    .byte $06,$00,$04,$02,$02,$02,$02,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A2AB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$03,$03,$03,$00,$00,$05,$06
    .byte $06,$00,$00,$04,$02,$02,$05,$06,$06,$00,$00,$04,$01,$01,$05,$00
    .byte $06,$00,$00,$04,$04,$02,$02,$06,$06,$00,$00,$04,$04,$02,$02,$06
    .byte $06,$03,$03,$03,$00,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A2EB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$04,$00,$04,$03,$03,$03,$06
    .byte $06,$04,$00,$04,$05,$02,$02,$06,$06,$04,$01,$01,$05,$00,$00,$00
    .byte $06,$04,$00,$00,$05,$02,$02,$06,$06,$00,$04,$02,$02,$00,$04,$06
    .byte $06,$00,$04,$03,$03,$03,$04,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A32B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$04,$05,$00,$00,$06
    .byte $06,$00,$00,$04,$05,$00,$00,$06,$06,$05,$01,$01,$05,$00,$00,$00
    .byte $06,$05,$00,$03,$03,$03,$00,$06,$06,$05,$00,$00,$00,$00,$00,$06
    .byte $06,$03,$03,$03,$00,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A36B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$04,$04,$00,$03,$03,$03,$06
    .byte $06,$04,$04,$00,$04,$00,$04,$06,$06,$01,$01,$00,$04,$05,$04,$00
    .byte $06,$00,$03,$03,$03,$05,$00,$06,$06,$04,$00,$04,$00,$05,$04,$06
    .byte $06,$04,$00,$04,$02,$02,$04,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A3AB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$04,$00,$03,$03,$03,$05,$06
    .byte $06,$04,$00,$00,$02,$02,$05,$06,$06,$01,$01,$04,$04,$00,$05,$00
    .byte $06,$00,$00,$04,$04,$02,$02,$06,$06,$00,$00,$04,$02,$02,$00,$06
    .byte $06,$00,$00,$04,$03,$03,$03,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A3EB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$04,$05,$02,$02,$05,$06
    .byte $06,$00,$04,$05,$00,$00,$05,$06,$06,$01,$01,$05,$00,$00,$05,$00
    .byte $06,$04,$00,$02,$02,$02,$02,$06,$06,$04,$02,$02,$04,$04,$00,$06
    .byte $06,$03,$03,$03,$04,$04,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A42B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$00,$03,$03,$03,$00,$06
    .byte $06,$00,$00,$04,$04,$00,$00,$06,$06,$01,$01,$04,$04,$00,$00,$00
    .byte $06,$02,$02,$04,$02,$02,$05,$06,$06,$04,$04,$04,$02,$02,$05,$06
    .byte $06,$04,$04,$00,$02,$02,$05,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A46B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$05,$02,$02,$05,$06
    .byte $06,$00,$00,$05,$04,$00,$05,$06,$06,$01,$01,$05,$04,$00,$05,$00
    .byte $06,$00,$02,$02,$02,$02,$00,$06,$06,$04,$00,$00,$04,$00,$00,$06
    .byte $06,$04,$02,$02,$04,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A4AB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$02,$02,$03,$03,$03,$00,$06
    .byte $06,$04,$00,$00,$04,$02,$02,$06,$06,$04,$01,$01,$04,$00,$05,$00
    .byte $06,$00,$00,$05,$02,$02,$05,$06,$06,$02,$02,$05,$00,$00,$05,$06
    .byte $06,$00,$00,$05,$03,$03,$03,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A4EB:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$00,$02,$02,$02,$02,$05,$06
    .byte $06,$02,$02,$04,$00,$05,$05,$06,$06,$01,$01,$04,$00,$05,$05,$00
    .byte $06,$05,$03,$03,$03,$05,$00,$06,$06,$05,$00,$00,$04,$02,$02,$06
    .byte $06,$05,$02,$02,$04,$02,$02,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A52B:
    .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$05,$03,$03,$03,$02,$02,$06
    .byte $06,$05,$04,$00,$02,$02,$05,$06,$06,$05,$04,$00,$01,$01,$05,$00
    .byte $06,$03,$03,$03,$04,$00,$05,$06,$06,$00,$00,$04,$04,$02,$02,$06
    .byte $06,$02,$02,$04,$00,$00,$00,$06,$06,$06,$06,$06,$06,$06,$06,$06
B12D_A56B:
    .addr B12D_A595             ; A56B
; data region $25A56D-$25A594 (table): bank 12D: piece-map pointer table at $A56B, 21 words for levels 0-$14, read by LoadLevel ($C325/$C330, bank 12E) with level $0802 * 2
    .addr B12D_A5CD             ; A56D
    .addr B12D_A60D             ; A56F
    .addr B12D_A64D             ; A571
    .addr B12D_A68D             ; A573
    .addr B12D_A6CD             ; A575
    .addr B12D_A70D             ; A577
    .addr B12D_A74D             ; A579
    .addr B12D_A78D             ; A57B
    .addr B12D_A7CD             ; A57D
    .addr B12D_A80D             ; A57F
    .addr B12D_A84D             ; A581
    .addr B12D_A88D             ; A583
    .addr B12D_A8CD             ; A585
    .addr B12D_A90D             ; A587
    .addr B12D_A94D             ; A589
    .addr B12D_A98D             ; A58B
    .addr B12D_A9CD             ; A58D
    .addr B12D_AA0D             ; A58F
    .addr B12D_AA4D             ; A591
    .addr B12D_AA8D             ; A593
B12D_A595:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$02,$00,$04,$04,$00
    .byte $00,$00,$00,$00,$04,$00,$00,$00,$00,$01,$00,$00,$00,$00,$04,$00
    .byte $00,$02,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B12D_A5CD:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $25A5D6-$25AACD (map): bank 12D: level piece maps pointed to by the table at $A56B ($A595, then $A5CD + (level-1) * $40), LoadLevel copies 65 bytes ($00-$40) of each to $08A0 for levels 0-$14 (last ends at $AACD)
    .byte $04,$00,$00,$03,$00,$00,$00,$00,$00,$02,$00,$05,$02,$00,$00,$00
    .byte $01,$00,$04,$00,$00,$04,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00
    .byte $03,$00,$00,$00,$04,$00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
B12D_A60D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$05,$00,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A64D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$04,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$05,$00,$00,$01,$00,$00,$00,$04,$00,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$04,$02,$00,$04,$00,$00,$00
    .byte $00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A68D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$03,$00,$00,$00,$00
    .byte $00,$00,$02,$00,$04,$00,$05,$00,$00,$01,$00,$04,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A6CD:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$05,$00,$00,$00
    .byte $00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$04,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A70D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$04,$05,$00,$00,$00
    .byte $00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00
    .byte $00,$05,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A74D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02,$00,$00,$05,$00
    .byte $00,$00,$00,$00,$00,$04,$00,$00,$00,$01,$00,$04,$00,$00,$00,$00
    .byte $00,$05,$04,$00,$02,$00,$00,$00,$00,$00,$00,$00,$04,$02,$00,$00
    .byte $00,$00,$02,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A78D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$04,$00,$00,$00,$00,$04,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$02,$00,$00,$00,$03,$00,$00,$00,$04,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A7CD:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$04,$00,$00,$00
    .byte $00,$00,$00,$05,$00,$02,$00,$00,$00,$01,$00,$00,$00,$00,$05,$00
    .byte $00,$04,$00,$00,$02,$00,$00,$00,$00,$00,$04,$03,$00,$00,$00,$00
    .byte $00,$00,$00,$02,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A80D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00,$05,$00
    .byte $00,$00,$00,$04,$02,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00
    .byte $00,$00,$00,$04,$04,$02,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00
    .byte $00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A84D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$04,$03,$00,$00,$00
    .byte $00,$00,$00,$00,$05,$02,$00,$00,$00,$04,$01,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$04,$02,$00,$00,$04,$00
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A88D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$04,$05,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$01,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A8CD:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$04,$00,$03,$00,$00,$00
    .byte $00,$00,$00,$00,$04,$00,$04,$00,$00,$01,$00,$00,$00,$05,$00,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$04,$00,$04,$00,$00,$04,$00
    .byte $00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A90D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$03,$00,$00,$05,$00
    .byte $00,$00,$00,$00,$02,$00,$00,$00,$00,$01,$00,$04,$04,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$04,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A94D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$05,$02,$00,$05,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$04,$00,$02,$00,$02,$00,$00,$00,$00,$02,$00,$04,$04,$00,$00
    .byte $00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A98D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$00
    .byte $00,$00,$00,$04,$04,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$02,$00,$04,$02,$00,$05,$00,$00,$04,$04,$00,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_A9CD:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$05,$02,$00,$05,$00
    .byte $00,$00,$00,$00,$04,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$02,$00,$02,$00,$00,$00,$00,$04,$00,$00,$04,$00,$00,$00
    .byte $00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_AA0D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$03,$00,$00,$00,$00
    .byte $00,$04,$00,$00,$04,$02,$00,$00,$00,$00,$01,$00,$00,$00,$05,$00
    .byte $00,$00,$00,$05,$02,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_AA4D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$02,$00,$05,$00
    .byte $00,$02,$00,$04,$00,$05,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00
    .byte $00,$05,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$02,$00,$00
    .byte $00,$00,$02,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_AA8D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$03,$00,$00,$02,$00,$00
    .byte $00,$00,$04,$00,$02,$00,$05,$00,$00,$00,$00,$00,$01,$00,$00,$00
    .byte $00,$03,$00,$00,$04,$00,$00,$00,$00,$00,$00,$04,$00,$02,$00,$00
    .byte $00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B12D_AACD:
    .byte $00
; data region $25AACE-$25AB05 (table): bank 12D: per-cell PPU address low bytes at $AACD, 56 cells, read by DrawNextPiece $C3A5 (cell counter $0800 1-$38) and the piece drawers ($CAAC, $CAD5, $C509, $CEF6) with the anchor cell $0811
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$C7,$CA,$CD,$D0,$D3,$D6,$00,$00
    .byte $27,$2A,$2D,$30,$33,$36,$00,$00,$87,$8A,$8D,$90,$93,$96,$00,$00
    .byte $E7,$EA,$ED,$F0,$F3,$F6,$00,$00,$47,$4A,$4D,$50,$53,$56,$00,$00
    .byte $A7,$AA,$AD,$B0,$B3,$B6,$00
B12D_AB05:
    .byte $00
; data region $25AB06-$25AB3C (table): bank 12D: per-cell PPU address high bytes at $AB05, 56 cells, read with the same cell indexes as $AACD ($C3AA, $CAB1, $CADA, $C50E, $CEFB)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$02,$02
B12D_AB3D:
    .byte $43
; data region $25AB3E-$25AB3E (table): bank 12D: awake-baby tile low bytes at $AB3D by baby $0803 (0-2, set by the instruction screen $AEF7/$AF43), read at $C3E0/$C3E5/$C51E/$C523/$C531/$C564
    .byte $03,$A3
B12D_AB40:
    .byte $05
; data region $25AB41-$25AB41 (table): bank 12D: awake-baby tile high bytes at $AB40 by baby $0803 (0-2, set by the instruction screen $AEF7/$AF43), read at $C3E0/$C3E5/$C51E/$C523/$C531/$C564
    .byte $06,$05
B12D_AB43:
    .byte $03
; data region $25AB44-$25AB45 (table): bank 12D: sprite numbers at $AB43 by baby $0803 (0-2, set by the instruction screen $AEF7/$AF43), read at $C3E0/$C3E5/$C51E/$C523/$C531/$C564
    .byte $08,$05
B12D_AB46:
; data region $25AB46-$25AB46 (table): entry 0 ($00) of the 6-byte piece-type table at $AB46, read with piece type 1-5 by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0 (the jump table at $C979 has five types); type 0 is no piece
    .byte $00
; data region $25AB47-$25AB4B (table): bank 12D: piece-type table at $AB46 (6 bytes), read with piece type 1-5 (the jump table at $C979 has five types) by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0
    .byte $43,$E3,$80,$E0,$89
B12D_AB4C:
; data region $25AB4C-$25AB4C (table): entry 0 ($00) of the 6-byte piece-type table at $AB4C, read with piece type 1-5 by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0 (the jump table at $C979 has five types); type 0 is no piece
    .byte $00
; data region $25AB4D-$25AB51 (table): bank 12D: piece-type table at $AB4C (6 bytes), read with piece type 1-5 (the jump table at $C979 has five types) by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0
    .byte $05,$04,$04,$04,$04
B12D_AB52:
; data region $25AB52-$25AB52 (table): entry 0 ($00) of the 6-byte piece-type table at $AB52, read with piece type 1-5 by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0 (the jump table at $C979 has five types); type 0 is no piece
    .byte $00,$06,$06
; data region $25AB55-$25AB57 (table): bank 12D: piece-type table at $AB52 (6 bytes), read with piece type 1-5 (the jump table at $C979 has five types) by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0
    .byte $09,$03,$03
B12D_AB58:
; data region $25AB58-$25AB58 (table): entry 0 ($00) of the 6-byte piece-type table at $AB58, read with piece type 1-5 by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0 (the jump table at $C979 has five types); type 0 is no piece
    .byte $00,$03,$03
; data region $25AB5B-$25AB5D (table): bank 12D: piece-type table at $AB58 (6 bytes), read with piece type 1-5 (the jump table at $C979 has five types) by DrawNextPiece $C3B3-$C3C2 and DrawPieceAtAnchor/DrawPieceSelected $CABA-$CAF0
    .byte $03,$06,$09
B12D_AB5E:
; data region $25AB5E-$25AB66 (table): cells 0-8 of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker X table at $AB5E, read by FindAnchorType1/2 ($C9BA/$C9E4) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $25AB67-$25AB6C (table): bank 12D: marker X by cell at $AB5E (56 cells), read by FindAnchorType1/2 ($C9BA/$C9E4) with the cursor cell $0812 (columns 1-6, rows 1-6 from PickPieceAtCursor $C926 bounds)
    .byte $50,$68,$80,$98,$B0,$C8
; data region $25AB6D-$25AB6E (table): cells 15 (col 7 row 1), 16 (col 0 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker X table at $AB5E, read by FindAnchorType1/2 ($C9BA/$C9E4) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AB6F-$25AB70 (table): bank 12D: marker X by cell at $AB5E (56 cells), read by FindAnchorType1/2 ($C9BA/$C9E4) with the cursor cell $0812 (columns 1-6, rows 1-6 from PickPieceAtCursor $C926 bounds)
    .byte $50,$68,$80,$98,$B0,$C8,$00,$00,$50,$68,$80,$98,$B0,$C8,$00,$00
    .byte $50,$68,$80,$98,$B0,$C8,$00,$00,$50,$68,$80,$98,$B0,$C8,$00,$00
    .byte $50,$68,$80,$98,$B0
; data region $25AB94-$25AB96 (table): bank 12D: cells 54 and 55 of the marker X table at $AB5E (56 cells) and cell 0 of the marker Y table at $AB96: border cells outside the 6 x 6 playing area; both are read by FindAnchorType1-3 with the cursor cell $0812 or its neighbour
    .byte $C8,$00
B12D_AB96:
    .byte $00
; data region $25AB97-$25AB9D (table): cells 1-7 of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00,$00,$00,$00,$00,$00
; data region $25AB9E-$25ABA4 (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$3B,$3B,$3B,$3B,$3B,$3B
; data region $25ABA5-$25ABA5 (table): cells 15 (col 7 row 1) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABA6-$25ABAC (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$53,$53,$53,$53,$53,$53
; data region $25ABAD-$25ABAD (table): cells 23 (col 7 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABAE-$25ABB4 (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$6B,$6B,$6B,$6B,$6B,$6B
; data region $25ABB5-$25ABB5 (table): cells 31 (col 7 row 3) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABB6-$25ABBC (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$83,$83,$83,$83,$83,$83
; data region $25ABBD-$25ABBD (table): cells 39 (col 7 row 4) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABBE-$25ABC4 (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$9B,$9B,$9B,$9B,$9B,$9B
; data region $25ABC5-$25ABC5 (table): cells 47 (col 7 row 5) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABC6-$25ABCC (table): bank 12D: marker Y by cell at $AB96 (56 cells), read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 or the cell left of it
    .byte $00,$B3,$B3,$B3,$B3,$B3,$B3
; data region $25ABCD-$25ABCD (table): cells 55 (col 7 row 6) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) marker Y table at $AB96, read by FindAnchorType1-3 ($C9C0/$C9EA/$CA2E) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
B12D_ABCE:
; data region $25ABCE-$25ABD5 (table): cells 0-7 of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $25ABD6-$25ABDC (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00
; data region $25ABDD-$25ABDD (table): cells 15 (col 7 row 1) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABDE-$25ABE4 (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00
; data region $25ABE5-$25ABE5 (table): cells 23 (col 7 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABE6-$25ABEC (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00
; data region $25ABED-$25ABED (table): cells 31 (col 7 row 3) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABEE-$25ABF4 (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00
; data region $25ABF5-$25ABF5 (table): cells 39 (col 7 row 4) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABF6-$25ABFC (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00
; data region $25ABFD-$25ABFD (table): cells 47 (col 7 row 5) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) long-piece marker X table at $ABCE, read by FindAnchorType3 ($CA28) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25ABFE-$25ABFF (table): bank 12D: marker X for long pieces by cell at $ABCE, read by FindAnchorType3 $CA28 with the cursor cell $0812 or the cell left of it
    .byte $00,$5C,$74,$8C,$A4,$00,$00,$00
B12D_AC06:
    .byte $00,$00,$00
; data region $25AC09-$25AC0C (table): bank 12D: marker X for upright pieces by cell at $AC06, read by FindAnchorType4/5 ($CA52/$CA9C) with the cursor cell $0812 or the cell above it
    .byte $00,$00,$00,$00
; data region $25AC0D-$25AC0E (table): cells 7 (col 7 row 0), 8 (col 0 row 1) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker X table at $AC06, read by FindAnchorType4/5 ($CA52/$CA9C) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC0F-$25AC12 (table): bank 12D: marker X for upright pieces by cell at $AC06, read by FindAnchorType4/5 ($CA52/$CA9C) with the cursor cell $0812 or the cell above it
    .byte $44,$5C,$74,$8C,$A4,$BC
; data region $25AC15-$25AC16 (table): cells 15 (col 7 row 1), 16 (col 0 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker X table at $AC06, read by FindAnchorType4/5 ($CA52/$CA9C) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC17-$25AC19 (table): bank 12D: marker X for upright pieces by cell at $AC06, read by FindAnchorType4/5 ($CA52/$CA9C) with the cursor cell $0812 or the cell above it
    .byte $44,$5C,$74,$8C,$A4,$BC,$00,$00,$44,$5C,$74,$8C,$A4,$BC,$00,$00
    .byte $44,$5C,$74,$8C,$A4,$BC,$00,$00,$44,$5C,$74,$8C,$A4,$BC
; data region $25AC35-$25AC3E (table): bank 12D: cells 47-55 of the marker X table for upright pieces at $AC06 (56 cells) and cell 0 of the marker Y table at $AC3E, read by FindAnchorType4/5 with the cursor cell $0812 or its neighbour
    .byte $00,$00,$44,$5C,$74,$8C,$A4,$BC,$00
B12D_AC3E:
    .byte $00
; data region $25AC3F-$25AC46 (table): cells 1-8 of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00,$00,$00,$00,$00,$00,$00
; data region $25AC47-$25AC4A (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $47,$47,$47,$47,$47,$47
; data region $25AC4D-$25AC4E (table): cells 15 (col 7 row 1), 16 (col 0 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC4F-$25AC54 (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $5F,$5F,$5F,$5F,$5F,$5F
; data region $25AC55-$25AC56 (table): cells 23 (col 7 row 2), 24 (col 0 row 3) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC57-$25AC5B (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $77,$77,$77,$77,$77,$77
; data region $25AC5D-$25AC5E (table): cells 31 (col 7 row 3), 32 (col 0 row 4) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC5F-$25AC64 (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $8F,$8F,$8F,$8F,$8F,$8F
; data region $25AC65-$25AC66 (table): cells 39 (col 7 row 4), 40 (col 0 row 5) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC67-$25AC6C (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $A7,$A7,$A7,$A7,$A7,$A7
; data region $25AC6D-$25AC6E (table): cells 47 (col 7 row 5), 48 (col 0 row 6) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC6F-$25AC74 (table): bank 12D: marker Y for upright pieces by cell at $AC3E, read by FindAnchorType4 $CA58 with the cursor cell $0812
    .byte $00,$00,$00,$00,$00,$00
; data region $25AC75-$25AC75 (table): cells 55 (col 7 row 6) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) upright-piece marker Y table at $AC3E, read by FindAnchorType4 ($CA58) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
B12D_AC76:
; data region $25AC76-$25AC76 (table): cells 0 (col 0 row 0) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
; data region $25AC77-$25AC7C (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $00,$00,$00,$00,$00,$00
; data region $25AC7D-$25AC7E (table): cells 7 (col 7 row 0), 8 (col 0 row 1) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC7F-$25AC84 (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $53,$53,$53,$53,$53,$53
; data region $25AC85-$25AC86 (table): cells 15 (col 7 row 1), 16 (col 0 row 2) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC87-$25AC8C (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $6B,$6B,$6B,$6B,$6B,$6B
; data region $25AC8D-$25AC8E (table): cells 23 (col 7 row 2), 24 (col 0 row 3) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC8F-$25AC94 (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $83,$83,$83,$83,$83,$83
; data region $25AC95-$25AC96 (table): cells 31 (col 7 row 3), 32 (col 0 row 4) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC97-$25AC9C (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $9B,$9B,$9B,$9B,$9B,$9B
; data region $25AC9D-$25AC9E (table): cells 39 (col 7 row 4), 40 (col 0 row 5) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25AC9F-$25ACA4 (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $00,$00,$00,$00,$00,$00
; data region $25ACA5-$25ACA6 (table): cells 47 (col 7 row 5), 48 (col 0 row 6) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00,$00
; data region $25ACA7-$25ACAC (table): bank 12D: marker Y for tall pieces by cell at $AC76, read by FindAnchorType5 $CAA2 with the cursor cell $0812 or the cell above it
    .byte $00,$00,$00,$00,$00,$00
; data region $25ACAD-$25ACAD (table): cells 55 (col 7 row 6) of the 56-cell (8 columns x 7 rows, cell = row*8 + column) tall-piece marker Y table at $AC76, read by FindAnchorType5 ($CAA2) with the cursor cell $0812 (or its neighbour): border cells holding $00 outside the 6 x 6 playing area, which no recording read
    .byte $00
B12D_ACAE:
    .byte $8C,$8D,$8E,$8F,$90,$91,$92,$93,$94,$95
B12D_ACB8:
    .byte $0C
; data region $25ACB9-$25ACCC (table): bank 12D: sprite numbers by level at $ACB8, read by $CC26 with the level $0802 (0-$14)
    .byte $0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C
    .byte $1D,$1E,$1F,$20
B12D_ACCD:
; data region $25ACCD-$25ACCF (table): bank 12D: time-bar table at $ACCD (20 entries), read by RedrawTimeBar $ADCC-$ADDA and $CC88-$CC96 with the time left $081A below $14
    .byte $64,$66,$64,$66,$64,$66,$64,$66,$64,$65,$64,$65,$64,$65,$64,$65
    .byte $64,$65,$64,$65
B12D_ACE1:
; data region $25ACE1-$25ACE3 (table): bank 12D: time-bar table at $ACE1 (20 entries), read by RedrawTimeBar $ADCC-$ADDA and $CC88-$CC96 with the time left $081A below $14
    .byte $22,$22,$02,$02,$E2,$E2,$C2,$C2,$A2,$A2,$82,$82,$62,$62,$42,$42
    .byte $22,$22,$02,$02
B12D_ACF5:
; data region $25ACF5-$25ACF7 (table): bank 12D: time-bar table at $ACF5 (20 entries), read by RedrawTimeBar $ADCC-$ADDA and $CC88-$CC96 with the time left $081A below $14
    .byte $03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02
B12D_AD09:
    .byte $46,$46,$46,$46,$46,$46,$46,$46,$46,$46
B12D_AD13:
    .byte $22,$02,$E2,$C2,$A2,$82,$62,$42,$22,$02
B12D_AD1D:
    .byte $03,$03,$02,$02,$02,$02,$02,$02,$02,$02
B12D_AD27:
    .byte $0C
; data region $25AD28-$25AD28 (table): bank 12D: time-bar tile low bytes at $AD27 by baby $0803 (0-2), read at $AD85/$CCD9, $CD0C, $C2FA
    .byte $10,$14
B12D_AD2A:
    .byte $8C
; data region $25AD2B-$25AD2C (table): bank 12D: time-bar tile high bytes at $AD2A by baby $0803 (0-2), read at $AD85/$CCD9, $CD0C, $C2FA
    .byte $90,$94
B12D_AD2D:
; data region $25AD2D-$25AD2F (table): bank 12D: portrait tile numbers at $AD2D by baby $0803 (0-2), read at $AD85/$CCD9, $CD0C, $C2FA
    .byte $0C,$10,$14
B12D_AD30:
    .byte $00,$02,$40,$42,$04
B12D_AD35:
    .byte $3C,$9C,$FC,$5C,$BC
B12D_AD3A:
    .byte $01,$01,$01,$02,$02
B12D_AD3F:
    .byte $21,$22,$23,$24,$25
B12D_AD44:
    .byte $18
; data region $25AD45-$25AD46 (table): bank 12D: time bonus by baby $0803 (0-2) at $AD44, read by the AddItemNTime handlers ($AE7B-$AEBF) and $CE22-$CEDE
    .byte $06,$06
B12D_AD47:
; data region $25AD47-$25AD49 (table): bank 12D: time bonus by baby $0803 (0-2) at $AD47, read by the AddItemNTime handlers ($AE7B-$AEBF) and $CE22-$CEDE
    .byte $15,$0F,$0F
B12D_AD4A:
; data region $25AD4A-$25AD4C (table): bank 12D: time bonus by baby $0803 (0-2) at $AD4A, read by the AddItemNTime handlers ($AE7B-$AEBF) and $CE22-$CEDE
    .byte $0F,$18,$15
B12D_AD4D:
    .byte $0C
; data region $25AD4E-$25AD4F (table): bank 12D: time bonus by baby $0803 (0-2) at $AD4D, read by the AddItemNTime handlers ($AE7B-$AEBF) and $CE22-$CEDE
    .byte $15,$18
B12D_AD50:
    .byte $06
; data region $25AD51-$25AD52 (table): bank 12D: time bonus by baby $0803 (0-2) at $AD50, read by the AddItemNTime handlers ($AE7B-$AEBF) and $CE22-$CEDE
    .byte $0C,$18
RemoveItem:
; Y = item slot: $0832,Y = 0, blank tiles over the slot, RedrawTimeBar
    LDA #$00                    ; AD53
    STA ItemHeld,Y              ; AD55
    LDA #$08                    ; AD58
    STA $04                     ; AD5A
    LDA #$04                    ; AD5C
    STA $05                     ; AD5E
    LDA B12D_AD35,Y             ; AD60
    STA $02                     ; AD63
    LDA B12D_AD3A,Y             ; AD65
    STA $03                     ; AD68
    LDA #$02                    ; AD6A
    STA $06                     ; AD6C
    STA $07                     ; AD6E
    JSR QueueScreenBlock        ; AD70
    JSR RedrawTimeBar           ; AD73
    RTS                         ; AD76
RedrawTimeBar:
; redraws the time bar tiles for the time left $081A after an item changed it (old value in $08E3)
    LDA OldTimeLeft             ; AD77
    CMP #$09                    ; AD7A
    BCS B12D_AD9F               ; AD7C
    LDA TimeLeft                ; AD7E
    CMP #$09                    ; AD81
    BCC B12D_AD9F               ; AD83
    LDA B12D_AD27,Y             ; AD85
    STA $04                     ; AD88
    LDA #$04                    ; AD8A
    STA $05                     ; AD8C
    LDA #$21                    ; AD8E
    STA $02                     ; AD90
    LDA #$01                    ; AD92
    STA $03                     ; AD94
    LDA #$04                    ; AD96
    STA $06                     ; AD98
    STA $07                     ; AD9A
    JSR QueueScreenBlock        ; AD9C
B12D_AD9F:
    LDA #$00                    ; AD9F
    STA PortraitTime            ; ADA1
    LDA TimeLeft                ; ADA4
    CMP #$14                    ; ADA7
    BCC B12D_ADB3               ; ADA9
    LDA #$09                    ; ADAB
    STA WorkByte                ; ADAD
    JMP B12D_ADE8               ; ADB0
B12D_ADB3:
    LDA TimeLeft                ; ADB3
    CLC                         ; ADB6
    ADC #$01                    ; ADB7
    LSR A                       ; ADB9
    STA OldTimeLeft             ; ADBA
    LDA TimeLeft                ; ADBD
    LSR A                       ; ADC0
    STA WorkByte                ; ADC1
    CMP OldTimeLeft             ; ADC4
    BEQ B12D_ADE8               ; ADC7
    LDY TimeLeft                ; ADC9
    LDA B12D_ACCD,Y             ; ADCC
    STA $04                     ; ADCF
    LDA #$04                    ; ADD1
    STA $05                     ; ADD3
    LDA B12D_ACE1,Y             ; ADD5
    STA $02                     ; ADD8
    LDA B12D_ACF5,Y             ; ADDA
    STA $03                     ; ADDD
    LDA #$01                    ; ADDF
    STA $06                     ; ADE1
    STA $07                     ; ADE3
    JSR QueueScreenBlock        ; ADE5
B12D_ADE8:
    LDY WorkByte                ; ADE8
    LDA B12D_AD09,Y             ; ADEB
    STA $04                     ; ADEE
    LDA #$04                    ; ADF0
    STA $05                     ; ADF2
    LDA B12D_AD13,Y             ; ADF4
    STA $02                     ; ADF7
    LDA B12D_AD1D,Y             ; ADF9
    STA $03                     ; ADFC
    LDA #$01                    ; ADFE
    STA $06                     ; AE00
    STA $07                     ; AE02
    JSR QueueScreenBlock        ; AE04
    DEC WorkByte                ; AE07
    LDA WorkByte                ; AE0A
    CMP #$FF                    ; AE0D
    BEQ B12D_AE14               ; AE0F
    JMP B12D_ADE8               ; AE11
B12D_AE14:
    RTS                         ; AE14
B12D_AE15:
    RTS                         ; AE15
HandleItemSlot5:
; slot 5 if still held: every 8 frames a random item sprite (table $AD3F) at $E8/$C8; B clears the slot and adds the item's time through AddItem0Time-AddItem4Time
    LDY #$05                    ; AE16
    LDA ItemHeld,Y              ; AE18
    BEQ B12D_AE15               ; AE1B
    INC RandomItemTimer         ; AE1D
    LDA RandomItemTimer         ; AE20
    CMP #$08                    ; AE23
    BCC B12D_AE4B               ; AE25
    JSR RandomNext              ; AE27
    LDA #$00                    ; AE2A
    STA RandomItemTimer         ; AE2C
    LDA RandomSeed              ; AE2F
    AND #$07                    ; AE31
    STA RandomItem              ; AE33
    CMP #$05                    ; AE36
    BCC B12D_AE42               ; AE38
    LDA RandomItem              ; AE3A
    AND #$03                    ; AE3D
    STA RandomItem              ; AE3F
B12D_AE42:
    LDY RandomItem              ; AE42
    LDA B12D_AD3F,Y             ; AE45
    STA RandomItemSprite        ; AE48
B12D_AE4B:
    LDA RandomItemSprite        ; AE4B
    LDX #$E8                    ; AE4E
    LDY #$C8                    ; AE50
    JSR DrawSpriteAt            ; AE52
    LDA PadPressed              ; AE55
    AND #$40                    ; AE57
    BEQ B12D_AE15               ; AE59
    LDY #$05                    ; AE5B
    LDA #$00                    ; AE5D
    STA ItemHeld,Y              ; AE5F
    LDA TimeLeft                ; AE62
    STA OldTimeLeft             ; AE65
    LDA RandomItem              ; AE68
    JSR JumpTableA              ; AE6B
; data region $25AE6E-$25AE77 (table): jump table of 5 words after JSR JumpTableA at $AE6B (bank 12D), entries 0,1,2,3,4 not taken in recorded play; their targets $AE78, $AE89, $AE9A, $AEAB, $AEBC decoded as code
    .word AddItem0Time          ; AE6E
    .word AddItem1Time          ; AE70
    .word AddItem2Time          ; AE72
    .word AddItem3Time          ; AE74
    .word AddItem4Time          ; AE76
AddItem0Time:
; slot 5 with random item 0, B pressed: time left $081A += table $AD44 by baby $0803, RedrawTimeBar
    LDY BabyChoice              ; AE78
    LDA B12D_AD44,Y             ; AE7B
    CLC                         ; AE7E
    ADC TimeLeft                ; AE7F
    STA TimeLeft                ; AE82
    JSR RedrawTimeBar           ; AE85
    RTS                         ; AE88
AddItem1Time:
; the same for item 1 (table $AD47)
    LDY BabyChoice              ; AE89
    LDA B12D_AD47,Y             ; AE8C
    CLC                         ; AE8F
    ADC TimeLeft                ; AE90
    STA TimeLeft                ; AE93
    JSR RedrawTimeBar           ; AE96
    RTS                         ; AE99
AddItem2Time:
; item 2 (table $AD4A)
    LDY BabyChoice              ; AE9A
    LDA B12D_AD4A,Y             ; AE9D
    CLC                         ; AEA0
    ADC TimeLeft                ; AEA1
    STA TimeLeft                ; AEA4
    JSR RedrawTimeBar           ; AEA7
    RTS                         ; AEAA
AddItem3Time:
; item 3 (table $AD4D)
    LDY BabyChoice              ; AEAB
    LDA B12D_AD4D,Y             ; AEAE
    CLC                         ; AEB1
    ADC TimeLeft                ; AEB2
    STA TimeLeft                ; AEB5
    JSR RedrawTimeBar           ; AEB8
    RTS                         ; AEBB
AddItem4Time:
; item 4 (table $AD50)
    LDY BabyChoice              ; AEBC
    LDA B12D_AD50,Y             ; AEBF
    CLC                         ; AEC2
    ADC TimeLeft                ; AEC3
    STA TimeLeft                ; AEC6
    JSR RedrawTimeBar           ; AEC9
    RTS                         ; AECC
; data region $25AECD-$25AECD (unused): an RTS after the routine's own RTS at $AECC (AddItem4Time); never reached, and no JSR/JMP or pointer to it in the module's banks
    .byte $60
SelectBabyFromPad:
; instruction screen: Left/Right change the baby $0803 (0-2), sound $10, the frame tiles move to the new portrait
    LDA PadPressed              ; AECE
    AND #$02                    ; AED0
    BEQ B12D_AF18               ; AED2
    LDA BabyChoice              ; AED4
    BEQ B12D_AF18               ; AED7
    LDA #$10                    ; AED9
    STA SndRequest              ; AEDB
    LDY BabyChoice              ; AEDE
    LDA B12D_AF68,Y             ; AEE1
    STA $02                     ; AEE4
    STA $04                     ; AEE6
    LDA #$02                    ; AEE8
    STA $03                     ; AEEA
    STA $05                     ; AEEC
    LDA #$04                    ; AEEE
    STA $06                     ; AEF0
    STA $07                     ; AEF2
    JSR QueueScreenBlock        ; AEF4
    DEC BabyChoice              ; AEF7
    LDY BabyChoice              ; AEFA
    LDA B12D_AF65,Y             ; AEFD
    STA $04                     ; AF00
    LDA #$04                    ; AF02
    STA $05                     ; AF04
    LDA B12D_AF68,Y             ; AF06
    STA $02                     ; AF09
    LDA #$02                    ; AF0B
    STA $03                     ; AF0D
    LDA #$04                    ; AF0F
    STA $06                     ; AF11
    STA $07                     ; AF13
    JSR QueueScreenBlock        ; AF15
B12D_AF18:
    LDA PadPressed              ; AF18
    AND #$01                    ; AF1A
    BEQ B12D_AF64               ; AF1C
    LDA BabyChoice              ; AF1E
    CMP #$02                    ; AF21
    BEQ B12D_AF64               ; AF23
    LDA #$10                    ; AF25
    STA SndRequest              ; AF27
    LDY BabyChoice              ; AF2A
    LDA B12D_AF68,Y             ; AF2D
    STA $02                     ; AF30
    STA $04                     ; AF32
    LDA #$02                    ; AF34
    STA $03                     ; AF36
    STA $05                     ; AF38
    LDA #$04                    ; AF3A
    STA $06                     ; AF3C
    STA $07                     ; AF3E
    JSR QueueScreenBlock        ; AF40
    INC BabyChoice              ; AF43
    LDY BabyChoice              ; AF46
    LDA B12D_AF65,Y             ; AF49
    STA $04                     ; AF4C
    LDA #$04                    ; AF4E
    STA $05                     ; AF50
    LDA B12D_AF68,Y             ; AF52
    STA $02                     ; AF55
    LDA #$02                    ; AF57
    STA $03                     ; AF59
    LDA #$04                    ; AF5B
    STA $06                     ; AF5D
    STA $07                     ; AF5F
    JSR QueueScreenBlock        ; AF61
B12D_AF64:
    RTS                         ; AF64
B12D_AF65:
; data region $25AF65-$25AF65 (table): bank 12D $AF65: entry 0 ($0C) of the 3-byte table at $AF65 ($0C, $10, $14: source offset of the cursor block of each baby), read by LDA $AF65,Y in SelectBabyFromPad at $AEFD with Y = BabyChoice ($0803) after DEC at $AEF7 (Left is ignored when BabyChoice is 0: BEQ at $AED7, so Y = 0-1) and at $AF49 after INC at $AF43 (Right is ignored at 2: CMP #$02 / BEQ at $AF21, so Y = 1-2); BabyChoice starts at 0 ($C159), so moving left from baby 1 reads this entry (entries 1-2 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $AF64 sets it too; the bytes after it are read in the recordings
    .byte $0C,$10,$14
B12D_AF68:
    .byte $86,$8E,$96
WipeScreenStep:
; covers the screen with tile $041C of the stage screen, 20 tiles per call, from position $0821/$0822 (columns 0 and 31 kept)
    LDA WipePos                 ; AF6B
    CLC                         ; AF6E
    ADC #$01                    ; AF6F
    STA WipePos                 ; AF71
    STA $02                     ; AF74
    LDA WipePos+1               ; AF76
    ADC #$00                    ; AF79
    STA WipePos+1               ; AF7B
    STA $03                     ; AF7E
    JSR GetWipeColumn           ; AF80
    LDA WorkByte                ; AF83
    BEQ WipeScreenStep          ; AF86
    LDA WorkByte                ; AF88
    CMP #$1F                    ; AF8B
    BEQ WipeScreenStep          ; AF8D
    LDA #$1C                    ; AF8F
    STA $04                     ; AF91
    LDA #$04                    ; AF93
    STA $05                     ; AF95
    LDA #$01                    ; AF97
    STA $06                     ; AF99
    STA $07                     ; AF9B
    JSR QueueScreenBlock        ; AF9D
    INC WipeTileCount           ; AFA0
    LDA WipeTileCount           ; AFA3
    CMP #$14                    ; AFA6
    BCC WipeScreenStep          ; AFA8
    LDA #$00                    ; AFAA
    STA WipeTileCount           ; AFAC
    RTS                         ; AFAF
GetWipeColumn:
; $08E0 = $0821 mod 32
    LDA WipePos                 ; AFB0
    STA WorkByte                ; AFB3
B12D_AFB6:
    LDA WorkByte                ; AFB6
    CMP #$20                    ; AFB9
    BCC B12D_AFC9               ; AFBB
    LDA WorkByte                ; AFBD
    SEC                         ; AFC0
    SBC #$20                    ; AFC1
    STA WorkByte                ; AFC3
    JMP B12D_AFB6               ; AFC6
B12D_AFC9:
    RTS                         ; AFC9
RevealScreenStep:
; copies one more tile of the stage screen back to the PPU at position $0821/$0822 until it reaches $0200
    LDA WipePos+1               ; AFCA
    CMP #$02                    ; AFCD
    BCS B12D_AFF3               ; AFCF
    LDA WipePos                 ; AFD1
    CLC                         ; AFD4
    ADC #$01                    ; AFD5
    STA WipePos                 ; AFD7
    STA $04                     ; AFDA
    STA $02                     ; AFDC
    LDA WipePos+1               ; AFDE
    ADC #$00                    ; AFE1
    STA WipePos+1               ; AFE3
    STA $05                     ; AFE6
    STA $03                     ; AFE8
    LDA #$01                    ; AFEA
    STA $06                     ; AFEC
    STA $07                     ; AFEE
    JSR QueueScreenBlock        ; AFF0
B12D_AFF3:
    RTS                         ; AFF3
    .incbin "baserom.bin", $25AFF4, $100C   ; 0% read by CPU
