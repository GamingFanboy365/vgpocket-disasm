; Smash Ball -- bank $125, file $24A000-$24BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4211, graphics 0, untouched 3981
.segment "BANK_125"

    .incbin "baserom.bin", $24A000, $1000   ; 78% read by CPU
B125_9000:
    .addr B125_90A8             ; 9000
    .addr B125_90DC             ; 9002
    .addr B125_9110             ; 9004
    .addr B125_9144             ; 9006
    .addr B125_9178             ; 9008
    .addr B125_91AC             ; 900A
    .addr B125_91E0             ; 900C
    .addr B125_9214             ; 900E
    .addr B125_9248             ; 9010
    .addr B125_9278             ; 9012
    .addr B125_92AC             ; 9014
    .addr B125_92E0             ; 9016
    .addr B125_9314             ; 9018
    .addr B125_9348             ; 901A
    .addr B125_937C             ; 901C
    .addr B125_93B0             ; 901E
    .addr B125_93E4             ; 9020
    .addr B125_9400             ; 9022
    .addr B125_941C             ; 9024
    .addr B125_9438             ; 9026
; data region $24B028-$24B0A7 (table): bank 125: object frame record pointer table read by DrawObject and DrawSpriteByIndex ($9000 + index * 2, index from $6058,X), 84 words up to the first record at $90A8
    .addr B125_9454             ; 9028
    .addr B125_9470             ; 902A
    .addr B125_948C             ; 902C
    .addr B125_94A8             ; 902E
    .addr B125_94C4             ; 9030
    .addr B125_94E0             ; 9032
    .addr B125_94FC             ; 9034
    .addr B125_9518             ; 9036
    .addr B125_9534             ; 9038
    .addr B125_9550             ; 903A
    .addr B125_956C             ; 903C
    .addr B125_9588             ; 903E
    .addr B125_95A4             ; 9040
    .addr B125_95C0             ; 9042
    .addr B125_95DC             ; 9044
    .addr B125_95F8             ; 9046
    .addr B125_9614             ; 9048
    .addr B125_9630             ; 904A
    .addr B125_964C             ; 904C
    .addr B125_9668             ; 904E
    .addr B125_9684             ; 9050
    .addr B125_96A0             ; 9052
    .addr B125_96BC             ; 9054
    .addr B125_96D8             ; 9056
    .addr B125_96F4             ; 9058
    .addr B125_9710             ; 905A
    .addr B125_972C             ; 905C
    .addr B125_9748             ; 905E
    .addr B125_9764             ; 9060
    .addr B125_9780             ; 9062
    .addr B125_979C             ; 9064
    .addr B125_97B8             ; 9066
    .addr B125_97D4             ; 9068
    .addr B125_97F0             ; 906A
    .addr B125_980C             ; 906C
    .addr B125_9828             ; 906E
    .addr B125_9844             ; 9070
    .addr B125_9860             ; 9072
    .addr B125_987C             ; 9074
    .addr B125_9898             ; 9076
    .addr B125_98B4             ; 9078
    .addr B125_98D0             ; 907A
    .addr B125_98EC             ; 907C
    .addr B125_9908             ; 907E
    .addr B125_9924             ; 9080
    .addr B125_9940             ; 9082
    .addr B125_995C             ; 9084
    .addr B125_9978             ; 9086
    .addr B125_9994             ; 9088
    .addr B125_99B0             ; 908A
    .addr B125_99CC             ; 908C
    .addr B125_99E8             ; 908E
    .addr B125_9A04             ; 9090
    .addr B125_9A20             ; 9092
    .addr B125_9A3C             ; 9094
    .addr B125_9A58             ; 9096
    .addr B125_9A74             ; 9098
    .addr B125_9A8C             ; 909A
    .addr B125_9AA8             ; 909C
    .addr B125_9AC4             ; 909E
    .addr B125_9AE0             ; 90A0
    .addr B125_9AFC             ; 90A2
    .addr B125_9B24             ; 90A4
    .addr B125_9B4C             ; 90A6
B125_90A8:
; data region $24B0A8-$24B0B9 (table): bank 125: object frame record at $90A8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 90AA
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B0BA-$24B0BA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $90A8 (entry 0 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$01,$00,$F0,$F8,$03,$00,$F0,$00,$05,$00,$F0,$08
    .byte $07,$00,$00,$F0,$09,$00,$00,$F8,$0B,$00,$00,$00,$0D,$00,$00,$08
    .byte $0F,$00
B125_90DC:
; data region $24B0DC-$24B0ED (table): bank 125: object frame record at $90DC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 90DE
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B0EE-$24B0EE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $90DC (entry 1 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$11,$00,$F0,$F8,$13,$00,$F0,$00,$15,$00,$F0,$08
    .byte $17,$00
B125_9100:
    .addr LF000                 ; 9100
    .byte $19,$00,$00,$F8,$1B,$00,$00,$00,$1D,$00,$00,$08,$1F,$00
B125_9110:
; data region $24B110-$24B121 (table): bank 125: object frame record at $9110 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9112
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B122-$24B122 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9110 (entry 2 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$21,$00,$F0,$F8,$23,$00,$F0,$00,$25,$00,$F0,$08
    .byte $27,$00,$00,$F0,$29,$00,$00,$F8,$2B,$00,$00,$00,$2D,$00,$00,$08
    .byte $2F,$00
B125_9144:
; data region $24B144-$24B155 (table): bank 125: object frame record at $9144 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9146
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B156-$24B156 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9144 (entry 3 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$31,$00,$F0,$F8,$33,$00,$F0,$00,$35,$00,$F0,$08
    .byte $37,$00,$00,$F0,$39,$00,$00,$F8,$3B,$00,$00,$00,$3D,$00,$00,$08
    .byte $3F,$00
B125_9178:
; data region $24B178-$24B189 (table): bank 125: object frame record at $9178 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 917A
    .byte $00,$00,$00,$00,$00,$00,$11,$10,$0F,$10,$11,$10,$0F,$10
; data region $24B18A-$24B18A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9178 (entry 4 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$EF,$F0,$01,$04,$EF,$F8,$03,$04,$EF,$00,$05,$04,$EF,$08
    .byte $07,$04,$FF,$F0,$09,$04,$FF,$F8,$0B,$04,$FF,$00,$0D,$04,$FF,$08
    .byte $0F,$04
B125_91AC:
; data region $24B1AC-$24B1BD (table): bank 125: object frame record at $91AC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 91AE
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B1BE-$24B1BE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $91AC (entry 5 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$11,$04,$F0,$F8,$13,$04,$F0,$00,$15,$04,$F0,$08
    .byte $17,$04,$00,$F0,$19,$04,$00,$F8,$1B,$04,$00,$00,$1D,$04,$00,$08
    .byte $1F,$04
B125_91E0:
; data region $24B1E0-$24B1F1 (table): bank 125: object frame record at $91E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 91E2
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B1F2-$24B1F2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $91E0 (entry 6 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B1F3-$24B1FF (sprite): bank 125: object frame record at $91E0: count byte at +$13 and 8 4-byte sprite entries read by DrawSpriteRecord
    .byte $08,$F0,$F0,$21,$04,$F0,$F8,$23,$04,$F0,$00,$25,$04,$F0,$08,$27
    .byte $04,$00,$F0,$29,$04,$00,$F8,$2B,$04,$00,$00,$2D,$04,$00,$08,$2F
    .byte $04
B125_9214:
; data region $24B214-$24B225 (table): bank 125: object frame record at $9214 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9216
    .byte $00,$00,$00,$00,$00,$00,$18,$10,$08,$10,$18,$10,$08,$10
; data region $24B226-$24B226 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9214 (entry 7 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B227-$24B247 (sprite): bank 125: object frame record at $9214: count byte at +$13 and 8 4-byte sprite entries read by DrawSpriteRecord
    .byte $08,$E8,$F0,$31,$04,$E8,$F8,$33,$04,$E8,$00,$35,$04,$E8,$08,$37
    .byte $04,$F8,$F0,$39,$04,$F8,$F8,$3B,$04,$F8,$00,$3D,$04,$F8,$08,$3F
    .byte $04
B125_9248:
; data region $24B248-$24B259 (table): bank 125: object frame record at $9248 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 924A
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B25A-$24B25A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9248 (entry 8 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$07,$F0,$F0,$01,$08,$F0,$F8,$03,$08,$F0,$00,$05,$08,$00,$F0
    .byte $07,$08,$00,$F8,$09,$08,$00,$00,$0B,$08,$00,$08,$0D,$08
B125_9278:
; data region $24B278-$24B289 (table): bank 125: object frame record at $9278 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 927A
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B28A-$24B28A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9278 (entry 9 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$0F,$08,$F0,$F8,$11,$08,$F0,$00,$13,$08,$F0,$08
    .byte $15,$08,$00,$F0,$17,$08,$00,$F8,$19,$08,$00,$00,$1B,$08,$00,$08
    .byte $1D,$08
B125_92AC:
; data region $24B2AC-$24B2BD (table): bank 125: object frame record at $92AC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 92AE
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B2BE-$24B2BE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $92AC (entry 10 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$21,$00,$F0,$F8,$23,$00,$F0,$00,$1F,$08,$F0,$08
    .byte $21,$08,$00,$F0,$29,$00,$00,$F8,$2B,$00,$00,$00,$23,$08,$00,$08
    .byte $25,$08
B125_92E0:
; data region $24B2E0-$24B2F1 (table): bank 125: object frame record at $92E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 92E2
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B2F2-$24B2F2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $92E0 (entry 11 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$27,$08,$F0,$F8,$29,$08,$F0,$00,$2B,$08,$F0,$08
    .byte $2D,$08,$00,$F0,$2F,$08,$00,$F8,$31,$08,$00,$00,$33,$08,$00,$08
    .byte $35,$08
B125_9314:
; data region $24B314-$24B325 (table): bank 125: object frame record at $9314 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9316
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B326-$24B326 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9314 (entry 12 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$37,$08,$F0,$F8,$39,$08,$F0,$00,$3B,$08,$F0,$08
    .byte $3D,$08,$00,$F0,$3F,$08,$00,$F8,$01,$0C,$00,$00,$03,$0C,$00,$08
    .byte $05,$0C
B125_9348:
; data region $24B348-$24B359 (table): bank 125: object frame record at $9348 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 934A
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B35A-$24B35A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9348 (entry 13 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$27,$08,$F0,$F8,$07,$0C,$F0,$00,$2B,$08,$F0,$08
    .byte $2D,$08,$00,$F0,$09,$0C,$00,$F8,$0B,$0C,$00,$00,$0D,$0C,$00,$08
    .byte $0F,$0C
B125_937C:
; data region $24B37C-$24B38D (table): bank 125: object frame record at $937C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 937E
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B38E-$24B38E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $937C (entry 14 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$11,$0C,$F0,$F8,$13,$0C,$F0,$00,$15,$0C,$F0,$08
    .byte $17,$0C,$00,$F0,$19,$0C,$00,$F8,$1B,$0C,$00,$00,$1D,$0C,$00,$08
    .byte $1F,$0C
B125_93B0:
; data region $24B3B0-$24B3C1 (table): bank 125: object frame record at $93B0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 93B2
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10
; data region $24B3C2-$24B3C2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $93B0 (entry 15 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$08,$F0,$F0,$11,$0C,$F0,$F8,$13,$0C,$F0,$00,$21,$0C,$F0,$08
    .byte $23,$0C,$00,$F0,$25,$0C,$00,$F8,$27,$0C,$00,$00,$29,$0C,$00,$08
    .byte $2B,$0C
B125_93E4:
; data region $24B3E4-$24B3F5 (table): bank 125: object frame record at $93E4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 93E6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B3F6-$24B3F6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $93E4 (entry 16 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$2D,$0C,$F8,$00,$2F,$0C
B125_9400:
; data region $24B400-$24B40E (table): bank 125: object frame record at $9400 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9402
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$FD,$02
    .byte $F8,$F8,$31,$0C,$F8,$00,$33,$0C
B125_941C:
; data region $24B41C-$24B42D (table): bank 125: object frame record at $941C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 941E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B42E-$24B42E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $941C (entry 18 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$35,$0C,$F8,$00,$37,$0C
B125_9438:
; data region $24B438-$24B449 (table): bank 125: object frame record at $9438 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 943A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B44A-$24B44A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9438 (entry 19 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$39,$0C,$F8,$00,$3B,$0C
B125_9454:
; data region $24B454-$24B465 (table): bank 125: object frame record at $9454 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9456
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B466-$24B466 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9454 (entry 20 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B467-$24B46F (sprite): bank 125: object frame record at $9454: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$0C,$F8,$00,$3F,$0C
B125_9470:
; data region $24B470-$24B481 (table): bank 125: object frame record at $9470 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9472
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B482-$24B482 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9470 (entry 21 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B483-$24B48B (sprite): bank 125: object frame record at $9470: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$10,$F8,$00,$03,$10
B125_948C:
; data region $24B48C-$24B49D (table): bank 125: object frame record at $948C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 948E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B49E-$24B49E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $948C (entry 22 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$05,$10,$F8,$00,$07,$10
B125_94A8:
; data region $24B4A8-$24B4B9 (table): bank 125: object frame record at $94A8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 94AA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B4BA-$24B4BA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $94A8 (entry 23 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B4BB-$24B4C3 (sprite): bank 125: object frame record at $94A8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$10,$F8,$00,$0B,$10
B125_94C4:
; data region $24B4C4-$24B4D5 (table): bank 125: object frame record at $94C4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 94C6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B4D6-$24B4D6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $94C4 (entry 24 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B4D7-$24B4DF (sprite): bank 125: object frame record at $94C4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$10,$F8,$00,$0F,$10
B125_94E0:
; data region $24B4E0-$24B4F1 (table): bank 125: object frame record at $94E0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 94E2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B4F2-$24B4F2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $94E0 (entry 25 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$11,$10,$F8,$00,$13,$10
B125_94FC:
; data region $24B4FC-$24B50D (table): bank 125: object frame record at $94FC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 94FE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B50E-$24B50E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $94FC (entry 26 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$15,$10,$F8,$00,$17,$10
B125_9518:
; data region $24B518-$24B529 (table): bank 125: object frame record at $9518 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 951A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B52A-$24B52A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9518 (entry 27 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$19,$10,$F8,$00,$1B,$10
B125_9534:
; data region $24B534-$24B545 (table): bank 125: object frame record at $9534 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9536
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B546-$24B546 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9534 (entry 28 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$1D,$10,$F8,$00,$1F,$10
B125_9550:
; data region $24B550-$24B561 (table): bank 125: object frame record at $9550 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9552
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B562-$24B562 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9550 (entry 29 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B563-$24B56B (sprite): bank 125: object frame record at $9550: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$10,$F8,$00,$23,$10
B125_956C:
; data region $24B56C-$24B57D (table): bank 125: object frame record at $956C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 956E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B57E-$24B57E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $956C (entry 30 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B57F-$24B587 (sprite): bank 125: object frame record at $956C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$10,$F8,$00,$27,$10
B125_9588:
; data region $24B588-$24B599 (table): bank 125: object frame record at $9588 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 958A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B59A-$24B59A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9588 (entry 31 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B59B-$24B5A3 (sprite): bank 125: object frame record at $9588: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$10,$F8,$00,$2B,$10
B125_95A4:
; data region $24B5A4-$24B5B5 (table): bank 125: object frame record at $95A4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 95A6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B5B6-$24B5B6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $95A4 (entry 32 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B5B7-$24B5BF (sprite): bank 125: object frame record at $95A4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$10,$F8,$00,$2F,$10
B125_95C0:
; data region $24B5C0-$24B5D1 (table): bank 125: object frame record at $95C0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 95C2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B5D2-$24B5D2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $95C0 (entry 33 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B5D3-$24B5DB (sprite): bank 125: object frame record at $95C0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$10,$F8,$00,$33,$10
B125_95DC:
; data region $24B5DC-$24B5ED (table): bank 125: object frame record at $95DC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 95DE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B5EE-$24B5EE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $95DC (entry 34 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B5EF-$24B5F7 (sprite): bank 125: object frame record at $95DC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$10,$F8,$00,$37,$10
B125_95F8:
; data region $24B5F8-$24B609 (table): bank 125: object frame record at $95F8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 95FA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B60A-$24B60A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $95F8 (entry 35 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B60B-$24B613 (sprite): bank 125: object frame record at $95F8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$10,$F8,$00,$3B,$10
B125_9614:
; data region $24B614-$24B625 (table): bank 125: object frame record at $9614 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9616
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B626-$24B626 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9614 (entry 36 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B627-$24B62F (sprite): bank 125: object frame record at $9614: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$10,$F8,$00,$2B,$10
B125_9630:
; data region $24B630-$24B641 (table): bank 125: object frame record at $9630 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9632
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B642-$24B642 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9630 (entry 37 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B643-$24B64B (sprite): bank 125: object frame record at $9630: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3F,$10,$F8,$00,$2F,$10
B125_964C:
; data region $24B64C-$24B65D (table): bank 125: object frame record at $964C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 964E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B65E-$24B65E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $964C (entry 38 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B65F-$24B667 (sprite): bank 125: object frame record at $964C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$14,$F8,$00,$03,$14
B125_9668:
; data region $24B668-$24B679 (table): bank 125: object frame record at $9668 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 966A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B67A-$24B67A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9668 (entry 39 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B67B-$24B683 (sprite): bank 125: object frame record at $9668: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$05,$14,$F8,$00,$07,$14
B125_9684:
; data region $24B684-$24B695 (table): bank 125: object frame record at $9684 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9686
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B696-$24B696 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9684 (entry 40 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B697-$24B69F (sprite): bank 125: object frame record at $9684: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$14,$F8,$00,$0B,$14
B125_96A0:
; data region $24B6A0-$24B6B1 (table): bank 125: object frame record at $96A0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 96A2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B6B2-$24B6B2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $96A0 (entry 41 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B6B3-$24B6BB (sprite): bank 125: object frame record at $96A0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$14,$F8,$00,$0F,$14
B125_96BC:
; data region $24B6BC-$24B6CD (table): bank 125: object frame record at $96BC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 96BE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B6CE-$24B6CE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $96BC (entry 42 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B6CF-$24B6D7 (sprite): bank 125: object frame record at $96BC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$14,$F8,$00,$13,$14
B125_96D8:
; data region $24B6D8-$24B6E9 (table): bank 125: object frame record at $96D8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 96DA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B6EA-$24B6EA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $96D8 (entry 43 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B6EB-$24B6F3 (sprite): bank 125: object frame record at $96D8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$14,$F8,$00,$17,$14
B125_96F4:
; data region $24B6F4-$24B705 (table): bank 125: object frame record at $96F4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 96F6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B706-$24B706 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $96F4 (entry 44 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B707-$24B70F (sprite): bank 125: object frame record at $96F4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$14,$F8,$00,$1B,$14
B125_9710:
; data region $24B710-$24B721 (table): bank 125: object frame record at $9710 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9712
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B722-$24B722 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9710 (entry 45 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B723-$24B72B (sprite): bank 125: object frame record at $9710: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$14,$F8,$00,$1F,$14
B125_972C:
; data region $24B72C-$24B73D (table): bank 125: object frame record at $972C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 972E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B73E-$24B73E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $972C (entry 46 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B73F-$24B747 (sprite): bank 125: object frame record at $972C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$14,$F8,$00,$23,$14
B125_9748:
; data region $24B748-$24B759 (table): bank 125: object frame record at $9748 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 974A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B75A-$24B75A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9748 (entry 47 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B75B-$24B763 (sprite): bank 125: object frame record at $9748: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$14,$F8,$00,$27,$14
B125_9764:
; data region $24B764-$24B775 (table): bank 125: object frame record at $9764 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9766
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B776-$24B776 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9764 (entry 48 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B777-$24B77F (sprite): bank 125: object frame record at $9764: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$14,$F8,$00,$2B,$14
B125_9780:
; data region $24B780-$24B791 (table): bank 125: object frame record at $9780 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9782
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B792-$24B792 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9780 (entry 49 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B793-$24B79B (sprite): bank 125: object frame record at $9780: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$2D,$14,$F8,$00,$2F,$14
B125_979C:
; data region $24B79C-$24B7AD (table): bank 125: object frame record at $979C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 979E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B7AE-$24B7AE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $979C (entry 50 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B7AF-$24B7B7 (sprite): bank 125: object frame record at $979C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$31,$14,$F8,$00,$33,$14
B125_97B8:
; data region $24B7B8-$24B7C9 (table): bank 125: object frame record at $97B8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 97BA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B7CA-$24B7CA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $97B8 (entry 51 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B7CB-$24B7D3 (sprite): bank 125: object frame record at $97B8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$35,$14,$F8,$00,$37,$14
B125_97D4:
; data region $24B7D4-$24B7E5 (table): bank 125: object frame record at $97D4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 97D6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B7E6-$24B7E6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $97D4 (entry 52 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B7E7-$24B7EF (sprite): bank 125: object frame record at $97D4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$39,$14,$F8,$00,$3B,$14
B125_97F0:
; data region $24B7F0-$24B801 (table): bank 125: object frame record at $97F0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 97F2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B802-$24B802 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $97F0 (entry 53 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B803-$24B80B (sprite): bank 125: object frame record at $97F0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$3D,$14,$F8,$00,$3F,$14
B125_980C:
; data region $24B80C-$24B81D (table): bank 125: object frame record at $980C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 980E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B81E-$24B81E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $980C (entry 54 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B81F-$24B827 (sprite): bank 125: object frame record at $980C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$01,$18,$F8,$00,$03,$18
B125_9828:
; data region $24B828-$24B839 (table): bank 125: object frame record at $9828 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 982A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B83A-$24B83A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9828 (entry 55 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B83B-$24B843 (sprite): bank 125: object frame record at $9828: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$05,$18,$F8,$00,$05,$58
B125_9844:
; data region $24B844-$24B855 (table): bank 125: object frame record at $9844 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9846
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B856-$24B856 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9844 (entry 56 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B857-$24B85F (sprite): bank 125: object frame record at $9844: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$07,$18,$F8,$00,$07,$58
B125_9860:
; data region $24B860-$24B871 (table): bank 125: object frame record at $9860 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9862
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B872-$24B872 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9860 (entry 57 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B873-$24B87B (sprite): bank 125: object frame record at $9860: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$09,$18,$F8,$00,$0B,$18
B125_987C:
; data region $24B87C-$24B88D (table): bank 125: object frame record at $987C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 987E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B88E-$24B88E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $987C (entry 58 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B88F-$24B897 (sprite): bank 125: object frame record at $987C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0D,$18,$F8,$00,$0F,$18
B125_9898:
; data region $24B898-$24B8A9 (table): bank 125: object frame record at $9898 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 989A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B8AA-$24B8AA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9898 (entry 59 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B8AB-$24B8B3 (sprite): bank 125: object frame record at $9898: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$11,$18,$F8,$00,$11,$58
B125_98B4:
; data region $24B8B4-$24B8C5 (table): bank 125: object frame record at $98B4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 98B6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B8C6-$24B8C6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $98B4 (entry 60 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B8C7-$24B8CF (sprite): bank 125: object frame record at $98B4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$18,$F8,$00,$13,$58
B125_98D0:
; data region $24B8D0-$24B8E1 (table): bank 125: object frame record at $98D0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 98D2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B8E2-$24B8E2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $98D0 (entry 61 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B8E3-$24B8EB (sprite): bank 125: object frame record at $98D0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$18,$F8,$00,$17,$18
B125_98EC:
; data region $24B8EC-$24B8FD (table): bank 125: object frame record at $98EC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 98EE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B8FE-$24B8FE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $98EC (entry 62 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B8FF-$24B907 (sprite): bank 125: object frame record at $98EC: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$18,$F8,$00,$1B,$18
B125_9908:
; data region $24B908-$24B919 (table): bank 125: object frame record at $9908 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 990A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B91A-$24B91A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9908 (entry 63 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B91B-$24B923 (sprite): bank 125: object frame record at $9908: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$1D,$18,$F8,$00,$1F,$18
B125_9924:
; data region $24B924-$24B935 (table): bank 125: object frame record at $9924 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9926
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B936-$24B936 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9924 (entry 64 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B937-$24B93F (sprite): bank 125: object frame record at $9924: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$18,$F8,$00,$23,$18
B125_9940:
; data region $24B940-$24B951 (table): bank 125: object frame record at $9940 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9942
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B952-$24B952 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9940 (entry 65 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B953-$24B95B (sprite): bank 125: object frame record at $9940: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$25,$18,$F8,$00,$27,$18
B125_995C:
; data region $24B95C-$24B96D (table): bank 125: object frame record at $995C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 995E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B96E-$24B96E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $995C (entry 66 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B96F-$24B977 (sprite): bank 125: object frame record at $995C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$29,$18,$F8,$00,$2B,$18
B125_9978:
; data region $24B978-$24B989 (table): bank 125: object frame record at $9978 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 997A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B98A-$24B98A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9978 (entry 67 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24B98B-$24B993 (sprite): bank 125: object frame record at $9978: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$21,$18,$F8,$00,$23,$18
B125_9994:
; data region $24B994-$24B9A5 (table): bank 125: object frame record at $9994 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9996
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B9A6-$24B9A6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9994 (entry 68 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$2D,$18,$F8,$00,$2F,$18
B125_99B0:
; data region $24B9B0-$24B9C1 (table): bank 125: object frame record at $99B0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 99B2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B9C2-$24B9C2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $99B0 (entry 69 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$31,$18,$F8,$00,$33,$18
B125_99CC:
; data region $24B9CC-$24B9DD (table): bank 125: object frame record at $99CC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 99CE
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B9DE-$24B9DE (unused): byte +$12 ($FD, the same in every record of this table) of frame record $99CC (entry 70 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$35,$18,$F8,$00,$37,$18
B125_99E8:
; data region $24B9E8-$24B9F9 (table): bank 125: object frame record at $99E8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 99EA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24B9FA-$24B9FA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $99E8 (entry 71 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$39,$18,$F8,$00,$3B,$18
B125_9A04:
; data region $24BA04-$24BA0E (table): bank 125: object frame record at $9A04 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9A06
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$FD,$02
    .byte $F8,$F8,$3D,$18,$F8,$00,$3F,$18
B125_9A20:
    .byte $00,$00
    .addr B125_9B7C             ; 9A22
; data region $24BA24-$24BA31 (table): bank 125: object frame record at $9A20 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BA32-$24BA32 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9A20 (entry 73 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$01,$1C,$F8,$00,$03,$1C
B125_9A3C:
; data region $24BA3C-$24BA4D (table): bank 125: object frame record at $9A3C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9A3E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BA4E-$24BA4E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9A3C (entry 74 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$05,$1C,$F8,$00,$07,$1C
B125_9A58:
; data region $24BA58-$24BA69 (table): bank 125: object frame record at $9A58 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9A5A
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BA6A-$24BA6A (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9A58 (entry 75 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$02,$F8,$F8,$09,$1C,$F8,$00,$0B,$1C
B125_9A74:
; data region $24BA74-$24BA85 (table): bank 125: object frame record at $9A74 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9A76
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BA86-$24BA86 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9A74 (entry 76 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BA87-$24BA8B (sprite): bank 125: object frame record at $9A74: count byte at +$13 and 1 4-byte sprite entries read by DrawSpriteRecord
    .byte $01,$F8,$F8,$0D,$1C
B125_9A8C:
; data region $24BA8C-$24BA9D (table): bank 125: object frame record at $9A8C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9A8E
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BA9E-$24BA9E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9A8C (entry 77 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BA9F-$24BAA7 (sprite): bank 125: object frame record at $9A8C: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$0F,$1C,$F8,$00,$11,$1C
B125_9AA8:
; data region $24BAA8-$24BAB9 (table): bank 125: object frame record at $9AA8 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9AAA
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BABA-$24BABA (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9AA8 (entry 78 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BABB-$24BAC3 (sprite): bank 125: object frame record at $9AA8: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$13,$1C,$F8,$00,$13,$5C
B125_9AC4:
; data region $24BAC4-$24BAD5 (table): bank 125: object frame record at $9AC4 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9AC6
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BAD6-$24BAD6 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9AC4 (entry 79 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BAD7-$24BADF (sprite): bank 125: object frame record at $9AC4: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$15,$1C,$F8,$00,$17,$1C
B125_9AE0:
; data region $24BAE0-$24BAF1 (table): bank 125: object frame record at $9AE0 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9AE2
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
; data region $24BAF2-$24BAF2 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9AE0 (entry 80 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BAF3-$24BAFB (sprite): bank 125: object frame record at $9AE0: count byte at +$13 and 2 4-byte sprite entries read by DrawSpriteRecord
    .byte $02,$F8,$F8,$19,$1C,$F8,$00,$19,$5C
B125_9AFC:
; data region $24BAFC-$24BB0D (table): bank 125: object frame record at $9AFC header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9AFE
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $24BB0E-$24BB0E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9AFC (entry 81 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$05,$F8,$EC,$1B,$1C,$F8,$F4,$1D,$1C,$F8,$FC,$1F,$1C,$F8,$04
    .byte $21,$1C,$F8,$0C,$23,$1C
B125_9B24:
; data region $24BB24-$24BB35 (table): bank 125: object frame record at $9B24 header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9B26
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14
; data region $24BB36-$24BB36 (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9B24 (entry 82 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD,$05,$F8,$EC,$25,$1C,$F8,$F4,$27,$1C,$F8,$FC,$29,$1C,$F8,$04
    .byte $2B,$1C,$F8,$0C,$23,$1C
B125_9B4C:
; data region $24BB4C-$24BB5D (table): bank 125: object frame record at $9B4C header: +0/+1 CHR bank word (SetObjectChrBanks), +2..+9 palette pointers , zero = skip (SetObjectPalettes), +$0A..+$11 hitbox bytes (SetObjectHitbox); these are read only when the record is drawn through DrawObject, which is not established for each record
    .byte $00,$00
    .addr B125_9B7C             ; 9B4E
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C
; data region $24BB5E-$24BB5E (unused): byte +$12 ($FD, the same in every record of this table) of frame record $9B4C (entry 83 of the frame table $9000): the one header byte no code reads (SetObjectHitbox reads +$0A..+$11, DrawSpriteRecord ($FBFA LDY #$13) starts at the sprite count +$13); the bytes around it are identified
    .byte $FD
; data region $24BB5F-$24BB7B (sprite): bank 125: object frame record at $9B4C: count byte at +$13 and 7 4-byte sprite entries read by DrawSpriteRecord
    .byte $07,$F8,$E4,$2D,$1C,$F8,$EC,$2F,$1C,$F8,$F4,$31,$1C,$F8,$FC,$33
    .byte $1C,$F8,$04,$35,$1C,$F8,$0C,$37,$1C,$F8,$14,$39,$1C
B125_9B7C:
    .incbin "baserom.bin", $24BB7C, $0484   ; 5% read by CPU
