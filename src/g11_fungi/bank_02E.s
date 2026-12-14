; Fungi -- bank $02E, file $05C000-$05DFFF, CPU $C000-$DFFF
; code 3608 bytes, CPU data 477, graphics 64, untouched 5806
.segment "BANK_02E"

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
    .addr LC091                 ; C08F
LC091:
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
    .byte $02,$06,$08,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C,$0A,$0C,$0A
; data region $05C0C1-$05C0CF (table): bank 02E $C0B1: row 1 (direction $0628 = 1, 0-3) of the 4 x 16 table read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP at $D951), so entries 0-14 of each row are read
    .byte $82,$86,$88,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C,$8A,$8C,$8A
; data region $05C0D1-$05C0DF (table): bank 02E $C0B1: row 2 (direction $0628 = 2, 0-3) of the 4 x 16 table read at $D975 with $0628*16 + step $06EC; the step stops at $0F (CMP at $D951), so entries 0-14 of each row are read
    .byte $CC,$C0,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8,$C4,$C8
    .byte $8C,$80,$84,$88,$84,$88,$84,$88,$84,$88,$84,$88,$84,$88,$84,$88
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
    .byte $A0
; data region $05C139-$05C146 (table): bank 02E $C138: level cell counts, 15 bytes, read by LoadAndDrawLevelCells ($A077, bank 02D) and others with level $06D0 (0-14)
    .byte $A0,$A0,$A0,$A0,$A0,$A0,$A0,$A0,$B0,$A0,$A0,$A0,$B0,$A0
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
    STA $B7                     ; CB37
    JSR SetSpriteChrBanks       ; CB39
    LDA #$F3                    ; CB3C
    STA $04                     ; CB3E
    LDA #$86                    ; CB40
    STA $05                     ; CB42
    JSR LoadPaletteBlocks       ; CB44
    JSR ScreenOn                ; CB47
    JSR JmpClrACTFun            ; CB4A
    JSR EndFrame                ; CB4D
    JSR TitleScreenStub         ; CB50
    JSR PlayGame                ; CB53
    JMP RunGame                 ; CB56
    .byte $60
TitleScreenStub:
; a lone RTS; the bytes after it are never run (a loop that waits for Start, PadPressed bit 4)
    RTS                         ; CB5A
    .byte $A9,$00,$8D,$CD,$05,$A9,$00,$85,$58,$A9,$00,$85,$59,$20,$42,$E5
    .byte $20,$89,$E5,$20,$E6,$A2,$20,$B7,$E5,$A5,$34,$29,$10,$D0,$06,$20
    .byte $BA,$E5,$4C,$6E,$CB,$20,$90,$E5,$60
PlayGame:
; lives $06C7=3, level $06D0=0, score $06DA-$06DD=0; per level loads stage 0, draws the cells, then runs the frame loop until $06D1 says level done (1) or life lost (2)
    LDA #$01                    ; CB84
    STA $05CD                   ; CB86
    LDA #$00                    ; CB89
    STA $06D1                   ; CB8B
    LDA #$00                    ; CB8E
    STA $06DE                   ; CB90
    LDA #$00                    ; CB93
    STA $06D0                   ; CB95
    LDA #$03                    ; CB98
    STA $06C7                   ; CB9A
    LDA #$00                    ; CB9D
    STA $06DA                   ; CB9F
    STA $06DB                   ; CBA2
    STA $06DC                   ; CBA5
    STA $06DD                   ; CBA8
LCBAB:
    JSR ScreenOn                ; CBAB
    LDA #$00                    ; CBAE
    STA $58                     ; CBB0
    LDA #$00                    ; CBB2
    STA $59                     ; CBB4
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
    STA $B7                     ; CBD5
    JSR SetSpriteChrBanks       ; CBD7
    LDA #$F3                    ; CBDA
    STA $04                     ; CBDC
    LDA #$86                    ; CBDE
    STA $05                     ; CBE0
    JSR LoadPaletteBlocks       ; CBE2
    JSR ScreenOn                ; CBE5
LCBE8:
    JSR JmpClrACTFun            ; CBE8
    JSR JmpBiosKeyFun           ; CBEB
    LDA #$06                    ; CBEE
    STA Addr8000Bank            ; CBF0
    JSR MapRom8000              ; CBF2
    LDA $06D1                   ; CBF5
    CMP #$00                    ; CBF8
    BEQ LCC3E                   ; CBFA
    LDA $06D1                   ; CBFC
    CMP #$01                    ; CBFF
    BNE LCC1D                   ; CC01
    INC $06D0                   ; CC03
    LDA $06D0                   ; CC06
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
    LDA $06D1                   ; CC1D
    CMP #$02                    ; CC20
    BNE LCC3E                   ; CC22
    DEC $06C7                   ; CC24
    LDA $06C7                   ; CC27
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
    STA $06E3                   ; CC6A
    DEC $06C7                   ; CC6D
    LDA $06C7                   ; CC70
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
    .byte $20,$90,$E5,$60
InitLevelState:
; clears the level flags, timer digits $06CB-$06CD, 8 timed-cell slots $0600-$0627, player cell $06D5 and position $06D2/$06D3 from tables indexed by level $06D0
    LDA #$00                    ; CC93
    STA $06D1                   ; CC95
    LDA #$00                    ; CC98
    STA $06DF                   ; CC9A
    LDA #$00                    ; CC9D
    STA $06D7                   ; CC9F
    STA $064C                   ; CCA2
    LDA #$00                    ; CCA5
    STA $06CB                   ; CCA7
    LDA #$02                    ; CCAA
    STA $06CC                   ; CCAC
    LDA #$01                    ; CCAF
    STA $06CD                   ; CCB1
    LDA #$03                    ; CCB4
    STA $06D9                   ; CCB6
    LDA #$00                    ; CCB9
    STA $064F                   ; CCBB
    LDA #$00                    ; CCBE
    STA $06E6                   ; CCC0
    LDA #$00                    ; CCC3
    STA $06E7                   ; CCC5
    LDA #$00                    ; CCC8
    STA $06F6                   ; CCCA
    LDA #$00                    ; CCCD
    STA $0634                   ; CCCF
    STA $0635                   ; CCD2
    STA $0636                   ; CCD5
    STA $0637                   ; CCD8
    LDA $06D0                   ; CCDB
    TAX                         ; CCDE
    LDA LC0F1,X                 ; CCDF
    STA $0642                   ; CCE2
    LDX #$00                    ; CCE5
LCCE7:
    LDA #$00                    ; CCE7
    STA $0608,X                 ; CCE9
    STA $0618,X                 ; CCEC
    LDA #$02                    ; CCEF
    STA $0620,X                 ; CCF1
    LDA #$90                    ; CCF4
    STA $0600,X                 ; CCF6
    INX                         ; CCF9
    TXA                         ; CCFA
    CMP #$08                    ; CCFB
    BCC LCCE7                   ; CCFD
    JSR SetLevelSlotCells       ; CCFF
    LDA #$00                    ; CD02
    STA $06EC                   ; CD04
    LDA #$00                    ; CD07
    STA $06EB                   ; CD09
    LDA $06D0                   ; CD0C
    ASL A                       ; CD0F
    TAX                         ; CD10
    LDA LC147,X                 ; CD11
    STA $06D2                   ; CD14
    LDA LC148,X                 ; CD17
    STA $06D3                   ; CD1A
    LDA #$07                    ; CD1D
    STA $06D4                   ; CD1F
    LDA $06D0                   ; CD22
    TAX                         ; CD25
    LDA LC165,X                 ; CD26
    STA $06D5                   ; CD29
    RTS                         ; CD2C
StepPlayerMove:
; every 4th frame ($06D9) moves the player 2 pixels in direction $06D6 (0 up 1 down 2 left 3 right), sprite frame from $C174, counts $06D7 down
    LDA $06D9                   ; CD2D
    CMP #$00                    ; CD30
    BEQ LCD37                   ; CD32
    JMP LCDBF                   ; CD34
LCD37:
    DEC $06D7                   ; CD37
    LDA $06D6                   ; CD3A
    CMP #$00                    ; CD3D
    BNE LCD59                   ; CD3F
    DEC $06D3                   ; CD41
    DEC $06D3                   ; CD44
    LDA $06D7                   ; CD47
    TAX                         ; CD4A
    LDA LC174,X                 ; CD4B
    STA $06D4                   ; CD4E
    LDA #$03                    ; CD51
    STA $06D9                   ; CD53
    JMP LCDC2                   ; CD56
LCD59:
    LDA $06D6                   ; CD59
    CMP #$01                    ; CD5C
    BNE LCD7B                   ; CD5E
    INC $06D3                   ; CD60
    INC $06D3                   ; CD63
    LDA $06D7                   ; CD66
    CLC                         ; CD69
    ADC #$08                    ; CD6A
    TAX                         ; CD6C
    LDA LC174,X                 ; CD6D
    STA $06D4                   ; CD70
    LDA #$03                    ; CD73
    STA $06D9                   ; CD75
    JMP LCDC2                   ; CD78
LCD7B:
    LDA $06D6                   ; CD7B
    CMP #$02                    ; CD7E
    BNE LCD9D                   ; CD80
    DEC $06D2                   ; CD82
    DEC $06D2                   ; CD85
    LDA $06D7                   ; CD88
    CLC                         ; CD8B
    ADC #$10                    ; CD8C
    TAX                         ; CD8E
    LDA LC174,X                 ; CD8F
    STA $06D4                   ; CD92
    LDA #$03                    ; CD95
    STA $06D9                   ; CD97
    JMP LCDC2                   ; CD9A
LCD9D:
    LDA $06D6                   ; CD9D
    CMP #$03                    ; CDA0
    BNE LCDC2                   ; CDA2
    INC $06D2                   ; CDA4
    INC $06D2                   ; CDA7
    LDA $06D7                   ; CDAA
    CLC                         ; CDAD
    ADC #$18                    ; CDAE
    TAX                         ; CDB0
    LDA LC174,X                 ; CDB1
    STA $06D4                   ; CDB4
    LDA #$03                    ; CDB7
    STA $06D9                   ; CDB9
    JMP LCDC2                   ; CDBC
LCDBF:
    DEC $06D9                   ; CDBF
LCDC2:
    RTS                         ; CDC2
AnimateType0DCells:
; while $06E6 is set, every 8 frames redraws the up to 4 cells in $06F0-$06F3 with frame $06EC; after the last frame turns them into type $0E
    LDA $06E6                   ; CDC3
    CMP #$01                    ; CDC6
    BEQ LCDCD                   ; CDC8
    JMP LCE98                   ; CDCA
LCDCD:
    LDA $06EB                   ; CDCD
    CMP #$00                    ; CDD0
    BEQ LCDDA                   ; CDD2
    DEC $06EB                   ; CDD4
    JMP LCE98                   ; CDD7
LCDDA:
    LDA #$08                    ; CDDA
    STA $06EB                   ; CDDC
    LDA $06F9                   ; CDDF
    CMP #$01                    ; CDE2
    BEQ LCDE9                   ; CDE4
    JMP LCDF3                   ; CDE6
LCDE9:
    LDA $06F0                   ; CDE9
    TAX                         ; CDEC
    JSR GetCellScreenAddr       ; CDED
    JSR DrawCellAnimFrame       ; CDF0
LCDF3:
    LDA $06FA                   ; CDF3
    CMP #$01                    ; CDF6
    BEQ LCDFD                   ; CDF8
    JMP LCE07                   ; CDFA
LCDFD:
    LDA $06F1                   ; CDFD
    TAX                         ; CE00
    JSR GetCellScreenAddr       ; CE01
    JSR DrawCellAnimFrame       ; CE04
LCE07:
    LDA $06FB                   ; CE07
    CMP #$01                    ; CE0A
    BEQ LCE11                   ; CE0C
    JMP LCE1B                   ; CE0E
LCE11:
    LDA $06F2                   ; CE11
    TAX                         ; CE14
    JSR GetCellScreenAddr       ; CE15
    JSR DrawCellAnimFrame       ; CE18
LCE1B:
    LDA $06FC                   ; CE1B
    CMP #$01                    ; CE1E
    BEQ LCE25                   ; CE20
    JMP LCE2F                   ; CE22
LCE25:
    LDA $06F3                   ; CE25
    TAX                         ; CE28
    JSR GetCellScreenAddr       ; CE29
    JSR DrawCellAnimFrame       ; CE2C
LCE2F:
    LDA $06EC                   ; CE2F
    CMP #$01                    ; CE32
    BNE LCE95                   ; CE34
    LDA #$00                    ; CE36
    STA $06E6                   ; CE38
    STA $06EC                   ; CE3B
    LDA $06F9                   ; CE3E
    CMP #$01                    ; CE41
    BNE LCE53                   ; CE43
    LDA #$00                    ; CE45
    STA $06F9                   ; CE47
    LDA $06F0                   ; CE4A
    TAX                         ; CE4D
    LDA #$0E                    ; CE4E
    STA EVTType,X               ; CE50
LCE53:
    LDA $06FA                   ; CE53
    CMP #$01                    ; CE56
    BNE LCE68                   ; CE58
    LDA #$00                    ; CE5A
    STA $06FA                   ; CE5C
    LDA $06F1                   ; CE5F
    TAX                         ; CE62
    LDA #$0E                    ; CE63
    STA EVTType,X               ; CE65
LCE68:
    LDA $06FB                   ; CE68
    CMP #$01                    ; CE6B
    BNE LCE7D                   ; CE6D
    LDA #$00                    ; CE6F
    STA $06FB                   ; CE71
    LDA $06F2                   ; CE74
    TAX                         ; CE77
    LDA #$0E                    ; CE78
    STA EVTType,X               ; CE7A
LCE7D:
    LDA $06FC                   ; CE7D
    CMP #$01                    ; CE80
    BNE LCE98                   ; CE82
    LDA #$00                    ; CE84
    STA $06FC                   ; CE86
    LDA $06F3                   ; CE89
    TAX                         ; CE8C
    LDA #$0E                    ; CE8D
    STA EVTType,X               ; CE8F
    JMP LCE98                   ; CE92
LCE95:
    INC $06EC                   ; CE95
LCE98:
    RTS                         ; CE98
DrawCellAnimFrame:
; tile offset from $C10A[$06EC] into $06C4/$06C5, then queues the 2x2 cell block ($A1C8)
    LDA $06EC                   ; CE99
    TAX                         ; CE9C
    LDA LC10A,X                 ; CE9D
    STA $06C4                   ; CEA0
    LDA #$04                    ; CEA3
    STA $06C5                   ; CEA5
    JSR QueueCellBlock          ; CEA8
    RTS                         ; CEAB
CheckType0DNextToPlayer:
; tests the 4 cells around player cell $06D5 for type $0D; marks them $0F, lists them in $06F0-$06F3 and starts the animation ($06E6)
    LDA $06E6                   ; CEAC
    CMP #$00                    ; CEAF
    BEQ LCEB6                   ; CEB1
    JMP LCF77                   ; CEB3
LCEB6:
    LDA $06D5                   ; CEB6
    CMP #$10                    ; CEB9
    BCS LCEC0                   ; CEBB
    JMP LCEE6                   ; CEBD
LCEC0:
    LDA $06D5                   ; CEC0
    SEC                         ; CEC3
    SBC #$10                    ; CEC4
    TAX                         ; CEC6
    LDA EVTType,X               ; CEC7
    CMP #$0D                    ; CECA
    BNE LCEE6                   ; CECC
    LDA #$01                    ; CECE
    STA $06F9                   ; CED0
    LDA #$0F                    ; CED3
    STA EVTType,X               ; CED5
    TXA                         ; CED8
    STA $06F0                   ; CED9
    LDA #$01                    ; CEDC
    STA $06E6                   ; CEDE
    LDA #$00                    ; CEE1
    STA $06EC                   ; CEE3
LCEE6:
    LDA $06D0                   ; CEE6
    TAX                         ; CEE9
    LDA LC138,X                 ; CEEA
    CLC                         ; CEED
    SBC $06D5                   ; CEEE
    CMP #$10                    ; CEF1
    BCC LCF1B                   ; CEF3
    LDA $06D5                   ; CEF5
    CLC                         ; CEF8
    ADC #$10                    ; CEF9
    TAX                         ; CEFB
    LDA EVTType,X               ; CEFC
    CMP #$0D                    ; CEFF
    BNE LCF1B                   ; CF01
    LDA #$01                    ; CF03
    STA $06FA                   ; CF05
    LDA #$0F                    ; CF08
    STA EVTType,X               ; CF0A
    TXA                         ; CF0D
    STA $06F1                   ; CF0E
    LDA #$01                    ; CF11
    STA $06E6                   ; CF13
    LDA #$00                    ; CF16
    STA $06EC                   ; CF18
LCF1B:
    LDA $06D5                   ; CF1B
    AND #$0F                    ; CF1E
    BEQ LCF48                   ; CF20
    LDA $06D5                   ; CF22
    SEC                         ; CF25
    SBC #$01                    ; CF26
    TAX                         ; CF28
    LDA EVTType,X               ; CF29
    CMP #$0D                    ; CF2C
    BNE LCF48                   ; CF2E
    LDA #$01                    ; CF30
    STA $06FB                   ; CF32
    LDA #$0F                    ; CF35
    STA EVTType,X               ; CF37
    TXA                         ; CF3A
    STA $06F2                   ; CF3B
    LDA #$01                    ; CF3E
    STA $06E6                   ; CF40
    LDA #$00                    ; CF43
    STA $06EC                   ; CF45
LCF48:
    LDA $06D5                   ; CF48
    AND #$0F                    ; CF4B
    CMP #$0F                    ; CF4D
    BEQ LCF77                   ; CF4F
    LDA $06D5                   ; CF51
    CLC                         ; CF54
    ADC #$01                    ; CF55
    TAX                         ; CF57
    LDA EVTType,X               ; CF58
    CMP #$0D                    ; CF5B
    BNE LCF77                   ; CF5D
    LDA #$01                    ; CF5F
    STA $06FC                   ; CF61
    LDA #$0F                    ; CF64
    STA EVTType,X               ; CF66
    TXA                         ; CF69
    STA $06F3                   ; CF6A
    LDA #$01                    ; CF6D
    STA $06E6                   ; CF6F
    LDA #$00                    ; CF72
    STA $06EC                   ; CF74
LCF77:
    RTS                         ; CF77
UpdateMovingCell:
; while a pushed cell moves ($06E3), draws its sprite one cell ahead of the player; when the move ends redraws cell $06E5 in the map
    LDA $06E3                   ; CF78
    CMP #$01                    ; CF7B
    BEQ LCF82                   ; CF7D
    JMP LD082                   ; CF7F
LCF82:
    LDA $06D7                   ; CF82
    CMP #$07                    ; CF85
    BCC LCFE5                   ; CF87
    LDA $06F7                   ; CF89
    TAX                         ; CF8C
    JSR SetCellType1            ; CF8D
    LDA $06D2                   ; CF90
    STA $06E0                   ; CF93
    LDA $06D3                   ; CF96
    STA $06E1                   ; CF99
    LDA $06E4                   ; CF9C
    AND #$0F                    ; CF9F
    CMP #$06                    ; CFA1
    BNE LCFE5                   ; CFA3
    LDA $06E4                   ; CFA5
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
    LDA $06E5                   ; CFB6
    STA $0610,X                 ; CFB9
    TXA                         ; CFBC
    STA $0648                   ; CFBD
    JMP LCFE5                   ; CFC0
LCFC3:
    TAX                         ; CFC3
    STA $0648                   ; CFC4
    LDA #$01                    ; CFC7
    STA $0608,X                 ; CFC9
    LDA $06E5                   ; CFCC
    STA $0610,X                 ; CFCF
    LDA $06E4                   ; CFD2
    CLC                         ; CFD5
    ADC #$80                    ; CFD6
    STA $06E4                   ; CFD8
    LDA $06E5                   ; CFDB
    TAX                         ; CFDE
    LDA $06E4                   ; CFDF
    STA EVTType,X               ; CFE2
LCFE5:
    LDA $06D6                   ; CFE5
    CMP #$00                    ; CFE8
    BNE LCFF8                   ; CFEA
    LDA $06D3                   ; CFEC
    SEC                         ; CFEF
    SBC #$10                    ; CFF0
    STA $06E1                   ; CFF2
    JMP LD02E                   ; CFF5
LCFF8:
    LDA $06D6                   ; CFF8
    CMP #$01                    ; CFFB
    BNE LD00B                   ; CFFD
    LDA $06D3                   ; CFFF
    CLC                         ; D002
    ADC #$10                    ; D003
    STA $06E1                   ; D005
    JMP LD02E                   ; D008
LD00B:
    LDA $06D6                   ; D00B
    CMP #$02                    ; D00E
    BNE LD01E                   ; D010
    LDA $06D2                   ; D012
    SEC                         ; D015
    SBC #$10                    ; D016
    STA $06E0                   ; D018
    JMP LD02E                   ; D01B
LD01E:
    LDA $06D6                   ; D01E
    CMP #$03                    ; D021
    BNE LD02E                   ; D023
    LDA $06D2                   ; D025
    CLC                         ; D028
    ADC #$10                    ; D029
    STA $06E0                   ; D02B
LD02E:
    LDA $06D7                   ; D02E
    CMP #$00                    ; D031
    BEQ LD05A                   ; D033
    LDA $06E4                   ; D035
    AND #$0F                    ; D038
    CMP #$06                    ; D03A
    BNE LD054                   ; D03C
    LDA $06D7                   ; D03E
    AND #$01                    ; D041
    CMP #$01                    ; D043
    BNE LD04F                   ; D045
    LDA #$2B                    ; D047
    STA $06E2                   ; D049
    JMP LD054                   ; D04C
LD04F:
    LDA #$2C                    ; D04F
    STA $06E2                   ; D051
LD054:
    JSR DrawMovingCellSprite    ; D054
    JMP LD082                   ; D057
LD05A:
    LDA $06E4                   ; D05A
    AND #$0F                    ; D05D
    CMP #$06                    ; D05F
    BNE LD066                   ; D061
    JMP LD07D                   ; D063
LD066:
    LDA $06E5                   ; D066
    TAX                         ; D069
    JSR GetCellTileOffset       ; D06A
    JSR GetCellScreenAddr       ; D06D
    JSR QueueCellBlock          ; D070
    LDA $06E4                   ; D073
    CMP #$07                    ; D076
    BNE LD07D                   ; D078
    JSR ClearAdjacentType7Pair  ; D07A
LD07D:
    LDA #$00                    ; D07D
    STA $06E3                   ; D07F
LD082:
    RTS                         ; D082
DrawMovingCellSprite:
; DrawSpriteAt with sprite $06E2 at $06E0/$06E1
    LDA $06E2                   ; D083
    LDX $06E0                   ; D086
    LDY $06E1                   ; D089
    JSR DrawSpriteAt            ; D08C
    RTS                         ; D08F
AllocCellAnimSlot:
; first clear bit 0-2 of $06F6 -> set it, slot number in $0649 (3 if all taken)
    LDA $06F6                   ; D090
    AND #$01                    ; D093
    BEQ LD0B6                   ; D095
    LDA $06F6                   ; D097
    AND #$02                    ; D09A
    BEQ LD0C1                   ; D09C
    LDA $06F6                   ; D09E
    AND #$04                    ; D0A1
    BEQ LD0D2                   ; D0A3
    LDA $06F6                   ; D0A5
    CLC                         ; D0A8
    ADC #$08                    ; D0A9
    STA $06F6                   ; D0AB
    LDA #$03                    ; D0AE
    STA $0649                   ; D0B0
    JMP LD0E3                   ; D0B3
LD0B6:
    INC $06F6                   ; D0B6
    LDA #$00                    ; D0B9
    STA $0649                   ; D0BB
    JMP LD0E3                   ; D0BE
LD0C1:
    LDA $06F6                   ; D0C1
    CLC                         ; D0C4
    ADC #$02                    ; D0C5
    STA $06F6                   ; D0C7
    LDA #$01                    ; D0CA
    STA $0649                   ; D0CC
    JMP LD0E3                   ; D0CF
LD0D2:
    LDA $06F6                   ; D0D2
    CLC                         ; D0D5
    ADC #$04                    ; D0D6
    STA $06F6                   ; D0D8
    LDA #$02                    ; D0DB
    STA $0649                   ; D0DD
    JMP LD0E3                   ; D0E0
LD0E3:
    RTS                         ; D0E3
FindType0BNextToType0E:
; scans the level's cells for type $0B with a type $0E neighbour; allocates a slot and records the direction and both cells ($0628-$063B), marks both $0F
    LDA #$00                    ; D0E4
    STA $064F                   ; D0E6
LD0E9:
    LDA $064F                   ; D0E9
    TAX                         ; D0EC
    LDA EVTType,X               ; D0ED
    CMP #$0B                    ; D0F0
    BEQ LD102                   ; D0F2
    INC $064F                   ; D0F4
    LDA $064F                   ; D0F7
    CMP $06D8                   ; D0FA
    BCC LD0E9                   ; D0FD
    JMP LD1FB                   ; D0FF
LD102:
    TXA                         ; D102
    STA $064A                   ; D103
    LDA $064A                   ; D106
    CMP #$10                    ; D109
    BCS LD110                   ; D10B
    JMP LD137                   ; D10D
LD110:
    LDA $064A                   ; D110
    SEC                         ; D113
    SBC #$10                    ; D114
    TAX                         ; D116
    LDA EVTType,X               ; D117
    CMP #$0E                    ; D11A
    BNE LD137                   ; D11C
    TXA                         ; D11E
    STA $06C9                   ; D11F
    JSR AllocCellAnimSlot       ; D122
    LDA $0649                   ; D125
    TAX                         ; D128
    LDA #$00                    ; D129
    STA $0628,X                 ; D12B
    LDA $06C9                   ; D12E
    STA $0630,X                 ; D131
    JMP LD1D6                   ; D134
LD137:
    LDA $06D0                   ; D137
    TAX                         ; D13A
    LDA LC138,X                 ; D13B
    CLC                         ; D13E
    SBC $064A                   ; D13F
    CMP #$10                    ; D142
    BCC LD16D                   ; D144
    LDA $064A                   ; D146
    CLC                         ; D149
    ADC #$10                    ; D14A
    TAX                         ; D14C
    LDA EVTType,X               ; D14D
    CMP #$0E                    ; D150
    BNE LD16D                   ; D152
    TXA                         ; D154
    STA $06C9                   ; D155
    JSR AllocCellAnimSlot       ; D158
    LDA $0649                   ; D15B
    TAX                         ; D15E
    LDA #$01                    ; D15F
    STA $0628,X                 ; D161
    LDA $064A                   ; D164
    STA $0630,X                 ; D167
    JMP LD1D6                   ; D16A
LD16D:
    LDA $064A                   ; D16D
    AND #$0F                    ; D170
    BEQ LD19B                   ; D172
    LDA $064A                   ; D174
    SEC                         ; D177
    SBC #$01                    ; D178
    TAX                         ; D17A
    LDA EVTType,X               ; D17B
    CMP #$0E                    ; D17E
    BNE LD19B                   ; D180
    TXA                         ; D182
    STA $06C9                   ; D183
    JSR AllocCellAnimSlot       ; D186
    LDA $0649                   ; D189
    TAX                         ; D18C
    LDA #$02                    ; D18D
    STA $0628,X                 ; D18F
    LDA $06C9                   ; D192
    STA $0630,X                 ; D195
    JMP LD1D6                   ; D198
LD19B:
    LDA $064A                   ; D19B
    AND #$0F                    ; D19E
    CMP #$0F                    ; D1A0
    BEQ LD1B2                   ; D1A2
    LDA $064A                   ; D1A4
    CLC                         ; D1A7
    ADC #$01                    ; D1A8
    TAX                         ; D1AA
    LDA EVTType,X               ; D1AB
    CMP #$0E                    ; D1AE
    BEQ LD1C0                   ; D1B0
LD1B2:
    INC $064F                   ; D1B2
    LDA $064F                   ; D1B5
    CMP $06D8                   ; D1B8
    BCS LD1FB                   ; D1BB
    JMP LD0E9                   ; D1BD
LD1C0:
    TXA                         ; D1C0
    STA $06C9                   ; D1C1
    JSR AllocCellAnimSlot       ; D1C4
    LDA $0649                   ; D1C7
    TAX                         ; D1CA
    LDA #$03                    ; D1CB
    STA $0628,X                 ; D1CD
    LDA $064A                   ; D1D0
    STA $0630,X                 ; D1D3
LD1D6:
    LDA $064A                   ; D1D6
    STA $062C,X                 ; D1D9
    TAX                         ; D1DC
    LDA #$0F                    ; D1DD
    STA EVTType,X               ; D1DF
    LDA $0649                   ; D1E2
    TAX                         ; D1E5
    LDA $06C9                   ; D1E6
    STA $0638,X                 ; D1E9
    TAX                         ; D1EC
    LDA #$0F                    ; D1ED
    STA EVTType,X               ; D1EF
    LDA $0649                   ; D1F2
    TAX                         ; D1F5
    LDA #$00                    ; D1F6
    STA $0634,X                 ; D1F8
LD1FB:
    RTS                         ; D1FB
UpdateCellAnimSlots:
; every 12 frames steps each slot in $06F6: queues stage blocks between the two cells ($A001); at step $27 frees the slot and sets the cell back to type $0D
    LDA $06FF                   ; D1FC
    CMP #$00                    ; D1FF
    BEQ LD209                   ; D201
    DEC $06FF                   ; D203
    JMP LD2E0                   ; D206
LD209:
    LDA #$0C                    ; D209
    STA $06FF                   ; D20B
    LDA #$00                    ; D20E
    STA $06C9                   ; D210
    LDA $06F6                   ; D213
    STA $064B                   ; D216
LD219:
    LDA $06C9                   ; D219
    CMP #$04                    ; D21C
    BCC LD223                   ; D21E
    JMP LD2E0                   ; D220
LD223:
    LDA $064B                   ; D223
    AND #$01                    ; D226
    BNE LD237                   ; D228
LD22A:
    LDA $064B                   ; D22A
    LSR A                       ; D22D
    STA $064B                   ; D22E
    INC $06C9                   ; D231
    JMP LD219                   ; D234
LD237:
    LDA $06C9                   ; D237
    TAX                         ; D23A
    LDA $0634,X                 ; D23B
    CMP #$02                    ; D23E
    BCC LD245                   ; D240
    JMP LD2A4                   ; D242
LD245:
    LDA #$17                    ; D245
    STA $05CD                   ; D247
    LDA $0628,X                 ; D24A
    ASL A                       ; D24D
    CLC                         ; D24E
    ADC $0634,X                 ; D24F
    TAX                         ; D252
    LDA LC10E,X                 ; D253
    STA $06E9                   ; D256
    LDA $06C9                   ; D259
    TAX                         ; D25C
    LDA $0628,X                 ; D25D
    CMP #$01                    ; D260
    BEQ LD269                   ; D262
    LDA #$05                    ; D264
    JMP LD26B                   ; D266
LD269:
    LDA #$04                    ; D269
LD26B:
    STA $06EA                   ; D26B
    LDA $0630,X                 ; D26E
    TAX                         ; D271
    JSR GetCellScreenAddr       ; D272
    LDA $06C9                   ; D275
    TAX                         ; D278
    LDA $0628,X                 ; D279
    CMP #$02                    ; D27C
    BCC LD28D                   ; D27E
    LDA #$04                    ; D280
    STA $06ED                   ; D282
    LDA #$02                    ; D285
    STA $06EE                   ; D287
    JMP LD297                   ; D28A
LD28D:
    LDA #$02                    ; D28D
    STA $06ED                   ; D28F
    LDA #$04                    ; D292
    STA $06EE                   ; D294
LD297:
    JSR QueueStageBlockPair     ; D297
    LDA $06C9                   ; D29A
    TAX                         ; D29D
    INC $0634,X                 ; D29E
    JMP LD22A                   ; D2A1
LD2A4:
    LDA $0634,X                 ; D2A4
    CMP #$02                    ; D2A7
    BNE LD2B5                   ; D2A9
    LDA $062C,X                 ; D2AB
    TAX                         ; D2AE
    JSR SetCellType1            ; D2AF
    JMP LD2D3                   ; D2B2
LD2B5:
    LDA $0634,X                 ; D2B5
    CMP #$27                    ; D2B8
    BCC LD2D3                   ; D2BA
    LDA #$00                    ; D2BC
    STA $0634,X                 ; D2BE
    LDA LC116,X                 ; D2C1
    AND $06F6                   ; D2C4
    STA $06F6                   ; D2C7
    LDA $0638,X                 ; D2CA
    TAX                         ; D2CD
    LDA #$0D                    ; D2CE
    STA EVTType,X               ; D2D0
LD2D3:
    JSR DrawCellAnimSlotEnd     ; D2D3
    LDA $06C9                   ; D2D6
    TAX                         ; D2D9
    INC $0634,X                 ; D2DA
    JMP LD22A                   ; D2DD
LD2E0:
    RTS                         ; D2E0
DrawCellAnimSlotEnd:
; queues the 2x2 stage block of slot $06C9's second cell with an alternating tile offset
    LDA #$04                    ; D2E1
    STA $06EA                   ; D2E3
    LDA #$02                    ; D2E6
    STA $06ED                   ; D2E8
    LDA #$02                    ; D2EB
    STA $06EE                   ; D2ED
    LDA $06C9                   ; D2F0
    TAX                         ; D2F3
    LDA $0638,X                 ; D2F4
    TAX                         ; D2F7
    JSR GetCellScreenAddr       ; D2F8
    LDA $06C9                   ; D2FB
    TAX                         ; D2FE
; data region $05D2FF-$05D316 (code): code that decoded code at $D2FE (bank 02E) branches, falls or calls into; not decoded by disasm.py
    .byte $BD,$34,$06,$29,$01,$F0,$08,$A9,$54,$8D,$E9,$06,$4C,$13,$D3,$A9
    .byte $50,$8D,$E9,$06,$20,$01,$A0,$60
ClearAdjacentType7Pair:
; after a pushed type-7 cell lands at $06E5: for each neighbour (up, down within the level's cell count, left, right) that is also type 7, both cells become type 1 (SetCellType1) and sound $14 ($05CD)
    LDA $06E5                   ; D317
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
    LDA $06E5                   ; D32F
    TAX                         ; D332
    JSR SetCellType1            ; D333
    LDA #$14                    ; D336
    STA $05CD                   ; D338
LD33B:
    LDA $06D0                   ; D33B
    TAX                         ; D33E
    LDA LC138,X                 ; D33F
    CLC                         ; D342
    SBC $06E5                   ; D343
    CMP #$10                    ; D346
    BCC LD367                   ; D348
    LDA $06E5                   ; D34A
    CLC                         ; D34D
    ADC #$10                    ; D34E
    TAX                         ; D350
    LDA EVTType,X               ; D351
    CMP #$07                    ; D354
    BNE LD367                   ; D356
    JSR SetCellType1            ; D358
    LDA $06E5                   ; D35B
    TAX                         ; D35E
    JSR SetCellType1            ; D35F
    LDA #$14                    ; D362
    STA $05CD                   ; D364
LD367:
    LDA $06E5                   ; D367
    AND #$0F                    ; D36A
    BEQ LD38B                   ; D36C
    LDA $06E5                   ; D36E
    SEC                         ; D371
    SBC #$01                    ; D372
    TAX                         ; D374
    LDA EVTType,X               ; D375
    CMP #$07                    ; D378
    BNE LD38B                   ; D37A
    JSR SetCellType1            ; D37C
    LDA $06E5                   ; D37F
    TAX                         ; D382
    JSR SetCellType1            ; D383
    LDA #$14                    ; D386
    STA $05CD                   ; D388
LD38B:
    LDA $06E5                   ; D38B
    AND #$0F                    ; D38E
    CMP #$0F                    ; D390
    BEQ LD3B1                   ; D392
    LDA $06E5                   ; D394
    CLC                         ; D397
    ADC #$01                    ; D398
    TAX                         ; D39A
    LDA EVTType,X               ; D39B
    CMP #$07                    ; D39E
    BNE LD3B1                   ; D3A0
    JSR SetCellType1            ; D3A2
    LDA $06E5                   ; D3A5
    TAX                         ; D3A8
    JSR SetCellType1            ; D3A9
    LDA #$14                    ; D3AC
    STA $05CD                   ; D3AE
LD3B1:
    RTS                         ; D3B1
UpdatePlayer:
; finishes a move in progress (StepPlayerMove, UpdateMovingCell); else checks the neighbours and reads PadHeld Up/Down/Left/Right into frame $06D4 and direction $06D6 and tries the cell ahead (TryEnterCell)
    LDA $06E7                   ; D3B2
    CMP #$00                    ; D3B5
    BEQ LD3BC                   ; D3B7
    JMP LD470                   ; D3B9
LD3BC:
    LDA $06D7                   ; D3BC
    BEQ LD3CA                   ; D3BF
    JSR StepPlayerMove          ; D3C1
    JSR UpdateMovingCell        ; D3C4
    JMP LD470                   ; D3C7
LD3CA:
    JSR CheckType0ENextToPlayer ; D3CA
    LDA $06E7                   ; D3CD
    CMP #$01                    ; D3D0
    BEQ LD3DA                   ; D3D2
    JSR CheckType0DNextToPlayer ; D3D4
    JSR FindType0BNextToType0E  ; D3D7
LD3DA:
    LDA PadHeld                 ; D3DA
    AND #$08                    ; D3DC
    BEQ LD400                   ; D3DE
    LDA #$01                    ; D3E0
    STA $06D4                   ; D3E2
    LDA #$00                    ; D3E5
    STA $06D6                   ; D3E7
    LDA $06D5                   ; D3EA
    CMP #$10                    ; D3ED
    BCS LD3F4                   ; D3EF
    JMP LD470                   ; D3F1
LD3F4:
    LDA $06D5                   ; D3F4
    SEC                         ; D3F7
    SBC #$10                    ; D3F8
    JSR TryEnterCell            ; D3FA
    JMP LD470                   ; D3FD
LD400:
    LDA PadHeld                 ; D400
    AND #$04                    ; D402
    BEQ LD42B                   ; D404
    LDA #$04                    ; D406
    STA $06D4                   ; D408
    LDA #$01                    ; D40B
    STA $06D6                   ; D40D
    LDA $06D0                   ; D410
    TAX                         ; D413
    LDA LC138,X                 ; D414
    CLC                         ; D417
    SBC $06D5                   ; D418
    CMP #$10                    ; D41B
    BCC LD470                   ; D41D
    LDA $06D5                   ; D41F
    CLC                         ; D422
    ADC #$10                    ; D423
    JSR TryEnterCell            ; D425
    JMP LD470                   ; D428
LD42B:
    LDA PadHeld                 ; D42B
    AND #$02                    ; D42D
    BEQ LD44E                   ; D42F
    LDA #$07                    ; D431
    STA $06D4                   ; D433
    LDA #$02                    ; D436
    STA $06D6                   ; D438
    LDA $06D5                   ; D43B
    AND #$0F                    ; D43E
    BEQ LD470                   ; D440
    LDA $06D5                   ; D442
    SEC                         ; D445
    SBC #$01                    ; D446
    JSR TryEnterCell            ; D448
    JMP LD470                   ; D44B
LD44E:
    LDA PadHeld                 ; D44E
    AND #$01                    ; D450
    BEQ LD470                   ; D452
    LDA #$0A                    ; D454
    STA $06D4                   ; D456
    LDA #$03                    ; D459
    STA $06D6                   ; D45B
    LDA $06D5                   ; D45E
    AND #$0F                    ; D461
    CMP #$0F                    ; D463
    BCS LD470                   ; D465
    LDA $06D5                   ; D467
    CLC                         ; D46A
    ADC #$01                    ; D46B
    JSR TryEnterCell            ; D46D
LD470:
    RTS                         ; D470
UpdatePlayerHitTimer:
; once $064D is non-zero counts it to $39, then sets $06D1=2 (life lost)
    LDA $064D                   ; D471
    CMP #$00                    ; D474
    BEQ LD48C                   ; D476
    INC $064D                   ; D478
    LDA $064D                   ; D47B
    CMP #$39                    ; D47E
    BCC LD48C                   ; D480
    LDA #$02                    ; D482
    STA $06D1                   ; D484
    LDA #$00                    ; D487
    STA $064D                   ; D489
LD48C:
    RTS                         ; D48C
HitCellByBlast:
; X = cell: starts $064D if it is the player's cell; types 2,3,4,B,D,E,F are cleared to type 1 ($A047); an unarmed type x6 arms timed slot x ($0608) and sets bit 7
    TXA                         ; D48D
    CMP $06D5                   ; D48E
    BNE LD49D                   ; D491
    LDA $06D7                   ; D493
    CMP #$02                    ; D496
    BCS LD49D                   ; D498
    INC $064D                   ; D49A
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
    STA $0641                   ; D4D0
    LDA EVTType,X               ; D4D3
    LSR A                       ; D4D6
    LSR A                       ; D4D7
    LSR A                       ; D4D8
    LSR A                       ; D4D9
    TAX                         ; D4DA
    LDA #$01                    ; D4DB
    STA $0608,X                 ; D4DD
    LDA $0641                   ; D4E0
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
    STA $05CD                   ; D4F6
    LDA $0645                   ; D4F9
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
    LDA $06D0                   ; D50B
    TAX                         ; D50E
    LDA LC138,X                 ; D50F
    CLC                         ; D512
    SBC $0645                   ; D513
    CMP #$10                    ; D516
    BCC LD524                   ; D518
    LDA $0645                   ; D51A
    CLC                         ; D51D
    ADC #$10                    ; D51E
    TAX                         ; D520
    JSR HitCellByBlast          ; D521
LD524:
    LDA $0645                   ; D524
    AND #$0F                    ; D527
    BEQ LD535                   ; D529
    LDA $0645                   ; D52B
    SEC                         ; D52E
    SBC #$01                    ; D52F
    TAX                         ; D531
    JSR HitCellByBlast          ; D532
LD535:
    LDA $0645                   ; D535
    AND #$0F                    ; D538
    CMP #$0F                    ; D53A
    BEQ LD548                   ; D53C
    LDA $0645                   ; D53E
    CLC                         ; D541
    ADC #$01                    ; D542
    TAX                         ; D544
    JSR HitCellByBlast          ; D545
LD548:
    RTS                         ; D548
UpdateCellTimers:
; every 3rd frame counts down $0600,X of each armed slot; at 0 sets its cell $0610,X to type 1 and calls BlastAroundCell
    LDA $0646                   ; D549
    CMP #$00                    ; D54C
    BEQ LD556                   ; D54E
    DEC $0646                   ; D550
    JMP LD5DB                   ; D553
LD556:
    LDA #$02                    ; D556
    STA $0646                   ; D558
    LDA #$00                    ; D55B
    STA $0644                   ; D55D
LD560:
    LDA $0644                   ; D560
    TAX                         ; D563
    LDA $0618,X                 ; D564
    CMP #$01                    ; D567
    BNE LD59F                   ; D569
    LDA $0620,X                 ; D56B
    CMP #$06                    ; D56E
    BCC LD57F                   ; D570
    LDA #$00                    ; D572
    STA $0618,X                 ; D574
    LDA #$02                    ; D577
    STA $0620,X                 ; D579
    JMP LD5CD                   ; D57C
LD57F:
    TAX                         ; D57F
    LDA LC100,X                 ; D580
    STA $06C4                   ; D583
    LDA #$04                    ; D586
    STA $06C5                   ; D588
    LDA $0644                   ; D58B
    TAX                         ; D58E
    INC $0620,X                 ; D58F
    LDA $0610,X                 ; D592
    TAX                         ; D595
    JSR GetCellScreenAddr       ; D596
    JSR QueueCellBlock          ; D599
    JMP LD5CD                   ; D59C
LD59F:
    LDA $0608,X                 ; D59F
    CMP #$01                    ; D5A2
    BEQ LD5A9                   ; D5A4
    JMP LD5CD                   ; D5A6
LD5A9:
    DEC $0600,X                 ; D5A9
    LDA $0600,X                 ; D5AC
    CMP #$01                    ; D5AF
    BCS LD5CD                   ; D5B1
    LDA #$01                    ; D5B3
    STA $0618,X                 ; D5B5
    LDA #$00                    ; D5B8
    STA $0608,X                 ; D5BA
    LDA $0610,X                 ; D5BD
    TAX                         ; D5C0
    LDA #$01                    ; D5C1
    STA EVTType,X               ; D5C3
    TXA                         ; D5C6
    STA $0645                   ; D5C7
    JSR BlastAroundCell         ; D5CA
LD5CD:
    INC $0644                   ; D5CD
    LDA $0644                   ; D5D0
    CMP $0642                   ; D5D3
    BCS LD5DB                   ; D5D6
    JMP LD560                   ; D5D8
LD5DB:
    RTS                         ; D5DB
FlashArmedCells:
; every other frame redraws the cells of armed slots with alternating tiles from $C100
    LDA $0643                   ; D5DC
    CMP #$00                    ; D5DF
    BEQ LD5E9                   ; D5E1
    DEC $0643                   ; D5E3
    JMP LD656                   ; D5E6
LD5E9:
    LDA #$01                    ; D5E9
    STA $0643                   ; D5EB
    LDA #$00                    ; D5EE
    STA $0644                   ; D5F0
    INC $0647                   ; D5F3
LD5F6:
    LDA $0644                   ; D5F6
    TAX                         ; D5F9
    LDA $0608,X                 ; D5FA
    CMP #$01                    ; D5FD
    BNE LD648                   ; D5FF
    LDA $0648                   ; D601
    CMP $0644                   ; D604
    BNE LD615                   ; D607
    LDA $06D7                   ; D609
    CMP #$01                    ; D60C
    BNE LD648                   ; D60E
    LDA #$FF                    ; D610
    STA $0648                   ; D612
LD615:
    LDA $0647                   ; D615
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
    LDA $0610,X                 ; D62C
    TAX                         ; D62F
    JSR GetCellScreenAddr       ; D630
    LDA #$04                    ; D633
    STA $06C5                   ; D635
    LDA $0647                   ; D638
    AND #$02                    ; D63B
    LSR A                       ; D63D
    TAX                         ; D63E
    LDA LC100,X                 ; D63F
    STA $06C4                   ; D642
    JSR QueueCellBlock          ; D645
LD648:
    INC $0644                   ; D648
    LDA $0644                   ; D64B
    CMP $0642                   ; D64E
    BCS LD656                   ; D651
    JMP LD5F6                   ; D653
LD656:
    RTS                         ; D656
SetLevelSlotCells:
; cell numbers of the timed slots $0610-$0617 for levels 5, 8 and 14
    LDA $06D0                   ; D657
    CMP #$05                    ; D65A
    BEQ LD673                   ; D65C
    CMP #$08                    ; D65E
    BEQ LD69E                   ; D660
    CMP #$0E                    ; D662
    BNE LD6BC                   ; D664
    LDA #$66                    ; D666
    STA $0610                   ; D668
    LDA #$86                    ; D66B
    STA $0611                   ; D66D
    JMP LD6BC                   ; D670
LD673:
    LDA #$19                    ; D673
    STA $0610                   ; D675
    LDA #$1B                    ; D678
    STA $0611                   ; D67A
    LDA #$2A                    ; D67D
    STA $0612                   ; D67F
    LDA #$39                    ; D682
    STA $0613                   ; D684
    LDA #$3B                    ; D687
    STA $0614                   ; D689
    LDA #$4A                    ; D68C
    STA $0615                   ; D68E
    LDA #$59                    ; D691
    STA $0616                   ; D693
    LDA #$5B                    ; D696
    STA $0617                   ; D698
    JMP LD6BC                   ; D69B
LD69E:
    LDA #$09                    ; D69E
    STA $0610                   ; D6A0
    LDA #$38                    ; D6A3
    STA $0611                   ; D6A5
    LDA #$39                    ; D6A8
    STA $0612                   ; D6AA
    LDA #$3A                    ; D6AD
    STA $0613                   ; D6AF
    LDA #$3B                    ; D6B2
    STA $0614                   ; D6B4
    LDA #$53                    ; D6B7
    STA $0615                   ; D6B9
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
    STA $06D7                   ; D6E9
    TXA                         ; D6EC
    STA $06D5                   ; D6ED
    RTS                         ; D6F0
ObjType2_2:
    TXA                         ; D6F1
    STA $06D5                   ; D6F2
    LDA #$08                    ; D6F5
    STA $06D7                   ; D6F7
    LDA $06DA                   ; D6FA
    CLC                         ; D6FD
    ADC #$0A                    ; D6FE
    STA $06DA                   ; D700
    JSR SetCellType1            ; D703
    LDA #$11                    ; D706
    STA $05CD                   ; D708
    RTS                         ; D70B
ObjType3_2:
    TXA                         ; D70C
    STA $06D5                   ; D70D
    LDA #$08                    ; D710
    STA $06D7                   ; D712
    JSR SetCellType1            ; D715
    LDA #$01                    ; D718
    STA $06D1                   ; D71A
    RTS                         ; D71D
ObjType4_2:
    TXA                         ; D71E
    STA $06D5                   ; D71F
    LDA #$08                    ; D722
    STA $06D7                   ; D724
    JSR SetCellType1            ; D727
    LDA #$02                    ; D72A
    STA $06D1                   ; D72C
    RTS                         ; D72F
ObjType5_2:
    RTS                         ; D730
ObjType8_2:
    TXA                         ; D731
    STA $06D5                   ; D732
    LDA #$08                    ; D735
    STA $06D7                   ; D737
    INC $06DE                   ; D73A
    LDA #$11                    ; D73D
    STA $05CD                   ; D73F
    JSR SetCellType1            ; D742
    RTS                         ; D745
ObjType9_2:
    LDA $06DF                   ; D746
    CMP #$01                    ; D749
    BEQ LD763                   ; D74B
    TXA                         ; D74D
    STA $06D5                   ; D74E
    LDA #$08                    ; D751
    STA $06D7                   ; D753
    LDA #$01                    ; D756
    STA $06DF                   ; D758
    LDA #$11                    ; D75B
    STA $05CD                   ; D75D
    JSR SetCellType1            ; D760
LD763:
    RTS                         ; D763
ObjTypeA_2:
    LDA $06DF                   ; D764
    CMP #$01                    ; D767
    BCC LD781                   ; D769
    LDA #$08                    ; D76B
    STA $06D7                   ; D76D
    LDA #$00                    ; D770
    STA $06DF                   ; D772
    TXA                         ; D775
    STA $06D5                   ; D776
    JSR SetCellType1            ; D779
    LDA #$13                    ; D77C
    STA $05CD                   ; D77E
LD781:
    RTS                         ; D781
ObjType6_7_B_C:
    LDA EVTType,X               ; D782
    STA $06E4                   ; D785
    JSR TryPushCell             ; D788
    LDA $06E3                   ; D78B
    CMP #$01                    ; D78E
    BNE LD7A3                   ; D790
    LDA #$08                    ; D792
    STA $06D7                   ; D794
    TXA                         ; D797
    STA $06D5                   ; D798
    STA $06F7                   ; D79B
    LDA #$12                    ; D79E
    STA $05CD                   ; D7A0
LD7A3:
    RTS                         ; D7A3
SetPushedCellSprite:
; sprite number $06E2 for pushed cell type $06E4 (7, $0B, $0C)
    LDA $06E4                   ; D7A4
    CMP #$07                    ; D7A7
    BNE LD7B3                   ; D7A9
    LDA #$2E                    ; D7AB
    STA $06E2                   ; D7AD
    JMP LD7C8                   ; D7B0
LD7B3:
    CMP #$0B                    ; D7B3
    BNE LD7BF                   ; D7B5
    LDA #$2D                    ; D7B7
    STA $06E2                   ; D7B9
    JMP LD7C8                   ; D7BC
LD7BF:
    CMP #$0C                    ; D7BF
    BNE LD7C8                   ; D7C1
    LDA #$2A                    ; D7C3
    STA $06E2                   ; D7C5
LD7C8:
    RTS                         ; D7C8
TryPushCell:
; moves cell type $06E4 one cell further in direction $06D6 if that cell is type 1; sets $06E3 and $06E5
    TXA                         ; D7C9
    STA $06C8                   ; D7CA
    LDA $06D6                   ; D7CD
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
    LDA $06E4                   ; D7E7
    STA EVTType,X               ; D7EA
    TXA                         ; D7ED
    STA $06E5                   ; D7EE
    LDA #$01                    ; D7F1
    STA $06E3                   ; D7F3
    JSR SetPushedCellSprite     ; D7F6
LD7F9:
    LDA $06D6                   ; D7F9
    CMP #$01                    ; D7FC
    BNE LD82F                   ; D7FE
    LDA $06D0                   ; D800
    TAX                         ; D803
    LDA LC138,X                 ; D804
    CLC                         ; D807
    SBC $06C8                   ; D808
    CMP #$10                    ; D80B
    .byte $90
; data region $05D80E-$05D82E (code): code that decoded code at $D80B (bank 02E) branches, falls or calls into; not decoded by disasm.py
    .byte $20,$AD,$C8,$06,$18,$69,$10,$AA,$BD,$00,$08,$C9,$01,$D0,$12,$AD
    .byte $E4,$06,$9D,$00,$08,$8A,$8D,$E5,$06,$A9,$01,$8D,$E3,$06,$20,$A4
    .byte $D7
LD82F:
    LDA $06D6                   ; D82F
    CMP #$02                    ; D832
    BNE LD85B                   ; D834
    LDA $06C8                   ; D836
    AND #$0F                    ; D839
    BEQ LD85B                   ; D83B
    LDA $06C8                   ; D83D
    TAX                         ; D840
    DEX                         ; D841
    LDA EVTType,X               ; D842
    CMP #$01                    ; D845
    BNE LD85B                   ; D847
    LDA $06E4                   ; D849
    STA EVTType,X               ; D84C
    TXA                         ; D84F
    STA $06E5                   ; D850
    LDA #$01                    ; D853
    STA $06E3                   ; D855
    JSR SetPushedCellSprite     ; D858
LD85B:
    LDA $06D6                   ; D85B
    CMP #$03                    ; D85E
    BNE LD889                   ; D860
    LDA $06C8                   ; D862
    AND #$0F                    ; D865
    CMP #$0F                    ; D867
    BEQ LD889                   ; D869
    LDA $06C8                   ; D86B
    TAX                         ; D86E
    INX                         ; D86F
    LDA EVTType,X               ; D870
    CMP #$01                    ; D873
    BNE LD889                   ; D875
    LDA $06E4                   ; D877
    STA EVTType,X               ; D87A
    TXA                         ; D87D
    STA $06E5                   ; D87E
    LDA #$01                    ; D881
    STA $06E3                   ; D883
    JSR SetPushedCellSprite     ; D886
LD889:
    LDA $06C8                   ; D889
    TAX                         ; D88C
    RTS                         ; D88D
CheckType0ENextToPlayer:
; if a neighbour of the player's cell is type $0E, records its direction/cell in $0628/$0630 and sets $06E7
    LDA $06D5                   ; D88E
    CMP #$10                    ; D891
    BCS LD898                   ; D893
    JMP LD8B7                   ; D895
LD898:
    LDA $06D5                   ; D898
    SEC                         ; D89B
    SBC #$10                    ; D89C
    TAX                         ; D89E
    LDA EVTType,X               ; D89F
    CMP #$0E                    ; D8A2
    BNE LD8B7                   ; D8A4
    LDA #$00                    ; D8A6
    STA $0628                   ; D8A8
    TXA                         ; D8AB
    STA $0630                   ; D8AC
    LDA #$01                    ; D8AF
    STA $06E7                   ; D8B1
    JMP LD934                   ; D8B4
LD8B7:
    LDA $06D0                   ; D8B7
    TAX                         ; D8BA
    LDA LC138,X                 ; D8BB
    CLC                         ; D8BE
    SBC $06D5                   ; D8BF
    CMP #$10                    ; D8C2
    BCC LD8E7                   ; D8C4
    LDA $06D5                   ; D8C6
    CLC                         ; D8C9
    ADC #$10                    ; D8CA
    TAX                         ; D8CC
    LDA EVTType,X               ; D8CD
    CMP #$0E                    ; D8D0
    BNE LD8E7                   ; D8D2
    LDA #$01                    ; D8D4
    STA $0628                   ; D8D6
    LDA $06D5                   ; D8D9
    STA $0630                   ; D8DC
    LDA #$01                    ; D8DF
    STA $06E7                   ; D8E1
    JMP LD934                   ; D8E4
LD8E7:
    LDA $06D5                   ; D8E7
    AND #$0F                    ; D8EA
    BEQ LD90D                   ; D8EC
    LDA $06D5                   ; D8EE
    SEC                         ; D8F1
    SBC #$01                    ; D8F2
    TAX                         ; D8F4
    LDA EVTType,X               ; D8F5
    CMP #$0E                    ; D8F8
    BNE LD90D                   ; D8FA
    LDA #$02                    ; D8FC
    STA $0628                   ; D8FE
    TXA                         ; D901
    STA $0630                   ; D902
    LDA #$01                    ; D905
    STA $06E7                   ; D907
    JMP LD934                   ; D90A
LD90D:
    LDA $06D5                   ; D90D
    AND #$0F                    ; D910
    CMP #$0F                    ; D912
    BEQ LD934                   ; D914
    LDA $06D5                   ; D916
    CLC                         ; D919
    ADC #$01                    ; D91A
    TAX                         ; D91C
    LDA EVTType,X               ; D91D
    CMP #$0E                    ; D920
    BNE LD934                   ; D922
    LDA #$03                    ; D924
    STA $0628                   ; D926
    LDA $06D5                   ; D929
    STA $0630                   ; D92C
    LDA #$01                    ; D92F
    STA $06E7                   ; D931
LD934:
    RTS                         ; D934
AnimatePlayerCaught:
; while $06E7 is set, every 8 frames queues the next stage block frame ($C0B1, $A001); after 15 frames sets $06D1=2 (life lost)
    LDA $06E7                   ; D935
    CMP #$01                    ; D938
    BEQ LD93F                   ; D93A
    JMP LD9B3                   ; D93C
LD93F:
    LDA $06EB                   ; D93F
    CMP #$00                    ; D942
    BEQ LD949                   ; D944
    JMP LD9B0                   ; D946
LD949:
    LDA #$08                    ; D949
    STA $06EB                   ; D94B
    LDA $06EC                   ; D94E
    CMP #$0F                    ; D951
    BNE LD95D                   ; D953
    LDA #$02                    ; D955
    STA $06D1                   ; D957
    JMP LD9B3                   ; D95A
LD95D:
    LDA $06EC                   ; D95D
    CMP #$00                    ; D960
    BNE LD969                   ; D962
    LDA #$17                    ; D964
    STA $05CD                   ; D966
LD969:
    LDA $0628                   ; D969
    ASL A                       ; D96C
    ASL A                       ; D96D
    ASL A                       ; D96E
    ASL A                       ; D96F
    CLC                         ; D970
    ADC $06EC                   ; D971
    TAX                         ; D974
    LDA LC0B1,X                 ; D975
    STA $06E9                   ; D978
    INC $06EC                   ; D97B
    LDA $0628                   ; D97E
    TAX                         ; D981
    LDA LC106,X                 ; D982
    STA $06EA                   ; D985
    LDA $0630                   ; D988
    TAX                         ; D98B
    JSR GetCellScreenAddr       ; D98C
    LDA $0628                   ; D98F
    CMP #$02                    ; D992
    BCC LD9A3                   ; D994
    LDA #$04                    ; D996
    STA $06ED                   ; D998
    LDA #$02                    ; D99B
    STA $06EE                   ; D99D
    JMP LD9AD                   ; D9A0
LD9A3:
    LDA #$02                    ; D9A3
    STA $06ED                   ; D9A5
    LDA #$04                    ; D9A8
    STA $06EE                   ; D9AA
LD9AD:
    JSR QueueStageBlockPair     ; D9AD
LD9B0:
    DEC $06EB                   ; D9B0
LD9B3:
    RTS                         ; D9B3
    .incbin "baserom.bin", $05D9B4, $064C   ; 0% read by CPU
