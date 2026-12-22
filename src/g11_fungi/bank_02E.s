; Fungi -- bank $02E, file $05C000-$05DFFF, CPU $C000-$DFFF
; code 3666 bytes, CPU data 2858, graphics 64, untouched 1712
.segment "BANK_02E"

; data region $05C000-$05C000 (unused): bank 02E $C000: bank ID byte ($0E, bank 14 in the game's numbering; the fixed bank at $C000); nothing reads it
    .byte $0E
LC001:
    .addr LC003                 ; C001
LC003:
    .byte $01,$12,$20,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC00F                 ; C00D
LC00F:
    .byte $0E,$00,$37,$00,$29,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $17,$00,$07,$00,$27,$00,$02,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $3C,$00,$10,$00,$00,$00,$13,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $2A,$00,$1A,$00,$23,$00,$0A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC08F:
; data region $05C08F-$05C090 (unused): bank 02E $C08F: the map pointer table of LoadMap (LDA $C08F,Y / $C090,Y at $ED86/$ED8B with map number * 2), entry 0 = $C091; Fungi never runs LoadMap: its only caller is JSR $ED64 at $E572 in the routine at $E555, which nothing calls
    .addr LC091                 ; C08F
LC091:
; data region $05C091-$05C092 (unused): bank 02E $C091-$C092: the two bytes the map pointer at $C08F points to ($01, $1B), followed by the digit-sprite table at $C093; read only through that pointer by LoadMap, which Fungi never runs
    .byte $01,$1B
LC093:
    .byte $0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
LC09D:
    .byte $16,$17
; data region $05C09F-$05C0A6 (table): bank 02E $C09D: level-number digit sprites 0-9, read by DrawLevelNumber ($A4BB, bank 02D) for the units and tens of level $06D0+1 (levels 0-14, CMP #$0F at $CC09)
    .byte $18,$19,$1A,$1B,$1C,$1D,$1E,$1F
LC0A7:
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28
; data region $05C0B0-$05C0B0 (table): bank 02E $C0A7: score digit sprites 0-9, read by DrawScore ($A3E4, bank 02D) with each score digit $06DA-$06DD (0-9 after the carry)
    .byte $29
LC0B1:
; data region $05C0B1-$05C0BF (table): bank 02E $C0B1: row 0 (direction $0628 = 0, 0-3) of the 4 x 16 table read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP at $D951), so entries 0-14 of each row are read
    .byte $02,$06,$08,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C
; data region $05C0C0-$05C0C0 (unused): bank 02E $C0C0: entry 15 ($0A) of row 0 of the 4 x 16 table at $C0B1 read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP #$0F at $D951) before it is used, so entry 15 of no row is read
    .byte $0A
; data region $05C0C1-$05C0CF (table): bank 02E $C0B1: row 1 (direction $0628 = 1, 0-3) of the 4 x 16 table read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP at $D951), so entries 0-14 of each row are read
    .byte $82,$86,$88,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C
; data region $05C0D0-$05C0D0 (unused): bank 02E $C0D0: entry 15 ($8A) of row 1 of the 4 x 16 table at $C0B1 read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP #$0F at $D951) before it is used, so entry 15 of no row is read
    .byte $8A
; data region $05C0D1-$05C0DF (table): bank 02E $C0B1: row 2 (direction $0628 = 2, 0-3) of the 4 x 16 table read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP at $D951), so entries 0-14 of each row are read
    .byte $CC,$C0,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4
; data region $05C0E0-$05C0E0 (unused): bank 02E $C0E0: entry 15 ($C8) of row 2 of the 4 x 16 table at $C0B1 read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP #$0F at $D951) before it is used, so entry 15 of no row is read
    .byte $C8,$8C,$80,$84,$88,$84,$88,$84,$88,$84,$88,$84,$88,$84,$88,$84
; data region $05C0F0-$05C0F0 (unused): bank 02E $C0F0: entry 15 ($88) of row 3 of the 4 x 16 table at $C0B1 read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP #$0F at $D951) before it is used, so entry 15 of no row is read
    .byte $88
LC0F1:
    .byte $00
; data region $05C0F2-$05C0FF (table): bank 02E $C0F1: per-level byte (15 levels), read by InitLevelState $CCDF into $0642 with level $06D0 (0-14, CMP #$0F at $CC09)
    .byte $00,$03,$00,$02,$08,$00,$00,$06,$00,$00,$00,$00,$00,$02
LC100:
    .byte $0A
LC101:
    .byte $0C
LC102:
    .byte $0E,$10,$12,$40
LC106:
    .byte $05,$04,$05,$05
LC10A:
    .byte $52,$C0,$52,$C0
LC10E:
    .byte $04,$06,$84,$86,$D0,$C0,$90,$80
LC116:
    .byte $FE,$FD,$FB,$F7
LC11A:
    .addr LC194                 ; C11A
    .addr LC234                 ; C11C
    .addr LC2D4                 ; C11E
    .addr LC374                 ; C120
    .addr LC414                 ; C122
    .addr LC4B4                 ; C124
    .addr LC554                 ; C126
    .addr LC5F4                 ; C128
    .addr LC694                 ; C12A
    .addr LC734                 ; C12C
    .addr LC7E4                 ; C12E
    .addr LC884                 ; C130
    .addr LC924                 ; C132
; data region $05C134-$05C137 (table): bank 02E $C11A: level cell-list pointers, 15 words, read by CopyLevelCells ($A056, bank 02D) with level $06D0 (0-14)
    .addr LC9C4                 ; C134
    .addr LCA74                 ; C136
LC138:
    .addr B02D_A0A0             ; C138
    .addr B02D_A0A0             ; C13A
    .addr B02D_A0A0             ; C13C
    .addr B02D_A0A0             ; C13E
    .byte $A0,$B0,$A0,$A0,$A0,$B0,$A0
LC147:
    .byte $18
LC148:
    .byte $78
; data region $05C149-$05C164 (table): bank 02E $C147: player start X/Y per level, 15 words, read by InitLevelState $CD11 with level $06D0 (0-14)
    .byte $18,$68,$48,$68,$C8,$A8,$58,$48,$28,$38,$58,$38,$38,$38,$88,$88
    .byte $18,$48,$88,$78,$28,$38,$48,$38,$48,$48,$18,$C8
LC165:
    .byte $41
; data region $05C166-$05C173 (table): bank 02E $C165: player start cell per level, 15 bytes, read by InitLevelState $CD26 with level $06D0 (0-14)
    .byte $31,$34,$7C,$15,$02,$05,$03,$58,$11,$48,$02,$04,$14,$91
LC174:
    .byte $01,$02,$01,$00,$01,$02,$01,$00,$04,$05,$04,$03,$04,$05,$04,$03
    .byte $07,$08,$07,$06,$07,$08,$07,$06,$0A,$09,$0A
LC18F:
    .byte $0B
LC190:
    .byte $0A,$09,$0A,$0B
LC194:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$00,$00,$00
    .byte $00,$0C,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$00,$00,$00
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$02,$00
    .byte $00,$01,$01,$01,$02,$01,$02,$0D,$01,$01,$01,$02,$01,$01,$01,$00
    .byte $00,$01,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00
    .byte $00,$01,$0D,$01,$01,$03,$00,$01,$01,$02,$01,$01,$01,$01,$02,$00
    .byte $00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$01,$00
    .byte $00,$02,$01,$01,$00,$02,$01,$02,$02,$01,$02,$01,$02,$01,$0E,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC234:
; data region $05C234-$05C2D3 (map): bank 02E $C234: level 1 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $01,$02,$01,$02,$01,$02,$01,$01,$01,$02,$01,$02,$01,$00,$00,$00
    .byte $02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$02,$02,$02,$01,$01,$01,$01,$02,$01,$02,$01,$01
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$01
    .byte $00,$01,$0E,$01,$01,$01,$01,$00,$01,$00,$01,$01,$01,$0D,$0D,$01
    .byte $00,$01,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$01
    .byte $00,$01,$00,$02,$01,$00,$01,$00,$0C,$00,$01,$00,$01,$00,$08,$01
    .byte $00,$01,$00,$00,$01,$01,$01,$0C,$01,$0C,$01,$01,$01,$00,$00,$01
    .byte $00,$03,$01,$01,$01,$00,$02,$00,$01,$00,$02,$00,$01,$01,$01,$01
LC2D4:
; data region $05C2D4-$05C373 (map): bank 02E $C2D4: level 2 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $00,$08,$07,$01,$01,$02,$01,$01,$02,$01,$07,$0B,$01,$00,$00,$00
    .byte $00,$08,$00,$02,$01,$0B,$01,$0E,$01,$06,$01,$01,$02,$00,$00,$00
    .byte $01,$00,$00,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$02,$01,$02,$01,$01,$0E,$01,$00,$02,$01,$01,$07,$01,$01,$07
    .byte $00,$01,$01,$01,$00,$01,$01,$0C,$01,$01,$01,$01,$00,$00,$00,$01
    .byte $01,$00,$0B,$00,$00,$02,$01,$02,$00,$02,$01,$02,$00,$01,$01,$16
    .byte $00,$01,$01,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0E,$01
    .byte $00,$02,$01,$01,$00,$01,$02,$01,$01,$01,$02,$01,$00,$01,$07,$0E
    .byte $0C,$01,$01,$02,$01,$01,$01,$02,$0E,$01,$01,$01,$26,$07,$01,$01
    .byte $00,$01,$02,$01,$00,$02,$00,$01,$03,$01,$00,$02,$00,$01,$07,$02
LC374:
; data region $05C374-$05C413 (map): bank 02E $C374: level 3 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $00,$08,$08,$02,$01,$01,$01,$01,$01,$01,$0B,$01,$01,$00,$00,$00
    .byte $00,$0E,$01,$01,$01,$02,$0B,$01,$0D,$01,$02,$01,$0D,$00,$00,$00
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$02,$01,$01,$01,$02,$01,$04,$00,$03,$01,$01,$02,$01,$01,$02
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
    .byte $00,$02,$00,$01,$08,$05,$04,$00,$04,$00,$09,$0D,$01,$01,$00,$02
    .byte $00,$01,$00,$09,$05,$0E,$01,$0A,$01,$0A,$01,$0B,$0B,$01,$00,$01
    .byte $00,$01,$00,$01,$01,$01,$01,$00,$02,$00,$09,$01,$01,$01,$00,$01
    .byte $00,$02,$00,$00,$00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$01
    .byte $00,$01,$02,$01,$01,$01,$02,$01,$01,$01,$01,$02,$01,$01,$02,$01
LC414:
; data region $05C414-$05C4B3 (map): bank 02E $C414: level 4 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $01,$02,$02,$01,$00,$04,$01,$01,$01,$02,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$01,$01,$0B,$01,$02,$01,$0E,$00,$01,$07,$01,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$07,$00,$00,$00,$00,$00
    .byte $00,$01,$02,$01,$01,$02,$01,$01,$01,$0A,$0C,$01,$06,$01,$01,$04
    .byte $01,$09,$00,$0D,$00,$00,$00,$00,$01,$00,$01,$01,$02,$01,$04,$09
    .byte $00,$01,$0B,$01,$02,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$0D,$00,$00,$0A,$00,$02,$0B,$01,$16,$01,$03
    .byte $00,$02,$01,$00,$09,$0B,$01,$01,$01,$00,$01,$01,$0E,$01,$05,$03
    .byte $01,$01,$07,$00,$00,$00,$00,$00,$01,$00,$01,$02,$01,$01,$05,$05
    .byte $00,$02,$01,$02,$01,$01,$02,$0A,$01,$07,$02,$05,$01,$02,$01,$01
LC4B4:
; data region $05C4B4-$05C53F (map): bank 02E $C4B4: level 5 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $0C,$0C,$01,$0C,$01,$0C,$01,$0C,$00,$01,$08,$01,$00,$00,$00,$00
    .byte $0C,$01,$0C,$01,$0C,$01,$0C,$01,$00,$06,$01,$16,$00,$00,$00,$00
    .byte $0C,$0C,$01,$0C,$01,$0C,$01,$0C,$00,$01,$26,$01,$00,$00,$00,$00
    .byte $0C,$01,$0C,$01,$0C,$01,$0C,$01,$00,$36,$01,$46,$00,$0B,$01,$0B
    .byte $0C,$0C,$01,$0C,$01,$0C,$01,$0C,$00,$01,$56,$01,$00,$01,$0B,$01
    .byte $0C,$01,$0C,$01,$0C,$01,$0C,$01,$00,$66,$01,$76,$00,$0B,$01,$0B
    .byte $0C,$0C,$01,$0C,$01,$0C,$01,$0C,$01,$01,$01,$01,$01,$01,$0B,$01
    .byte $0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
    .byte $0C,$01,$0E,$01,$0B,$01,$0A,$01,$0B,$01,$0B,$01,$01,$01,$01,$01
    .byte $0C,$03,$01,$01,$01,$0E,$00,$01,$01,$02,$01,$01,$09,$0D,$00,$0E
LC554:
    .byte $0C,$01,$02,$02,$00,$01,$02,$02,$0C,$0C,$02,$01
; data region $05C560-$05C5F3 (map): bank 02E $C554: level 6 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $02,$00,$00,$00,$0C,$01,$01,$01,$07,$01,$0C,$0C,$0C,$01,$0C,$01
    .byte $02,$00,$00,$00,$0C,$01,$01,$00,$00,$01,$02,$02,$01,$01,$00,$0A
    .byte $00,$00,$00,$00,$0C,$0C,$02,$09,$00,$02,$01,$02,$02,$01,$00,$01
    .byte $07,$01,$00,$08,$00,$00,$00,$00,$00,$0C,$0C,$0C,$0C,$0C,$00,$00
    .byte $00,$0A,$00,$02,$0C,$0E,$01,$0B,$01,$0C,$01,$0D,$0C,$01,$02,$0D
    .byte $00,$0C,$02,$01,$0C,$08,$02,$0C,$02,$0C,$01,$01,$01,$01,$02,$02
    .byte $00,$01,$0C,$02,$0C,$01,$0E,$0C,$01,$02,$01,$0C,$0C,$02,$02,$02
    .byte $00,$01,$01,$0C,$0C,$0B,$01,$0C,$01,$02,$0D,$0C,$0C,$02,$02,$02
    .byte $00,$0C,$01,$02,$0C,$01,$09,$02,$01,$0E,$0C,$0C,$0C,$0C,$02,$0B
    .byte $00,$02,$02,$03
LC5F4:
; data region $05C5F4-$05C693 (map): bank 02E $C5F4: level 7 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $02,$02,$02,$01,$01,$02,$01,$01,$02,$01,$0C,$01,$02,$00,$00,$00
    .byte $02,$0B,$02,$02,$00,$00,$00,$00,$00,$0E,$0C,$02,$01,$00,$00,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$00,$01,$01,$01,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$0D,$01
    .byte $0C,$01,$0C,$01,$0C,$01,$0C,$01,$0C,$0A,$01,$01,$01,$01,$01,$0B
    .byte $0C,$0C,$01,$0C,$01,$01,$0C,$01,$0C,$00,$00,$00,$00,$00,$01,$09
    .byte $0C,$02,$0C,$01,$01,$0C,$0C,$0C,$01,$00,$02,$02,$09,$00,$00,$00
    .byte $0C,$01,$01,$0C,$0C,$01,$02,$02,$00,$00,$09,$00,$00,$00,$00,$03
    .byte $0C,$01,$0C,$0C,$02,$0C,$01,$02,$00,$0D,$01,$01,$01,$01,$00,$0A
    .byte $0C,$01,$01,$01,$0C,$01,$01,$01,$02,$01,$01,$01,$0B,$01,$0A,$02
LC694:
; data region $05C694-$05C733 (map): bank 02E $C694: level 8 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $00,$02,$01,$02,$01,$0B,$01,$01,$01,$06,$01,$01,$08,$00,$00,$00
    .byte $00,$02,$02,$01,$0B,$0B,$01,$02,$0E,$01,$02,$01,$08,$00,$00,$00
    .byte $00,$00,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$02,$01,$01,$02,$01,$01,$16,$26,$36,$46,$03,$01,$01,$02
    .byte $00,$02,$01,$01,$01,$01,$02,$00,$00,$00,$0E,$00,$00,$00,$00,$01
    .byte $00,$01,$01,$56,$01,$01,$01,$00,$01,$01,$01,$01,$02,$01,$01,$02
    .byte $00,$02,$01,$01,$01,$07,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$02,$01,$02,$00,$00,$00,$02,$01,$02,$01,$02,$01,$02,$01
    .byte $00,$02,$01,$01,$01,$00,$0D,$00,$00,$00,$00,$00,$00,$00,$00,$02
    .byte $00,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01,$02,$01
LC734:
; data region $05C734-$05C73F (map): bank 02E $C734: level 9 cell list, $B0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $0D,$0B,$0D,$0D,$02,$0D,$0D,$0D,$0D,$02,$0D,$02,$0D,$00,$00,$00
    .byte $02,$01,$01,$02,$01,$01,$02,$01,$02,$01,$02,$01,$0D,$00,$00,$00
    .byte $0D,$01,$0D,$02,$0D,$0D,$02,$02,$0D,$0D,$01,$02
; data region $05C760-$05C7E3 (map): bank 02E $C734: level 9 cell list, $B0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $0D,$00,$00,$00,$0D,$02,$0D,$02,$01,$02,$01,$02,$01,$01,$02,$02
    .byte $02,$02,$02,$01,$0D,$01,$02,$01,$02,$0D,$0D,$02,$0D,$0E,$02,$0D
    .byte $0D,$02,$01,$0D,$0D,$02,$0D,$02,$01,$02,$01,$01,$02,$0D,$02,$01
    .byte $0D,$01,$01,$02,$02,$01,$02,$01,$0D,$0D,$02,$01,$02,$02,$0D,$0D
    .byte $01,$0D,$02,$01,$0D,$02,$0D,$02,$02,$0D,$01,$02,$02,$02,$01,$02
    .byte $01,$01,$01,$02,$02,$02,$0D,$01,$01,$02,$02,$0D,$0D,$0D,$01,$0D
    .byte $01,$04,$04,$01,$0D,$01,$02,$01,$02,$02,$01,$02,$01,$02,$02,$01
    .byte $02,$03,$01,$02,$02,$02,$0D,$02,$0D,$02,$0D,$0D,$02,$0D,$02,$0D
    .byte $0E,$02,$02,$0D
LC7E4:
; data region $05C7E4-$05C883 (map): bank 02E $C7E4: level 10 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $01,$01,$02,$01,$02,$01,$02,$02,$01,$02,$01,$01,$01,$00,$00,$00
    .byte $02,$01,$04,$04,$0D,$04,$04,$02,$02,$04,$02,$0D,$01,$00,$00,$00
    .byte $00,$02,$01,$02,$01,$02,$03,$0B,$01,$04,$02,$02,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$02,$0D,$01,$04,$01,$0E,$01,$02
    .byte $02,$0E,$01,$0D,$01,$00,$01,$00,$01,$04,$02,$01,$01,$01,$01,$01
    .byte $01,$01,$02,$01,$01,$00,$01,$00,$01,$04,$02,$04,$01,$0B,$01,$01
    .byte $02,$01,$01,$0B,$09,$00,$0A,$00,$02,$04,$02,$04,$04,$04,$04,$02
    .byte $00,$0B,$00,$00,$00,$00,$0A,$00,$01,$04,$01,$0B,$01,$04,$01,$01
    .byte $02,$09,$02,$01,$01,$02,$01,$01,$02,$04,$0D,$01,$02,$04,$02,$0E
    .byte $01,$0D,$0B,$01,$01,$01,$0D,$0B,$01,$02,$02,$01,$02,$0B,$08,$01
LC884:
; data region $05C884-$05C923 (map): bank 02E $C884: level 11 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $00,$02,$01,$01,$00,$03,$01,$0A,$0A,$02,$01,$01,$02,$00,$00,$00
    .byte $00,$01,$01,$02,$00,$00,$00,$00,$00,$01,$01,$00,$01,$00,$00,$00
    .byte $00,$02,$0C,$01,$00,$08,$09,$01,$01,$02,$01,$00,$01,$00,$00,$00
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$01,$00,$09,$02
    .byte $00,$0D,$01,$01,$0B,$01,$00,$0E,$00,$0E,$01,$0E,$01,$01,$01,$01
    .byte $00,$01,$01,$0C,$01,$01,$01,$01,$00,$01,$01,$00,$00,$01,$02,$01
    .byte $00,$0B,$01,$0C,$01,$01,$00,$01,$00,$0B,$01,$01,$00,$02,$01,$08
    .byte $00,$01,$01,$0C,$0C,$0C,$00,$02,$00,$01,$01,$0B,$00,$00,$00,$00
    .byte $00,$02,$01,$01,$01,$02,$00,$01,$00,$02,$01,$01,$01,$01,$01,$02
    .byte $00,$01,$01,$02,$01,$01,$00,$01,$02,$01,$01,$01,$00,$02,$01,$09
LC924:
; data region $05C924-$05C9C3 (map): bank 02E $C924: level 12 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $00,$09,$01,$01,$01,$02,$0B,$02,$02,$02,$0B,$0B,$0D,$00,$00,$00
    .byte $00,$02,$0E,$0D,$0C,$02,$02,$02,$02,$02,$01,$01,$01,$00,$00,$00
    .byte $00,$0A,$00,$00,$0D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$00,$02,$02,$02,$02,$00,$09,$02,$00,$0E,$02,$02,$02,$03
    .byte $00,$01,$0C,$01,$01,$01,$02,$00,$02,$02,$00,$01,$02,$00,$00,$00
    .byte $00,$00,$0A,$00,$00,$01,$00,$00,$0B,$02,$00,$02,$02,$02,$02,$0D
    .byte $00,$09,$02,$02,$00,$02,$02,$02,$01,$01,$00,$02,$02,$0B,$0B,$00
    .byte $00,$09,$0B,$02,$00,$02,$0D,$01,$01,$02,$00,$00,$02,$01,$01,$00
    .byte $00,$02,$02,$02,$00,$00,$00,$00,$00,$00,$00,$0D,$02,$02,$0D,$00
    .byte $00,$02,$02,$02,$02,$02,$02,$02,$02,$0A,$0A,$01,$0B,$01,$0E,$00
LC9C4:
; data region $05C9C4-$05CA73 (map): bank 02E $C9C4: level 13 cell list, $B0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $09,$01,$01,$01,$01,$02,$02,$02,$01,$01,$01,$01,$09,$00,$00,$00
    .byte $01,$0E,$0E,$01,$01,$01,$01,$01,$01,$0E,$0E,$01,$01,$00,$00,$00
    .byte $0C,$0C,$0C,$0C,$0B,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$00,$00,$00
    .byte $0C,$0C,$01,$0B,$01,$0B,$01,$01,$01,$0C,$01,$0B,$01,$01,$01,$01
    .byte $0C,$0C,$01,$01,$01,$01,$01,$02,$01,$0C,$01,$01,$01,$0E,$01,$0E
    .byte $0C,$0C,$01,$01,$01,$01,$01,$01,$01,$0C,$01,$0B,$01,$00,$0A,$00
    .byte $0C,$0C,$01,$0C,$0C,$0C,$0C,$01,$01,$0B,$01,$01,$01,$00,$0A,$00
    .byte $0C,$0C,$01,$01,$0B,$01,$0C,$0B,$01,$0C,$01,$0B,$0C,$0C,$08,$0C
    .byte $0C,$0C,$01,$0C,$0C,$01,$0C,$01,$01,$0C,$01,$02,$01,$0C,$08,$0C
    .byte $0C,$0E,$01,$01,$01,$01,$0C,$01,$01,$0C,$01,$01,$01,$0C,$03,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
LCA74:
; data region $05CA74-$05CB13 (map): bank 02E $CA74: level 14 cell list, $A0 bytes (pointer $C11A, count $C138), copied to $0800 by CopyLevelCells ($A056, bank 02D)
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$02,$02
    .byte $02,$0E,$01,$01,$01,$00,$04,$04,$09,$04,$01,$01,$02,$01,$01,$01
    .byte $02,$01,$02,$0B,$09,$00,$01,$04,$04,$04,$00,$0A,$00,$00,$0D,$01
    .byte $00,$00,$07,$00,$00,$00,$06,$01,$01,$01,$00,$08,$03,$00,$01,$01
    .byte $02,$01,$01,$01,$01,$0A,$02,$01,$01,$01,$00,$08,$08,$00,$02,$0B
    .byte $02,$01,$07,$0B,$01,$00,$16,$01,$02,$0E,$00,$00,$00,$00,$07,$02
    .byte $02,$01,$0B,$01,$0E,$00,$02,$01,$07,$01,$01,$01,$01,$01,$01,$07
RunGame:
; called by MainLoop and never returns: video/bank/sprite CHR set-up, PlayGame, then JMP to itself
    LDA #$48                    ; CB14
    STA Reg2010_Shadow          ; CB16
    LDA #$00                    ; CB18
    STA Reg4106_Shadow          ; CB1A
    JSR SetSprites8x8           ; CB1C
    LDA #$0D                    ; CB1F
    STA AddrA000Bank            ; CB21
    JSR MapRomA000              ; CB23
    LDA #$06                    ; CB26
    STA Addr8000Bank            ; CB28
    JSR MapRom8000              ; CB2A
    LDA #$00                    ; CB2D
    STA $00                     ; CB2F
    LDA #$00                    ; CB31
    STA $01                     ; CB33
    LDA #$0C                    ; CB35
    STA SprChrSetup             ; CB37
    JSR SetSpriteChrBanks       ; CB39
    LDA #<B026_86F3             ; CB3C
    STA $04                     ; CB3E
    LDA #>B026_86F3             ; CB40
    STA $05                     ; CB42
    JSR LoadPaletteBlocks       ; CB44
    JSR ScreenOn                ; CB47
    JSR JmpClrACTFun            ; CB4A
    JSR EndFrame                ; CB4D
    JSR TitleScreenStub         ; CB50
    JSR PlayGame                ; CB53
    JMP RunGame                 ; CB56
; data region $05CB59-$05CB59 (unused): bank 02E $CB59: RTS after JMP RunGame at $CB56; no branch or jump reaches it
    .byte $60
TitleScreenStub:
; a lone RTS; the bytes after it are never run (a loop that waits for Start, PadPressed bit 4)
    RTS                         ; CB5A
; data region $05CB5B-$05CB5B (unused): bank 02E $CB5B: the opcode of LDA #$00, first byte of the title loop after the lone RTS of TitleScreenStub ($CB5A) that the next line identifies; nothing points to $CB5B (no operand, word or immediate pair in banks 020-02F) and no branch reaches it. Its only read flag is the dummy read after that RTS
    .byte $A9
; data region $05CB5C-$05CB83 (unused): bank 02E $CB5C-$CB83: the title loop after the lone RTS of TitleScreenStub ($CB5A): request 0, $58/$59 = 0, LoadStageNumber, ScreenOn, then each frame JSR $A2E6, JmpBiosKeyFun and EndFrame until Start ($34 bit 4), ScreenOff, RTS; the RTS at $CB5A means it never runs, and nothing points to $CB5B
    .byte $00,$8D,$CD,$05,$A9,$00,$85,$58,$A9,$00,$85,$59,$20,$42,$E5,$20
    .byte $89,$E5,$20,$E6,$A2,$20,$B7,$E5,$A5,$34,$29,$10,$D0,$06,$20,$BA
    .byte $E5,$4C,$6E,$CB,$20,$90,$E5,$60
PlayGame:
; lives $06C7=3, level $06D0=0, score $06DA-$06DD=0; per level loads stage 0, draws the cells, then runs the frame loop until $06D1 says level done (1) or life lost (2)
    LDA #$01                    ; CB84
    STA SndRequest              ; CB86
    LDA #$00                    ; CB89
    STA LevelResult             ; CB8B
    LDA #$00                    ; CB8E
    STA ItemCount               ; CB90
    LDA #$00                    ; CB93
    STA Level                   ; CB95
    LDA #$03                    ; CB98
    STA Lives                   ; CB9A
    LDA #$00                    ; CB9D
    STA ScoreDigits             ; CB9F
    STA ScoreDigits+1           ; CBA2
    STA ScoreDigits+2           ; CBA5
    STA ScoreDigits+3           ; CBA8
LCBAB:
    JSR ScreenOn                ; CBAB
    LDA #$00                    ; CBAE
    STA StageStartScrollY       ; CBB0
    LDA #$00                    ; CBB2
    STA StageStartScrollX       ; CBB4
    LDA #$00                    ; CBB6
    JSR LoadStageNumber         ; CBB8
    JSR DrawLifeIcons           ; CBBB
    JSR InitLevelState          ; CBBE
    JSR LoadAndDrawLevelCells   ; CBC1
    LDA #$06                    ; CBC4
    STA Addr8000Bank            ; CBC6
    JSR MapRom8000              ; CBC8
    LDA #$00                    ; CBCB
    STA $00                     ; CBCD
    LDA #$00                    ; CBCF
    STA $01                     ; CBD1
    LDA #$0C                    ; CBD3
    STA SprChrSetup             ; CBD5
    JSR SetSpriteChrBanks       ; CBD7
    LDA #<B026_86F3             ; CBDA
    STA $04                     ; CBDC
    LDA #>B026_86F3             ; CBDE
    STA $05                     ; CBE0
    JSR LoadPaletteBlocks       ; CBE2
    JSR ScreenOn                ; CBE5
LCBE8:
    JSR JmpClrACTFun            ; CBE8
    JSR JmpBiosKeyFun           ; CBEB
    LDA #$06                    ; CBEE
    STA Addr8000Bank            ; CBF0
    JSR MapRom8000              ; CBF2
    LDA LevelResult             ; CBF5
    CMP #$00                    ; CBF8
    BEQ LCC3E                   ; CBFA
    LDA LevelResult             ; CBFC
    CMP #$01                    ; CBFF
    BNE LCC1D                   ; CC01
    INC Level                   ; CC03
    LDA Level                   ; CC06
    CMP #$0F                    ; CC09
    BEQ LCC16                   ; CC0B
    JSR ShowLevelClear          ; CC0D
    JSR ScreenOff               ; CC10
    JMP LCBAB                   ; CC13
LCC16:
    JSR ShowAllLevelsClear      ; CC16
    JSR ScreenOff               ; CC19
    RTS                         ; CC1C
LCC1D:
    LDA LevelResult             ; CC1D
    CMP #$02                    ; CC20
    BNE LCC3E                   ; CC22
    DEC Lives                   ; CC24
    LDA Lives                   ; CC27
    CMP #$00                    ; CC2A
    BEQ LCC37                   ; CC2C
    JSR ShowLifeLost            ; CC2E
    JSR ScreenOff               ; CC31
    JMP LCBAB                   ; CC34
LCC37:
    JSR ShowGameOver            ; CC37
    JSR ScreenOff               ; CC3A
    RTS                         ; CC3D
LCC3E:
    JSR AwardLifeForThreeItems  ; CC3E
    JSR DrawScore               ; CC41
    JSR UpdateTimerDigits       ; CC44
    JSR DrawLevelNumber         ; CC47
    JSR UpdatePlayer            ; CC4A
    JSR FlashArmedCells         ; CC4D
    JSR UpdateCellTimers        ; CC50
    JSR DrawPlayer              ; CC53
    JSR AnimateType0DCells      ; CC56
    JSR UpdateCellAnimSlots     ; CC59
    JSR AnimatePlayerCaught     ; CC5C
    JSR UpdatePlayerHitTimer    ; CC5F
    LDA PadPressed              ; CC62
    AND #$40                    ; CC64
    BEQ LCC89                   ; CC66
    LDA #$00                    ; CC68
    STA CellMoving              ; CC6A
    DEC Lives                   ; CC6D
    LDA Lives                   ; CC70
    CMP #$01                    ; CC73
    BCS LCC80                   ; CC75
    JSR JmpClrACTFun            ; CC77
    JSR EndFrame                ; CC7A
    JMP LCC37                   ; CC7D
LCC80:
    JSR JmpClrACTFun            ; CC80
    JSR EndFrame                ; CC83
    JMP LCBAB                   ; CC86
LCC89:
    JSR EndFrame                ; CC89
    JMP LCBE8                   ; CC8C
; data region $05CC8F-$05CC92 (unused): bank 02E $CC8F-$CC92: JSR ScreenOff / RTS after JMP $CBE8 at $CC8C; no branch, jump or word reaches $CC8F
    .byte $20,$90,$E5,$60
InitLevelState:
; clears the level flags, timer digits $06CB-$06CD, 8 timed-cell slots $0600-$0627, player cell $06D5 and position $06D2/$06D3 from tables indexed by level $06D0
    LDA #$00                    ; CC93
    STA LevelResult             ; CC95
    LDA #$00                    ; CC98
    STA CarriedType9            ; CC9A
    LDA #$00                    ; CC9D
    STA MoveStepsLeft           ; CC9F
    STA PlayerBlinkCount        ; CCA2
    LDA #$00                    ; CCA5
    STA TimerDigits             ; CCA7
    LDA #$02                    ; CCAA
    STA TimerDigits+1           ; CCAC
    LDA #$01                    ; CCAF
    STA TimerDigits+2           ; CCB1
    LDA #$03                    ; CCB4
    STA MoveDelay               ; CCB6
    LDA #$00                    ; CCB9
    STA ScanIndex               ; CCBB
    LDA #$00                    ; CCBE
    STA Type0DAnimOn            ; CCC0
    LDA #$00                    ; CCC3
    STA PlayerCaught            ; CCC5
    LDA #$00                    ; CCC8
    STA AnimSlotBits            ; CCCA
    LDA #$00                    ; CCCD
    STA AnimSlotStep            ; CCCF
    STA AnimSlotStep+1          ; CCD2
    STA AnimSlotStep+2          ; CCD5
    STA AnimSlotStep+3          ; CCD8
    LDA Level                   ; CCDB
    TAX                         ; CCDE
    LDA LC0F1,X                 ; CCDF
    STA SlotCount               ; CCE2
    LDX #$00                    ; CCE5
LCCE7:
    LDA #$00                    ; CCE7
    STA SlotArmed,X             ; CCE9
    STA SlotBlasting,X          ; CCEC
    LDA #$02                    ; CCEF
    STA SlotBlastFrame,X        ; CCF1
    LDA #$90                    ; CCF4
    STA SlotFuseTimer,X         ; CCF6
    INX                         ; CCF9
    TXA                         ; CCFA
    CMP #$08                    ; CCFB
    BCC LCCE7                   ; CCFD
    JSR SetLevelSlotCells       ; CCFF
    LDA #$00                    ; CD02
    STA CellAnimFrame           ; CD04
    LDA #$00                    ; CD07
    STA CellAnimDelay           ; CD09
    LDA Level                   ; CD0C
    ASL A                       ; CD0F
    TAX                         ; CD10
    LDA LC147,X                 ; CD11
    STA PlayerX                 ; CD14
    LDA LC148,X                 ; CD17
    STA PlayerY                 ; CD1A
    LDA #$07                    ; CD1D
    STA PlayerFrame             ; CD1F
    LDA Level                   ; CD22
    TAX                         ; CD25
    LDA LC165,X                 ; CD26
    STA PlayerCell              ; CD29
    RTS                         ; CD2C
StepPlayerMove:
; every 4th frame ($06D9) moves the player 2 pixels in direction $06D6 (0 up 1 down 2 left 3 right), sprite frame from $C174, counts $06D7 down
    LDA MoveDelay               ; CD2D
    CMP #$00                    ; CD30
    BEQ LCD37                   ; CD32
    JMP LCDBF                   ; CD34
LCD37:
    DEC MoveStepsLeft           ; CD37
    LDA PlayerDir               ; CD3A
    CMP #$00                    ; CD3D
    BNE LCD59                   ; CD3F
    DEC PlayerY                 ; CD41
    DEC PlayerY                 ; CD44
    LDA MoveStepsLeft           ; CD47
    TAX                         ; CD4A
    LDA LC174,X                 ; CD4B
    STA PlayerFrame             ; CD4E
    LDA #$03                    ; CD51
    STA MoveDelay               ; CD53
    JMP LCDC2                   ; CD56
LCD59:
    LDA PlayerDir               ; CD59
    CMP #$01                    ; CD5C
    BNE LCD7B                   ; CD5E
    INC PlayerY                 ; CD60
    INC PlayerY                 ; CD63
    LDA MoveStepsLeft           ; CD66
    CLC                         ; CD69
    ADC #$08                    ; CD6A
    TAX                         ; CD6C
    LDA LC174,X                 ; CD6D
    STA PlayerFrame             ; CD70
    LDA #$03                    ; CD73
    STA MoveDelay               ; CD75
    JMP LCDC2                   ; CD78
LCD7B:
    LDA PlayerDir               ; CD7B
    CMP #$02                    ; CD7E
    BNE LCD9D                   ; CD80
    DEC PlayerX                 ; CD82
    DEC PlayerX                 ; CD85
    LDA MoveStepsLeft           ; CD88
    CLC                         ; CD8B
    ADC #$10                    ; CD8C
    TAX                         ; CD8E
    LDA LC174,X                 ; CD8F
    STA PlayerFrame             ; CD92
    LDA #$03                    ; CD95
    STA MoveDelay               ; CD97
    JMP LCDC2                   ; CD9A
LCD9D:
    LDA PlayerDir               ; CD9D
    CMP #$03                    ; CDA0
    BNE LCDC2                   ; CDA2
    INC PlayerX                 ; CDA4
    INC PlayerX                 ; CDA7
    LDA MoveStepsLeft           ; CDAA
    CLC                         ; CDAD
    ADC #$18                    ; CDAE
    TAX                         ; CDB0
    LDA LC174,X                 ; CDB1
    STA PlayerFrame             ; CDB4
    LDA #$03                    ; CDB7
    STA MoveDelay               ; CDB9
    JMP LCDC2                   ; CDBC
LCDBF:
    DEC MoveDelay               ; CDBF
LCDC2:
    RTS                         ; CDC2
AnimateType0DCells:
; while $06E6 is set, every 8 frames redraws the up to 4 cells in $06F0-$06F3 with frame $06EC; after the last frame turns them into type $0E
    LDA Type0DAnimOn            ; CDC3
    CMP #$01                    ; CDC6
    BEQ LCDCD                   ; CDC8
    JMP LCE98                   ; CDCA
LCDCD:
    LDA CellAnimDelay           ; CDCD
    CMP #$00                    ; CDD0
    BEQ LCDDA                   ; CDD2
    DEC CellAnimDelay           ; CDD4
    JMP LCE98                   ; CDD7
LCDDA:
    LDA #$08                    ; CDDA
    STA CellAnimDelay           ; CDDC
    LDA Type0DCellOn            ; CDDF
    CMP #$01                    ; CDE2
    BEQ LCDE9                   ; CDE4
    JMP LCDF3                   ; CDE6
LCDE9:
    LDA Type0DCells             ; CDE9
    TAX                         ; CDEC
    JSR GetCellScreenAddr       ; CDED
    JSR DrawCellAnimFrame       ; CDF0
LCDF3:
    LDA Type0DCellOn+1          ; CDF3
    CMP #$01                    ; CDF6
    BEQ LCDFD                   ; CDF8
    JMP LCE07                   ; CDFA
LCDFD:
    LDA Type0DCells+1           ; CDFD
    TAX                         ; CE00
    JSR GetCellScreenAddr       ; CE01
    JSR DrawCellAnimFrame       ; CE04
LCE07:
    LDA Type0DCellOn+2          ; CE07
    CMP #$01                    ; CE0A
    BEQ LCE11                   ; CE0C
    JMP LCE1B                   ; CE0E
LCE11:
    LDA Type0DCells+2           ; CE11
    TAX                         ; CE14
    JSR GetCellScreenAddr       ; CE15
    JSR DrawCellAnimFrame       ; CE18
LCE1B:
    LDA Type0DCellOn+3          ; CE1B
    CMP #$01                    ; CE1E
    BEQ LCE25                   ; CE20
    JMP LCE2F                   ; CE22
LCE25:
    LDA Type0DCells+3           ; CE25
    TAX                         ; CE28
    JSR GetCellScreenAddr       ; CE29
    JSR DrawCellAnimFrame       ; CE2C
LCE2F:
    LDA CellAnimFrame           ; CE2F
    CMP #$01                    ; CE32
    BNE LCE95                   ; CE34
    LDA #$00                    ; CE36
    STA Type0DAnimOn            ; CE38
    STA CellAnimFrame           ; CE3B
    LDA Type0DCellOn            ; CE3E
    CMP #$01                    ; CE41
    BNE LCE53                   ; CE43
    LDA #$00                    ; CE45
    STA Type0DCellOn            ; CE47
    LDA Type0DCells             ; CE4A
    TAX                         ; CE4D
    LDA #$0E                    ; CE4E
    STA EVTType,X               ; CE50
LCE53:
    LDA Type0DCellOn+1          ; CE53
    CMP #$01                    ; CE56
    BNE LCE68                   ; CE58
    LDA #$00                    ; CE5A
    STA Type0DCellOn+1          ; CE5C
    LDA Type0DCells+1           ; CE5F
    TAX                         ; CE62
    LDA #$0E                    ; CE63
    STA EVTType,X               ; CE65
LCE68:
    LDA Type0DCellOn+2          ; CE68
    CMP #$01                    ; CE6B
    BNE LCE7D                   ; CE6D
    LDA #$00                    ; CE6F
    STA Type0DCellOn+2          ; CE71
    LDA Type0DCells+2           ; CE74
    TAX                         ; CE77
    LDA #$0E                    ; CE78
    STA EVTType,X               ; CE7A
LCE7D:
    LDA Type0DCellOn+3          ; CE7D
    CMP #$01                    ; CE80
    BNE LCE98                   ; CE82
    LDA #$00                    ; CE84
    STA Type0DCellOn+3          ; CE86
    LDA Type0DCells+3           ; CE89
    TAX                         ; CE8C
    LDA #$0E                    ; CE8D
    STA EVTType,X               ; CE8F
    JMP LCE98                   ; CE92
LCE95:
    INC CellAnimFrame           ; CE95
LCE98:
    RTS                         ; CE98
DrawCellAnimFrame:
; tile offset from $C10A[$06EC] into $06C4/$06C5, then queues the 2x2 cell block ($A1C8)
    LDA CellAnimFrame           ; CE99
    TAX                         ; CE9C
    LDA LC10A,X                 ; CE9D
    STA BlockScreenOffset       ; CEA0
    LDA #$04                    ; CEA3
    STA BlockScreenOffset+1     ; CEA5
    JSR QueueCellBlock          ; CEA8
    RTS                         ; CEAB
CheckType0DNextToPlayer:
; tests the 4 cells around player cell $06D5 for type $0D; marks them $0F, lists them in $06F0-$06F3 and starts the animation ($06E6)
    LDA Type0DAnimOn            ; CEAC
    CMP #$00                    ; CEAF
    BEQ LCEB6                   ; CEB1
    JMP LCF77                   ; CEB3
LCEB6:
    LDA PlayerCell              ; CEB6
    CMP #$10                    ; CEB9
    BCS LCEC0                   ; CEBB
    JMP LCEE6                   ; CEBD
LCEC0:
    LDA PlayerCell              ; CEC0
    SEC                         ; CEC3
    SBC #$10                    ; CEC4
    TAX                         ; CEC6
    LDA EVTType,X               ; CEC7
    CMP #$0D                    ; CECA
    BNE LCEE6                   ; CECC
    LDA #$01                    ; CECE
    STA Type0DCellOn            ; CED0
    LDA #$0F                    ; CED3
    STA EVTType,X               ; CED5
    TXA                         ; CED8
    STA Type0DCells             ; CED9
    LDA #$01                    ; CEDC
    STA Type0DAnimOn            ; CEDE
    LDA #$00                    ; CEE1
    STA CellAnimFrame           ; CEE3
LCEE6:
    LDA Level                   ; CEE6
    TAX                         ; CEE9
    LDA LC138,X                 ; CEEA
    CLC                         ; CEED
    SBC PlayerCell              ; CEEE
    CMP #$10                    ; CEF1
    BCC LCF1B                   ; CEF3
    LDA PlayerCell              ; CEF5
    CLC                         ; CEF8
    ADC #$10                    ; CEF9
    TAX                         ; CEFB
    LDA EVTType,X               ; CEFC
    CMP #$0D                    ; CEFF
    BNE LCF1B                   ; CF01
    LDA #$01                    ; CF03
    STA Type0DCellOn+1          ; CF05
    LDA #$0F                    ; CF08
    STA EVTType,X               ; CF0A
    TXA                         ; CF0D
    STA Type0DCells+1           ; CF0E
    LDA #$01                    ; CF11
    STA Type0DAnimOn            ; CF13
    LDA #$00                    ; CF16
    STA CellAnimFrame           ; CF18
LCF1B:
    LDA PlayerCell              ; CF1B
    AND #$0F                    ; CF1E
    BEQ LCF48                   ; CF20
    LDA PlayerCell              ; CF22
    SEC                         ; CF25
    SBC #$01                    ; CF26
    TAX                         ; CF28
    LDA EVTType,X               ; CF29
    CMP #$0D                    ; CF2C
    BNE LCF48                   ; CF2E
    LDA #$01                    ; CF30
    STA Type0DCellOn+2          ; CF32
    LDA #$0F                    ; CF35
    STA EVTType,X               ; CF37
    TXA                         ; CF3A
    STA Type0DCells+2           ; CF3B
    LDA #$01                    ; CF3E
    STA Type0DAnimOn            ; CF40
    LDA #$00                    ; CF43
    STA CellAnimFrame           ; CF45
LCF48:
    LDA PlayerCell              ; CF48
    AND #$0F                    ; CF4B
    CMP #$0F                    ; CF4D
    BEQ LCF77                   ; CF4F
    LDA PlayerCell              ; CF51
    CLC                         ; CF54
    ADC #$01                    ; CF55
    TAX                         ; CF57
    LDA EVTType,X               ; CF58
    CMP #$0D                    ; CF5B
    BNE LCF77                   ; CF5D
    LDA #$01                    ; CF5F
    STA Type0DCellOn+3          ; CF61
    LDA #$0F                    ; CF64
    STA EVTType,X               ; CF66
    TXA                         ; CF69
    STA Type0DCells+3           ; CF6A
    LDA #$01                    ; CF6D
    STA Type0DAnimOn            ; CF6F
    LDA #$00                    ; CF72
    STA CellAnimFrame           ; CF74
LCF77:
    RTS                         ; CF77
UpdateMovingCell:
; while a pushed cell moves ($06E3), draws its sprite one cell ahead of the player; when the move ends redraws cell $06E5 in the map
    LDA CellMoving              ; CF78
    CMP #$01                    ; CF7B
    BEQ LCF82                   ; CF7D
    JMP LD082                   ; CF7F
LCF82:
    LDA MoveStepsLeft           ; CF82
    CMP #$07                    ; CF85
    BCC LCFE5                   ; CF87
    LDA PushVacatedCell         ; CF89
    TAX                         ; CF8C
    JSR SetCellType1            ; CF8D
    LDA PlayerX                 ; CF90
    STA MovingCellX             ; CF93
    LDA PlayerY                 ; CF96
    STA MovingCellY             ; CF99
    LDA PushedCellType          ; CF9C
    AND #$0F                    ; CF9F
    CMP #$06                    ; CFA1
    BNE LCFE5                   ; CFA3
    LDA PushedCellType          ; CFA5
    AND #$F0                    ; CFA8
    LSR A                       ; CFAA
    LSR A                       ; CFAB
    LSR A                       ; CFAC
    LSR A                       ; CFAD
    CMP #$08                    ; CFAE
    BCC LCFC3                   ; CFB0
    SEC                         ; CFB2
    SBC #$08                    ; CFB3
    TAX                         ; CFB5
    LDA PushedCellDest          ; CFB6
    STA SlotCell,X              ; CFB9
    TXA                         ; CFBC
    STA PushedSlot              ; CFBD
    JMP LCFE5                   ; CFC0
LCFC3:
    TAX                         ; CFC3
    STA PushedSlot              ; CFC4
    LDA #$01                    ; CFC7
    STA SlotArmed,X             ; CFC9
    LDA PushedCellDest          ; CFCC
    STA SlotCell,X              ; CFCF
    LDA PushedCellType          ; CFD2
    CLC                         ; CFD5
    ADC #$80                    ; CFD6
    STA PushedCellType          ; CFD8
    LDA PushedCellDest          ; CFDB
    TAX                         ; CFDE
    LDA PushedCellType          ; CFDF
    STA EVTType,X               ; CFE2
LCFE5:
    LDA PlayerDir               ; CFE5
    CMP #$00                    ; CFE8
    BNE LCFF8                   ; CFEA
    LDA PlayerY                 ; CFEC
    SEC                         ; CFEF
    SBC #$10                    ; CFF0
    STA MovingCellY             ; CFF2
    JMP LD02E                   ; CFF5
LCFF8:
    LDA PlayerDir               ; CFF8
    CMP #$01                    ; CFFB
    BNE LD00B                   ; CFFD
    LDA PlayerY                 ; CFFF
    CLC                         ; D002
    ADC #$10                    ; D003
    STA MovingCellY             ; D005
    JMP LD02E                   ; D008
LD00B:
    LDA PlayerDir               ; D00B
    CMP #$02                    ; D00E
    BNE LD01E                   ; D010
    LDA PlayerX                 ; D012
    SEC                         ; D015
    SBC #$10                    ; D016
    STA MovingCellX             ; D018
    JMP LD02E                   ; D01B
LD01E:
    LDA PlayerDir               ; D01E
    CMP #$03                    ; D021
    BNE LD02E                   ; D023
    LDA PlayerX                 ; D025
    CLC                         ; D028
    ADC #$10                    ; D029
    STA MovingCellX             ; D02B
LD02E:
    LDA MoveStepsLeft           ; D02E
    CMP #$00                    ; D031
    BEQ LD05A                   ; D033
    LDA PushedCellType          ; D035
    AND #$0F                    ; D038
    CMP #$06                    ; D03A
    BNE LD054                   ; D03C
    LDA MoveStepsLeft           ; D03E
    AND #$01                    ; D041
    CMP #$01                    ; D043
    BNE LD04F                   ; D045
    LDA #$2B                    ; D047
    STA MovingCellSprite        ; D049
    JMP LD054                   ; D04C
LD04F:
    LDA #$2C                    ; D04F
    STA MovingCellSprite        ; D051
LD054:
    JSR DrawMovingCellSprite    ; D054
    JMP LD082                   ; D057
LD05A:
    LDA PushedCellType          ; D05A
    AND #$0F                    ; D05D
    CMP #$06                    ; D05F
    BNE LD066                   ; D061
    JMP LD07D                   ; D063
LD066:
    LDA PushedCellDest          ; D066
    TAX                         ; D069
    JSR GetCellTileOffset       ; D06A
    JSR GetCellScreenAddr       ; D06D
    JSR QueueCellBlock          ; D070
    LDA PushedCellType          ; D073
    CMP #$07                    ; D076
    BNE LD07D                   ; D078
    JSR ClearAdjacentType7Pair  ; D07A
LD07D:
    LDA #$00                    ; D07D
    STA CellMoving              ; D07F
LD082:
    RTS                         ; D082
DrawMovingCellSprite:
; DrawSpriteAt with sprite $06E2 at $06E0/$06E1
    LDA MovingCellSprite        ; D083
    LDX MovingCellX             ; D086
    LDY MovingCellY             ; D089
    JSR DrawSpriteAt            ; D08C
    RTS                         ; D08F
AllocCellAnimSlot:
; first clear bit 0-2 of $06F6 -> set it, slot number in $0649 (3 if all taken)
    LDA AnimSlotBits            ; D090
    AND #$01                    ; D093
    BEQ LD0B6                   ; D095
    LDA AnimSlotBits            ; D097
    AND #$02                    ; D09A
    BEQ LD0C1                   ; D09C
    LDA AnimSlotBits            ; D09E
    AND #$04                    ; D0A1
    BEQ LD0D2                   ; D0A3
    LDA AnimSlotBits            ; D0A5
    CLC                         ; D0A8
    ADC #$08                    ; D0A9
    STA AnimSlotBits            ; D0AB
    LDA #$03                    ; D0AE
    STA AllocatedSlot           ; D0B0
    JMP LD0E3                   ; D0B3
LD0B6:
    INC AnimSlotBits            ; D0B6
    LDA #$00                    ; D0B9
    STA AllocatedSlot           ; D0BB
    JMP LD0E3                   ; D0BE
LD0C1:
    LDA AnimSlotBits            ; D0C1
    CLC                         ; D0C4
    ADC #$02                    ; D0C5
    STA AnimSlotBits            ; D0C7
    LDA #$01                    ; D0CA
    STA AllocatedSlot           ; D0CC
    JMP LD0E3                   ; D0CF
LD0D2:
    LDA AnimSlotBits            ; D0D2
    CLC                         ; D0D5
    ADC #$04                    ; D0D6
    STA AnimSlotBits            ; D0D8
    LDA #$02                    ; D0DB
    STA AllocatedSlot           ; D0DD
    JMP LD0E3                   ; D0E0
LD0E3:
    RTS                         ; D0E3
FindType0BNextToType0E:
; scans the level's cells for type $0B with a type $0E neighbour; allocates a slot and records the direction and both cells ($0628-$063B), marks both $0F
    LDA #$00                    ; D0E4
    STA ScanIndex               ; D0E6
LD0E9:
    LDA ScanIndex               ; D0E9
    TAX                         ; D0EC
    LDA EVTType,X               ; D0ED
    CMP #$0B                    ; D0F0
    BEQ LD102                   ; D0F2
    INC ScanIndex               ; D0F4
    LDA ScanIndex               ; D0F7
    CMP LevelCellCount          ; D0FA
    BCC LD0E9                   ; D0FD
    JMP LD1FB                   ; D0FF
LD102:
    TXA                         ; D102
    STA ScanCell                ; D103
    LDA ScanCell                ; D106
    CMP #$10                    ; D109
    BCS LD110                   ; D10B
    JMP LD137                   ; D10D
LD110:
    LDA ScanCell                ; D110
    SEC                         ; D113
    SBC #$10                    ; D114
    TAX                         ; D116
    LDA EVTType,X               ; D117
    CMP #$0E                    ; D11A
    BNE LD137                   ; D11C
    TXA                         ; D11E
    STA WorkIndex               ; D11F
    JSR AllocCellAnimSlot       ; D122
    LDA AllocatedSlot           ; D125
    TAX                         ; D128
    LDA #$00                    ; D129
    STA AnimSlotDir,X           ; D12B
    LDA WorkIndex               ; D12E
    STA AnimSlotCellE,X         ; D131
    JMP LD1D6                   ; D134
LD137:
    LDA Level                   ; D137
    TAX                         ; D13A
    LDA LC138,X                 ; D13B
    CLC                         ; D13E
    SBC ScanCell                ; D13F
    CMP #$10                    ; D142
    BCC LD16D                   ; D144
    LDA ScanCell                ; D146
    CLC                         ; D149
    ADC #$10                    ; D14A
    TAX                         ; D14C
    LDA EVTType,X               ; D14D
    CMP #$0E                    ; D150
    BNE LD16D                   ; D152
    TXA                         ; D154
    STA WorkIndex               ; D155
    JSR AllocCellAnimSlot       ; D158
    LDA AllocatedSlot           ; D15B
    TAX                         ; D15E
    LDA #$01                    ; D15F
    STA AnimSlotDir,X           ; D161
    LDA ScanCell                ; D164
    STA AnimSlotCellE,X         ; D167
    JMP LD1D6                   ; D16A
LD16D:
    LDA ScanCell                ; D16D
    AND #$0F                    ; D170
    BEQ LD19B                   ; D172
    LDA ScanCell                ; D174
    SEC                         ; D177
    SBC #$01                    ; D178
    TAX                         ; D17A
    LDA EVTType,X               ; D17B
    CMP #$0E                    ; D17E
    BNE LD19B                   ; D180
    TXA                         ; D182
    STA WorkIndex               ; D183
    JSR AllocCellAnimSlot       ; D186
    LDA AllocatedSlot           ; D189
    TAX                         ; D18C
    LDA #$02                    ; D18D
    STA AnimSlotDir,X           ; D18F
    LDA WorkIndex               ; D192
    STA AnimSlotCellE,X         ; D195
    JMP LD1D6                   ; D198
LD19B:
    LDA ScanCell                ; D19B
    AND #$0F                    ; D19E
    CMP #$0F                    ; D1A0
    BEQ LD1B2                   ; D1A2
    LDA ScanCell                ; D1A4
    CLC                         ; D1A7
    ADC #$01                    ; D1A8
    TAX                         ; D1AA
    LDA EVTType,X               ; D1AB
    CMP #$0E                    ; D1AE
    BEQ LD1C0                   ; D1B0
LD1B2:
    INC ScanIndex               ; D1B2
    LDA ScanIndex               ; D1B5
    CMP LevelCellCount          ; D1B8
    BCS LD1FB                   ; D1BB
    JMP LD0E9                   ; D1BD
LD1C0:
    TXA                         ; D1C0
    STA WorkIndex               ; D1C1
    JSR AllocCellAnimSlot       ; D1C4
    LDA AllocatedSlot           ; D1C7
    TAX                         ; D1CA
    LDA #$03                    ; D1CB
    STA AnimSlotDir,X           ; D1CD
    LDA ScanCell                ; D1D0
    STA AnimSlotCellE,X         ; D1D3
LD1D6:
    LDA ScanCell                ; D1D6
    STA AnimSlotCellB,X         ; D1D9
    TAX                         ; D1DC
    LDA #$0F                    ; D1DD
    STA EVTType,X               ; D1DF
    LDA AllocatedSlot           ; D1E2
    TAX                         ; D1E5
    LDA WorkIndex               ; D1E6
    STA AnimSlotRestoreCell,X   ; D1E9
    TAX                         ; D1EC
    LDA #$0F                    ; D1ED
    STA EVTType,X               ; D1EF
    LDA AllocatedSlot           ; D1F2
    TAX                         ; D1F5
    LDA #$00                    ; D1F6
    STA AnimSlotStep,X          ; D1F8
LD1FB:
    RTS                         ; D1FB
UpdateCellAnimSlots:
; every 12 frames steps each slot in $06F6: queues stage blocks between the two cells ($A001); at step $27 frees the slot and sets the cell back to type $0D
    LDA AnimSlotDelay           ; D1FC
    CMP #$00                    ; D1FF
    BEQ LD209                   ; D201
    DEC AnimSlotDelay           ; D203
    JMP LD2E0                   ; D206
LD209:
    LDA #$0C                    ; D209
    STA AnimSlotDelay           ; D20B
    LDA #$00                    ; D20E
    STA WorkIndex               ; D210
    LDA AnimSlotBits            ; D213
    STA SlotBitsLeft            ; D216
LD219:
    LDA WorkIndex               ; D219
    CMP #$04                    ; D21C
    BCC LD223                   ; D21E
    JMP LD2E0                   ; D220
LD223:
    LDA SlotBitsLeft            ; D223
    AND #$01                    ; D226
    BNE LD237                   ; D228
LD22A:
    LDA SlotBitsLeft            ; D22A
    LSR A                       ; D22D
    STA SlotBitsLeft            ; D22E
    INC WorkIndex               ; D231
    JMP LD219                   ; D234
LD237:
    LDA WorkIndex               ; D237
    TAX                         ; D23A
    LDA AnimSlotStep,X          ; D23B
    CMP #$02                    ; D23E
    BCC LD245                   ; D240
    JMP LD2A4                   ; D242
LD245:
    LDA #$17                    ; D245
    STA SndRequest              ; D247
    LDA AnimSlotDir,X           ; D24A
    ASL A                       ; D24D
    CLC                         ; D24E
    ADC AnimSlotStep,X          ; D24F
    TAX                         ; D252
    LDA LC10E,X                 ; D253
    STA StageBlockOffset        ; D256
    LDA WorkIndex               ; D259
    TAX                         ; D25C
    LDA AnimSlotDir,X           ; D25D
    CMP #$01                    ; D260
    BEQ LD269                   ; D262
    LDA #$05                    ; D264
    JMP LD26B                   ; D266
LD269:
    LDA #$04                    ; D269
LD26B:
    STA StageBlockOffset+1      ; D26B
    LDA AnimSlotCellE,X         ; D26E
    TAX                         ; D271
    JSR GetCellScreenAddr       ; D272
    LDA WorkIndex               ; D275
    TAX                         ; D278
    LDA AnimSlotDir,X           ; D279
    CMP #$02                    ; D27C
    BCC LD28D                   ; D27E
    LDA #$04                    ; D280
    STA StageBlockSize          ; D282
    LDA #$02                    ; D285
    STA StageBlockSize+1        ; D287
    JMP LD297                   ; D28A
LD28D:
    LDA #$02                    ; D28D
    STA StageBlockSize          ; D28F
    LDA #$04                    ; D292
    STA StageBlockSize+1        ; D294
LD297:
    JSR QueueStageBlockPair     ; D297
    LDA WorkIndex               ; D29A
    TAX                         ; D29D
    INC AnimSlotStep,X          ; D29E
    JMP LD22A                   ; D2A1
LD2A4:
    LDA AnimSlotStep,X          ; D2A4
    CMP #$02                    ; D2A7
    BNE LD2B5                   ; D2A9
    LDA AnimSlotCellB,X         ; D2AB
    TAX                         ; D2AE
    JSR SetCellType1            ; D2AF
    JMP LD2D3                   ; D2B2
LD2B5:
    LDA AnimSlotStep,X          ; D2B5
    CMP #$27                    ; D2B8
    BCC LD2D3                   ; D2BA
    LDA #$00                    ; D2BC
    STA AnimSlotStep,X          ; D2BE
    LDA LC116,X                 ; D2C1
    AND AnimSlotBits            ; D2C4
    STA AnimSlotBits            ; D2C7
    LDA AnimSlotRestoreCell,X   ; D2CA
    TAX                         ; D2CD
    LDA #$0D                    ; D2CE
    STA EVTType,X               ; D2D0
LD2D3:
    JSR DrawCellAnimSlotEnd     ; D2D3
    LDA WorkIndex               ; D2D6
    TAX                         ; D2D9
    INC AnimSlotStep,X          ; D2DA
    JMP LD22A                   ; D2DD
LD2E0:
    RTS                         ; D2E0
DrawCellAnimSlotEnd:
; queues the 2x2 stage block of slot $06C9's second cell with an alternating tile offset
    LDA #$04                    ; D2E1
    STA StageBlockOffset+1      ; D2E3
    LDA #$02                    ; D2E6
    STA StageBlockSize          ; D2E8
    LDA #$02                    ; D2EB
    STA StageBlockSize+1        ; D2ED
    LDA WorkIndex               ; D2F0
    TAX                         ; D2F3
    LDA AnimSlotRestoreCell,X   ; D2F4
    TAX                         ; D2F7
    JSR GetCellScreenAddr       ; D2F8
    LDA WorkIndex               ; D2FB
    TAX                         ; D2FE
; data region $05D2FF-$05D316 (code): code that decoded code at $D2FE (bank 02E) branches, falls or calls into; not decoded by disasm.py
    LDA AnimSlotStep,X          ; D2FF
    AND #$01                    ; D302
    BEQ LD30E                   ; D304
    LDA #$54                    ; D306
    STA StageBlockOffset        ; D308
    JMP LD313                   ; D30B
LD30E:
    LDA #$50                    ; D30E
    STA StageBlockOffset        ; D310
LD313:
    JSR QueueStageBlockPair     ; D313
    RTS                         ; D316
ClearAdjacentType7Pair:
; after a pushed type-7 cell lands at $06E5: for each neighbour (up, down within the level's cell count, left, right) that is also type 7, both cells become type 1 (SetCellType1) and sound $14 ($05CD)
    LDA PushedCellDest          ; D317
    CMP #$10                    ; D31A
    BCS LD321                   ; D31C
    JMP LD33B                   ; D31E
LD321:
    SEC                         ; D321
    SBC #$10                    ; D322
    TAX                         ; D324
    LDA EVTType,X               ; D325
    CMP #$07                    ; D328
    BNE LD33B                   ; D32A
    JSR SetCellType1            ; D32C
    LDA PushedCellDest          ; D32F
    TAX                         ; D332
    JSR SetCellType1            ; D333
    LDA #$14                    ; D336
    STA SndRequest              ; D338
LD33B:
    LDA Level                   ; D33B
    TAX                         ; D33E
    LDA LC138,X                 ; D33F
    CLC                         ; D342
    SBC PushedCellDest          ; D343
    CMP #$10                    ; D346
    BCC LD367                   ; D348
    LDA PushedCellDest          ; D34A
    CLC                         ; D34D
    ADC #$10                    ; D34E
    TAX                         ; D350
    LDA EVTType,X               ; D351
    CMP #$07                    ; D354
    BNE LD367                   ; D356
    JSR SetCellType1            ; D358
    LDA PushedCellDest          ; D35B
    TAX                         ; D35E
    JSR SetCellType1            ; D35F
    LDA #$14                    ; D362
    STA SndRequest              ; D364
LD367:
    LDA PushedCellDest          ; D367
    AND #$0F                    ; D36A
    BEQ LD38B                   ; D36C
    LDA PushedCellDest          ; D36E
    SEC                         ; D371
    SBC #$01                    ; D372
    TAX                         ; D374
    LDA EVTType,X               ; D375
    CMP #$07                    ; D378
    BNE LD38B                   ; D37A
    JSR SetCellType1            ; D37C
    LDA PushedCellDest          ; D37F
    TAX                         ; D382
    JSR SetCellType1            ; D383
    LDA #$14                    ; D386
    STA SndRequest              ; D388
LD38B:
    LDA PushedCellDest          ; D38B
    AND #$0F                    ; D38E
    CMP #$0F                    ; D390
    BEQ LD3B1                   ; D392
    LDA PushedCellDest          ; D394
    CLC                         ; D397
    ADC #$01                    ; D398
    TAX                         ; D39A
    LDA EVTType,X               ; D39B
    CMP #$07                    ; D39E
    BNE LD3B1                   ; D3A0
    JSR SetCellType1            ; D3A2
    LDA PushedCellDest          ; D3A5
    TAX                         ; D3A8
    JSR SetCellType1            ; D3A9
    LDA #$14                    ; D3AC
    STA SndRequest              ; D3AE
LD3B1:
    RTS                         ; D3B1
UpdatePlayer:
; finishes a move in progress (StepPlayerMove, UpdateMovingCell); else checks the neighbours and reads PadHeld Up/Down/Left/Right into frame $06D4 and direction $06D6 and tries the cell ahead (TryEnterCell)
    LDA PlayerCaught            ; D3B2
    CMP #$00                    ; D3B5
    BEQ LD3BC                   ; D3B7
    JMP LD470                   ; D3B9
LD3BC:
    LDA MoveStepsLeft           ; D3BC
    BEQ LD3CA                   ; D3BF
    JSR StepPlayerMove          ; D3C1
    JSR UpdateMovingCell        ; D3C4
    JMP LD470                   ; D3C7
LD3CA:
    JSR CheckType0ENextToPlayer ; D3CA
    LDA PlayerCaught            ; D3CD
    CMP #$01                    ; D3D0
    BEQ LD3DA                   ; D3D2
    JSR CheckType0DNextToPlayer ; D3D4
    JSR FindType0BNextToType0E  ; D3D7
LD3DA:
    LDA PadHeld                 ; D3DA
    AND #$08                    ; D3DC
    BEQ LD400                   ; D3DE
    LDA #$01                    ; D3E0
    STA PlayerFrame             ; D3E2
    LDA #$00                    ; D3E5
    STA PlayerDir               ; D3E7
    LDA PlayerCell              ; D3EA
    CMP #$10                    ; D3ED
    BCS LD3F4                   ; D3EF
    JMP LD470                   ; D3F1
LD3F4:
    LDA PlayerCell              ; D3F4
    SEC                         ; D3F7
    SBC #$10                    ; D3F8
    JSR TryEnterCell            ; D3FA
    JMP LD470                   ; D3FD
LD400:
    LDA PadHeld                 ; D400
    AND #$04                    ; D402
    BEQ LD42B                   ; D404
    LDA #$04                    ; D406
    STA PlayerFrame             ; D408
    LDA #$01                    ; D40B
    STA PlayerDir               ; D40D
    LDA Level                   ; D410
    TAX                         ; D413
    LDA LC138,X                 ; D414
    CLC                         ; D417
    SBC PlayerCell              ; D418
    CMP #$10                    ; D41B
    BCC LD470                   ; D41D
    LDA PlayerCell              ; D41F
    CLC                         ; D422
    ADC #$10                    ; D423
    JSR TryEnterCell            ; D425
    JMP LD470                   ; D428
LD42B:
    LDA PadHeld                 ; D42B
    AND #$02                    ; D42D
    BEQ LD44E                   ; D42F
    LDA #$07                    ; D431
    STA PlayerFrame             ; D433
    LDA #$02                    ; D436
    STA PlayerDir               ; D438
    LDA PlayerCell              ; D43B
    AND #$0F                    ; D43E
    BEQ LD470                   ; D440
    LDA PlayerCell              ; D442
    SEC                         ; D445
    SBC #$01                    ; D446
    JSR TryEnterCell            ; D448
    JMP LD470                   ; D44B
LD44E:
    LDA PadHeld                 ; D44E
    AND #$01                    ; D450
    BEQ LD470                   ; D452
    LDA #$0A                    ; D454
    STA PlayerFrame             ; D456
    LDA #$03                    ; D459
    STA PlayerDir               ; D45B
    LDA PlayerCell              ; D45E
    AND #$0F                    ; D461
    CMP #$0F                    ; D463
    BCS LD470                   ; D465
    LDA PlayerCell              ; D467
    CLC                         ; D46A
    ADC #$01                    ; D46B
    JSR TryEnterCell            ; D46D
LD470:
    RTS                         ; D470
UpdatePlayerHitTimer:
; once $064D is non-zero counts it to $39, then sets $06D1=2 (life lost)
    LDA PlayerHitTimer          ; D471
    CMP #$00                    ; D474
    BEQ LD48C                   ; D476
    INC PlayerHitTimer          ; D478
    LDA PlayerHitTimer          ; D47B
    CMP #$39                    ; D47E
    BCC LD48C                   ; D480
    LDA #$02                    ; D482
    STA LevelResult             ; D484
    LDA #$00                    ; D487
    STA PlayerHitTimer          ; D489
LD48C:
    RTS                         ; D48C
HitCellByBlast:
; X = cell: starts $064D if it is the player's cell; types 2,3,4,B,D,E,F are cleared to type 1 ($A047); an unarmed type x6 arms timed slot x ($0608) and sets bit 7
    TXA                         ; D48D
    CMP PlayerCell              ; D48E
    BNE LD49D                   ; D491
    LDA MoveStepsLeft           ; D493
    CMP #$02                    ; D496
    BCS LD49D                   ; D498
    INC PlayerHitTimer          ; D49A
LD49D:
    TXA                         ; D49D
    LDA EVTType,X               ; D49E
    CMP #$02                    ; D4A1
    BEQ LD4F0                   ; D4A3
    CMP #$03                    ; D4A5
    BEQ LD4F0                   ; D4A7
    CMP #$04                    ; D4A9
    BEQ LD4F0                   ; D4AB
    CMP #$0B                    ; D4AD
    BEQ LD4F0                   ; D4AF
    CMP #$0D                    ; D4B1
    BEQ LD4F0                   ; D4B3
    CMP #$0E                    ; D4B5
    BEQ LD4F0                   ; D4B7
    CMP #$0F                    ; D4B9
    BEQ LD4F0                   ; D4BB
    LDA EVTType,X               ; D4BD
    AND #$0F                    ; D4C0
    CMP #$06                    ; D4C2
    BNE LD4F3                   ; D4C4
    LDA EVTType,X               ; D4C6
    AND #$F0                    ; D4C9
    CMP #$80                    ; D4CB
    BCS LD4F3                   ; D4CD
    TXA                         ; D4CF
    STA BlastSavedCell          ; D4D0
    LDA EVTType,X               ; D4D3
    LSR A                       ; D4D6
    LSR A                       ; D4D7
    LSR A                       ; D4D8
    LSR A                       ; D4D9
    TAX                         ; D4DA
    LDA #$01                    ; D4DB
    STA SlotArmed,X             ; D4DD
    LDA BlastSavedCell          ; D4E0
    TAX                         ; D4E3
    LDA EVTType,X               ; D4E4
    CLC                         ; D4E7
    ADC #$80                    ; D4E8
    STA EVTType,X               ; D4EA
    JMP LD4F3                   ; D4ED
LD4F0:
    JSR SetCellType1            ; D4F0
LD4F3:
    RTS                         ; D4F3
BlastAroundCell:
; sound $14 ($05CD), HitCellByBlast on the 4 neighbours of cell $0645
    LDA #$14                    ; D4F4
    STA SndRequest              ; D4F6
    LDA BlastCenterCell         ; D4F9
    TAX                         ; D4FC
    CMP #$10                    ; D4FD
    BCS LD504                   ; D4FF
    JMP LD50B                   ; D501
LD504:
    SEC                         ; D504
    SBC #$10                    ; D505
    TAX                         ; D507
    JSR HitCellByBlast          ; D508
LD50B:
    LDA Level                   ; D50B
    TAX                         ; D50E
    LDA LC138,X                 ; D50F
    CLC                         ; D512
    SBC BlastCenterCell         ; D513
    CMP #$10                    ; D516
    BCC LD524                   ; D518
    LDA BlastCenterCell         ; D51A
    CLC                         ; D51D
    ADC #$10                    ; D51E
    TAX                         ; D520
    JSR HitCellByBlast          ; D521
LD524:
    LDA BlastCenterCell         ; D524
    AND #$0F                    ; D527
    BEQ LD535                   ; D529
    LDA BlastCenterCell         ; D52B
    SEC                         ; D52E
    SBC #$01                    ; D52F
    TAX                         ; D531
    JSR HitCellByBlast          ; D532
LD535:
    LDA BlastCenterCell         ; D535
    AND #$0F                    ; D538
    CMP #$0F                    ; D53A
    BEQ LD548                   ; D53C
    LDA BlastCenterCell         ; D53E
    CLC                         ; D541
    ADC #$01                    ; D542
    TAX                         ; D544
    JSR HitCellByBlast          ; D545
LD548:
    RTS                         ; D548
UpdateCellTimers:
; every 3rd frame counts down $0600,X of each armed slot; at 0 sets its cell $0610,X to type 1 and calls BlastAroundCell
    LDA CellTimerDelay          ; D549
    CMP #$00                    ; D54C
    BEQ LD556                   ; D54E
    DEC CellTimerDelay          ; D550
    JMP LD5DB                   ; D553
LD556:
    LDA #$02                    ; D556
    STA CellTimerDelay          ; D558
    LDA #$00                    ; D55B
    STA SlotIndex               ; D55D
LD560:
    LDA SlotIndex               ; D560
    TAX                         ; D563
    LDA SlotBlasting,X          ; D564
    CMP #$01                    ; D567
    BNE LD59F                   ; D569
    LDA SlotBlastFrame,X        ; D56B
    CMP #$06                    ; D56E
    BCC LD57F                   ; D570
    LDA #$00                    ; D572
    STA SlotBlasting,X          ; D574
    LDA #$02                    ; D577
    STA SlotBlastFrame,X        ; D579
    JMP LD5CD                   ; D57C
LD57F:
    TAX                         ; D57F
    LDA LC100,X                 ; D580
    STA BlockScreenOffset       ; D583
    LDA #$04                    ; D586
    STA BlockScreenOffset+1     ; D588
    LDA SlotIndex               ; D58B
    TAX                         ; D58E
    INC SlotBlastFrame,X        ; D58F
    LDA SlotCell,X              ; D592
    TAX                         ; D595
    JSR GetCellScreenAddr       ; D596
    JSR QueueCellBlock          ; D599
    JMP LD5CD                   ; D59C
LD59F:
    LDA SlotArmed,X             ; D59F
    CMP #$01                    ; D5A2
    BEQ LD5A9                   ; D5A4
    JMP LD5CD                   ; D5A6
LD5A9:
    DEC SlotFuseTimer,X         ; D5A9
    LDA SlotFuseTimer,X         ; D5AC
    CMP #$01                    ; D5AF
    BCS LD5CD                   ; D5B1
    LDA #$01                    ; D5B3
    STA SlotBlasting,X          ; D5B5
    LDA #$00                    ; D5B8
    STA SlotArmed,X             ; D5BA
    LDA SlotCell,X              ; D5BD
    TAX                         ; D5C0
    LDA #$01                    ; D5C1
    STA EVTType,X               ; D5C3
    TXA                         ; D5C6
    STA BlastCenterCell         ; D5C7
    JSR BlastAroundCell         ; D5CA
LD5CD:
    INC SlotIndex               ; D5CD
    LDA SlotIndex               ; D5D0
    CMP SlotCount               ; D5D3
    BCS LD5DB                   ; D5D6
    JMP LD560                   ; D5D8
LD5DB:
    RTS                         ; D5DB
FlashArmedCells:
; every other frame redraws the cells of armed slots with alternating tiles from $C100
    LDA FlashDelay              ; D5DC
    CMP #$00                    ; D5DF
    BEQ LD5E9                   ; D5E1
    DEC FlashDelay              ; D5E3
    JMP LD656                   ; D5E6
LD5E9:
    LDA #$01                    ; D5E9
    STA FlashDelay              ; D5EB
    LDA #$00                    ; D5EE
    STA SlotIndex               ; D5F0
    INC FlashPhase              ; D5F3
LD5F6:
    LDA SlotIndex               ; D5F6
    TAX                         ; D5F9
    LDA SlotArmed,X             ; D5FA
    CMP #$01                    ; D5FD
    BNE LD648                   ; D5FF
    LDA PushedSlot              ; D601
    CMP SlotIndex               ; D604
    BNE LD615                   ; D607
    LDA MoveStepsLeft           ; D609
    CMP #$01                    ; D60C
    BNE LD648                   ; D60E
    LDA #$FF                    ; D610
    STA PushedSlot              ; D612
LD615:
    LDA FlashPhase              ; D615
    AND #$01                    ; D618
    BEQ LD624                   ; D61A
    TXA                         ; D61C
    CMP #$04                    ; D61D
    BCS LD62C                   ; D61F
    JMP LD648                   ; D621
LD624:
    TXA                         ; D624
    CMP #$04                    ; D625
    BCC LD62C                   ; D627
    JMP LD648                   ; D629
LD62C:
    LDA SlotCell,X              ; D62C
    TAX                         ; D62F
    JSR GetCellScreenAddr       ; D630
    LDA #$04                    ; D633
    STA BlockScreenOffset+1     ; D635
    LDA FlashPhase              ; D638
    AND #$02                    ; D63B
    LSR A                       ; D63D
    TAX                         ; D63E
    LDA LC100,X                 ; D63F
    STA BlockScreenOffset       ; D642
    JSR QueueCellBlock          ; D645
LD648:
    INC SlotIndex               ; D648
    LDA SlotIndex               ; D64B
    CMP SlotCount               ; D64E
    BCS LD656                   ; D651
    JMP LD5F6                   ; D653
LD656:
    RTS                         ; D656
SetLevelSlotCells:
; cell numbers of the timed slots $0610-$0617 for levels 5, 8 and 14
    LDA Level                   ; D657
    CMP #$05                    ; D65A
    BEQ LD673                   ; D65C
    CMP #$08                    ; D65E
    BEQ LD69E                   ; D660
    CMP #$0E                    ; D662
    BNE LD6BC                   ; D664
    LDA #$66                    ; D666
    STA SlotCell                ; D668
    LDA #$86                    ; D66B
    STA SlotCell+1              ; D66D
    JMP LD6BC                   ; D670
LD673:
    LDA #$19                    ; D673
    STA SlotCell                ; D675
    LDA #$1B                    ; D678
    STA SlotCell+1              ; D67A
    LDA #$2A                    ; D67D
    STA SlotCell+2              ; D67F
    LDA #$39                    ; D682
    STA SlotCell+3              ; D684
    LDA #$3B                    ; D687
    STA SlotCell+4              ; D689
    LDA #$4A                    ; D68C
    STA SlotCell+5              ; D68E
    LDA #$59                    ; D691
    STA SlotCell+6              ; D693
    LDA #$5B                    ; D696
    STA SlotCell+7              ; D698
    JMP LD6BC                   ; D69B
LD69E:
    LDA #$09                    ; D69E
    STA SlotCell                ; D6A0
    LDA #$38                    ; D6A3
    STA SlotCell+1              ; D6A5
    LDA #$39                    ; D6A8
    STA SlotCell+2              ; D6AA
    LDA #$3A                    ; D6AD
    STA SlotCell+3              ; D6AF
    LDA #$3B                    ; D6B2
    STA SlotCell+4              ; D6B4
    LDA #$53                    ; D6B7
    STA SlotCell+5              ; D6B9
LD6BC:
    RTS                         ; D6BC
TryEnterCell:
; A = cell: dispatches on its type (low nibble) through JumpTableA
    TAX                         ; D6BD
    LDA EVTType,X               ; D6BE
    AND #$0F                    ; D6C1
    JSR JumpTableA              ; D6C3
    .word ObjType0_D_E_F        ; D6C6
    .word ObjType1              ; D6C8
    .word ObjType2_2            ; D6CA
    .word ObjType3_2            ; D6CC
    .word ObjType4_2            ; D6CE
    .word ObjType5_2            ; D6D0
    .word ObjType6_7_B_C        ; D6D2
    .word ObjType6_7_B_C        ; D6D4
    .word ObjType8_2            ; D6D6
    .word ObjType9_2            ; D6D8
    .word ObjTypeA_2            ; D6DA
    .word ObjType6_7_B_C        ; D6DC
    .word ObjType6_7_B_C        ; D6DE
    .word ObjType0_D_E_F        ; D6E0
    .word ObjType0_D_E_F        ; D6E2
    .word ObjType0_D_E_F        ; D6E4
ObjType0_D_E_F:
    RTS                         ; D6E6
ObjType1:
    LDA #$08                    ; D6E7
    STA MoveStepsLeft           ; D6E9
    TXA                         ; D6EC
    STA PlayerCell              ; D6ED
    RTS                         ; D6F0
ObjType2_2:
    TXA                         ; D6F1
    STA PlayerCell              ; D6F2
    LDA #$08                    ; D6F5
    STA MoveStepsLeft           ; D6F7
    LDA ScoreDigits             ; D6FA
    CLC                         ; D6FD
    ADC #$0A                    ; D6FE
    STA ScoreDigits             ; D700
    JSR SetCellType1            ; D703
    LDA #$11                    ; D706
    STA SndRequest              ; D708
    RTS                         ; D70B
ObjType3_2:
    TXA                         ; D70C
    STA PlayerCell              ; D70D
    LDA #$08                    ; D710
    STA MoveStepsLeft           ; D712
    JSR SetCellType1            ; D715
    LDA #$01                    ; D718
    STA LevelResult             ; D71A
    RTS                         ; D71D
ObjType4_2:
    TXA                         ; D71E
    STA PlayerCell              ; D71F
    LDA #$08                    ; D722
    STA MoveStepsLeft           ; D724
    JSR SetCellType1            ; D727
    LDA #$02                    ; D72A
    STA LevelResult             ; D72C
    RTS                         ; D72F
ObjType5_2:
    RTS                         ; D730
ObjType8_2:
    TXA                         ; D731
    STA PlayerCell              ; D732
    LDA #$08                    ; D735
    STA MoveStepsLeft           ; D737
    INC ItemCount               ; D73A
    LDA #$11                    ; D73D
    STA SndRequest              ; D73F
    JSR SetCellType1            ; D742
    RTS                         ; D745
ObjType9_2:
    LDA CarriedType9            ; D746
    CMP #$01                    ; D749
    BEQ LD763                   ; D74B
    TXA                         ; D74D
    STA PlayerCell              ; D74E
    LDA #$08                    ; D751
    STA MoveStepsLeft           ; D753
    LDA #$01                    ; D756
    STA CarriedType9            ; D758
    LDA #$11                    ; D75B
    STA SndRequest              ; D75D
    JSR SetCellType1            ; D760
LD763:
    RTS                         ; D763
ObjTypeA_2:
    LDA CarriedType9            ; D764
    CMP #$01                    ; D767
    BCC LD781                   ; D769
    LDA #$08                    ; D76B
    STA MoveStepsLeft           ; D76D
    LDA #$00                    ; D770
    STA CarriedType9            ; D772
    TXA                         ; D775
    STA PlayerCell              ; D776
    JSR SetCellType1            ; D779
    LDA #$13                    ; D77C
    STA SndRequest              ; D77E
LD781:
    RTS                         ; D781
ObjType6_7_B_C:
    LDA EVTType,X               ; D782
    STA PushedCellType          ; D785
    JSR TryPushCell             ; D788
    LDA CellMoving              ; D78B
    CMP #$01                    ; D78E
    BNE LD7A3                   ; D790
    LDA #$08                    ; D792
    STA MoveStepsLeft           ; D794
    TXA                         ; D797
    STA PlayerCell              ; D798
    STA PushVacatedCell         ; D79B
    LDA #$12                    ; D79E
    STA SndRequest              ; D7A0
LD7A3:
    RTS                         ; D7A3
SetPushedCellSprite:
; sprite number $06E2 for pushed cell type $06E4 (7, $0B, $0C)
    LDA PushedCellType          ; D7A4
    CMP #$07                    ; D7A7
    BNE LD7B3                   ; D7A9
    LDA #$2E                    ; D7AB
    STA MovingCellSprite        ; D7AD
    JMP LD7C8                   ; D7B0
LD7B3:
    CMP #$0B                    ; D7B3
    BNE LD7BF                   ; D7B5
    LDA #$2D                    ; D7B7
    STA MovingCellSprite        ; D7B9
    JMP LD7C8                   ; D7BC
LD7BF:
    CMP #$0C                    ; D7BF
    BNE LD7C8                   ; D7C1
    LDA #$2A                    ; D7C3
    STA MovingCellSprite        ; D7C5
LD7C8:
    RTS                         ; D7C8
TryPushCell:
; moves cell type $06E4 one cell further in direction $06D6 if that cell is type 1; sets $06E3 and $06E5
    TXA                         ; D7C9
    STA PushFromCell            ; D7CA
    LDA PlayerDir               ; D7CD
    CMP #$00                    ; D7D0
    BNE LD7F9                   ; D7D2
    TXA                         ; D7D4
    CMP #$10                    ; D7D5
    BCS LD7DC                   ; D7D7
    JMP LD889                   ; D7D9
LD7DC:
    SEC                         ; D7DC
    SBC #$10                    ; D7DD
    TAX                         ; D7DF
    LDA EVTType,X               ; D7E0
    CMP #$01                    ; D7E3
    BNE LD7F9                   ; D7E5
    LDA PushedCellType          ; D7E7
    STA EVTType,X               ; D7EA
    TXA                         ; D7ED
    STA PushedCellDest          ; D7EE
    LDA #$01                    ; D7F1
    STA CellMoving              ; D7F3
    JSR SetPushedCellSprite     ; D7F6
LD7F9:
    LDA PlayerDir               ; D7F9
    CMP #$01                    ; D7FC
    BNE LD82F                   ; D7FE
    LDA Level                   ; D800
    TAX                         ; D803
    LDA LC138,X                 ; D804
    CLC                         ; D807
    SBC PushFromCell            ; D808
    CMP #$10                    ; D80B
; data region $05D80D-$05D80D (code): bank 02E $D80D: the opcode of BCC $D82F at $D80D, the instruction after the decoded CMP #$10 at $D80B (LDA $C138,X / CLC / SBC $06C8 / CMP #$10 / BCC); the next line holds its operand and the code after it. Its only read flag is the wrong-page dummy read of the taken BEQ $D90D at $D8EC
    BCC LD82F                   ; D80D
    LDA PushFromCell            ; D80F
    CLC                         ; D812
    ADC #$10                    ; D813
    TAX                         ; D815
    LDA EVTType,X               ; D816
    CMP #$01                    ; D819
    BNE LD82F                   ; D81B
    LDA PushedCellType          ; D81D
    STA EVTType,X               ; D820
    TXA                         ; D823
    STA PushedCellDest          ; D824
    LDA #$01                    ; D827
    STA CellMoving              ; D829
    JSR SetPushedCellSprite     ; D82C
LD82F:
    LDA PlayerDir               ; D82F
    CMP #$02                    ; D832
    BNE LD85B                   ; D834
    LDA PushFromCell            ; D836
    AND #$0F                    ; D839
    BEQ LD85B                   ; D83B
    LDA PushFromCell            ; D83D
    TAX                         ; D840
    DEX                         ; D841
    LDA EVTType,X               ; D842
    CMP #$01                    ; D845
    BNE LD85B                   ; D847
    LDA PushedCellType          ; D849
    STA EVTType,X               ; D84C
    TXA                         ; D84F
    STA PushedCellDest          ; D850
    LDA #$01                    ; D853
    STA CellMoving              ; D855
    JSR SetPushedCellSprite     ; D858
LD85B:
    LDA PlayerDir               ; D85B
    CMP #$03                    ; D85E
    BNE LD889                   ; D860
    LDA PushFromCell            ; D862
    AND #$0F                    ; D865
    CMP #$0F                    ; D867
    BEQ LD889                   ; D869
    LDA PushFromCell            ; D86B
    TAX                         ; D86E
    INX                         ; D86F
    LDA EVTType,X               ; D870
    CMP #$01                    ; D873
    BNE LD889                   ; D875
    LDA PushedCellType          ; D877
    STA EVTType,X               ; D87A
    TXA                         ; D87D
    STA PushedCellDest          ; D87E
    LDA #$01                    ; D881
    STA CellMoving              ; D883
    JSR SetPushedCellSprite     ; D886
LD889:
    LDA PushFromCell            ; D889
    TAX                         ; D88C
    RTS                         ; D88D
CheckType0ENextToPlayer:
; if a neighbour of the player's cell is type $0E, records its direction/cell in $0628/$0630 and sets $06E7
    LDA PlayerCell              ; D88E
    CMP #$10                    ; D891
    BCS LD898                   ; D893
    JMP LD8B7                   ; D895
LD898:
    LDA PlayerCell              ; D898
    SEC                         ; D89B
    SBC #$10                    ; D89C
    TAX                         ; D89E
    LDA EVTType,X               ; D89F
    CMP #$0E                    ; D8A2
    BNE LD8B7                   ; D8A4
    LDA #$00                    ; D8A6
    STA AnimSlotDir             ; D8A8
    TXA                         ; D8AB
    STA AnimSlotCellE           ; D8AC
    LDA #$01                    ; D8AF
    STA PlayerCaught            ; D8B1
    JMP LD934                   ; D8B4
LD8B7:
    LDA Level                   ; D8B7
    TAX                         ; D8BA
    LDA LC138,X                 ; D8BB
    CLC                         ; D8BE
    SBC PlayerCell              ; D8BF
    CMP #$10                    ; D8C2
    BCC LD8E7                   ; D8C4
    LDA PlayerCell              ; D8C6
    CLC                         ; D8C9
    ADC #$10                    ; D8CA
    TAX                         ; D8CC
    LDA EVTType,X               ; D8CD
    CMP #$0E                    ; D8D0
    BNE LD8E7                   ; D8D2
    LDA #$01                    ; D8D4
    STA AnimSlotDir             ; D8D6
    LDA PlayerCell              ; D8D9
    STA AnimSlotCellE           ; D8DC
    LDA #$01                    ; D8DF
    STA PlayerCaught            ; D8E1
    JMP LD934                   ; D8E4
LD8E7:
    LDA PlayerCell              ; D8E7
    AND #$0F                    ; D8EA
    BEQ LD90D                   ; D8EC
    LDA PlayerCell              ; D8EE
    SEC                         ; D8F1
    SBC #$01                    ; D8F2
    TAX                         ; D8F4
    LDA EVTType,X               ; D8F5
    CMP #$0E                    ; D8F8
    BNE LD90D                   ; D8FA
    LDA #$02                    ; D8FC
    STA AnimSlotDir             ; D8FE
    TXA                         ; D901
    STA AnimSlotCellE           ; D902
    LDA #$01                    ; D905
    STA PlayerCaught            ; D907
    JMP LD934                   ; D90A
LD90D:
    LDA PlayerCell              ; D90D
    AND #$0F                    ; D910
    CMP #$0F                    ; D912
    BEQ LD934                   ; D914
    LDA PlayerCell              ; D916
    CLC                         ; D919
    ADC #$01                    ; D91A
    TAX                         ; D91C
    LDA EVTType,X               ; D91D
    CMP #$0E                    ; D920
    BNE LD934                   ; D922
    LDA #$03                    ; D924
    STA AnimSlotDir             ; D926
    LDA PlayerCell              ; D929
    STA AnimSlotCellE           ; D92C
    LDA #$01                    ; D92F
    STA PlayerCaught            ; D931
LD934:
    RTS                         ; D934
AnimatePlayerCaught:
; while $06E7 is set, every 8 frames queues the next stage block frame ($C0B1, $A001); after 15 frames sets $06D1=2 (life lost)
    LDA PlayerCaught            ; D935
    CMP #$01                    ; D938
    BEQ LD93F                   ; D93A
    JMP LD9B3                   ; D93C
LD93F:
    LDA CellAnimDelay           ; D93F
    CMP #$00                    ; D942
    BEQ LD949                   ; D944
    JMP LD9B0                   ; D946
LD949:
    LDA #$08                    ; D949
    STA CellAnimDelay           ; D94B
    LDA CellAnimFrame           ; D94E
    CMP #$0F                    ; D951
    BNE LD95D                   ; D953
    LDA #$02                    ; D955
    STA LevelResult             ; D957
    JMP LD9B3                   ; D95A
LD95D:
    LDA CellAnimFrame           ; D95D
    CMP #$00                    ; D960
    BNE LD969                   ; D962
    LDA #$17                    ; D964
    STA SndRequest              ; D966
LD969:
    LDA AnimSlotDir             ; D969
    ASL A                       ; D96C
    ASL A                       ; D96D
    ASL A                       ; D96E
    ASL A                       ; D96F
    CLC                         ; D970
    ADC CellAnimFrame           ; D971
    TAX                         ; D974
    LDA LC0B1,X                 ; D975
    STA StageBlockOffset        ; D978
    INC CellAnimFrame           ; D97B
    LDA AnimSlotDir             ; D97E
    TAX                         ; D981
    LDA LC106,X                 ; D982
    STA StageBlockOffset+1      ; D985
    LDA AnimSlotCellE           ; D988
    TAX                         ; D98B
    JSR GetCellScreenAddr       ; D98C
    LDA AnimSlotDir             ; D98F
    CMP #$02                    ; D992
    BCC LD9A3                   ; D994
    LDA #$04                    ; D996
    STA StageBlockSize          ; D998
    LDA #$02                    ; D99B
    STA StageBlockSize+1        ; D99D
    JMP LD9AD                   ; D9A0
LD9A3:
    LDA #$02                    ; D9A3
    STA StageBlockSize          ; D9A5
    LDA #$04                    ; D9A8
    STA StageBlockSize+1        ; D9AA
LD9AD:
    JSR QueueStageBlockPair     ; D9AD
LD9B0:
    DEC CellAnimDelay           ; D9B0
LD9B3:
    RTS                         ; D9B3
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $05DB34-$05DB35 (unused): bank 02E: the word $0100 at entry 192 of the 256-word sine table at $D9B4 (library data, as in Go Bang at $D1CC); nothing in Fungi reads it; the rest of the table is counted as a copy
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $05DBB4-$05DBB5 (unused): bank 02E: the first word ($0100) of the 16-bit cosine-shaped table at $DBB4 (library data, as in Go Bang at $D3CC); nothing in Fungi reads it; the rest is counted as a copy
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $05DDB4-$05DEB4 (unused): bank 02E $DDB4-$DEB4: arctangent table, 257 bytes rising from 0 to $20 for the ratio smaller/larger x 256; the same bytes are Earth'sstarfighter's aim-angle table at $8E28 (bank 040, read by GetAimAngle, LDA $8E28,Y at $D929); nothing in Fungi points to it
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02
    .byte $02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04
    .byte $05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07
    .byte $07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09
    .byte $09,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10
    .byte $10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12
    .byte $12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16
    .byte $16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
    .byte $18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A
    .byte $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B
    .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D
    .byte $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F
    .byte $20
; data region $05DEB5-$05DEF4 (unused): bank 02E $DEB5-$DEF4: 64-byte table that follows the arctangent table in the library data (two runs of 32 values stepping by 8, $BC down to $C4 and $44 up to $3C); nothing in Fungi points to it
    .byte $BC,$B4,$AC,$A4,$9C,$94,$8C,$84,$7C,$74,$6C,$64,$5C,$54,$4C,$44
    .byte $3C,$34,$2C,$24,$1C,$14,$0C,$04,$FC,$F4,$EC,$E4,$DC,$D4,$CC,$C4
    .byte $44,$4C,$54,$5C,$64,$6C,$74,$7C,$84,$8C,$94,$9C,$A4,$AC,$B4,$BC
    .byte $C4,$CC,$D4,$DC,$E4,$EC,$F4,$FC,$04,$0C,$14,$1C,$24,$2C,$34,$3C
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
