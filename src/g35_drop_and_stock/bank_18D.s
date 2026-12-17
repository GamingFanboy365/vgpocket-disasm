; Drop and Stock -- bank $18D, file $31A000-$31BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5431, graphics 0, untouched 2761
.segment "BANK_18D"

    .incbin "baserom.bin", $31A000, $1000   ; 100% read by CPU
B18D_9000:
; data region $31B000-$31B0A1 (table): bank 18D: sprite frame pointer table at $9000 (bank mapped at $8000), 81 words up to the first frame record at $90A2, read by $F7E8/$F7ED and $FA89/$FA8E (frame number * 2) before JSR DrawSpriteRecord $F96E
    .addr B18D_90A2             ; 9000
    .addr B18D_90BA             ; 9002
    .addr B18D_90D2             ; 9004
    .addr B18D_90EA             ; 9006
    .addr B18D_9102             ; 9008
    .addr B18D_911A             ; 900A
    .addr B18D_9132             ; 900C
    .addr B18D_914A             ; 900E
    .addr B18D_9162             ; 9010
    .addr B18D_917A             ; 9012
    .addr B18D_9192             ; 9014
    .addr B18D_91AA             ; 9016
    .addr B18D_91C2             ; 9018
    .addr B18D_91DA             ; 901A
    .addr B18D_91F2             ; 901C
    .addr B18D_920A             ; 901E
    .addr B18D_9222             ; 9020
    .addr B18D_923A             ; 9022
    .addr B18D_9256             ; 9024
    .addr B18D_9272             ; 9026
    .addr B18D_92A6             ; 9028
    .addr B18D_92DA             ; 902A
    .addr B18D_9306             ; 902C
    .addr B18D_9332             ; 902E
    .addr B18D_9356             ; 9030
    .addr B18D_937A             ; 9032
    .addr B18D_939E             ; 9034
    .addr B18D_93C2             ; 9036
    .addr B18D_93E6             ; 9038
    .addr B18D_940A             ; 903A
    .addr B18D_9426             ; 903C
    .addr B18D_9442             ; 903E
    .addr B18D_945E             ; 9040
    .addr B18D_9482             ; 9042
    .addr B18D_94A6             ; 9044
    .addr B18D_94CE             ; 9046
    .addr B18D_94FA             ; 9048
    .addr B18D_9526             ; 904A
    .addr B18D_9552             ; 904C
    .addr B18D_957E             ; 904E
    .addr B18D_95AA             ; 9050
    .addr B18D_95D6             ; 9052
    .addr B18D_9602             ; 9054
    .addr B18D_962E             ; 9056
    .addr B18D_9666             ; 9058
    .addr B18D_969E             ; 905A
    .addr B18D_96C2             ; 905C
    .addr B18D_96E6             ; 905E
    .addr B18D_970A             ; 9060
    .addr B18D_972E             ; 9062
    .addr B18D_9752             ; 9064
    .addr B18D_9776             ; 9066
    .addr B18D_97A2             ; 9068
    .addr B18D_97CE             ; 906A
    .addr B18D_97F6             ; 906C
    .addr B18D_981A             ; 906E
    .addr B18D_983E             ; 9070
    .addr B18D_9876             ; 9072
    .addr B18D_98AE             ; 9074
    .addr B18D_98DA             ; 9076
    .addr B18D_9906             ; 9078
    .addr B18D_9932             ; 907A
    .addr B18D_995E             ; 907C
    .addr B18D_998A             ; 907E
    .addr B18D_99B6             ; 9080
    .addr B18D_99E2             ; 9082
    .addr B18D_9A16             ; 9084
    .addr B18D_9A5E             ; 9086
    .addr B18D_9A7A             ; 9088
    .addr B18D_9A96             ; 908A
    .addr B18D_9AAE             ; 908C
    .addr B18D_9ACA             ; 908E
    .addr B18D_9AE6             ; 9090
    .addr B18D_9B02             ; 9092
    .addr B18D_9B26             ; 9094
    .addr B18D_9B4E             ; 9096
    .addr B18D_9B72             ; 9098
    .addr B18D_9B96             ; 909A
    .addr B18D_9C0A             ; 909C
    .addr B18D_9C5A             ; 909E
    .addr B18D_9C76             ; 90A0
B18D_90A2:
; data region $31B0A2-$31B0B4 (unused): bank 18D: frame 0 (pointer $90A2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 90A4
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B0B5-$31B0B9 (sprite): bank 18D: frame 0 (pointer $90A2): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$01,$00
B18D_90BA:
; data region $31B0BA-$31B0CC (unused): bank 18D: frame 1 (pointer $90BA) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 90BC
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B0CD-$31B0D1 (sprite): bank 18D: frame 1 (pointer $90BA): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$03,$00
B18D_90D2:
; data region $31B0D2-$31B0E4 (unused): bank 18D: frame 2 (pointer $90D2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 90D4
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B0E5-$31B0E9 (sprite): bank 18D: frame 2 (pointer $90D2): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$05,$00
B18D_90EA:
; data region $31B0EA-$31B0FC (unused): bank 18D: frame 3 (pointer $90EA) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 90EC
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B0FD-$31B101 (sprite): bank 18D: frame 3 (pointer $90EA): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC
B18D_9100:
    .byte $07
B18D_9101:
    .byte $00
B18D_9102:
; data region $31B102-$31B104 (unused): bank 18D: frame 4 (pointer $9102) header +$0..+$2 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9104
    .byte $00,$00,$00,$00
; data region $31B10A-$31B114 (unused): bank 18D: frame 4 (pointer $9102) header +$8..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B115-$31B119 (sprite): bank 18D: frame 4 (pointer $9102): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$09,$00
B18D_911A:
; data region $31B11A-$31B12C (unused): bank 18D: frame 5 (pointer $911A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 911C
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B12D-$31B131 (sprite): bank 18D: frame 5 (pointer $911A): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$0B,$00
B18D_9132:
; data region $31B132-$31B144 (unused): bank 18D: frame 6 (pointer $9132) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9134
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B145-$31B149 (sprite): bank 18D: frame 6 (pointer $9132): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$0D,$00
B18D_914A:
; data region $31B14A-$31B15C (unused): bank 18D: frame 7 (pointer $914A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 914C
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B15D-$31B161 (sprite): bank 18D: frame 7 (pointer $914A): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$0F,$00
B18D_9162:
; data region $31B162-$31B174 (unused): bank 18D: frame 8 (pointer $9162) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9164
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B175-$31B179 (sprite): bank 18D: frame 8 (pointer $9162): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$11,$00
B18D_917A:
; data region $31B17A-$31B18C (unused): bank 18D: frame 9 (pointer $917A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 917C
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC
; data region $31B18D-$31B191 (sprite): bank 18D: frame 9 (pointer $917A): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F8,$FC,$13,$00
B18D_9192:
; data region $31B192-$31B1A4 (unused): bank 18D: frame 10 (pointer $9192) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9194
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$15,$00
B18D_91AA:
; data region $31B1AA-$31B1BC (unused): bank 18D: frame 11 (pointer $91AA) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 91AC
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$17,$00
B18D_91C2:
; data region $31B1C2-$31B1D4 (unused): bank 18D: frame 12 (pointer $91C2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 91C4
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$19,$00
B18D_91DA:
    .byte $00,$00
    .addr B18D_9C9E             ; 91DC
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$1B,$00
B18D_91F2:
; data region $31B1F2-$31B1FF (unused): bank 18D: frame 14 (pointer $91F2) header +$0..+$D in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 91F4
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$1D,$00
B18D_920A:
; data region $31B20A-$31B21C (unused): bank 18D: frame 15 (pointer $920A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 920C
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$1F,$00
B18D_9222:
; data region $31B222-$31B234 (unused): bank 18D: frame 16 (pointer $9222) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9224
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$EC,$01
    .byte $F8,$FC,$21,$00
B18D_923A:
; data region $31B23A-$31B24C (unused): bank 18D: frame 17 (pointer $923A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 923C
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$EC,$02
    .byte $F8,$F8,$23,$00,$F8,$00,$25,$00
B18D_9256:
; data region $31B256-$31B268 (unused): bank 18D: frame 18 (pointer $9256) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9258
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$EC
; data region $31B269-$31B271 (sprite): bank 18D: frame 18 (pointer $9256): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F8,$F8,$27,$00,$F8,$00,$29,$00
B18D_9272:
; data region $31B272-$31B284 (unused): bank 18D: frame 19 (pointer $9272) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9274
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$EC
; data region $31B285-$31B2A5 (sprite): bank 18D: frame 19 (pointer $9272): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$E0,$2B,$00,$F8,$E8,$2D,$00,$F8,$F0,$2F,$00,$F8,$F8,$31
    .byte $00,$F8,$00,$33,$00,$F8,$08,$35,$00,$F8,$10,$37,$00,$F8,$18,$39
    .byte $00
B18D_92A6:
; data region $31B2A6-$31B2B8 (unused): bank 18D: frame 20 (pointer $92A6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 92A8
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$EC,$08
    .byte $F0,$F0,$3B,$00,$F0,$F8,$3D,$00,$F0,$00,$3F,$00,$F0,$08,$3B,$40
    .byte $00,$F0,$01,$04,$00,$F8,$23,$00,$00,$00,$25,$00,$00,$08,$01,$44
B18D_92DA:
; data region $31B2DA-$31B2EC (unused): bank 18D: frame 21 (pointer $92DA) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 92DC
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$EC,$06
    .byte $F0,$F0,$3B,$00,$F0,$F8,$3D,$00,$F0,$00,$3F,$00,$F0,$08,$3B,$40
    .byte $00,$F0,$03,$04,$00,$08,$03,$44
B18D_9306:
    .byte $00,$00
    .addr B18D_9C9E             ; 9308
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$EC,$06
    .byte $F0,$F0,$05,$04,$F0,$F8,$07,$04,$F0,$00,$09,$04,$F0,$08,$05,$44
    .byte $00,$F0,$0B,$04,$00,$08,$0B,$44
B18D_9332:
; data region $31B332-$31B344 (unused): bank 18D: frame 23 (pointer $9332) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9336
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $0D,$05,$E1,$00,$0F,$05,$F1,$F8,$11,$05,$F1,$00,$13,$05
B18D_9356:
; data region $31B356-$31B368 (unused): bank 18D: frame 24 (pointer $9356) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 935A
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC
; data region $31B369-$31B379 (sprite): bank 18D: frame 24 (pointer $9356): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$E1,$F8,$15,$05,$E1,$00,$17,$05,$F1,$F8,$19,$05,$F1,$00,$1B
    .byte $05
B18D_937A:
; data region $31B37A-$31B38C (unused): bank 18D: frame 25 (pointer $937A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 937E
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1D,$05,$E1,$00,$1F,$05,$F1,$F8,$21,$05,$F1,$00,$23,$05
B18D_939E:
; data region $31B39E-$31B3B0 (unused): bank 18D: frame 26 (pointer $939E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 93A2
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $25,$05,$E1,$00,$27,$05,$F1,$F8,$29,$05,$F1,$00,$2B,$05
B18D_93C2:
; data region $31B3C2-$31B3D4 (unused): bank 18D: frame 27 (pointer $93C2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 93C6
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1D,$05,$E1,$00,$1F,$05,$F1,$F8,$2D,$05,$F1,$00,$2F,$05
B18D_93E6:
; data region $31B3E6-$31B3F8 (unused): bank 18D: frame 28 (pointer $93E6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 93EA
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $25,$05,$E1,$00,$27,$05,$F1,$F8,$31,$05,$F1,$00,$33,$05
B18D_940A:
; data region $31B40A-$31B40C (unused): bank 18D: frame 29 (pointer $940A) header +$0..+$2 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 940E
    .byte $00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC,$02,$F1,$F8
    .byte $35,$05,$F1,$00,$35,$45
B18D_9426:
; data region $31B426-$31B438 (unused): bank 18D: frame 30 (pointer $9426) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 942A
    .byte $00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC,$02,$F1,$F8
    .byte $37,$05,$F1,$00,$39,$05
B18D_9442:
; data region $31B442-$31B454 (unused): bank 18D: frame 31 (pointer $9442) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9446
    .byte $00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC,$02,$F1,$F8
    .byte $3B,$05,$F1,$00,$3D,$05
B18D_945E:
; data region $31B45E-$31B470 (unused): bank 18D: frame 32 (pointer $945E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9462
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1D,$05,$E1,$00,$1F,$05,$F1,$F8,$3F,$05,$F1,$00,$01,$09
B18D_9482:
; data region $31B482-$31B494 (unused): bank 18D: frame 33 (pointer $9482) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9486
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $03,$09,$E1,$00,$05,$09,$F1,$F8,$07,$09,$F1,$00,$09,$09
B18D_94A6:
; data region $31B4A6-$31B4B8 (unused): bank 18D: frame 34 (pointer $94A6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 94A8
    .addr B18D_9CAE             ; 94AA
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC
; data region $31B4B9-$31B4CD (sprite): bank 18D: frame 34 (pointer $94A6): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $05,$E1,$FC,$0B,$09,$E1,$04,$0D,$09,$F1,$F4,$0F,$09,$F1,$FC,$11
    .byte $09,$F1,$04,$13,$09
B18D_94CE:
; data region $31B4CE-$31B4E0 (unused): bank 18D: frame 35 (pointer $94CE) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 94D0
    .addr B18D_9CAE             ; 94D2
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC,$06,$E1,$F4
    .byte $15,$08,$E1,$FC,$17,$09,$E1,$04,$19,$09,$F1,$F4,$1B,$09,$F1,$FC
    .byte $1D,$09,$F1,$04,$1F,$09
B18D_94FA:
; data region $31B4FA-$31B4FF (unused): bank 18D: frame 36 (pointer $94FA) header +$0..+$5 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 94FE
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC,$06,$E1,$F4
    .byte $21,$09,$E1,$FC,$23,$09,$E1,$04,$25,$09,$F1,$F4,$27,$09,$F1,$FC
    .byte $29,$09,$F1,$04,$2B,$09
B18D_9526:
    .byte $00,$00
    .addr B18D_9C9E             ; 9528
    .addr B18D_9CAE             ; 952A
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$31,$09,$E1,$00,$33,$09,$F1,$F8
    .byte $35,$09,$F1,$00,$37,$09
B18D_9552:
    .byte $00,$00
    .addr B18D_9C9E             ; 9554
    .addr B18D_9CAE             ; 9556
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$39,$09,$E1,$00,$3B,$09,$F1,$F8
    .byte $3D,$09,$F1,$00,$3F,$09
B18D_957E:
    .byte $00,$00
    .addr B18D_9C9E             ; 9580
    .addr B18D_9CAE             ; 9582
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$01,$0D,$E1,$00,$03,$0D,$F1,$F8
    .byte $05,$0D,$F1,$00,$07,$0D
B18D_95AA:
    .byte $00,$00
    .addr B18D_9C9E             ; 95AC
    .addr B18D_9CAE             ; 95AE
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$09,$0D,$E1,$00,$0B,$0D,$F1,$F8
    .byte $0D,$0D,$F1,$00,$0F,$0D
B18D_95D6:
    .byte $00,$00
    .addr B18D_9C9E             ; 95D8
    .addr B18D_9CAE             ; 95DA
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$09,$0D,$E1,$00,$0B,$0D,$F1,$F8
    .byte $11,$0D,$F1,$00,$13,$0D
B18D_9602:
    .byte $00,$00
    .addr B18D_9C9E             ; 9604
    .addr B18D_9CAE             ; 9606
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $15,$0C,$D1,$00,$17,$0C,$E1,$F8,$19,$0D,$E1,$00,$1B,$0D,$F1,$F8
    .byte $1D,$0D,$F1,$00,$1F,$0D
B18D_962E:
; data region $31B62E-$31B640 (unused): bank 18D: frame 43 (pointer $962E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9630
    .addr B18D_9CAE             ; 9632
    .byte $00,$00,$00,$00,$2F,$0C,$01,$0C,$2F,$0C,$01,$0C,$EC,$09,$D1,$F4
    .byte $21,$0C,$D1,$FC,$23,$0C,$D1,$04,$25,$0C,$E1,$F4,$27,$0C,$E1,$FC
    .byte $29,$0D,$E1,$04,$2B,$0C,$F1,$F4,$2D,$0D,$F1,$FC,$2F,$0D,$F1,$04
    .byte $31,$0D
B18D_9666:
; data region $31B666-$31B678 (unused): bank 18D: frame 44 (pointer $9666) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9668
    .addr B18D_9CAE             ; 966A
    .byte $00,$00,$00,$00,$2F,$0C,$01,$0C,$2F,$0C,$01,$0C,$EC,$09,$D1,$F4
    .byte $33,$0C,$D1,$FC,$35,$0C,$D1,$04,$37,$0C,$E1,$F4,$39,$0C,$E1,$FC
    .byte $3B,$0D,$E1,$04,$3D,$0D,$F1,$F4,$3F,$0D,$F1,$FC,$01,$11,$F1,$04
    .byte $13,$09
B18D_969E:
; data region $31B69E-$31B6B0 (unused): bank 18D: frame 45 (pointer $969E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 96A2
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $27,$45,$E1,$00,$25,$45,$F1,$F8,$33,$45,$F1,$00,$31,$45
B18D_96C2:
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 96C6
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1F,$45,$E1,$00,$1D,$45,$F1,$F8,$2F,$45,$F1,$00,$2D,$45
B18D_96E6:
; data region $31B6E6-$31B6F8 (unused): bank 18D: frame 47 (pointer $96E6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 96EA
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $27,$45,$E1,$00,$25,$45,$F1,$F8,$2B,$45,$F1,$00,$29,$45
B18D_970A:
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 970E
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1F,$45,$E1,$00,$1D,$45,$F1,$F8,$23,$45,$F1,$00,$21,$45
B18D_972E:
; data region $31B72E-$31B740 (unused): bank 18D: frame 49 (pointer $972E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9732
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC
; data region $31B741-$31B751 (sprite): bank 18D: frame 49 (pointer $972E): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$E1,$F8,$17,$45,$E1,$00,$15,$45,$F1,$F8,$1B,$45,$F1,$00,$19
    .byte $45
B18D_9752:
; data region $31B752-$31B764 (unused): bank 18D: frame 50 (pointer $9752) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9756
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $0F,$45,$E1,$00,$0D,$45,$F1,$F8,$13,$45,$F1,$00,$11,$45
B18D_9776:
; data region $31B776-$31B788 (unused): bank 18D: frame 51 (pointer $9776) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 977A
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC,$06,$E1,$F4
    .byte $25,$49,$E1,$FC,$23,$49,$E1,$04,$21,$49,$F1,$F4,$2B,$49,$F1,$FC
    .byte $29,$49,$F1,$04,$27,$49
B18D_97A2:
; data region $31B7A2-$31B7B4 (unused): bank 18D: frame 52 (pointer $97A2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 97A4
    .addr B18D_9CAE             ; 97A6
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC,$06,$E1,$F4
    .byte $19,$49,$E1,$FC,$17,$49,$E1,$04,$15,$48,$F1,$F4,$1F,$49,$F1,$FC
    .byte $1D,$49,$F1,$04,$1B,$49
B18D_97CE:
; data region $31B7CE-$31B7E0 (unused): bank 18D: frame 53 (pointer $97CE) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 97D0
    .addr B18D_9CAE             ; 97D2
    .byte $00,$00,$00,$00,$1F,$0C,$01,$0C,$1F,$0C,$01,$0C,$EC
; data region $31B7E1-$31B7F5 (sprite): bank 18D: frame 53 (pointer $97CE): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $05,$E1,$F4,$0D,$49,$E1,$FC,$0B,$49,$F1,$F4,$13,$49,$F1,$FC,$11
    .byte $49,$F1,$04,$0F,$49
B18D_97F6:
; data region $31B7F6-$31B7FF (unused): bank 18D: frame 54 (pointer $97F6) header +$0..+$9 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 97FA
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $05,$49,$E1,$00,$03,$49,$F1,$F8,$09,$49,$F1,$00,$07,$49
B18D_981A:
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 981E
    .byte $00,$00,$00,$00,$1F,$08,$01,$08,$1F,$08,$01,$08,$EC,$04,$E1,$F8
    .byte $1F,$45,$E1,$00,$1D,$45,$F1,$F8,$01,$49,$F1,$00,$3F,$45
B18D_983E:
; data region $31B83E-$31B850 (unused): bank 18D: frame 56 (pointer $983E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9840
    .addr B18D_9CAE             ; 9842
    .byte $00,$00,$00,$00,$2F,$0C,$01,$0C,$2F,$0C,$01,$0C,$EC,$09,$D1,$F4
    .byte $03,$10,$D1,$FC,$05,$10,$D1,$04,$07,$10,$E1,$F4,$09,$11,$E1,$FC
    .byte $0B,$11,$E1,$04,$0D,$10,$F1,$F4,$13,$49,$F1,$FC,$01,$51,$F1,$04
    .byte $3F,$4D
B18D_9876:
; data region $31B876-$31B888 (unused): bank 18D: frame 57 (pointer $9876) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9878
    .addr B18D_9CAE             ; 987A
    .byte $00,$00,$00,$00,$2F,$0C,$01,$0C,$2F,$0C,$01,$0C,$EC,$09,$D1,$F4
    .byte $0F,$10,$D1,$FC,$11,$10,$D1,$04,$13,$10,$E1,$F4,$15,$10,$E1,$FC
    .byte $17,$11,$E1,$04,$19,$10,$F1,$F4,$31,$4D,$F1,$FC,$2F,$4D,$F1,$04
    .byte $2D,$4D
B18D_98AE:
    .byte $00,$00
    .addr B18D_9C9E             ; 98B0
    .addr B18D_9CAE             ; 98B2
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $15,$0C,$D1,$00,$17,$0C,$E1,$F8,$1B,$11,$E1,$00,$1D,$11,$F1,$F8
    .byte $1F,$4D,$F1,$00,$1D,$4D
B18D_98DA:
    .byte $00,$00
    .addr B18D_9C9E             ; 98DC
    .addr B18D_9CAE             ; 98DE
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$1F,$11,$E1,$00,$21,$11,$F1,$F8
    .byte $13,$4D,$F1,$00,$11,$4D
B18D_9906:
    .byte $00,$00
    .addr B18D_9C9E             ; 9908
    .addr B18D_9CAE             ; 990A
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$1F,$11,$E1,$00,$21,$11,$F1,$F8
    .byte $0F,$4D,$F1,$00,$0D,$4D
B18D_9932:
    .byte $00,$00
    .addr B18D_9C9E             ; 9934
    .addr B18D_9CAE             ; 9936
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$23,$11,$E1,$00,$25,$11,$F1,$F8
    .byte $07,$4D,$F1,$00,$05,$4D
B18D_995E:
    .byte $00,$00
    .addr B18D_9C9E             ; 9960
    .addr B18D_9CAE             ; 9962
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$27,$11,$E1,$00,$29,$11,$F1,$F8
    .byte $3F,$49,$F1,$00,$3D,$49
B18D_998A:
    .byte $00,$00
    .addr B18D_9C9E             ; 998C
    .addr B18D_9CAE             ; 998E
    .byte $00,$00,$00,$00,$2F,$08,$01,$08,$2F,$08,$01,$08,$EC,$06,$D1,$F8
    .byte $2D,$08,$D1,$00,$2F,$08,$E1,$F8,$2B,$11,$E1,$00,$2D,$11,$F1,$F8
    .byte $37,$49,$F1,$00,$35,$49
B18D_99B6:
; data region $31B9B6-$31B9C8 (unused): bank 18D: frame 64 (pointer $99B6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 99B8
    .byte $00,$00,$00,$00,$00,$00,$14,$0C,$0C,$0C,$14,$0C,$0C,$0C,$EC,$06
    .byte $EC,$F4,$2F,$10,$EC,$FC,$31,$10,$EC,$04,$33,$10,$FC,$F4,$35,$10
    .byte $FC,$FC,$37,$10,$FC,$04,$39,$10
B18D_99E2:
; data region $31B9E2-$31B9F4 (unused): bank 18D: frame 65 (pointer $99E2) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 99E4
    .byte $00,$00,$00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$EC,$08
    .byte $F0,$F0,$3B,$10,$F0,$F8,$3D,$10,$F0,$00,$3F,$10,$F0,$08,$01,$14
    .byte $00,$F0,$01,$D4,$00,$F8,$3F,$D0,$00,$00,$3D,$D0,$00,$08,$3B,$D0
B18D_9A16:
; data region $31BA16-$31BA28 (unused): bank 18D: frame 66 (pointer $9A16) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9A18
    .byte $00,$00,$00,$00,$00,$00,$1C,$14,$14,$14,$1C,$14,$14,$14,$EC,$0D
    .byte $E4,$F4,$03,$14,$E4,$FC,$05,$14,$E4,$04,$07,$14,$F4,$EC,$09,$14
    .byte $F4,$F4,$0B,$14,$F4,$FC,$0D,$14,$F4,$04,$0F,$14,$F4,$0C,$11,$14
    .byte $04,$EC,$13,$14,$04,$F4,$15,$14,$04,$FC,$17,$14,$04,$04,$19,$14
    .byte $04,$0C,$1B,$14
B18D_9A5E:
; data region $31BA5E-$31BA70 (unused): bank 18D: frame 67 (pointer $9A5E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9A62
    .byte $00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC
; data region $31BA71-$31BA79 (sprite): bank 18D: frame 67 (pointer $9A5E): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F1,$F8,$1D,$15,$F1,$00,$1F,$15
B18D_9A7A:
; data region $31BA7A-$31BA8C (unused): bank 18D: frame 68 (pointer $9A7A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9A7C
    .byte $00,$00,$00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC
; data region $31BA8D-$31BA95 (sprite): bank 18D: frame 68 (pointer $9A7A): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F1,$F8,$21,$14,$F1,$00,$23,$14
B18D_9A96:
; data region $31BA96-$31BAA8 (unused): bank 18D: frame 69 (pointer $9A96) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9A98
    .byte $00,$00,$00,$00,$00,$00,$0F,$04,$01,$04,$0F,$04,$01,$04,$EC
; data region $31BAA9-$31BAAD (sprite): bank 18D: frame 69 (pointer $9A96): sprite count at +$13 and 1 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $01,$F1,$FC,$25,$14
B18D_9AAE:
; data region $31BAAE-$31BAC0 (unused): bank 18D: frame 70 (pointer $9AAE) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9AB0
    .byte $00,$00,$00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC
; data region $31BAC1-$31BAC9 (sprite): bank 18D: frame 70 (pointer $9AAE): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F1,$F8,$23,$54,$F1,$00,$21,$54
B18D_9ACA:
; data region $31BACA-$31BADC (unused): bank 18D: frame 71 (pointer $9ACA) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9ACC
    .byte $00,$00,$00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC
; data region $31BADD-$31BAE5 (sprite): bank 18D: frame 71 (pointer $9ACA): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F1,$F8,$27,$14,$F1,$00,$29,$14
B18D_9AE6:
; data region $31BAE6-$31BAF8 (unused): bank 18D: frame 72 (pointer $9AE6) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9AE8
    .byte $00,$00,$00,$00,$00,$00,$0F,$08,$01,$08,$0F,$08,$01,$08,$EC
; data region $31BAF9-$31BB01 (sprite): bank 18D: frame 72 (pointer $9AE6): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F1,$F8,$2B,$14,$F1,$00,$2D,$14
B18D_9B02:
; data region $31BB02-$31BB14 (unused): bank 18D: frame 73 (pointer $9B02) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9B04
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$EC
; data region $31BB15-$31BB25 (sprite): bank 18D: frame 73 (pointer $9B02): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$F8,$F0,$2F,$14,$F8,$F8,$31,$14,$F8,$00,$33,$14,$F8,$08,$35
    .byte $14
B18D_9B26:
; data region $31BB26-$31BB38 (unused): bank 18D: frame 74 (pointer $9B26) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9B28
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$EC
; data region $31BB39-$31BB4D (sprite): bank 18D: frame 74 (pointer $9B26): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $05,$F8,$EC,$37,$14,$F8,$F4,$1B,$00,$F8,$FC,$39,$14,$F8,$04,$1B
    .byte $00,$F8,$0C,$37,$14
B18D_9B4E:
; data region $31BB4E-$31BB60 (unused): bank 18D: frame 75 (pointer $9B4E) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9B50
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$EC,$04
    .byte $F8,$F0,$15,$00,$F8,$F8,$1D,$00,$F8,$00,$3B,$14,$F8,$08,$1B,$00
B18D_9B72:
; data region $31BB72-$31BB84 (unused): bank 18D: frame 76 (pointer $9B72) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9B74
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$EC,$04
    .byte $F8,$F0,$17,$00,$F8,$F8,$39,$14,$F8,$00,$1B,$00,$F8,$08,$19,$00
B18D_9B96:
; data region $31BB96-$31BBA8 (unused): bank 18D: frame 77 (pointer $9B96) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9B98
    .byte $00,$00,$00,$00,$00,$00,$14,$20,$1C,$20,$14,$20,$1C,$20,$EC
; data region $31BBA9-$31BC09 (sprite): bank 18D: frame 77 (pointer $9B96): sprite count at +$13 and 24 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $18,$EC,$E0,$3D,$14,$EC,$E8,$3F,$14,$EC,$F0,$01,$18,$EC,$F8,$03
    .byte $18,$EC,$00,$05,$18,$EC,$08,$07,$18,$EC,$10,$09,$18,$EC,$18,$0B
    .byte $18,$FC,$E0,$0D,$18,$FC,$E8,$0F,$18,$FC,$F0,$11,$18,$FC,$F8,$13
    .byte $18,$FC,$00,$15,$18,$FC,$08,$17,$18,$FC,$10,$19,$18,$FC,$18,$1B
    .byte $18,$0C,$E0,$1D,$18,$0C,$E8,$1F,$18,$0C,$F0,$21,$18,$0C,$F8,$23
    .byte $18,$0C,$00,$25,$18,$0C,$08,$27,$18,$0C,$10,$29,$18,$0C,$18,$2B
    .byte $18
B18D_9C0A:
; data region $31BC0A-$31BC1C (unused): bank 18D: frame 78 (pointer $9C0A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9C0C
    .byte $00,$00,$00,$00,$00,$00,$14,$14,$1C,$14,$14,$14,$1C,$14,$EC
; data region $31BC1D-$31BC59 (sprite): bank 18D: frame 78 (pointer $9C0A): sprite count at +$13 and 15 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $0F,$EC,$EC,$2D,$18,$EC,$F4,$2F,$18,$EC,$FC,$31,$18,$EC,$04,$33
    .byte $18,$EC,$0C,$35,$18,$FC,$EC,$37,$18,$FC,$F4,$39,$18,$FC,$FC,$3B
    .byte $18,$FC,$04,$3D,$18,$FC,$0C,$3F,$18,$0C,$EC,$01,$1C,$0C,$F4,$03
    .byte $1C,$0C,$FC,$05,$1C,$0C,$04,$07,$1C,$0C,$0C,$09,$1C
B18D_9C5A:
; data region $31BC5A-$31BC6C (unused): bank 18D: frame 79 (pointer $9C5A) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00,$00,$00
    .addr B18D_9CAE             ; 9C5E
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$EC
; data region $31BC6D-$31BC75 (sprite): bank 18D: frame 79 (pointer $9C5A): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $02,$F8,$F8,$0B,$1D,$F8,$00,$0D,$1D
B18D_9C76:
; data region $31BC76-$31BC88 (unused): bank 18D: frame 80 (pointer $9C76) header +$0..+$12 in the kernel frame-record format (CHR address, palette pointers, hitbox, +$12); only DrawObject reads +0..+$11 (SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox, with the frame pointer read from $9000 + 2 * frame at $F7E8/$F7ED), and its caller DrawObjects $F773 has no caller (no JSR/JMP, word or immediate pair for it in banks 188-18F); +$12 has no reader; the game draws frames only with DrawSpriteByIndex, whose DrawSpriteRecord starts at +$13
    .byte $00,$00
    .addr B18D_9C9E             ; 9C78
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$EC
; data region $31BC89-$31BC9D (sprite): bank 18D: frame 80 (pointer $9C76): sprite count at +$13 and 5 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $05,$F8,$EC,$0F,$1C,$F8,$F4,$11,$1C,$F8,$FC,$13,$1C,$F8,$04,$15
    .byte $1C,$F8,$0C,$17,$1C
B18D_9C9E:
    .byte $2B,$0E,$20,$0E,$27,$20,$0E,$17,$0C,$10,$0E,$16,$2D,$06,$17,$0E
B18D_9CAE:
    .byte $2B,$19,$3A,$06,$27,$17,$37,$20,$0A,$08,$18,$21,$11,$31,$16,$0E
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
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
    .byte $00,$00
