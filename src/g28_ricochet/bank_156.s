; Ricochet -- bank $156, file $2AC000-$2ADFFF, CPU $C000-$DFFF
; code 4351 bytes, CPU data 2669, graphics 0, untouched 1524
.segment "BANK_156"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$26,$00,$06,$00,$1C,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$39,$00,$34,$00,$38,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $02,$00,$11,$00,$31,$00,$27,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $36,$00,$20,$00,$15,$00,$17,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$16,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$06,$00,$27,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $11,$00,$31,$00,$17,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $02,$00,$20,$00
LC101:
    .byte $35
LC102:
    .byte $00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC11D:
    .addr LC133                 ; C11D
; data region $2AC11F-$2AC130 (table): bank 156: brick layout pointer table $C11D read by LoadBrickLayout ($D2F3) with level $0600 * 2; levels 0-9 (CheckBricksLeft $D82F and ItemNextLevel $AED6 end the game at 10)
    .addr LC213                 ; C11F
    .addr LC2F3                 ; C121
    .addr LC3D3                 ; C123
    .addr LC4B3                 ; C125
    .addr LC593                 ; C127
    .addr LC673                 ; C129
    .addr LC753                 ; C12B
    .addr LC833                 ; C12D
    .addr LC913                 ; C12F
    .addr LC9F3                 ; C131
LC133:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$03,$04,$03,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$09,$02,$02,$03,$02,$02,$09,$02,$02,$03,$02,$02,$09,$00,$00
    .byte $00,$01,$01,$03,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$00,$00
    .byte $00,$04,$03,$04,$04,$04,$04,$03,$04,$04,$04,$04,$03,$04,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC213:
; data region $2AC213-$2AC2E2 (table): bank 156: brick layout of level 1 at $C213 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC21D:
    .byte $00
LC21E:
    .byte $00,$00,$00,$00,$00,$00,$02,$02,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$02,$02,$00,$00,$00,$03,$03,$02,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$03,$03,$00,$00,$00,$03,$01,$03,$02,$00,$00,$00,$00,$00,$02
    .byte $03,$01,$03,$00,$00,$00,$03,$03,$01,$03,$02,$00,$00,$00,$02,$03
    .byte $01,$03,$03,$00,$00,$00,$02,$03,$03,$01,$03,$02,$02,$02,$03,$01
    .byte $03,$03,$02,$00,$00,$00,$02,$01,$03,$03,$01,$03,$03,$03,$01,$03
    .byte $03,$01,$02,$00,$00,$00,$00,$02,$02,$03,$03,$03,$03,$03,$03,$03
    .byte $02,$02,$00,$00,$00,$00,$00,$00,$02,$01,$03,$03,$03,$03,$03,$01
    .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$02,$08,$03,$03,$03,$08,$02
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01,$02,$01,$02,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
; data region $2AC2E3-$2AC2F2 (unused): the last 16 bytes ($00) of the 224-byte block of level 1's brick layout at $C213: LoadBrickLayout copies BrickCellCount $060D bytes (set to $D0 at $CBCF and $DB7F, or 0), and the next layout starts $E0 after
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC2F3:
; data region $2AC2F3-$2AC3C2 (table): bank 156: brick layout of level 2 at $C2F3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$08,$03,$03,$04,$04,$00,$04,$04,$03,$03,$08,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2AC3C3-$2AC3D2 (unused): the last 16 bytes ($00) of level 2's brick layout block at $C2F3, past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC3D3:
; data region $2AC3D3-$2AC4A2 (table): bank 156: brick layout of level 3 at $C3D3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$01,$03,$03,$03,$01,$01,$01,$01,$01,$03,$03,$03,$01,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$04,$04,$04,$04,$04,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $03,$00,$03,$01,$01,$03,$03,$03,$03,$03,$01,$01,$03,$00,$03,$00
    .byte $00,$03,$00,$03,$01,$01,$03,$03,$03,$01,$01,$03,$00,$03,$00,$00
    .byte $03,$00,$03,$00,$03,$01,$01,$03,$01,$01,$03,$00,$03,$00,$03,$00
    .byte $00,$03,$00,$03,$01,$01,$08,$01,$08,$01,$01,$03,$00,$03,$00,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00
; data region $2AC4A3-$2AC4B2 (unused): the last 16 bytes ($00) of level 3's brick layout block at $C3D3, past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC4B3:
; data region $2AC4B3-$2AC582 (table): bank 156: brick layout of level 4 at $C4B3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00
    .byte $02,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$02,$00
    .byte $01,$02,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$01,$00
    .byte $03,$01,$02,$03,$00,$00,$00,$00,$00,$00,$00,$03,$02,$01,$03,$00
    .byte $01,$03,$01,$02,$02,$00,$00,$00,$00,$00,$02,$02,$01,$03,$01,$00
    .byte $01,$01,$03,$01,$02,$02,$00,$00,$00,$02,$02,$02,$03,$01,$01,$00
    .byte $01,$01,$01,$03,$01,$02,$03,$00,$03,$02,$03,$03,$01,$01,$01,$00
    .byte $01,$08,$08,$08,$03,$01,$02,$02,$02,$01,$03,$08,$08,$08,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$02,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $03,$03,$03,$03,$03,$03,$01,$01,$01,$03,$03,$03,$03,$03,$03,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2AC583-$2AC592 (unused): the last 16 bytes ($00) of level 4's brick layout block at $C4B3, past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC593:
; data region $2AC593-$2AC662 (table): bank 156: brick layout of level 5 at $C593 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $03,$04,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$05,$05,$05,$05,$05,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$01,$03,$03,$03,$03,$03,$01,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$01,$03,$03,$03,$03,$03,$01,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$08,$03,$03,$03,$03,$03,$08,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$08,$03,$03,$03,$03,$03,$08,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$05,$05,$05,$05,$05,$05,$05,$04,$00,$04,$03,$00
    .byte $04,$04,$00,$04,$04,$05,$05,$05,$05,$05,$04,$04,$00,$04,$04,$00
    .byte $05,$05,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$05,$05,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2AC663-$2AC672 (unused): the last 16 bytes ($00) of level 5's brick layout block at $C593, past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC673:
; data region $2AC673-$2AC742 (table): bank 156: brick layout of level 6 at $C673 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00
    .byte $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$00
    .byte $04,$04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$04,$00
    .byte $03,$04,$04,$01,$00,$00,$00,$00,$00,$00,$00,$01,$04,$04,$03,$00
    .byte $03,$03,$04,$04,$01,$01,$01,$01,$01,$01,$01,$04,$04,$03,$03,$00
    .byte $03,$03,$04,$04,$05,$01,$01,$01,$01,$01,$05,$04,$04,$03,$03,$00
    .byte $03,$04,$04,$05,$01,$05,$01,$01,$01,$05,$01,$05,$04,$04,$03,$00
    .byte $04,$04,$05,$01,$00,$01,$05,$00,$05,$01,$00,$01,$05,$04,$04,$00
    .byte $04,$05,$01,$00,$00,$00,$01,$05,$01,$00,$00,$00,$04,$05,$01,$00
    .byte $05,$00,$05,$01,$00,$01,$05,$00,$05,$01,$00,$01,$05,$00,$05,$00
    .byte $00,$01,$00,$05,$00,$05,$00,$01,$00,$05,$00,$05,$00,$01,$00,$00
    .byte $05,$00,$05,$00,$00,$00,$05,$00,$05,$00,$00,$00,$05,$00,$05,$00
; data region $2AC743-$2AC752 (unused): the last 16 bytes of level 6's brick layout block at $C673 (a further row of the pattern), past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$05,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$05,$00,$00
LC753:
; data region $2AC753-$2AC822 (table): bank 156: brick layout of level 7 at $C753 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
    .byte $00,$00,$02,$03,$02,$02,$02,$02,$02,$02,$02,$03,$02,$00,$00,$00
    .byte $00,$00,$02,$08,$02,$02,$02,$02,$02,$02,$02,$08,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$03,$08,$03,$03,$01,$08,$01,$08,$01,$03,$03,$08,$03,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00
    .byte $04,$03,$04,$04,$03,$04,$04,$03,$04,$04,$03,$04,$04,$03,$04,$00
; data region $2AC823-$2AC832 (unused): the last 16 bytes of level 7's brick layout block at $C753 (a further row of the pattern), past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $05,$08,$05,$05,$08,$05,$05,$08,$05,$05,$08,$05,$05,$08,$05,$00
LC833:
; data region $2AC833-$2AC902 (table): bank 156: brick layout of level 8 at $C833 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$08,$02,$02,$02,$05,$02,$08,$02,$05,$02,$02,$02,$08,$00,$00
    .byte $00,$02,$02,$02,$02,$05,$02,$02,$02,$05,$02,$02,$02,$02,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$02,$02,$02,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$02,$03,$02,$02,$03,$02,$03,$02,$03,$02,$02,$03,$02,$00,$00
    .byte $05,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$05,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$02,$02,$02,$05,$03,$02,$02,$02,$03,$05,$02,$02,$02,$00,$00
    .byte $00,$08,$02,$02,$05,$05,$02,$08,$02,$05,$05,$02,$02,$08,$00,$00
    .byte $00,$05,$05,$02,$02,$05,$05,$05,$05,$05,$02,$02,$05,$05,$00,$00
    .byte $05,$05,$05,$02,$02,$02,$05,$05,$05,$02,$02,$02,$05,$05,$05,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC913:
; data region $2AC913-$2AC9E2 (table): bank 156: brick layout of level 9 at $C913 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$03,$03,$03,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$02,$02,$02,$02,$01,$01,$01,$02,$02,$02,$02,$01,$00,$00
    .byte $01,$02,$02,$02,$02,$04,$01,$01,$01,$04,$02,$02,$02,$02,$01,$00
    .byte $01,$02,$02,$02,$04,$01,$03,$03,$03,$01,$04,$02,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $05,$02,$02,$02,$02,$01,$03,$03,$03,$01,$02,$02,$02,$02,$05,$00
    .byte $00,$05,$02,$02,$02,$02,$01,$01,$01,$02,$02,$02,$02,$05,$00,$00
    .byte $00,$00,$05,$02,$02,$02,$08,$05,$08,$02,$02,$02,$05,$00,$00,$00
    .byte $00,$00,$00,$05,$05,$05,$05,$05,$05,$05,$05,$05,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2AC9E3-$2AC9F2 (unused): the last 16 bytes ($00) of level 9's brick layout block at $C913, past the $D0 bytes that LoadBrickLayout copies (see $C2E3)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC9F3:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2ACAC3-$2ACAD2 (unused): the last 16 bytes ($00) of the eleventh brick layout block at $C9F3 (pointer table entry 10; levels are 0-9), past the $D0 bytes that LoadBrickLayout would copy
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $2ACAD3-$2ACAE6 (unused): bank 156 $CAD3-$CAE6: two 10-byte tables of brick counts, one byte per level 0-9, between the last brick layout block ($C9F3-$CAD2) and RunGame ($CAE7). Certain: the second ($CADD-$CAE6) is the number of non-empty cells in each level's layout ($C133 + level * $E0), exact over the $D0 cells LoadBrickLayout copies for levels 0-6, 8 and 9; level 7's entry ($75 = 117) is its count with the 15 bricks of its uncopied last row (102 without). The first ($CAD3-$CADC) holds the same counts less the type 8/9 cells for levels 0, 3, 4 and 6 (the bricks a normal ball can break: 101, 137, 110, 109), 102 for level 7, and 4 to 20 less than the second table for levels 1, 2, 5, 8 and 9. Inferred: bricks-to-break and bricks-in-all per level, made for a level-clear test against a counter and not updated with the layouts; the game now scans the grid instead (CheckBricksLeft $D812) and still counts BricksBroken $0677 without reading it. Nothing refers to them: no absolute operand, indexed base up to $FF below, word or immediate pair in banks 150-157 gives an address in $CAD3-$CAE6; not a copy of other ROM bytes (exact or transposed); no recording reads them
    .byte $65,$45,$74,$89,$6E,$78,$6D,$66,$8A,$7F,$68,$59,$78,$8B,$74,$80
    .byte $6D,$75,$93,$93
RunGame:
; called from the main loop: maps bank 5 at $A000, InitGame, intro screen, then loops PlayLevel and the message screens; returns when $06BE is set
    LDA #$40                    ; CAE7
    STA Reg2010_Shadow          ; CAE9
    LDA #$05                    ; CAEB
    STA AddrA000Bank            ; CAED
    JSR MapRomA000              ; CAEF
    JSR InitGame                ; CAF2
    JSR ShowIntroScreen         ; CAF5
LCAF8:
    JSR PlayLevel               ; CAF8
    JSR ShowLevelClearScreen    ; CAFB
    JSR ShowBallLostScreen      ; CAFE
    JSR ShowGameCompleteScreen  ; CB01
    JSR ShowGameOverScreen      ; CB04
    LDA GameComplete            ; CB07
    CMP #$01                    ; CB0A
    BNE LCB16                   ; CB0C
    LDA #$00                    ; CB0E
    STA GameComplete            ; CB10
    JMP LCB32                   ; CB13
LCB16:
    LDA #$00                    ; CB16
    STA GameComplete            ; CB18
    LDA GameOver                ; CB1B
    CMP #$01                    ; CB1E
    BNE LCB2A                   ; CB20
    LDA #$00                    ; CB22
    STA GameOver                ; CB24
    JMP LCB32                   ; CB27
LCB2A:
    LDA #$00                    ; CB2A
    STA GameOver                ; CB2C
    JMP LCAF8                   ; CB2F
LCB32:
    RTS                         ; CB32
InitGame:
; clears $0600-$06FE, balls $069B = 3, start values for ball X/Y $061A/$061B
    LDA #$00                    ; CB33
    TAY                         ; CB35
LCB36:
    LDA #$00                    ; CB36
    STA Level,Y                 ; CB38
    INY                         ; CB3B
    TYA                         ; CB3C
    CMP #$FF                    ; CB3D
    BCC LCB36                   ; CB3F
    LDA #$01                    ; CB41
    STA ItemDirection           ; CB43
    LDA #$03                    ; CB46
    STA BallsLeft               ; CB48
    LDA #$06                    ; CB4B
    STA ResetOnly0678+8         ; CB4D
    STA ResetOnly0678+10        ; CB50
    LDA #$01                    ; CB53
    STA TopRowsRequest          ; CB55
    LDA #$01                    ; CB58
    STA BallCountRedraw         ; CB5A
    LDA #$00                    ; CB5D
    STA BallXFrac               ; CB5F
    STA BallYFrac               ; CB62
    LDA #$80                    ; CB65
    STA BallSpeedX              ; CB67
    STA BaseSpeedX              ; CB6A
    LDA #$80                    ; CB6D
    STA BallSpeedY              ; CB6F
    STA BaseSpeedY              ; CB72
    LDA #$60                    ; CB75
    STA ZoneSpeedStep           ; CB77
    STA ZoneSpeedAdjust         ; CB7A
    LDA #$10                    ; CB7D
    STA PaddleHalfWidth         ; CB7F
    LDA #$04                    ; CB82
    STA PaddleSpeed             ; CB84
    LDA #$83                    ; CB87
    STA BallX                   ; CB89
    LDA #$BD                    ; CB8C
    STA BallY                   ; CB8E
    LDA #$01                    ; CB91
    STA BallStepsPerFrame       ; CB93
    LDA #$01                    ; CB96
    STA Unused061D              ; CB98
    LDA #$04                    ; CB9B
    STA BallRadius              ; CB9D
    LDA #$02                    ; CBA0
    STA PaddleHalfHeight        ; CBA2
    LDA #$08                    ; CBA5
    STA BrickAreaX              ; CBA7
    LDA #$30                    ; CBAA
    STA BrickAreaY              ; CBAC
    LDA #$C1                    ; CBAF
    STA BlockTarget             ; CBB1
    LDA #$00                    ; CBB4
    STA BlockTarget+1           ; CBB6
    LDA #$02                    ; CBB9
    STA BlockWidth              ; CBBB
    LDA #$01                    ; CBBE
    STA BlockHeight             ; CBC0
    LDA #$01                    ; CBC3
    STA LayoutReload            ; CBC5
    LDA #$02                    ; CBC8
    STA WordOperand             ; CBCA
    LDA #$D0                    ; CBCD
    STA BrickCellCount          ; CBCF
    LDA #$10                    ; CBD2
    STA PaletteTimer            ; CBD4
    LDA #$01                    ; CBD7
    STA PaddleSize              ; CBD9
    LDA #$80                    ; CBDC
    STA PaddleX                 ; CBDE
    LDA #$C0                    ; CBE1
    STA PaddleY                 ; CBE3
    LDA #$18                    ; CBE6
    STA TextDrawCount           ; CBE8
    LDA #$0C                    ; CBEB
    STA TextEraseCount          ; CBED
    LDA #$10                    ; CBF0
    STA Unused06C3              ; CBF2
    LDA #$01                    ; CBF5
    STA LevelRedraw             ; CBF7
    LDA #$02                    ; CBFA
    STA ItemKind                ; CBFC
    LDA #$03                    ; CBFF
    STA ZoneWidth               ; CC01
    LDA #$C0                    ; CC04
    STA ResetOnly06D0           ; CC06
    LDA #$E0                    ; CC09
    STA ResetOnly06D0+1         ; CC0B
    LDA #$01                    ; CC0E
    STA LevelShown              ; CC10
    LDA #$00                    ; CC13
    STA Level                   ; CC15
    RTS                         ; CC18
ShowIntroScreen:
; loads stage 1 and its palette, sound $11, then the letter-by-letter text writer in bank 155
    LDA #$00                    ; CC19
    STA StageStartScrollY       ; CC1B
    LDA #$00                    ; CC1D
    STA StageStartScrollX       ; CC1F
    LDA #$01                    ; CC21
    JSR LoadStageNumber         ; CC23
    LDA #$04                    ; CC26
    STA Addr8000Bank            ; CC28
    JSR MapRom8000              ; CC2A
    LDA #$00                    ; CC2D
    STA $00                     ; CC2F
    LDA #$00                    ; CC31
    STA $01                     ; CC33
    LDA #$0C                    ; CC35
    STA SprChrSetup             ; CC37
    JSR SetSpriteChrBanks       ; CC39
    LDA #<B154_8669             ; CC3C
    STA $04                     ; CC3E
    LDA #>B154_8669             ; CC40
    STA $05                     ; CC42
    JSR LoadPaletteBlocks       ; CC44
    JSR ScreenOn                ; CC47
    JSR JmpClrACTFun            ; CC4A
    JSR JmpReadPadsTwice        ; CC4D
    LDA #$04                    ; CC50
    STA Addr8000Bank            ; CC52
    JSR MapRom8000              ; CC54
    LDA #$11                    ; CC57
    STA SndRequest              ; CC59
    JSR ShowLevelText           ; CC5C
    INC RandomByte              ; CC5F
    JSR EndFrame                ; CC62
    JSR ScreenOff               ; CC65
    RTS                         ; CC68
PlayLevel:
; loads stage 0, then per frame: ball count, paddle, ball, item, bricks; loops until $06D8 is set
    JSR EndFrame                ; CC69
    LDA #$00                    ; CC6C
    STA LevelEnd                ; CC6E
    LDA #$FE                    ; CC71
    STA SndRequest              ; CC73
    LDA #$00                    ; CC76
    STA StageStartScrollY       ; CC78
    LDA #$00                    ; CC7A
    STA StageStartScrollX       ; CC7C
    LDA #$00                    ; CC7E
    JSR LoadStageNumber         ; CC80
    LDA #$04                    ; CC83
    STA Addr8000Bank            ; CC85
    JSR MapRom8000              ; CC87
    LDA #$00                    ; CC8A
    STA $00                     ; CC8C
    LDA #$00                    ; CC8E
    STA $01                     ; CC90
    LDA #$0C                    ; CC92
    STA SprChrSetup             ; CC94
    JSR SetSpriteChrBanks       ; CC96
    LDA #<B154_8669             ; CC99
    STA $04                     ; CC9B
    LDA #>B154_8669             ; CC9D
    STA $05                     ; CC9F
    JSR LoadPaletteBlocks       ; CCA1
    JSR ScreenOn                ; CCA4
LCCA7:
    JSR JmpClrACTFun            ; CCA7
    JSR JmpReadPadsTwice        ; CCAA
    LDA #$04                    ; CCAD
    STA Addr8000Bank            ; CCAF
    JSR MapRom8000              ; CCB1
    LDA TopRowsRequest          ; CCB4
    CMP #$01                    ; CCB7
    BNE LCCC3                   ; CCB9
    JSR FillTopRowsWithBlock    ; CCBB
    LDA #$00                    ; CCBE
    STA TopRowsRequest          ; CCC0
LCCC3:
    JSR DrawBallCount           ; CCC3
    JSR DrawLevelNumber         ; CCC6
    LDA LayoutReload            ; CCC9
    CMP #$01                    ; CCCC
    BEQ LCCD3                   ; CCCE
    JMP LCCDE                   ; CCD0
LCCD3:
    LDA #$00                    ; CCD3
    STA LayoutReload            ; CCD5
    JSR DrawScore               ; CCD8
    JSR LoadBrickLayout         ; CCDB
LCCDE:
    JSR CheckLaunchButton       ; CCDE
    LDA BallLaunched            ; CCE1
    CMP #$01                    ; CCE4
    BNE LCCEE                   ; CCE6
    JSR CallMoveBall            ; CCE8
    JSR RearmPaddleBounce       ; CCEB
LCCEE:
    JSR PauseGame               ; CCEE
    JSR DrawPaddle              ; CCF1
    JSR DrawBall                ; CCF4
    JSR UpdatePaddle            ; CCF7
    JSR MoveItem                ; CCFA
    JSR CyclePalette            ; CCFD
    JSR CheckBricksLeft         ; CD00
    JSR DrawScore               ; CD03
    LDA LevelEnd                ; CD06
    BNE LCD14                   ; CD09
    INC RandomByte              ; CD0B
    JSR EndFrame                ; CD0E
    JMP LCCA7                   ; CD11
LCD14:
    JSR JmpClrACTFun            ; CD14
    JSR EndFrame                ; CD17
    JSR ScreenOff               ; CD1A
    RTS                         ; CD1D
SwapPaletteBytes:
; exchanges palette buffer bytes $0401 and $0402
    LDA PaletteBytes+1          ; CD1E
    STA PaletteSwapTemp         ; CD21
    LDA PaletteBytes+2          ; CD24
    STA PaletteBytes+1          ; CD27
    LDA PaletteSwapTemp         ; CD2A
    STA PaletteBytes+2          ; CD2D
    RTS                         ; CD30
; data region $2ACD31-$2ACD31 (unused): bank 156 $CD31: a lone RTS right after the RTS at $CD30: nothing reaches it (it does not end the code before it, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 150-157 gives $CD31); the read flag in the log is only the discarded read after the RTS at $CD30; the bytes after it are decoded as code
    .byte $60
ShowLevelClearScreen:
; when $06B2 is set: ResetGameVars, stage 1, RunLevelClearText
    LDA LevelCleared            ; CD32
    BEQ LCD60                   ; CD35
    JSR JmpClrACTFun            ; CD37
    JSR EndFrame                ; CD3A
    LDA #$00                    ; CD3D
    STA BallFellOut             ; CD3F
    JSR ResetGameVars           ; CD42
    LDA #$00                    ; CD45
    STA LevelCleared            ; CD47
    LDA #$00                    ; CD4A
    STA StageStartScrollY       ; CD4C
    LDA #$00                    ; CD4E
    STA StageStartScrollX       ; CD50
    LDA #$01                    ; CD52
    JSR LoadStageNumber         ; CD54
    JSR ScreenOn                ; CD57
    JSR RunLevelClearText       ; CD5A
    JSR ScreenOff               ; CD5D
LCD60:
    RTS                         ; CD60
ShowGameOverScreen:
; when $06BE is set (ball lost with none left): stage 1, RunGameOverText
    LDA GameOver                ; CD61
    BEQ LCD82                   ; CD64
    JSR JmpClrACTFun            ; CD66
    JSR EndFrame                ; CD69
    LDA #$00                    ; CD6C
    STA StageStartScrollY       ; CD6E
    LDA #$00                    ; CD70
    STA StageStartScrollX       ; CD72
    LDA #$01                    ; CD74
    JSR LoadStageNumber         ; CD76
    JSR ScreenOn                ; CD79
    JSR RunGameOverText         ; CD7C
    JSR ScreenOff               ; CD7F
LCD82:
    RTS                         ; CD82
ShowBallLostScreen:
; when $06EF is set (ball lost): ResetGameVars, stage 1, RunBallLostText
    LDA BallLost                ; CD83
    BEQ LCDB1                   ; CD86
    JSR JmpClrACTFun            ; CD88
    JSR EndFrame                ; CD8B
    JSR ResetGameVars           ; CD8E
    LDA #$00                    ; CD91
    STA BallLost                ; CD93
    LDA #$00                    ; CD96
    STA StageStartScrollY       ; CD98
    LDA #$00                    ; CD9A
    STA StageStartScrollX       ; CD9C
    LDA #$01                    ; CD9E
    JSR LoadStageNumber         ; CDA0
    JSR ScreenOn                ; CDA3
    JSR RunBallLostText         ; CDA6
    LDA #$00                    ; CDA9
    STA StrongBallShown         ; CDAB
    JSR ScreenOff               ; CDAE
LCDB1:
    RTS                         ; CDB1
ShowGameCompleteScreen:
; when $06EE is set (bricks cleared with the level count reaching 10): stage 1, RunGameCompleteText each frame until A or B
    LDA GameComplete            ; CDB2
    BEQ LCDE8                   ; CDB5
    JSR JmpClrACTFun            ; CDB7
    JSR EndFrame                ; CDBA
    JSR ResetGameVars           ; CDBD
    LDA #$00                    ; CDC0
    STA StageStartScrollY       ; CDC2
    LDA #$00                    ; CDC4
    STA StageStartScrollX       ; CDC6
    LDA #$01                    ; CDC8
    JSR LoadStageNumber         ; CDCA
    JSR ScreenOn                ; CDCD
LCDD0:
    JSR JmpClrACTFun            ; CDD0
    JSR JmpReadPadsTwice        ; CDD3
    JSR RunGameCompleteText     ; CDD6
    JSR EndFrame                ; CDD9
    LDA PadPressed              ; CDDC
    AND #$C0                    ; CDDE
    BNE LCDE5                   ; CDE0
    JMP LCDD0                   ; CDE2
LCDE5:
    JSR ScreenOff               ; CDE5
LCDE8:
    RTS                         ; CDE8
CheckBallHitsBrick:
; ball cell -> brick type in $0601, 12-entry jump table by brick type, then the item spawn check
    LDA #$00                    ; CDE9
    STA BrickCell               ; CDEB
    STA BrickType               ; CDEE
    STA BallInBrickArea         ; CDF1
    STA CellDivX                ; CDF4
    STA CellDivX+1              ; CDF7
    STA CellDivY                ; CDFA
    STA CellDivY+1              ; CDFD
    LDA #$C1                    ; CE00
    STA BlockTarget             ; CE02
    LDA #$00                    ; CE05
    STA BlockTarget+1           ; CE07
    STA NeighbourX              ; CE0A
    STA NeighbourY              ; CE0D
    JSR CheckBallInBrickArea    ; CE10
    LDA BallInBrickArea         ; CE13
    CMP #$01                    ; CE16
    BNE LCE58                   ; CE18
    JSR BallToBrickCell         ; CE1A
    JSR BrickCellToScreen       ; CE1D
    JSR FindHitBrick            ; CE20
    LDA BrickType               ; CE23
    CMP #$00                    ; CE26
    BNE LCE2D                   ; CE28
    JMP LCE58                   ; CE2A
LCE2D:
    LDA #$02                    ; CE2D
    STA BlockWidth              ; CE2F
    LDA #$01                    ; CE32
    STA BlockHeight             ; CE34
    LDA BrickType               ; CE37
    JSR JumpTableA              ; CE3A
; data region $2ACE3D-$2ACE3E (unused): entry 0 (HitEmptyCell) of the brick-type jump table after JSR JumpTableA at $CE3A: CheckBallHitsBrick jumps away for BrickType 0 before it (CMP #$00 / BNE / JMP $CE58 at $CE26)
    .word HitEmptyCell          ; CE3D
    .word BreakBrickType1       ; CE3F
    .word BreakBrickType2       ; CE41
    .word BreakBrickType3       ; CE43
    .word BreakBrickType4       ; CE45
    .word HitBrickType5         ; CE47
    .word HitBrickType6         ; CE49
    .word BreakBrick            ; CE4B
    .word HitBrickType8         ; CE4D
    .word HitBrickType9         ; CE4F
; data region $2ACE51-$2ACE54 (unused): entries 10 and 11 (HitBrickType10, HitBrickType11) of the brick-type jump table at $CE3D: brick types come only from the layouts, which hold types 0-5, 8 and 9, or are stored as 0, 6, 7 or 9 by the hit handlers
    .word HitBrickType10        ; CE51
    .word HitBrickType11        ; CE53
CheckBallHitsBrickEnd:
; the tail of CheckBallHitsBrick that the brick-type handlers jump to (HitEmptyCell $D428 and others): CheckItemSpawn, RTS
    JSR CheckItemSpawn          ; CE55
LCE58:
    RTS                         ; CE58
CheckBallInBrickArea:
; $064A = 1 when ball Y is in $20-$AF and X in $08-$F8
    LDA BallY                   ; CE59
    CMP #$20                    ; CE5C
    BCS LCE63                   ; CE5E
    JMP LCE97                   ; CE60
LCE63:
    LDA BallY                   ; CE63
    CMP #$AF                    ; CE66
    BEQ LCE74                   ; CE68
    LDA BallY                   ; CE6A
    CMP #$AF                    ; CE6D
    BCC LCE74                   ; CE6F
    JMP LCE97                   ; CE71
LCE74:
    LDA BallX                   ; CE74
    CMP #$08                    ; CE77
    BCS LCE7E                   ; CE79
    JMP LCE97                   ; CE7B
LCE7E:
    LDA BallX                   ; CE7E
    CMP #$F8                    ; CE81
    BEQ LCE8F                   ; CE83
    LDA BallX                   ; CE85
    CMP #$F8                    ; CE88
    BCC LCE8F                   ; CE8A
    JMP LCE97                   ; CE8C
LCE8F:
    LDA #$01                    ; CE8F
    STA BallInBrickArea         ; CE91
    JMP LCE9C                   ; CE94
LCE97:
    LDA #$00                    ; CE97
    STA BallInBrickArea         ; CE99
LCE9C:
    RTS                         ; CE9C
BallToBrickCell:
; ($061A - $062B) / 16 and ($061B - $062D) / 8 into $064B/$064C
    LDA BallX                   ; CE9D
    SEC                         ; CEA0
    SBC BrickAreaX              ; CEA1
    STA CellDivX                ; CEA4
    LDA #$00                    ; CEA7
    STA CellDivX+1              ; CEA9
    LDA BallY                   ; CEAC
    SEC                         ; CEAF
    SBC BrickAreaY              ; CEB0
    STA CellDivY                ; CEB3
    LDA #$00                    ; CEB6
    STA CellDivY+1              ; CEB8
    LDA #$10                    ; CEBB
    STA WordOperand             ; CEBD
    LDA #$00                    ; CEC0
    STA WordOperand+1           ; CEC2
    LDA #$00                    ; CEC5
    STA CellRemainderX          ; CEC7
    LDY #$10                    ; CECA
    CLC                         ; CECC
    ROL CellDivX                ; CECD
    ROL CellDivX+1              ; CED0
LCED3:
    ROL CellRemainderX          ; CED3
    BCS LCEE0                   ; CED6
    LDA CellRemainderX          ; CED8
    CMP WordOperand             ; CEDB
    BCC LCEEA                   ; CEDE
LCEE0:
    LDA CellRemainderX          ; CEE0
    SBC WordOperand             ; CEE3
    STA CellRemainderX          ; CEE6
    SEC                         ; CEE9
LCEEA:
    ROL CellDivX                ; CEEA
    ROL CellDivX+1              ; CEED
    DEY                         ; CEF0
    BNE LCED3                   ; CEF1
    LDA #$08                    ; CEF3
    STA WordOperand             ; CEF5
    LDA #$00                    ; CEF8
    STA WordOperand+1           ; CEFA
    LDA #$00                    ; CEFD
    STA CellRemainderY          ; CEFF
    LDY #$10                    ; CF02
    CLC                         ; CF04
    ROL CellDivY                ; CF05
    ROL CellDivY+1              ; CF08
LCF0B:
    ROL CellRemainderY          ; CF0B
    BCS LCF18                   ; CF0E
    LDA CellRemainderY          ; CF10
    CMP WordOperand             ; CF13
    BCC LCF22                   ; CF16
LCF18:
    LDA CellRemainderY          ; CF18
    SBC WordOperand             ; CF1B
    STA CellRemainderY          ; CF1E
    SEC                         ; CF21
LCF22:
    ROL CellDivY                ; CF22
    ROL CellDivY+1              ; CF25
    DEY                         ; CF28
    BNE LCF0B                   ; CF29
    LDA CellDivX                ; CF2B
    STA BrickColumn             ; CF2E
    LDA CellDivY                ; CF31
    STA BrickRow                ; CF34
    RTS                         ; CF37
BrickCellToScreen:
; cell index $063E, pixel position $064D/$064E and VRAM address $0606/$0607 of the brick
    LDA BrickAreaX              ; CF38
    STA BrickPixelX             ; CF3B
    LDA BrickAreaY              ; CF3E
    STA BrickPixelY             ; CF41
    LDA BrickRow                ; CF44
    STA BrickCell               ; CF47
    ASL A                       ; CF4A
    ASL A                       ; CF4B
    ASL A                       ; CF4C
    ASL A                       ; CF4D
    CLC                         ; CF4E
    ADC BrickColumn             ; CF4F
    STA BrickCell               ; CF52
    STA HitBrickCell            ; CF55
    LDA BrickColumn             ; CF58
    CMP #$00                    ; CF5B
    BEQ LCF92                   ; CF5D
LCF5F:
    LDA BrickPixelX             ; CF5F
    CLC                         ; CF62
    ADC #$10                    ; CF63
    STA BrickPixelX             ; CF65
    STA HitBrickX               ; CF68
    LDA #$02                    ; CF6B
    STA WordOperand             ; CF6D
    LDA #$00                    ; CF70
    STA WordOperand+1           ; CF72
    LDA BlockTarget             ; CF75
    CLC                         ; CF78
    ADC WordOperand             ; CF79
    STA BlockTarget             ; CF7C
    LDA BlockTarget+1           ; CF7F
    ADC WordOperand+1           ; CF82
    STA BlockTarget+1           ; CF85
    DEC BrickColumn             ; CF88
    LDA BrickColumn             ; CF8B
    CMP #$00                    ; CF8E
    BNE LCF5F                   ; CF90
LCF92:
    LDA BrickRow                ; CF92
    CMP #$00                    ; CF95
    BEQ LCFCC                   ; CF97
LCF99:
    LDA BrickPixelY             ; CF99
    CLC                         ; CF9C
    ADC #$08                    ; CF9D
    STA BrickPixelY             ; CF9F
    STA HitBrickY               ; CFA2
    LDA #$20                    ; CFA5
    STA WordOperand             ; CFA7
    LDA #$00                    ; CFAA
    STA WordOperand+1           ; CFAC
    LDA BlockTarget             ; CFAF
    CLC                         ; CFB2
    ADC WordOperand             ; CFB3
    STA BlockTarget             ; CFB6
    LDA BlockTarget+1           ; CFB9
    ADC WordOperand+1           ; CFBC
    STA BlockTarget+1           ; CFBF
    DEC BrickRow                ; CFC2
    LDA BrickRow                ; CFC5
    CMP #$00                    ; CFC8
    BNE LCF99                   ; CFCA
LCFCC:
    LDY BrickCell               ; CFCC
    LDA EVTType,Y               ; CFCF
    STA BrickType               ; CFD2
    LDA #$00                    ; CFD5
    STA CellRemainderY          ; CFD7
    STA CellRemainderX          ; CFDA
    RTS                         ; CFDD
CheckBallSideWalls:
; sets ball direction $061E when ball X minus/plus $0626 passes $08 or $F8
    JSR SetPaddleBox            ; CFDE
    LDA BallX                   ; CFE1
    SBC BallRadius              ; CFE4
    STA BallEdgeX               ; CFE7
    LDA BallEdgeX               ; CFEA
    CMP #$08                    ; CFED
    BCS LD008                   ; CFEF
    LDA BallGoingUp             ; CFF1
    CMP #$00                    ; CFF4
    BNE LD000                   ; CFF6
    LDA #$03                    ; CFF8
    STA BallDirection           ; CFFA
    JMP LD113                   ; CFFD
LD000:
    LDA #$00                    ; D000
    STA BallDirection           ; D002
    JMP LD113                   ; D005
LD008:
    LDA BallX                   ; D008
    CLC                         ; D00B
    ADC BallRadius              ; D00C
    STA BallEdgeX               ; D00F
    LDA BallEdgeX               ; D012
    CMP #$F8                    ; D015
    BCC LD030                   ; D017
    LDA BallGoingUp             ; D019
    CMP #$00                    ; D01C
    BNE LD028                   ; D01E
    LDA #$02                    ; D020
    STA BallDirection           ; D022
    JMP LD113                   ; D025
LD028:
    LDA #$01                    ; D028
    STA BallDirection           ; D02A
    JMP LD113                   ; D02D
LD030:
    LDA BallY                   ; D030
    SBC BallRadius              ; D033
    STA BallEdgeY               ; D036
    LDA BallEdgeY               ; D039
    CMP #$16                    ; D03C
    BCS LD057                   ; D03E
    LDA BallGoingLeft           ; D040
    CMP #$00                    ; D043
    BNE LD04F                   ; D045
    LDA #$03                    ; D047
    STA BallDirection           ; D049
    JMP LD113                   ; D04C
LD04F:
    LDA #$02                    ; D04F
    STA BallDirection           ; D051
    JMP LD113                   ; D054
LD057:
    LDA BallY                   ; D057
    CLC                         ; D05A
    ADC BallRadius              ; D05B
    STA BallEdgeY               ; D05E
    LDA BallEdgeY               ; D061
    SEC                         ; D064
    SBC #$02                    ; D065
    CMP PaddleBoxTop            ; D067
    BCS LD06F                   ; D06A
    JMP LD113                   ; D06C
LD06F:
    LDA BallEdgeY               ; D06F
    CLC                         ; D072
    ADC #$02                    ; D073
    CMP PaddleBoxBottom         ; D075
    BEQ LD091                   ; D078
    LDA BallEdgeY               ; D07A
    CMP PaddleBoxBottom         ; D07D
    BCC LD091                   ; D080
    DEC BallEdgeY               ; D082
    LDA BallY                   ; D085
    SEC                         ; D088
    SBC BallRadius              ; D089
    CMP BallEdgeY               ; D08C
    BCS LD06F                   ; D08F
LD091:
    LDA BallX                   ; D091
    SEC                         ; D094
    SBC BallRadius              ; D095
    STA PaddleProbeX            ; D098
    LDA PaddleProbeX            ; D09B
    CMP PaddleBoxRight          ; D09E
    BEQ LD0CB                   ; D0A1
    LDA PaddleProbeX            ; D0A3
    CMP PaddleBoxRight          ; D0A6
    BCS LD0D9                   ; D0A9
LD0AB:
    LDA PaddleProbeX            ; D0AB
    CMP PaddleBoxLeft           ; D0AE
    BCS LD0CB                   ; D0B1
    LDA PaddleProbeX            ; D0B3
    CLC                         ; D0B6
    ADC #$01                    ; D0B7
    STA PaddleProbeX            ; D0B9
    LDA BallX                   ; D0BC
    CLC                         ; D0BF
    ADC BallRadius              ; D0C0
    CMP PaddleProbeX            ; D0C3
    BCS LD0AB                   ; D0C6
    JMP LD0D9                   ; D0C8
LD0CB:
    JSR BounceBallOffPaddle     ; D0CB
    LDA #$01                    ; D0CE
    STA BallStepStop            ; D0D0
    STA PaddleFlash             ; D0D3
    JMP LD113                   ; D0D6
LD0D9:
    LDA BallEdgeY               ; D0D9
    CMP #$C4                    ; D0DC
    BCS LD0E3                   ; D0DE
    JMP LD113                   ; D0E0
LD0E3:
    LDA #$01                    ; D0E3
    STA BallFellOut             ; D0E5
    LDA BallsLeft               ; D0E8
    CMP #$00                    ; D0EB
    BEQ LD104                   ; D0ED
    DEC BallsLeft               ; D0EF
    LDA #$01                    ; D0F2
    STA BallLost                ; D0F4
    LDA #$01                    ; D0F7
    STA LevelEnd                ; D0F9
    LDA #$00                    ; D0FC
    STA StrongBallShown         ; D0FE
    JMP LD113                   ; D101
LD104:
    LDA #$01                    ; D104
    STA GameOver                ; D106
    LDA #$01                    ; D109
    STA LevelEnd                ; D10B
    LDA #$00                    ; D10E
    STA StrongBallShown         ; D110
LD113:
    RTS                         ; D113
CheckLaunchButton:
; A held: $0621 = 1 (ball released from the paddle)
    LDA PadHeld                 ; D114
    AND #$80                    ; D116
    BEQ LD11F                   ; D118
    LDA #$01                    ; D11A
    STA BallLaunched            ; D11C
LD11F:
    RTS                         ; D11F
UpdatePaddle:
; d-pad left/right moves paddle X $0613 by $0619 within the walls; carries the ball while $0621 = 0
    JSR SetPaddleBox            ; D120
    LDA PadHeld                 ; D123
    AND #$02                    ; D125
    BEQ LD165                   ; D127
    LDA PaddleBoxLeft           ; D129
    CMP #$0A                    ; D12C
    BCC LD153                   ; D12E
    LDA PaddleBoxLeft           ; D130
    CMP #$0A                    ; D133
    BEQ LD153                   ; D135
    LDA PaddleX                 ; D137
    SBC PaddleSpeed             ; D13A
    STA PaddleX                 ; D13D
    LDA BallLaunched            ; D140
    CMP #$00                    ; D143
    BNE LD150                   ; D145
    LDA BallX                   ; D147
    SBC PaddleSpeed             ; D14A
    STA BallX                   ; D14D
LD150:
    JMP LD19F                   ; D150
LD153:
    LDA #$08                    ; D153
    STA PaddleBoxLeft           ; D155
    LDA PaddleBoxLeft           ; D158
    CLC                         ; D15B
    ADC PaddleHalfWidth         ; D15C
    STA PaddleX                 ; D15F
    JMP LD19F                   ; D162
LD165:
    LDA PadHeld                 ; D165
    AND #$01                    ; D167
    BEQ LD19F                   ; D169
    LDA PaddleBoxRight          ; D16B
    CMP #$F8                    ; D16E
    BCS LD190                   ; D170
    LDA PaddleX                 ; D172
    CLC                         ; D175
    ADC PaddleSpeed             ; D176
    STA PaddleX                 ; D179
    LDA BallLaunched            ; D17C
    CMP #$00                    ; D17F
    BNE LD19F                   ; D181
    LDA BallX                   ; D183
    CLC                         ; D186
    ADC PaddleSpeed             ; D187
    STA BallX                   ; D18A
    JMP LD19F                   ; D18D
LD190:
    LDA #$F8                    ; D190
    STA PaddleBoxRight          ; D192
    LDA PaddleBoxRight          ; D195
    SEC                         ; D198
    SBC PaddleHalfWidth         ; D199
    STA PaddleX                 ; D19C
LD19F:
    RTS                         ; D19F
DrawBall:
; sprite frame from table $D415 indexed by $0699 at ball X/Y $061A/$061B
    LDY BallKind                ; D1A0
    LDA LD415,Y                 ; D1A3
    LDX BallX                   ; D1A6
    LDY BallY                   ; D1A9
    JSR DrawSpriteAt            ; D1AC
    RTS                         ; D1AF
SetBallDirectionFromHit:
; picks ball direction $061E from the hit-side flags $063F-$0642 and the current direction bits
    LDA HitRight                ; D1B0
    CMP #$01                    ; D1B3
    BNE LD1CE                   ; D1B5
    LDA BallGoingUp             ; D1B7
    CMP #$00                    ; D1BA
    BNE LD1C6                   ; D1BC
    LDA #$02                    ; D1BE
    STA BallDirection           ; D1C0
    JMP LD225                   ; D1C3
LD1C6:
    LDA #$01                    ; D1C6
    STA BallDirection           ; D1C8
    JMP LD225                   ; D1CB
LD1CE:
    LDA HitLeft                 ; D1CE
    CMP #$01                    ; D1D1
    BNE LD1EC                   ; D1D3
    LDA BallGoingUp             ; D1D5
    CMP #$00                    ; D1D8
    BNE LD1E4                   ; D1DA
    LDA #$03                    ; D1DC
    STA BallDirection           ; D1DE
    JMP LD225                   ; D1E1
LD1E4:
    LDA #$00                    ; D1E4
    STA BallDirection           ; D1E6
    JMP LD225                   ; D1E9
LD1EC:
    LDA HitBelow                ; D1EC
    CMP #$01                    ; D1EF
    BNE LD20A                   ; D1F1
    LDA BallGoingLeft           ; D1F3
    CMP #$00                    ; D1F6
    BNE LD202                   ; D1F8
    LDA #$00                    ; D1FA
    STA BallDirection           ; D1FC
    JMP LD225                   ; D1FF
LD202:
    LDA #$01                    ; D202
    STA BallDirection           ; D204
    JMP LD225                   ; D207
LD20A:
    LDA HitAbove                ; D20A
    CMP #$01                    ; D20D
    BNE LD225                   ; D20F
    LDA BallGoingLeft           ; D211
    CMP #$00                    ; D214
    BNE LD220                   ; D216
    LDA #$03                    ; D218
    STA BallDirection           ; D21A
    JMP LD225                   ; D21D
LD220:
    LDA #$02                    ; D220
    STA BallDirection           ; D222
LD225:
    LDA #$00                    ; D225
    STA HitRight                ; D227
    STA HitLeft                 ; D22A
    STA HitBelow                ; D22D
    STA HitAbove                ; D230
    RTS                         ; D233
CallMoveBall:
; JSR MoveBall in bank $155
    JSR MoveBall                ; D234
    RTS                         ; D237
DrawPaddle:
; sprite by paddle size $0610 (tables $D3FB-$D403) and flash frame $0612 (4 frames while $06CE = 1) at $0613/$0614
    LDA PaddleFlash             ; D238
    CMP #$01                    ; D23B
    BNE LD260                   ; D23D
    LDA #$01                    ; D23F
    STA PaddleFlashFrame        ; D241
    INC PaddleFlashTimer        ; D244
    LDA PaddleFlashTimer        ; D247
    CMP #$04                    ; D24A
    BNE LD265                   ; D24C
    LDA #$00                    ; D24E
    STA PaddleFlashTimer        ; D250
    LDA #$00                    ; D253
    STA PaddleFlashFrame        ; D255
    LDA #$00                    ; D258
    STA PaddleFlash             ; D25A
    JMP LD265                   ; D25D
LD260:
    LDA #$00                    ; D260
    STA PaddleFlashFrame        ; D262
LD265:
    LDA PaddleSize              ; D265
    CMP #$00                    ; D268
    BNE LD27E                   ; D26A
    LDY PaddleFlashFrame        ; D26C
    LDA LD3FB,Y                 ; D26F
    LDX PaddleX                 ; D272
    LDY PaddleY                 ; D275
    JSR DrawSpriteAt            ; D278
    JMP LD2DF                   ; D27B
LD27E:
    LDA PaddleSize              ; D27E
    CMP #$01                    ; D281
    BNE LD297                   ; D283
    LDY PaddleFlashFrame        ; D285
    LDA LD3FD,Y                 ; D288
    LDX PaddleX                 ; D28B
    LDY PaddleY                 ; D28E
    JSR DrawSpriteAt            ; D291
    JMP LD2DF                   ; D294
LD297:
    LDA PaddleSize              ; D297
    CMP #$02                    ; D29A
    BNE LD2B0                   ; D29C
    LDY PaddleFlashFrame        ; D29E
    LDA LD3FF,Y                 ; D2A1
    LDX PaddleX                 ; D2A4
    LDY PaddleY                 ; D2A7
    JSR DrawSpriteAt            ; D2AA
    JMP LD2DF                   ; D2AD
LD2B0:
    LDA PaddleSize              ; D2B0
    CMP #$03                    ; D2B3
    BNE LD2C9                   ; D2B5
    LDY PaddleFlashFrame        ; D2B7
    LDA LD401,Y                 ; D2BA
    LDX PaddleX                 ; D2BD
    LDY PaddleY                 ; D2C0
    JSR DrawSpriteAt            ; D2C3
    JMP LD2DF                   ; D2C6
LD2C9:
    LDA PaddleSize              ; D2C9
    CMP #$04                    ; D2CC
    BNE LD2DF                   ; D2CE
    LDY PaddleFlashFrame        ; D2D0
    LDA LD403,Y                 ; D2D3
    LDX PaddleX                 ; D2D6
    LDY PaddleY                 ; D2D9
    JSR DrawSpriteAt            ; D2DC
LD2DF:
    RTS                         ; D2DF
LoadBrickLayout:
; copies the brick layout for level $0600 (pointer table $C11D) into EVTType
    LDA BallFellOut             ; D2E0
    CMP #$01                    ; D2E3
    BNE LD2F3                   ; D2E5
    LDA #$00                    ; D2E7
    STA BallFellOut             ; D2E9
    LDA #$00                    ; D2EC
    TAY                         ; D2EE
    TAX                         ; D2EF
    JMP LD312                   ; D2F0
LD2F3:
    LDA Level                   ; D2F3
    ASL A                       ; D2F6
    TAY                         ; D2F7
    LDA LC11D,Y                 ; D2F8
    STA $04                     ; D2FB
    LDA LC11D+1,Y               ; D2FD
    STA $05                     ; D300
    LDA #$00                    ; D302
    TAX                         ; D304
    TAY                         ; D305
LD306:
    LDA ($04),Y                 ; D306
    STA EVTType,Y               ; D308
    INY                         ; D30B
    TYA                         ; D30C
    CMP BrickCellCount          ; D30D
    BCC LD306                   ; D310
LD312:
    LDY BrickCell               ; D312
    LDA EVTType,Y               ; D315
    STA BrickType               ; D318
    LDA #$08                    ; D31B
    STA BlockSource             ; D31D
    LDA #$00                    ; D320
    STA BlockSource+1           ; D322
    LDA BrickType               ; D325
    CMP #$00                    ; D328
    BEQ LD366                   ; D32A
    LDA BrickType               ; D32C
    CMP #$11                    ; D32F
    BNE LD34D                   ; D331
    LDA Level                   ; D333
    ASL A                       ; D336
    TAY                         ; D337
    LDA LC11D,Y                 ; D338
    STA $04                     ; D33B
    LDA LC11D+1,Y               ; D33D
    STA $05                     ; D340
    LDY BrickCell               ; D342
    LDA ($04),Y                 ; D345
    STA EVTType,Y               ; D347
    STA BrickType               ; D34A
LD34D:
    LDA BlockSource             ; D34D
    CLC                         ; D350
    ADC #$02                    ; D351
    STA BlockSource             ; D353
    DEC BrickType               ; D356
    LDA BrickType               ; D359
    CMP #$00                    ; D35C
    BNE LD34D                   ; D35E
    JSR QueueScreenBlockVars    ; D360
    JSR EndFrame                ; D363
LD366:
    INC BrickCell               ; D366
    LDA BrickCell               ; D369
    CMP BrickCellCount          ; D36C
    BCS LD387                   ; D36F
    LDA BlockTarget             ; D371
    CLC                         ; D374
    ADC WordOperand             ; D375
    STA BlockTarget             ; D378
    LDA BlockTarget+1           ; D37B
    ADC WordOperand+1           ; D37E
    STA BlockTarget+1           ; D381
    JMP LD312                   ; D384
LD387:
    LDA #$00                    ; D387
    STA BrickCell               ; D389
    LDA #$C1                    ; D38C
    STA BlockTarget             ; D38E
    LDA #$00                    ; D391
    STA BlockTarget+1           ; D393
    RTS                         ; D396
CyclePalette:
; every 16 frames ($060E) calls SwapPaletteBytes
    DEC PaletteTimer            ; D397
    LDA PaletteTimer            ; D39A
    CMP #$00                    ; D39D
    BNE LD3A9                   ; D39F
    JSR SwapPaletteBytes        ; D3A1
    LDA #$10                    ; D3A4
    STA PaletteTimer            ; D3A6
LD3A9:
    RTS                         ; D3A9
SetBoxFrom063A:
; box $0636-$0639 from position $063A/$063B (+$0F wide, +$07 high)
    LDA NeighbourX              ; D3AA
    STA NeighbourLeft           ; D3AD
    LDA NeighbourX              ; D3B0
    CLC                         ; D3B3
    ADC #$0F                    ; D3B4
    STA NeighbourRight          ; D3B6
    LDA NeighbourY              ; D3B9
    STA NeighbourTop            ; D3BC
    LDA NeighbourY              ; D3BF
    CLC                         ; D3C2
    ADC #$07                    ; D3C3
    STA NeighbourBottom         ; D3C5
    RTS                         ; D3C8
QueueScreenBlockVars:
; $0602/$0603 source, $0606/$0607 VRAM target, $0604/$0605 size
    LDA BlockSource             ; D3C9
    STA $04                     ; D3CC
    LDA BlockSource+1           ; D3CE
    STA $05                     ; D3D1
    LDA BlockTarget             ; D3D3
    STA $02                     ; D3D6
    LDA BlockTarget+1           ; D3D8
    STA $03                     ; D3DB
    LDA BlockWidth              ; D3DD
    STA $06                     ; D3E0
    LDA BlockHeight             ; D3E2
    STA $07                     ; D3E5
    JSR QueueScreenBlock        ; D3E7
    RTS                         ; D3EA
; data region $2AD3EB-$2AD3FA (unused): bank 156 $D3EB-$D3FA: a 16-byte table after the RTS of QueueScreenBlockVars ($D3EA) and before the sprite-number tables of DrawPaddle ($D3FB), DrawItem ($D405, 16 entries) and DrawBall ($D415). Certain: entry n is 2 * n for n = 0-11 and n + 11 for n = 12-15 (so $00-$16 in steps of 2, then $17-$1A), and nothing refers to it: no absolute operand, indexed base up to $FF below, word or immediate pair in banks 150-157 gives $D3EB-$D3FA (the bytes $EE $D3 at $B2D6 are the opcode and low operand byte of INC $06D3 in the uncalled routine $B2CF), it is not a copy of other ROM bytes (exact or transposed), and the only recorded access is the 6502's dummy read of $D3EB after the RTS at $D3EA. Not established: what it was indexed by. The step of 2 for exactly 12 entries is that of the brick tile strip, where the 12 brick types (the 12 handlers of the jump table $CE3D) have 2-tile pictures and LoadBrickLayout ($D31B-$D35E) reaches type n at screen offset 8 + 2 * n by repeated addition, so an older type-to-strip-offset table is the likeliest reading
    .byte $00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14,$16,$17,$18,$19,$1A
LD3FB:
    .byte $00,$01
LD3FD:
    .byte $02,$03
LD3FF:
; data region $2AD3FF-$2AD404 (table): paddle sprite pairs for paddle sizes 2, 3 and 4 (normal and flash frame), read by DrawPaddle with LDA $D3FF,Y / $D401,Y / $D403,Y at $D2A1/$D2BA/$D2D3 (Y = PaddleFlashFrame 0-1) when PaddleSize $0610 is 2-4 (ItemWidenPaddle raises it up to 4); not reached in recorded play
    .byte $04,$05
LD401:
    .byte $06,$07
LD403:
    .byte $08,$09
LD405:
    .byte $0D,$0E,$12,$10,$11,$12,$13,$14,$15
; data region $2AD40E-$2AD414 (table): entries 9-15 of DrawItem's sprite table $D405, read by LDA $D405,Y at $D41B with Y = ItemKind (RandomByte AND #$0F at $D782, 0-15); not reached in recorded play
    .byte $16,$10,$0E,$12,$10,$11,$12
LD415:
    .byte $0A
; data region $2AD416-$2AD416 (unused): entry 1 ($0B) of DrawBall's sprite table $D415 (LDA $D415,Y at $D1A3, Y = BallKind $0699): BallKind is only ever 0 (ResetGameVars) or 2 (ItemStrongBall $AEFD, $AFDA)
    .byte $0B
; data region $2AD417-$2AD417 (table): entry 2 ($0C) of DrawBall's sprite table $D415, read at $D1A3 when BallKind is 2 (strong ball, set by items 1 and 10 at $AEFD/$AFDA); not reached in recorded play
    .byte $0C
DrawItem:
; sprite frame from table $D405 indexed by $069A at item X/Y $068A/$068B
    LDY ItemKind                ; D418
    LDA LD405,Y                 ; D41B
    LDX ItemX                   ; D41E
    LDY ItemY                   ; D421
    JSR DrawSpriteAt            ; D424
    RTS                         ; D427
HitEmptyCell:
; brick type 0: no change, only the item spawn check
    JMP CheckBallHitsBrickEnd   ; D428
BreakBrickType1:
; brick type 1: as BreakBrick (redraw, clear EVTType, sound $12, score +$32)
    LDA BlockTarget             ; D42B
    STA BlockSource             ; D42E
    LDA BlockTarget+1           ; D431
    STA BlockSource+1           ; D434
    JSR QueueScreenBlockVars    ; D437
    LDA #$17                    ; D43A
    LDX BrickPixelX             ; D43C
    LDY BrickPixelY             ; D43F
    JSR DrawSpriteAt            ; D442
    LDY BrickCell               ; D445
    LDA #$00                    ; D448
    STA EVTType,Y               ; D44A
    LDA #$12                    ; D44D
    STA SndRequest              ; D44F
    INC BricksBroken            ; D452
    INC BricksSinceItem         ; D455
    LDA ScoreDigits             ; D458
    CLC                         ; D45B
    ADC #$32                    ; D45C
    STA ScoreDigits             ; D45E
    LDA #$01                    ; D461
    STA ScoreRedraw             ; D463
    JMP CheckBallHitsBrickEnd   ; D466
BreakBrickType2:
; brick type 2: as BreakBrick
    LDA BlockTarget             ; D469
    STA BlockSource             ; D46C
    LDA BlockTarget+1           ; D46F
    STA BlockSource+1           ; D472
    JSR QueueScreenBlockVars    ; D475
    LDA #$17                    ; D478
    LDX BrickPixelX             ; D47A
    LDY BrickPixelY             ; D47D
    JSR DrawSpriteAt            ; D480
    LDY BrickCell               ; D483
    LDA #$00                    ; D486
    STA EVTType,Y               ; D488
    LDA #$12                    ; D48B
    STA SndRequest              ; D48D
    INC BricksBroken            ; D490
    INC BricksSinceItem         ; D493
    LDA ScoreDigits             ; D496
    CLC                         ; D499
    ADC #$32                    ; D49A
    STA ScoreDigits             ; D49C
    LDA #$01                    ; D49F
    STA ScoreRedraw             ; D4A1
    JMP CheckBallHitsBrickEnd   ; D4A4
BreakBrickType3:
; brick type 3: as BreakBrick
    LDA BlockTarget             ; D4A7
    STA BlockSource             ; D4AA
    LDA BlockTarget+1           ; D4AD
    STA BlockSource+1           ; D4B0
    JSR QueueScreenBlockVars    ; D4B3
    LDA #$17                    ; D4B6
    LDX BrickPixelX             ; D4B8
    LDY BrickPixelY             ; D4BB
    JSR DrawSpriteAt            ; D4BE
    LDY BrickCell               ; D4C1
    LDA #$00                    ; D4C4
    STA EVTType,Y               ; D4C6
    LDA #$12                    ; D4C9
    STA SndRequest              ; D4CB
    INC BricksBroken            ; D4CE
    INC BricksSinceItem         ; D4D1
    LDA ScoreDigits             ; D4D4
    CLC                         ; D4D7
    ADC #$32                    ; D4D8
    STA ScoreDigits             ; D4DA
    LDA #$01                    ; D4DD
    STA ScoreRedraw             ; D4DF
    JMP CheckBallHitsBrickEnd   ; D4E2
BreakBrickType4:
; brick type 4: as BreakBrick, with QueueScreenBlock called directly
    LDA BlockTarget             ; D4E5
    STA $04                     ; D4E8
    LDA BlockTarget+1           ; D4EA
    STA $05                     ; D4ED
    LDA BlockTarget             ; D4EF
    STA $02                     ; D4F2
    LDA BlockTarget+1           ; D4F4
    STA $03                     ; D4F7
    LDA BlockWidth              ; D4F9
    STA $06                     ; D4FC
    LDA BlockHeight             ; D4FE
    STA $07                     ; D501
    JSR QueueScreenBlock        ; D503
    LDA #$17                    ; D506
    LDX BrickPixelX             ; D508
    LDY BrickPixelY             ; D50B
    JSR DrawSpriteAt            ; D50E
    LDY BrickCell               ; D511
    LDA #$00                    ; D514
    STA EVTType,Y               ; D516
    LDA #$12                    ; D519
    STA SndRequest              ; D51B
    INC BricksBroken            ; D51E
    INC BricksSinceItem         ; D521
    LDA ScoreDigits             ; D524
    CLC                         ; D527
    ADC #$32                    ; D528
    STA ScoreDigits             ; D52A
    LDA #$01                    ; D52D
    STA ScoreRedraw             ; D52F
    JMP CheckBallHitsBrickEnd   ; D532
HitBrickType5:
; brick type 5: breaks with the strong ball ($0699 = 2), else becomes type 6 drawn from screen offset $0014
    LDA BallKind                ; D535
    CMP #$02                    ; D538
    BNE LD53F                   ; D53A
    JMP BreakBrick              ; D53C
LD53F:
    LDY BrickCell               ; D53F
    LDA #$06                    ; D542
    STA EVTType,Y               ; D544
    LDA #$14                    ; D547
    STA BlockSource             ; D549
    LDA #$00                    ; D54C
    STA BlockSource+1           ; D54E
    JSR QueueScreenBlockVars    ; D551
    JMP CheckBallHitsBrickEnd   ; D554
HitBrickType6:
; brick type 6: breaks with the strong ball, else becomes type 7 drawn from screen offset $0016
    LDA BallKind                ; D557
    CMP #$02                    ; D55A
    BNE LD561                   ; D55C
    JMP BreakBrick              ; D55E
LD561:
    LDY BrickCell               ; D561
    LDA #$07                    ; D564
    STA EVTType,Y               ; D566
    LDA #$16                    ; D569
    STA BlockSource             ; D56B
    LDA #$00                    ; D56E
    STA BlockSource+1           ; D570
    JSR QueueScreenBlockVars    ; D573
    JMP CheckBallHitsBrickEnd   ; D576
BreakBrick:
; brick-type handler: redraws the cell, clears EVTType, sound $12, counts the brick, score +$32
    LDA BlockTarget             ; D579
    STA BlockSource             ; D57C
    LDA BlockTarget+1           ; D57F
    STA BlockSource+1           ; D582
    JSR QueueScreenBlockVars    ; D585
    LDA #$17                    ; D588
    LDX BrickPixelX             ; D58A
    LDY BrickPixelY             ; D58D
    JSR DrawSpriteAt            ; D590
    LDY BrickCell               ; D593
    LDA #$00                    ; D596
    STA EVTType,Y               ; D598
    LDA #$12                    ; D59B
    STA SndRequest              ; D59D
    INC BricksBroken            ; D5A0
    INC BricksSinceItem         ; D5A3
    LDA ScoreDigits             ; D5A6
    CLC                         ; D5A9
    ADC #$32                    ; D5AA
    STA ScoreDigits             ; D5AC
    LDA #$01                    ; D5AF
    STA ScoreRedraw             ; D5B1
    JMP CheckBallHitsBrickEnd   ; D5B4
HitBrickType8:
; brick type 8: becomes type 9 (not counted by CheckBricksLeft), drawn from screen offset $001A
    LDY BrickCell               ; D5B7
    LDA #$09                    ; D5BA
    STA EVTType,Y               ; D5BC
    LDA #$1A                    ; D5BF
    STA BlockSource             ; D5C1
    LDA #$00                    ; D5C4
    STA BlockSource+1           ; D5C6
    JSR QueueScreenBlockVars    ; D5C9
    JMP CheckBallHitsBrickEnd   ; D5CC
HitBrickType9:
; brick type 9: breaks only with the strong ball ($0699 = 2)
    LDA BallKind                ; D5CF
    CMP #$02                    ; D5D2
    BNE LD611                   ; D5D4
    LDA BlockTarget             ; D5D6
    STA BlockSource             ; D5D9
    LDA BlockTarget+1           ; D5DC
    STA BlockSource+1           ; D5DF
    JSR QueueScreenBlockVars    ; D5E2
    LDA #$17                    ; D5E5
    LDX BrickPixelX             ; D5E7
    LDY BrickPixelY             ; D5EA
    JSR DrawSpriteAt            ; D5ED
    LDY BrickCell               ; D5F0
    LDA #$00                    ; D5F3
    STA EVTType,Y               ; D5F5
    LDA #$12                    ; D5F8
    STA SndRequest              ; D5FA
    INC BricksBroken            ; D5FD
    INC BricksSinceItem         ; D600
    LDA ScoreDigits             ; D603
    CLC                         ; D606
    ADC #$32                    ; D607
    STA ScoreDigits             ; D609
    LDA #$01                    ; D60C
    .byte $8D,$AC,$06
LD611:
    JMP CheckBallHitsBrickEnd   ; D611
HitBrickType10:
; brick type 10: no effect
    JMP CheckBallHitsBrickEnd   ; D614
HitBrickType11:
; brick type 11: sets $0643 = 1
    LDA #$01                    ; D617
    STA BallStepStop            ; D619
    JMP CheckBallHitsBrickEnd   ; D61C
SetItemBox:
; box $068D-$0690 from item X/Y $068A/$068B (+$10)
    LDA ItemX                   ; D61F
    STA ItemBoxLeft             ; D622
    LDA ItemX                   ; D625
    CLC                         ; D628
    ADC #$10                    ; D629
    STA ItemBoxRight            ; D62B
    LDA ItemY                   ; D62E
    STA ItemBoxTop              ; D631
    LDA ItemY                   ; D634
    CLC                         ; D637
    ADC #$10                    ; D638
    STA ItemBoxBottom           ; D63A
    RTS                         ; D63D
SetPaddleBox:
; box $0695-$0698 from paddle position $0613/$0614 and size $0615/$0616
    LDA PaddleX                 ; D63E
    SEC                         ; D641
    SBC PaddleHalfWidth         ; D642
    STA PaddleBoxLeft           ; D645
    LDA PaddleX                 ; D648
    CLC                         ; D64B
    ADC PaddleHalfWidth         ; D64C
    CLC                         ; D64F
    ADC #$03                    ; D650
    STA PaddleBoxRight          ; D652
    LDA PaddleY                 ; D655
    SEC                         ; D658
    SBC PaddleHalfHeight        ; D659
    STA PaddleBoxTop            ; D65C
    LDA PaddleY                 ; D65F
    CLC                         ; D662
    ADC PaddleHalfHeight        ; D663
    STA PaddleBoxBottom         ; D666
    RTS                         ; D669
MoveItem:
; item X +1 or -1 by direction $0691, Y +1
    LDA ItemDirection           ; D66A
    CMP #$00                    ; D66D
    BNE LD686                   ; D66F
    LDA ItemX                   ; D671
    CLC                         ; D674
    ADC #$01                    ; D675
    STA ItemX                   ; D677
    LDA ItemY                   ; D67A
    CLC                         ; D67D
    ADC #$01                    ; D67E
    STA ItemY                   ; D680
    JMP LD69F                   ; D683
LD686:
    LDA ItemDirection           ; D686
    CMP #$01                    ; D689
    BNE LD69F                   ; D68B
    LDA ItemX                   ; D68D
    SEC                         ; D690
    SBC #$01                    ; D691
    STA ItemX                   ; D693
    LDA ItemY                   ; D696
    CLC                         ; D699
    ADC #$01                    ; D69A
    STA ItemY                   ; D69C
LD69F:
    LDA ItemActive              ; D69F
    CMP #$01                    ; D6A2
    BNE LD6AC                   ; D6A4
    JSR DrawItem                ; D6A6
    JSR CheckItemCollisions     ; D6A9
LD6AC:
    RTS                         ; D6AC
CheckItemCollisions:
; item box against the side walls ($0691 flips at $08/$F8) and against the paddle box
    JSR SetItemBox              ; D6AD
    JSR SetPaddleBox            ; D6B0
    LDA ItemX                   ; D6B3
    STA ItemProbeX              ; D6B6
    LDA ItemY                   ; D6B9
    STA ItemProbeY              ; D6BC
    LDA ItemBoxLeft             ; D6BF
    CMP #$08                    ; D6C2
    BCS LD6CE                   ; D6C4
    LDA #$00                    ; D6C6
    STA ItemDirection           ; D6C8
    JMP LD743                   ; D6CB
LD6CE:
    LDA ItemBoxRight            ; D6CE
    CMP #$F8                    ; D6D1
    BCC LD6DD                   ; D6D3
    LDA #$01                    ; D6D5
    STA ItemDirection           ; D6D7
    JMP LD743                   ; D6DA
LD6DD:
    LDA ItemProbeX              ; D6DD
    CMP PaddleBoxRight          ; D6E0
    BCC LD6F0                   ; D6E3
    LDA ItemProbeX              ; D6E5
    CMP PaddleBoxRight          ; D6E8
    BEQ LD6F0                   ; D6EB
    JMP LD737                   ; D6ED
LD6F0:
    LDA ItemProbeX              ; D6F0
    CMP PaddleBoxLeft           ; D6F3
    BCS LD70E                   ; D6F6
    INC ItemProbeX              ; D6F8
    LDA ItemProbeX              ; D6FB
    CMP ItemBoxRight            ; D6FE
    BCC LD6F0                   ; D701
    LDA ItemProbeX              ; D703
    CMP ItemBoxRight            ; D706
    BEQ LD6F0                   ; D709
    JMP LD737                   ; D70B
LD70E:
    LDA ItemProbeY              ; D70E
    CMP PaddleBoxBottom         ; D711
    BCS LD737                   ; D714
LD716:
    LDA ItemProbeY              ; D716
    CMP PaddleBoxTop            ; D719
    BCC LD724                   ; D71C
    JSR ApplyItem               ; D71E
    JMP LD743                   ; D721
LD724:
    INC ItemProbeY              ; D724
    LDA ItemProbeY              ; D727
    CMP ItemBoxBottom           ; D72A
    BCC LD716                   ; D72D
    LDA ItemProbeY              ; D72F
    CMP ItemBoxBottom           ; D732
    BEQ LD716                   ; D735
LD737:
    LDA ItemBoxBottom           ; D737
    CMP #$CA                    ; D73A
    BCC LD743                   ; D73C
    LDA #$00                    ; D73E
    STA ItemActive              ; D740
LD743:
    RTS                         ; D743
StepRandom:
; $068C = $068C * 5 + carry
    LDA RandomByte              ; D744
    PHA                         ; D747
    ASL A                       ; D748
    ASL A                       ; D749
    STA $0F                     ; D74A
    PLA                         ; D74C
    ROL A                       ; D74D
    CLC                         ; D74E
    ADC $0F                     ; D74F
    STA RandomByte              ; D751
    RTS                         ; D754
CheckItemSpawn:
; every 16 bricks spawns the item at the brick position ($068A/$068B, $0694 = 1)
    LDA BricksSinceItem         ; D755
    CMP #$10                    ; D758
    BCC LD78C                   ; D75A
    LDA #$00                    ; D75C
    STA BricksSinceItem         ; D75E
    LDA ItemActive              ; D761
    CMP #$00                    ; D764
    BNE LD78C                   ; D766
    JSR StepRandom              ; D768
    LDA BrickPixelX             ; D76B
    STA ItemX                   ; D76E
    LDA BrickPixelY             ; D771
    STA ItemY                   ; D774
    LDA RandomByte              ; D777
    AND #$01                    ; D77A
    STA ItemDirection           ; D77C
    LDA RandomByte              ; D77F
    AND #$0F                    ; D782
    STA ItemKind                ; D784
    LDA #$01                    ; D787
    STA ItemActive              ; D789
LD78C:
    RTS                         ; D78C
DrawDigit:
; one digit as a 1x2 tile block through QueueScreenBlockVars
    LDA #$01                    ; D78D
    STA BlockWidth              ; D78F
    LDA #$02                    ; D792
    STA BlockHeight             ; D794
    JSR QueueScreenBlockVars    ; D797
    LDA #$02                    ; D79A
    STA BlockWidth              ; D79C
    LDA #$01                    ; D79F
    STA BlockHeight             ; D7A1
    LDA #$C1                    ; D7A4
    STA BlockTarget             ; D7A6
    LDA #$00                    ; D7A9
    STA BlockTarget+1           ; D7AB
    RTS                         ; D7AE
DrawBallCount:
; draws balls left $069B
    LDA BallCountRedraw         ; D7AF
    CMP #$01                    ; D7B2
    BNE LD80C                   ; D7B4
    LDA #$00                    ; D7B6
    STA BallCountRedraw         ; D7B8
    LDA BallsLeft               ; D7BB
    STA BallCountOnes           ; D7BE
    LDA #$00                    ; D7C1
    STA BallCountTens           ; D7C3
LD7C6:
    LDA BallCountOnes           ; D7C6
    CMP #$0A                    ; D7C9
    BCC LD7DC                   ; D7CB
    LDA BallCountOnes           ; D7CD
    SEC                         ; D7D0
    SBC #$0A                    ; D7D1
    STA BallCountOnes           ; D7D3
    INC BallCountTens           ; D7D6
    JMP LD7C6                   ; D7D9
LD7DC:
    LDA BallCountOnes           ; D7DC
    STA BlockSource             ; D7DF
    LDA #$00                    ; D7E2
    STA BlockSource+1           ; D7E4
    LDA #$45                    ; D7E7
    STA BlockTarget             ; D7E9
    LDA #$03                    ; D7EC
    STA BlockTarget+1           ; D7EE
    JSR DrawDigit               ; D7F1
    LDA BallCountTens           ; D7F4
    STA BlockSource             ; D7F7
    LDA #$00                    ; D7FA
    STA BlockSource+1           ; D7FC
    LDA #$44                    ; D7FF
    STA BlockTarget             ; D801
    LDA #$03                    ; D804
    STA BlockTarget+1           ; D806
    JSR DrawDigit               ; D809
LD80C:
    LDA #$00                    ; D80C
    STA BallCountRedraw         ; D80E
    RTS                         ; D811
CheckBricksLeft:
; scans EVTType ($060D entries); returns at the first entry that is not 0 or 9
    LDY #$00                    ; D812
LD814:
    LDA EVTType,Y               ; D814
    CMP #$00                    ; D817
    BNE LD81E                   ; D819
    JMP LD825                   ; D81B
LD81E:
    LDA EVTType,Y               ; D81E
    CMP #$09                    ; D821
    BNE LD850                   ; D823
LD825:
    INY                         ; D825
    TYA                         ; D826
    CMP BrickCellCount          ; D827
    BNE LD814                   ; D82A
    INC LevelShown              ; D82C
    INC Level                   ; D82F
    LDA Level                   ; D832
    CMP #$0A                    ; D835
    BCS LD846                   ; D837
    LDA #$01                    ; D839
    STA LevelCleared            ; D83B
    LDA #$01                    ; D83E
    STA LevelEnd                ; D840
    JMP LD850                   ; D843
LD846:
    LDA #$01                    ; D846
    STA GameComplete            ; D848
    LDA #$01                    ; D84B
    STA LevelEnd                ; D84D
LD850:
    RTS                         ; D850
RunGameOverText:
; ShowGameOverText in bank $155
    JSR ShowGameOverText        ; D851
    RTS                         ; D854
RunLevelClearText:
; the text routine at $ABC4 (not decoded), then ShowLevelText
    JSR ShowPassText            ; D855
    JSR ShowLevelText           ; D858
    RTS                         ; D85B
RunBallLostText:
; ShowLostText, then ShowLevelText
    JSR ShowLostText            ; D85C
    JSR ShowLevelText           ; D85F
    RTS                         ; D862
RunGameCompleteText:
; from level $0600 = 10, the text routine at $AC18 (not decoded)
    LDA Level                   ; D863
    CMP #$0A                    ; D866
    BCC LD86D                   ; D868
    JSR ShowVictoryText         ; D86A
LD86D:
    RTS                         ; D86D
ResetGameVars:
; clears the game variables
    LDA #$00                    ; D86E
    STA BrickType               ; D870
    STA Unused0608              ; D873
    STA WordOperand             ; D876
    STA LayoutReload            ; D879
    STA BrickCellCount          ; D87C
    STA PaletteTimer            ; D87F
    STA PaletteSwapTemp         ; D882
    STA PaddleSize              ; D885
    STA PaddleFlashTimer        ; D888
    STA PaddleFlashFrame        ; D88B
    STA PaddleX                 ; D88E
    STA PaddleY                 ; D891
    STA PaddleHalfWidth         ; D894
    STA PaddleHalfHeight        ; D897
    STA Unused0617              ; D89A
    STA Unused0618              ; D89D
    STA PaddleSpeed             ; D8A0
    STA BallX                   ; D8A3
    STA BallY                   ; D8A6
    STA BallStepsPerFrame       ; D8A9
    STA Unused061D              ; D8AC
    STA BallDirection           ; D8AF
    STA BallGoingLeft           ; D8B2
    STA BallGoingUp             ; D8B5
    STA BallLaunched            ; D8B8
    STA Unused0622              ; D8BB
    STA Unused0623              ; D8BE
    STA BallEdgeX               ; D8C1
    STA BallEdgeY               ; D8C4
    STA BallRadius              ; D8C7
    STA Unused0628              ; D8CA
    STA Unused062A              ; D8CD
    STA BrickAreaX              ; D8D0
    STA BrickAreaY              ; D8D3
    STA CellRemainderX          ; D8D6
    STA CellRemainderY          ; D8D9
    STA NeighbourLeft           ; D8DC
    STA NeighbourRight          ; D8DF
    STA NeighbourTop            ; D8E2
    STA NeighbourBottom         ; D8E5
    STA NeighbourX              ; D8E8
    STA NeighbourY              ; D8EB
    STA BallStepCount           ; D8EE
    STA BallStepCountY          ; D8F1
    STA BrickCell               ; D8F4
    STA HitBelow                ; D8F7
    STA HitAbove                ; D8FA
    STA HitRight                ; D8FD
    STA HitLeft                 ; D900
    STA BallStepStop            ; D903
    STA Unused0644              ; D906
    STA CellDivX                ; D909
    STA CellDivY                ; D90C
    STA BallInBrickArea         ; D90F
    STA BrickColumn             ; D912
    STA BrickRow                ; D915
    STA BrickPixelX             ; D918
    STA BrickPixelY             ; D91B
    STA HitBrickCell            ; D91E
    STA ResetOnly0650           ; D921
    STA ResetOnly0650+2         ; D924
    STA ResetOnly0650+3         ; D927
    STA ResetOnly0650+4         ; D92A
    STA ResetOnly0650+5         ; D92D
    STA ResetOnly0650+7         ; D930
    STA ResetOnly0650+8         ; D933
    STA ResetOnly0650+9         ; D936
    STA ResetOnly0650+10        ; D939
    STA ResetOnly0650+12        ; D93C
    STA ResetOnly0650+13        ; D93F
    STA ResetOnly0650+14        ; D942
    STA ResetOnly0650+15        ; D945
    STA ResetOnly0650+17        ; D948
    STA ResetOnly0650+18        ; D94B
    STA ResetOnly0650+19        ; D94E
    STA ResetOnly0650+20        ; D951
    STA ResetOnly0650+22        ; D954
    STA ResetOnly0650+23        ; D957
    STA ResetOnly0650+24        ; D95A
    STA ResetOnly0650+25        ; D95D
    STA ResetOnly0650+27        ; D960
    STA ResetOnly0650+28        ; D963
    STA ResetOnly0650+29        ; D966
    STA ResetOnly0650+30        ; D969
    STA ResetOnly0650+32        ; D96C
    STA ResetOnly0650+33        ; D96F
    STA ResetOnly0650+34        ; D972
    STA ResetOnly0650+35        ; D975
    STA HitBrickX               ; D978
    STA HitBrickY               ; D97B
    STA ResetOnly0678           ; D97E
    STA ResetOnly0678+1         ; D981
    STA ResetOnly0678+2         ; D984
    STA ResetOnly0678+3         ; D987
    STA ResetOnly0678+4         ; D98A
    STA ResetOnly0678+5         ; D98D
    STA ResetOnly0678+6         ; D990
    STA ResetOnly0678+7         ; D993
    STA ResetOnly0678+8         ; D996
    STA ResetOnly0678+9         ; D999
    STA ResetOnly0678+10        ; D99C
    STA ResetOnly0678+11        ; D99F
    STA ResetOnly0678+12        ; D9A2
    STA ResetOnly0678+13        ; D9A5
    STA ResetOnly0678+14        ; D9A8
    STA ResetOnly0678+15        ; D9AB
    STA ResetOnly0678+16        ; D9AE
    STA ResetOnly0678+17        ; D9B1
    STA ItemX                   ; D9B4
    STA ItemY                   ; D9B7
    STA ItemBoxLeft             ; D9BA
    STA ItemBoxRight            ; D9BD
    STA ItemBoxTop              ; D9C0
    STA ItemBoxBottom           ; D9C3
    STA ItemDirection           ; D9C6
    STA ItemProbeX              ; D9C9
    STA ItemProbeY              ; D9CC
    STA ItemActive              ; D9CF
    STA PaddleBoxLeft           ; D9D2
    STA PaddleBoxRight          ; D9D5
    STA PaddleBoxTop            ; D9D8
    STA PaddleBoxBottom         ; D9DB
    STA BallKind                ; D9DE
    STA ItemKind                ; D9E1
    STA BricksSinceItem         ; D9E4
    STA SavedBrickTarget        ; D9E7
    STA SavedBrickCell          ; D9EA
    STA SavedBrickX             ; D9ED
    STA SavedBrickY             ; D9F0
    STA TopRowsStep             ; D9F3
    STA TopRowsRequest          ; D9F6
    STA BallCountRedraw         ; D9F9
    STA ScoreDigits             ; D9FC
    STA ScoreRedraw             ; D9FF
    STA ScoreDigitColumn        ; DA02
    STA ScoreDigitIndex         ; DA05
    STA StrongBallShown         ; DA08
    STA Unused06B0              ; DA0B
    STA Unused06B1              ; DA0E
    STA LevelCleared            ; DA11
    STA RevealEnd               ; DA14
    STA Unused06B5              ; DA17
    STA RevealRowStride         ; DA1A
    STA RevealSteps             ; DA1D
    STA RevealRowsLeft          ; DA20
    STA RevealRowCount          ; DA23
    STA TextDrawCount           ; DA26
    STA TextEraseCount          ; DA29
    STA TextEraseDone           ; DA2C
    STA LevelOnes               ; DA2F
    STA LevelTensCount          ; DA32
    STA DigitStepCount          ; DA35
    STA Unused06C3              ; DA38
    STA LevelRedraw             ; DA3B
    STA LevelDigitOnes          ; DA3E
    STA Unused06CB              ; DA41
    STA ZoneWidth               ; DA44
    STA ZoneEdge                ; DA47
    STA PaddleFlash             ; DA4A
    STA Unused06CF              ; DA4D
    STA ResetOnly06D0           ; DA50
    STA ResetOnly06D0+1         ; DA53
    STA ResetOnly06D0+2         ; DA56
    STA ResetOnly06D0+3         ; DA59
    STA ResetOnly06D0+4         ; DA5C
    STA PaddleProbeX            ; DA5F
    STA PauseBlinkOn            ; DA62
    STA PauseBlinkOff           ; DA65
    STA NeighbourDistance       ; DA68
    STA BallXFrac               ; DA6B
    STA BallYFrac               ; DA6E
    STA BallSpeedX              ; DA71
    STA BallSpeedY              ; DA74
    STA BaseSpeedX              ; DA77
    STA BaseSpeedY              ; DA7A
    STA ZoneSpeedStep           ; DA7D
    STA ZoneSpeedAdjust         ; DA80
    STA PauseSpriteOn           ; DA83
    STA ResetOnly06E7           ; DA86
    STA ResetOnly06E7+1         ; DA89
    STA ResetOnly06E7+2         ; DA8C
    STA ResetOnly06E7+3         ; DA8F
    STA ResetOnly06E7+4         ; DA92
    STA BallCountOnes           ; DA95
    STA StrongBall              ; DA98
    LDA #$10                    ; DA9B
    STA PaddleHalfWidth         ; DA9D
    LDA #$04                    ; DAA0
    STA PaddleSpeed             ; DAA2
    LDA #$83                    ; DAA5
    STA BallX                   ; DAA7
    LDA #$BD                    ; DAAA
    STA BallY                   ; DAAC
    LDA #$01                    ; DAAF
    STA BallStepsPerFrame       ; DAB1
    LDA #$01                    ; DAB4
    STA Unused061D              ; DAB6
    LDA #$04                    ; DAB9
    STA BallRadius              ; DABB
    LDA #$02                    ; DABE
    STA PaddleHalfHeight        ; DAC0
    LDA #$08                    ; DAC3
    STA BrickAreaX              ; DAC5
    LDA #$30                    ; DAC8
    STA BrickAreaY              ; DACA
    LDA #$C1                    ; DACD
    STA BlockTarget             ; DACF
    LDA #$00                    ; DAD2
    STA BlockTarget+1           ; DAD4
    LDA #$02                    ; DAD7
    STA BlockWidth              ; DAD9
    LDA #$01                    ; DADC
    STA BlockHeight             ; DADE
    LDA #$01                    ; DAE1
    STA LayoutReload            ; DAE3
    LDA #$02                    ; DAE6
    STA WordOperand             ; DAE8
    LDA #$00                    ; DAEB
    STA WordOperand+1           ; DAED
    LDA #$01                    ; DAF0
    STA ItemDirection           ; DAF2
    LDA #$06                    ; DAF5
    STA ResetOnly0678+8         ; DAF7
    STA ResetOnly0678+10        ; DAFA
    LDA #$01                    ; DAFD
    STA TopRowsRequest          ; DAFF
    LDA #$01                    ; DB02
    STA BallCountRedraw         ; DB04
    STA ScoreRedraw             ; DB07
    LDA #$00                    ; DB0A
    STA BallXFrac               ; DB0C
    STA BallYFrac               ; DB0F
    LDA #$80                    ; DB12
    STA BallSpeedX              ; DB14
    STA BaseSpeedX              ; DB17
    LDA #$80                    ; DB1A
    STA BallSpeedY              ; DB1C
    STA BaseSpeedY              ; DB1F
    LDA #$60                    ; DB22
    STA ZoneSpeedStep           ; DB24
    STA ZoneSpeedAdjust         ; DB27
    LDA #$10                    ; DB2A
    STA PaddleHalfWidth         ; DB2C
    LDA #$04                    ; DB2F
    STA PaddleSpeed             ; DB31
    LDA #$83                    ; DB34
    STA BallX                   ; DB36
    LDA #$BD                    ; DB39
    STA BallY                   ; DB3B
    LDA #$01                    ; DB3E
    STA BallStepsPerFrame       ; DB40
    LDA #$01                    ; DB43
    STA Unused061D              ; DB45
    LDA #$04                    ; DB48
    STA BallRadius              ; DB4A
    LDA #$02                    ; DB4D
    STA PaddleHalfHeight        ; DB4F
    LDA #$08                    ; DB52
    STA BrickAreaX              ; DB54
    LDA #$30                    ; DB57
    STA BrickAreaY              ; DB59
    LDA #$C1                    ; DB5C
    STA BlockTarget             ; DB5E
    LDA #$00                    ; DB61
    STA BlockTarget+1           ; DB63
    LDA #$02                    ; DB66
    STA BlockWidth              ; DB68
    LDA #$01                    ; DB6B
    STA BlockHeight             ; DB6D
    LDA #$01                    ; DB70
    STA LayoutReload            ; DB72
    LDA #$02                    ; DB75
    STA WordOperand             ; DB77
    LDA #$00                    ; DB7A
    STA WordOperand+1           ; DB7C
    LDA #$D0                    ; DB7F
    STA BrickCellCount          ; DB81
    LDA #$10                    ; DB84
    STA PaletteTimer            ; DB86
    LDA #$01                    ; DB89
    STA PaddleSize              ; DB8B
    LDA #$80                    ; DB8E
    STA PaddleX                 ; DB90
    LDA #$C0                    ; DB93
    STA PaddleY                 ; DB95
    LDA #$18                    ; DB98
    STA TextDrawCount           ; DB9A
    LDA #$0C                    ; DB9D
    STA TextEraseCount          ; DB9F
    LDA #$10                    ; DBA2
    STA Unused06C3              ; DBA4
    LDA #$01                    ; DBA7
    STA LevelRedraw             ; DBA9
    LDA #$03                    ; DBAC
    STA ZoneWidth               ; DBAE
    LDA BallFellOut             ; DBB1
    CMP #$00                    ; DBB4
    BNE LDBC0                   ; DBB6
    LDA #$00                    ; DBB8
    STA BricksBroken            ; DBBA
    STA Unused06B0              ; DBBD
LDBC0:
    RTS                         ; DBC0
LDBC1:
    .byte $00
LDBC2:
    .byte $00
LDBC3:
    .byte $00
LDBC4:
    .byte $00
LDBC5:
    .byte $00
LDBC6:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; DBC7
    CLD                         ; DBC9
    SEI                         ; DBCA
    LDX #$FF                    ; DBCB
    TXS                         ; DBCD
    LDA #$00                    ; DBCE
    STA PPUCTRL                 ; DBD0
    STA PPUMASK                 ; DBD3
    STA PPUSCROLL               ; DBD6
    STA PPUSCROLL               ; DBD9
    STA VT_TIMER_IRQOFF         ; DBDC
    LDA #$00                    ; DBDF
    STA SND_CHN                 ; DBE1
    LDA #$C0                    ; DBE4
    STA JOY2                    ; DBE6
LDBE9:
    LDA PPUSTATUS               ; DBE9
    BMI LDBE9                   ; DBEC
LDBEE:
    LDA PPUSTATUS               ; DBEE
    BPL LDBEE                   ; DBF1
    LDA #$3F                    ; DBF3
    STA PPUADDR                 ; DBF5
    LDA #$00                    ; DBF8
    STA PPUADDR                 ; DBFA
    LDX #$00                    ; DBFD
LDBFF:
    LDA #$0E                    ; DBFF
    STA PPUDATA                 ; DC01
    INX                         ; DC04
    BNE LDBFF                   ; DC05
    TYA                         ; DC07
    PHA                         ; DC08
    LDA LDBC1,Y                 ; DC09
    PHA                         ; DC0C
    LDA LDBC2,Y                 ; DC0D
    PHA                         ; DC10
    LDA LDBC3,Y                 ; DC11
    PHA                         ; DC14
    LDA LDBC4,Y                 ; DC15
    PHA                         ; DC18
    LDA LDBC5,Y                 ; DC19
    PHA                         ; DC1C
    LDA LDBC6,Y                 ; DC1D
    PHA                         ; DC20
    LDX #$00                    ; DC21
LDC23:
    LDA LDC35,X                 ; DC23
    STA MapRowStrip,X           ; DC26
    INX                         ; DC29
    TXA                         ; DC2A
    CLC                         ; DC2B
    ADC #$35                    ; DC2C
    CMP #$61                    ; DC2E
    BNE LDC23                   ; DC30
    JMP MapRowStrip             ; DC32
LDC35:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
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
